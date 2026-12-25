# avdx v1.0.1 — release notes

Patch release: SDK discovery now respects your configuration.

## Fixed

- Explicit `$ANDROID_HOME` / `$ANDROID_SDK_ROOT` is authoritative over
  `PATH` and default locations during SDK discovery. Previously a
  different SDK earlier on `PATH` could silently win.
- Homebrew formula checksum corrected to match the GitHub tarball
  (verified by re-downloading and hashing; local reproduction:
  `git archive --format=tar --prefix=avdx-1.0.1/ v1.0.1 | gzip -n | shasum -a 256`).
- `--version` reports 1.0.1.

## Install

```sh
brew install WissemJRIDI/tap/avdx
avdx
```

## Notes

- Requires the Android SDK `emulator` binary and an existing AVD.
- macOS (bash 3.2+) and Linux. MIT licensed.
