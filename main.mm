#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

extern "C" void SuboTap_Init();

@interface SuboTapLoader : NSObject
@end

@implementation SuboTapLoader
+ (void)load {
    SuboTap_Init();
}
@end
