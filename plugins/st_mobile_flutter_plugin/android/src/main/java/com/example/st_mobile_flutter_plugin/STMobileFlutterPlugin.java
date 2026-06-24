package com.example.st_mobile_flutter_plugin;

import androidx.annotation.NonNull;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import android.app.Activity;
import android.util.Log;

import com.softsugar.sensear.model.STEffect3DBeautyPartInfo;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import io.flutter.view.TextureRegistry;

public class STMobileFlutterPlugin implements FlutterPlugin, ActivityAware, MethodCallHandler {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private static final String TAG = "STMobileFlutterPlugin";
  private MethodChannel channel;
  STEffect3DBeautyPartInfo[] beautyPartInfos;

  private TextureRegistry textures ;
  private Activity activity;
  private boolean mLogSwitch = true;
  private final STMobileEffectsBridge effectsBridge = STMobileEffectsBridge.getInstance();

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
    channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "s_t_mobile_flutter_plugin");
    channel.setMethodCallHandler(this);

    // 参考flutter官方提供的video_playe插件源码
    this.textures = flutterPluginBinding.getTextureRegistry();
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {

    Map<String, Number> arguments = (Map<String, Number>) call.arguments;
    if (call.method.equals("initialiseWrapper")) {
      TextureRegistry.SurfaceTextureEntry entry = textures.createSurfaceTexture();
      byte[] licBuffer = call.argument("buffer");
      effectsBridge.initialize(activity.getApplicationContext(), licBuffer, mLogSwitch);

      result.success(entry.id());

    } else if (call.method.equals("authenticate")) {
      result.success(-1);

    } else if (call.method.equals("releaseSources")) {
      releaseEffectsHandles();
      result.success(0);

    } else if (call.method.equals("addSubModel")) {
      byte[] buffer = call.argument("buffer");

      new Thread(() -> result.success(effectsBridge.loadSubModelFromBuffer(buffer))).start();

    } else if (call.method.equals("addAnimalSubModel")) {
      byte[] buffer = call.argument("buffer");

      new Thread(() -> result.success(effectsBridge.loadAnimalSubModelFromBuffer(buffer))).start();

    } else if (call.method.equals("changePackage")) {
      byte[] buffer = call.argument("buffer");
      result.success(effectsBridge.addPackageFromBuffer(buffer));

    } else if (call.method.equals("removePackage")) {
      int packageId = (int)call.argument("packageID");
      result.success(effectsBridge.removeEffectById(packageId));

    }else if (call.method.equals("removeAllPackage")) {
      effectsBridge.clearAll();
      result.success(0);

    } else if (call.method.equals("processBuffer")) {
      result.success(-1);

    }else if (call.method.equals("setBeautyGroupStrength")) {
      int packageId = arguments.get("packageID").intValue();
      int type = arguments.get("type").intValue();
      double strength = arguments.get("strength").doubleValue();
      result.success(effectsBridge.setPackageBeautyGroupStrength(packageId, type, (float)strength));
    }else if (call.method.equals("setBeautyBuffer")) {
      byte[] buffer = call.argument("buffer");
      int type = arguments.get("type").intValue();
      result.success(effectsBridge.setBeautyFromBuffer(type, buffer));
    }else if (call.method.equals("setBeautyMode")) {
      int type = arguments.get("type").intValue();
      int mode = arguments.get("mode").intValue();
      result.success(effectsBridge.setBeautyMode(type, mode));
    }else if (call.method.equals("setBeautyStrength")) {
      int type = arguments.get("type").intValue();
      double strength = arguments.get("strength").doubleValue();
      result.success(effectsBridge.setBeautyStrength(type, (float)strength));
    } else if (call.method.equals("get3DBeautyParts")) {
      beautyPartInfos = effectsBridge.get3DBeautyParts();

      List<Map<Object, Object>> paramList = new ArrayList<>();
      for (STEffect3DBeautyPartInfo item : beautyPartInfos) {
        Map<Object, Object> itemMap = new HashMap<>();
        itemMap.put("name", new String(item.getName()));
        itemMap.put("part_id", item.getPart_id());
        itemMap.put("strength", item.getStrength());
        itemMap.put("strength_min", item.getStrength_min());
        itemMap.put("strength_max", item.getStrength_max());
        paramList.add(itemMap);
      }

      Map<String, List<Map<Object, Object>>> map = new HashMap<>();
      map.put("info", paramList);
      result.success(map);
    } else if (call.method.equals("set3DBeautyStrength")) {
      String name = call.argument("name");
      double strength = call.argument("strength");
      for(STEffect3DBeautyPartInfo item : beautyPartInfos) {
        if (new String(item.getName()).equals(name)) {
          item.setStrength((float) strength);
        }
      }
      result.success(effectsBridge.set3dBeautyPartsStrength(beautyPartInfos));
    } else if (call.method.equals("removeAllPackages")){
      effectsBridge.clearAll();
      result.success(0);

    } else if (call.method.equals("takePicture")){
      result.success(-1);

    }else if (call.method.equals("getTriggerAction")){
      long config = effectsBridge.getHumanTriggerActions();
      Log.e(TAG, "detect config: "+Long.toHexString(config) );

      result.success(config);

    } else if (call.method.equals("setBeautyParam")){
      int param = arguments.get("param").intValue();
      int value = arguments.get("value").intValue();
      result.success(effectsBridge.setBeautyParam(param, value));
    } else if (call.method.equals("changeCustomEvent")){
      result.success(-1);
    } else if (call.method.equals("startPreview")) {
      result.success(-1);
    } else if (call.method.equals("stopPreview")) {
      result.success(-1);
    } else if (call.method.equals("showOriginal")) {
      boolean original = call.argument("original");
      effectsBridge.setShowOrigin(original);
      result.success(0);
    } else if (call.method.equals("switchCamera")) {
      STXmagicProcesserFactory.STXmagicProcesser.setUsingFrontCamera(
              !STXmagicProcesserFactory.STXmagicProcesser.isUsingFrontCamera()
      );
      STXmagicProcesserFactory.STXmagicProcesser.notifyCameraSwitch();
      result.success(0);
    }else if (call.method.equals("enableLog")) {
      mLogSwitch = call.argument("enable");
      result.success(0);
    }else if (call.method.equals("setAgoraEffectsEnabled")) {
      Boolean enabled = call.argument("enabled");
      effectsBridge.setProcessingEnabled(enabled != null && enabled);
      result.success(0);
    }else if (call.method.equals("pause")) {
      result.success(0);
    }else if (call.method.equals("resume")) {
      result.success(0);
    }else {
      result.notImplemented();
    }
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    channel.setMethodCallHandler(null);
  }

  private void releaseEffectsHandles() {
    effectsBridge.release();
  }

  @Override
  public void onAttachedToActivity(ActivityPluginBinding binding) {
    activity = binding.getActivity();
    STXmagicProcesserFactory.STXmagicProcesser.setHostActivity(activity);
  }

  @Override
  public void onDetachedFromActivityForConfigChanges() {
    this.onDetachedFromActivity();
  }

  @Override
  public void onReattachedToActivityForConfigChanges(ActivityPluginBinding binding) {
    this.onAttachedToActivity(binding);
  }

  @Override
  public void onDetachedFromActivity() {
    STXmagicProcesserFactory.STXmagicProcesser.setHostActivity(null);
    activity = null;
  }
}
