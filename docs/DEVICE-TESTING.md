# Device validation checklist

This document is for the first on-device diagnostic pass. It does not enable split-screen.

## Before testing

- Confirm the target is the iPhone 7 running the stated iOS build.
- Confirm Dopamine Rootless and CarBridge are working normally.
- Keep a backup and know how to remove the test package from Sileo.
- Test only while the vehicle is parked.

## Build and install the diagnostic package

From the repository root on Ubuntu with Theos installed:

    make clean
    make package THEOS_PACKAGE_SCHEME=rootless

Inspect the package before installing:

    dpkg-deb -I .theos/obj/*.deb
    dpkg-deb -c .theos/obj/*.deb

Install the resulting package using Sileo's local .deb installation or copy it to the device and use dpkg. Do not install a package if its architecture or package identifier is unexpected.

## Capture logs over USB on Ubuntu

Install libimobiledevice tools:

    sudo apt-get update
    sudo apt-get install -y libimobiledevice-utils

Check that the device is detected:

    idevice_id -l

Capture a log while launching CarBridge and connecting CarPlay:

    idevicesyslog | grep -i -E 'DungCarSplit|DualPane|CarPlay|CarBridge|SpringBoard|scene|display'

Save the output to a text file and review it for private information before sharing. Do not include passwords, Apple IDs, serial numbers, or unrelated personal messages.

## What to report

1. Whether CarPlay connects normally with the diagnostic package installed.
2. Whether the phone's Home Screen and other apps still work normally.
3. The log lines containing [DungCarSplit], scene, and display.
4. The exact app bundle identifiers for the installed YouTube and Vietmap apps, if available from a package inspector.

## Rollback

Remove Dung CarSplit from Sileo and respring. If the UI becomes unstable, reboot and re-enable the Dopamine jailbreak only after the device is responsive.

## Interpretation

The diagnostic build only records scene and display state. It does not create a second app window, mirror another app, bypass CarPlay restrictions, or alter CarBridge. Logs are needed before selecting a safe host integration point.
