# Releasing

Maintainer notes for publishing a new Smartphone How-To version. Everything here runs from the repo root.

The host needs only `docker`, `make`, `git` and `keepassxc-cli` (KeePassXC 2.7 or newer). Flutter,
the JDK and the Android SDK live in the build container; `zipalign`, `apksigner` and `keytool` also
run only inside it, with the key material streamed in through stdin into a tmpfs.

## One-time setup

1. Create or choose a KeePassXC database **outside the checkout**. If `.env` is absent, copy
   `.env.example` to `.env`. Set `KDBX` to the database path. The file is gitignored and should
   contain only paths and names. Enter the master password at the prompt, never in `.env`.
2. Choose one signing setup:
   1. New key: `make keygen DNAME="CN=Your Name"` creates the `smartphonehowto-release` entry if
      missing, stores the PKCS#12 key as `smartphonehowto-release.p12` and uses the entry password
      as the keystore password. The certificate name is public. Back up the database immediately.
   2. Existing key: set the entry, attachment and alias in `.env` if different from the defaults,
      then run `make fingerprint`. Do not generate a replacement for a published key.
3. Both commands read back the attachment and pin the public certificate in
   `tools/release/signing-cert.sha256` and `AllowedAPKSigningKeys` in `metadata/com.smartphonehowto.app.yml`.
   Review and commit both files. The commands refuse to overwrite a different pin. `make sign`
   checks that both pins and the actual APK signer agree.
4. Optional local check: `ALLOW_DIRTY=1 make sign` uses the real key but always produces a
   `-dirty.apk` test file. `make fdroid-verify` uses a throwaway key instead.

## Releasing a new version

Example: 2.1.0 (versionCode 10) → 2.2.0 (versionCode 11).

1. Start from a clean tree on the branch you release from.
2. `pubspec.yaml`: set `version: 2.2.0+11`. The part after `+` is the Android versionCode; it must
   always grow, or Android won't install the APK as an update.
3. `CHANGELOG.md`: add a `## [2.2.0] - YYYY-MM-DD` section above the previous one (or replace
   `Unreleased` with the date if the section already exists).
4. `fastlane/metadata/android/en-US/changelogs/11.txt` (named after the new versionCode): a short
   "what's new" text for F-Droid, max 500 characters. F-Droid ships one APK per ABI and looks the
   text up by each APK's versionCode, so put the same text in `111.txt`, `112.txt` and `113.txt`
   too (`11.txt` is for the universal APK).
5. `metadata/com.smartphonehowto.app.yml`: replace the three `Builds:` entries (one per ABI) with
   new ones: change versionName, the versionCodes (`10 * 11 + 1`, `+ 2`, `+ 3`, the
   values `android/app/build.gradle.kts` gives the `--split-per-abi` APKs) and `commit: v2.2.0`, and update `CurrentVersion` /
   `CurrentVersionCode` (the highest one, `113`). Once the app is in fdroiddata, its bot does this automatically from new tags
   (`UpdateCheckMode: Tags`, versions read from `pubspec.yaml`); this copy is the reference.
6. Commit: `git commit -am "release: 2.2.0"` (add the new changelog file first).
7. Tag that commit: `git tag -a v2.2.0 -m "Smartphone How-To 2.2.0"` (annotated, not
   GPG-signed). The tag must be exactly `v<version>`.
8. `make sign`. It builds every production file unsigned (the universal APK, one APK per ABI with
   exactly the commands of the F-Droid recipe, and the AAB) and signs them all into `dist/` after
   one master password prompt:
   1. `smartphonehowto-2.2.0.apk`: universal, for the website and the GitHub release;
   2. `smartphonehowto-2.2.0-armeabi-v7a.apk`, `-arm64-v8a.apk`, `-x86_64.apk`: for F-Droid (GitHub
      release assets);
   3. `smartphonehowto-2.2.0.aab`: for Google Play.

   It refuses to run if the tree is dirty, HEAD isn't at tag `v<version>` (or a later commit that
   only changes `tools/`, docs or store metadata), an input is already signed, or a signer
   certificate doesn't match the pinned one. Nothing in `dist/` is replaced unless all five pass.
   `ALLOW_DIRTY=1 make sign` is for local tests only: it writes `-dirty` files that must never be
   published.
9. Push the commits **and the tag**: `git push && git push origin v2.2.0`. `git push` alone
   doesn't send tags. Without the tag, the GitHub release can't be created from it, F-Droid's
   build of `commit:` fails, and the fdroiddata bot (`UpdateCheckMode: Tags`) never sees the version.
10. On GitHub, create a release from tag `v2.2.0` **as a draft**, paste the changelog section, and
    upload the files below; publish only after all are uploaded. Releases of this repository are
    immutable: once published, assets can't be added or replaced, so a forgotten file means a new
    version. Upload all four
    `dist/smartphonehowto-2.2.0*.apk` files under exactly those names. Each F-Droid build's `binary:`
    URL downloads its per-ABI APK from there, and F-Droid only publishes it if its own build of the
    same tag is identical. The universal APK is for direct downloads (and Obtainium) only.
11. For the first F-Droid submission, copy `metadata/com.smartphonehowto.app.yml` into fdroiddata's
    `metadata/` directory. In that copy replace each build's `commit: v2.2.0` with the full commit
    ID from `git rev-parse 'v2.2.0^{commit}'` (adjust for the actual release tag). Keep the pinned
    `AllowedAPKSigningKeys` and submit the metadata in a merge request to fdroiddata.

## Google Play

Google Play accepts only App Bundles (AAB) for new apps and always signs the APKs it serves itself
(Play App Signing). The app uses the **same** release key on Play as on GitHub and F-Droid, so
installs from any channel can update each other. One exception: F-Droid's per-ABI APKs carry
versionCode `base * 10 + N` (e.g. 122), while Play and the universal GitHub APK carry the base
(e.g. 12). So GitHub/Play → F-Droid updates work, but Play cannot update an F-Droid install
(Android refuses a lower versionCode) unless the user uninstalls first. Play therefore holds a copy of this key (uploaded
encrypted, once), and the same key is also the upload key.

Store texts live in `metadata/play/en-US/` (`title.txt`, `short_description.txt`,
`full_description.txt`), the feature graphic in `metadata/play/en-US/images/featureGraphic.png`;
the phone screenshots are the framed app shots in `docs/assets/appshots/` (9:16, as Play requires).
`make appshots` regenerates both image sets. The privacy policy URL is
`https://smartphonehowto.com/privacy/#app`.

One-time key upload:

1. In Play Console, open Test and release > App integrity > App signing (or the signing step of the
   first release), choose to use your own key, "Export and upload a key from Java keystore", and
   download `pepk.jar` and the encryption public key into `tmp/`.
2. `make play-key PEPK_JAR=tmp/pepk.jar PLAY_ENC_KEY=tmp/encryption_public_key.pem`. It checks the
   KeePassXC key against the pinned certificate and writes `dist/play-signing-key.zip`, encrypted
   for Google. Upload that file on the same page.

Every release (after the steps above, at the release commit or a later one that only changes
tooling, docs or metadata):

1. `make sign` (release step 8) also writes the signed AAB, `dist/smartphonehowto-<version>.aab`.
2. Upload the `.aab` in Play Console, release notes from
   `fastlane/metadata/android/en-US/changelogs/<versionCode>.txt`.

## Checking reproducibility

F-Droid builds the tagged commit itself, copies the signature from the APK on GitHub onto its own
unsigned build, and publishes only if that verifies. So the unsigned APK must come out bit-for-bit
the same on every build.

1. Locally: `make repro-check` (universal APK), or for the per-ABI APKs: `make clean release`, save
   `build/app/outputs/flutter-apk/app-*-release.apk`, then `make clean release` again and compare (`sha256sum`, or `diffoscope` for details). Both must match.
2. F-Droid side: `make fdroid-verify` (commit first; it builds `HEAD`). It runs
   `tools/release/fdroid-verify.sh`, which:
   1. signs the three per-ABI `make release` APKs with a throwaway test key (never the release key);
   2. in F-Droid's buildserver image (`registry.gitlab.com/fdroid/fdroidserver:buildserver-trixie`,
      pinned by digest, with a pinned fdroidserver commit) sets up the layout fdroiddata's CI uses
      (`metadata/`, `srclibs/flutter.yml`, `/home/vagrant/build/...`), with the recipe pointed at
      `HEAD`, the local repo, the test-signed APKs as the builds' `binary:` (served over local https) and the
      test key as `AllowedAPKSigningKeys`;
   3. runs `fdroid fetchsrclibs` and `fdroid build --test --on-server --no-tarball` for all three
      versionCodes: F-Droid builds each APK, copies the signature from the matching test-signed APK
      onto its unsigned build and verifies
      it, then checks the signer;
   4. prints both unsigned sha256 sums per ABI and `VERIFIED` (all three) or `NOT VERIFIED`.

   It needs network and is slow (the first run took about 2 hours, most of it the Flutter clone
   and the NDK download). Output: `tmp/fdroid-verify/` (`fdroid-build.log`, both APKs). If it
   fails, compare the APKs with `diffoscope`. Differences from production: no fdroid
   bootstrap-buildserver gitconfig, and the source comes from the local clone instead of GitHub.

The `make` container uses the same paths as the F-Droid buildserver
(`/home/vagrant/build/com.smartphonehowto.app`, `/home/vagrant/build/srclib/flutter`,
`/opt/android-sdk` with the NDK in `ndk/28.2.13676358`), because Flutter release builds and the
native libraries embed absolute paths.

## Gradle dependency checksums

`make verification-metadata` runs Gradle's SHA-256 checksum generation for the Android debug and
release variants. On a fresh checkout, run `make debug` first so Flutter creates `android/gradlew`
and `android/local.properties`. Review `android/gradle/verification-metadata.xml` before committing:
these are dependency checksums, not the APK signing fingerprint. Use `make sign` for a release.

## Updating Flutter

1. Write the new version (a tag of github.com/flutter/flutter, e.g. `3.50.0`) into `.flutter-version`.
   `make` and the F-Droid recipe both read it; the recipe uses the `flutter@stable` srclib and runs
   `git -C $$flutter$$ checkout -f $(cat .flutter-version)`, so `metadata/` needs no change.
2. `make pub-get`, commit the updated `pubspec.lock` (F-Droid runs `pub get --enforce-lockfile`).
3. Build and check reproducibility as above.

## Updating the build image

The build image is built locally (`make image`, run automatically by every build target) from two
inputs in the `Makefile`:

1. `BASE_IMAGE`: `ghcr.io/cirruslabs/android-sdk:<tag>` pinned by digest. To bump it, take the new
   digest (`docker buildx imagetools inspect ghcr.io/cirruslabs/android-sdk:<tag>`) and replace it.
2. `ANDROID_PACKAGES`: SDK packages `docker/Dockerfile` installs on top (platform and build-tools of
   the latest stable API level, the NDK Flutter uses by default, CMake for the jni plugin). The
   Dockerfile also moves the SDK to `/opt/android-sdk`, the F-Droid buildserver's `ANDROID_HOME`,
   because the NDK path ends up in the native libraries.

The local tag (`smartphonehowto-build:<hash>`) is derived from `BASE_IMAGE`, `ANDROID_PACKAGES` and
the Dockerfile, so changing any of them builds a new image. If the build-tools version changes,
also update `BUILD_TOOLS` in the `Makefile` (the signing targets pass it to `tools/release/*.sh`;
the default in `tools/release/common.sh` is only a fallback). Check it exists:
`docker run --rm <image> ls /opt/android-sdk/build-tools`. Then run `make repro-check` and
`make fdroid-verify`.
