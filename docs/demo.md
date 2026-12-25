# Demo assets

| Asset | Spec | Source |
|---|---|---|
| `demo.gif` | 960x540, <5 MB, dark terminal, dummy AVD names | real terminal capture (tmux) against a stub SDK |
| `assets/social-preview.png` | 1280x640 | generated; set in repo Settings -> Social preview |

`demo.gif` is a real interaction capture, not an illustration: the actual
`avdx` script ran in a terminal against a stub Android SDK (`emulator`
lists `Pixel_8` / `Pixel_Tablet` / `Wear_OS_Large` and sleeps on launch;
`adb` reports `Pixel_8` running). The sequence moves with the arrow key,
toggles cold boot (`c`) and headless (`h`), launches, then runs
`avdx list` and `avdx stop Pixel_8`. Captions are burned in and say the
SDK is a stub; no real emulator was booted and no personal paths appear.
A captioned MP4 of the same capture is kept with the release bundles.
`demo.tape` remains as an alternative VHS regeneration route.
