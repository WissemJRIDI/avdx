# Contributing

Thanks for your interest in avdx.

## Development

avdx is a single Bash script (`avdx`) that must keep working on macOS
bash 3.2+ and Linux. Avoid bash 4+ features (associative arrays,
`${var,,}`, `mapfile`, etc.) and GNU-only tool flags.

## Tests

No Android SDK is needed — the test suite stubs `emulator` and `adb`:

```sh
bash tests/test_avdx.sh
bash -n avdx tests/test_avdx.sh
shellcheck avdx tests/test_avdx.sh   # if available
```

Please add a test case for any behaviour change, and keep `--help`,
the README, and `CHANGELOG.md` in sync with user-visible changes.

## Pull requests

- One focused change per PR; describe what you tested and on which OS.
- CI (Ubuntu + macOS) must pass.
