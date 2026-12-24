class VroomCli < Formula
  desc "CLI for Vroom — local screen recording, R2 upload, and Whisper subtitles"
  homepage "https://github.com/estevecastells/vroom"
  url "https://github.com/estevecastells/vroom/releases/download/v0.2.2/vroom-macos-arm64.tar.gz"
  sha256 "ed1182f3e8c1353740ef9b5a582b165f229f10c58dc22ab6e70099148b7c837a"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "vroom"
  end

  test do
    assert_match "vroom", shell_output("#{bin}/vroom --help")
  end
end
