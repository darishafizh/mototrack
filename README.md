# MotoTrack

A cross-platform Flutter app for motorcycle owners to track mileage, get oil-change reminders based on accumulated KM, and find nearby repair shops (bengkel motor) using the Google Places API.

> **Status:** Phase 1 (local-only). User authentication and cloud sync are out of scope.

---

## Features

- **Multi-motor management** — register multiple motorcycles per device. Each motor stores brand/model/year, initial odometer reading, and an oil change interval (default 2000 / 2500 / 3000 KM for matic / sport / trail; user-overridable).
- **Trip tracking** — manual start/stop trip recording. Distance is accumulated using the Haversine formula on GPS snapshots (every ~5 seconds). On stop, the trip's distance is added to the active motor's odometer.
- **Oil change reminder** — every trip update recomputes status:
  - **Aman** (green): more than 500 KM remaining
  - **Segera** (amber): ≤ 500 KM remaining
  - **Ganti Sekarang** (red): 0 KM or fewer (overdue)
  Local push notifications fire when the status crosses into Segera or Ganti Sekarang.
- **Service log** — manual log of oil changes / tune-ups / other service entries. Recording an oil change updates the motor's `lastOilChangeKm` automatically.
- **Bengkel terdekat** — searches Google Places "Nearby Search" within 5 km for `car_repair` results matching "bengkel motor", shown as a list **and** on Google Maps. Tapping a result opens external Google Maps for navigation.

The app works fully offline except for the Bengkel screen, which requires network and a Places API key.

---

## Tech stack

| Concern | Package |
| --- | --- |
| Framework | Flutter (latest stable, tested on 3.27.x) |
| Language | Dart 3.6+ |
| State management | `flutter_riverpod` |
| Routing | `go_router` |
| Local DB | `drift` + `sqlite3_flutter_libs` |
| Location | `geolocator` |
| Maps + Places | `google_maps_flutter` + Google Places HTTP API |
| Notifications | `flutter_local_notifications` |

All versions are pinned in [`pubspec.yaml`](./pubspec.yaml) (and locked via `pubspec.lock`).

---

## Project structure

```
lib/
├── main.dart                    # App entry point.
├── app/
│   ├── providers.dart           # Top-level Riverpod providers (DB, repos, services).
│   ├── router.dart              # GoRouter configuration + onboarding redirect.
│   └── theme.dart               # Material 3 theme.
├── core/
│   ├── database/                # Drift database, tables, generated code.
│   ├── env.dart                 # Reads PLACES_API_KEY / MAPS_API_KEY from --dart-define.
│   ├── location/                # geolocator wrapper + pure Haversine helper.
│   └── notifications/           # flutter_local_notifications wrapper.
└── features/
    ├── motor/
    │   ├── data/                # MotorRepository over Drift.
    │   ├── domain/              # MotorType + default intervals.
    │   └── presentation/        # ManageMotors / EditMotor screens, MotorSelector.
    ├── trip/                    # TripRepository, ActiveTripController, history screen.
    ├── service_log/             # OilStatus pure function, repository, screen.
    ├── bengkel/                 # PlacesApi client + map/list screen.
    └── home/                    # Home, onboarding, settings screens.
test/
└── unit/
    ├── haversine_test.dart
    ├── oil_status_test.dart
    └── database_test.dart
```

---

## Setup

### 1. Install Flutter

Install the [latest stable Flutter SDK](https://docs.flutter.dev/get-started/install) (3.27.x or newer). Verify with:

```bash
flutter --version
flutter doctor
```

### 2. Get dependencies & generate Drift code

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

The second command generates `lib/core/database/app_database.g.dart`. Re-run it whenever you change a Drift table definition.

### 3. Configure API keys

Both Google Maps and Places require an API key. They can use the **same key** if you enable both products on it. Create one at the [Google Cloud Console](https://console.cloud.google.com/google/maps-apis/credentials), then enable:

- **Maps SDK for Android**
- **Maps SDK for iOS**
- **Places API** (legacy / Nearby Search endpoint)

> Restrict the key to the package name `com.darishafizh.mototrack` for Android and to the Places API for HTTP requests. **Do not commit your key to version control.**

The keys are passed at compile-time via `--dart-define` and via Gradle/xcconfig settings — the app never hard-codes them.

#### Run the app (debug)

```bash
flutter run \
  --dart-define=PLACES_API_KEY=YOUR_PLACES_KEY \
  --dart-define=MAPS_API_KEY=YOUR_MAPS_KEY \
  -PMAPS_API_KEY=YOUR_MAPS_KEY
```

The `-P` flag forwards the Maps key to Gradle, which substitutes it into `AndroidManifest.xml` via the `${MAPS_API_KEY}` placeholder.

#### iOS

The Maps key is read by `AppDelegate.swift` from the `MAPS_API_KEY` Info.plist value, which is populated from the Xcode build setting `MAPS_API_KEY`. Pass it through:

```bash
flutter run -d <ios-device> \
  --dart-define=PLACES_API_KEY=YOUR_PLACES_KEY \
  --dart-define=MAPS_API_KEY=YOUR_MAPS_KEY
```

For App Store builds add the key to `ios/Flutter/Release.xcconfig` (do **not** commit it) or inject it via your CI's secret store.

#### Android release build

```bash
flutter build apk \
  --dart-define=PLACES_API_KEY=YOUR_PLACES_KEY \
  --dart-define=MAPS_API_KEY=YOUR_MAPS_KEY \
  -PMAPS_API_KEY=YOUR_MAPS_KEY
```

### 4. (Optional) `.env`

Copy [`.env.example`](./.env.example) to `.env` for your local reference. The app **does not** read `.env` directly; you still need to pass the values via `--dart-define`. A small helper is to wrap the run command:

```bash
set -a; source .env; set +a
flutter run \
  --dart-define=PLACES_API_KEY="$PLACES_API_KEY" \
  --dart-define=MAPS_API_KEY="$MAPS_API_KEY" \
  -PMAPS_API_KEY="$MAPS_API_KEY"
```

---

## Running tests

```bash
flutter test
```

Unit tests cover:

- The Haversine distance function (`test/unit/haversine_test.dart`)
- The oil-change status state machine (`test/unit/oil_status_test.dart`)
- Drift repositories backed by an in-memory SQLite database (`test/unit/database_test.dart`)

Static analysis:

```bash
flutter analyze
```

---

## Data model

See [`lib/core/database/tables.dart`](./lib/core/database/tables.dart) for the canonical Drift schema. Summary:

- **Motor** — `id`, `name`, `brand`, `model`, `year`, `odometerInitial`, `odometerCurrent`, `oilChangeInterval`, `lastOilChangeKm`, `lastOilChangeDate`, `createdAt`.
- **Trip** — `id`, `motorId` (FK → Motor), `startTime`, `endTime`, `distanceKm`, `start{Lat,Lng}`, `end{Lat,Lng}`.
- **ServiceLog** — `id`, `motorId` (FK → Motor), `type` ("oil_change" / "tune_up" / "other"), `date`, `odometerAtService`, `notes?`, `shopName?`.

Foreign keys are enforced via `PRAGMA foreign_keys = ON` so deleting a motor cascades to its trips and service logs.

### Migrations

`AppDatabase.schemaVersion` starts at `1`. When you change the schema:

1. Bump `schemaVersion`.
2. Add a step in `MigrationStrategy.onUpgrade`.
3. Re-run codegen.

---

## Implementation notes

- During an active trip the app uses `LocationAccuracy.high` and a 5-meter `distanceFilter`. GPS snapshots are kept in memory only — only the aggregated distance is persisted.
- The active-trip stream is cancelled the moment the user taps *Selesai*, so battery use returns to normal as soon as the trip ends.
- All API keys live exclusively in compile-time configuration. There is no runtime path that prints, logs, or persists them.
- Permission failures are surfaced inline (a card on the active-trip screen) so the user can fix them without leaving the app.

---

## Out of scope (Phase 2)

- User authentication / cloud sync (Firebase / Supabase)
- Social features and sharing
- Parts catalog / e-commerce
- In-app payments
