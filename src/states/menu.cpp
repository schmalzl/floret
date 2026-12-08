#include <iostream>
#include "raylib/src/raylib.h"
#include "../window/text.h"
#include "../font.h"
#include "../imageutil.h"


namespace FL_STATE {
    void drawMenu() {
        // background image
        DrawTextureEx(FL_IMAGE::asset_menu_image1, { 0, 0 }, 0.0f, 0.5f, { 255, 255, 255, 230 });
        DrawRectangleGradientH(318, 0, 50, 657, Fade(BLACK, 0.0f), BLACK);
        DrawRectangleGradientV(0, 607, 368, 50, Fade(BLACK, 0.0f), BLACK);

        // title
        DrawTextEx(FL_Font::font_bold, "floret", {400, 50}, 40, 0, WHITE);
        DrawTextEx(FL_Font::font_light, "v0.1.0", {490, 50+40-20}, 16, 0, GRAY);
        //DrawTextEx(FL_Font::font_light, "https://github.com/schmalzl/floret", {400, 85+16}, 16, 0, WHITE);
        DrawTextEx(FL_Font::font_regular, "[CMD/CTRL + N] New Project", {400, 85+16}, 16, 0, WHITE);
        DrawTextEx(FL_Font::font_regular, "[CMD/CTRL + Q] Quit", {400, 85+16+16}, 16, 0, WHITE);

        DrawTextEx(FL_Font::font_regular, "View the Project on GitHub", {400, 200}, 16, 0, WHITE);
        DrawTextEx(FL_Font::font_regular, "https://github.com/schmalzl/floret", {400, 200+16}, 16, 0, WHITE);
        DrawTextEx(FL_Font::font_regular, "Developed and published to GitHub by Kian Schmalzl.", {400, 200+32}, 16, 0, WHITE);

        // log
        FL_UI::addlogtext_buffer(FL_Font::font_regular, "Menu");
    }
}