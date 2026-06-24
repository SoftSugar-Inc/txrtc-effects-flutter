package com.example.st_mobile_flutter_plugin;

import android.app.Activity;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.util.Log;

public class DeviceOrientationProvider {
    private static final String TAG = "DeviceOrientationProvider";
    private SensorManager sensorManager;
    private volatile int deviceOrientation = 1;

    private final SensorEventListener sensorEventListener = new SensorEventListener() {
        @Override
        public void onAccuracyChanged(Sensor sensor, int accuracy) {
        }

        @Override
        public void onSensorChanged(SensorEvent event) {
            if (event.sensor.getType() != Sensor.TYPE_ACCELEROMETER) {
                return;
            }

            float x = event.values[0];
            float y = event.values[1];
            if (Math.abs(x) <= 3 && Math.abs(y) <= 3) {
                return;
            }

            if (Math.abs(x) > Math.abs(y)) {
                deviceOrientation = x > 0 ? 0 : 2;
            } else {
                deviceOrientation = y > 0 ? 1 : 3;
            }
        }
    };

    public DeviceOrientationProvider(Activity activity) {
        if (activity == null) {
            return;
        }
        sensorManager = (SensorManager) activity.getSystemService(Activity.SENSOR_SERVICE);
        Sensor accelerometer = sensorManager == null ? null : sensorManager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER);
        if (accelerometer != null) {
            sensorManager.registerListener(sensorEventListener, accelerometer, SensorManager.SENSOR_DELAY_NORMAL);
        }
    }

    public int getRotation(boolean usingFrontCamera) {
        int currentDeviceOrientation = deviceOrientation;
        Log.i(TAG, "getRotation deviceOrientation=" + currentDeviceOrientation
                + ", usingFrontCamera=" + usingFrontCamera);

        if (!usingFrontCamera) {
            switch (currentDeviceOrientation) {
                case 0:
                    return 270;
                case 1:
                    return 0;
                case 2:
                    return 90;
                case 3:
                    return 180;
                default:
                    return 0;
            }
        }

        switch (currentDeviceOrientation) {
            case 0:
                return 90;
            case 1:
                return 0;
            case 2:
                return 270;
            case 3:
                return 180;
            default:
                return 0;
        }
    }

    void release() {
        if (sensorManager != null) {
            sensorManager.unregisterListener(sensorEventListener);
            sensorManager = null;
        }
    }
}
