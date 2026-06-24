import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('STMobile bridge respects the logSwitch argument for SDK logs', () {
    final source = File(
      'plugins/st_mobile_flutter_plugin/android/src/main/java/'
      'com/example/st_mobile_flutter_plugin/STMobileEffectsBridge.java',
    ).readAsStringSync();

    expect(source, contains('effectsEngine.setLoggable(logSwitch);'));
    expect(source, contains('effectsEngine.setNativeLoggable(logSwitch);'));
    expect(source, isNot(contains('effectsEngine.setLoggable(true);')));
    expect(source, isNot(contains('effectsEngine.setNativeLoggable(true);')));
  });
}
