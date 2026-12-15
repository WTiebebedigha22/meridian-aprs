import 'package:flutter_test/flutter_test.dart';
import 'package:meridian_aprs/config/app_version.dart';
import 'package:meridian_aprs/core/packet/aprs_identity.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  group('application version', () {
    final originalVersion = kAppVersion;
    final originalBuildNumber = kAppBuildNumber;

    tearDown(() {
      kAppVersion = originalVersion;
      kAppBuildNumber = originalBuildNumber;
    });

    test('loads version and build number from package metadata', () async {
      PackageInfo.setMockInitialValues(
        appName: 'Meridian APRS',
        packageName: 'com.meridianaprs.meridian_aprs',
        version: '3.2.1',
        buildNumber: '42',
      );

      await initializeAppVersion();

      expect(kAppVersion, '3.2.1');
      expect(kAppBuildNumber, '42');
      expect(AprsIdentity.tocall, 'APMDN3');
    });
  });
}
