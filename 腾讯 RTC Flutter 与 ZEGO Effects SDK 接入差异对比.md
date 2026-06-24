# 腾讯 RTC Flutter 与 ZEGO Effects SDK 接入差异对比

## 背景

参考文档：

`/Users/luguoqiang/Library/Mobile Documents/iCloud~md~obsidian/Documents/vault/03_Work/04_flutter/03_即构-rtc-flutter/Android 和 iOS Effects SDK 对外统一 STMobileFlutterPlugin.md`

本项目：

`/Users/luguoqiang/Desktop/txrtc-flutter-sample/demo`

本文对比 ZEGO Flutter RTC 集成流程与当前腾讯 TRTC Flutter demo 中 STMobile / Effects SDK 的接入差异。

## 总体结论

ZEGO 文档的目标结构是：

```text
Flutter 页面
  -> STMobileFlutterPlugin
  -> MethodChannel
  -> STMobileEffectsBridge
  -> ST engine / render / wrapper
```

高频 RTC 帧处理是：

```text
ZEGO native callback
  -> STMobileEffectsBridge
  -> ST engine / render / wrapper
```

当前腾讯 TRTC 项目的实际结构是：

```text
Flutter 页面
  -> TRTCCloud.enableCustomVideoProcess
  -> tencent_trtc_cloud 原生插件
  -> ITXCustomBeautyProcesserFactory / ITXCustomBeautyProcesser
  -> st_mobile_flutter_plugin 提供的 ST 处理器
  -> ST engine / render / wrapper
```

两者性能方向一致：RTC 高频帧都不绕回 Dart。主要差异在 native 边界设计和 Dart 控制层是否统一。

## 关键差异

### 1. 高频帧 native 收口不同

ZEGO 方案使用自定义 `STMobileEffectsBridge` 作为统一 native 边界。

当前腾讯 TRTC 项目没有 `STMobileEffectsBridge` 这一层，而是使用腾讯自定义美颜协议作为桥接边界：

```text
ITXCustomBeautyProcesserFactory
ITXCustomBeautyProcesser
```

Android 高频帧链路：

```text
TRTCCloud.setLocalVideoProcessListener
  -> ProcessVideoFrame.onProcessVideoFrame
  -> ITXCustomBeautyProcesser.onProcessVideoFrame
  -> STXmagicProcesserFactory.STXmagicProcesser
  -> STEffectManager.getInstance().getSTEffectsRender().processTexture
```

iOS 高频帧链路：

```text
txCloudManager.setLocalVideoProcessDelegete
  -> ProcessVideoFrame.onProcessVideoFrame
  -> ITXCustomBeautyProcesser.onProcessVideoFrame
  -> STMobileTRTCProcesserFactory
  -> STMobileWrapper.processGetBufferByPixelBuffer
```

### 2. 注册方式不同

ZEGO 文档描述的是 RTC native callback 直接调用 `STMobileEffectsBridge`。

当前腾讯 TRTC 项目需要 app 启动时把 ST 处理器 factory 注册给 TRTC 插件。

Android 注册点：

```java
TXLivePluginManager.register(new STXmagicProcesserFactory());
TRTCCloudPlugin.register(new STXmagicProcesserFactory());
```

位置：

`android/app/src/main/java/com/tencent/effect/tencent_effect_flutter_example/MainActivity.java`

iOS 注册点：

```objc
STMobileTRTCProcesserFactory *st_instance = [[STMobileTRTCProcesserFactory alloc] init];
[TencentTRTCCloud registerWithCustomBeautyProcesserFactory:st_instance];
```

位置：

`ios/Runner/AppDelegate.m`

这说明当前项目是“app 层把 ST 处理器注册给 TRTC 插件”，不是“TRTC sample 直接引用 STMobileEffectsBridge”。

### 3. Dart 控制层没有完全统一到 STMobileFlutterPlugin

ZEGO 文档建议 Flutter/Dart 页面侧统一使用：

```text
STMobileFlutterPlugin
```

当前项目是混用状态。

STMobile 路径：

```dart
STMobileFlutterPlugin.authenticate('sources/license/SENSEME.lic');
trtcCloud.enableCustomVideoProcess(open);
_stMobileFlutterPlugin.addSubModel(...);
_stMobileFlutterPlugin.setBeautyStrength(...);
_stMobileFlutterPlugin.setBeautyBuffer(...);
```

位置：

`lib/main.dart`

`lib/page/trtc_page.dart`

Tencent Effect 路径：

```dart
TencentEffectApi.getApi()?.initXmagic(...);
TencentEffectApi.getApi()?.setResourcePath(resourceDir);
TencentEffectApi.getApi()!.setEffectMode(effectMode);
TencentEffectApi.getApi()?.setEffect(...);
```

位置：

`lib/main.dart`

`lib/page/default_panel_view_callback.dart`

因此当前项目更像 Tencent Effect demo 上叠加 STMobile TRTC 处理能力，尚未完全收敛成 ZEGO 文档里的“对外统一 STMobileFlutterPlugin”。

### 4. Android 与 iOS 帧格式不同

Android ST 处理器声明支持：

```text
PixelFormat: Texture2D
BufferType: Texture
```

对应实现：

`plugins/st_mobile_flutter_plugin/android/src/main/java/com/example/st_mobile_flutter_plugin/STXmagicProcesserFactory.java`

iOS ST 处理器声明支持：

```text
PixelFormat: NV12
BufferType: PixelBuffer
```

对应实现：

`plugins/st_mobile_flutter_plugin/ios/Classes/STMobileTRTCProcesserFactory.m`

这和 ZEGO 文档中的 Android texture、iOS CVPixelBuffer 思路接近，但腾讯 TRTC 项目走的是腾讯自定义美颜协议转换层。

### 5. 当前 TRTC 页面里的面板没有实际启用

`lib/page/trtc_page.dart` 中 `buildPanelView()` 存在，但页面 Stack 中实际注释了：

```dart
// buildPanelView()
```

所以当前 TRTC 页面实际主要路径是：

1. 开启自定义视频处理。
2. 加载人脸模型。
3. 设置几项默认 ST 美颜参数。

完整面板仍保留 Tencent Effect API 的实现，后续如果要接入 STMobile，需要重写面板参数映射。

## 调用链对比

### 流程图

ZEGO 文档流程：

```mermaid
flowchart TD
  A["Flutter 页面<br/>BeautyCustomProcessPage"] --> B["STMobileFlutterPlugin<br/>Dart 统一 API"]
  B --> C["MethodChannel<br/>s_t_mobile_flutter_plugin"]
  C --> D1["Android<br/>STMobileFlutterPlugin.java"]
  C --> D2["iOS<br/>STMobileFlutterPlugin.m"]

  D1 --> E1["STMobileEffectsBridge<br/>低频控制命令"]
  D2 --> E2["STMobileEffectsBridge<br/>低频控制命令"]
  E1 --> F1["Android ST engine/render"]
  E2 --> F2["iOS STMobileWrapper / EffectsProcess"]

  G1["Android ZEGO native texture callback"] --> H1["STMobileEffectsBridge<br/>高频帧处理"]
  H1 --> I1["processTexture<br/>输入 textureId"]
  I1 --> J1["返回 processed textureId"]
  J1 --> K1["ZEGO 发送处理后纹理"]

  G2["iOS ZEGO native CVPixelBuffer callback"] --> H2["STMobileEffectsBridge<br/>高频帧处理"]
  H2 --> I2["processPixelBufferInPlace<br/>输入 CVPixelBuffer"]
  I2 --> J2["写回 / 输出 CVPixelBuffer"]
  J2 --> K2["ZEGO 发送处理后 PixelBuffer"]
```

当前腾讯 TRTC 项目流程：

```mermaid
flowchart TD
  A["Flutter TRTCPage"] --> B["trtcCloud.enableCustomVideoProcess(open)"]
  B --> C["MethodChannel<br/>trtcCloudChannel"]
  C --> D1["Android<br/>TRTCCloudPlugin.enableCustomVideoProcess"]
  C --> D2["iOS<br/>CloudManager.enableCustomVideoProcess"]

  R1["Android MainActivity"] --> S1["TRTCCloudPlugin.register<br/>new STXmagicProcesserFactory"]
  R2["iOS AppDelegate"] --> S2["TencentTRTCCloud.register<br/>STMobileTRTCProcesserFactory"]

  S1 --> D1
  S2 --> D2

  D1 --> E1["factory.createCustomBeautyProcesser"]
  E1 --> F1["STXmagicProcesser<br/>ITXCustomBeautyProcesser"]
  F1 --> G1["TRTC setLocalVideoProcessListener"]
  G1 --> H1["ProcessVideoFrame.onProcessVideoFrame"]
  H1 --> I1["TXCustomBeautyVideoFrame<br/>Texture2D + Texture"]
  I1 --> J1["STEffectsRender.processTexture"]
  J1 --> K1["回写 dstFrame.texture.textureId"]

  D2 --> E2["factory.createCustomBeautyProcesser"]
  E2 --> F2["STMobileTRTCProcesserFactory<br/>ITXCustomBeautyProcesser"]
  F2 --> G2["TRTC setLocalVideoProcessDelegete"]
  G2 --> H2["ProcessVideoFrame.onProcessVideoFrame"]
  H2 --> I2["ITXCustomBeautyVideoFrame<br/>NV12 + PixelBuffer"]
  I2 --> J2["STMobileWrapper.processGetBufferByPixelBuffer"]
  J2 --> K2["回写 dstFrame.pixelBuffer"]
```

当前项目 Dart 控制层混用状态：

```mermaid
flowchart LR
  A["Flutter 页面"] --> B1["STMobileFlutterPlugin"]
  A --> B2["TencentEffectApi"]

  B1 --> C1["MethodChannel<br/>s_t_mobile_flutter_plugin"]
  C1 --> D1["STMobileFlutterPlugin.java / .m"]
  D1 --> E1["STEffectManager / STMobileWrapper"]

  B2 --> C2["tencent_effect_flutter"]
  C2 --> D2["Xmagic / Tencent Effect 流程"]

  A --> B3["TRTCCloud.enableCustomVideoProcess"]
  B3 --> C3["tencent_trtc_cloud"]
  C3 --> D3["ITXCustomBeautyProcesser"]
  D3 --> E3["ST 处理器"]
```

### ZEGO 文档链路

```text
Flutter 页面 / BeautyCustomProcessPage
  -> STMobileFlutterPlugin
  -> MethodChannel s_t_mobile_flutter_plugin
  -> STMobileFlutterPlugin.java / STMobileFlutterPlugin.m
  -> STMobileEffectsBridge
  -> STEffectsEngine / STEffectsRender / STMobileWrapper

ZEGO 每帧 callback
  -> STMobileEffectsBridge
  -> ST engine
  -> 返回 processed texture / pixelBuffer
```

### 当前腾讯 TRTC 项目链路

```text
Flutter TRTCPage
  -> trtcCloud.enableCustomVideoProcess(open)
  -> MethodChannel trtcCloudChannel
  -> TRTCCloudPlugin / TencentTRTCCloud
  -> setLocalVideoProcessListener / setLocalVideoProcessDelegete
  -> ProcessVideoFrame
  -> ITXCustomBeautyProcesser
  -> STXmagicProcesserFactory / STMobileTRTCProcesserFactory
  -> STEffectsRender / STMobileWrapper
```

低频控制命令：

```text
Flutter
  -> STMobileFlutterPlugin
  -> MethodChannel s_t_mobile_flutter_plugin
  -> STMobileFlutterPlugin.java / STMobileFlutterPlugin.m
  -> STEffectManager / STMobileWrapper
```

但面板控制仍有另一条旧链路：

```text
BeautyPanelView
  -> DefaultPanelViewCallBack
  -> TencentEffectApi.setEffect
  -> tencent_effect_flutter
```

## 对当前项目的判断

当前项目和 ZEGO 文档相比：

- 已做到 RTC 高频帧不回 Dart。
- 已通过 ST 插件实现 TRTC 自定义视频处理。
- 未使用 `STMobileEffectsBridge` 作为统一 native 边界。
- Dart 控制层未完全统一到 `STMobileFlutterPlugin`。
- 项目中仍保留 Tencent Effect demo 的初始化、资源复制、面板和参数体系。

## 如果要向 ZEGO 文档结构收敛

建议目标：

1. Flutter 页面侧只保留 `STMobileFlutterPlugin` 作为 Effects 对外入口。
2. TRTC 高频帧继续不走 Dart，可以继续用 `ITXCustomBeautyProcesser`，但内部再收口到统一 bridge 或统一 manager。
3. `DefaultPanelViewCallBack` 不再调用 `TencentEffectApi.setEffect`，改为映射到 `STMobileFlutterPlugin` 的 `setBeautyStrength`、`setBeautyBuffer`、`changePackage` 等接口。
4. 清理 TRTC 页面中 Tencent Effect 相关生命周期调用，例如 `TencentEffectApi.onResume/onPause`，除非仍保留 Tencent Effect Live 页面。
5. 明确区分 Live 页面和 TRTC 页面：
   - Live 页面如果继续使用 Tencent Effect，则保留 `TXLivePluginManager` + `XmagicProcesserFactory`。
   - TRTC 页面如果切到 STMobile，则只注册 `TRTCCloudPlugin.register(new STXmagicProcesserFactory())` / `TencentTRTCCloud registerWithCustomBeautyProcesserFactory:STMobileTRTCProcesserFactory`。

## 一句话总结

ZEGO 文档是“STMobileFlutterPlugin + STMobileEffectsBridge”的统一封装方案；当前腾讯 TRTC 项目是“TRTC 自定义美颜处理器协议 + STMobile 处理器”的桥接方案。两者高频帧处理原则一致，但本项目 Dart 控制层和 native 边界还没有完全统一到 ZEGO 文档描述的结构。
