# Release signing (do not commit secrets)

## Android

1. Generate an upload keystore on your machine (example):

```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

2. Create `android/key.properties` (do **not** commit):

```
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=upload
storeFile=/absolute/path/to/upload-keystore.jks
```

3. Wire `signingConfigs` in `android/app/build.gradle.kts` to read that file for the `release` build type. Keep using debug signing only for local testing.

4. Enable Play App Signing in Play Console and upload the App Bundle.

## iOS

Signing is done in Xcode with your Apple Developer team. Flutter does not store your distribution certificate in this repo.
