#import "AppDelegate.h"
#import "GeneratedPluginRegistrant.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    [GeneratedPluginRegistrant registerWithRegistry:self];
    // Override point for customization after application launch.
    
    NSLog(@"%@", NSBundle.mainBundle.bundlePath);
    
    
    return [super application:application didFinishLaunchingWithOptions:launchOptions];
}

@end
