#include <iostream>
#include "raylib/src/raylib.h"
#include "menu.h"

namespace FL_STATEMGR {

    int state = 0;

    void checkstate() {
        if(state == 0) {
            // display menu
            FL_STATE::drawMenu();
        }
    }
}