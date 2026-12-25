# avdx

**Launch Android emulators from your terminal — arrow keys, not Android Studio.**

[![CI](https://github.com/WissemJRIDI/avdx/actions/workflows/ci.yml/badge.svg)](https://github.com/WissemJRIDI/avdx/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/WissemJRIDI/avdx?style=flat-square)](https://github.com/WissemJRIDI/avdx/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux-lightgrey?style=flat-square)](#quick-start)

[Demo](#demo) · [Quick start](#quick-start) · [Usage](#usage) · [Troubleshooting](docs/troubleshooting.md) · [Changelog](CHANGELOG.md) · [Report a bug](https://github.com/WissemJRIDI/avdx/issues/new/choose)

## Demo

![avdx demo: real terminal capture of the interactive AVD menu, cold-boot and headless toggles, launch, list and stop](docs/demo.gif)

*Real terminal capture (not an illustration) against a stub Android SDK with
dummy AVDs (`Pixel_8`, `Pixel_Tablet`, `Wear_OS_Large`): menu → toggle cold
boot + headless → launch → `avdx list` → `avdx stop Pixel_8`, with burned-in
captions. No real emulator was booted. Capture notes in
[docs/demo.md](docs/demo.md).*

## Highlights

- **One Bash script, zero dependencies** beyond the Android SDK —
  works on macOS bash 3.2+ and Linux.
- **Interactive menu**: arrow keys or `j`/`k`, running emulators marked,
  cold-boot / wipe / headless toggles one keypress away.
- **Scriptable**: `list`, `run <name>`, `stop [name]` for shell scripts
  and CI, with `-- <args>` passed straight to the emulator.
- **Finds your SDK**: `PATH`, `$ANDROID_HOME`, `$ANDROID_SDK_ROOT`,
  `~/Library/Android/sdk`, `~/Android/Sdk`, Homebrew command-line tools.
- **Safe by default**: wiping data from the menu asks for confirmation;
  usage errors are reported before any SDK lookup.

## Quick start

```sh
brew install WissemJRIDI/tap/avdx   # Homebrew (macOS/Linux)
avdx                                # pick an AVD, press Enter
```

No Homebrew? Grab the single script:

```sh
curl -fsSL https://raw.githubusercontent.com/WissemJRIDI/avdx/main/avdx -o /usr/local/bin/avdx
chmod +x /usr/local/bin/avdx
```

You need the Android SDK `emulator` binary. Without Android Studio:

```sh
brew install --cask android-commandlinetools
sdkmanager "emulator" "platform-tools" "system-images;android-34;google_apis;arm64-v8a"
avdmanager create avd -n Pixel_8 -k "system-images;android-34;google_apis;arm64-v8a"
```

## Usage

```text
avdx                     Interactive menu (arrow keys / j k, enter to launch)
avdx list                List AVDs (running ones are marked)
avdx run <name> [opts]   Launch a specific AVD
avdx stop [name]         Stop one running emulator, or all if no name given
```

| Option | Effect |
|---|---|
| `-c`, `--cold` | Cold boot (ignore saved snapshot) |
| `-w`, `--wipe` | Wipe user data (factory reset) |
| `-H`, `--headless` | No emulator window (useful for CI) |
| `-f`, `--foreground` | Keep the emulator attached to this terminal |
| `-h`, `--help` | Show help |
| `-v`, `--version` | Show version |
| `-- <args...>` | Pass remaining arguments straight to the emulator |

### Menu keys

| Key | Action |
|---|---|
| `↑`/`↓` or `k`/`j` | Move selection |
| `enter` | Launch selected AVD |
| `c` / `w` / `h` | Toggle cold boot / wipe data / headless |
| `q` | Quit |

Examples:

```sh
avdx run Pixel_8 --cold                 # fresh boot, snapshot ignored
avdx run Pixel_8 --headless -- -gpu swiftshader   # CI-style, extra emulator args
avdx stop                               # stop every running emulator
```

Background launches log to `${TMPDIR:-/tmp}/avdx-<name>.log`; if the
emulator exits immediately, avdx prints the last log lines.

## How it works

```mermaid
flowchart LR
  A[avdx] --> B{SDK found?}
  B -->|PATH / ANDROID_HOME / defaults| C[emulator -list-avds]
  C --> D[Menu or subcommand]
  D --> E[emulator -avd name + flags]
  D --> F[adb emu kill]
```

avdx is a thin, honest wrapper: it discovers the SDK binaries, lists
AVDs via `emulator -list-avds`, marks running ones via `adb`, and
launches with the flags you toggled. No daemon, no config file, no
state of its own. Design notes: [docs/architecture.md](docs/architecture.md).

## Limitations

- macOS and Linux only; Windows is not supported (use WSL at your own risk).
- Requires an existing AVD and SDK — avdx does not create AVDs or
  install system images (see Quick start for the one-time commands).
- `stop` needs `adb`; without it, listing/launching still work.
- AVD names with spaces are not supported by the running-emulator marker.
- Not a replacement for Android Studio's Device Manager for AVD creation,
  snapshots, or hardware profiles — it replaces the launch step only.

## Status

| Capability | Status |
|---|---|
| Interactive menu + toggles | Supported |
| `list` / `run` / `stop` | Supported |
| Headless / CI launch | Supported |
| Homebrew install | Supported (tap) |
| Windows native | Not planned |
| AVD creation/management | Not planned (use `avdmanager`) |

## Development

```sh
bash tests/test_avdx.sh   # stub-SDK tests, no Android tooling needed
bash -n avdx tests/test_avdx.sh
shellcheck avdx tests/test_avdx.sh
```

See [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md), and
[CHANGELOG.md](CHANGELOG.md).

## License

MIT — see [LICENSE](LICENSE).
