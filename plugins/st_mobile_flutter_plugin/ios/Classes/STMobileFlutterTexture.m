//
//  STMobileFlutterTexture.m
//  s_t_mobile_flutter_plugin
//
//  Created by 马浩萌 on 2023/5/24.
//

#import "STMobileFlutterTexture.h"

@implementation STMobileFlutterTexture

-(CVPixelBufferRef)copyPixelBuffer {
    CVPixelBufferRetain(self.buffer);
    return self.buffer;
}

@end
