cask "diffy" do
  version "0.17.0"
  sha256 "096011e22862a25cecfe9f818f99ae24a3c5c28970bbf391c11b8df59be075e9"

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
