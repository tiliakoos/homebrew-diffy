cask "diffy" do
  version "0.15.0"
  sha256 "1184e2920ca42d4a37629da2a6b33e4749a1f5c66baf12756247ef0a6f4a3c0e"

  url "https://github.com/tiliakoos/diffy/releases/download/v#{version}/Diffy-#{version}.zip"
  name "Diffy"
  desc "Menu bar app for local Git diffs and recent commit history"
  homepage "https://github.com/tiliakoos/diffy"

  depends_on macos: :tahoe

  app "Diffy.app"
  binary "#{appdir}/Diffy.app/Contents/Helpers/diffy"

  zap trash: "~/Library/Application Support/Diffy"

  caveats <<~EOS
    Diffy is ad-hoc signed and not notarized. After install or upgrade, clear quarantine with:
      xattr -dr com.apple.quarantine /Applications/Diffy.app

    The diffy command talks to the running app. If Diffy was already open during an
    upgrade, quit it and open it again so the command can reach it.
  EOS
end
