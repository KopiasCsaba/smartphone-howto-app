# Git
- Nothing is GPG-signed: no `git commit -S`, no `git tag -s`, no `commit.gpgsign`/`tag.gpgsign`.
  Release tags are annotated: `git tag -a v<version> -m "Smartphone How-To <version>"`.
  Don't add signing steps to docs or scripts. (APK/AAB signing with the release key, `make sign`, is unrelated and stays.)
- Release steps: `docs/RELEASING.md`.
