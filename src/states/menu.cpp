#include <iostream>
#include "raylib/src/raylib.h"
#include "../window/text.h"
#include "../font.h"


namespace FL_STATE {
    void drawMenu() {
        FL_UI::addlogtext_buffer(FL_Font::font_regular, "Menu");
    }
}