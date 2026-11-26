# FOCUSFREE
Focus better. Study freely. Free study timer and app blocker, no subscription.

## Build without a computer (phone-only)
1. Create a GitHub repo and upload this folder's contents (GitHub mobile site -> Add file -> Upload files; keep `.github/workflows/build.yml`).
2. Open the repo's Actions tab. The "Build and test" workflow runs on every push.
3. When it passes, open the run and download the `focusfree-debug-apk` artifact, unzip it, install the APK on Android.
iOS needs a Mac with Xcode; see docs/NATIVE_BLOCKING.md.

## Local setup
    flutter create --platforms=android,ios --org com.focusfree --project-name focusfree .
    flutter pub get && flutter analyze && flutter test
    flutter run
