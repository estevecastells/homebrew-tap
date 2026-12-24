cask "macdimscreen" do
  version "0.1.2"
  sha256 "6aa95f270e262fb55c9f93be706b920ca15feac9c4aec0774c564c51841b3cae"

  url "https://github.com/estevecastells/macdimscreen/releases/download/v#{version}/MacDimScreen-macos-arm64.zip"
  name "MacDimScreen"
  desc "Open-source f.lux alternative that warms and dims your screen after sunset"
  homepage "https://github.com/estevecastells/macdimscreen"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MacDimScreen.app"

  caveats <<~EOS
    MacDimScreen is currently not notarized with an Apple Developer ID.
    Install with `--no-quarantine` or clear the quarantine attribute before opening:
      xattr -dr com.apple.quarantine "/Applications/MacDimScreen.app"

    MacDimScreen also uses a companion user-level background daemon (`dimd`/`dimctl`).
    To install or update the daemon alongside the app, run:
      curl -fsSL https://raw.githubusercontent.com/estevecastells/macdimscreen/main/scripts/get.sh | sh
  EOS
end
