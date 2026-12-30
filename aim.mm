#import <Foundation/Foundation.h>
#import <math.h>

// Aimbot / Triggerbot / No-recoil — каркас логики

typedef struct {
float x, y, z;
} Vec3;

// Угол к цели (yaw/pitch)
static inline void CalcAngle(Vec3 myPos, Vec3 targetPos, float* yaw, float* pitch) {
float dx = targetPos.x - myPos.x;
float dy = targetPos.y - myPos.y;
float dz = targetPos.z - myPos.z;
float dist = sqrtf(dxdx + dydy + dz*dz);
*yaw = atan2f(dy, dx) * 180.0f / M_PI;
*pitch = -asinf(dz / dist) * 180.0f / M_PI;
}

extern "C" void SuboTap_CalcAim(Vec3 myPos, Vec3 targetPos, float* yaw, float* pitch) {
CalcAngle(myPos, targetPos, yaw, pitch);
}

extern "C" bool SuboTap_TriggerCheck(Vec3 crosshair, Vec3 targetPos, float radius) {
float dx = targetPos.x - crosshair.x;
float dy = targetPos.y - crosshair.y;
return (dxdx + dydy) < radius * radius;
}
