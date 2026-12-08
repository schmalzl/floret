#include <iostream>
#include "raylib/src/raylib.h" // raylib
#include "../font.h"

namespace FL_UI {

    const int starting_pos_y = 10;
    const int incr_y = 16;
    float current = starting_pos_y;

    void addlogtext_buffer(Font font, const char* txt) {
        DrawTextEx(font, txt, {10, current}, 16, 0, YELLOW);
        current += incr_y;
    }

    void reset_buffer() {
        current = starting_pos_y;
    }
}