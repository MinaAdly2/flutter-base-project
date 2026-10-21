# Flavors

The app has three flavors: `development`, `staging` and `production`.

| Flavor      | Android applicationId                          | iOS bundle ID                              | Display name             | Banner |
|-------------|------------------------------------------------|--------------------------------------------|--------------------------|--------|
| development | `com.example.flutter_base_project.development` | `com.example.flutterBaseProject.development` | Flutter Base Project-dev | red    |
| staging     | `com.example.flutter_base_project.staging`     | `com.example.flutterBaseProject.staging`     | Flutter Base Project-stg | yellow |
| production  | `com.example.flutter_base_project`             | `com.example.flutterBaseProject`             | Flutter Base Project     | hidden |

The IDs, names and URLs above are placeholders. See [Manual steps](#manual-steps).

## Run

```sh
flutter run --flavor development --target lib/main_development.dart
flutter run --flavor staging     --target lib/main_staging.dart
flutter run --flavor production  --target lib/main_production.dart
```

The same commands work for Android and iOS. Add `-d <device-id>` to pick a device and `--release` for a release build. In VS Code, use the configurations in `.vscode/launch.json`.

## Build

```sh
flutter build apk       --flavor <flavor> --target lib/main_<flavor>.dart
flutter build appbundle --flavor <flavor> --target lib/main_<flavor>.dart
flutter build ipa       --flavor <flavor> --target lib/main_<flavor>.dart
```

## Where things live

- **Flavor settings (Dart):** `lib/flavor_config/environment/<flavor>_flavor_config.dart` sets the base URL, bloc log, network log, requests inspector and banner color for each flavor.
- **Reading settings:** `AppConfigUtils` (`lib/flavor_config/app_config_utils.dart`).
- **Base URLs:** `ApiKeys` (`lib/core/network/api_keys.dart`).
- **Entry points:** `lib/main_<flavor>.dart` each call `mainCommon()` in `lib/main_common.dart`.
- **Android:** `productFlavors` in `android/app/build.gradle.kts`. Icons for each flavor are in `android/app/src/<flavor>/res/mipmap-*/`.
- **iOS:**
  - Build configurations `Debug-<flavor>`, `Release-<flavor>` and `Profile-<flavor>` in the Runner target set `PRODUCT_BUNDLE_IDENTIFIER`, `APP_DISPLAY_NAME` and `ASSETCATALOG_COMPILER_APPICON_NAME`.
  - Schemes `development`, `staging` and `production` are in `ios/Runner.xcodeproj/xcshareddata/xcschemes/`.
  - Icons for each flavor are in `ios/Runner/Assets.xcassets/AppIcon-<flavor>.appiconset`.

## Manual steps

- [ ] **Base URLs:** replace the placeholder URLs in `lib/core/network/api_keys.dart`.
- [ ] **Android application IDs:** replace the placeholders in `productFlavors` in `android/app/build.gradle.kts`. Keep the `.development` and `.staging` suffixes. Leave `namespace` and the `MainActivity` package as they are.
- [ ] **iOS bundle IDs:** In Xcode, go to Runner target → Build Settings and set the bundle ID for all 9 configurations. You can also edit `PRODUCT_BUNDLE_IDENTIFIER` in `ios/Runner.xcodeproj/project.pbxproj` directly. iOS bundle IDs can't contain underscores.
- [ ] **App display name:**
  - Android: `app_name` in `android/app/src/main/res/values/strings.xml`.
  - iOS: `APP_DISPLAY_NAME` in the Runner build settings, set for each configuration.
- [ ] **Android icons:** replace the placeholder icons in `android/app/src/<flavor>/res/mipmap-*/`. They are copies of the main icon for now.
- [ ] **iOS icons:** replace the placeholder icons in `ios/Runner/Assets.xcassets/AppIcon-<flavor>.appiconset/`. They are copies of `AppIcon` for now.
- [ ] **iOS signing:**
  1. Open `ios/Runner.xcworkspace` on a Mac.
  2. Go to Runner → Signing & Capabilities.
  3. Set the development team and a provisioning profile for each bundle ID.
  4. Register the 3 bundle IDs in the Apple Developer portal.
- [ ] **Android release signing:** add a real `signingConfig` in `android/app/build.gradle.kts`. Release builds use the debug key for now.
- [ ] **Verify iOS:** iOS hasn't been built yet. On a Mac, run this for each flavor:
  ```sh
  flutter build ios --debug --no-codesign --flavor <flavor> -t lib/main_<flavor>.dart
  ```
- [ ] **CocoaPods:** do this only if a Podfile is ever generated. The project uses Swift Package Manager, so there is no Podfile now. If `ios/Podfile` appears, map the configurations in it:
  ```ruby
  project 'Runner', {
    'Debug-development' => :debug, 'Debug-staging' => :debug, 'Debug-production' => :debug,
    'Profile-development' => :release, 'Profile-staging' => :release, 'Profile-production' => :release,
    'Release-development' => :release, 'Release-staging' => :release, 'Release-production' => :release,
  }
  ```
- [ ] **Widget test:** replace the default counter test in `test/widget_test.dart`. It is out of date and fails. A new test needs to call a flavor's `setFlavorConfig()` and `setupDependencyInjection()` before it pumps `MyApp`.
- [ ] **Firebase:** later. Add a config for each flavor, for example in the `ios/config/<flavor>/` folders.
