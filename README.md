# avdx

Interactive terminal launcher for Android Virtual Devices (AVDs).
Pick an emulator with the arrow keys, toggle cold boot / wipe / headless,
press Enter. No dependencies beyond the Android SDK — a single Bash script
(macOS bash 3.2+ and Linux).

![avdx interactive menu](docs/demo.gif)

## Install

```sh
brew install WissemJRIDI/tap/avdx
```

Or grab the script directly:

```sh
curl -fsSL https://raw.githubusercontent.com/WissemJRIDI/avdx/main/avdx -o /usr/local/bin/avdx
chmod +x /usr/local/bin/avdx
```

You need the Android SDK `emulator` binary. Without Android Studio:

```sh
brew install --cask android-commandlinetools
sdkmanager "emulator" "platform-tools" "system-images;android-34;google_apis;arm64-v8a"
```

avdx finds the SDK on your `PATH`, then `$ANDROID_HOME`, `$ANDROID_SDK_ROOT`,
`~/Library/Android/sdk`, `~/Android/Sdk`.

## Usage

```text
avdx                     Interactive menu (arrow keys / j k, enter to launch)
avdx list                List AVDs (running ones are marked)
avdx run <name> [opts]   Launch a specific AVD
avdx stop [name]         Stop one running emulator, or all if no name given
```

Options: `-c/--cold` cold boot · `-w/--wipe` wipe user data ·
`-H/--headless` no window (CI) · `-f/--foreground` keep attached ·
`-- <args...>` pass through to the emulator.

Menu keys: `↑/↓` or `k/j` move · `enter` launch · `c/w/h` toggle
cold/wipe/headless · `q` quit.

## License

MIT — see [LICENSE](LICENSE).

## Development

```sh
bash tests/test_avdx.sh   # stub-SDK tests, no Android tooling needed
```

See [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md).
