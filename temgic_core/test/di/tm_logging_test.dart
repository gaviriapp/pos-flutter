import 'package:flutter_test/flutter_test.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:temgic_core/temgic_core.dart';

void main() {
  group('tmRegisterLogging', () {
    tearDown(() async {
      await tmSl.reset();
    });

    test('reuses the first Talker instance', () {
      final first = tmRegisterLogging(enabled: false, useHistory: false);
      final second = tmRegisterLogging(enabled: true, useHistory: true);

      expect(second, same(first));
      expect(tmSl<Talker>(), same(first));
    });
  });
}
