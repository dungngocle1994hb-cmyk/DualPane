#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

static NSString * const DCSLogPrefix = @"[DungCarSplit]";

static void DCSLog(NSString *message) {
    NSLog(@"%@ %@", DCSLogPrefix, message ?: @"(null)");
}

static void DCSLogDisplayAndSceneState(void) {
    UIApplication *app = UIApplication.sharedApplication;
    DCSLog([NSString stringWithFormat:@"process=%@ bundle=%@ appState=%ld",
            NSProcessInfo.processInfo.processName,
            NSBundle.mainBundle.bundleIdentifier ?: @"unknown",
            (long)app.applicationState]);

    if (@available(iOS 13.0, *)) {
        for (UIScene *scene in app.connectedScenes) {
            NSString *role = scene.session.role ?: @"unknown";
            DCSLog([NSString stringWithFormat:@"scene=%@ role=%@ activation=%ld",
                    NSStringFromClass(scene.class), role,
                    (long)scene.activationState]);

            if ([scene isKindOfClass:UIWindowScene.class]) {
                UIWindowScene *windowScene = (UIWindowScene *)scene;
                DCSLog([NSString stringWithFormat:
                        @"windowScene screen=%@ bounds=%@ interfaceOrientation=%ld",
                        windowScene.screen == UIScreen.mainScreen ? @"main" : @"external",
                        NSStringFromCGRect(windowScene.screen.bounds),
                        (long)windowScene.interfaceOrientation]);
            }
        }
    }

    for (UIScreen *screen in UIScreen.screens) {
        DCSLog([NSString stringWithFormat:@"screen=%@ bounds=%@ scale=%.2f",
                screen == UIScreen.mainScreen ? @"main" : @"external",
                NSStringFromCGRect(screen.bounds), screen.scale]);
    }
}

%ctor {
    @autoreleasepool {
        DCSLog(@"diagnostic prototype loaded; no app windows are modified");
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            @try {
                DCSLogDisplayAndSceneState();
            } @catch (NSException *exception) {
                DCSLog([NSString stringWithFormat:@"diagnostic exception: %@",
                        exception.reason ?: @"unknown"]);
            }
        });
    }
}
