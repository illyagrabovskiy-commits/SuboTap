#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

extern "C" void SuboTap_Init();

attribute((constructor))
static void SuboTap_Load() {
SuboTap_Init();
}
