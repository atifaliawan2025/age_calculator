# Age Calculator – Date & Birthday

Offline-first Flutter app for exact age, birthday countdown, and local profiles.

## Features

- Exact years, months, and days (leap years, February 29, month-end dates)
- Totals in days, weeks, months, and hours
- Next birthday countdown
- Saved profiles on this device (Hive)
- Optional local birthday reminders
- Light / dark / system themes
- English, Spanish, French, Hindi
- Privacy policy and terms in Settings

## Run

```bash
flutter pub get
flutter test
flutter run
```

## Release

See `docs/store_listing.md` and `docs/release_signing.md`.

```bash
flutter build apk --release
flutter build appbundle --release
flutter build ios --release
```

Android application ID: `com.atif.calculatedage.age_calculator`  
iOS bundle ID: `com.atif.calculatedage.ageCalculator`

This repository does not publish the app to the stores.
