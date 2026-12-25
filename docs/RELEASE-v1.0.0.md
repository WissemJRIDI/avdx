# avdx v1.0.0 — release notes (draft)

Launch Android emulators from your terminal: an arrow-key menu for
your AVDs with cold-boot, wipe, and headless toggles — one Bash
script, no dependencies beyond the Android SDK.

## Highlights

- Interactive menu (arrows/`j`/`k`, running emulators marked) plus
  scriptable `list`, `run <name>`, and `stop [name]` subcommands.
- SDK discovery via `PATH`, `$ANDROID_HOME`, `$ANDROID_SDK_ROOT`, and
  platform defaults; usage errors reported before SDK lookup.
- Homebrew install: `brew install WissemJRIDI/tap/avdx`.
- Stub-SDK test suite and CI on Ubuntu + macOS with ShellCheck.

## Install

```sh
brew install WissemJRIDI/tap/avdx
avdx
```

## Notes

- Requires an existing AVD; see README Quick start for one-time SDK
  and AVD setup commands.
- macOS (bash 3.2+) and Linux. MIT licensed.
