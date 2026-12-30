#import <UIKit/UIKit.h>

extern "C" void SuboTap_ToggleMenu(void);

@interface STFloatingButton : UIButton
@end

@implementation STFloatingButton

- (instancetype)init {
    self = [super initWithFrame:CGRectMake(30, 200, 55, 32)];
    if (self) {
        self.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.55];
        self.layer.cornerRadius = 8;
        self.layer.borderWidth = 1;
        self.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.25].CGColor;

        [self setTitle:@"ST" forState:UIControlStateNormal];
        [self setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        self.titleLabel.font = [UIFont boldSystemFontOfSize:14];

        UIPanGestureRecognizer *pan =
        [[UIPanGestureRecognizer alloc] initWithTarget:self
                                                action:@selector(moveButton:)];
        [self addGestureRecognizer:pan];

        [self addTarget:self
                 action:@selector(didTap)
       forControlEvents:UIControlEventTouchUpInside];
    }
    return self;
}

- (void)moveButton:(UIPanGestureRecognizer *)gesture {
    UIView *view = self.superview;
    CGPoint translation = [gesture translationInView:view];
    self.center = CGPointMake(self.center.x + translation.x,
                              self.center.y + translation.y);
    [gesture setTranslation:CGPointZero inView:view];
}

- (void)didTap {
    SuboTap_ToggleMenu();
}

@end

static UIWindow *gSTWindow = nil;

extern "C" void SuboTap_ShowButton(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        if (gSTWindow) return;

        UIWindowScene *scene = nil;
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
            if ([s isKindOfClass:UIWindowScene.class]) { scene = (UIWindowScene *)s; break; }
        }
        if (!scene) return;

        UIWindow *win = [[UIWindow alloc] initWithWindowScene:scene];
        win.frame = scene.coordinateSpace.bounds;
        win.windowLevel = UIWindowLevelAlert + 100;
        win.backgroundColor = UIColor.clearColor;
        win.rootViewController = [UIViewController new];
        win.hidden = NO;

        STFloatingButton *btn = [[STFloatingButton alloc] init];
        [win.rootViewController.view addSubview:btn];

        gSTWindow = win;
    });
}
