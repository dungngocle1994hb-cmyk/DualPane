#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// A two-column container for hosting two already-created content views.
/// This class only performs layout; it does not launch or embed other apps.
@interface DPSplitContainerView : UIView

@property (nonatomic, strong, nullable) UIView *leftContentView;
@property (nonatomic, strong, nullable) UIView *rightContentView;
@property (nonatomic, assign) CGFloat splitRatio; // 0.5 = equal panes
@property (nonatomic, assign) CGFloat dividerWidth;

- (void)setLeftContentView:(nullable UIView *)leftView
          rightContentView:(nullable UIView *)rightView;

@end

NS_ASSUME_NONNULL_END
