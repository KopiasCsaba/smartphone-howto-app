# Changelog

All notable changes to Smartphone How-To are listed here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/).

## [2.2.4] - 2026-12-30

### Added
- About › View licenses opens a Licenses screen that credits the three Pixabay photos used in
  the exercises first (CC0, with links to the authors and sources), with the software licenses
  one tap further. The README credits them too.

### Fixed
- The explanation cards and instructions now follow the system font size, like the titles do.
- A shared text file shows its file name under "Shared files" instead of an internal path.
- A share received while the app is open replaces the share page instead of adding another one,
  so Back leaves it at once.
- Tapping Retry in an edit field hides the hint and the Retry button again.
- Telegram no longer shows a broken F-Droid link.

## [2.2.3] - 2026-12-30

### Changed
- The per-processor APKs now use versionCode `base * 10 + ABI` (armeabi-v7a 1, arm64-v8a 2,
  x86_64 3) instead of Flutter's `ABI * 1000 + base`, as F-Droid requires. The universal APK
  and Google Play are unchanged. If you installed a 2.2.2 per-processor APK from GitHub
  (versionCode 1013, 2013 or 4013), uninstall it once before installing 2.2.3. The app itself
  is unchanged.

## [2.2.2] - 2026-12-28

### Changed
- Releases now also include one smaller APK per processor type (armeabi-v7a, arm64-v8a,
  x86_64, about 25 MB instead of 62 MB), which is what F-Droid ships. The universal APK
  is still available. The app itself is unchanged.

## [2.2.1] - 2026-12-27

### Fixed
- Common icons: the airplane mode description no longer claims that all radio communication
  is turned off (Wi-Fi and Bluetooth can be turned back on).

## [2.2.0] - 2026-12-22

First open-source release, and the first one intended for F-Droid. (2.1.0 was never published;
its changes are part of this release.)

### Added
- Source code published under GPL-3.0-or-later.
- Finished tasks in text fields are celebrated: a big checkmark pops in and stays as a faint
  watermark, the field turns green, and the phone gives a short haptic tick.
- "Enroll in the course" button on the welcome screen, linking to the video course.
- A confirmation before "Clear completed exercises" removes all progress.

### Changed
- Upgraded to the current Flutter SDK and Android toolchain.
- New application ID `com.smartphonehowto.app` (installs alongside the older Google Play
  version instead of updating it).
- Code and repository cleanup.
- Docker-based builds with a pinned Flutter SDK (`make`).
- Requires Android 7.0 or newer (was 6.0), the minimum of the current Flutter SDK.

- Keyboard open/close lesson: re-recorded animation and text for gesture navigation.
- Clearer wording ("tap" instead of "click", "navigation drawer", keyboard pages) and consistent
  screen titles.

### Fixed
- The tap exercise counts a tap immediately instead of after the double-tap delay.
- The drag exercise no longer counts a plain tap or long-press as a drag.
- The dialogs exercise requires both dialogs.
- Typing exercises accept a keyboard suggestion's trailing space, don't flag a capital first
  letter, and don't show an error while correctly deleting text.
- Long sentences in editing exercises wrap instead of being cut off.
- Completing a selection no longer reflows the text under the finger, and selection handles stay
  clear of the back gesture.
- Receiving shares: shared text is shown as text, file names are cleaned up, and the screen no
  longer says nothing was shared after earlier shares.
- Removed a dead Google Play link from the featured apps.
- The feedback link shows a message on devices without a browser.

### Removed
- The unused internet and storage permissions.
- The GitHub Sponsors card from the welcome screen.

## Earlier versions

Versions 1.0.0 to 1.0.3 (2021) and 2.0.0 to 2.0.3 (2024, a rewrite) were released as
`com.androidfromzero.app`, originally under the name "Android From Zero". They have no detailed
changelog.

[2.2.0]: ../../releases/tag/v2.2.0
