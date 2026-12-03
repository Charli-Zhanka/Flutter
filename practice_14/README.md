# Users App

A Flutter REST Client for viewing and managing users.

## Features
- View users
- Search users
- Offline cache
- Fake data mode
- API error handling

## Screenshots
- Main screen
- User details screen
- Offline mode
- Error state

## Getting Started

Install dependencies:

```bash
flutter pub get
```

Run with fake data:

```bash
flutter run --dart-define=USE_FAKES=true
```

Run with production environment:

```bash
flutter run --dart-define-from-file=env/prod.json
```

## Architecture
- `core/` — application configuration and environment
- `features/users/` — user models and repository
- `features/profile/` — profile and settings
- `features/` — application screens and logic
- `test/` — automated tests

## Tests

10 tests passed.

## Release

[Download the latest release](https://github.com/Charli-Zhanka/Flutter/releases)

## Built With
- Flutter
- Dart
- Provider
