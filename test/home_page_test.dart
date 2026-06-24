import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('home page does not expose Tencent Effect mode controls', () {
    final source = File('lib/main.dart').readAsStringSync();

    expect(source, isNot(contains('Effect Mode : ')));
    expect(source, isNot(contains('const Text("Normal")')));
    expect(source, isNot(contains('const Text("Pro")')));
    expect(source, isNot(contains('getEffectModeDes')));
  });
}
