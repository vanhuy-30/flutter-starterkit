![Flutter Starter Kit for iOS and Android: ready-made screens, your color in one line, light and dark mode, English and Vietnamese, Clean Architecture, tests and CI](docs/images/cover.png)

# Flutter Starter Kit

[![CI](https://github.com/vanhuy-30/flutter-starterkit/actions/workflows/ci.yml/badge.svg)](https://github.com/vanhuy-30/flutter-starterkit/actions/workflows/ci.yml)
[![Flutter 3.50](https://img.shields.io/badge/Flutter-3.50-1D5BD8)](.fvmrc)
[![License: MIT](https://img.shields.io/badge/License-MIT-0B7A5B)](LICENSE)

Start your next Flutter app with the screens, design system and project setup already done. Change one line to give it your brand color, replace the sample data with your API, and build from there.

[Quick start](#quick-start) | [Make it yours](#make-it-yours) | [Project structure](#project-structure) | [Guides](#guides) | [Services](#services) | [Contributing](#contributing)

## Screens

| Onboarding | Home | Dark mode |
|:---:|:---:|:---:|
| ![Onboarding page with an illustration](docs/images/onboarding.png) | ![Home page with the tasks of the day](docs/images/home.png) | ![Profile page in dark mode](docs/images/profile-dark.png) |

## What you get

- **Ready-made screens**
  - Onboarding, login, sign-up and password reset
  - Home, task details and form, search, and notifications
  - Profile, change password and delete account
  - About, terms, privacy and "page not found"
- **One brand color**: buttons, icons, illustrations and dark mode follow it. Tests check that text stays readable.
- **Light and dark mode, English and Vietnamese**, chosen by the user or taken from the device.
- **Phones and tablets**: on a wide screen, the tabs move to the side.
- **The unhappy paths**: loading, empty and error states, retry, and a message when the device is offline.
- **Clean Architecture** with Riverpod, go_router with route guards and deep links, and Dio with token refresh.
- **Three environments** (`dev`, `stg`, `prod`) that install side by side.
- **Tests and CI** for formatting, analysis, tests and builds.

Login, tasks and notifications use sample data, so the app runs without a server.

## Quick start

You need:

- **Flutter** at the version in [`.fvmrc`](.fvmrc). With [FVM](https://fvm.app), `make setup` installs it. Then put `fvm` before the `flutter` commands below.
- **Android**: Android Studio or the Android SDK. The app runs on Android 7.0 (API 24) and later. Gradle downloads JDK 21 if you do not have it.
- **iOS**: macOS with Xcode and CocoaPods. The app runs on iOS 15 and later.

```bash
git clone https://github.com/vanhuy-30/flutter-starterkit.git
cd flutter-starterkit
make setup
flutter run --flavor dev -t lib/main_dev.dart
```

Any email works, with any password of 6 characters or more.

Without `make`, run `./scripts/setup_env.sh` and `flutter pub get`. On Windows, use Git Bash for the script.

## Make it yours

**Look**

- [ ] **Brand color**: change `appBrand` in `lib/shared/design_system/theme/app_brand.dart`. See [Design system](#design-system).
- [ ] **Logo**: return your own image from `AppLogo` in `lib/shared/design_system/art/block_art.dart`.
- [ ] **Splash screen**: replace the `splash_logo` images in `branding`, set the backgrounds in `pubspec.yaml`, then run `dart run flutter_native_splash:create`.
- [ ] **App icon**: replace `app_icon.png` and `app_icon_foreground.png` in `branding`. Add [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) to your dev dependencies, set `image_path` and `adaptive_icon_foreground` to these files, and run it.

**Identity**

- [ ] **Name and app ID**: run `make rename NAME="Acme Wallet" ID=com.acme.wallet`. It changes the Android and iOS projects and the translations. The ID takes lowercase letters, digits and dots. You can run it again. Without `make`, run `dart tool/rename_app.dart "Acme Wallet" com.acme.wallet`.
- [ ] **Deep links**: change the scheme and domain in `AndroidManifest.xml` and `Info.plist`. Universal links on iOS also need the Associated Domains capability, which requires a paid Apple Developer account.

**Data**

- [ ] **Login**: replace the sample answers in `AuthRepositoryImpl`. `AuthInterceptor` refreshes tokens with `POST /refresh`; change `refreshPath` if your API differs.
- [ ] **Tasks and notifications**: return your own repositories from `taskRepositoryProvider` and `notificationRepositoryProvider`.
- [ ] **Profile photo**: connect an image picker in `EditProfilePage`. The button only shows a message for now.
- [ ] **Firebase**: run `flutterfire configure`, then call `FirebaseService.initialize()` in `AppBootstrap`.

**Before you publish**

- [ ] **Terms and privacy policy**: replace the sample texts (`terms_*` and `privacy_*`) in `assets/translations`.
- [ ] **Android signing**: release builds use the debug key until you add your own.
- [ ] **iOS signing**: create `ios/Flutter/Signing.local.xcconfig` with `DEVELOPMENT_TEAM = YOUR_TEAM_ID`. Git ignores this file.

## Project structure

```text
lib/
├── app/                 Startup, routes and app-wide providers
├── core/                Network, storage, errors, environments and services
├── features/            One folder per feature, each with data, domain and presentation
│   ├── auth/
│   ├── home/
│   ├── main/            The tabs
│   ├── notifications/   Example of a list that loads page by page
│   ├── onboarding/
│   ├── search/
│   ├── settings/        Profile tab and account pages
│   └── tasks/           Example feature. Copy it to start your own
├── shared/              Design system and shared pages
└── main_*.dart          One entry point per environment

assets/                  Fonts, icons, translations and env files
branding/                Sources of the splash screen and app icon, not in the app
test/                    helpers/pump_app.dart starts the whole app in a test
```

A page reads a provider, the provider calls a repository, and the repository is the only part that knows where the data comes from. To connect an API, you replace the repository and leave the pages as they are.

| Purpose | Packages |
|---|---|
| State and dependencies | `flutter_riverpod` |
| Navigation | `go_router` |
| Network | `dio`, `retrofit`, `connectivity_plus` |
| Storage | `hive_ce`, `shared_preferences`, `flutter_secure_storage` |
| Interface | `material_ui`, `easy_localization`, `flutter_svg`, `cached_network_image`, `shimmer`, `pinput` |
| Firebase, optional | `firebase_messaging`, `firebase_analytics`, `firebase_remote_config`, `firebase_performance` |
| Device | `local_auth`, `flutter_local_notifications`, `workmanager`, `upgrader` |

## Guides

### Environments

| Flavor | Entry point | Env file |
|---|---|---|
| `dev` | `lib/main_dev.dart` | `assets/env/.env.dev` |
| `stg` | `lib/main_stg.dart` | `assets/env/.env.staging` |
| `prod` | `lib/main_prod.dart` | `assets/env/.env.production` |

Always pass the flavor together with its entry point:

```bash
flutter run --flavor stg -t lib/main_stg.dart
```

`make setup` creates the env files from `assets/env/.env.example` and never overwrites them. Git ignores them, but they are part of the app, so anyone can read them from a release build. Do not put secrets in them.

### Design system

Everything is in `lib/shared/design_system`. In a debug build, **Profile > Components** shows every component on one page.

**Colors.** Backgrounds, text and borders are neutral. Only the brand color changes from app to app:

```dart
const appBrand = AppBrand.emerald; // blue, emerald, violet, orange or rose
```

For your own color, add an `AppBrand` and list it in `AppBrand.values`. `app_brand_test.dart` then checks that it is readable in both themes.

Read colors from the theme, so that a widget works in light and dark mode:

```dart
Icon(Icons.info, color: context.colors.primary);
Icon(Icons.check, color: context.statusColors.success);
```

**Text.** The font is Be Vietnam Pro. It is part of the app, so it also works offline. To use another one, replace the files in `assets/fonts`, the list in `pubspec.yaml` and `AppTypography.fontFamily`.

```dart
Text('Total', style: context.text.titleLarge);
Text('Total', style: context.text.bodyLarge.weight(FontWeight.w600));
```

**Pages.** `AppPageBody` holds a form or another short page. `AppSliverPageBody` with `AppSliverCardList` holds a list of any length, because it only builds the rows on screen. Both stay in the middle of a wide screen.

`app_theme_test.dart` checks that every page is readable in both themes, and fits a small phone, a phone held sideways and a tablet with large text. Add your pages to its list.

### State

Providers for the whole app are in `lib/app/providers`, and those of a feature in its `presentation/state` folder. For new code, follow `TasksNotifier`, an `AsyncNotifier`. Older notifiers use `StateNotifierProvider`, which Riverpod keeps in `legacy.dart`.

In tests, replace any provider with the `overrides` of `pumpApp`.

### Navigation

Routes are in `lib/app/routes`. The app stays on the splash page until the saved session is read. `RouteGuard` then sends the user to onboarding, login or the page they asked for. Add pages that need a signed-in user to its `_protectedRoutes`.

### Errors and offline

- `ErrorHandler.getMessageFromError(e)` turns any error into a translated message without technical details.
- `showErrorOf(context, action)` runs an action and shows a message if it fails. Use it where there is no form to show the error on.
- `TasksNotifier.toggle` changes the list at once and takes the change back if saving fails.
- `OfflineBanner` shows a message below the whole app while the device has no network. Read `isOnlineProvider` to react to it yourself.

### Long lists

`NotificationsPage` loads 20 rows at a time. To do the same in your feature:

1. Return a `PagedList` from the repository, with the cursor of the next page.
2. Copy `loadMore` from `NotificationsNotifier`.
3. Add `AppSliverLoadMore` below the list. It loads the next page when the user gets near the end, and offers a retry when that fails.

### Languages

Texts are in `assets/translations`. Use `context.tr('key')` in widgets, so they follow a change of language, and `'key'.tr()` elsewhere.

To add a language, create its file there, add it to `appLanguages` in `lib/core/configs/app_languages.dart`, and to `CFBundleLocalizations` in `ios/Runner/Info.plist`. `translations_test.dart` fails when a key is missing or no longer used.

## Services

The kit includes these services, in `lib/core/services`. Nothing starts them until you call them.

<details>
<summary>Biometrics and secure storage</summary>

```dart
final authenticated = await BiometricService().authenticate();
// Or with a dialog that lets the user retry:
final confirmed = await BiometricAuthDialog.show(context);

final storage = ref.read(secureStorageServiceProvider);
await storage.saveAccessToken('token');
```

</details>

<details>
<summary>Files</summary>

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

</details>

<details>
<summary>Cache</summary>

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

</details>

<details>
<summary>Background tasks</summary>

```dart
final backgroundService = BackgroundTaskService();
await backgroundService.initialize();

// The work itself goes in callbackDispatcher, which runs in its own isolate.
await backgroundService.registerPeriodicTask(
  taskName: BackgroundTaskService.syncDataTask,
  frequency: const Duration(hours: 1),
);
```

</details>

<details>
<summary>App updates</summary>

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

</details>

<details>
<summary>Analytics and performance (need Firebase)</summary>

```dart
final analyticsService = AnalyticsService();
await analyticsService.logScreenView(screenName: 'HomeScreen');
await analyticsService.logEvent(
  name: 'button_click',
  parameters: {'button_id': 'submit'},
);

final performanceService = PerformanceService();
final user = await performanceService.measure('load_user', loadUser);
```

</details>

Push notifications, remote config, rate limiting and request retries are in the same folder.

## Commands

| Command | What it does |
|---|---|
| `make setup` | Creates the env files and installs the dependencies |
| `make rename NAME="My App" ID=com.company.app` | Sets the app name and ID |
| `make gen-code` | Generates the Retrofit, Freezed and Hive code. Run it after changing an annotated class |
| `make gen-code-watch` | Does the same after every change |
| `make build-apk FLAVOR=dev` | Builds an Android APK (`dev`, `stg` or `prod`) |
| `make build-ipa FLAVOR=dev` | Builds an iOS IPA on macOS |
| `make hooks` | Turns on the pre-commit hook, which formats and analyzes the code |
| `flutter test` | Runs the tests |
| `./test_coverage.sh` | Runs the tests and writes `coverage/lcov.info`, with an HTML report if `lcov` is installed |

## Contributing

Issues and pull requests are welcome. Run `make hooks` once, add a test for what you change, and open the pull request against `develop`.

## License

[MIT](LICENSE). The font Be Vietnam Pro has its own license, the [SIL Open Font License](assets/fonts/OFL.txt).
