class NukaChau < Formula
  desc "Explore code dependencies and change impact"
  homepage "https://github.com/plasticfiresam/nuka-chau"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/plasticfiresam/nuka-chau/releases/download/v0.1.0/nuka-chau-darwin-arm64.tar.gz"
      sha256 "b32fc09a38b565a15fbed79c3c90e422b2902d52ace32679b3e6e0b81f646d0f"
    end
    on_intel do
      url "https://github.com/plasticfiresam/nuka-chau/releases/download/v0.1.0/nuka-chau-darwin-amd64.tar.gz"
      sha256 "66ac60e5f813639f00dd0f2bafc760d54316f6200370a3942d2a354f5415a5a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plasticfiresam/nuka-chau/releases/download/v0.1.0/nuka-chau-linux-arm64.tar.gz"
      sha256 "63b67c617a14036b65460030bc4bc41499cfbbf07f1dcb2bf5a7879e2b11b00c"
    end
    on_intel do
      url "https://github.com/plasticfiresam/nuka-chau/releases/download/v0.1.0/nuka-chau-linux-amd64.tar.gz"
      sha256 "48d6cff92a74c985fcbeb6bf2bc354bdec82dae9a95014e3f5e220d7faa40351"
    end
  end

  depends_on "node"

  def install
    libexec.install "nuka-chau", "adapters", "licenses"
    bin.install_symlink libexec/"nuka-chau"
  end

  test do
    require "json"
    require "shellwords"

    root = testpath/"project"
    root.mkpath
    (root/"Price.php").write <<~PHP
      <?php namespace App;
      class Price { public static function total() { return 12; } }
    PHP
    (root/"Cart.php").write <<~PHP
      <?php namespace App;
      class Cart { public function get() { return Price::total(); } }
    PHP

    options = ["-adapter", "php", "-root", root.to_s, "-json", "-cache-dir", (testpath/"cache").to_s]
    cli = (bin/"nuka-chau").to_s
    report = JSON.parse(shell_output([cli, *options, "-from", "Price.php#Price.total"].shelljoin))
    levels = report.fetch("files").to_h { |file| [file.fetch("path"), file.fetch("level")] }
    assert_equal({ "Price.php" => 0, "Cart.php" => 1 }, levels)

    stats = JSON.parse(shell_output([cli, "index", *options].shelljoin))
    assert_equal 2, stats.fetch("reused")
  end
end
