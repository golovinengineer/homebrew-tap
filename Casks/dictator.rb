cask "dictator" do
  version "0.7.0"
  sha256 "a51725dcc2d21d23105d13e39035c48080938d0fdb1babe77eb29f200cb333bb"

  url "https://github.com/golovinengineer/canopen-dictator/releases/download/v#{version}/Dictator-#{version}-macos-universal.zip"
  name "Dictator"
  desc "CANopen object dictionary editor"
  homepage "https://github.com/golovinengineer/canopen-dictator"

  # Git tags rather than GitHub releases: the releases strategy skips
  # pre-releases, and every release so far is one.
  livecheck do
    url :homepage
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
  end

  depends_on :macos

  app "Dictator.app"
  binary "#{appdir}/Dictator.app/Contents/MacOS/dictator"

  zap trash: [
    "~/.cmake/packages/Dictator",
    "~/Library/Application Support/dictator",
    "~/Library/Preferences/io.github.golovinengineer.dictator.plist",
    "~/Library/Saved Application State/io.github.golovinengineer.dictator.savedState",
  ]

  caveats <<~EOS
    Dictator is not signed with an Apple Developer ID or notarized yet, and
    Homebrew quarantines cask downloads, so macOS blocks the first start.
    Open System Settings > Privacy & Security and click "Open Anyway", or run:
      xattr -dr com.apple.quarantine #{appdir}/Dictator.app

    To use Dictator from CMake (find_package(Dictator)), run once:
      dictator cmake install
  EOS
end
