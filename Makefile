# Smartphone How-To — Docker-based Flutter/Android build
#
# No local Flutter/JDK/Android SDK required: builds run inside a digest-pinned cirruslabs
# android-sdk image. The Flutter SDK (version pinned in .flutter-version) is git-cloned once
# into a per-version named Docker volume; Gradle and pub caches live in named volumes too.
#
# Container paths mirror the F-Droid buildserver (Flutter AOT output can embed absolute
# paths, so identical paths keep builds reproducible):
#   repo        -> /home/vagrant/build/com.smartphonehowto.app
#   Flutter SDK -> /home/vagrant/build/srclib/flutter
#
# Shared/remote daemon support:
#   DOCKER_HOST  passed through to the docker CLI when set (local socket otherwise)
#   REPO_ROOT    bind-mount source as the DAEMON sees it; defaults to this directory
#
# Run `make` with no target to see this help.

ifdef DOCKER_HOST
  export DOCKER_HOST
endif

# Base pinned by digest (multi-arch index the :36 tag — the newest — pointed to on 2026-11-18).
# To bump deliberately: docker buildx imagetools inspect ghcr.io/cirruslabs/android-sdk:<tag>,
# replace the digest here, rebuild and re-verify reproducibility (make repro-check).
BASE_IMAGE      ?= ghcr.io/cirruslabs/android-sdk:36@sha256:f9b3ea9ed2b5fc9522adae82c7b4622ab7aa54207ef532c8e615a347dca08f31
# Extra SDK packages layered on top by docker/Dockerfile: latest stable API level + build-tools,
# plus what the build otherwise downloads into the throwaway container on every run:
# NDK = Flutter's default (flutter.ndkVersion), CMake 3.22.1 + platform 35 for the jni plugin
# (native libdartjni.so, pulled in by path_provider_android/shared_preferences_android).
ANDROID_PACKAGES ?= platforms;android-37.0 build-tools;37.0.0 platforms;android-35 ndk;28.2.13676358 cmake;3.22.1
BUILD_TOOLS     ?= /opt/android-sdk/build-tools/37.0.0
# Local image tag derived from its inputs, so changing any of them rebuilds it.
IMAGE           ?= smartphonehowto-build:$(shell printf '%s|%s|%s' "$(BASE_IMAGE)" "$(ANDROID_PACKAGES)" "$$(cat '$(CURDIR)/docker/Dockerfile')" | sha256sum | cut -c1-12)
FLUTTER_VERSION ?= $(shell cat "$(CURDIR)/.flutter-version")
FLUTTER_REPO    ?= https://github.com/flutter/flutter.git
FLUTTER_VOLUME  ?= smartphonehowto-flutter-$(FLUTTER_VERSION)
GRADLE_VOLUME   ?= smartphonehowto-gradle
ANDROID_DIR     ?= .android-debug
REPO_ROOT       ?= $(CURDIR)

APP_ID      := com.smartphonehowto.app
C_HOME      := /home/vagrant
C_REPO      := $(C_HOME)/build/$(APP_ID)
C_FLUTTER   := $(C_HOME)/build/srclib/flutter

APK_DIR     := build/app/outputs/flutter-apk
APP_VERSION := $(shell awk '/^version:/ {split($$2, v, "+"); print v[1]; exit}' pubspec.yaml)
DEBUG_APK   := $(APK_DIR)/smartphonehowto-$(APP_VERSION)-debug.apk
RELEASE_APK := $(APK_DIR)/app-release.apk
# Per-ABI release APKs, one Flutter build each, exactly as the F-Droid recipe builds them
# (flutter target platform:Android ABI). Flutter gives each split versionCode N*1000 + base
# (armeabi-v7a 1, arm64-v8a 2, x86_64 4).
SPLIT_ABIS  := android-arm:armeabi-v7a android-arm64:arm64-v8a android-x64:x86_64
RELEASE_AAB := build/app/outputs/bundle/release/app-release.aab

# PUB_CACHE is <repo>/.pub-cache (git-ignored), exactly like the F-Droid recipe.
# The debug keystore lives in a git-ignored project folder ($(ANDROID_DIR)/), not a volume,
# so every debug build is signed with the same key (adb install -r keeps working) and a
# `docker volume prune` can't silently replace it. Back that folder up.
# AGP finds it via ANDROID_USER_HOME: without it, it uses Java's user.home (/root as root, not
# $HOME), outside the mount, and every container generates a new key.
DOCKER_RUN = docker run --rm $(DOCKER_TTY) \
	-v "$(REPO_ROOT)":$(C_REPO) \
	-v $(FLUTTER_VOLUME):$(C_FLUTTER) \
	-v $(GRADLE_VOLUME):$(C_HOME)/.gradle \
	-v "$(REPO_ROOT)/$(ANDROID_DIR)":$(C_HOME)/.android \
	-e HOME=$(C_HOME) -e ANDROID_USER_HOME=$(C_HOME)/.android \
	-e GRADLE_USER_HOME=$(C_HOME)/.gradle \
	-e PUB_CACHE=$(C_REPO)/.pub-cache \
	-e FLUTTER_SUPPRESS_ANALYTICS=true -e TAR_OPTIONS=--no-same-owner \
	-e GIT_CONFIG_COUNT=1 -e GIT_CONFIG_KEY_0=safe.directory -e GIT_CONFIG_VALUE_0='*' \
	-e PATH=$(C_FLUTTER)/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
	-w $(C_REPO) $(IMAGE)

# Run a command in the container, then hand every file it may have written back to the owner
# of the project folder (rootful daemon: build runs as real root; rootless: chown is a no-op).
RUN = $(DOCKER_RUN) sh -c '"$$@"; rc=$$?; \
	chown -R "$$(stat -c %u:%g $(C_REPO))" $(C_REPO) $(C_HOME)/.android 2>/dev/null; \
	exit $$rc' run
FLUTTER = $(RUN) flutter --suppress-analytics

.DEFAULT_GOAL := help
.PHONY: help image flutter-sdk pub-get pub-upgrade analyze test debug release bundle repro-check fdroid-verify sign sign-bundle play-key keygen fingerprint verification-metadata clean shell apk-path release-apk-path appshots promo-record promo

help: ## Show this help
	@echo "Smartphone How-To — Docker Flutter/Android build (Flutter $(FLUTTER_VERSION))"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) \
		| awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-22s\033[0m %s\n", $$1, $$2}'
	@echo ""
	@echo "Override vars: BASE_IMAGE, ANDROID_PACKAGES, BUILD_TOOLS, IMAGE, FLUTTER_VERSION (default:"
	@echo "               .flutter-version), FLUTTER_VOLUME, GRADLE_VOLUME, ANDROID_DIR, REPO_ROOT"
	@echo "Signing vars:  KDBX (set in .env, see .env.example), KDBX_ENTRY, KDBX_ATTACHMENT, KEY_ALIAS, DNAME, ALLOW_DIRTY, SECRET_TMP,"
	@echo "               PEPK_JAR, PLAY_ENC_KEY (play-key)"

$(ANDROID_DIR):
	@mkdir -p $(ANDROID_DIR)

image: ## Build the local build image (base + latest stable Android platform/build-tools) if missing
	@docker image inspect $(IMAGE) >/dev/null 2>&1 || docker build \
		--build-arg BASE_IMAGE="$(BASE_IMAGE)" --build-arg ANDROID_PACKAGES="$(ANDROID_PACKAGES)" \
		-t $(IMAGE) docker

flutter-sdk: image | $(ANDROID_DIR) ## Clone the pinned Flutter SDK into its volume (once) and warm its cache
	$(DOCKER_RUN) sh -c 'set -e; \
	  if [ ! -x $(C_FLUTTER)/bin/flutter ]; then \
	    git clone -q --depth 1 --branch $(FLUTTER_VERSION) $(FLUTTER_REPO) /tmp/flutter; \
	    cp -a /tmp/flutter/. $(C_FLUTTER)/; \
	    flutter --suppress-analytics precache --android >/dev/null; \
	    flutter --suppress-analytics --version; \
	  fi'

pub-get: flutter-sdk ## Resolve Dart/Flutter dependencies (flutter pub get)
	$(FLUTTER) pub get

pub-upgrade: flutter-sdk ## Upgrade dependencies to the latest stable versions (pub upgrade --major-versions)
	$(FLUTTER) pub upgrade --major-versions --tighten

analyze: flutter-sdk ## Static analysis (fails on errors and warnings; infos are reported only)
	$(FLUTTER) analyze --no-fatal-infos

test: flutter-sdk ## Run unit/widget tests (flutter test)
	$(FLUTTER) test

debug: flutter-sdk ## Build the debug APK (signed with the persisted debug key)
	$(FLUTTER) build apk --debug
	@cp "$(APK_DIR)/app-debug.apk" "$(DEBUG_APK)"
	@echo ""
	@echo "==> Debug APK: $(REPO_ROOT)/$(DEBUG_APK)"

release: flutter-sdk ## Build the unsigned release APKs: universal, plus one per ABI (armeabi-v7a, arm64-v8a, x86_64) for F-Droid
	$(FLUTTER) build apk --release
	@set -e; for p in $(SPLIT_ABIS); do \
	  $(FLUTTER) build apk --release --split-per-abi --target-platform=$${p%%:*}; done
	@echo ""
	@echo "==> Release APKs (unsigned):"
	@echo "    $(REPO_ROOT)/$(RELEASE_APK)"
	@for p in $(SPLIT_ABIS); do echo "    $(REPO_ROOT)/$(APK_DIR)/app-$${p#*:}-release.apk"; done

bundle: flutter-sdk ## Build the unsigned release AAB (Google Play upload format)
	$(FLUTTER) build appbundle --release
	@echo ""
	@echo "==> Release AAB (unsigned): $(REPO_ROOT)/$(RELEASE_AAB)"

repro-check: flutter-sdk ## Build the release APK twice from scratch (in the container) and compare sha256
	$(RUN) sh -c 'set -e; \
	  rm -rf build; flutter --suppress-analytics build apk --release >/dev/null; \
	  a=$$(sha256sum $(RELEASE_APK) | cut -d" " -f1); cp $(RELEASE_APK) /tmp/first.apk; \
	  rm -rf build; flutter --suppress-analytics build apk --release >/dev/null; \
	  b=$$(sha256sum $(RELEASE_APK) | cut -d" " -f1); \
	  echo "build 1: $$a"; echo "build 2: $$b"; \
	  if [ "$$a" = "$$b" ]; then echo "==> REPRODUCIBLE"; else echo "==> DIFFERENT"; \
	    mkdir -p /tmp/a /tmp/b; cd /tmp/a; unzip -qo /tmp/first.apk; cd /tmp/b; unzip -qo $(C_REPO)/$(RELEASE_APK); \
	    diff -rq /tmp/a /tmp/b || true; exit 1; fi'

fdroid-verify: release ## Build HEAD with F-Droid's tooling (buildserver image) and verify the test-signed per-ABI `make release` APKs against it (slow, needs network)
	SPLIT_ABIS="$(SPLIT_ABIS)" IMAGE="$(IMAGE)" BUILD_TOOLS="$(BUILD_TOOLS)" REPO_ROOT="$(REPO_ROOT)" tools/release/fdroid-verify.sh

sign: release ## Sign the release APKs (universal + per-ABI) with the KeePassXC key into dist/ (needs clean tree at tag v<version>; ALLOW_DIRTY=1 for a test signing)
	IMAGE="$(IMAGE)" BUILD_TOOLS="$(BUILD_TOOLS)" REPO_ROOT="$(REPO_ROOT)" SPLIT_ABIS="$(SPLIT_ABIS)" tools/release/sign.sh

sign-bundle: bundle ## Sign the release AAB with the KeePassXC key into dist/ for Google Play (same checks as sign; ALLOW_DIRTY=1 for a test signing)
	IMAGE="$(IMAGE)" BUILD_TOOLS="$(BUILD_TOOLS)" REPO_ROOT="$(REPO_ROOT)" IN="$(RELEASE_AAB)" tools/release/sign-bundle.sh

play-key: image ## One-time: export the signing key encrypted for Play App Signing (PEPK_JAR=tmp/pepk.jar PLAY_ENC_KEY=tmp/encryption_public_key.pem)
	IMAGE="$(IMAGE)" BUILD_TOOLS="$(BUILD_TOOLS)" REPO_ROOT="$(REPO_ROOT)" PEPK_JAR="$(PEPK_JAR)" PLAY_ENC_KEY="$(PLAY_ENC_KEY)" tools/release/play-key.sh

keygen: image ## One-time: create the signing key inside the KeePassXC entry (DNAME="CN=Your Name")
	IMAGE="$(IMAGE)" BUILD_TOOLS="$(BUILD_TOOLS)" tools/release/keygen.sh "$(DNAME)"

fingerprint: image ## Pin the existing KeePassXC key for both local signing and F-Droid
	IMAGE="$(IMAGE)" BUILD_TOOLS="$(BUILD_TOOLS)" tools/release/fingerprint.sh

verification-metadata: pub-get ## Regenerate Gradle SHA-256 dependency checksums after an initial Flutter build; review the diff
	@test -x android/gradlew && test -f android/local.properties || \
		{ echo 'Run make debug first to initialize the Flutter Android project.' >&2; exit 1; }
	$(RUN) sh -ec 'cd android && ./gradlew --no-daemon --write-verification-metadata sha256 :app:assembleDebug :app:assembleRelease'
	@echo "==> Review android/gradle/verification-metadata.xml before committing it."

clean: flutter-sdk ## Remove build outputs (flutter clean)
	$(FLUTTER) clean

appshots: ## Regenerate the framed app shots (docs/assets/appshots) and the Google Play graphics (metadata/play)
	tools/appshots/run.sh
	tools/appshots/.venv/bin/python tools/appshots/play_assets.py

promo-record: ## Record the raw app clips for the promo video on the running emulator (tools/promo/raw)
	tools/promo/record.sh

promo: ## Build the Google Play promo video (dist/promo-video.mp4) from the recorded clips
	tools/promo/build.sh

apk-path: ## Print the debug APK path (no build)
	@echo "$(REPO_ROOT)/$(DEBUG_APK)"

release-apk-path: ## Print the unsigned release APK paths, universal first (no build)
	@echo "$(REPO_ROOT)/$(RELEASE_APK)"
	@for p in $(SPLIT_ABIS); do echo "$(REPO_ROOT)/$(APK_DIR)/app-$${p#*:}-release.apk"; done

shell: DOCKER_TTY := -it
shell: flutter-sdk ## Open an interactive shell in the build container
	$(DOCKER_RUN) bash
