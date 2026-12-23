import 'package:material_ui/material_ui.dart';
import 'package:upgrader/upgrader.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service for checking and updating the app
class AppUpdateService {
  static final AppUpdateService _instance = AppUpdateService._internal();
  factory AppUpdateService() => _instance;
  AppUpdateService._internal();

  static const String _lastCheckKey = 'last_update_check';

  // Default configuration
  static const Duration _checkInterval = Duration(hours: 24);

  /// Check for updates manually
  Future<bool> checkForUpdates() async {
    try {
      final upgrader = Upgrader();
      await upgrader.initialize();

      // Save the last check time
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_lastCheckKey, DateTime.now().millisecondsSinceEpoch);

      return upgrader.isUpdateAvailable();
    } catch (e) {
      debugPrint('Error checking for updates: $e');
      return false;
    }
  }

  /// Check if the update dialog should be shown
  Future<bool> shouldShowUpdateDialog() async {
    final prefs = await SharedPreferences.getInstance();
    final lastCheck = prefs.getInt(_lastCheckKey) ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;

    // Check if the time interval has passed
    if (now - lastCheck < _checkInterval.inMilliseconds) {
      return false;
    }

    return checkForUpdates();
  }

  /// Widget wrapper with UpgradeAlert
  Widget buildUpgradeWrapper({required Widget child, AppUpdateConfig? config}) {
    final upgradeConfig = config ?? AppUpdateConfig.defaultConfig();

    return UpgradeAlert(
      upgrader: _buildUpgrader(upgradeConfig),
      dialogStyle: upgradeConfig.dialogStyle,
      showIgnore: upgradeConfig.showIgnoreButton,
      showLater: upgradeConfig.showLaterButton,
      showReleaseNotes: upgradeConfig.showReleaseNotes,
      child: child,
    );
  }

  /// Widget card to display update information
  Widget buildUpgradeCard({AppUpdateConfig? config, EdgeInsets? margin}) {
    final upgradeConfig = config ?? AppUpdateConfig.defaultConfig();

    return UpgradeCard(
      upgrader: _buildUpgrader(upgradeConfig),
      margin: margin ?? const EdgeInsets.all(16),
      showIgnore: upgradeConfig.showIgnoreButton,
      showLater: upgradeConfig.showLaterButton,
      showReleaseNotes: upgradeConfig.showReleaseNotes,
    );
  }

  /// Open the store to update the app
  Future<void> openStore() async {
    final upgrader = Upgrader();
    await upgrader.initialize();
    await upgrader.sendUserToAppStore();
  }

  /// Reset the saved settings
  Future<void> resetSettings() async {
    await Upgrader.clearSavedSettings();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_lastCheckKey);
  }

  /// Create Upgrader instance with configuration
  Upgrader _buildUpgrader(AppUpdateConfig config) {
    return Upgrader(
      debugLogging: config.debugLogging,
      durationUntilAlertAgain: Duration(days: config.daysUntilAlertAgain),
      messages: config.customMessages,
    );
  }
}

/// Configuration for App Update Service
class AppUpdateConfig {
  final bool showIgnoreButton;
  final bool showLaterButton;
  final bool showReleaseNotes;
  final bool debugLogging;
  final int daysUntilAlertAgain;
  final UpgradeDialogStyle dialogStyle;
  final UpgraderMessages? customMessages;

  const AppUpdateConfig({
    this.showIgnoreButton = true,
    this.showLaterButton = true,
    this.showReleaseNotes = true,
    this.debugLogging = false,
    this.daysUntilAlertAgain = 1,
    this.dialogStyle = UpgradeDialogStyle.material,
    this.customMessages,
  });

  factory AppUpdateConfig.defaultConfig() {
    return const AppUpdateConfig();
  }

  factory AppUpdateConfig.forceUpdate() {
    return const AppUpdateConfig(
      showIgnoreButton: false,
      showLaterButton: false,
      daysUntilAlertAgain: 0,
    );
  }
}
