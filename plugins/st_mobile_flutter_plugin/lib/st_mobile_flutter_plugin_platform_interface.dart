import 'dart:ffi';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'st_mobile_flutter_plugin_method_channel.dart';
import 'dart:typed_data';

abstract class STMobileFlutterPluginPlatform extends PlatformInterface {
  /// Constructs a STMobileFlutterPluginPlatform.
  STMobileFlutterPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static STMobileFlutterPluginPlatform _instance =
  MethodChannelSTMobileFlutterPlugin();

  /// The default instance of [STMobileFlutterPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelSTMobileFlutterPlugin].
  static STMobileFlutterPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [STMobileFlutterPluginPlatform] when
  /// they register themselves.
  static set instance(STMobileFlutterPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<dynamic> initialiseWrapper(Uint8List licenseBuffer, bool enableNaiveCamerq) async {
    throw UnimplementedError('initialiseWrapper() has not been implemented.');
  }

  Future<dynamic> addSubModel(Uint8List modelBuffer) async {
    throw UnimplementedError('addSubModel() has not been implemented.');
  }

  Future<dynamic> addAnimalSubModel(Uint8List modelBuffer) async {
    throw UnimplementedError('addAnimalSubModel() has not been implemented.');
  }

  // ===========================

  // ===========================Camera===========================
  Future<void> startCamera() async {
    throw UnimplementedError('startCamera() has not been implemented.');
  }
  // ===========================

  // ===========================贴纸===========================
  // 切换贴纸
  Future<dynamic> changePackage(Uint8List packageBuffer) async {
    throw UnimplementedError('changePackage() has not been implemented.');
  }

  // 根据id移除指定贴纸
  Future<dynamic> removePackage(int packageID) async {
    throw UnimplementedError('removePackage() has not been implemented.');
  }

  // 移除所有的贴纸
  Future<dynamic> removeAllPackages() async {
    throw UnimplementedError('removeAllPackages() has not been implemented.');
  }

  // 修改风格妆强度
  Future<dynamic> setBeautyGroupStrength(int packageID, int type, double strength) async {
    throw UnimplementedError('UnimplementedError() has not been implemented.');
  }
  // ===========================END===========================

  // ======================美妆、美颜、滤镜======================
  // 设置美颜参数
  Future<dynamic> setBeautyParam(int paramType, double value) async {
    throw UnimplementedError('setBeautyParam() has not been implemented.');
  }

  // 设置美颜素材包路径
  Future<dynamic> setBeautyBuffer(int type, Uint8List? packageBuffer) async {
    throw UnimplementedError('setBeautyBuffer() has not been implemented.');
  }

  // 设置美颜mode
  Future<dynamic> setBeautyMode(int type, int mode) async {
    throw UnimplementedError('setBeautyMode() has not been implemented.');
  }

  // 设置美颜强度
  Future<dynamic> setBeautyStrength(int type, double strength) async {
    throw UnimplementedError('setBeautyStrength() has not been implemented.');
  }
  // ===========================END===========================

  // ======================3D微整形======================
  Future<dynamic> get3DBeautyParts() async {
    throw UnimplementedError('get3DBeautyParts() has not been implemented.');
  }

  Future<dynamic> set3DBeautyStrength(dynamic beautyInfo) async {
    throw UnimplementedError('set3DBeautyStrength() has not been implemented.');
  }
  // ===========================END===========================

  // ==========================================================================
  Future<dynamic> authenticate(Uint8List licenseBuffer) async {
    throw UnimplementedError('authenticate() has not been implemented.');
  }

  Future<dynamic> processBuffer(dynamic arguments) {
    throw UnimplementedError('processBuffer() has not been implemented.');
  }

  Future<void> releaseSources() async {
    throw UnimplementedError('releaseSources() has not been implemented.');
  }

  Future<dynamic> takePicture() async {
    throw UnimplementedError('takePicture() has not been implemented.');
  }

  Future<dynamic> getTriggerAction() async {
    throw UnimplementedError('getTriggerAction() has not been implemented.');
  }
  
  Future<int?> changeCustomEvent(bool doubleClick) async {
    throw UnimplementedError('changeCustomEvent() has not been implemented.');
  }

  Future<dynamic> getDeviceOrientation(bool isFont, bool isMirrored) async {
    throw UnimplementedError('changeCustomEvent() has not been implemented.');
  }

  Future<void> startPreview(bool frontCamera) async {
    throw UnimplementedError('startPreview() has not been implemented.');
  }

  Future<void> stopPreview() async {
    throw UnimplementedError('stopPreview() has not been implemented.');
  }

  Future<void> switchCamera() async {
    throw UnimplementedError('switchCamera() has not been implemented.');
  }

  Future<void> showOriginal(bool original) async {
    throw UnimplementedError('showOriginal() has not been implemented.');
  }

  Future<void> enableLog(bool enable) async {
    throw UnimplementedError('enableLog() has not been implemented.');
  }

  Future<void> pause() async {
    throw UnimplementedError('pause() has not been implemented.');
  }

  Future<void> resume() async {
    throw UnimplementedError('resume() has not been implemented.');
  }
}
