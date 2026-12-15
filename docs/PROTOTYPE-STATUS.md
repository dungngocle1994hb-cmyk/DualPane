# DualPane prototype status

## Implemented in 0.1.0 source

- Theos rootless package metadata for arm64.
- An original UIKit split-container view that lays out two supplied views side by side.
- Runtime diagnostics that log connected UIKit scenes and available displays.

## Not implemented yet

The current prototype does **not**:
- launch YouTube or Vietmap,
- obtain or embed their independent app windows,
- create a second CarPlay scene,
- route touch input independently to two apps,
- provide a usable CarPlay split-screen experience.

A split container is only the visual layout primitive. The missing critical part is a verified iOS 15.8.8 / CarBridge integration that supplies two live app surfaces. Guessing private CarPlay selectors or window ownership would risk SpringBoard crashes and a nonfunctional package.

## Next device-test requirement

On the target iPhone, capture logs while:
1. connecting CarPlay,
2. launching one CarBridge app (YouTube),
3. returning to CarPlay and launching Vietmap,
4. disconnecting CarPlay.

The logs must identify which process owns the CarPlay scene and whether both app surfaces remain active. Redact device identifiers before sharing logs.

Do not publish this prototype as a finished Sileo release.
