#import <UIKit/UIKit.h>
#import <CarPlay/CarPlay.h>

static void DPLog(NSString *message) {
    NSLog(@"[DualPane] %@", message);
}

%group DualPaneDiagnostics

%hook UIApplication

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)options {
    BOOL result = %orig;
    dispatch_async(dispatch_get_main_queue(), ^{
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (![scene isKindOfClass:UIScene.class]) continue;
            DPLog([NSString stringWithFormat:@"Connected scene: %@ state=%ld",
                   NSStringFromClass(scene.class), (long)scene.activationState]);
        }

        for (UIScreen *screen in UIScreen.screens) {
            DPLog([NSString stringWithFormat:@"Screen: %@ bounds=%@ scale=%.2f",
                   screen == UIScreen.mainScreen ? @"main" : @"external",
                   NSStringFromCGRect(screen.bounds), screen.scale]);
        }
    });
    return result;
}

%end
%end

%ctor {
    @autoreleasepool {
        // Diagnostic stage only. This does not yet create or attach a CarPlay window.
        %init(DualPaneDiagnostics);
        DPLog(@"loaded — experimental split container; CarPlay scene bridge not wired yet");
    }
}
