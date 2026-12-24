cask "macfanoptimizer" do
  version "0.4.3"
  sha256 "3ee66c6363505210f89d77c030c6c5d8a5ebb0861bd12b454385663607589553"

  url "https://github.com/estevecastells/macfanoptimizer/releases/download/v#{version}/MacFanOptimizer-macos-arm64.zip"
  name "MacFanOptimizer"
  desc "Automatic, temperature-driven fan control for Apple Silicon MacBooks"
  homepage "https://github.com/estevecastells/macfanoptimizer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MacFanOptimizer.app"

  caveats <<~EOS
    MacFanOptimizer is currently not notarized with an Apple Developer ID.
    Install with `--no-quarantine` or clear the quarantine attribute before opening:
      xattr -dr com.apple.quarantine "/Applications/MacFanOptimizer.app"

    Reading sensors and controlling fans requires the `fand` root LaunchDaemon.
    To install the daemon alongside the app, run:
      curl -fsSL https://raw.githubusercontent.com/estevecastells/macfanoptimizer/main/scripts/get.sh | sh
  EOS
end
