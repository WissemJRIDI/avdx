# Architecture

avdx is a single Bash script (~250 lines) with no dependencies beyond
the Android SDK. That constraint is the design: it must run on macOS
bash 3.2+ and Linux, install by copying one file, and never break
because a runtime changed.

## Flow

1. Parse arguments and validate usage **before** touching the SDK, so
   usage errors are never masked by "emulator not found".
2. Locate `emulator` (required) and `adb` (optional): `PATH` first,
   then `$ANDROID_HOME`, `$ANDROID_SDK_ROOT`, platform default SDK
   directories, then Homebrew command-line-tools locations.
3. List AVDs with `emulator -list-avds`; mark running ones by mapping
   `adb devices` serials to `adb emu avd name`.
4. Menu or subcommand translates toggles/flags to emulator arguments
   (`-no-snapshot-load`, `-wipe-data`, `-no-window`, passthrough `--`)
   and launches detached (log in `$TMPDIR`) or foreground (`exec`).
5. `stop` issues `adb emu kill` for the named or all running emulators.

## Non-goals

No daemon, no config file, no AVD creation, no snapshot management.
State lives in the SDK where it belongs; avdx only removes friction
from the launch step.

## Testing

`tests/test_avdx.sh` stubs `emulator`/`adb` binaries, so the full CLI
surface is tested in CI (Ubuntu + macOS, ShellCheck) without Android
tooling.
