// mainly a tool for UI debugging

#pragma once

#include "raylib.h"

namespace FL
{
    inline void FL_DISPLAYINFO()
    {
        Vector2 dpi = GetWindowScaleDPI();

        TraceLog(LOG_INFO,
            "Window: %i x %i | Render: %i x %i | DPI: %.2f x %.2f",
            GetScreenWidth(),
            GetScreenHeight(),
            GetRenderWidth(),
            GetRenderHeight(),
            dpi.x,
            dpi.y
        );
    }
}
