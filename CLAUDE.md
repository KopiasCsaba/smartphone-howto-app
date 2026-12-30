# Git
- Nothing is GPG-signed: no `git commit -S`, no `git tag -s`, no `commit.gpgsign`/`tag.gpgsign`.
  Release tags are annotated: `git tag -a v<version> -m "Smartphone How-To <version>"`.
  Don't add signing steps to docs or scripts. (APK/AAB signing with the release key, `make sign`, is unrelated and stays.)
- A release tag must be pushed explicitly: `git push && git push origin v<version>`
  (`git push` alone doesn't send tags).
- Release steps: `docs/RELEASING.md`.
