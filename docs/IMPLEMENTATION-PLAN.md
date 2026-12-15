# DualPane implementation plan

## Why the tweak is not a simple UI resize

CarPlay applications are hosted through iOS scene/window infrastructure. Showing two independently running apps requires more than placing two views next to each other: the implementation must coordinate CarPlay scenes, app lifecycle, input routing, display geometry, and app foreground/background behavior.

## Required engineering stages

1. **Device and runtime inventory**
   - Record exact iPhone model identifier, iOS build, Dopamine version, CarBridge version, and CarPlay head-unit resolution.
   - Capture logs while launching one bridged app and then a second app.
2. **API and compatibility research**
   - Identify the CarBridge scene/window integration points available on the installed version.
   - Inspect public/private CarPlay interfaces on iOS 15.8.8.
   - Confirm whether both app scenes can remain active and receive independent touch input.
3. **Prototype**
   - Create a minimal two-pane host with explicit left/right app selection.
   - Add safe fallback to normal CarPlay if a scene cannot be created.
4. **Validation**
   - Test YouTube and Vietmap separately, then together.
   - Check orientation, touch mapping, audio focus, app suspension, disconnect/reconnect, and respring.
5. **Release**
   - Build a rootless package for `iphoneos-arm64`.
   - Verify package dependencies and install/uninstall behavior.
   - Publish the package and APT indexes only after on-device testing.

## Current blocker

No on-device diagnostic logs or verified CarBridge integration points have been supplied yet. A working dual-app implementation must not be guessed from a generic tweak template. The repository therefore deliberately does not ship a dummy/no-op package.
