import 'dart:ffi';

import 'package:flutter/services.dart';

import 'st_mobile_flutter_plugin_platform_interface.dart';
import 'dart:typed_data';

class STMobileFlutterPlugin {

  STMobileFlutterPlugin() { }

  /// 初始化sdk
  ///
  /// @param licenseKey 授权文件内容
  /// @param enableNativeCamera 是否启用plugin内部相机
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> initialiseWrapper(String licenseKey, bool enableNativeCamera) async {
    ByteData byteData = await rootBundle.load(licenseKey);
    Uint8List data = byteData.buffer.asUint8List();
    return STMobileFlutterPluginPlatform.instance.initialiseWrapper(data, enableNativeCamera);
  }

  /// 加载模型，需在初始化之后调用
  ///
  /// @param modelKey 模型文件内容
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> addSubModel(String modelKey) async {
    ByteData byteData = await rootBundle.load(modelKey);
    Uint8List data = byteData.buffer.asUint8List();
    return STMobileFlutterPluginPlatform.instance.addSubModel(data);
  }

  /// 加载动物模型，需在初始化之后调用，按需使用
  ///
  /// @param modelKey 模型文件内容
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> addAnimalSubModel(String modelKey) async {
    ByteData byteData = await rootBundle.load(modelKey);
    Uint8List data = byteData.buffer.asUint8List();
    return STMobileFlutterPluginPlatform.instance.addAnimalSubModel(data);
  }

  // ===========================Camera===========================
  Future<void> startCamera() async {
    return STMobileFlutterPluginPlatform.instance.startCamera();
  }
  // ===========================

  // ===========================贴纸===========================
  /// 切换素材包
  ///
  /// @param packageKey 素材包
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> changePackage(String packageKey) async {
    ByteData byteData = await rootBundle.load(packageKey);
    Uint8List data = byteData.buffer.asUint8List();
    return STMobileFlutterPluginPlatform.instance.changePackage(data);
  }

  /// 根据id移除指定素材包
  ///
  /// @param packageID 素材包id
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> removePackage(int packageID) async {
    return STMobileFlutterPluginPlatform.instance.removePackage(packageID);
  }

  /// 移除所有的素材包
  ///
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> removeAllPackages() async {
    return STMobileFlutterPluginPlatform.instance.removeAllPackages();
  }

  /// 修改风格妆强度
  ///
  /// @param packageID 风格妆素材包id
  /// @param type beautyGroup类型，参见STEffectBeautyGroup.dart
  /// @param strength 强度值
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> setBeautyGroupStrength(int packageID, int type, double strength) async {
    return STMobileFlutterPluginPlatform.instance.setBeautyGroupStrength(packageID, type, strength);
  }
  // ===========================END===========================

  // ======================美妆、美颜、滤镜======================
  /// 设置美颜参数
  ///
  /// @param paramType 美颜type(参见STEffectBeautyType.dart)
  /// @param value 参数值
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> setBeautyParam(int paramType, double value) async {
    return STMobileFlutterPluginPlatform.instance.setBeautyParam(paramType, value);
  }

  /// 设置美颜素材包路径
  ///
  /// @param type 美颜type
  /// @param packageKey 素材包
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> setBeautyBuffer(int type, String? packageKey) async {
    if (packageKey != null) {
      ByteData byteData = await rootBundle.load(packageKey);
      Uint8List data = byteData.buffer.asUint8List();
      return STMobileFlutterPluginPlatform.instance.setBeautyBuffer(type, data);
    } else {
      return STMobileFlutterPluginPlatform.instance.setBeautyBuffer(type, null);
    }
  }

  /// 取消美颜
  ///
  /// @param type 美颜type
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> removeBeauty(int type) async {
    return STMobileFlutterPluginPlatform.instance.setBeautyBuffer(type, null);
  }

  /// 设置美颜的模式, 目前仅对磨皮和美白有效
  ///
  /// @param type 美颜type
  /// @param mode 模式
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> setBeautyMode(int type, int mode) async {
    return STMobileFlutterPluginPlatform.instance.setBeautyMode(type, mode);
  }

  /// 设置美颜强度
  ///
  /// @param type 美颜type
  /// @param strength 强度值
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> setBeautyStrength(int type, double strength) async {
    return STMobileFlutterPluginPlatform.instance.setBeautyStrength(type, strength);
  }
  // ===========================END===========================

  // ======================3D微整形======================
  /// 获取3d微整形信息
  ///
  /// @return beautyInfo信息
  Future<dynamic> get3DBeautyParts() async {
    return STMobileFlutterPluginPlatform.instance.get3DBeautyParts();
  }

  /// 设置3d微整形强度
  ///
  /// @param beautyInfo get3DBeautyParts接口获取到的beautyInfo
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> set3DBeautyStrength(dynamic beautyInfo) async {
    return STMobileFlutterPluginPlatform.instance.set3DBeautyStrength(beautyInfo);
  }
  // ===========================END===========================

  /// 鉴权接口，initialiseWrapper接口包括鉴权功能，可不调用
  ///
  /// @param arguments 相机流数据及宽高等信息
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  static Future<dynamic> authenticate(String licenseKey) async {
    ByteData byteData = await rootBundle.load(licenseKey);
    Uint8List data = byteData.buffer.asUint8List();
    return STMobileFlutterPluginPlatform.instance.authenticate(data);
  }

  /// 处理帧数据，不启用内置相机时调用
  ///
  /// @param arguments 相机流数据及宽高等信息
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> processBuffer(dynamic arguments) async {
    return STMobileFlutterPluginPlatform.instance.processBuffer(arguments);
  }

  /// 释放资源
  Future<void> releaseSources() async {
    return STMobileFlutterPluginPlatform.instance.releaseSources();
  }

  /// 拍照
  Future<dynamic> takePicture() async {
    return STMobileFlutterPluginPlatform.instance.takePicture();
  }

  /// 获取贴纸trigger动作，在changePackage之后调用
  ///
  /// @return 贴纸trigger动作（long类型）
  Future<dynamic> getTriggerAction() async {
    return STMobileFlutterPluginPlatform.instance.getTriggerAction();
  }

  /// 输入用户自定义事件，暂时只支持双击屏幕
  ///
  /// @param doubleClick 是否双击屏幕
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<int?> changeCustomEvent(bool doubleClick) async {
    return STMobileFlutterPluginPlatform.instance.changeCustomEvent(doubleClick);
  }

  /// 获取设备方向，不启用内置相机时调用
  ///
  /// @param isFont 是否为前置相机
  /// @param isMirrored 是否需要mirror
  /// @return 成功返回ST_OK（0），错误返回其他，参考STErrorCode
  Future<dynamic> getDeviceOrientation(bool isFont, bool isMirrored) async {
    return STMobileFlutterPluginPlatform.instance.getDeviceOrientation(isFont, isMirrored);
  }

  /// 打开内部相机，需在初始化之后调用，按初始化设置内置相机时配套使用
  ///
  /// @param frontCamera 是否为前置相机
  Future<void> startPreview(bool frontCamera) async {
    return STMobileFlutterPluginPlatform.instance.startPreview(frontCamera);
  }

  /// 关闭相机，需在startPreview之后调用，按初始化设置内置相机时配套使用
  Future<void> stopPreview() async {
    return STMobileFlutterPluginPlatform.instance.stopPreview();
  }

  /// 切换前后置相机，需在startPreview之后调用，按初始化设置内置相机时配套使用
  Future<void> switchCamera() async {
    return STMobileFlutterPluginPlatform.instance.switchCamera();
  }

  /// 显示原图，按初始化设置内置相机时配套使用
  ///
  /// @param original 是否显示原图
  Future<void> showOriginal(bool original) async {
    return STMobileFlutterPluginPlatform.instance.showOriginal(original);
  }

  /// 是否打开测试log
  ///
  /// @param enable 是否打开log
  Future<void> enableLog(bool enable) async {
    return STMobileFlutterPluginPlatform.instance.enableLog(enable);
  }

  /// 应用退后台时调用，停止播放声音等
  Future<void> pause() async {
    return STMobileFlutterPluginPlatform.instance.pause();
  }

  /// 应用回到前台时调用，重新播放声音等
  Future<void> resume() async {
    return STMobileFlutterPluginPlatform.instance.resume();
  }
}
