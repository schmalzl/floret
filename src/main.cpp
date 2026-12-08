// floret, v0.1.0 WIP
// main code entrypoint & developer documentation
// Copyright (c) 2026 Kian Schmalzl - MIT License.

// Versioning: Modified Semantic Versioning: MAJOR.MINOR.MICRO BUILD_TYPE
// where: MAJOR equals every big floret release, e.g. floret 2 : 2.XX.XX

// INCLUDES
// System includes
#include <iostream>
using std::string; using std::cout; using std::endl;
// External tool includes
#include "raylib/src/raylib.h" // raylib
#include "toml++/toml.hpp" // toml
// Internal tool includes
#include "core/fl_log.h" // FL_LOG
#include "core/fl_assert.h" // FL_ASSERT, FL_ASSERT_PARANOID
#include "core/displayinfo.h" // FL_DISPLAYINFO
#include "uiutil.h"
// Asset includes
#include "headers/Inter_18pt-Light.h"
#include "headers/Inter_18pt-Regular.h"
#include "headers/Inter_18pt-SemiBold.h"

// DEFINITIONS
// Versioning, Copyright, misc. strings
#define VERSION_STR "0.1.0 WIP"
// Window Settings
#define WINDOW_WIDTH 1440
#define WINDOW_HEIGHT 900
#define MINIMUM_WINDOW_WIDTH 1024
#define MINIMUM_WINDOW_HEIGHT 640
// Colours
#define FL_PRECOLOR_WHITE {255, 255, 255, 255}
#define FL_PRECOLOR_BLACK {0, 0, 0, 255}
#define FL_PRECOLOR_BG {40, 40, 40, 255}


int main() {
    // set tracelog level
    //SetTraceLogLevel(LOG_NONE);     // TODO: None on release builds, info on debug builds


    // For high-dpi retina screens; should have no effect on windows-envs.
    SetConfigFlags(FLAG_WINDOW_HIGHDPI | FLAG_WINDOW_RESIZABLE);
    std::string title = std::string("floret ") + VERSION_STR;
    InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, title.c_str()); // initalize in default size
    SetTargetFPS(60);

    // Initialize Fonts
    // Note: Generate glyphs at 2x resolution for High-DPI displays
    FL_LOG(1, "Load Inter_18pt_Light.h into memory");
    Font f_light = LoadFontFromMemory(".ttf", Assets::Inter_18pt_Light_data, Assets::Inter_18pt_Light_size, 32, nullptr, 0);
    FL_LOG(1, "Load Inter_18pt_Regular.h into memory");
    Font f_reg = LoadFontFromMemory(".ttf", Assets::Inter_18pt_Regular_data, Assets::Inter_18pt_Regular_size, 32, nullptr, 0);
    FL_LOG(1, "Load Inter_18pt_SemiBold.h into memory");
    Font f_bold = LoadFontFromMemory(".ttf", Assets::Inter_18pt_SemiBold_data, Assets::Inter_18pt_SemiBold_size, 32, nullptr, 0);

    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(FL_PRECOLOR_BLACK);
        DrawTextEx(f_reg, "floret", {10, 10}, UI::GetFontSize(16), 0, FL_PRECOLOR_WHITE);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}