class Devlease < Formula
  desc "Share iOS simulators and Android emulators across local clients"
  homepage "https://github.com/plasticfiresam/devlease"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/plasticfiresam/devlease/releases/download/v0.3.0/devlease-0.3.0-darwin-arm64.tar.gz"
      sha256 "f70eba4584c9990de85a7aa021b41909b353e4e22c7442d932c904642a444fc8"
    end
    on_intel do
      url "https://github.com/plasticfiresam/devlease/releases/download/v0.3.0/devlease-0.3.0-darwin-amd64.tar.gz"
      sha256 "e612c7adf269583a3c821375a49565dfb2fd0a8abdeca5169936938b6ebc9262"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plasticfiresam/devlease/releases/download/v0.3.0/devlease-0.3.0-linux-arm64.tar.gz"
      sha256 "54a54bd1432e6ae8692ec165d28ae332f65881f83f7550bc1d03f52c3a38d029"
    end
    on_intel do
      url "https://github.com/plasticfiresam/devlease/releases/download/v0.3.0/devlease-0.3.0-linux-amd64.tar.gz"
      sha256 "214c532733a2d93055b824b9dab20e93870faf9ddd11ef6a41954da10778eb3a"
    end
  end

  def install
    bin.install "devlease"
  end

  test do
    ENV["DEVLEASE_DIR"] = testpath/"registry"
    system bin/"devlease", "db", "stats"
  end
end
