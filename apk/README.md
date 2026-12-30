# apk/

Release APKs are copied here after a build. Generated artifacts — do not edit by hand.
The current build is `Altitude_Pack.apk` (50,450,315 bytes).

```powershell
cd ..\Source-Code
flutter clean
flutter pub get
flutter build apk --release
Copy-Item .\build\app\outputs\flutter-apk\app-release.apk ..\apk\Altitude_Pack.apk
```

Install on a connected phone with `adb install -r <file>.apk`, or with
`flutter install` from `Source-Code/`.

Release builds currently use the Flutter debug signing config. Configure a
production keystore before publishing to a store.
