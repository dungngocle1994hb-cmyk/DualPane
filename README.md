# DualPane

An independent CarPlay split-screen tweak project.

## Target device

- iPhone 7 (iPhone9,3)
- iOS 15.8.8
- Dopamine Rootless
- CarBridge installed
- Intended use: two CarPlay apps side-by-side (initial target: YouTube + Vietmap)

## Current status

**Repository/bootstrap stage — not installable yet.**

This repository currently contains the project documentation and APT publishing scaffold. It does not yet contain a working CarPlay split-screen implementation or a release `.deb`. Do not add this repository to Sileo expecting an installable tweak until a tested package has been published.

## Planned release pipeline

1. Implement and test the CarPlay scene/window integration on the target iPhone.
2. Build a rootless `iphoneos-arm64` package with Theos.
3. Generate the APT `Packages`, `Packages.bz2`, and `Release` indexes.
4. Publish the repository through GitHub Pages.
5. Test adding the published URL in Sileo.

Theos rootless builds install under `/var/jb` and use the `iphoneos-arm64` package architecture. See the [Theos rootless documentation](https://theos.dev/docs/rootless).

## Planned Sileo source URL

`https://dungngocle1994hb-cmyk.github.io/DualPane/`

This URL is a target only; it is not live until GitHub Pages is configured and a valid APT repository is published.

## Safety

Video playback should only be used while the vehicle is parked safely. The project is independent and is not affiliated with Apple or CarBridge.
