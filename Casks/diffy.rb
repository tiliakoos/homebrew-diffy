cask "diffy" do
  version "0.16.1"
  sha256 "f1ca3948c270a94f168c14d2d7b947ac06b5698d456cdd77f75ffc552d03b4d3"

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
