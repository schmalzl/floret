#include "font.h"
#include "headers/Inter_18pt-Light.h"
#include "headers/Inter_18pt-Regular.h"
#include "headers/Inter_18pt-SemiBold.h"
#include "core/fl_log.h"
#include "raylib/src/raylib.h"

namespace FL_Font {

    Font font_light;
    Font font_regular;
    Font font_bold;

    void Load() {
        const int fontRasterSize = (int)(40.0f * ((float)GetRenderWidth() / GetScreenWidth()));
        FL_LOG(1, "Load Inter Light into memory");
        font_light= LoadFontFromMemory(
            ".ttf",
            Assets::Inter_18pt_Light_data,
            Assets::Inter_18pt_Light_size,
            fontRasterSize, nullptr, 0
        );

        FL_LOG(1, "Load Inter Regular into memory");
        font_regular = LoadFontFromMemory(
            ".ttf",
            Assets::Inter_18pt_Regular_data,
            Assets::Inter_18pt_Regular_size,
            fontRasterSize, nullptr, 0
        );

        FL_LOG(1, "Load Inter SemiBold into memory");
        font_bold = LoadFontFromMemory(
            ".ttf",
            Assets::Inter_18pt_SemiBold_data,
            Assets::Inter_18pt_SemiBold_size,
            fontRasterSize, nullptr, 0
        );
    }

    void Unload() {
        UnloadFont(font_light);
        FL_LOG(1, "[raylib] Unload font: Inter_18pt-Light.h");
        UnloadFont(font_regular);
        FL_LOG(1, "[raylib] Unload font: Inter_18pt-Regular.h");
        UnloadFont(font_bold);
        FL_LOG(1, "[raylib] Unload font: Inter_18pt-Semibold.h");
    }
}