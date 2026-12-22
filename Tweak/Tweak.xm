#import <Foundation/Foundation.h>

// Device Faker Profile Lab — diagnostic scaffold only.
// Intentionally does not hook or alter identifier/system APIs.
%ctor {
    @autoreleasepool {
        NSLog(@"[DeviceFaker] Profile Lab diagnostic module loaded.");
    }
}
