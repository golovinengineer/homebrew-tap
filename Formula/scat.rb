class Scat < Formula
  desc "Serial terminal for embedded developers"
  homepage "https://github.com/golovinengineer/scat"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "870d50d657742b455a59aa56157940422ec4a6676a9aee0fc70a307653cc1582"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "144b2abddab36e8ede1970ffa178dc5e1a472a5eedb2f7cc9b5b7da94113d9d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "32bc1dc5eeffbee6d507e49e8a739186b86a5b8defc160c383e4cd59381d094a"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3cbcc518cb09cfb4e9b5686e9e085a0ec582fd51f4cfbad6aa00a5b6bf9d992c"
    end
  end

  def install
    bin.install "scat"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scat --version")
  end
end
