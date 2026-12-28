#import <UIKit/UIKit.h>

static NSString * const JPWelcomeShownKey = @"JPDidPresentWelcome";

@interface JPWelcomeController : UIViewController
@end

@implementation JPWelcomeController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0 alpha:0.72];

    UIView *card = [UIView new];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    card.backgroundColor = [UIColor colorWithRed:0.055 green:0.045 blue:0.075 alpha:1];
    card.layer.cornerRadius = 24;
    card.layer.borderWidth = 1;
    card.layer.borderColor = [UIColor colorWithRed:0.42 green:0.20 blue:0.58 alpha:0.65].CGColor;
    [self.view addSubview:card];

    UILabel *mark = [UILabel new];
    mark.translatesAutoresizingMaskIntoConstraints = NO;
    mark.text = @"J";
    mark.textAlignment = NSTextAlignmentCenter;
    mark.font = [UIFont systemFontOfSize:30 weight:UIFontWeightBlack];
    mark.textColor = UIColor.whiteColor;
    mark.backgroundColor = [UIColor colorWithRed:0.30 green:0.10 blue:0.48 alpha:1];
    mark.layer.cornerRadius = 19;
    mark.clipsToBounds = YES;
    [card addSubview:mark];

    UILabel *title = [UILabel new];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    title.text = @"JOKER PLUS";
    title.textAlignment = NSTextAlignmentCenter;
    title.font = [UIFont systemFontOfSize:23 weight:UIFontWeightBold];
    title.textColor = UIColor.whiteColor;
    [card addSubview:title];

    UILabel *subtitle = [UILabel new];
    subtitle.translatesAutoresizingMaskIntoConstraints = NO;
    subtitle.text = @"عالمك الرقمي… بتجربة مختلفة";
    subtitle.textAlignment = NSTextAlignmentCenter;
    subtitle.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    subtitle.textColor = [UIColor colorWithWhite:0.78 alpha:1];
    [card addSubview:subtitle];

    UIButton *continueButton = [UIButton buttonWithType:UIButtonTypeSystem];
    continueButton.translatesAutoresizingMaskIntoConstraints = NO;
    [continueButton setTitle:@"متابعة" forState:UIControlStateNormal];
    [continueButton setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    continueButton.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    continueButton.backgroundColor = [UIColor colorWithRed:0.34 green:0.12 blue:0.52 alpha:1];
    continueButton.layer.cornerRadius = 13;
    [continueButton addTarget:self action:@selector(closeWelcome) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:continueButton];

    UIButton *telegram = [UIButton buttonWithType:UIButtonTypeSystem];
    telegram.translatesAutoresizingMaskIntoConstraints = NO;
    [telegram setTitle:@"قناة تيليجرام" forState:UIControlStateNormal];
    [telegram setTitleColor:[UIColor colorWithRed:0.82 green:0.70 blue:0.94 alpha:1] forState:UIControlStateNormal];
    telegram.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    [telegram addTarget:self action:@selector(openTelegram) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:telegram];

    UILabel *credit = [UILabel new];
    credit.translatesAutoresizingMaskIntoConstraints = NO;
    credit.text = @"JOKER PLUS  •  @lll_515";
    credit.textAlignment = NSTextAlignmentCenter;
    credit.font = [UIFont systemFontOfSize:11 weight:UIFontWeightRegular];
    credit.textColor = [UIColor colorWithWhite:0.48 alpha:1];
    [card addSubview:credit];

    [NSLayoutConstraint activateConstraints:@[
        [card.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [card.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [card.widthAnchor constraintEqualToConstant:310],
        [mark.topAnchor constraintEqualToAnchor:card.topAnchor constant:28],
        [mark.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],
        [mark.widthAnchor constraintEqualToConstant:58],
        [mark.heightAnchor constraintEqualToConstant:58],
        [title.topAnchor constraintEqualToAnchor:mark.bottomAnchor constant:17],
        [title.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [title.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],
        [subtitle.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:8],
        [subtitle.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [subtitle.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],
        [continueButton.topAnchor constraintEqualToAnchor:subtitle.bottomAnchor constant:24],
        [continueButton.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:22],
        [continueButton.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-22],
        [continueButton.heightAnchor constraintEqualToConstant:48],
        [telegram.topAnchor constraintEqualToAnchor:continueButton.bottomAnchor constant:10],
        [telegram.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],
        [credit.topAnchor constraintEqualToAnchor:telegram.bottomAnchor constant:14],
        [credit.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],
        [credit.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-20]
    ]];
}
- (void)closeWelcome {
    [self dismissViewControllerAnimated:YES completion:nil];
}
- (void)openTelegram {
    NSURL *url = [NSURL URLWithString:@"https://t.me/jokerplus3"];
    if (url) [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
}
@end

%ctor {
    @autoreleasepool {
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification
                                                          object:nil
                                                           queue:[NSOperationQueue mainQueue]
                                                      usingBlock:^(__unused NSNotification *note) {
            if ([NSUserDefaults.standardUserDefaults boolForKey:JPWelcomeShownKey]) return;
            UIWindow *window = nil;
            for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
                if (scene.activationState == UISceneActivationStateForegroundActive &&
                    [scene isKindOfClass:UIWindowScene.class]) {
                    for (UIWindow *candidate in ((UIWindowScene *)scene).windows) {
                        if (candidate.isKeyWindow) { window = candidate; break; }
                    }
                }
                if (window) break;
            }
            if (!window.rootViewController) return;
            UIViewController *presenter = window.rootViewController;
            while (presenter.presentedViewController) presenter = presenter.presentedViewController;
            [NSUserDefaults.standardUserDefaults setBool:YES forKey:JPWelcomeShownKey];
            JPWelcomeController *welcome = [JPWelcomeController new];
            welcome.modalPresentationStyle = UIModalPresentationOverFullScreen;
            welcome.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
            [presenter presentViewController:welcome animated:YES completion:nil];
        }];
    }
}
