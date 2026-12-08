#pragma once
#include "raylib.h"

namespace UI
{
    constexpr float REFERENCE_SCALE = 2.0f;

    inline float Scale = 1.0f;

    inline void UpdateScale()
    {
        float renderScale =
            (float)GetRenderWidth() / GetScreenWidth();

        Scale = REFERENCE_SCALE / renderScale;
    }

    inline float GetFontSize(float size)
    {
        return size * Scale;
    }
}
