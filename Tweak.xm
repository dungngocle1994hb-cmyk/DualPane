#import <UIKit/UIKit.h>

static void DPLog(NSString *message) {
    NSLog(@"[DualPane] %@", message);
}

%ctor {
    @autoreleasepool {
        DPLog(@"diagnostic prototype loaded");
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            UIApplication *app = UIApplication.sharedApplication;
            if (@available(iOS 13.0, *)) {
                for (UIScene *scene in app.connectedScenes) {
                    DPLog([NSString stringWithFormat:@"scene=%@ activationState=%ld",
                           NSStringFromClass(scene.class), (long)scene.activationState]);
                    if ([scene isKindOfClass:UIWindowScene.class]) {
                        UIWindowScene *windowScene = (UIWindowScene *)scene;
                        DPLog([NSString stringWithFormat:@"windowScene screen=%@ bounds=%@",
                               windowScene.screen == UIScreen.mainScreen ? @"main" : @"external",
                               NSStringFromCGRect(windowScene.screen.bounds)]);
                    }
                }
            }
            for (UIScreen *screen in UIScreen.screens) {
                DPLog([NSString stringWithFormat:@"screen=%@ bounds=%@ scale=%.2f",
                       screen == UIScreen.mainScreen ? @"main" : @"external",
                       NSStringFromCGRect(screen.bounds), screen.scale]);
            }
        });
    }
}
