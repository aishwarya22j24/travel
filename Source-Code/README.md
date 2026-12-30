
# Source-Code/

The Flutter application lives here. All `flutter` commands run from this folder.

```powershell
cd Source-Code
flutter pub get
flutter build web
powershell -NoProfile -ExecutionPolicy Bypass -File .\tool\serve_web.ps1
flutter run            # Android device / emulator
flutter build apk --release
```

Open [http://127.0.0.1:8080](http://127.0.0.1:8080) after starting the local
PowerShell server. It serves the web build only on this computer. Stop it with
Ctrl+C; after changing app code, run `flutter build web` again before restarting it.
The execution-policy option applies only to that PowerShell process.
For hot-reload development on a machine where Flutter can manage its build files,
use `flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8080`.

If the workspace blocks updates to `build\web`, use a fresh temporary output path:

```powershell
$webOutput = Join-Path $env:TEMP ("altitude-pack-web-" + [guid]::NewGuid().ToString("N"))
flutter build web --output $webOutput
powershell -NoProfile -ExecutionPolicy Bypass -File .\tool\serve_web.ps1 -WebRoot $webOutput
```

## Application structure

```text
lib/
  app.dart             App root and top-level MaterialApp configuration
  main.dart            Application entry point
  data/                Offline packing items, temperature bands, and recommendations
  models/              Packing items, categories, temperature bands, and suggestions
  screens/             Splash, home, temperature, recommendations, list, and about screens
  services/            Recommendation logic, separate from presentation
  theme/               Shared colors and Material theme
  widgets/             Reusable UI components shared by screens
```

Screens use services to retrieve domain data, services operate on models and data,
and reusable widgets render the results. This keeps UI, recommendation rules, and
the initial offline data source separate as the app grows.
Temperature selection uses the explicit band boundaries; Continue stays disabled
until a band is selected, and recommendations use that band's representative
temperature. Clothing suggestions are stored locally in
`lib/data/temperature_recommendations.dart`; no external API is used. The
recommendation service removes duplicate names case-insensitively and ignores
leading, trailing, and repeated spaces.
Recommendation cards expand to explain the purpose of each clothing category.
Generate a checklist from recommendations, add custom clothing by name and
category, edit item names and categories, check off packed items, and track
progress with packed/total counts, a percentage, and a progress bar. An empty
checklist displays zero progress. Search items by name and filter by all, packed,
or unpacked status. Empty names and missing categories are rejected; names that
match an existing item case-insensitively and after whitespace normalization are
not added. Regenerating replaces generated suggestions but keeps added or edited
custom items and matching checked state. Remove individual items and restore
them with the snackbar's Undo action. Reset requires confirmation. The selected
temperature range and complete checklist, including custom edits and packed
status, are saved locally as JSON with `shared_preferences` and restored when
the app opens. Missing data starts an empty list; invalid data is cleared with
a notice. Confirmed checklist resets keep the selected temperature, so its
offline default recommendations remain available. Saved data stays on this
device.
The About screen summarizes base, mid, and outer layers, footwear, and
accessories. It explains that recommendations are general references and that
weather, wind, precipitation, and activity affect clothing needs.

## Android release build

The Android toolchain was verified with Android SDK 36.0.0, Java 25, Gradle
9.5.0, and NDK 28.2.13676358. Run these commands from this folder:

```powershell
flutter clean
flutter pub get
flutter build apk --release
Copy-Item .\build\app\outputs\flutter-apk\app-release.apk ..\apk\Altitude_Pack.apk
```

The release build succeeded. The copied APK is
`../apk/Altitude_Pack.apk` (50,450,315 bytes); the original remains at
`build/app/outputs/flutter-apk/app-release.apk`. Release builds currently use
the Flutter debug signing config and are not ready for store publication.
During this build, `flutter clean` reported OneDrive file-lock warnings while
removing existing generated directories, but dependency resolution and the APK
build completed successfully.

## Starting a new project here

If this folder is empty, scaffold the app in place:

```powershell
flutter create . --project-name <your_app> --org com.example --platforms=android,web
```

