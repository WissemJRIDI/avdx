#!/usr/bin/env bash
# avdx tests using stub emulator/adb binaries — no Android SDK required.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
AVDX="$ROOT/avdx"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
FAIL=0
check() { # check <desc> <expected-exit> <pattern> <output>
  local desc=$1 want=$2 pat=$3 out=$4 got=$5
  if [[ $got -eq $want && $out == *"$pat"* ]]; then
    echo "ok - $desc"
  else
    echo "FAIL - $desc (exit $got, want $want; output: $out)"; FAIL=1
  fi
}
run() { OUT="$("$@" 2>&1)"; CODE=$?; }

# Stub SDK: emulator lists two AVDs and echoes its args; adb reports one running.
mkdir -p "$TMP/sdk/emulator" "$TMP/sdk/platform-tools"
cat > "$TMP/sdk/emulator/emulator" <<'EOS'
#!/usr/bin/env bash
if [[ ${1:-} == -list-avds ]]; then printf 'Pixel_8\nINFO | ignored\nTablet\n'; exit 0; fi
echo "emulator-args: $*"
EOS
cat > "$TMP/sdk/platform-tools/adb" <<'EOS'
#!/usr/bin/env bash
case "$*" in
  devices) printf 'List of devices attached\nemulator-5554\tdevice\n' ;;
  *"emu avd name") echo Pixel_8 ;;
  *"emu kill") echo OK ;;
esac
EOS
chmod +x "$TMP/sdk/emulator/emulator" "$TMP/sdk/platform-tools/adb"
export ANDROID_HOME="$TMP/sdk" ANDROID_SDK_ROOT="" HOME="$TMP"
# Isolate from any real SDK on the runner PATH (macOS images ship one).
export PATH="/usr/bin:/bin"

run "$AVDX" --help;          check "help" 0 "Usage:" "$OUT" "$CODE"
run "$AVDX" --version;       check "version" 0 "avdx 1.0.1" "$OUT" "$CODE"
run "$AVDX" bogus;           check "unknown command" 1 "unknown command: bogus" "$OUT" "$CODE"
run "$AVDX" --nope;          check "unknown option" 1 "unknown option" "$OUT" "$CODE"
run "$AVDX" run;             check "run without name" 1 "usage: avdx run" "$OUT" "$CODE"
run "$AVDX" list extra;      check "list with arg" 1 "takes no arguments" "$OUT" "$CODE"
run "$AVDX" list;            check "list marks running" 0 "Pixel_8  (running)" "$OUT" "$CODE"
[[ $OUT == *Tablet* && $OUT != *INFO* ]] || { echo "FAIL - list contents"; FAIL=1; }
run "$AVDX" run Nope;        check "unknown AVD" 1 "unknown AVD 'Nope'" "$OUT" "$CODE"
run "$AVDX" run Pixel_8 -c -H -f -- -gpu swiftshader
check "run foreground args" 0 "emulator-args: -avd Pixel_8 -no-snapshot-load -no-window -gpu swiftshader" "$OUT" "$CODE"
run "$AVDX" stop Pixel_8;    check "stop named" 0 "Stopped Pixel_8" "$OUT" "$CODE"
run "$AVDX" stop Tablet;     check "stop not running" 0 "No matching" "$OUT" "$CODE"

# No SDK anywhere: clear, actionable error (usage errors still win, tested above).
run env PATH=/usr/bin:/bin ANDROID_HOME=/nonexistent ANDROID_SDK_ROOT=/nonexistent HOME="$TMP" "$AVDX" list
check "missing SDK" 1 "Android emulator not found" "$OUT" "$CODE"

exit $FAIL
