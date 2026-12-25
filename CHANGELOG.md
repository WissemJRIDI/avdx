# Changelog

All notable changes to avdx are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/);
versioning follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Fixed
- Usage errors (unknown command, missing/extra arguments) are now
  reported before the Android SDK lookup, so they are no longer masked
  by "emulator not found" on machines without the SDK.

### Added
- Stub-SDK test suite (`tests/test_avdx.sh`) and GitHub Actions CI
  (Ubuntu + macOS, ShellCheck on Linux).
- CONTRIBUTING.md, SECURITY.md, .gitignore, .env.example.

## [1.0.0] - tag pending

Initial release.

### Added
- Interactive arrow-key menu for Android Virtual Devices with
  cold-boot / wipe-data / headless toggles.
- `list`, `run <name>`, and `stop [name]` subcommands.
- SDK discovery via `PATH`, `$ANDROID_HOME`, `$ANDROID_SDK_ROOT`,
  `~/Library/Android/sdk`, and `~/Android/Sdk`.
- Homebrew formula (`avdx.rb`, mirrored in the tap).

[Unreleased]: https://github.com/WissemJRIDI/avdx/compare/v1.0.0...HEAD
