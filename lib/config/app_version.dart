/// Runtime application version loaded from the platform package metadata.
///
/// The version and build number in pubspec.yaml are the release source of truth.
/// PackageInfo reads the values generated from that metadata by Flutter's
/// Android, iOS, macOS, Windows, and Linux build tooling.
library;

import 'package:package_info_plus/package_info_plus.dart';

/// Semantic version from pubspec.yaml (without the build number).
///
/// The fallback keeps pure-Dart callers and tests safe before [initializeAppVersion]
/// runs. Production startup always replaces it with the packaged version.
String kAppVersion = '0.21.0';

/// Build number from pubspec.yaml.
String kAppBuildNumber = '1';

/// Loads the packaged version before the app starts using APRS identity data.
Future<void> initializeAppVersion() async {
  final packageInfo = await PackageInfo.fromPlatform();
  if (packageInfo.version.isNotEmpty) {
    kAppVersion = packageInfo.version;
  }
  if (packageInfo.buildNumber.isNotEmpty) {
    kAppBuildNumber = packageInfo.buildNumber;
  }
}
