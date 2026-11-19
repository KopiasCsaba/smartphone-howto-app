# Build image: the digest-pinned cirruslabs android-sdk base plus the latest stable Android
# platform/build-tools (the newest cirruslabs tag only ships API 36). BASE_IMAGE is passed in
# by the Makefile, which pins it by digest.
#
# The SDK is moved from the base image's /opt/android-sdk-linux to /opt/android-sdk, the
# ANDROID_HOME of the F-Droid buildserver (fdroidserver buildserver/setup-env-vars). The NDK path
# ($ANDROID_HOME/ndk/<revision>, where F-Droid's `ndk:` installs too) ends up in the native
# libraries' build-id, so it must be identical for the APK to reproduce. A real directory, not a
# symlink: CMake/clang may resolve symlinks to the real path.
ARG BASE_IMAGE
FROM ${BASE_IMAGE}
ARG ANDROID_PACKAGES
ENV ANDROID_HOME=/opt/android-sdk \
    ANDROID_SDK_ROOT=/opt/android-sdk \
    PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/opt/android-sdk/cmdline-tools/latest/bin:/opt/android-sdk/platform-tools
RUN mv /opt/android-sdk-linux /opt/android-sdk \
 && yes | sdkmanager --licenses >/dev/null \
 && sdkmanager --install ${ANDROID_PACKAGES} >/dev/null \
 && ls "$ANDROID_HOME/platforms" "$ANDROID_HOME/build-tools" "$ANDROID_HOME/ndk"
