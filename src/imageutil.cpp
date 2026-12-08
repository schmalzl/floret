#include <iostream>
#include "raylib.h"
#include "headers/menu_img1.h"
#include "core/fl_log.h"

namespace FL_IMAGE {

    Texture2D asset_menu_image1{};

    void Load() {
        // MENU IMAGE
        Image menu_image1_IMG = LoadImageFromMemory(".jpg", Assets::menu_img1_data, Assets::menu_img1_size);
        // Verify image decoding
        if (menu_image1_IMG.data == nullptr) {
            FL_LOG(3, "Failed to decode menu_img1.jpg");
            return;
        }
        asset_menu_image1 = LoadTextureFromImage(menu_image1_IMG);
        UnloadImage(menu_image1_IMG);
        if (asset_menu_image1.id == 0) {
            FL_LOG(3, "Failed to create menu image texture");
            return;
        }
        FL_LOG(1, "Loaded menu_img1.jpg successfully");
    }

    void Unload() {
        if (asset_menu_image1.id != 0) {
            UnloadTexture(asset_menu_image1);
            asset_menu_image1 = {};
            FL_LOG(1, "Unloaded menu_img1 texture.");
        }
    }
}