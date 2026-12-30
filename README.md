<div align="center">

<img src="assets/app/ic_launcher.png" width="112" alt="Smartphone How-To app icon">

# Smartphone How-To

**The hands-on companion app to the [Smartphone How-To](https://smartphonehowto.com) video course:<br>it teaches the basics of using an Android smartphone, one small exercise at a time.**

[![License: GPL v3+](https://img.shields.io/badge/license-GPL--3.0--or--later-blue)](LICENSE)
![Android 7+](https://img.shields.io/badge/Android-7.0%2B-3ddc84?logo=android&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.50-02569B?logo=flutter&logoColor=white)
![No tracking](https://img.shields.io/badge/ads%20%C2%B7%20tracking%20%C2%B7%20accounts-none-success)
[![Sponsor](https://img.shields.io/badge/Sponsor-%E2%9D%A4-db61a2?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/KopiasCsaba)

[The course](#the-video-course) · [Download](#download) · [Features](#what-you-can-learn) · [How it works](#how-it-works) · [Engineering](#engineering-highlights) · [Building](#building-from-source)

<br>

<img src="docs/assets/appshots/1_welcome.png" width="200" alt="Welcome screen">
<img src="docs/assets/appshots/2_exercises.png" width="200" alt="List of exercises">
<img src="docs/assets/appshots/3_long_press.png" width="200" alt="Long-press exercise">
<img src="docs/assets/appshots/6_selecting_text.png" width="200" alt="Selecting text">

</div>

---

## Why it exists

For many people, the hard part of a first smartphone isn't any one app. It's everything the apps
assume you already know: the difference between a tap and a long-press, what the three dots in the
corner do, how to move the cursor, how to select and copy text, where "Share" sends things. Nobody
explains these, and practising them in a real app (where a wrong tap might send a message or
delete a photo) can be scary.

**Smartphone How-To is a safe place to practise.** Each exercise explains one idea in plain words,
then asks you to try it a few times. The app watches what you actually did and responds: it tells
you when you got it right, or that your tap was really a long-press. Nothing you do here can break
anything.

**It is at its best alongside the course.** The app is the hands-on half of the 8+ hour
[Smartphone How-To video course](https://smartphonehowto.com): the videos explain each topic in
depth, and the app lets you try it straight away and tells you whether you got it right. Watch a
topic, then practise it here.

### Who it's for

1. **People new to smartphones,** including older adults getting their first Android phone.
2. **Family members and volunteers** who teach them and want something to hand over that gives
   patient, immediate feedback, with the video course as a ready-made set of lessons to
   follow.
3. **Teachers and digital-inclusion programs** that need an ad-free, account-free tool that works
   offline.

## What you can learn

| Area | Exercises |
| --- | --- |
| **Gestures** | Tap, double-tap, long-press, drag, zoom and rotate, scrolling |
| **Screen elements** | Navigation drawer, menus, dialogs, application bars, tabs, buttons and links |
| **Feedback** | Loading and progress indicators |
| **Keyboard** | Opening and closing it, typing, special keys, keyboard pages |
| **Cursor and text** | Placing the cursor, selecting text, copy and paste |
| **Sharing** | Sending content to other apps, and receiving it from them |

Also included: a reference of **common icons** and what they mean, and the **featured apps**
covered in the course, with links to F-Droid or Google Play. Completed exercises are remembered on
the device, so learners can see their progress. Every area is explained in more depth in the
[video course](#the-video-course).

<details>
<summary><b>More screenshots</b></summary>
<br>
<p>
  <img src="docs/assets/appshots/4_scrolling.png" width="200" alt="Scrolling exercise">
  <img src="docs/assets/appshots/5_typing.png" width="200" alt="Keyboard exercise">
  <img src="docs/assets/appshots/7_common_icons.png" width="200" alt="Common icons">
  <img src="docs/assets/appshots/8_featured_apps.png" width="200" alt="Featured apps">
</p>
</details>

## How it works

The exercises check what the learner actually did instead of asking them to tick "done":

1. **Gestures are recognised.** A tap exercise also listens for double-taps and long-presses, so
   it can explain *which* gesture happened when it wasn't the one asked for.
2. **Text exercises check the result.** Selection exercises read the live text selection, and the
   copy-and-paste exercises check the clipboard and the input field, so success means the learner
   really selected, copied and pasted the right words.
3. **Sharing is real.** The app sends content through Android's own share sheet, and it registers
   as a share target that receives content from other apps, so learners practise the same flow
   they will use with photos and documents.
4. **Zoom is real.** The zoom exercise follows the pinch-zoom state of an actual image viewer.

## The video course

The app gives you the practice. The [Smartphone How-To video course](https://smartphonehowto.com)
gives you the explanations: more than 8 hours of videos on the topics the exercises cover, plus the
featured apps. For anyone learning a smartphone from scratch, or helping someone who is, watching
the course and doing the exercises alongside it is the complete experience.

**[Sign up for the course at smartphonehowto.com →](https://smartphonehowto.com)**

## Download

Get the latest APK from the [Releases](../../releases) page. F-Droid: submitted and under review
([merge request !64694](https://gitlab.com/fdroid/fdroiddata/-/merge_requests/64694)).
`smartphonehowto-<version>.apk` runs on every phone; the smaller
`smartphonehowto-<version>-arm64-v8a.apk` fits almost all current phones
(`-armeabi-v7a` is for older 32-bit phones, `-x86_64` for emulators and Chromebooks).

[<img src="docs/assets/badges/obtainium.png" height="60" alt="Get it on Obtainium">](https://apps.obtainium.imranr.dev/redirect?r=obtainium://add/https://github.com/KopiasCsaba/smartphone-howto-app)

Or, in [Obtainium](https://github.com/ImranR98/Obtainium), add
`https://github.com/KopiasCsaba/smartphone-howto-app` to get updates automatically.

Requires Android 7.0 or newer.

## Privacy

1. No ads, no analytics, no accounts.
2. The app itself sends no network requests. Links (the course website, app store pages of the
   featured apps, the feedback page) open in your browser.
3. Exercise progress is stored only on the device.

## Engineering highlights

1. **Cross-platform UI in Flutter,** with plain-language copy kept in a single vocabulary layer
   ([`lib/app/i10n/`](lib/app/i10n)), ready for translation.
2. **Zero-install toolchain.** Building needs only Docker, Make and Git. Flutter, the JDK and the
   Android SDK live in a build container; the Flutter SDK version is pinned in
   [`.flutter-version`](.flutter-version) and the base image by digest in the `Makefile`.
3. **Reproducible builds.** `make repro-check` builds the release APK twice from scratch and
   compares checksums, and `make fdroid-verify` builds the same commit with F-Droid's own tooling
   and verifies the result against it.
4. **Careful release signing.** The signing key lives in a KeePassXC database, never in the
   repository or in `.env`. It is streamed into a tmpfs inside the container, and the signing
   certificate fingerprint is pinned so that a release signed with the wrong key is refused.
5. **Minimal permissions.** The unused internet and storage permissions were removed.
6. **F-Droid ready:** Fastlane store metadata and an F-Droid build recipe
   ([`metadata/`](metadata)) are kept in the repository.

## Building from source

Building requires **Docker, Make and Git**. Release signing also requires **keepassxc-cli 2.7+**.
The container clones the Flutter SDK into a Docker volume on first use. Run `make` to see every
target.

```sh
make debug             # debug APK (signed with the persisted key in .android-debug/, back it up)
make release           # unsigned release APKs (universal + one per ABI)
make apk-path          # debug APK path, without building
make release-apk-path  # unsigned release APK paths, without building
make sign              # build and sign all production files (website APK, F-Droid APKs, Play AAB)
make fdroid-verify     # compare with F-Droid's build of HEAD using a throwaway key
make analyze           # flutter analyze
make test              # flutter test
make repro-check       # build the release APK twice from scratch and compare sha256
```

Publishing a version (bump, tag, sign, GitHub release, F-Droid) is described in
[docs/RELEASING.md](docs/RELEASING.md).

### Project layout

```text
lib/
  app/          theme, constants, plain-language vocabulary (i10n)
  bl/services/  on-device progress storage
  components/   reusable exercise widgets (gesture, selection and clipboard checkers, result cards)
  screens/      welcome, exercise list, the exercises, common icons, featured apps
assets/         exercise images and animations
docker/         build image
tools/release/  signing and F-Droid verification scripts
fastlane/       store listing text and screenshots
metadata/       F-Droid build recipe
```

## Contributing

Found a bug, or an exercise that is confusing? [Open an issue](../../issues). Feedback from people
who teach smartphone basics is especially welcome. See the [changelog](CHANGELOG.md) for what
changed in each version.

## Support

If Smartphone How-To helped you or someone you know, the best way to support it is to
[sign up for the video course](https://smartphonehowto.com) or recommend it to someone who is
getting their first smartphone. You can also support development through
[GitHub Sponsors](https://github.com/sponsors/KopiasCsaba).

## License

Smartphone How-To is free software, released under the [GPL-3.0-or-later](LICENSE) license.

Photos from [Pixabay](https://pixabay.com). All three were published there before 9 January 2019, so under
section 4 of the [Pixabay terms](https://pixabay.com/service/terms/) they are
[CC0](https://creativecommons.org/publicdomain/zero/1.0/) (public domain). They are credited in the app too
(About › View licenses):

- `assets/menu/summer.jpg`: [Larisa-K](https://pixabay.com/users/larisa-k-1107275/), [photo 276014](https://pixabay.com/photos/flowers-meadow-sunlight-summer-276014/)
- `assets/menu/winter.jpg`: [JillWellington](https://pixabay.com/users/jillwellington-334088/), [photo 624440](https://pixabay.com/photos/valentines-day-heart-cup-coffee-624440/)
- `assets/tabs/cabinet_en.jpg`: [Counselling](https://pixabay.com/users/counselling-440107/), [photo 1920437](https://pixabay.com/photos/hanging-files-file-cabinet-order-1920437/) (cropped, with labels added)
