cask "diffy" do
  version "0.16.0"
  sha256 "ceba7183284183a4a691b3649fe0b7fd2b94f648510df4688c675617d4944e6c"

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
