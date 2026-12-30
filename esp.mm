#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

// ESP — боксы + HP (каркас; отрисовка будет в ImGui-оверлее)
// Здесь: логика W2S, вычисление бокса и HP.

typedef struct {
    float x, y, z;
} Vec3;

typedef struct {
    float health;
    float maxHealth;
    float team;
    Vec3 position;
} PlayerData;

// Проверка, враг ли (разные команды)
static inline bool IsEnemy(PlayerData* p, float myTeam) {
    return p->team != myTeam && p->health > 0;
}

// Простейший W2S (заглушка, будет через view matrix)
static inline bool WorldToScreen(Vec3 world, Vec3* out, float* matrix, int w, int h) {
    float clipX = world.x * matrix[0] + world.y * matrix[4] + world.z * matrix[8] + matrix[12];
    float clipY = world.x * matrix[1] + world.y * matrix[5] + world.z * matrix[9] + matrix[13];
    float clipW = world.x * matrix[3] + world.y * matrix[7] + world.z * matrix[11] + matrix[15];
    if (clipW < 0.01f) return false;
    out->x = (w / 2.0f) * (clipX / clipW + 1.0f);
    out->y = (h / 2.0f) * (1.0f - clipY / clipW);
    return true;
}

extern "C" void SuboTap_DrawESP(PlayerData* players, int count, float myTeam, float* matrix, int w, int h) {
    // здесь будет отрисовка через ImGui
}
