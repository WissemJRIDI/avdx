# Changelog

All notable changes to avdx are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/);
versioning follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.0.1] - 2026-12-25

### Fixed
- Explicit `$ANDROID_HOME` / `$ANDROID_SDK_ROOT` now wins over `PATH`
  during SDK discovery, so a stray SDK on `PATH` cannot shadow the
  configured one (this also un-shadowed the stub SDK in macOS CI).
- Homebrew formula checksum corrected to the GitHub release tarball.


## [1.0.0] - 2026-12-25

Initial release.

### Added
- Interactive arrow-key menu for Android Virtual Devices with
  cold-boot / wipe-data / headless toggles and running markers.
- `list`, `run <name>`, and `stop [name]` subcommands, with
  `-- <args>` passthrough to the emulator.
- SDK discovery via `PATH`, `$ANDROID_HOME`, `$ANDROID_SDK_ROOT`,
  `~/Library/Android/sdk`, `~/Android/Sdk`, and Homebrew
  command-line-tools locations.
- Homebrew formula (`avdx.rb`, mirrored in the tap).
- README with demo GIF, architecture/troubleshooting docs, MIT LICENSE.
- Stub-SDK test suite (`tests/test_avdx.sh`) and GitHub Actions CI
  (Ubuntu + macOS, ShellCheck, local-link check).
- CONTRIBUTING.md, SECURITY.md, issue/PR templates, .gitignore,
  .env.example.

### Fixed
- Usage errors (unknown command, missing/extra arguments) are reported
  before the Android SDK lookup, so they are not masked by
  "emulator not found" on machines without the SDK.

[Unreleased]: https://github.com/WissemJRIDI/avdx/compare/v1.0.1...HEAD
[1.0.1]: https://github.com/WissemJRIDI/avdx/releases/tag/v1.0.1
[1.0.0]: https://github.com/WissemJRIDI/avdx/releases/tag/v1.0.0
