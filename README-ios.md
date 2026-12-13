# Build an unsigned iPhone IPA

The web calculator is wrapped with Capacitor. Its app ID is `com.mangcapcuting.lab`; the minimum iOS target is iOS 16.

## Build on GitHub Actions (Windows-friendly)

The repository includes a GitHub Actions workflow that builds on a GitHub-hosted Mac without signing whenever changes are pushed to `main`. It can also be started manually:

1. Push this project to a GitHub repository. Use a private repository unless you intend to publish the app's source.
2. In GitHub, open **Actions → Build Unsigned iOS IPA → Run workflow**.
3. When the run completes, download the `MangCapLab-unsigned` artifact. It contains the `.ipa` and `.xcarchive`.

The workflow runs `npm run ios:build:unsigned`, which prepares the web assets, generates/synchronizes the Capacitor iOS project, and builds the unsigned package. Keep the repository private unless you intend to publish the app's source.

## Requirements for a local Mac build

- A Mac with Xcode 27 or newer and Xcode Command Line Tools.
- A current Node.js installation with npm.
- Internet access on the first build so npm and Xcode can download dependencies.

Capacitor requires macOS and Xcode to create and build its iOS project. This Windows workspace contains the web source and build scripts; the native `ios/` project is generated on the Mac.

## Build without signing

Copy the project folder to a Mac, open Terminal in the project folder, then run:

```sh
npm run ios:build:unsigned
```

The script updates `www/`, installs the pinned Capacitor packages, generates or synchronizes `ios/`, archives the Release build with code signing disabled, and creates:

- `build/ios-unsigned-<timestamp>/MangCapLab-unsigned.ipa`
- `build/ios-unsigned-<timestamp>/MangCapLab.xcarchive`

The IPA is a packaging container for later signing. It is **not installable on an iPhone until signed** with an appropriate certificate and provisioning profile. Keep the `.xcarchive` as a second artifact for Xcode workflows.

After changing `index.html`, copy the updated project to the Mac and rerun the same command; the script rebuilds `www/` and synchronizes the iOS app before archiving. The app bundle identifier is `com.mangcapcuting.lab`.
