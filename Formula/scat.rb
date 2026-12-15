class Scat < Formula
  desc "Serial terminal for embedded developers"
  homepage "https://github.com/golovinengineer/scat"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "108ab4cfe6cc5cf93f1dc22429e0ba6908c9d29054dd6864dc2c20af8e88cebc"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9ffc1e04e04e35e8ade66f472e67daae13b2de1368895c20aa0868b6e8a5fcbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6aad129febab2e84026d54e85a2792332c3de31b1f1af5f20ca064b5a86fb1c5"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5208108c4c3897db340af1489b02975629b7a0fc5b12e0e24ae594528b7c001f"
    end
  end

  def install
    bin.install "scat"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scat --version")
  end
end
