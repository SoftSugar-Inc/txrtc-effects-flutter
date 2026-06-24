//
//  STMobileWrapper.m
//  SenseMeEffects
//
//  Created by 马浩萌 on 2023/3/22.
//  Copyright © 2023 SoftSugar. All rights reserved.
//

#import "STMobileWrapper.h"
#import "EffectsProcess.h"
@import OpenGLES;
#import "STMobileConfigurations.h"

@interface STMobileWrapper ()

@property (nonatomic, strong) EffectsProcess *effectsProcess;
@property (nonatomic, strong) EAGLContext *glContext;

@property(nonatomic, assign) CVOpenGLESTextureCacheRef textureCache;

@end

@implementation STMobileWrapper
{
    GLuint _outTexture;
    CVPixelBufferRef _outputPixelBuffer;
    CVOpenGLESTextureRef _outputCVTexture;
    
    int _width, _height;
}

+ (BOOL)authorizeWithLicenseData:(NSData *)licenseData {
    return [EffectsProcess authorizeWithLicenseData:licenseData];
}

-(instancetype)initWithConfig:(NSDictionary *)config context:(nullable EAGLContext *)context error:(NSError **)error {
    NSString *license = config[@"license"];
    NSArray *models = config[@"models"];
    if ([EffectsProcess authrized] || [EffectsProcess authorizeWithLicensePath:license]) {
        _glContext = context;
        self = [super init];
        if (self) {
            self.effectsProcess  = [[EffectsProcess alloc] initWithType:EffectsTypePreview glContext:self.glContext];
            if (models) {
                for (NSString *model in models) {
                    [self.effectsProcess setModelPath:model];
                }
            }
        }
        return self;
    } else {
        return nil;
    }
}

#pragma mark - human action
-(void)addSubModel:(NSString *)path error:(NSError **)error {
    st_result_t ret = [self.effectsProcess addSubModel:path];
    wpThrowError(ret, error);
}

-(void)addSubModelFromBuffer:(NSData *)data error:(NSError **)error {
    st_result_t ret = [self.effectsProcess addSubModelFromBuffer:data];
    wpThrowError(ret, error);
}

-(void)addAnimalSubModel:(NSString *)path error:(NSError **)error {
    st_result_t ret = [self.effectsProcess addAnimalSubModel:path];
    wpThrowError(ret, error);
}

-(void)addAnimalSubModelFromBuffer:(NSData *)data error:(NSError **)error {
    st_result_t ret = [self.effectsProcess addAnimalSubModelFromBuffer:data];
    wpThrowError(ret, error);
}

- (uint64_t)getDetectConfig {
    uint64_t config = [self.effectsProcess getDetectConfig];
    return config;
}

-(void)setHumanActionParam:(st_human_action_param_type)param andVal:(float)val error:(NSError **)error {
    st_result_t ret = [self.effectsProcess setHumanActionParam:param andValue:val];
    wpThrowError(ret, error);
}

-(void)resetHumanAction {
    [self.effectsProcess resetHumanAction];
}

#pragma mark - 贴纸、风格
-(int)changePackage:(NSString *)packagePath error:(NSError **)error {
    int packageId;
    st_result_t ret = [self.effectsProcess changePackage:packagePath packageId:&packageId];
    wpThrowError(ret, error);
    return packageId;
}

-(int)changePackageWithBuffer:(NSData *)packageBuffer error:(NSError **)error {
    int packageId;
    st_result_t ret = [self.effectsProcess changePackageWithBuffer:packageBuffer packageId:&packageId];
    wpThrowError(ret, error);
    return packageId;
}

-(void)removePackage:(int)packageId error:(NSError **)error {
    st_result_t ret = [self.effectsProcess removeSticker:packageId];
    wpThrowError(ret, error);
}

-(void)clearPackagesError:(NSError **)error {
    st_result_t ret = [self.effectsProcess cleareStickers];
    wpThrowError(ret, error);
}

-(void)setPackageBeautyGroup:(int)packageId type:(st_effect_beauty_group_t)type strength:(CGFloat)strength error:(NSError **)error {
    st_result_t ret = [self.effectsProcess setPackageId:packageId groupType:type strength:strength];
    wpThrowError(ret, error);
}
#pragma mark -

#pragma mark - 美妆、美颜、滤镜
- (void)setBeautyParam:(st_effect_beauty_param_t)param andVal:(float)val error:(NSError **)error {
    st_result_t ret = [self.effectsProcess setBeautyParam:param andVal:val];
    wpThrowError(ret, error);
}

// 设置美颜素材包路径 - st_mobile_effect_set_beauty
-(void)setBeautyPath:(st_effect_beauty_type_t)type path:(NSString *)path error:(NSError **)error {
    st_result_t ret = [self.effectsProcess setEffectType:type path:path];
    wpThrowError(ret, error);
}

-(void)setBeautyBuffer:(st_effect_beauty_type_t)type buffer:(NSData *)buffer error:(NSError **)error {
    st_result_t ret = [self.effectsProcess setEffectType:type buffer:buffer];
    wpThrowError(ret, error);
}

// 设置美颜mode - st_mobile_effect_set_beauty_mode
-(void)setBeautyMode:(st_effect_beauty_type_t)type mode:(int)mode error:(NSError **)error {
    st_result_t ret = [self.effectsProcess setEffectType:type model:mode];
    wpThrowError(ret, error);
}

// 设置美颜强度 - st_mobile_effect_set_beauty_strength
-(void)setBeautyStrength:(st_effect_beauty_type_t)type strength:(CGFloat)strength error:(NSError **)error {
    st_result_t ret = [self.effectsProcess setEffectType:type value:strength];
    wpThrowError(ret, error);
}
#pragma mark -

#pragma mark - 3D微整形
// 获取当前3D微整形信息 st_moobile_effect_get_3d_beauty_parts_count+st_mobile_effect_get_3d_beauty_parts
-(NSArray<STMobileEffect3DBeautyPartInfo *> *)get3dBeautyPartsError:(NSError **)error {
    int partsSize;
    st_result_t ret = [self.effectsProcess get3dBeautyPartsSize:&partsSize];
    wpThrowError(ret, error);
    
    st_effect_3D_beauty_part_info_t parts[partsSize];
    ret = [self.effectsProcess get3dBeautyParts:parts fromSize:partsSize];
    wpThrowError(ret, error);

    NSMutableArray<STMobileEffect3DBeautyPartInfo *> *result = [NSMutableArray array];
    for (int i = 0; i < partsSize; i ++) {
        st_effect_3D_beauty_part_info_t part = parts[i];
        STMobileEffect3DBeautyPartInfo *partModel = [[STMobileEffect3DBeautyPartInfo alloc] init];
        partModel.name = [NSString stringWithUTF8String:part.name];
        partModel.partId = part.part_id;
        partModel.strength = part.strength;
        partModel.minStrength = part.strength_min;
        partModel.maxStrength = part.strength_max;
        partModel.index = i;
        [result addObject:partModel];
    }
    return result.copy;
}

-(NSArray<NSDictionary *> *)get3dBeautyPartsMapError:(NSError **)error {
    int partsSize;
    st_result_t ret = [self.effectsProcess get3dBeautyPartsSize:&partsSize];
    wpThrowError(ret, error);
    
    st_effect_3D_beauty_part_info_t parts[partsSize];
    ret = [self.effectsProcess get3dBeautyParts:parts fromSize:partsSize];
    wpThrowError(ret, error);

    NSMutableArray<NSDictionary *> *result = [NSMutableArray array];
    for (int i = 0; i < partsSize; i ++) {
        st_effect_3D_beauty_part_info_t part = parts[i];
        NSDictionary *info = @{
            @"name": [NSString stringWithUTF8String:part.name],
            @"part_id": @(part.part_id),
            @"strength": @(part.strength),
            @"strength_min": @(part.strength_min),
            @"strength_max": @(part.strength_max),
            @"index": @(i)
        };
        [result addObject:info];
    }
    
    [self.effectsProcess getMeshList];
    
    return result.copy;
}

// 设置3D微整形强度 - st_mobile_effect_set_3d_beauty_parts_strength
-(void)set3dBeautyPartsStrength:(NSArray<STMobileEffect3DBeautyPartInfo *> *)parts error:(NSError **)error {
    
}

-(void)set3dBeautyPartStrength:(STMobileEffect3DBeautyPartInfo *)part error:(NSError **)error {
    int partsSize;
    st_result_t ret = [self.effectsProcess get3dBeautyPartsSize:&partsSize];
    wpThrowError(ret, error);
    
    st_effect_3D_beauty_part_info_t parts[partsSize];
    ret = [self.effectsProcess get3dBeautyParts:parts fromSize:partsSize];
    wpThrowError(ret, error);
    
    parts[part.index].strength = part.strength;
    
    ret = [self.effectsProcess set3dBeautyPartsStrength:parts andVal:partsSize];
    wpThrowError(ret, error);
}

-(void)set3dBeautyPartMapStrength:(NSDictionary *)part error:(NSError **)error {
    int partsSize;
    st_result_t ret = [self.effectsProcess get3dBeautyPartsSize:&partsSize];
    wpThrowError(ret, error);
    
    st_effect_3D_beauty_part_info_t parts[partsSize];
    ret = [self.effectsProcess get3dBeautyParts:parts fromSize:partsSize];
    wpThrowError(ret, error);
    
    int index = [part[@"index"] intValue];
    float strength = [part[@"strength"] floatValue];
    parts[index].strength = strength;
    
    ret = [self.effectsProcess set3dBeautyPartsStrength:parts andVal:partsSize];
    wpThrowError(ret, error);
}
#pragma mark -

#pragma mark - try on
// 获取试妆信息 - st_mobile_effect_get_tryon_param
-(STMobileEffectTryonInfo *)getTryonParam:(st_effect_beauty_type_t)type error:(NSError **)error {
    st_effect_tryon_info_t *tryonInfo = malloc(sizeof(st_effect_tryon_info_t));
    st_result_t ret = [self.effectsProcess getTryon:tryonInfo andTryonType:type];
    wpThrowError(ret, error);

    STMobileColor *color = [[STMobileColor alloc] init];
    color.r = tryonInfo->color.r;
    color.g = tryonInfo->color.g;
    color.b = tryonInfo->color.b;
    color.a = tryonInfo->color.a;
    
    NSMutableArray<STMobileEffectTryonRegionInfo *> *reginsInfo = [NSMutableArray array];
    for (int i = 0; i < tryonInfo->region_count; i ++) {
        st_effect_tryon_region_info_t regionInfo = tryonInfo->region_info[i];
        STMobileEffectTryonRegionInfo *regionInfoModel = [[STMobileEffectTryonRegionInfo alloc] init];
        STMobileColor *regionColor = [[STMobileColor alloc] init];
        regionColor.r = regionInfo.color.r;
        regionColor.g = regionInfo.color.g;
        regionColor.b = regionInfo.color.b;
        regionColor.a = regionInfo.color.a;
        regionInfoModel.color = regionColor;
        regionInfoModel.regionId = regionInfo.region_id;
        regionInfoModel.strength = regionInfo.strength;
        [reginsInfo addObject:regionInfoModel];
    }
    
    STMobileEffectTryonInfo *tryonModel = [[STMobileEffectTryonInfo alloc] init];
    tryonModel.color = color;
    tryonModel.strength = tryonInfo->strength;
    tryonModel.lineWidthRatio = tryonInfo->line_width_ratio;
    tryonModel.midtone = tryonInfo->midtone;
    tryonModel.highlight = tryonInfo->highlight;
    tryonModel.lipFinishType = tryonInfo->lip_finish_type;
    tryonModel.regionInfo = reginsInfo.copy;
    
    free(tryonInfo);
    
    return tryonModel;
}

// 设置试妆信息 - st_mobile_effect_set_tryon_param
-(void)setTryon:(st_effect_beauty_type_t)type param:(STMobileEffectTryonInfo *)param error:(NSError **)error {
    int regionCount = (int)param.regionInfo.count;
    st_effect_tryon_region_info_t reginsInfo[regionCount];
    for (int i = 0; i < regionCount; i ++) {
        STMobileEffectTryonRegionInfo *regionInfoModel = param.regionInfo[i];
        STMobileColor *regionColor = regionInfoModel.color;
        st_color_t color = { regionColor.r, regionColor.g, regionColor.b, regionColor.a };
        reginsInfo[i].color = color;
        reginsInfo[i].strength = regionInfoModel.strength;
        reginsInfo[i].region_id = (int)regionInfoModel.regionId;
    }
    
    STMobileColor *tryonColor = param.color;
    st_color_t color = { tryonColor.r, tryonColor.g, tryonColor.b, tryonColor.a };
    st_effect_tryon_info_t tryonInfo = { color, param.strength, param.lineWidthRatio, param.midtone, param.highlight, param.lipFinishType, regionCount, *reginsInfo };
    st_result_t ret = [self.effectsProcess setTryon:&tryonInfo andTryonType:type];
    wpThrowError(ret, error);
}
#pragma mark -

-(CVPixelBufferRef)processGetBufferByPixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotate captureDevicePosition:(AVCaptureDevicePosition)position originPixelBuffer:(CVPixelBufferRef *)originPixelBuffer error:(NSError **)error {
    [self _processPixelBuffer:pixelBuffer rotate:rotate captureDevicePosition:position inputPixelBuffer:originPixelBuffer error:error];
    return _outputPixelBuffer;
}

-(GLuint)processGetTextureByPixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotate captureDevicePosition:(AVCaptureDevicePosition)position error:(NSError **)error {
    [self _processPixelBuffer:pixelBuffer rotate:rotate captureDevicePosition:position inputPixelBuffer:NULL error:error];
    return _outTexture;
}

-(void)processByPixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotate captureDevicePosition:(AVCaptureDevicePosition)position outputPixelBuffer:(CVPixelBufferRef *)outputPixelBuffer error:(NSError **)error {
    [self.effectsProcess setCurrentEAGLContext:self.glContext];
    GLuint outputTexture = 0;
    CVOpenGLESTextureRef ouputCVTexture = NULL;
    BOOL bSuccess = [self.effectsProcess getTextureWithPixelBuffer:*outputPixelBuffer
                                            texture:&outputTexture
                                          cvTexture:&ouputCVTexture
                                          withCache:self.textureCache];
    if (ouputCVTexture) {
        CFRelease(ouputCVTexture);
        ouputCVTexture = NULL;
    }
    if (!bSuccess) {
        NSLog(@"get origin textrue error");
        return;
    }
    
    [self.effectsProcess processPixelBuffer:pixelBuffer rotate:rotate cameraPosition:position outTexture:outputTexture outPixelFormat:ST_PIX_FMT_BGRA8888 outData:nil inputPixelBuffer:NULL];
}

-(void)_process2PixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotateType captureDevicePosition:(AVCaptureDevicePosition)position error:(NSError **)error {
    CVPixelBufferLockBaseAddress(pixelBuffer, 0);
    int width = (int)CVPixelBufferGetWidth(pixelBuffer);
    int heigh = (int)CVPixelBufferGetHeight(pixelBuffer);
    if(!_outTexture){
        if(_outTexture) {
            CVPixelBufferRelease(_outputPixelBuffer);
            _outputPixelBuffer = NULL;
            CFRelease(_outputCVTexture);
            _outputCVTexture = 0;
        }
        [self.effectsProcess createGLObjectWith:width
                                         height:heigh
                                        texture:&_outTexture
                                    pixelBuffer:&_outputPixelBuffer
                                      cvTexture:&_outputCVTexture];
    }
    st_mobile_human_action_t detectResult;
    memset(&detectResult, 0, sizeof(st_mobile_human_action_t));
    st_mobile_animal_result_t animalResult;
    memset(&animalResult, 0, sizeof(st_mobile_animal_result_t));

    st_result_t ret = [self.effectsProcess detectWithPixelBuffer:pixelBuffer
                                                          rotate:rotateType
                                                  cameraPosition:position
                                                     humanAction:&detectResult
                                                    animalResult:&animalResult];
    CVPixelBufferRef pixelBufferCopy = CVPixelBufferRetain(pixelBuffer);
    [self.effectsProcess renderPixelBuffer:pixelBufferCopy
                                    rotate:rotateType
                               humanAction:detectResult
                              animalResult:&animalResult
                                outTexture:self->_outTexture
                            outPixelFormat:ST_PIX_FMT_BGRA8888
                                   outData:nil];
    CVPixelBufferRelease(pixelBufferCopy);
    CVPixelBufferUnlockBaseAddress(pixelBuffer, 0);
}

-(void)_processPixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotate captureDevicePosition:(AVCaptureDevicePosition)position inputPixelBuffer:(CVPixelBufferRef *)inputPixelBuffer error:(NSError **)error {
    int width = (int)CVPixelBufferGetWidth(pixelBuffer);
    int heigh = (int)CVPixelBufferGetHeight(pixelBuffer);
    
    if(!_outTexture || _width != width || _height != heigh){
        _width = width; _height = heigh;
        if(_outTexture) {
            CVPixelBufferRelease(_outputPixelBuffer);
            _outputPixelBuffer = NULL;
            if (_outputCVTexture) CFRelease(_outputCVTexture);
            _outputCVTexture = 0;
        }
        [self.effectsProcess createGLObjectWith:width
                                         height:heigh
                                        texture:&_outTexture
                                    pixelBuffer:&_outputPixelBuffer
                                      cvTexture:&_outputCVTexture];
    }
    
//    CVPixelBufferLockBaseAddress(_outputPixelBuffer, 0);
//    st_result_t ret = [self.effectsProcess renderPixelBuffer:pixelBuffer rotate:rotate humanAction:detectResult animalResult:&animalResult outTexture:_outTexture outPixelFormat:ST_PIX_FMT_BGRA8888 outData:NULL];
//    CVPixelBufferUnlockBaseAddress(_outputPixelBuffer, 0);
    st_result_t ret = [self.effectsProcess processPixelBuffer:pixelBuffer rotate:rotate cameraPosition:position outTexture:_outTexture outPixelFormat:ST_PIX_FMT_BGRA8888 outData:nil inputPixelBuffer:inputPixelBuffer];
    wpThrowError(ret, error);
}

- (void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    [EAGLContext setCurrentContext:self.glContext];
    if (_outTexture) glDeleteTextures(1, &_outTexture);
    if (_outputPixelBuffer) CVPixelBufferRelease(_outputPixelBuffer);
    if (_outputCVTexture) CFRelease(_outputCVTexture);
    if (_textureCache) {
        CVOpenGLESTextureCacheFlush(_textureCache, 0);
        CFRelease(_textureCache);
        _textureCache = NULL;
    }
}

#pragma mark - properties
-(EAGLContext *)glContext {
    if (!_glContext) {
        _glContext = [[EAGLContext alloc] initWithAPI:kEAGLRenderingAPIOpenGLES3];
    }
    return _glContext;
}

-(CVOpenGLESTextureCacheRef)textureCache {
    if (!_textureCache) {
        CVOpenGLESTextureCacheCreate(kCFAllocatorDefault, NULL, self.glContext, NULL, &_textureCache);
    }
    return _textureCache;
}

@end
