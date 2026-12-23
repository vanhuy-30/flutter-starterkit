# Flutter Starter Kit

A Flutter starter project focused on Clean Architecture, Riverpod, Firebase, multi-environment flows, and a comprehensive atomic design system. This repository is designed to help teams bootstrap applications quickly, maintain high code quality, and scale with confidence.

---

## Highlights

- Clean Architecture and MVVM pattern utilizing Riverpod.
- GoRouter navigation integrated with custom route guards and deep link support.
- Ready-made screens in light and dark: onboarding, login, sign-up, forgot password, home, search, notifications, profile, about and legal pages.
- Atomic design system (atoms to organisms) in which one line changes the brand color of the whole app.
- Built-in support for localization, onboarding flows, biometrics, and caching strategies (Hive, SharedPreferences, SecureStorage).
- Opt-in service wrappers for Firebase Cloud Messaging, Remote Config, Analytics, and Performance Monitoring.
- Multi-environment configurations using `.env` files (`main_dev`, `main_stg`, `main_prod`).
- Comprehensive tooling scripts and an optional pre-commit hook for consistent code quality.

---

## Architecture & Layers

- **app/**: Contains the bootstrap logic (`AppBootstrap`), application lifecycle handlers, global Riverpod providers, and the router/guards configuration.
- **core/**: Houses environment configurations (`Env`, `AppConfig`), networking implementations (Dio API client and interceptors), centralized error handling, dependency injection setup, and core services (analytics, push notifications, remote configuration, storage, biometrics, background tasks, etc.).
- **features/**: Modular domain implementations (authentication, onboarding, home, tasks, search, notifications, settings). Each feature encompasses its own data, domain, and presentation layers along with corresponding Riverpod view models.
- **shared/**: Contains the atomic design system and the shared pages (splash, not found).
- **entrypoints**: Entry files `main.dart`, `main_dev.dart`, `main_stg.dart`, and `main_prod.dart` that load the respective `.env` files and execute the application bootstrap flow.

---

## Folder Structure

```text
lib/
├── app/                 # Bootstrap, routes, global providers, lifecycle
├── core/                # Configs, env, DI, network, services, utils
├── features/            # Domain modules (auth, onboarding, settings, ...)
├── shared/              # Design system, shared pages
├── main.dart            # Default (production) entry point
├── main_dev.dart
├── main_stg.dart
└── main_prod.dart

assets/
├── icons/
├── translations/
└── env/                 # .env.dev, .env.staging, .env.production (untracked)

branding/                # Sources of the splash screen and app icon, not in the app

test/
├── helpers/             # pumpApp, which starts the whole app in a test
└── unit/                # Core, router, pages and feature logic
```

---

## Core Capabilities

- **State Management**: Clean Architecture principles paired with MVVM and Riverpod.
- **Firebase Services**: Remote Config, Cloud Messaging, Analytics, and Performance tracking. Not initialized until you add your own Firebase project.
- **Security**: Biometric authentication, secure storage, API rate limiting, and request retry mechanisms.
- **Data Persistence**: Integrated with Hive, SharedPreferences, and SecureStorage for robust cache management.
- **File Handling**: Downloading, uploading and managing files in the folders of the app.
- **Performance & Monitoring**: Logging with export, background tasks, and application lifecycle management.
- **UI/UX Infrastructure**: Dynamic theming, localization, splash screens, illustrations drawn in the theme colors, shimmer effects, cached images, auto-sizing text, and OTP input formatting.

---

## Environments Configuration

`AppBootstrap.run` loads one `.env` file before anything else starts. The files are untracked, so create them once per clone:

```bash
./scripts/setup_env.sh
```

It copies `assets/env/.env.example` to the files below and never overwrites one that exists. On Windows, run it from Git Bash or copy the files by hand.

| Flavor | Entry point | Env file | `ENV` value |
|--------|-------------|----------|-------------|
| `dev` | `lib/main_dev.dart` | `assets/env/.env.dev` | `dev` |
| `stg` | `lib/main_stg.dart` | `assets/env/.env.staging` | `staging` |
| `prod` | `lib/main_prod.dart` | `assets/env/.env.production` | `production` |

```env
API_URL=https://dev-api.example.com
ENV=dev
```

These files are bundled into the app, so anyone can read them from a release build. Do not put secrets in them.

Always pass the flavor together with its entry point:

```bash
flutter run --flavor dev -t lib/main_dev.dart
flutter run --flavor stg -t lib/main_stg.dart
flutter run --flavor prod -t lib/main_prod.dart
```

---

## Quick Start

### Requirements

- Flutter, at the version in `.fvmrc`. With [FVM](https://fvm.app) installed, `make setup` installs it; prefix the commands below with `fvm`.
- **Android**: Android Studio or the Android SDK. The minimum Android version is 7.0 (API 24). Any recent JDK can start the build. Gradle then runs on JDK 21, and downloads it if you do not have it.
- **iOS**: macOS with Xcode and CocoaPods. The minimum iOS version is 15.0.

### Steps

1. **Clone the repository and set it up**
   ```bash
   git clone https://github.com/vanhuy-30/flutter-starterkit.git
   cd flutter-starterkit
   make setup
   ```
   Without `make`: run `./scripts/setup_env.sh`, then `flutter pub get`.

2. **Run the application**
   ```bash
   flutter run --flavor dev -t lib/main_dev.dart
   ```
   Sign-in uses mock data, so any email and valid password work.

3. **After changing annotated models**, regenerate the code
   ```bash
   make gen-code
   ```

### Make it yours

- **App ID**: replace `com.example.flutter_starter_kit` in `android/app/build.gradle` (and the Kotlin package) and `com.example.flutterStarterKit` in the Xcode project.
- **Name**: change `app_name` in `assets/translations`, `app_name` in `android/app/build.gradle`, and `DISPLAY_NAME` in the `.xcconfig` files in `ios`.
- **Brand color**: change `appBrand` in `lib/shared/design_system/theme/app_brand.dart`. See [Themes](#themes).
- **Logo**: `AppLogo` in `lib/shared/design_system/art/block_art.dart` draws the logo inside the app. Return your own image or SVG from it.
- **Splash screen**: replace the `splash_logo` images in `branding`, set the light and dark background in `pubspec.yaml`, then run `dart run flutter_native_splash:create`.
- **App icon**: replace `app_icon.png` and `app_icon_foreground.png` in `branding`, then see [App icon](#app-icon).
- **Sample data**: tasks and notifications come from `SampleTaskRepository` and `SampleNotificationRepository`, which keep them in memory. Return your own repository from `taskRepositoryProvider` and `notificationRepositoryProvider`.
- **Terms and privacy policy**: the texts in `assets/translations` (`terms_*` and `privacy_*`) are placeholders. Replace them before you publish.
- **iOS device builds**: create `ios/Flutter/Signing.local.xcconfig` (untracked) with `DEVELOPMENT_TEAM = YOUR_TEAM_ID`.
- **Languages**: see [Languages](#languages).
- **Android release builds**: they are signed with the debug key. Add your own signing config before you publish.
- **API**: replace the mock calls in `AuthRepositoryImpl`. `AuthInterceptor` refreshes tokens with `POST /refresh`; change `refreshPath` if your API differs.
- **Firebase**: run `flutterfire configure`, then call `FirebaseService.initialize()` in `AppBootstrap`.
- **Deep links**: go_router opens them. Change the scheme and domain in `AndroidManifest.xml` and `Info.plist`. For universal links on iOS, also add the Associated Domains capability in Xcode, which needs a paid Apple Developer account.

---

## State Management

- Global providers are located in `lib/app/providers` and feature-specific providers in `features/**/presentation/state`.
- The kit runs on Riverpod 3. Existing notifiers use `StateNotifierProvider`, which Riverpod keeps in `package:flutter_riverpod/legacy.dart`. Prefer `NotifierProvider` for new code, as in `ThemeNotifier`.
- Override dependencies when necessary using `ProviderScope`.
- Designed to integrate seamlessly with the internal design system widgets and GoRouter navigation.

## Dependency Injection

The architecture utilizes Riverpod providers for dependency injection. Core providers are defined in `lib/core/di/di_providers.dart`:

```dart
// Core service providers
final dioClientProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: appConfig.baseUrl));
  dio.interceptors.addAll([
    AuthInterceptor(
      dio: dio,
      storage: ref.watch(secureStorageServiceProvider),
      onSessionExpired: () => ref.read(sessionExpiredProvider.notifier).state++,
    ),
    if (appConfig.enableLogging) LoggingInterceptor(),
  ]);
  return dio;
});

final apiServiceProvider = Provider<ApiService>((ref) {
  final dio = ref.watch(dioClientProvider);
  return ApiService(dio, baseUrl: appConfig.baseUrl);
});

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

// Feature providers can use core providers via ref.watch()
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return AuthRepositoryImpl(apiService);
});
```

---

## Primary Packages

| Domain | Packages |
|---------|----------|
| State Management | `flutter_riverpod` |
| Networking | `dio`, `retrofit`, `json_serializable`, `connectivity_plus` |
| Storage | `hive_ce`, `hive_ce_flutter`, `shared_preferences` |
| Localization | `easy_localization` |
| User Interface | `material_ui`, `google_fonts`, `shimmer`, `cached_network_image`, `flutter_svg`, `auto_size_text`, `pinput` |
| Firebase | `firebase_core`, `firebase_remote_config`, `firebase_messaging`, `firebase_analytics`, `firebase_performance` |
| Infrastructure | `go_router`, `flutter_dotenv`, `workmanager`, `upgrader`, `flutter_local_notifications` |
| Security | `local_auth`, `flutter_secure_storage` |

---

## Feature Services Reference

These services are opt-in: nothing starts them until you call them.

### App Update Service
```dart
final updateService = AppUpdateService();

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return updateService.buildUpgradeWrapper(
      child: MaterialApp.router(
        routerConfig: ref.watch(appRouterProvider),
      ),
    );
  }
}
```

### Biometric & Secure Storage Services
```dart
final authenticated = await BiometricService().authenticate();
// Or with a dialog that lets the user retry:
final confirmed = await BiometricAuthDialog.show(context);

final storage = ref.read(secureStorageServiceProvider);
await storage.saveAccessToken('token');
```

### File Service
```dart
final fileService = FileService();

// Saved in the documents folder of the app, which needs no permission.
await fileService.downloadFile(
  url: 'https://example.com/file.pdf',
  fileName: 'document.pdf',
);

await fileService.uploadFile(
  filePath: '/path/to/document.pdf',
  url: 'https://example.com/upload',
);
```

### Cache Service
```dart
final cacheService = CacheService();
await cacheService.initialize();

await cacheService.setData<String>(
  key: 'key',
  value: 'value',
  expiration: const Duration(hours: 1),
);
final data = await cacheService.getData<String>(key: 'key');
await cacheService.clearCache();
```

### Performance Service
```dart
final performanceService = PerformanceService();
final user = await performanceService.measure('load_user', loadUser);
```

### Background Task Service
```dart
final backgroundService = BackgroundTaskService();
await backgroundService.initialize();

// The work itself goes in callbackDispatcher, which runs in its own isolate.
await backgroundService.registerPeriodicTask(
  taskName: BackgroundTaskService.syncDataTask,
  frequency: const Duration(hours: 1),
);
```

### Analytics Service
```dart
final analyticsService = AnalyticsService();
await analyticsService.logScreenView(screenName: 'HomeScreen');
await analyticsService.logEvent(
  name: 'button_click',
  parameters: {'button_id': 'submit'},
);
```

### Error Messages
```dart
try {
  // Executable code
} catch (e) {
  // Translated, without technical details
  context.showSnackBar(ErrorHandler.getMessageFromError(e));
}
```

### Additional Utilities
Further helper classes for rate limiting, request retries, and application lifecycle tracking are available in the `lib/core/services/` directory.

---

## Design System & Navigation

- **Riverpod Global State**: Found in `lib/app/providers/app_providers.dart` and `features/**/presentation/state`.
- **Navigation & Guards**: Implemented using GoRouter under `lib/app/routes`. The app stays on the splash page until the saved session is read. `RouteGuard` redirects to onboarding or login when needed; add pages that need a signed-in user to its `_protectedRoutes`.
- **Atomic Components**: Accessible internally at `lib/shared/design_system`. Includes `AppTheme`, standardized colors, typography, buttons (atoms), formatting blocks (molecules), and complex layouts (organisms).
- **Data Stores**: Use `SecureStorageService` for tokens, `HiveService` for standard caching, and `PreferencesService` for application settings such as the theme.

### Themes

The user picks light, dark or the theme of the device in the settings.

- The neutral colors stay the same for every app. Only the brand color changes, in `lib/shared/design_system/theme/app_brand.dart`:
  ```dart
  const appBrand = AppBrand.emerald; // blue, emerald, violet, orange or rose
  ```
  For your own color, add an `AppBrand` there and to `AppBrand.values`. `test/unit/app/app_brand_test.dart` then checks that it is readable in both themes.
- The font is Be Vietnam Pro, set in `app_typography.dart`. `google_fonts` downloads it on first use. To use it offline, add the font files to your assets, as the package describes.
- Use the text styles of the theme, and `weight` to change the weight:
  ```dart
  Text('Total', style: context.text.titleLarge);
  Text('Total', style: context.text.bodyLarge.weight(FontWeight.w600));
  ```
- In debug builds, **Profile > Components** shows every component on one page.
- The other colors are in `app_colors.dart`.
- Widgets read them from the active theme, so they work in both. Avoid fixed colors such as `Colors.white`:
  ```dart
  Icon(Icons.info, color: context.colors.primary);
  Icon(Icons.check, color: context.statusColors.success);
  ```
- `test/unit/app/app_theme_test.dart` checks the text contrast of every page in both themes. Add your pages there.

### App icon

The kit does not include an icon generator. To create the icons for all platforms from `branding`, add [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) to your dev dependencies, configure `image_path: branding/app_icon.png` and `adaptive_icon_foreground: branding/app_icon_foreground.png`, and run it.

### Languages

The app starts in the language of the device, and the user can change it in the settings.

- Texts are in `assets/translations`. Use `context.tr('key')` in widgets, so they follow a change of language, and `'key'.tr()` where there is no `BuildContext`.
- To add a language, create its file in `assets/translations`, add it to `appLanguages` in `lib/core/configs/app_languages.dart`, and to `CFBundleLocalizations` in `ios/Runner/Info.plist`.
- `test/unit/core/translations_test.dart` fails when a key is missing in a language or no longer used.

---

## Available Scripts

| Operation | Command / Location | Description |
|-----------|--------------------|-------------|
| Setup | `make setup` | Creates the env files and installs dependencies. |
| Pre-commit Hook | `make hooks` | Optional. Formats staged files, runs `flutter analyze`, and flags prints/TODOs. |
| Code Analysis | `flutter analyze` | Executes internal lint rules via `analysis_options.yaml`. |
| Run Test Suites | `./test_coverage.sh` | Runs all tests and writes `coverage/lcov.info`, plus an HTML report if `lcov` is installed. |
| Generate Assets | `make gen-code` | Runs build_runner to generate the Retrofit, Freezed and Hive code. |
| Watch Definitions | `make gen-code-watch` | Development watch mode for code generation. |
| Android Build | `make build-apk FLAVOR=dev` | Compiles APK target (`dev`, `stg`, or `prod`). |
| iOS Build | `make build-ipa FLAVOR=dev` | Compiles IPA target (`dev`, `stg`, or `prod`) on macOS endpoints. |

**Usage Examples:**
```bash
make gen-code
make gen-code-watch
make build-apk FLAVOR=stg
make build-ipa FLAVOR=prod
```

---

## Testing Implementation

- `test/helpers/pump_app.dart`: Starts the whole app with real translations, signed in or not.
- `test/unit/`: Core, router and feature logic, with fakes for storage and the network.
- `test/unit/app/app_list_tile_test.dart`: Test of a single widget.

```bash
flutter test
```

---

## License

This project is licensed under the [MIT License](LICENSE).
Contributions are welcome. Please run `make hooks` once, and make sure documentation strings are maintained when issuing pull requests.
