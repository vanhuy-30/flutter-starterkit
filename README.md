# Flutter Starter Kit

A Flutter starter project focused on Clean Architecture, Riverpod, Firebase, multi-environment flows, and a comprehensive atomic design system. This repository is designed to help teams bootstrap applications quickly, maintain high code quality, and scale with confidence.

---

## Highlights

- Clean Architecture and MVVM pattern utilizing Riverpod.
- GoRouter navigation integrated with custom route guards and deep link support.
- Atomic design system (atoms to organisms) featuring theme switching and design tokens.
- Built-in support for localization, onboarding flows, biometrics, and caching strategies (Hive, SharedPreferences, SecureStorage).
- Opt-in service wrappers for Firebase Cloud Messaging, Remote Config, Analytics, and Performance Monitoring.
- Multi-environment configurations using `.env` files (`main_dev`, `main_stg`, `main_prod`).
- Comprehensive tooling scripts and an optional pre-commit hook for consistent code quality.

---

## Architecture & Layers

- **app/**: Contains the bootstrap logic (`AppBootstrap`), application lifecycle handlers, global Riverpod providers, and the router/guards configuration.
- **core/**: Houses environment configurations (`Env`, `AppConfig`), networking implementations (Dio API client and interceptors), centralized error handling, dependency injection setup, and core services (analytics, push notifications, remote configuration, storage, security, background tasks, etc.).
- **features/**: Modular domain implementations (e.g., authentication, onboarding, home, settings, search). Each feature encompasses its own data, domain, and presentation layers along with corresponding Riverpod view models.
- **shared/**: Contains the atomic design system, reusable mixins (cache, biometrics, update), common UI components (splash, not-found pages), and shared view models.
- **entrypoints**: Entry files `main.dart`, `main_dev.dart`, `main_stg.dart`, and `main_prod.dart` that load the respective `.env` files and execute the application bootstrap flow.

---

## Folder Structure

```text
lib/
├── app/                 # Bootstrap, routes, global providers, lifecycle
├── core/                # Configs, env, DI, network, services, utils
├── features/            # Domain modules (auth, onboarding, settings, ...)
├── shared/              # Design system, mixins, shared pages/viewmodels
├── main.dart            # Default (production) entry point
├── main_dev.dart
├── main_stg.dart
└── main_prod.dart

assets/
├── animations/
├── icons/
├── images/
├── translations/
└── env/                 # .env.dev, .env.staging, .env.production (untracked)

test/
├── unit/                # Core, router and feature logic
└── widget_test.dart
```

---

## Core Capabilities

- **State Management**: Clean Architecture principles paired with MVVM and Riverpod.
- **Firebase Services**: Remote Config, Cloud Messaging, Analytics, and Performance tracking. Not initialized until you add your own Firebase project.
- **Security**: Biometric authentication, secure storage, JWT handling, API rate limiting, and request retry mechanisms.
- **Data Persistence**: Integrated with Hive, SharedPreferences, and SecureStorage for robust cache management.
- **File Handling**: Utilities for managing file permissions, path resolution, and generic file downloading/uploading.
- **Performance & Monitoring**: Code-quality hooks, background task execution, and application lifecycle management.
- **UI/UX Infrastructure**: Dynamic theming, localization, splash screens, loading animations (Lottie), shimmer effects, cached images, auto-sizing text, and OTP input formatting.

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
- **Splash screen**: replace `splash_logo.png` and `branding.png` in `assets/images`, then run `dart run flutter_native_splash:create`.
- **iOS device builds**: create `ios/Flutter/Signing.local.xcconfig` (untracked) with `DEVELOPMENT_TEAM = YOUR_TEAM_ID`.
- **Android release builds**: they are signed with the debug key. Add your own signing config before you publish.
- **API**: replace the mock calls in `AuthRepositoryImpl`. `AuthInterceptor` refreshes tokens with `POST /refresh`; change `refreshPath` if your API differs.
- **Firebase**: run `flutterfire configure`, then call `FirebaseService.initialize()` in `AppBootstrap`.
- **Universal links on iOS**: change the domain in `DeepLinkConfig`, then add the Associated Domains capability in Xcode. It needs a paid Apple Developer account.

---

## State Management

- Global providers are located in `lib/app/providers` and feature-specific providers in `features/**/presentation/state`.
- The kit runs on Riverpod 3. Existing notifiers use `StateNotifierProvider`, which Riverpod keeps in `package:flutter_riverpod/legacy.dart`. Prefer `NotifierProvider` or code-generated providers for new code.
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
| State Management | `flutter_riverpod`, `riverpod_generator` |
| Networking | `dio`, `retrofit`, `json_serializable`, `connectivity_plus` |
| Storage | `hive_ce`, `hive_ce_flutter`, `shared_preferences`, `flutter_secure_storage` |
| Localization | `easy_localization` |
| User Interface | `material_ui`, `google_fonts`, `shimmer`, `cached_network_image`, `flutter_svg`, `auto_size_text`, `calendar_date_picker2`, `lottie` |
| Firebase | `firebase_core`, `firebase_remote_config`, `firebase_messaging`, `firebase_analytics`, `firebase_performance` |
| Infrastructure | `go_router`, `flutter_dotenv`, `app_links`, `workmanager`, `upgrader`, `flutter_local_notifications` |
| Security & System | `local_auth`, `permission_handler`, `device_info_plus`, `package_info_plus`, `jwt_decoder` |

---

## Feature Services Reference

These services are opt-in: nothing starts them until you call them.

### App Update Service
```dart
final updateService = AppUpdateService();
await updateService.initialize();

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

### Security Service
```dart
final securityService = SecurityService();
final authenticated = await securityService.authenticateWithBiometrics();
await securityService.saveSecureData('key', 'value');
final value = await securityService.getSecureData('key');
```

### File Service
```dart
final fileService = FileService();
await fileService.initialize();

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
final trace = await performanceService.startCustomTrace('screen_load');
// Work to measure
await trace.stop();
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

### Error Handling Service
```dart
final errorHandler = ErrorHandlingService();

try {
  // Executable code
} catch (e, s) {
  await errorHandler.handleError(
    e,
    s,
    context: {'operation': 'API_CALL'},
  );
}
```

### Additional Utilities
Further helper classes for documentation generation, rate limiting, request retries, and application lifecycle tracking are available in the `lib/core/services/` directory.

---

## Design System & Navigation

- **Riverpod Global State**: Found in `lib/app/providers/app_providers.dart` and `features/**/presentation/state`.
- **Navigation & Guards**: Implemented using GoRouter under `lib/app/routes`. The app stays on the splash page until the saved session is read. The `RouteGuard` orchestrates onboarding and authentication redirects, exposing methods like `navigateWithGuard` and `pushWithGuard`.
- **Atomic Components**: Accessible internally at `lib/shared/design_system`. Includes `AppTheme`, standardized colors, typography, buttons (atoms), formatting blocks (molecules), and complex layouts (organisms).
- **Localization**: Uses `EasyLocalization` layered within `AppBootstrap`. Define keys in `assets/translations` and implement `.tr()` in UI.
- **Data Stores**: Use `SecureStorageService` for tokens, `HiveService` for standard caching, and `PreferencesService` for application settings such as theme and locale preferences.

---

## Available Scripts

| Operation | Command / Location | Description |
|-----------|--------------------|-------------|
| Setup | `make setup` | Creates the env files and installs dependencies. |
| Pre-commit Hook | `make hooks` | Optional. Formats staged files, runs `flutter analyze`, and flags prints/TODOs. |
| Code Analysis | `flutter analyze` | Executes internal lint rules via `analysis_options.yaml`. |
| Run Test Suites | `./test_coverage.sh` | Runs all tests and writes `coverage/lcov.info`, plus an HTML report if `lcov` is installed. |
| Generate Assets | `make gen-code` | Runs build_runner to auto-generate providers and serializations. |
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

- `test/unit/`: Core, router and feature logic, with fakes for storage and the network.
- `test/widget_test.dart`: Widget test example.

```bash
flutter test
```

---

## License

This project is licensed under the [MIT License](LICENSE).
Contributions are welcome. Please run `make hooks` once, and make sure documentation strings are maintained when issuing pull requests.

---
vanhuy-30
