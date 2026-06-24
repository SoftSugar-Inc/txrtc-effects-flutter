package com.example.st_mobile_flutter_plugin;

import android.opengl.GLES20;

class TextureBlackClearer {
    private int attachedTextureId = -1;
    private int frameBufferId = -1;
    private int textureWidth;
    private int textureHeight;

    void clear(int textureId, int width, int height) {
        if (textureId <= 0 || width <= 0 || height <= 0) {
            return;
        }

        ensureFrameBuffer(textureId, width, height);
        if (frameBufferId <= 0) {
            return;
        }

        int[] lastViewport = new int[4];
        int[] lastFrameBuffer = new int[1];
        GLES20.glGetIntegerv(GLES20.GL_VIEWPORT, lastViewport, 0);
        GLES20.glGetIntegerv(GLES20.GL_FRAMEBUFFER_BINDING, lastFrameBuffer, 0);

        GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, frameBufferId);
        GLES20.glViewport(0, 0, width, height);
        GLES20.glClearColor(0f, 0f, 0f, 1f);
        GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT);
        GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, lastFrameBuffer[0]);
        GLES20.glViewport(lastViewport[0], lastViewport[1], lastViewport[2], lastViewport[3]);
    }

    void release() {
        if (frameBufferId > 0) {
            GLES20.glDeleteFramebuffers(1, new int[]{frameBufferId}, 0);
            frameBufferId = -1;
        }
        attachedTextureId = -1;
        textureWidth = 0;
        textureHeight = 0;
    }

    private void ensureFrameBuffer(int textureId, int width, int height) {
        if (frameBufferId > 0
                && attachedTextureId == textureId
                && textureWidth == width
                && textureHeight == height) {
            return;
        }

        release();

        attachedTextureId = textureId;
        textureWidth = width;
        textureHeight = height;

        int[] frameBuffers = new int[1];
        GLES20.glGenFramebuffers(1, frameBuffers, 0);
        frameBufferId = frameBuffers[0];
        GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, frameBufferId);
        GLES20.glFramebufferTexture2D(GLES20.GL_FRAMEBUFFER, GLES20.GL_COLOR_ATTACHMENT0,
                GLES20.GL_TEXTURE_2D, attachedTextureId, 0);
        GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, 0);
    }
}
