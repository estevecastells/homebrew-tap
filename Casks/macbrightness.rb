cask "macbrightness" do
  version "0.2.0"
  sha256 "024b18554266e7c2aa90e4d8806b81ee94ad601f66f6f80a71f3d294b6729746"

  url "https://github.com/estevecastells/macbrightness/releases/download/v#{version}/MacBrightness-macos-arm64.zip"
  name "MacBrightness"
  desc "External monitor brightness from the menu bar and brightness keys over DDC/CI"
  homepage "https://github.com/estevecastells/macbrightness"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "MacBrightness.app"

  caveats <<~EOS
    MacBrightness is currently not notarized with an Apple Developer ID.
    Install with `--no-quarantine` or clear the quarantine attribute before opening:
      xattr -dr com.apple.quarantine "/Applications/MacBrightness.app"
  EOS
end
