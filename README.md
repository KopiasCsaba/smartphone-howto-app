# Smartphone How-To

[![License: GPL v3+](https://img.shields.io/badge/license-GPL--3.0--or--later-blue)](LICENSE)
![Android 7+](https://img.shields.io/badge/Android-7%2B-3ddc84?logo=android&logoColor=white)
[![Sponsor](https://img.shields.io/badge/Sponsor-%E2%9D%A4-db61a2?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/KopiasCsaba)

**Learn the basics of an Android smartphone by doing, one small exercise at a time.**

Smartphone How-To is the free companion app of the [Smartphone How-To](https://smartphonehowto.com)
video course. Each exercise explains one idea in plain words (what a long-press is, how to
select text, what the three dots in the corner do), then lets you try it a few times. The app
checks what you did and tells you when you got it right, or that your tap was actually a
long-press. It works without the course too: hand it to someone who is new to smartphones.

## What you can learn

1. **Gestures:** tap, double-tap, long-press, drag, zoom and rotate, scrolling.
2. **The navigation drawer.**
3. **Menus.**
4. **Dialogs.**
5. **Application bars.**
6. **Tabs.**
7. **Buttons.**
8. **Feedback indicators:** loading and progress.
9. **The keyboard:** opening and closing it, typing, special keys, keyboard pages.
10. **The cursor:** placing it, selecting text, copy and paste.
11. **Sharing:** sending content to other apps and receiving it.

Plus a reference of **common icons** and the **featured apps** covered in the course.

## Download

Get the latest APK from the [Releases](../../releases) page.
F-Droid: coming soon.

[<img src="docs/assets/badges/obtainium.png" height="60" alt="Get it on Obtainium">](https://apps.obtainium.imranr.dev/redirect?r=obtainium://add/https://github.com/KopiasCsaba/smartphonehowto-companion-app)

Or, in [Obtainium](https://github.com/ImranR98/Obtainium), add `https://github.com/KopiasCsaba/smartphonehowto-companion-app`.

<p>
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/1_welcome.png" width="135" alt="Welcome screen">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/2_exercises.png" width="135" alt="List of exercises">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/3_long_press.png" width="135" alt="Long-press exercise">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/4_scrolling.png" width="135" alt="Scrolling exercise">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/5_typing.png" width="135" alt="Keyboard exercise">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/6_selecting_text.png" width="135" alt="Selecting text">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/7_common_icons.png" width="135" alt="Common icons">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/8_featured_apps.png" width="135" alt="Featured apps">
</p>

## Privacy

1. No ads, no analytics, no accounts.
2. The app itself sends no network requests. Links (the course website, app store pages of the
   featured apps, the feedback page) open in your browser.
3. Exercise progress is stored only on the device.

## Building

Requirements on the host: **docker, make and git only**. No local Flutter, Dart, JDK or Android
SDK is used: every target (build, analyze, test, pub, clean, shell, reproducibility check) runs
inside the pinned build container, and the container clones the Flutter SDK into a Docker volume
itself on first use. Run `make` to see every target.

```sh
make debug        # debug APK (signed with the persisted key in .android-debug/, back it up)
make release      # unsigned release APK
make analyze      # flutter analyze
make test         # flutter test
make repro-check  # build the release APK twice from scratch and compare sha256
```

The Flutter SDK version is pinned in [`.flutter-version`](.flutter-version) and the build image by
digest in the `Makefile`, so builds are repeatable. Publishing a version (bump, tag, sign, GitHub
release, F-Droid) is described in [docs/RELEASING.md](docs/RELEASING.md).

## Contributing

Found a bug, or an exercise that is confusing? [Open an issue](../../issues). See the
[changelog](CHANGELOG.md) for what changed in each version.

## Support

If Smartphone How-To helped you or someone you know, you can support its development through
[GitHub Sponsors](https://github.com/sponsors/KopiasCsaba).

## License

[GPL-3.0-or-later](LICENSE)
