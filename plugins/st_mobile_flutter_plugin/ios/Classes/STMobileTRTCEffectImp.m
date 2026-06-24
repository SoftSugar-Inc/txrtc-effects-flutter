//
//  STMobileTRTCEffectImp.m
//  st_mobile_flutter_plugin
//
//  Created by 马浩萌 on 2025/1/15.
//

#import "STMobileTRTCEffectImp.h"

@implementation STMobileTRTCEffectImp

static STMobileTRTCEffectImp *shareSingleton = nil;
 
+ (instancetype)shareSingleton {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shareSingleton = [[super allocWithZone:NULL] init];
    });
    return shareSingleton;
}
@end
