# Dung CarSplit (DualPane repository)

Experimental rootless tweak project for researching a two-pane CarPlay interface.

## Target configuration

- Device: iPhone 7 (arm64)
- iOS: 15.8.8
- Jailbreak: Dopamine Rootless
- CarBridge: installed by the device owner
- Intended apps: YouTube + Vietmap
- Debian package: com.dung.carsplit

## Current status — prototype, not a working split-screen release

The current code contains:
- A reusable UIKit two-column layout view (DPSplitContainerView).
- A diagnostic tweak that logs process, scene, and display information.
- A Rootless Theos build configuration.
- An APT repository publishing workflow.

It does **not** yet launch, embed, or host YouTube and Vietmap as two independent CarPlay apps. The layout class only arranges two UIView instances supplied by a host; it cannot attach another app's private window or bypass CarPlay's app/scene restrictions. No installable release is published yet.

The next engineering step is to collect device logs while CarPlay and CarBridge are connected, identify the actual CarPlay host process and scene ownership, then design a supported integration point. Do not treat a successful compile as proof that split-screen works.

## Build

    make clean
    make package THEOS_PACKAGE_SCHEME=rootless

The resulting Debian package is normally written under .theos/obj/ or the project package output directory, depending on the installed Theos version. Verify the generated file and package metadata before copying it to debs/.

## APT repository

After placing a tested .deb in debs/:

    sudo apt-get update
    sudo apt-get install -y dpkg-dev bzip2
    bash scripts/build-apt-repo.sh

The GitHub Actions workflow publishes the repository when the APT files, index page, or debs/** change. Configure GitHub Pages to use GitHub Actions.

Planned Sileo source URL:
https://dungngocle1994hb-cmyk.github.io/DualPane/

This URL is not ready for installation until Pages is enabled and a tested package has been published.

## Safety

Only test video playback while parked. This independent community project is not affiliated with Apple, YouTube, Vietmap, or CarBridge.
