# Deep Linking Learning & Testing Plan — deep_link_lab

This project is a simple Flutter app with:
- `LayoutScreen` (Bottom Nav: Home / Search / Products / Profile)
- `ProductDetailsScreen` (takes a `productId`)
- Simple named-route routing (`AppRoutes` + `RouteGenerator` + `onGenerateRoute`)

**Right now there is zero deep linking setup** — not in Android, not in iOS, not in the Flutter code itself. We're going to build it together from scratch, step by step.

---

## 1) Core Concepts (understand these first)

### What is a Deep Link?
A URL that, instead of opening a browser, opens your app directly to a specific screen inside it — not just the home screen.

Example: instead of opening the app, tapping Products, then tapping a specific product, someone sends you a link like:
```
deeplinklab://product/42
```
Tapping it → the app opens directly on `ProductDetailsScreen` for product 42.

### Types of Deep Links

| Type | Shape | Needs a real domain? | Notes |
|---|---|---|---|
| **Custom URL Scheme** | `deeplinklab://product/42` | ❌ No | Simplest option, but if the app isn't installed the link just silently fails or the browser shows an error |
| **Android App Links** | `https://deeplinklab.app/product/42` | ✅ Yes (must be verified) | A normal https link — opens the app directly if installed, falls back to the browser if not |
| **iOS Universal Links** | `https://deeplinklab.app/product/42` | ✅ Yes (must be verified) | Same idea as Android App Links, but for iOS |

### Link-opening states (you need to test all of them)
1. **Cold start**: the app is fully closed (not even in the background)
2. **Warm/Background start**: the app is running in the background
3. **Foreground**: the app is already open in front of you

Each state can require slightly different handling in code.

### An important Flutter-specific detail
The OS (Android/iOS) is what "catches" the link and hands it to the app as a string. Flutter doesn't do this on its own — you need a package like [`app_links`](https://pub.dev/packages/app_links) to:
- Receive the link the app was launched with (cold start)
- Listen (`stream`) for any new incoming link while the app is running (warm/foreground)

Then it's on us to turn that link (a `Uri`) into in-app navigation, using the existing `AppNavigator` and `AppRoutes`.

---

## 2) The Plan (phases) — we'll go through these one at a time

- [ ] **Phase 0**: Decide on the link shapes the app will support
  - `deeplinklab://product/<id>` → opens `ProductDetailsScreen`
  - `deeplinklab://products` → opens the Products tab in `LayoutScreen`
  - `deeplinklab://home` → opens the Home tab

- [ ] **Phase 1 (Android)**: Add a Custom URL Scheme
  - Add an `intent-filter` to `AndroidManifest.xml`
  - Test with `adb shell am start -W -a android.intent.action.VIEW -d "deeplinklab://product/42"`

- [ ] **Phase 2 (iOS)**: Add a Custom URL Scheme
  - Add `CFBundleURLTypes` to `Info.plist`
  - Test with `xcrun simctl openurl booted "deeplinklab://product/42"`

- [ ] **Phase 3 (Flutter code)**: Receive the link inside the app
  - Add the `app_links` package to `pubspec.yaml`
  - Write code (in `main.dart` or a new `deep_link_service.dart`) that listens for incoming links
  - Convert the incoming `Uri` → call `AppNavigator.navigateNamedTo(...)` with the right route and arguments

- [ ] **Phase 4**: Full testing on Android and iOS
  - Cold start / Background / Foreground
  - Valid link / invalid link (id doesn't exist) / malformed link

- [ ] **Phase 5 (optional, advanced)**: Move to real Android App Links / iOS Universal Links
  - Requires a real domain (or GitHub Pages as a free option for testing)
  - Hosting `assetlinks.json` (Android) and `apple-app-site-association` (iOS)
  - Setting `autoVerify="true"` on the intent-filter and adding Associated Domains in Xcode

---

## 3) What we'll do right now

We'll start with **Phase 0 + Phase 1 (Android)** as the first concrete step:
1. Agree on the link shape (scheme will be `deeplinklab`)
2. Add the Android intent-filter
3. Test it with `adb` before writing any Flutter code — just to confirm the OS actually opens the app (even with no link handling yet)

After that we'll move on to iOS, then write the Flutter code that actually receives the link.

Say "let's start" and we'll go into Phase 1.
