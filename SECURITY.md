# Security Policy

## Supported versions

Only the latest release of avdx receives security fixes.

## Reporting a vulnerability

Please report security issues privately via GitHub's
[private vulnerability reporting](https://github.com/WissemJRIDI/avdx/security/advisories/new)
instead of opening a public issue. Include reproduction steps and the
avdx version (`avdx --version`). You should receive an acknowledgement
within a few days; please allow reasonable time for a fix before
public disclosure.

avdx is a local launcher: it runs the Android SDK `emulator`/`adb`
binaries found on your `PATH` or in your SDK directory and passes
through arguments you supply after `--`. Only run it with SDK binaries
you trust.
