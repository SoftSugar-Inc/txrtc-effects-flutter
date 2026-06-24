//
//  STMobileTRTCProcesserFactory.m
//  st_mobile_flutter_plugin
//
//  Created by 马浩萌 on 2025/1/15.
//

#import "STMobileTRTCProcesserFactory.h"
#import "STMobileTRTCEffectImp.h"

@import CoreMotion;
@import UIKit;

static NSString * const STMobileTRTCUsingFrontCameraNotification = @"STMobileTRTCUsingFrontCameraNotification";
static NSString * const STMobileTRTCUsingFrontCameraKey = @"usingFrontCamera";

@implementation STMobileTRTCProcesserFactory
{
    CVPixelBufferRef _inputPixelBuffer;
    CVPixelBufferRef _retainedOutputPixelBuffer;
    CMMotionManager *_motionManager;
    BOOL _usingFrontCamera;
    NSInteger _orientationFrameCount;
    UIDeviceOrientation _lastLoggedPhysicalOrientation;
    NSInteger _lastLoggedRotate;
    size_t _lastLoggedWidth;
    size_t _lastLoggedHeight;
    BOOL _didLogRotationKVCFailure;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _usingFrontCamera = YES;
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(handleUsingFrontCameraNotification:)
                                                     name:STMobileTRTCUsingFrontCameraNotification
                                                   object:nil];
        [self ensureMotionUpdates];
    }
    return self;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [_motionManager stopAccelerometerUpdates];
}

- (void)handleUsingFrontCameraNotification:(NSNotification *)notification {
    NSNumber *usingFrontCamera = notification.userInfo[STMobileTRTCUsingFrontCameraKey];
    if ([usingFrontCamera isKindOfClass:NSNumber.class]) {
        _usingFrontCamera = usingFrontCamera.boolValue;
    }
}

- (void)ensureMotionUpdates {
    if (!_motionManager) {
        _motionManager = [[CMMotionManager alloc] init];
        _motionManager.accelerometerUpdateInterval = 0.2;
    }
    if (_motionManager.isAccelerometerAvailable && !_motionManager.isAccelerometerActive) {
        [_motionManager startAccelerometerUpdates];
    }
}

- (UIDeviceOrientation)currentPhysicalDeviceOrientation {
    [self ensureMotionUpdates];
    CMAccelerometerData *accelerometerData = _motionManager.accelerometerData;
    if (!accelerometerData) {
        return UIDeviceOrientationPortrait;
    }

    double x = accelerometerData.acceleration.x;
    double y = accelerometerData.acceleration.y;
    if (x >= 0.75) {
        return UIDeviceOrientationLandscapeRight;
    }
    if (x <= -0.75) {
        return UIDeviceOrientationLandscapeLeft;
    }
    if (y <= -0.75) {
        return UIDeviceOrientationPortrait;
    }
    if (y >= 0.75) {
        return UIDeviceOrientationPortraitUpsideDown;
    }
    return UIDeviceOrientationPortrait;
}

- (st_rotate_type)stRotateForPhysicalOrientation:(UIDeviceOrientation)orientation
                           captureDevicePosition:(AVCaptureDevicePosition)position {
    BOOL isFrontCamera = position == AVCaptureDevicePositionFront;
    BOOL isMirrored = NO;
    switch (orientation) {
        case UIDeviceOrientationPortrait:
            return ST_CLOCKWISE_ROTATE_0;
        case UIDeviceOrientationPortraitUpsideDown:
            return ST_CLOCKWISE_ROTATE_180;
        case UIDeviceOrientationLandscapeLeft:
            return ((isFrontCamera && isMirrored) || (!isFrontCamera && !isMirrored))
                ? ST_CLOCKWISE_ROTATE_270
                : ST_CLOCKWISE_ROTATE_90;
        case UIDeviceOrientationLandscapeRight:
            return ((isFrontCamera && isMirrored) || (!isFrontCamera && !isMirrored))
                ? ST_CLOCKWISE_ROTATE_90
                : ST_CLOCKWISE_ROTATE_270;
        default:
            return ST_CLOCKWISE_ROTATE_0;
    }
}

- (st_rotate_type)effectiveSTRotateForPixelBuffer:(CVPixelBufferRef)pixelBuffer
                           captureDevicePosition:(AVCaptureDevicePosition)position {
    UIDeviceOrientation physicalOrientation = [self currentPhysicalDeviceOrientation];
    st_rotate_type physicalRotate = [self stRotateForPhysicalOrientation:physicalOrientation
                                                   captureDevicePosition:position];
    size_t width = CVPixelBufferGetWidth(pixelBuffer);
    size_t height = CVPixelBufferGetHeight(pixelBuffer);
    BOOL bufferIsLandscape = width > height;
    BOOL physicalIsLandscape = physicalOrientation == UIDeviceOrientationLandscapeLeft
        || physicalOrientation == UIDeviceOrientationLandscapeRight;

    if (bufferIsLandscape && physicalIsLandscape && position != AVCaptureDevicePositionFront) {
        return ST_CLOCKWISE_ROTATE_0;
    }
    return physicalRotate;
}

- (NSString *)orientationName:(UIDeviceOrientation)orientation {
    switch (orientation) {
        case UIDeviceOrientationPortrait:
            return @"portrait";
        case UIDeviceOrientationPortraitUpsideDown:
            return @"portraitUpsideDown";
        case UIDeviceOrientationLandscapeLeft:
            return @"landscapeLeft";
        case UIDeviceOrientationLandscapeRight:
            return @"landscapeRight";
        case UIDeviceOrientationFaceUp:
            return @"faceUp";
        case UIDeviceOrientationFaceDown:
            return @"faceDown";
        case UIDeviceOrientationUnknown:
        default:
            return @"unknown";
    }
}

- (void)logFrameIfNeededWithPixelBuffer:(CVPixelBufferRef)pixelBuffer
                    physicalOrientation:(UIDeviceOrientation)physicalOrientation
                   captureDevicePosition:(AVCaptureDevicePosition)position
                                  rotate:(st_rotate_type)rotate {
    _orientationFrameCount += 1;
    size_t width = CVPixelBufferGetWidth(pixelBuffer);
    size_t height = CVPixelBufferGetHeight(pixelBuffer);
    BOOL shouldLog = _orientationFrameCount <= 3 || _orientationFrameCount % 60 == 0;
    shouldLog = shouldLog || _lastLoggedPhysicalOrientation != physicalOrientation;
    shouldLog = shouldLog || _lastLoggedRotate != (NSInteger)rotate;
    shouldLog = shouldLog || _lastLoggedWidth != width || _lastLoggedHeight != height;
    if (!shouldLog) {
        return;
    }

    _lastLoggedPhysicalOrientation = physicalOrientation;
    _lastLoggedRotate = (NSInteger)rotate;
    _lastLoggedWidth = width;
    _lastLoggedHeight = height;
    NSLog(@"[SMTRTC][ios] st_mobile frame=%ld size=%zux%zu camera=%@ physical=%@ rotate=%d",
          (long)_orientationFrameCount,
          width,
          height,
          position == AVCaptureDevicePositionFront ? @"front" : @"back",
          [self orientationName:physicalOrientation],
          rotate);
}

- (void)applyRotate:(st_rotate_type)rotate toBeautyFrame:(ITXCustomBeautyVideoFrame *)frame {
    if (!frame) {
        return;
    }

    @try {
        [frame setValue:@((NSInteger)rotate) forKey:@"rotation"];
    } @catch (NSException *exception) {
        if (!_didLogRotationKVCFailure) {
            _didLogRotationKVCFailure = YES;
            NSLog(@"[SMTRTC][ios] failed to set custom beauty frame rotation by KVC: %@",
                  exception.reason ?: exception.name);
        }
    }
}

- (id<ITXCustomBeautyProcesser> _Nonnull)createCustomBeautyProcesser {
//    NSLog(@"@mahaomeng call %s", __PRETTY_FUNCTION__);
    [self ensureMotionUpdates];
    if (![STMobileTRTCEffectImp shareSingleton].wapper) {
        [STMobileTRTCEffectImp shareSingleton].wapper = [[STMobileWrapper alloc] initWithConfig:@{
            
        } context:nil error:nil];
            
        [[STMobileTRTCEffectImp shareSingleton].wapper setHumanActionParam:ST_HUMAN_ACTION_PARAM_HEAD_SEGMENT_INSTANCE andVal:1.0 error:nil];
    }
    return self;
}

- (void)destroyCustomBeautyProcesser {
    @synchronized (self) {
        if (_inputPixelBuffer) {
            CVPixelBufferRelease(_inputPixelBuffer);
            _inputPixelBuffer = NULL;
        }
        if (_retainedOutputPixelBuffer) {
            CVPixelBufferRelease(_retainedOutputPixelBuffer);
            _retainedOutputPixelBuffer = NULL;
        }
        [_motionManager stopAccelerometerUpdates];
        [STMobileTRTCEffectImp shareSingleton].wapper = nil;
    }
//    NSLog(@"@mahaomeng call %s", __PRETTY_FUNCTION__);
}

- (enum ITXCustomBeautyPixelFormat)getSupportedPixelFormat {
//    NSLog(@"@mahaomeng call %s", __PRETTY_FUNCTION__);
    return ITXCustomBeautyPixelFormatNV12;
}

- (enum ITXCustomBeautyBufferType)getSupportedBufferType {
//    NSLog(@"@mahaomeng call %s", __PRETTY_FUNCTION__);
    return ITXCustomBeautyBufferTypePixelBuffer;
}

- (ITXCustomBeautyVideoFrame * _Nonnull)onProcessVideoFrameWithSrcFrame:(ITXCustomBeautyVideoFrame * _Nonnull)srcFrame
    dstFrame:(ITXCustomBeautyVideoFrame * _Nonnull)dstFrame {
    @synchronized (self) {
        STMobileWrapper *wrapper = [STMobileTRTCEffectImp shareSingleton].wapper;
        if (!wrapper || !srcFrame.pixelBuffer) {
            dstFrame.pixelBuffer = srcFrame.pixelBuffer;
            return dstFrame;
        }

        AVCaptureDevicePosition position = _usingFrontCamera ? AVCaptureDevicePositionFront : AVCaptureDevicePositionBack;
        UIDeviceOrientation physicalOrientation = [self currentPhysicalDeviceOrientation];
        st_rotate_type rotate = [self stRotateForPhysicalOrientation:physicalOrientation
                                               captureDevicePosition:position];
        size_t srcWidth = CVPixelBufferGetWidth(srcFrame.pixelBuffer);
        size_t srcHeight = CVPixelBufferGetHeight(srcFrame.pixelBuffer);
        BOOL bufferIsLandscape = srcWidth > srcHeight;
        BOOL physicalIsLandscape = physicalOrientation == UIDeviceOrientationLandscapeLeft
            || physicalOrientation == UIDeviceOrientationLandscapeRight;
        if (bufferIsLandscape && physicalIsLandscape && position != AVCaptureDevicePositionFront) {
            rotate = ST_CLOCKWISE_ROTATE_0;
        }
        [self logFrameIfNeededWithPixelBuffer:srcFrame.pixelBuffer
                          physicalOrientation:physicalOrientation
                         captureDevicePosition:position
                                        rotate:rotate];
        [self applyRotate:rotate toBeautyFrame:dstFrame];
        CVPixelBufferRef outputPixelBuffer = [wrapper processGetBufferByPixelBuffer:srcFrame.pixelBuffer rotate:rotate captureDevicePosition:position originPixelBuffer:&_inputPixelBuffer error:nil];
        if (!outputPixelBuffer) {
            dstFrame.pixelBuffer = srcFrame.pixelBuffer;
            return dstFrame;
        }

        CVPixelBufferRetain(outputPixelBuffer);
        if (_retainedOutputPixelBuffer) {
            CVPixelBufferRelease(_retainedOutputPixelBuffer);
        }
        _retainedOutputPixelBuffer = outputPixelBuffer;
    //    NSLog(@"@mahaomeng call %s", __PRETTY_FUNCTION__);
        dstFrame.pixelBuffer = outputPixelBuffer;
        return dstFrame;
    }
}

@end
