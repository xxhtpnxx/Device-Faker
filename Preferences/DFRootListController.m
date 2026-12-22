#import "DFRootListController.h"
#import <Preferences/PSSpecifier.h>

@implementation DFRootListController

- (NSArray *)specifiers {
    if (!_specifiers) {
        NSMutableArray *items = [NSMutableArray array];
        PSSpecifier *group = [PSSpecifier preferenceSpecifierNamed:@"DEVICE FAKER"
                                                              target:nil
                                                                 set:nil
                                                                 get:nil
                                                              detail:nil
                                                                cell:PSGroupCell
                                                                edit:nil];
        [items addObject:group];

        PSSpecifier *info = [PSSpecifier preferenceSpecifierNamed:@"Profile management is available in the Device Faker app on your Home Screen. This Settings pane confirms that the preference bundle is installed."
                                                             target:nil
                                                                set:nil
                                                                get:nil
                                                             detail:nil
                                                               cell:PSStaticTextCell
                                                               edit:nil];
        [items addObject:info];
        _specifiers = [items copy];
    }
    return _specifiers;
}

@end
