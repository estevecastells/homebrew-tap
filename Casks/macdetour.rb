cask "macdetour" do
  version "0.1.0"
  sha256 "44411165c31e8d707c18989821cd7912165be7aade5a2857bc5daacbbd31c523"

  url "https://github.com/estevecastells/macdetour/releases/download/v#{version}/MacDetour-macos-arm64.zip"
  name "MacDetour"
  desc "Menu bar switch routing blocked addresses through an SSH tunnel"
  homepage "https://github.com/estevecastells/macdetour"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MacDetour.app"

  caveats <<~EOS
    MacDetour is currently not notarized with an Apple Developer ID.
    Install with `--no-quarantine` or clear the quarantine attribute before opening:
      xattr -dr com.apple.quarantine "/Applications/MacDetour.app"

    MacDetour requires the `detourd` background daemon and an SSH host alias.
    To install and configure the daemon, run:
      curl -fsSL https://raw.githubusercontent.com/estevecastells/macdetour/main/scripts/get.sh | sh -s -- <ssh-alias>
  EOS
end
