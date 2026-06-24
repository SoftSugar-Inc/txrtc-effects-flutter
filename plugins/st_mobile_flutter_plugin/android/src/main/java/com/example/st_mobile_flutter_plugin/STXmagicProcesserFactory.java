package com.example.st_mobile_flutter_plugin;

import android.os.Looper;
import android.util.Log;
import android.app.Activity;

import com.tencent.live.beauty.custom.ITXCustomBeautyProcesser;
import com.tencent.live.beauty.custom.ITXCustomBeautyProcesserFactory;
import com.tencent.live.beauty.custom.TXCustomBeautyDef;
import com.tencent.live.beauty.custom.TXCustomBeautyDef.TXCustomBeautyVideoFrame;

/**
 * tencent_effect_flutter
 * Created by kevinxlhua on 2022/8/12.
 * Copyright (c) 2020 Tencent. All rights reserved
 */


public class STXmagicProcesserFactory implements ITXCustomBeautyProcesserFactory {

    private static String TAG= STXmagicProcesserFactory.class.getName();

    private STXmagicProcesser processer;


    @Override
    public ITXCustomBeautyProcesser createCustomBeautyProcesser() {
        if (processer == null) {
            processer = new STXmagicProcesser();
        }
        processer.create();
        Log.d(TAG,"createCustomBeautyProcesser  threadName = " + Thread.currentThread().getName());
        return processer;
    }

    @Override
    public void destroyCustomBeautyProcesser() {
        if(processer!=null){
            Log.d(TAG,"destroyCustomBeautyProcesser destroy xmagic  threadName = "
                    + Thread.currentThread().getName());
            if (Thread.currentThread() != Looper.getMainLooper().getThread()) { //
                processer.destroy();
            }
        }
    }

    public static class STXmagicProcesser implements ITXCustomBeautyProcesser {
        private static final int CAMERA_SWITCH_BLACK_OUTPUT_FRAMES = 3;
        private final STMobileEffectsBridge effectsBridge = STMobileEffectsBridge.getInstance();
        private final TextureBlackClearer textureBlackClearer = new TextureBlackClearer();
        private static int blackOutputFramesRemaining;
        private static volatile DeviceOrientationProvider orientationProvider;
        private static volatile boolean usingFrontCamera = true;

        public static void notifyCameraSwitch() {
            blackOutputFramesRemaining = CAMERA_SWITCH_BLACK_OUTPUT_FRAMES;
            Log.d(TAG, "notifyCameraSwitch: blackOutputFramesRemaining=" + blackOutputFramesRemaining);
        }

        public static void setHostActivity(Activity activity) {
            DeviceOrientationProvider provider = orientationProvider;
            if (provider != null) {
                provider.release();
                orientationProvider = null;
            }
            if (activity != null) {
                orientationProvider = new DeviceOrientationProvider(activity);
            }
        }

        public static void setUsingFrontCamera(boolean usingFrontCamera) {
            STXmagicProcesser.usingFrontCamera = usingFrontCamera;
        }

        public static boolean isUsingFrontCamera() {
            return usingFrontCamera;
        }

        void create() {
            effectsBridge.setProcessingEnabled(true);
        }

        void destroy() {
            effectsBridge.setProcessingEnabled(false);
            textureBlackClearer.release();
            blackOutputFramesRemaining = 0;
        }

        @Override
        public TXCustomBeautyDef.TXCustomBeautyPixelFormat getSupportedPixelFormat() {
            return TXCustomBeautyDef.TXCustomBeautyPixelFormat.TXCustomBeautyPixelFormatTexture2D;
        }

        @Override
        public TXCustomBeautyDef.TXCustomBeautyBufferType getSupportedBufferType() {
            return TXCustomBeautyDef.TXCustomBeautyBufferType.TXCustomBeautyBufferTypeTexture;
        }

        @Override
        public void onProcessVideoFrame(TXCustomBeautyVideoFrame srcFrame, TXCustomBeautyVideoFrame dstFrame) {
            if (srcFrame == null || srcFrame.texture == null || dstFrame == null || dstFrame.texture == null) {
                return;
            }
            DeviceOrientationProvider provider = orientationProvider;
            int rotation = provider == null ? 0 : provider.getRotation(usingFrontCamera);
            Log.i("STXmagicProcesserFactory", "rotation==>>" + rotation);
            TextureProcessResult result = effectsBridge.processTexture(
                    srcFrame.texture.textureId,
                    srcFrame.width,
                    srcFrame.height,
                    rotation,
                    false
            );
            if (result != null) {
                clearProcessedTextureOnCameraSwitch(result);
                dstFrame.texture.textureId = result.getTextureId();
                dstFrame.width = result.getWidth();
                dstFrame.height = result.getHeight();
            } else {
                dstFrame.texture.textureId = srcFrame.texture.textureId;
                dstFrame.width = srcFrame.width;
                dstFrame.height = srcFrame.height;
            }
        }

        private void clearProcessedTextureOnCameraSwitch(TextureProcessResult result) {
            if (blackOutputFramesRemaining <= 0) {
                return;
            }
            textureBlackClearer.clear(result.getTextureId(), result.getWidth(), result.getHeight());
            blackOutputFramesRemaining--;
            Log.d(TAG, "camera switch clear processed textureId=" + result.getTextureId()
                    + ", remaining=" + blackOutputFramesRemaining);
        }
    }
}
