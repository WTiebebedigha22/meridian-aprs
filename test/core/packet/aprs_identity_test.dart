import 'package:flutter_test/flutter_test.dart';

import '../../../lib/config/app_version.dart';
import '../../../lib/core/packet/aprs_identity.dart';

void main() {
  group('AprsIdentity.tocall', () {
    test('derives the tocall suffix from the packaged app major version', () {
      final originalVersion = kAppVersion;
      addTearDown(() => kAppVersion = originalVersion);

      kAppVersion = '3.2.1';
      expect(AprsIdentity.tocall, 'APMDN3');
    });
  });
}
