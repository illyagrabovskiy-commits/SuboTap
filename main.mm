#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

extern "C" void SuboTap_Init(void);
extern "C" void SuboTap_ShowButton(void);

@interface SuboTapLoader : NSObject
@end

@implementation SuboTapLoader
+ (void)load {
    SuboTap_Init();
    SuboTap_ShowButton();
}
@end
