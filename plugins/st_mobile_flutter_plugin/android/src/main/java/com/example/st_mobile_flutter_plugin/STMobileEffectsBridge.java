package com.example.st_mobile_flutter_plugin;

import android.content.Context;
import android.util.Log;

import com.blankj.utilcode.util.LogUtils;
import com.softsugar.sensear.engine.STEffectsEngine;
import com.softsugar.sensear.engine.STEffectsEngineI;
import com.softsugar.sensear.engine.STRenderMode;
import com.softsugar.sensear.engine.STTextureFormat;
import com.softsugar.sensear.model.STEffect3DBeautyPartInfo;
import com.softsugar.sensear.model.STEffectTexture;

public class STMobileEffectsBridge {
  private static final String TAG = "STMobileEffectsBridge";
  private static final STMobileEffectsBridge INSTANCE = new STMobileEffectsBridge();

  private final Object effectsLock = new Object();
  private STEffectsEngineI effectsEngine;
  private boolean processingEnabled;

  private STMobileEffectsBridge() {}

  public static STMobileEffectsBridge getInstance() {
    return INSTANCE;
  }

  void initialize(Context context, byte[] licenseBuffer, boolean logSwitch) {
    synchronized (effectsLock) {
      releaseLocked();
      LogUtils.getConfig()
              .setLogSwitch(logSwitch)
              .setBorderSwitch(false)
              .setLogHeadSwitch(true)
              .setGlobalTag("SoftSugarLog");
      effectsEngine = new STEffectsEngine();
      effectsEngine.checkLicenseFromBuffer(context.getApplicationContext(), licenseBuffer);
      effectsEngine.setLoggable(logSwitch);
      effectsEngine.setNativeLoggable(logSwitch);
      effectsEngine.init(context.getApplicationContext(), STRenderMode.PREVIEW.getMode());
      effectsEngine.disableInternalTextureNormalization();
    }
  }

  int loadSubModelFromBuffer(byte[] buffer) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.loadSubModelFromBuffer(buffer) : -1;
    }
  }

  int loadAnimalSubModelFromBuffer(byte[] buffer) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.loadAnimalSubModelFromBuffer(buffer) : -1;
    }
  }

  int addPackageFromBuffer(byte[] buffer) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.addPackageFromBuffer(buffer) : -1;
    }
  }

  int removeEffectById(int packageId) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.removeEffectById(packageId) : -1;
    }
  }

  void clearAll() {
    synchronized (effectsLock) {
      if (effectsEngine != null) {
        effectsEngine.clearAll();
      }
    }
  }

  int setPackageBeautyGroupStrength(int packageId, int type, float strength) {
    synchronized (effectsLock) {
      return effectsEngine != null
              ? effectsEngine.setPackageBeautyGroupStrength(packageId, type, strength)
              : -1;
    }
  }

  int setBeautyFromBuffer(int type, byte[] buffer) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.setBeautyFromBuffer(type, buffer) : -1;
    }
  }

  int setBeautyMode(int type, int mode) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.setBeautyMode(type, mode) : -1;
    }
  }

  int setBeautyStrength(int type, float strength) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.setBeautyStrength(type, strength) : -1;
    }
  }

  STEffect3DBeautyPartInfo[] get3DBeautyParts() {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.get3DBeautyParts() : new STEffect3DBeautyPartInfo[0];
    }
  }

  int set3dBeautyPartsStrength(STEffect3DBeautyPartInfo[] beautyPartInfos) {
    synchronized (effectsLock) {
      return effectsEngine != null
              ? effectsEngine.set3dBeautyPartsStrength(beautyPartInfos, beautyPartInfos.length)
              : -1;
    }
  }

  long getHumanTriggerActions() {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.getHumanTriggerActions() : 0;
    }
  }

  int setBeautyParam(int param, int value) {
    synchronized (effectsLock) {
      return effectsEngine != null ? effectsEngine.setBeautyParam(param, value) : -1;
    }
  }

  void setShowOrigin(boolean original) {
    synchronized (effectsLock) {
      if (effectsEngine != null) {
        effectsEngine.setShowOrigin(original);
      }
    }
  }

  void setProcessingEnabled(boolean enabled) {
    synchronized (effectsLock) {
      processingEnabled = enabled;
    }
  }

  public TextureProcessResult processTexture(
          int textureId,
          int width,
          int height,
          int rotation,
          boolean needMirror
  ) {
    synchronized (effectsLock) {
      if (!processingEnabled || effectsEngine == null) {
        return null;
      }

      STEffectTexture inputTexture = new STEffectTexture(
              textureId,
              width,
              height,
              STTextureFormat.FORMAT_TEXTURE_2D.getFormat()
      );
      com.softsugar.sensear.engine.glutils.STEffectsInput input =
              new com.softsugar.sensear.engine.glutils.STEffectsInput(
                      inputTexture,
                      null,
                      rotation,
                      rotation,
                      false,
                      false,
                      0
              );
      com.softsugar.sensear.engine.glutils.STEffectsOutput engineOutput =
              new com.softsugar.sensear.engine.glutils.STEffectsOutput(0, null, null);
      int ret = effectsEngine.processTexture(input, engineOutput);
      if (ret == 0) {
        return new TextureProcessResult(engineOutput.getTextureId(), width, height);
      }

      Log.e(TAG, "processTexture failed: " + ret);
      return null;
    }
  }

  public void release() {
    synchronized (effectsLock) {
      releaseLocked();
      processingEnabled = false;
    }
  }

  private void releaseLocked() {
    if (effectsEngine != null) {
      effectsEngine.release();
      effectsEngine = null;
    }
  }
}
