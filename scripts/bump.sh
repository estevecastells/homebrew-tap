#!/usr/bin/env bash
set -euo pipefail

# Refreshes Casks/*.rb and Formula/vroom-cli.rb from each repo's latest GitHub Release SHA256SUMS.
# Requires: curl, jq, python3.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

update_entry() {
  local repo="$1"
  local file="$2"
  local asset="$3"

  local tag version sums sha
  tag="$(curl -fsSL "https://api.github.com/repos/estevecastells/${repo}/releases/latest" | jq -r '.tag_name')"
  version="${tag#v}"
  sums="$(curl -fsSL "https://github.com/estevecastells/${repo}/releases/download/${tag}/SHA256SUMS")"
  sha="$(printf '%s\n' "$sums" | awk -v a="$asset" '$2 == a { print $1 }')"

  if [[ -z "$sha" ]]; then
    echo "ERROR: could not find ${asset} in ${repo} ${tag} SHA256SUMS" >&2
    exit 1
  fi

  python3 - "$file" "$version" "$sha" "$asset" <<'PY'
import re, sys
path, version, sha, asset = sys.argv[1:5]
text = open(path, "r", encoding="utf-8").read()
if path.endswith("vroom-cli.rb"):
    text = re.sub(r'/releases/download/v[0-9.]+/', f'/releases/download/v{version}/', text)
else:
    text = re.sub(r'version "[^"]+"', f'version "{version}"', text, count=1)
text = re.sub(r'sha256 "[a-f0-9]{64}"', f'sha256 "{sha}"', text, count=1)
open(path, "w", encoding="utf-8").write(text)
print(f"Updated {path} -> v{version} ({sha[:12]}...)")
PY
}

update_entry macbrightness   "${ROOT_DIR}/Casks/macbrightness.rb"   MacBrightness-macos-arm64.zip
update_entry menunest        "${ROOT_DIR}/Casks/menunest.rb"        MenuNest-macos-arm64.zip
update_entry webcam-bright   "${ROOT_DIR}/Casks/webcam-bright.rb"   WebcamBright-macos-arm64.zip
update_entry vroom           "${ROOT_DIR}/Casks/vroom.rb"           Vroom-macos-arm64.zip
update_entry vroom           "${ROOT_DIR}/Formula/vroom-cli.rb"     vroom-macos-arm64.tar.gz
update_entry macdimscreen    "${ROOT_DIR}/Casks/macdimscreen.rb"    MacDimScreen-macos-arm64.zip
update_entry macfanoptimizer "${ROOT_DIR}/Casks/macfanoptimizer.rb" MacFanOptimizer-macos-arm64.zip
update_entry macdetour       "${ROOT_DIR}/Casks/macdetour.rb"       MacDetour-macos-arm64.zip
