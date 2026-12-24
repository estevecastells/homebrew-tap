cask "vroom" do
  version "0.2.2"
  sha256 "5e6d9a96304bcda4397489e475e97341229525334a6900a779dd8993b2b4e98b"

  url "https://github.com/estevecastells/vroom/releases/download/v#{version}/Vroom-macos-arm64.zip"
  name "Vroom"
  desc "Open-source Loom alternative with local recording, R2 upload, and Whisper"
  homepage "https://github.com/estevecastells/vroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Vroom.app"

  caveats <<~EOS
    Vroom is currently not notarized with an Apple Developer ID.
    Install with `--no-quarantine` or clear the quarantine attribute before opening:
      xattr -dr com.apple.quarantine "/Applications/Vroom.app"

    To also install the `vroom` CLI:
      brew install estevecastells/tap/vroom-cli
  EOS
end
