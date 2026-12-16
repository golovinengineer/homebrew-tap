class Scat < Formula
  desc "Serial terminal for embedded developers"
  homepage "https://github.com/golovinengineer/scat"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "493bfd5de4d3ae9343b0afdd34664b99407c3964dcadd171f9266b23658c8748"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "aa598771a43feb835591dae8313235e2b44228978dc3ed2b6c7aacd9d4419fab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7fca50cf74ddbce637b2d10934abbf4899e4bbcd52535dced77267f8a4db7197"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2134f18d2cd12596e10504262cf6ea8db663d6dece925f6a647a192a151c332b"
    end
  end

  def install
    bin.install "scat"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scat --version")
  end
end
