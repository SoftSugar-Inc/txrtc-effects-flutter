import 'package:flutter_test/flutter_test.dart';
import 'package:st_mobile_flutter_plugin/st_mobile_flutter_plugin.dart';
import 'package:st_mobile_flutter_plugin/st_mobile_flutter_plugin_platform_interface.dart';
import 'package:st_mobile_flutter_plugin/st_mobile_flutter_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSTMobileFlutterPluginPlatform
    with MockPlatformInterfaceMixin
    implements STMobileFlutterPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final STMobileFlutterPluginPlatform initialPlatform = STMobileFlutterPluginPlatform.instance;

  test('$MethodChannelSTMobileFlutterPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSTMobileFlutterPlugin>());
  });

  test('getPlatformVersion', () async {
    STMobileFlutterPlugin sTMobileFlutterPlugin = STMobileFlutterPlugin();
    MockSTMobileFlutterPluginPlatform fakePlatform = MockSTMobileFlutterPluginPlatform();
    STMobileFlutterPluginPlatform.instance = fakePlatform;

    expect(await sTMobileFlutterPlugin.getPlatformVersion(), '42');
  });
}
