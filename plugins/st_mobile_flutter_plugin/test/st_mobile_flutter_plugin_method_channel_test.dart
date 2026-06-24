import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:st_mobile_flutter_plugin/st_mobile_flutter_plugin_method_channel.dart';

void main() {
  MethodChannelSTMobileFlutterPlugin platform = MethodChannelSTMobileFlutterPlugin();
  const MethodChannel channel = MethodChannel('s_t_mobile_flutter_plugin');

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      return '42';
    });
  });

  tearDown(() {
    channel.setMockMethodCallHandler(null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });
}
