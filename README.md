# Flutter腾讯云实时音视频接入SenseAR Effects特效引擎SDK集成Demo

本项目是**商汤科技**提供的[**特效引擎 SDK**](https://sensear.softsugar.com/) 在腾讯云实时音视频 TRTC 基础上集成 `SenseMe Effects` 特效引擎（下称「Effects」）SDK的Flutter演示工程。

关于SenseAR Effects特效引擎SDK详细介绍见[*仓库*](https://github.com/SoftSugar-Inc/effects-ios)。

---

## 快速运行txrtc-effects-flutter工程

1. 执行依赖安装：

```bash
flutter pub get
```

2. iOS Demo 工程需安装Pods：

```bash
cd ios
pod install
cd ..
```

3. 将从商汤商务渠道获取的license文件放到以下路径，并命名为 `SENSEME.lic`：

```text
sources/license/SENSEME.lic
plugins/st_mobile_flutter_plugin/example/assets/SENSEME.lic
plugins/st_mobile_flutter_plugin/ios/Assets/license.lic
```

4. 将App的 `Bundle Identifier` / `applicationId` 修改为与上述license绑定的应用标识。

5. 配置TRTC测试参数。Demo 中 `lib/utils/GenerateTestUserSig.dart` 使用占位 `SDKAppID` 和 `secretKey`，运行前需要替换为自己的测试参数。

> `UserSig` 的计算逻辑只适合本地调试。正式业务中不要在客户端保存 `secretKey`，应由业务服务端生成并下发 `UserSig`。

6. 使用Android或iOS真机运行Demo：

```bash
flutter run
```

7. 进入 `TRTC` 示例页面，打开美颜能力，体验TRTC视频流接入Effects后的美颜、滤镜和贴纸效果。

> 请[**提交免费试用申请**](https://sensear.softsugar.com/)，或**联系商务**（Tel: 181-1640-5190）获取测试license。

---

## 快速集成Effects SDK

> [详细接入文档](https://github.com/SoftSugar-Inc/effects-ios/blob/main/SenseMeEffects/st_mobile_sdk/docs/SenseAR%E9%9B%86%E6%88%90%E6%96%87%E6%A1%A3.md)

### 1. 导入SDK

本工程包含TRTC Flutter插件、Tencent Effect Flutter插件和本地 `st_mobile_flutter_plugin`。Flutter层负责TRTC房间控制和低频特效控制，Android/iOS原生侧负责视频帧处理。

- TRTC Demo入口：`lib/main.dart`
- TRTC示例页面：`lib/page/trtc_page.dart`
- Tencent Effect Flutter API：`plugins/tencent_effect_flutter/lib/api/tencent_effect_api.dart`
- 本地 st_mobile Flutter 插件：`plugins/st_mobile_flutter_plugin/`
- TRTC Flutter 插件：`plugins/tencent_trtc_cloud/`
- Effects资源目录：`sources/`

资源目录中通常包含：

```text
sources/license/SENSEME.lic
sources/models/
sources/animalModels/
sources/packages/
```

说明：公开仓库不会提交真实license文件，运行Demo前需要自行放入与应用标识绑定的 `SENSEME.lic`。

### 2. 初始化TRTC并进入房间

Demo通过 `TRTCCloud.sharedInstance()` 创建TRTC单例，再进入房间并启动本地预览。

```dart
trtcCloud = (await TRTCCloud.sharedInstance())!;
txDeviceManager = trtcCloud.getDeviceManager();
txAudioManager = trtcCloud.getAudioEffectManager();

userInfo['userSig'] =
    await GenerateTestUserSig.genTestSig(userInfo['userId']);
meetModel.setUserInfo(userInfo);
```

进入房间和本地预览的具体逻辑参考：

```text
lib/page/trtc_page.dart
```

### 3. 初始化特效引擎

Demo中通过 `STMobileFlutterPlugin` 加载SenseAR license，并在打开美颜时加载模型、贴纸、滤镜等资源。

```dart
static const String licensePath = 'sources/license/SENSEME.lic';
static const String faceModelPath =
    'sources/models/M_SenseME_Face_Video_Template_p_3.9.0.3.model';
static const String defaultStickerPackagePath = 'sources/packages/bunny.zip';

final stMobileFlutterPlugin = STMobileFlutterPlugin();

await stMobileFlutterPlugin.initialiseWrapper(licensePath, false);
await stMobileFlutterPlugin.addSubModel(faceModelPath);
await stMobileFlutterPlugin.changePackage(defaultStickerPackagePath);
```

参数说明：

```text
licensePath：license文件路径。
enableNativeCamera：是否启用插件内部相机。本工程使用TRTC采集链路，因此传 false。
faceModelPath：人脸检测模型路径，需要在初始化后加载。
```

### 4. 设置特效以及强度

#### 设置

```dart
await stMobileFlutterPlugin.setBeautyStrength(
  STEffectBeautyType.EFFECT_BEAUTY_BASE_WHITTEN,
  1.0,
);
await stMobileFlutterPlugin.setBeautyStrength(
  STEffectBeautyType.EFFECT_BEAUTY_RESHAPE_ENLARGE_EYE,
  1.0,
);
await stMobileFlutterPlugin.setBeautyStrength(
  STEffectBeautyType.EFFECT_BEAUTY_PLASTIC_THINNER_HEAD,
  1.0,
);
await stMobileFlutterPlugin.setBeautyBuffer(
  STEffectBeautyType.EFFECT_BEAUTY_FILTER,
  'assets/local_filter/people/filter_style_779.model',
);
await stMobileFlutterPlugin.setBeautyStrength(
  STEffectBeautyType.EFFECT_BEAUTY_FILTER,
  1.0,
);
await stMobileFlutterPlugin.changePackage('sources/packages/bunny.zip');
```

也可以通过 `TencentEffectApi` 调用 `setEffect`、`setEffectMode`、`setImageOrientation` 等接口接入TRTC自定义视频处理链路中的效果控制。

#### 移除

```dart
await stMobileFlutterPlugin.removePackage(packageID);
await stMobileFlutterPlugin.removeAllPackages();
await stMobileFlutterPlugin.removeBeauty(beautyType);
```

### 5. 在TRTC视频处理链路中为本地图像添加特效

本工程的处理链路为：

```text
Flutter页面创建TRTCCloud并进入房间
        ↓
Flutter开启TRTC自定义视频处理
        ↓
Android/iOS原生侧接收TRTC纹理帧
        ↓
Effects处理纹理并返回处理后的texture
        ↓
TRTC使用处理后的图像进行本地预览和推流
```

Flutter侧打开或关闭处理：

```dart
Future<int?> enableBeauty(bool open) async {
  final result = await trtcCloud.enableCustomVideoProcess(open);
  if (open) {
    await _applyDefaultSTMobileEffects();
  }
  beautyPanelViewCallBack.setEnableEffect(open);
  return result;
}
```

iOS侧通过 Tencent Effect Flutter 的 `XmagicProcesserFactory` / `XmagicApiManager` 接入 `ITXCustomBeautyProcesser`，处理TRTC传入的纹理：

```objc
-(int)getTextureId:(ITXCustomBeautyVideoFrame * _Nonnull)srcFrame {
    [self buildBeautySDK:srcFrame.width and:srcFrame.height];
    YTProcessInput *input = [[YTProcessInput alloc] init];
    input.textureData = [[YTTextureData alloc] init];
    input.textureData.texture = srcFrame.textureId;
    input.textureData.textureWidth = srcFrame.width;
    input.textureData.textureHeight = srcFrame.height;

    YTProcessOutput *output =
        [self.xMagicApi process:input
                     withOrigin:YtLightImageOriginTopLeft
                withOrientation:YtLightCameraRotation0];
    return output.textureData.texture;
}
```

Android侧通过TRTC自定义视频处理插件接入纹理处理，具体实现参考：

```text
plugins/tencent_effect_flutter/android/src/main/java/com/tencent/effect/tencent_effect_flutter/
plugins/st_mobile_flutter_plugin/android/src/main/java/com/example/st_mobile_flutter_plugin/
```

关键文件：

- Flutter Demo入口：`lib/main.dart`
- TRTC示例页面：`lib/page/trtc_page.dart`
- Tencent Effect Flutter API：`plugins/tencent_effect_flutter/lib/api/tencent_effect_api.dart`
- iOS处理器：`plugins/tencent_effect_flutter/ios/Classes/XmagicProcesserFactory.m`
- iOS Effects管理：`plugins/tencent_effect_flutter/ios/Classes/XmagicApiManager.m`
- st_mobile Flutter插件：`plugins/st_mobile_flutter_plugin/`
- TRTC Flutter插件：`plugins/tencent_trtc_cloud/`

### 6. 资源销毁

页面退出或停止使用Effects能力时，需要关闭自定义视频处理，并释放TRTC和Effects相关资源。

```dart
await trtcCloud.enableCustomVideoProcess(false);
TencentEffectApi.getApi()?.onPause();
await stMobileFlutterPlugin.releaseSources();
await TRTCCloud.destroySharedInstance();
```

---

## 反馈

- 如果您在使用过程中有遇到什么问题，欢迎提交 [**issue**](https://github.com/SoftSugar-Inc/txrtc-effects-flutter/issues)。
- 我们真诚地感谢您的贡献，欢迎通过 GitHub 的 fork 和 pull request 流程来提交代码。
