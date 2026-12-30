#import <UIKit/UIKit.h>

// Простое меню (заглушка под ImGui, потом заменим на ImGui)
// Новогодняя тема: тёмно-синий, золото, снежинки

static bool menuVisible = true;
static float menuScale = 1.0f;
static float aimFov = 90.0f;
static bool espEnabled = true;
static bool aimbotEnabled = false;
static bool triggerbotEnabled = false;
static bool noRecoilEnabled = false;

extern "C" void SuboTap_ToggleMenu() { menuVisible = !menuVisible; }
extern "C" float SuboTap_GetScale() { return menuScale; }
extern "C" float SuboTap_GetFov() { return aimFov; }
extern "C" bool SuboTap_Esp() { return espEnabled; }
extern "C" bool SuboTap_Aim() { return aimbotEnabled; }
extern "C" bool SuboTap_Trigger() { return triggerbotEnabled; }
extern "C" bool SuboTap_NoRecoil() { return noRecoilEnabled; }
