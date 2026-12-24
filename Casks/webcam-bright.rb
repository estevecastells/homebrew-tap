cask "webcam-bright" do
  version "0.2.0"
  sha256 "2e66dac59ee63ebac8cf2f98636dbe34bc8017671f7b2afcb739069036a95e2c"

  url "https://github.com/estevecastells/webcam-bright/releases/download/v#{version}/WebcamBright-macos-arm64.zip"
  name "WebcamBright"
  desc "Auto exposure for your face on USB webcams from the macOS menu bar"
  homepage "https://github.com/estevecastells/webcam-bright"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "WebcamBright.app"

  caveats <<~EOS
    WebcamBright is currently not notarized with an Apple Developer ID.
    Install with `--no-quarantine` or clear the quarantine attribute before opening:
      xattr -dr com.apple.quarantine "/Applications/WebcamBright.app"
  EOS
end
