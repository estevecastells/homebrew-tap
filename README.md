# Homebrew Tap — Esteve Castells' macOS Apps

Official [Homebrew](https://brew.sh) tap for [Esteve Castells](https://github.com/estevecastells)' open-source, Apple Silicon-native macOS menu bar apps and utilities (SwiftUI + Rust).

## Quick start

```sh
brew tap estevecastells/tap
# On Homebrew 7+, trust the tap once:
brew trust estevecastells/tap
```

Install any app with `--no-quarantine` (apps are currently ad-hoc signed and not notarized with an Apple Developer ID):

```sh
brew install --cask --no-quarantine estevecastells/tap/macbrightness
brew install --cask --no-quarantine estevecastells/tap/menunest
brew install --cask --no-quarantine estevecastells/tap/webcam-bright
brew install --cask --no-quarantine estevecastells/tap/vroom
brew install --cask --no-quarantine estevecastells/tap/macdimscreen
brew install --cask --no-quarantine estevecastells/tap/macfanoptimizer
brew install --cask --no-quarantine estevecastells/tap/macdetour
```

Or install the `vroom` CLI:

```sh
brew install estevecastells/tap/vroom-cli
```

## Available casks & formulas

| Package | Type | macOS | Description | Repo |
| --- | :---: | :---: | --- | --- |
| `macbrightness` | Cask | 14+ (Sonoma) | External monitor brightness from the menu bar and brightness keys over DDC/CI | [macbrightness](https://github.com/estevecastells/macbrightness) |
| `menunest` | Cask | 26+ (Tahoe) | Group menu bar icons and open them in a bar below, not beside the notch | [menunest](https://github.com/estevecastells/menunest) |
| `webcam-bright` | Cask | 14+ (Sonoma) | Auto exposure for your face on USB webcams from the menu bar | [webcam-bright](https://github.com/estevecastells/webcam-bright) |
| `vroom` | Cask | 14+ (Sonoma) | Open-source Loom alternative: local recording, R2 upload, and local Whisper subtitles | [vroom](https://github.com/estevecastells/vroom) |
| `vroom-cli` | Formula | 14+ (Sonoma) | Command-line interface for Vroom | [vroom](https://github.com/estevecastells/vroom) |
| `macdimscreen` | Cask* | 14+ (Sonoma) | Open-source f.lux alternative that warms and dims your screen after sunset | [macdimscreen](https://github.com/estevecastells/macdimscreen) |
| `macfanoptimizer` | Cask* | 14+ (Sonoma) | Automatic, temperature-driven fan control for Apple Silicon MacBooks | [macfanoptimizer](https://github.com/estevecastells/macfanoptimizer) |
| `macdetour` | Cask* | 14+ (Sonoma) | Menu bar switch routing blocked addresses through an SSH tunnel | [macdetour](https://github.com/estevecastells/macdetour) |

All binaries target **Apple Silicon (`arm64`)**.

> \* **Daemon-backed apps (`macdimscreen`, `macfanoptimizer`, `macdetour`):** The Homebrew cask installs the `.app` bundle into `/Applications`. To also install or update the companion Rust background daemon (`dimd`, `fand`, `detourd`), run the one-line installer printed in `brew info --cask <name>` (or in each repository's README).

## Upgrading

```sh
brew update
brew upgrade --cask --no-quarantine
```

## Maintainer utilities

Check for newer upstream GitHub Releases:

```sh
brew livecheck --tap estevecastells/tap
```

Refresh all cask/formula versions and `sha256` checksums from the latest GitHub Releases `SHA256SUMS`:

```sh
./scripts/bump.sh
```

## License

MIT — see [LICENSE](LICENSE).
