#import <Foundation/Foundation.h>

static bool menuVisible = true;
static float menuScale = 1.0f;
static float aimFov = 90.0f;
static bool espEnabled = true;
static bool aimbotEnabled = false;
static bool triggerbotEnabled = false;
static bool noRecoilEnabled = false;

extern "C" void SuboTap_Init(void) {
    // инициализация чита (пока пусто)
}

extern "C" void SuboTap_ToggleMenu(void) {
    menuVisible = !menuVisible;
}

extern "C" float SuboTap_GetScale(void) { return menuScale; }
extern "C" float SuboTap_GetFov(void) { return aimFov; }
extern "C" bool SuboTap_Esp(void) { return espEnabled; }
extern "C" bool SuboTap_Aim(void) { return aimbotEnabled; }
extern "C" bool SuboTap_Trigger(void) { return triggerbotEnabled; }
extern "C" bool SuboTap_NoRecoil(void) { return noRecoilEnabled; }
