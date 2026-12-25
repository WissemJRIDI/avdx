# Troubleshooting

## "Android emulator not found"

avdx could not find the SDK `emulator` binary. Install the SDK
command-line tools (see README Quick start) or point avdx at your SDK:

```sh
export ANDROID_HOME="$HOME/Library/Android/sdk"   # macOS
export ANDROID_HOME="$HOME/Android/Sdk"           # Linux
```

## "no AVDs found"

The SDK is installed but no virtual device exists yet:

```sh
sdkmanager "system-images;android-34;google_apis;arm64-v8a"
avdmanager create avd -n Pixel_8 -k "system-images;android-34;google_apis;arm64-v8a"
avdx list
```

## Emulator exits immediately

avdx prints the last lines of `${TMPDIR:-/tmp}/avdx-<name>.log`.
Common causes: missing system image for the AVD's ABI, another
emulator instance holding the AVD lock (try `avdx stop`), or GPU
driver issues (try `avdx run <name> -- -gpu swiftshader`).

## `stop` does nothing

`stop` needs `adb` from SDK platform-tools. Install it with
`sdkmanager "platform-tools"` and make sure it is on your `PATH` or
under `$ANDROID_HOME/platform-tools`.

## Menu does not appear

The interactive menu needs a TTY. In scripts/CI, avdx falls back to
listing AVDs; use `avdx run <name> --headless` explicitly there.
