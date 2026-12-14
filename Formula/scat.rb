class Scat < Formula
  desc "Serial terminal for embedded developers"
  homepage "https://github.com/golovinengineer/scat"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3e7a06cc13ce1f4c258a7368caf108551c339f4c0b554ee1a3f5c3780a9fe4dc"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "7c85bc4e33f3daa5c4d592499bc3143c81284f5867abfb1b3fa998b2e9c85f2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4174fea7208dd69e8ef7eb842b8f502e19b4fc752b6f90593047735ecab99a5a"
    end
    on_intel do
      url "https://github.com/golovinengineer/scat/releases/download/v#{version}/scat-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a1f06fa1575758e8af84cc7e66734b594257f974ab0951f80e8f2105ff9730c"
    end
  end

  def install
    bin.install "scat"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scat --version")
  end
end
