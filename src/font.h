#pragma once

#include "raylib.h"

namespace FL_Font {
    extern Font font_light;
    extern Font font_regular;
    extern Font font_bold;

    void Load();
    void Unload();
}