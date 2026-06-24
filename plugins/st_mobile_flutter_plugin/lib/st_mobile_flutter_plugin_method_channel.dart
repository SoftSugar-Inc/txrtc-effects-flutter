import 'dart:ffi';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'st_mobile_flutter_plugin_platform_interface.dart';

/// An implementation of [STMobileFlutterPluginPlatform] that uses method channels.
class MethodChannelSTMobileFlutterPlugin extends STMobileFlutterPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('s_t_mobile_flutter_plugin');

  @override
  Future<dynamic> initialiseWrapper(Uint8List licenseBuffer, bool enableNativeCamera) async {
    final arguments = {
      'buffer': licenseBuffer,
      'enableNativeCamera': enableNativeCamera
    };
    final result = await methodChannel.invokeMethod('initialiseWrapper', arguments);
    return result;
  }

  @override
  Future<dynamic> addSubModel(Uint8List modelBuffer) async {
    final arguments = {
      'buffer': modelBuffer
    };
    final result = await methodChannel.invokeMethod('addSubModel', arguments);
    return result;
  }

  Future<dynamic> addAnimalSubModel(Uint8List modelBuffer) async {
    final arguments = {
      'buffer': modelBuffer
    };
    final result = await methodChannel.invokeMethod('addAnimalSubModel', arguments);
    return result;
  }

  // ===========================Camera===========================
  Future<void> startCamera() async {
    return methodChannel.invokeMethod('startCamera');
  }
  // ===========================

  // ===========================贴纸===========================
  // 切换贴纸
  Future<dynamic> changePackage(Uint8List packageBuffer) async {
    final arguments = {
      'buffer': packageBuffer
    };
    final result = await methodChannel.invokeMethod('changePackage', arguments);
    return result;
  }

  // 根据id移除指定贴纸
  Future<dynamic> removePackage(int packageID) async {
    final arguments = {
      'packageID': packageID
    };
    final result = await methodChannel.invokeMethod('removePackage', arguments);
    return result;
  }

  // 移除所有的贴纸
  Future<dynamic> removeAllPackages() async {
    final result = await methodChannel.invokeMethod('removeAllPackages');
    return result;
  }

  // 修改风格妆强度
  Future<dynamic> setBeautyGroupStrength(int packageID, int type, double strength) async {
    final arguments = {
      'packageID': packageID,
      'type': type,
      'strength': strength
    };
    final result = await methodChannel.invokeMethod('setBeautyGroupStrength', arguments);
    return result;
  }
  // ===========================END===========================

  // ======================美妆、美颜、滤镜======================
  // 设置美颜参数
  Future<dynamic> setBeautyParam(int paramType, double value) async {
    final arguments = {
      'param': paramType,
      'value': value
    };

    final result = await methodChannel.invokeMethod('setBeautyParam', arguments);
    return result;
  }

  // 设置美颜素材包路径
  Future<dynamic> setBeautyBuffer(int type, Uint8List? packageBuffer) async {
    final arguments = {
      'type': type,
      'buffer': packageBuffer
    };
    final result = await methodChannel.invokeMethod('setBeautyBuffer', arguments);
    return result;
  }

  // 设置美颜mode
  Future<dynamic> setBeautyMode(int type, int mode) async {
    final arguments = {
      'type': type,
      'mode': mode
    };
    final result = await methodChannel.invokeMethod('setBeautyMode', arguments);
    return result;
  }

  // 设置美颜强度
  Future<dynamic> setBeautyStrength(int type, double strength) async {
    final arguments = {
      'type': type,
      'strength': strength
    };
    final result = await methodChannel.invokeMethod('setBeautyStrength', arguments);
    return result;
  }
  // ===========================END===========================

  // ======================3D微整形======================
  Future<dynamic> get3DBeautyParts() async {
    return methodChannel.invokeMethod('get3DBeautyParts');
  }

  Future<dynamic> set3DBeautyStrength(dynamic beautyInfo) async {
    return methodChannel.invokeMethod('set3DBeautyStrength', beautyInfo);
  }
  // ===========================END===========================

  @override
  Future<dynamic> authenticate(Uint8List licenseBuffer) async {
    final arguments = {
      'buffer': licenseBuffer
    };
    final result = await methodChannel.invokeMethod('authenticate', arguments);
    return result;
  }

  @override
  Future<dynamic> processBuffer(arguments) async {
    dynamic result = await methodChannel.invokeMethod('processBuffer', arguments);
    return result;
  }

  @override
  Future<void> releaseSources() {
    return methodChannel.invokeListMethod('releaseSources');
  }

  @override
  Future<dynamic> takePicture() {
    return methodChannel.invokeListMethod('takePicture');
  }

  @override
  Future<dynamic> getTriggerAction() {
    return methodChannel.invokeMethod("getTriggerAction");
  }

  @override
  Future<int?> changeCustomEvent(bool doubleClick) {
    final arguments = {
      'doubleClick': doubleClick,
    };
    return methodChannel.invokeMethod("changeCustomEvent", arguments);
  }

  Future<dynamic> getDeviceOrientation(bool isFont, bool isMirrored) async {
    final arguments = {
      'isFont': isFont,
      'isMirrored': isMirrored
    };
    return methodChannel.invokeMethod("getDeviceOrientation", arguments);
  }

  @override
  Future<void> startPreview(bool frontCamera) {
    final arguments = {
      'frontCamera': frontCamera,
    };
    return methodChannel.invokeListMethod('startPreview', arguments);
  }

  @override
  Future<void> stopPreview() {
    return methodChannel.invokeListMethod('stopPreview');
  }

  @override
  Future<void> switchCamera() {
    return methodChannel.invokeMethod('switchCamera');
  }

  @override
  Future<void> showOriginal(bool original) {
    final arguments = {
      'original': original,
    };
    return methodChannel.invokeListMethod('showOriginal', arguments);
  }

  @override
  Future<void> enableLog(bool enable) {
    final arguments = {
      'enable': enable,
    };
    return methodChannel.invokeListMethod('enableLog', arguments);
  }

  @override
  Future<void> pause() {
    return methodChannel.invokeListMethod('pause');
  }

  @override
  Future<void> resume() {
    return methodChannel.invokeListMethod('resume');
  }
}
