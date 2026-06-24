//
//  STMobileWrapper+humanModel.h
//  SenseMeEffects
//
//  Created by 马浩萌 on 2023/3/31.
//  Copyright © 2023 SoftSugar. All rights reserved.
//

#import "STMobileWrapper.h"

NS_ASSUME_NONNULL_BEGIN

@interface STMobileWrapper (humanModel)

#pragma mark - add model
-(void)addSubModel:(NSString *)path error:(NSError **)error;

@end

NS_ASSUME_NONNULL_END
