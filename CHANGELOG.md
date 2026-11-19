# Changelog

All notable changes to Smartphone How-To are listed here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/).

## [2.1.0] - Unreleased

First open-source release, and the first one intended for F-Droid.

### Changed
- Upgraded to the current Flutter SDK and Android toolchain.
- New application ID `com.smartphonehowto.app` (installs alongside the older Google Play
  version instead of updating it).
- Code and repository cleanup.
- Docker-based builds with a pinned Flutter SDK (`make`).
- Requires Android 7.0 or newer (was 6.0), the minimum of the current Flutter SDK.

### Removed
- The unused internet and storage permissions.

### Added
- Source code published under GPL-3.0-or-later.

## Earlier versions

Versions 1.0.0 to 1.0.3 (2021) and 2.0.0 to 2.0.3 (2024, a rewrite) were released as
`com.androidfromzero.app`, originally under the name "Android From Zero". They have no detailed
changelog.

[2.1.0]: ../../releases/tag/v2.1.0
