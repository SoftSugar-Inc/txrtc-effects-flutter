//
//  STMobileFlutterTexture.h
//  s_t_mobile_flutter_plugin
//
//  Created by 马浩萌 on 2023/5/24.
//

#import <Foundation/Foundation.h>
#import <Flutter/Flutter.h>

NS_ASSUME_NONNULL_BEGIN

@interface STMobileFlutterTexture : NSObject <FlutterTexture>

@property (nonatomic) CVPixelBufferRef buffer;
@property (nonatomic, assign) int64_t textureID;

@end

NS_ASSUME_NONNULL_END
