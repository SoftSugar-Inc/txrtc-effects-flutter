//
//  STMobileTRTCEffectImp.h
//  st_mobile_flutter_plugin
//
//  Created by 马浩萌 on 2025/1/15.
//

#import <Foundation/Foundation.h>
#import "STMobileWrapper.h"

NS_ASSUME_NONNULL_BEGIN

@interface STMobileTRTCEffectImp : NSObject

@property (nonatomic, strong) STMobileWrapper *wapper;

+ (instancetype)shareSingleton;

@end

NS_ASSUME_NONNULL_END
