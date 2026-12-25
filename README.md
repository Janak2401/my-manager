# My Manager

Personal subscription and money manager for Android. Data stays on the phone; there is no server.

Scope, behaviour and build phases: [docs/build-plan.md](docs/build-plan.md).

```
flutter run      # run on a connected phone
flutter test     # run the tests
flutter analyze  # static checks
```

## Release build

```
flutter build apk --release --target-platform android-arm64
```

The signed app is `build/app/outputs/flutter-apk/app-release.apk`. Copy it to the phone and open it to install. It installs over the version already there and keeps the data, as long as both are signed with the same key.

Raise `version` in `pubspec.yaml` for every release, including the number after the `+` (for example `1.0.1+2`).

Signing needs `android/key.properties` and the key file it points to. `android/create-signing-key.ps1` made both. Neither belongs in git, and losing the key or its password means uninstalling the app to update it.
