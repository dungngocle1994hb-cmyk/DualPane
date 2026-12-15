#import "DPSplitContainerView.h"

@interface DPSplitContainerView ()
@property (nonatomic, strong) UIView *dividerView;
@end

@implementation DPSplitContainerView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (!self) return nil;

    _splitRatio = 0.5;
    _dividerWidth = 2.0;
    self.clipsToBounds = YES;
    self.backgroundColor = UIColor.blackColor;

    _dividerView = [[UIView alloc] initWithFrame:CGRectZero];
    _dividerView.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.35];
    _dividerView.userInteractionEnabled = NO;
    [self addSubview:_dividerView];
    return self;
}

- (void)setLeftContentView:(UIView *)leftContentView {
    if (_leftContentView == leftContentView) return;
    [_leftContentView removeFromSuperview];
    _leftContentView = leftContentView;
    if (leftContentView) {
        leftContentView.clipsToBounds = YES;
        [self insertSubview:leftContentView belowSubview:self.dividerView];
    }
    [self setNeedsLayout];
}

- (void)setRightContentView:(UIView *)rightContentView {
    if (_rightContentView == rightContentView) return;
    [_rightContentView removeFromSuperview];
    _rightContentView = rightContentView;
    if (rightContentView) {
        rightContentView.clipsToBounds = YES;
        [self insertSubview:rightContentView belowSubview:self.dividerView];
    }
    [self setNeedsLayout];
}

- (void)setLeftContentView:(UIView *)leftView rightContentView:(UIView *)rightView {
    self.leftContentView = leftView;
    self.rightContentView = rightView;
}

- (void)setSplitRatio:(CGFloat)splitRatio {
    _splitRatio = MIN(0.75, MAX(0.25, splitRatio));
    [self setNeedsLayout];
}

- (void)layoutSubviews {
    [super layoutSubviews];

    CGRect bounds = self.bounds;
    CGFloat divider = MAX(0.0, self.dividerWidth);
    CGFloat usableWidth = MAX(0.0, CGRectGetWidth(bounds) - divider);
    CGFloat leftWidth = floor(usableWidth * self.splitRatio);

    self.leftContentView.frame = CGRectMake(0, 0, leftWidth, CGRectGetHeight(bounds));
    self.dividerView.frame = CGRectMake(leftWidth, 0, divider, CGRectGetHeight(bounds));
    self.rightContentView.frame = CGRectMake(leftWidth + divider, 0,
                                              usableWidth - leftWidth,
                                              CGRectGetHeight(bounds));
}

@end
