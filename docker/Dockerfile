# Build image: the digest-pinned cirruslabs android-sdk base plus the latest stable Android
# platform/build-tools (the newest cirruslabs tag only ships API 36). BASE_IMAGE is passed in
# by the Makefile, which pins it by digest.
ARG BASE_IMAGE
FROM ${BASE_IMAGE}
ARG ANDROID_PACKAGES
RUN yes | sdkmanager --licenses >/dev/null \
 && sdkmanager --install ${ANDROID_PACKAGES} >/dev/null \
 && ls "$ANDROID_HOME/platforms" "$ANDROID_HOME/build-tools"
