cask "menunest" do
  version "0.1.0"
  sha256 "8fb4ddee72bce8a49f42d4f2abc6a54037beed8cbab8d0b7bb36e936567a2ff1"

  url "https://github.com/estevecastells/menunest/releases/download/v#{version}/MenuNest-macos-arm64.zip"
  name "MenuNest"
  desc "Group menu bar icons and open them in a bar below, not beside the notch"
  homepage "https://github.com/estevecastells/menunest"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "MenuNest.app"

  caveats <<~EOS
    MenuNest is currently not notarized with an Apple Developer ID.
    Install with `--no-quarantine` or clear the quarantine attribute before opening:
      xattr -dr com.apple.quarantine "/Applications/MenuNest.app"
  EOS
end
