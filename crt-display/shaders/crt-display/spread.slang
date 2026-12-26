#version 450
// SPDX-License-Identifier: GPL-2.0-or-later
// Port of crt_display v1.0 by Laurent de Soras (Firesledge / cretindesalpes),
// AVS+ high bit depth version from realfinder/AVS-Stuff.
// RetroArch slang port and added features: done by Jobima using claude assessment

#include "common.inc"

#pragma stage vertex
layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
layout(location = 0) out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

#pragma stage fragment
layout(location = 0) in vec2 vTexCoord;
layout(location = 0) out vec4 FragColor;
layout(set = 0, binding = 2) uniform sampler2D Source;

vec3 clip_value(vec3 x)
{
    if (global.SOFTCLIP <= 0.0) return min(x, 1.0);
    vec3 p = pow(max(x, 0.0), vec3(1.0 / global.SOFTCLIP));
    return pow(1.0 - 2.0 / (exp(min(p * 2.0, 60.0)) + 1.0), vec3(global.SOFTCLIP));
}

// Two passes of "spread the saturated energy to the neighbours", done in one.
void main()
{
    vec3 img[25];
    vec3 res[25];
    for (int y = 0; y < 5; y++)
    for (int x = 0; x < 5; x++)
    {
        vec3 raw = texture(Source, vTexCoord + vec2(x - 2, y - 2) * global.SourceSize.zw).rgb;
        img[y * 5 + x] = clip_value(raw);
        res[y * 5 + x] = max(raw - img[y * 5 + x], 0.0);
    }

    vec3 first = vec3(0.0);    // blurred residual at the center pixel
    vec3 second = vec3(0.0);   // blurred remainder after the first pass
    for (int y = 1; y <= 3; y++)
    for (int x = 1; x <= 3; x++)
    {
        vec3 r = vec3(0.0);
        for (int j = -1; j <= 1; j++)
        for (int i = -1; i <= 1; i++)
            r += res[(y + j) * 5 + x + i];
        r /= 9.0;
        if (x == 2 && y == 2) first = r;
        second += max(r - (1.0 - img[y * 5 + x]), 0.0);
    }
    second /= 9.0;

    vec3 col = min(img[12] + first, 1.0);
    FragColor = vec4(min(col + second, 1.0), 1.0);
}
