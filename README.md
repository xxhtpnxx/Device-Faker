# Device Faker — Profile Lab 1.0

A starter Theos project with a home-screen companion app and a diagnostic-only tweak target. The app saves profile presets locally for QA/test documentation. The tweak deliberately does not hook or spoof device identity APIs.

## Requirements
- Theos + iOS SDK
- Rootless: standard Theos with rootless packaging support
- RootHide: RootHide's Theos distribution
- iOS 15.0+ deployment target; arm64/arm64e

## Build

```sh
./build-rootless.sh
./build-roothide.sh
```

Or directly:

```sh
make clean package ROOTLESS=1 FINALPACKAGE=1
make clean package ROOTHIDE=1 FINALPACKAGE=1
```

RootHide packaging is selected with `THEOS_PACKAGE_SCHEME=roothide`; RootHide's developer documentation describes that scheme and the `jbroot()` API for file paths. This starter avoids jailbreak filesystem paths, so it does not need `roothide.h`.

## Important scope
- The app's model and OS selectors are local preview labels only.
- Language and time-zone values are saved as profile metadata only.
- No system identity APIs are modified.
- The tweak is a harmless SpringBoard diagnostic load marker, not an identity spoofing engine.

## Project layout
- `App/`: UIKit companion app
- `Tweak/`: diagnostic-only Logos tweak and injection filter
- `control`: Debian package metadata
- `Makefile`: builds both targets into a package
