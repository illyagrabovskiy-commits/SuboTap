#import <Foundation/Foundation.h>
#import <math.h>

typedef struct {
    float x, y, z;
} Vec3;

static inline void CalcAngle(Vec3 myPos, Vec3 targetPos, float* yaw, float* pitch) {
    float dx = targetPos.x - myPos.x;
    float dy = targetPos.y - myPos.y;
    float dz = targetPos.z - myPos.z;
    float dist = sqrtf(powf(dx, 2.0f) + powf(dy, 2.0f) + powf(dz, 2.0f));
    if (dist < 0.001f) dist = 0.001f;
    *yaw = atan2f(dy, dx) * 180.0f / (float)M_PI;
    *pitch = -asinf(dz / dist) * 180.0f / (float)M_PI;
}

extern "C" void SuboTap_CalcAim(Vec3 myPos, Vec3 targetPos, float* yaw, float* pitch) {
    CalcAngle(myPos, targetPos, yaw, pitch);
}

extern "C" bool SuboTap_TriggerCheck(Vec3 crosshair, Vec3 targetPos, float radius) {
    float dx = targetPos.x - crosshair.x;
    float dy = targetPos.y - crosshair.y;
    return (powf(dx, 2.0f) + powf(dy, 2.0f)) < radius * radius;
}
