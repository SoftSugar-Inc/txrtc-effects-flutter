import 'package:flutter_test/flutter_test.dart';
import 'package:tencent_effect_flutter_demo/page/trtc_page.dart';
import 'dart:io';

void main() {
  test('TRTC page uses bunny as the default STMobile sticker package', () {
    expect(TRTCPageState.defaultStickerPackagePath, 'sources/packages/bunny.zip');
  });

  test('TRTC page applies default STMobile effects after enabling custom video process', () {
    final source = File('lib/page/trtc_page.dart').readAsStringSync();

    final enableIndex = source.indexOf('await trtcCloud.enableCustomVideoProcess(open)');
    final defaultsIndex = source.indexOf('await _applyDefaultSTMobileEffects();');

    expect(enableIndex, isNot(-1));
    expect(defaultsIndex, isNot(-1));
    expect(defaultsIndex, greaterThan(enableIndex));
  });
}
