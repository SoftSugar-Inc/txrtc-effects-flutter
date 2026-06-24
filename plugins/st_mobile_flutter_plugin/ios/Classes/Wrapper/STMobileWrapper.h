//
//  STMobileWrapper.h
//  SenseMeEffects
//
//  Created by 马浩萌 on 2023/3/22.
//  Copyright © 2023 SoftSugar. All rights reserved.
//

#import <Foundation/Foundation.h>

@import AVFoundation;

#import "STMobileWrapperObject.h"

NS_ASSUME_NONNULL_BEGIN

@interface STMobileWrapper : NSObject

@property (nonatomic, weak) id<STMobileObjectTrackerDelegate> objctTrackerDelegate;

+ (BOOL)authorizeWithLicenseData:(NSData *)licenseData;

-(instancetype)initWithConfig:(NSDictionary *)config context:(nullable EAGLContext *)context error:(NSError **)error NS_DESIGNATED_INITIALIZER;

#pragma mark - human action
-(void)addSubModel:(NSString *)path error:(NSError **)error;
-(void)addSubModelFromBuffer:(NSData *)data error:(NSError **)error;
-(void)addAnimalSubModel:(NSString *)path error:(NSError **)error;
-(void)addAnimalSubModelFromBuffer:(NSData *)data error:(NSError **)error;
-(uint64_t)getDetectConfig;
-(void)setHumanActionParam:(st_human_action_param_type)param andVal:(float)val error:(NSError **)error;
-(void)resetHumanAction;

#pragma mark - 贴纸、风格
// 添加/切换贴纸 - st_mobile_effect_change_package
-(int)changePackage:(NSString *)packagePath error:(NSError **)error;
-(int)changePackageWithBuffer:(NSData *)packageBuffer error:(NSError **)error;
// 通过id移除贴纸 - st_mobile_effect_remove_package
-(void)removePackage:(int)packageId error:(NSError **)error;
// 移除所有贴纸 - st_mobile_effect_clear_packages
-(void)clearPackagesError:(NSError **)error;
// 修改风格强度 - st_mobile_effect_set_package_beauty_group_strength
-(void)setPackageBeautyGroup:(int)packageId type:(st_effect_beauty_group_t)type strength:(CGFloat)strength error:(NSError **)error;

#pragma mark - 美妆、美颜、滤镜
- (void)setBeautyParam:(st_effect_beauty_param_t)param andVal:(float)val error:(NSError **)error;
// 设置美颜素材包路径 - st_mobile_effect_set_beauty
-(void)setBeautyPath:(st_effect_beauty_type_t)type path:(NSString *)path error:(NSError **)error;
-(void)setBeautyBuffer:(st_effect_beauty_type_t)type buffer:(NSData *)buffer error:(NSError **)error;
// 设置美颜mode - st_mobile_effect_set_beauty_mode
-(void)setBeautyMode:(st_effect_beauty_type_t)type mode:(int)mode error:(NSError **)error;
// 设置美颜强度 - st_mobile_effect_set_beauty_strength
-(void)setBeautyStrength:(st_effect_beauty_type_t)type strength:(CGFloat)strength error:(NSError **)error;

#pragma mark - 3D微整形
// 获取当前3D微整形信息 st_moobile_effect_get_3d_beauty_parts_count+st_mobile_effect_get_3d_beauty_parts
-(NSArray<STMobileEffect3DBeautyPartInfo *> *)get3dBeautyPartsError:(NSError **)error;
-(NSArray<NSDictionary *> *)get3dBeautyPartsMapError:(NSError **)error;

// 设置3D微整形强度 - st_mobile_effect_set_3d_beauty_parts_strength
//-(void)set3dBeautyPartsStrength:(NSArray<STMobileEffect3DBeautyPartInfo *> *)parts error:(NSError **)error;
-(void)set3dBeautyPartStrength:(STMobileEffect3DBeautyPartInfo *)part error:(NSError **)error;
-(void)set3dBeautyPartMapStrength:(NSDictionary *)part error:(NSError **)error;

#pragma mark - try on
// 获取试妆信息 - st_mobile_effect_get_tryon_param
-(STMobileEffectTryonInfo *)getTryonParam:(st_effect_beauty_type_t)type error:(NSError **)error;
// 设置试妆信息 - st_mobile_effect_set_tryon_param
-(void)setTryon:(st_effect_beauty_type_t)type param:(STMobileEffectTryonInfo *)param error:(NSError **)error;

#pragma mark - 通用物体跟踪
/// TODO: remove
-(void)setObjectTrackerRect:(STMobileRect *)rect error:(NSError **)error;

-(void)processByPixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotate captureDevicePosition:(AVCaptureDevicePosition)position outputPixelBuffer:(CVPixelBufferRef *)outputPixelBuffer error:(NSError **)error;

-(CVPixelBufferRef)processGetBufferByPixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotate captureDevicePosition:(AVCaptureDevicePosition)position originPixelBuffer:(CVPixelBufferRef *)originPixelBuffer error:(NSError **)error;

-(GLuint)processGetTextureByPixelBuffer:(CVPixelBufferRef)pixelBuffer rotate:(st_rotate_type)rotate captureDevicePosition:(AVCaptureDevicePosition)position error:(NSError **)error;

-(instancetype)init NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
