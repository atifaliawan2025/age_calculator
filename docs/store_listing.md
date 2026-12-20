# Store listing and release checklist

The app is **not** published by completing this project. Publishing requires your Google Play and Apple Developer accounts, signing keys, and store review.

## App identity

| Field | Value |
| --- | --- |
| App title | Age Calculator – Date & Birthday |
| Android application ID | `com.atif.calculatedage.age_calculator` |
| iOS bundle ID | `com.atif.calculatedage.ageCalculator` |
| Version | 1.0.0 (build 1) |
| Category | Tools / Utilities |
| Content rating | Everyone (confirm in questionnaires) |

## Short description (Google Play, 80 characters max)

Calculate exact age, next birthday, and save profiles offline.

## Full description

Age Calculator – Date & Birthday tells you exact age in years, months, and days, plus totals in days, weeks, months, and hours.

**Features**

- Exact age with leap-year and month-end handling
- Next birthday and countdown
- Optional name on each calculation
- Save, edit, and delete multiple profiles on this device
- Optional local birthday reminders
- Light and dark themes
- English, Spanish, French, and Hindi
- Works offline for core calculations

Profiles and preferences stay on your device. Sharing, rating, and support contact use apps you choose.

## App Store subtitle / keywords

Subtitle: Exact age and birthday countdown

Keywords: age,calculator,birthday,countdown,date,leap year,offline,profile

## Privacy policy

Publish `docs/privacy_policy.md` on your website. Enter that URL in Play Console and App Store Connect. Also available in-app under Settings.

## Screenshot checklist

Capture on a current phone size (and tablet if you declare tablet support):

1. Home – date of birth and Calculate Age
2. Age result – years, months, days and totals
3. Birthday countdown
4. Saved profiles (with at least two sample profiles)
5. Settings – theme and language
6. About & Support

Dark and light variants are recommended. Do not use status-bar overlays that hide content. Follow each store’s pixel sizes.

## Store icon

Use `assets/branding/app_icon.png` (1024×1024, no alpha for iOS store icon). Android Play also accepts 512×512 high-res icon.

## Android release commands

```bash
flutter build apk --release
flutter build appbundle --release
```

Upload the **AAB** to Play Console. The APK is for sideload testing.

**Signing:** Debug signing is configured so local `--release` builds run. For Play, create an upload keystore locally, keep passwords out of Git, and configure `android/key.properties` (already gitignored if you add it) plus `signingConfigs` in `android/app/build.gradle.kts`. Prefer Play App Signing.

Do not commit keystores or passwords.

## iOS release

```bash
flutter build ios --release
```

Then in Xcode:

1. Open `ios/Runner.xcworkspace`
2. Select the Runner target → Signing & Capabilities
3. Choose your Team and enable automatically managed signing (or install a Distribution profile)
4. Product → Archive → Distribute to App Store Connect
5. Add Push? **No.** Local notifications only. Notification permission string is in Info.plist.

Apple requires a paid Apple Developer Program membership.

## Google Play Console checklist

- [ ] Create app, set default language
- [ ] High-res icon, feature graphic (1024×500), phone screenshots
- [ ] Short and full description
- [ ] Privacy policy URL
- [ ] App category: Tools
- [ ] Content rating questionnaire
- [ ] Data safety form: data stored on device; no developer collection of names/DOB; notifications optional
- [ ] Target API as required by Play
- [ ] Upload signed AAB to testing track, then production
- [ ] Replace debug signing before production

## App Store Connect checklist

- [ ] Create iOS app with bundle ID `com.atif.calculatedage.ageCalculator`
- [ ] Privacy policy URL
- [ ] App Privacy: data not collected by you; user-entered data stays on device
- [ ] Screenshots for required device sizes
- [ ] Age rating
- [ ] Export compliance (standard encryption / HTTPS only if you only use OS networking)
- [ ] Submit archive for review

## Contact and rating URLs

Replace `AboutController.supportEmail` and `iosAppId` with your real support address and App Store ID after the first iOS listing exists.
