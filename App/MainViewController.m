#import "MainViewController.h"

static NSString * const DFStoreKey = @"com.example.devicefaker.profile";

@interface MainViewController ()
@property(nonatomic,strong) UISegmentedControl *modelPicker;
@property(nonatomic,strong) UISegmentedControl *iosPicker;
@property(nonatomic,strong) UITextField *languageField;
@property(nonatomic,strong) UITextField *timezoneField;
@property(nonatomic,strong) UILabel *statusLabel;
@end

@implementation MainViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.035 green:0.045 blue:0.075 alpha:1];
    [self buildUI];
    [self restoreProfile];
}

- (UILabel *)label:(NSString *)text size:(CGFloat)size color:(UIColor *)color {
    UILabel *label = [UILabel new]; label.text = text; label.font = [UIFont systemFontOfSize:size weight:UIFontWeightSemibold]; label.textColor = color; return label;
}

- (void)buildUI {
    UIScrollView *scroll = [UIScrollView new]; scroll.translatesAutoresizingMaskIntoConstraints = NO; [self.view addSubview:scroll];
    [NSLayoutConstraint activateConstraints:@[[scroll.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor], [scroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor], [scroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor], [scroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor]]];
    UIStackView *stack = [[UIStackView alloc] init]; stack.axis = UILayoutConstraintAxisVertical; stack.spacing = 16; stack.layoutMargins = UIEdgeInsetsMake(24, 22, 30, 22); stack.layoutMarginsRelativeArrangement = YES; stack.translatesAutoresizingMaskIntoConstraints = NO; [scroll addSubview:stack];
    [NSLayoutConstraint activateConstraints:@[[stack.topAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.topAnchor], [stack.bottomAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.bottomAnchor], [stack.leadingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.leadingAnchor], [stack.trailingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.trailingAnchor], [stack.widthAnchor constraintEqualToAnchor:scroll.frameLayoutGuide.widthAnchor]]];

    UILabel *title = [self label:@"DEVICE FAKER" size:29 color:[UIColor colorWithRed:0.25 green:0.9 blue:1 alpha:1]];
    UILabel *subtitle = [self label:@"PROFILE LAB  •  DIAGNOSTIC MODE" size:11 color:UIColor.lightGrayColor];
    [stack addArrangedSubview:title]; [stack addArrangedSubview:subtitle];
    [stack addArrangedSubview:[self section:@"DEVICE PROFILE"]];
    [stack addArrangedSubview:[self label:@"Model preset (preview only)" size:14 color:UIColor.whiteColor]];
    self.modelPicker = [[UISegmentedControl alloc] initWithItems:@[@"iPhone 14 Pro", @"iPhone 15", @"iPhone 16"]]; self.modelPicker.selectedSegmentIndex = 0; [stack addArrangedSubview:self.modelPicker];
    [stack addArrangedSubview:[self label:@"OS preset (preview only)" size:14 color:UIColor.whiteColor]];
    self.iosPicker = [[UISegmentedControl alloc] initWithItems:@[@"iOS 16", @"iOS 17", @"iOS 18"]]; self.iosPicker.selectedSegmentIndex = 0; [stack addArrangedSubview:self.iosPicker];
    [stack addArrangedSubview:[self section:@"REGIONAL SETTINGS"]];
    self.languageField = [self field:@"Language (e.g. vi_VN)"]; [stack addArrangedSubview:self.languageField];
    self.timezoneField = [self field:@"Time zone (e.g. Asia/Ho_Chi_Minh)"]; [stack addArrangedSubview:self.timezoneField];
    [stack addArrangedSubview:[self section:@"ACTIONS"]];
    [stack addArrangedSubview:[self actionButton:@"SAVE PROFILE" action:@selector(saveProfile)]];
    [stack addArrangedSubview:[self actionButton:@"RESTORE LAST SAVE" action:@selector(restoreProfile)]];
    [stack addArrangedSubview:[self actionButton:@"RESET PROFILE" action:@selector(resetProfile)]];
    self.statusLabel = [self label:@"Ready — settings are stored locally in this app." size:12 color:[UIColor colorWithRed:0.35 green:0.95 blue:0.7 alpha:1]]; self.statusLabel.numberOfLines = 0; [stack addArrangedSubview:self.statusLabel];
    UILabel *note = [self label:@"Note: this build previews and stores profiles only. It does not change iOS identifiers or alter Facebook/device security checks." size:11 color:UIColor.lightGrayColor]; note.numberOfLines = 0; [stack addArrangedSubview:note];
}

- (UIView *)section:(NSString *)text { UILabel *l = [self label:text size:12 color:[UIColor colorWithRed:1 green:0.55 blue:0.2 alpha:1]]; UIView *v=[UIView new]; [v addSubview:l]; l.translatesAutoresizingMaskIntoConstraints=NO; [NSLayoutConstraint activateConstraints:@[[l.leadingAnchor constraintEqualToAnchor:v.leadingAnchor], [l.trailingAnchor constraintEqualToAnchor:v.trailingAnchor], [l.topAnchor constraintEqualToAnchor:v.topAnchor constant:8], [l.bottomAnchor constraintEqualToAnchor:v.bottomAnchor constant:-4]]]; return v; }
- (UITextField *)field:(NSString *)placeholder { UITextField *f=[UITextField new]; f.placeholder=placeholder; f.textColor=UIColor.whiteColor; f.backgroundColor=[UIColor colorWithWhite:1 alpha:0.08]; f.layer.cornerRadius=9; f.borderStyle=UITextBorderStyleRoundedRect; f.autocapitalizationType=UITextAutocapitalizationTypeNone; f.attributedPlaceholder=[[NSAttributedString alloc] initWithString:placeholder attributes:@{NSForegroundColorAttributeName:UIColor.grayColor}]; [f.heightAnchor constraintEqualToConstant:44].active=YES; return f; }
- (UIButton *)actionButton:(NSString *)title action:(SEL)selector { UIButton *b=[UIButton buttonWithType:UIButtonTypeSystem]; [b setTitle:title forState:UIControlStateNormal]; b.titleLabel.font=[UIFont systemFontOfSize:14 weight:UIFontWeightBold]; [b setTitleColor:UIColor.whiteColor forState:UIControlStateNormal]; b.backgroundColor=[UIColor colorWithRed:0.05 green:0.42 blue:0.55 alpha:1]; b.layer.cornerRadius=10; [b.heightAnchor constraintEqualToConstant:46].active = YES; [b addTarget:self action:selector forControlEvents:UIControlEventTouchUpInside]; return b; }
- (NSDictionary *)currentProfile { return @{@"modelIndex":@(self.modelPicker.selectedSegmentIndex), @"iosIndex":@(self.iosPicker.selectedSegmentIndex), @"language":self.languageField.text ?: @"", @"timezone":self.timezoneField.text ?: @""}; }
- (void)applyProfile:(NSDictionary *)p { self.modelPicker.selectedSegmentIndex=[p[@"modelIndex"] integerValue]; self.iosPicker.selectedSegmentIndex=[p[@"iosIndex"] integerValue]; self.languageField.text=p[@"language"]; self.timezoneField.text=p[@"timezone"]; }
- (void)saveProfile { [[NSUserDefaults standardUserDefaults] setObject:[self currentProfile] forKey:DFStoreKey]; [[NSUserDefaults standardUserDefaults] synchronize]; self.statusLabel.text=@"Profile saved locally."; }
- (void)restoreProfile { NSDictionary *p=[[NSUserDefaults standardUserDefaults] dictionaryForKey:DFStoreKey]; if (p) { [self applyProfile:p]; self.statusLabel.text=@"Last saved profile restored."; } else { self.statusLabel.text=@"No saved profile yet."; } }
- (void)resetProfile { self.modelPicker.selectedSegmentIndex=0; self.iosPicker.selectedSegmentIndex=0; self.languageField.text=@""; self.timezoneField.text=@""; [[NSUserDefaults standardUserDefaults] removeObjectForKey:DFStoreKey]; self.statusLabel.text=@"Profile reset."; }
@end
