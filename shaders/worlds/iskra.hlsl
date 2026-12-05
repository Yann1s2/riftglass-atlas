// Iskra | Glacial geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28434, 0.95833, 0.02731);
    float alignment = dot(p, center);
    if (alignment <= 0.84773) return;
    float weight = smoothstep(0.84773, 0.98, alignment);
    const float3 east = float3(-0.09561, 0.00000, 0.99542);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.81813, -0.57503);
        float2 offset = local - float2(0.00340, 0.20556);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10011;
        float edge = 1.0 - smoothstep(0.26310, 0.81235, abs(along));
        float envelope = edge * exp2(-across * across * 10.83292);
        float bend = sin(along * 5.58052 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.91418);
        rock += spine * 0.23712;
        ore += spine * 0.17169;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.53881, 0.84243);
        float2 offset = local - float2(0.01465, -0.43686);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56509;
        float edge = 1.0 - smoothstep(0.24834, 0.79415, abs(along));
        float envelope = edge * exp2(-across * across * 7.59313);
        float seam = edge * exp2(-abs(across) * 42.66052);
        float slip = tanh(across * 9.94422) * envelope;
        rock += slip * 0.08868 - seam * 0.14023;
        ore += seam * 0.36752;
        thermal += seam * 0.47667;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.18233, 0.98324);
        float2 offset = local - float2(-0.15793, -0.25479);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12190;
        float edge = 1.0 - smoothstep(0.23439, 0.63575, abs(along));
        float envelope = edge * exp2(-across * across * 27.47873);
        float bend = sin(along * 3.04287 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.04404);
        rock += spine * 0.15533;
        ore += spine * 0.26880;
        thermal += spine * 0.08;
    }
    // Glacier episode 4
    {
        float2 axis = float2(-0.89461, -0.44685);
        float2 offset = local - float2(0.37046, -0.01807);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28900;
        float edge = 1.0 - smoothstep(0.24422, 0.94889, abs(along));
        float envelope = edge * exp2(-across * across * 22.34047);
        float crevasse = abs(sin(across * 25.45476 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 17.94836);
        rock += envelope * 0.16649 - crack * 0.16878;
        ore -= crack * 0.36414;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.33690, 0.87500, 0.34767);
    float alignment = dot(p, center);
    if (alignment <= 0.77661) return;
    float weight = smoothstep(0.77661, 0.98, alignment);
    const float3 east = float3(-0.71814, 0.00000, -0.69589);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.78783, -0.61589);
        float2 offset = local - float2(0.22646, -0.42716);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09179;
        float edge = 1.0 - smoothstep(0.27061, 0.65271, abs(along));
        float envelope = edge * exp2(-across * across * 18.30392);
        float shoal = smoothstep(0.32285, 0.78411, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.10449;
        ore += shore * 0.60475;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.85943, -0.51126);
        float2 offset = local - float2(-0.19509, 0.18267);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64856;
        float edge = 1.0 - smoothstep(0.26703, 0.88756, abs(along));
        float envelope = edge * exp2(-across * across * 26.57895);
        float bend = sin(along * 3.98657 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.66835);
        rock += spine * 0.35836;
        ore += spine * 0.13489;
        thermal += spine * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.29119, 0.95666);
        float2 offset = local - float2(0.17698, -0.13557);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39760;
        float edge = 1.0 - smoothstep(0.12732, 1.02978, abs(along));
        float envelope = edge * exp2(-across * across * 28.99358);
        float shoal = smoothstep(0.19969, 0.79097, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25806;
        ore += shore * 0.33576;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.32515, -0.94566);
        float2 offset = local - float2(0.27408, 0.11179);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21860;
        float edge = 1.0 - smoothstep(0.18774, 0.84650, abs(along));
        float envelope = edge * exp2(-across * across * 7.60282);
        float shoal = smoothstep(0.24625, 0.79757, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14772;
        ore += shore * 0.30624;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.07696, 0.79167, -0.60609);
    float alignment = dot(p, center);
    if (alignment <= 0.84739) return;
    float weight = smoothstep(0.84739, 0.98, alignment);
    const float3 east = float3(0.99203, 0.00000, 0.12596);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.58155, 0.81351);
        float2 offset = local - float2(-0.35263, 0.06398);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52108;
        float edge = 1.0 - smoothstep(0.20355, 1.03923, abs(along));
        float envelope = edge * exp2(-across * across * 17.84672);
        float bend = sin(along * 4.94475 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.24062);
        rock += spine * 0.24886;
        ore += spine * 0.18116;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.16035, 0.98706);
        float2 offset = local - float2(0.09958, -0.38372);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34214;
        float edge = 1.0 - smoothstep(0.17515, 1.04170, abs(along));
        float envelope = edge * exp2(-across * across * 13.70807);
        float shoal = smoothstep(0.25708, 0.75084, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18890;
        ore += shore * 0.32161;
        thermal -= shoal * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.83166, -0.55528);
        float2 offset = local - float2(-0.06447, -0.33904);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59156;
        float edge = 1.0 - smoothstep(0.14148, 0.89223, abs(along));
        float envelope = edge * exp2(-across * across * 28.22034);
        float seam = edge * exp2(-abs(across) * 48.39801);
        float slip = tanh(across * 15.02430) * envelope;
        rock += slip * 0.11058 - seam * 0.10895;
        ore += seam * 0.29838;
        thermal += seam * 0.46551;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.42299, 0.70833, 0.56510);
    float alignment = dot(p, center);
    if (alignment <= 0.79823) return;
    float weight = smoothstep(0.79823, 0.98, alignment);
    const float3 east = float3(-0.80057, 0.00000, 0.59925);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.94186, -0.33601);
        float2 offset = local - float2(-0.47361, -0.36721);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44044;
        float edge = 1.0 - smoothstep(0.24890, 0.70053, abs(along));
        float envelope = edge * exp2(-across * across * 11.08628);
        float seam = edge * exp2(-abs(across) * 19.19761);
        float slip = tanh(across * 17.56890) * envelope;
        rock += slip * 0.09685 - seam * 0.21582;
        ore += seam * 0.26456;
        thermal += seam * 0.25547;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.96328, 0.26849);
        float2 offset = local - float2(0.14726, -0.45125);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40093;
        float edge = 1.0 - smoothstep(0.26209, 0.77441, abs(along));
        float envelope = edge * exp2(-across * across * 8.99719);
        float crevasse = abs(sin(across * 22.17611 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 16.80301);
        rock += envelope * 0.10754 - crack * 0.19149;
        ore -= crack * 0.40652;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77876, 0.62500, -0.05398);
    float alignment = dot(p, center);
    if (alignment <= 0.78809) return;
    float weight = smoothstep(0.78809, 0.98, alignment);
    const float3 east = float3(0.06915, 0.00000, -0.99761);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.82811, -0.56057);
        float2 offset = local - float2(0.43994, 0.02856);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49108;
        float edge = 1.0 - smoothstep(0.24431, 0.91709, abs(along));
        float envelope = edge * exp2(-across * across * 8.89076);
        float seam = edge * exp2(-abs(across) * 53.10966);
        float slip = tanh(across * 9.08592) * envelope;
        rock += slip * 0.08232 - seam * 0.08878;
        ore += seam * 0.51512;
        thermal += seam * 0.38812;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.47528, 0.87984);
        float2 offset = local - float2(-0.15577, -0.46279);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54747;
        float edge = 1.0 - smoothstep(0.12945, 1.03374, abs(along));
        float envelope = edge * exp2(-across * across * 13.99312);
        float crevasse = abs(sin(across * 26.74174 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 15.17263);
        rock += envelope * 0.14655 - crack * 0.12995;
        ore -= crack * 0.37720;
        thermal -= envelope * 0.13;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.77711, -0.62937);
        float2 offset = local - float2(-0.43702, -0.21997);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63130;
        float edge = 1.0 - smoothstep(0.16754, 0.78360, abs(along));
        float envelope = edge * exp2(-across * across * 8.44140);
        float bend = sin(along * 7.22786 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.72680);
        rock += spine * 0.35837;
        ore += spine * 0.20266;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.71438, 0.54167, -0.44301);
    float alignment = dot(p, center);
    if (alignment <= 0.76531) return;
    float weight = smoothstep(0.76531, 0.98, alignment);
    const float3 east = float3(0.52702, 0.00000, 0.84985);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.95366, 0.30089);
        float2 offset = local - float2(-0.44454, -0.34613);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40760;
        float edge = 1.0 - smoothstep(0.14546, 0.90636, abs(along));
        float envelope = edge * exp2(-across * across * 8.04142);
        float bend = sin(along * 6.20443 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.34957);
        rock += spine * 0.35079;
        ore += spine * 0.14993;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.70560, 0.70861);
        float2 offset = local - float2(0.04892, -0.26190);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41672;
        float edge = 1.0 - smoothstep(0.24203, 0.90394, abs(along));
        float envelope = edge * exp2(-across * across * 26.39737);
        float seam = edge * exp2(-abs(across) * 46.21981);
        float slip = tanh(across * 20.55472) * envelope;
        rock += slip * 0.12061 - seam * 0.10999;
        ore += seam * 0.25851;
        thermal += seam * 0.44320;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.92463, 0.38087);
        float2 offset = local - float2(-0.29650, -0.09944);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12259;
        float edge = 1.0 - smoothstep(0.26386, 0.91246, abs(along));
        float envelope = edge * exp2(-across * across * 15.37645);
        float shoal = smoothstep(0.21224, 0.70544, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09146;
        ore += shore * 0.46031;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.24190, -0.97030);
        float2 offset = local - float2(-0.13912, -0.47682);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19611;
        float edge = 1.0 - smoothstep(0.19667, 1.03045, abs(along));
        float envelope = edge * exp2(-across * across * 19.45970);
        float shoal = smoothstep(0.26617, 0.87559, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.10561;
        ore += shore * 0.50645;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.19493, 0.45833, 0.86714);
    float alignment = dot(p, center);
    if (alignment <= 0.77909) return;
    float weight = smoothstep(0.77909, 0.98, alignment);
    const float3 east = float3(-0.97565, 0.00000, -0.21933);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.58132, -0.81368);
        float2 offset = local - float2(0.41711, 0.23870);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51310;
        float edge = 1.0 - smoothstep(0.25027, 0.96071, abs(along));
        float envelope = edge * exp2(-across * across * 13.49235);
        float shoal = smoothstep(0.30986, 0.86046, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.24714;
        ore += shore * 0.59718;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(0.84504, 0.53470);
        float2 offset = local - float2(0.02878, -0.38490);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34875;
        float edge = 1.0 - smoothstep(0.20042, 1.03510, abs(along));
        float envelope = edge * exp2(-across * across * 16.41423);
        float crevasse = abs(sin(across * 21.58172 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 14.46184);
        rock += envelope * 0.07877 - crack * 0.17046;
        ore -= crack * 0.30238;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.69448, -0.71951);
        float2 offset = local - float2(0.05963, 0.17561);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37984;
        float edge = 1.0 - smoothstep(0.26362, 0.73189, abs(along));
        float envelope = edge * exp2(-across * across * 10.05558);
        float shoal = smoothstep(0.22768, 0.72288, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.24669;
        ore += shore * 0.67903;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.48659, 0.37500, -0.78906);
    float alignment = dot(p, center);
    if (alignment <= 0.81811) return;
    float weight = smoothstep(0.81811, 0.98, alignment);
    const float3 east = float3(0.85117, 0.00000, -0.52489);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.63217, 0.77483);
        float2 offset = local - float2(0.10877, -0.29900);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24372;
        float edge = 1.0 - smoothstep(0.22261, 1.02219, abs(along));
        float envelope = edge * exp2(-across * across * 27.20447);
        float shoal = smoothstep(0.22774, 0.67997, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18834;
        ore += shore * 0.55973;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.29552, -0.95534);
        float2 offset = local - float2(-0.10218, 0.28081);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18116;
        float edge = 1.0 - smoothstep(0.19938, 0.79323, abs(along));
        float envelope = edge * exp2(-across * across * 16.82547);
        float shoal = smoothstep(0.24024, 0.69522, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12395;
        ore += shore * 0.65385;
        thermal -= shoal * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.98494, 0.17292);
        float2 offset = local - float2(-0.00721, -0.18007);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42956;
        float edge = 1.0 - smoothstep(0.21213, 0.80070, abs(along));
        float envelope = edge * exp2(-across * across * 18.61539);
        float bend = sin(along * 7.23243 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.13767);
        rock += spine * 0.18199;
        ore += spine * 0.14364;
        thermal += spine * 0.08;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.71801, -0.69604);
        float2 offset = local - float2(-0.23401, -0.24899);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40471;
        float edge = 1.0 - smoothstep(0.15869, 0.63500, abs(along));
        float envelope = edge * exp2(-across * across * 22.21439);
        float seam = edge * exp2(-abs(across) * 27.32645);
        float slip = tanh(across * 12.03449) * envelope;
        rock += slip * 0.18745 - seam * 0.21819;
        ore += seam * 0.43605;
        thermal += seam * 0.65946;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.87128, 0.29167, 0.39473);
    float alignment = dot(p, center);
    if (alignment <= 0.87080) return;
    float weight = smoothstep(0.87080, 0.98, alignment);
    const float3 east = float3(-0.41267, 0.00000, 0.91088);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.03487, 0.99939);
        float2 offset = local - float2(-0.14277, 0.47135);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29395;
        float edge = 1.0 - smoothstep(0.24469, 0.69120, abs(along));
        float envelope = edge * exp2(-across * across * 10.02161);
        float seam = edge * exp2(-abs(across) * 37.30742);
        float slip = tanh(across * 8.24399) * envelope;
        rock += slip * 0.18006 - seam * 0.19280;
        ore += seam * 0.56263;
        thermal += seam * 0.56522;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.77104, 0.63679);
        float2 offset = local - float2(0.37180, -0.40967);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59599;
        float edge = 1.0 - smoothstep(0.24650, 0.79815, abs(along));
        float envelope = edge * exp2(-across * across * 7.05390);
        float shoal = smoothstep(0.30611, 0.76270, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.23445;
        ore += shore * 0.63124;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.90015, 0.20833, 0.38252);
    float alignment = dot(p, center);
    if (alignment <= 0.81157) return;
    float weight = smoothstep(0.81157, 0.98, alignment);
    const float3 east = float3(-0.39110, 0.00000, -0.92035);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.76928, -0.63891);
        float2 offset = local - float2(0.20082, 0.32494);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33603;
        float edge = 1.0 - smoothstep(0.20619, 1.00672, abs(along));
        float envelope = edge * exp2(-across * across * 20.20414);
        float crevasse = abs(sin(across * 26.05447 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 5.14434);
        rock += envelope * 0.13659 - crack * 0.12969;
        ore -= crack * 0.40221;
        thermal -= envelope * 0.13;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.16305, 0.98662);
        float2 offset = local - float2(0.42337, -0.09926);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23102;
        float edge = 1.0 - smoothstep(0.19455, 0.67895, abs(along));
        float envelope = edge * exp2(-across * across * 13.55595);
        float bend = sin(along * 7.73824 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.65076);
        rock += spine * 0.29094;
        ore += spine * 0.13395;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.39452, 0.12500, -0.91035);
    float alignment = dot(p, center);
    if (alignment <= 0.80606) return;
    float weight = smoothstep(0.80606, 0.98, alignment);
    const float3 east = float3(0.91754, 0.00000, 0.39764);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.74016, -0.67243);
        float2 offset = local - float2(-0.29094, -0.29916);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51850;
        float edge = 1.0 - smoothstep(0.15628, 1.02985, abs(along));
        float envelope = edge * exp2(-across * across * 7.44252);
        float crevasse = abs(sin(across * 19.76532 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 15.44112);
        rock += envelope * 0.06013 - crack * 0.17162;
        ore -= crack * 0.30672;
        thermal -= envelope * 0.13;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.92938, 0.36913);
        float2 offset = local - float2(0.38859, 0.35811);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54807;
        float edge = 1.0 - smoothstep(0.23181, 0.81528, abs(along));
        float envelope = edge * exp2(-across * across * 24.68172);
        float seam = edge * exp2(-abs(across) * 56.34719);
        float slip = tanh(across * 10.51490) * envelope;
        rock += slip * 0.06510 - seam * 0.16016;
        ore += seam * 0.48577;
        thermal += seam * 0.66793;
    }
    // Glacier episode 3
    {
        float2 axis = float2(-0.80552, -0.59256);
        float2 offset = local - float2(0.18373, 0.45484);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25031;
        float edge = 1.0 - smoothstep(0.17367, 0.87917, abs(along));
        float envelope = edge * exp2(-across * across * 10.05638);
        float crevasse = abs(sin(across * 14.86258 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 7.10899);
        rock += envelope * 0.10202 - crack * 0.26196;
        ore -= crack * 0.45308;
        thermal -= envelope * 0.13;
    }
    // Glacier episode 4
    {
        float2 axis = float2(0.75228, 0.65885);
        float2 offset = local - float2(-0.43778, -0.43794);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56707;
        float edge = 1.0 - smoothstep(0.12001, 1.00827, abs(along));
        float envelope = edge * exp2(-across * across * 14.54044);
        float crevasse = abs(sin(across * 19.26397 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 10.68647);
        rock += envelope * 0.06568 - crack * 0.26484;
        ore -= crack * 0.45173;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.31568, 0.04167, 0.94795);
    float alignment = dot(p, center);
    if (alignment <= 0.80680) return;
    float weight = smoothstep(0.80680, 0.98, alignment);
    const float3 east = float3(-0.94878, 0.00000, 0.31595);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.14086, -0.99003);
        float2 offset = local - float2(-0.22465, -0.42680);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34496;
        float edge = 1.0 - smoothstep(0.19514, 0.95325, abs(along));
        float envelope = edge * exp2(-across * across * 10.27981);
        float bend = sin(along * 3.24027 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.52031);
        rock += spine * 0.23106;
        ore += spine * 0.21340;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.58884, 0.80825);
        float2 offset = local - float2(-0.01925, -0.41998);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25398;
        float edge = 1.0 - smoothstep(0.22830, 1.03777, abs(along));
        float envelope = edge * exp2(-across * across * 16.61071);
        float seam = edge * exp2(-abs(across) * 23.01346);
        float slip = tanh(across * 8.13650) * envelope;
        rock += slip * 0.10902 - seam * 0.11477;
        ore += seam * 0.32946;
        thermal += seam * 0.32090;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.29129, 0.95663);
        float2 offset = local - float2(-0.19517, -0.42697);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25330;
        float edge = 1.0 - smoothstep(0.15444, 0.79118, abs(along));
        float envelope = edge * exp2(-across * across * 17.89156);
        float shoal = smoothstep(0.32414, 0.88616, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18455;
        ore += shore * 0.39530;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.81350, -0.04167, -0.58006);
    float alignment = dot(p, center);
    if (alignment <= 0.83966) return;
    float weight = smoothstep(0.83966, 0.98, alignment);
    const float3 east = float3(0.58057, 0.00000, -0.81421);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.61917, -0.78525);
        float2 offset = local - float2(-0.25116, 0.38765);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45722;
        float edge = 1.0 - smoothstep(0.13050, 0.64616, abs(along));
        float envelope = edge * exp2(-across * across * 14.52056);
        float bend = sin(along * 5.43701 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.90712);
        rock += spine * 0.36073;
        ore += spine * 0.21006;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.72465, -0.68912);
        float2 offset = local - float2(-0.47960, 0.12376);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41590;
        float edge = 1.0 - smoothstep(0.13584, 0.80127, abs(along));
        float envelope = edge * exp2(-across * across * 20.31421);
        float bend = sin(along * 3.69619 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.83021);
        rock += spine * 0.13015;
        ore += spine * 0.25651;
        thermal += spine * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.66372, 0.74798);
        float2 offset = local - float2(0.47804, -0.02640);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37272;
        float edge = 1.0 - smoothstep(0.16965, 1.03348, abs(along));
        float envelope = edge * exp2(-across * across * 28.20991);
        float shoal = smoothstep(0.22797, 0.69568, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09895;
        ore += shore * 0.59406;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.98632, -0.12500, -0.10744);
    float alignment = dot(p, center);
    if (alignment <= 0.86806) return;
    float weight = smoothstep(0.86806, 0.98, alignment);
    const float3 east = float3(0.10829, 0.00000, 0.99412);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.85531, -0.51811);
        float2 offset = local - float2(0.23532, -0.44462);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50438;
        float edge = 1.0 - smoothstep(0.13023, 0.98204, abs(along));
        float envelope = edge * exp2(-across * across * 27.85340);
        float seam = edge * exp2(-abs(across) * 31.76146);
        float slip = tanh(across * 16.53236) * envelope;
        rock += slip * 0.15798 - seam * 0.17999;
        ore += seam * 0.30675;
        thermal += seam * 0.51946;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.80250, 0.59665);
        float2 offset = local - float2(-0.44798, 0.44788);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30384;
        float edge = 1.0 - smoothstep(0.17967, 0.87230, abs(along));
        float envelope = edge * exp2(-across * across * 16.30894);
        float shoal = smoothstep(0.32738, 0.76760, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.10666;
        ore += shore * 0.36008;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.64336, 0.76556);
        float2 offset = local - float2(-0.36718, 0.04969);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30142;
        float edge = 1.0 - smoothstep(0.18329, 0.88775, abs(along));
        float envelope = edge * exp2(-across * across * 14.34213);
        float shoal = smoothstep(0.30487, 0.62596, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18826;
        ore += shore * 0.49459;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 4
    {
        float2 axis = float2(0.69101, 0.72285);
        float2 offset = local - float2(0.27572, 0.02405);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32080;
        float edge = 1.0 - smoothstep(0.27830, 1.02492, abs(along));
        float envelope = edge * exp2(-across * across * 25.26272);
        float crevasse = abs(sin(across * 19.06334 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 16.03695);
        rock += envelope * 0.13907 - crack * 0.13665;
        ore -= crack * 0.36003;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.47803, -0.20833, 0.85328);
    float alignment = dot(p, center);
    if (alignment <= 0.80040) return;
    float weight = smoothstep(0.80040, 0.98, alignment);
    const float3 east = float3(-0.87242, 0.00000, -0.48875);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.05099, -0.99870);
        float2 offset = local - float2(-0.22839, 0.37858);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20407;
        float edge = 1.0 - smoothstep(0.26717, 0.74147, abs(along));
        float envelope = edge * exp2(-across * across * 15.12652);
        float seam = edge * exp2(-abs(across) * 22.11226);
        float slip = tanh(across * 8.72339) * envelope;
        rock += slip * 0.12470 - seam * 0.12220;
        ore += seam * 0.51529;
        thermal += seam * 0.31649;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.01403, -0.99990);
        float2 offset = local - float2(0.35377, 0.18357);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52632;
        float edge = 1.0 - smoothstep(0.17055, 0.68845, abs(along));
        float envelope = edge * exp2(-across * across * 27.71352);
        float seam = edge * exp2(-abs(across) * 35.18018);
        float slip = tanh(across * 20.07800) * envelope;
        rock += slip * 0.16549 - seam * 0.12648;
        ore += seam * 0.51437;
        thermal += seam * 0.27738;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.14224, 0.98983);
        float2 offset = local - float2(0.21324, -0.16333);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23320;
        float edge = 1.0 - smoothstep(0.22556, 0.73794, abs(along));
        float envelope = edge * exp2(-across * across * 16.23319);
        float shoal = smoothstep(0.27320, 0.64912, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13296;
        ore += shore * 0.50894;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.16645, -0.29167, -0.94193);
    float alignment = dot(p, center);
    if (alignment <= 0.77004) return;
    float weight = smoothstep(0.77004, 0.98, alignment);
    const float3 east = float3(0.98474, 0.00000, -0.17401);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.92097, -0.38964);
        float2 offset = local - float2(0.03140, 0.09320);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47881;
        float edge = 1.0 - smoothstep(0.12013, 0.98152, abs(along));
        float envelope = edge * exp2(-across * across * 8.98712);
        float seam = edge * exp2(-abs(across) * 21.84340);
        float slip = tanh(across * 20.59324) * envelope;
        rock += slip * 0.11780 - seam * 0.16950;
        ore += seam * 0.56203;
        thermal += seam * 0.47475;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.90012, 0.43563);
        float2 offset = local - float2(-0.47177, -0.39899);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63953;
        float edge = 1.0 - smoothstep(0.21745, 0.98285, abs(along));
        float envelope = edge * exp2(-across * across * 10.37777);
        float crevasse = abs(sin(across * 15.14666 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 15.55000);
        rock += envelope * 0.08276 - crack * 0.14097;
        ore -= crack * 0.46703;
        thermal -= envelope * 0.13;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.54875, -0.83599);
        float2 offset = local - float2(-0.06055, 0.30003);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33345;
        float edge = 1.0 - smoothstep(0.21906, 0.92307, abs(along));
        float envelope = edge * exp2(-across * across * 7.00549);
        float seam = edge * exp2(-abs(across) * 31.45079);
        float slip = tanh(across * 16.00407) * envelope;
        rock += slip * 0.17781 - seam * 0.15054;
        ore += seam * 0.48219;
        thermal += seam * 0.53494;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.62554, -0.37500, 0.68416);
    float alignment = dot(p, center);
    if (alignment <= 0.78342) return;
    float weight = smoothstep(0.78342, 0.98, alignment);
    const float3 east = float3(-0.73801, 0.00000, 0.67478);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.18625, 0.98250);
        float2 offset = local - float2(-0.30653, -0.38864);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57302;
        float edge = 1.0 - smoothstep(0.13070, 0.84368, abs(along));
        float envelope = edge * exp2(-across * across * 13.24950);
        float crevasse = abs(sin(across * 12.63641 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 17.76332);
        rock += envelope * 0.06458 - crack * 0.15085;
        ore -= crack * 0.28276;
        thermal -= envelope * 0.13;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.86628, 0.49957);
        float2 offset = local - float2(-0.27211, -0.04730);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40620;
        float edge = 1.0 - smoothstep(0.13071, 0.76270, abs(along));
        float envelope = edge * exp2(-across * across * 14.68585);
        float bend = sin(along * 5.77813 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.37719);
        rock += spine * 0.36715;
        ore += spine * 0.27879;
        thermal += spine * 0.08;
    }
    // Glacier episode 3
    {
        float2 axis = float2(0.74060, 0.67195);
        float2 offset = local - float2(-0.46488, 0.12448);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41854;
        float edge = 1.0 - smoothstep(0.14525, 0.82512, abs(along));
        float envelope = edge * exp2(-across * across * 28.17369);
        float crevasse = abs(sin(across * 14.41337 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 10.45314);
        rock += envelope * 0.10960 - crack * 0.13833;
        ore -= crack * 0.31701;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88033, -0.45833, 0.12229);
    float alignment = dot(p, center);
    if (alignment <= 0.82966) return;
    float weight = smoothstep(0.82966, 0.98, alignment);
    const float3 east = float3(-0.13760, 0.00000, -0.99049);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.75726, 0.65311);
        float2 offset = local - float2(-0.22213, 0.21382);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50158;
        float edge = 1.0 - smoothstep(0.23512, 1.01375, abs(along));
        float envelope = edge * exp2(-across * across * 23.64413);
        float bend = sin(along * 6.87615 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.91230);
        rock += spine * 0.23085;
        ore += spine * 0.13918;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.79693, -0.60407);
        float2 offset = local - float2(0.12735, -0.30452);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23146;
        float edge = 1.0 - smoothstep(0.22094, 0.73202, abs(along));
        float envelope = edge * exp2(-across * across * 16.59762);
        float shoal = smoothstep(0.18344, 0.69865, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.24593;
        ore += shore * 0.65815;
        thermal -= shoal * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.84194, -0.53958);
        float2 offset = local - float2(0.46138, 0.27540);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29541;
        float edge = 1.0 - smoothstep(0.19440, 0.81471, abs(along));
        float envelope = edge * exp2(-across * across * 10.99632);
        float seam = edge * exp2(-abs(across) * 49.77843);
        float slip = tanh(across * 8.83704) * envelope;
        rock += slip * 0.09882 - seam * 0.13322;
        ore += seam * 0.41976;
        thermal += seam * 0.48729;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.54011, -0.54167, -0.64411);
    float alignment = dot(p, center);
    if (alignment <= 0.86531) return;
    float weight = smoothstep(0.86531, 0.98, alignment);
    const float3 east = float3(0.76625, 0.00000, 0.64254);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.84877, -0.52877);
        float2 offset = local - float2(-0.17098, 0.28424);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15691;
        float edge = 1.0 - smoothstep(0.17299, 0.70175, abs(along));
        float envelope = edge * exp2(-across * across * 20.27615);
        float shoal = smoothstep(0.23188, 0.82516, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17046;
        ore += shore * 0.45881;
        thermal -= shoal * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.68344, -0.73001);
        float2 offset = local - float2(-0.14934, -0.41836);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12512;
        float edge = 1.0 - smoothstep(0.12295, 0.67499, abs(along));
        float envelope = edge * exp2(-across * across * 22.25854);
        float seam = edge * exp2(-abs(across) * 20.64595);
        float slip = tanh(across * 17.36653) * envelope;
        rock += slip * 0.15963 - seam * 0.08862;
        ore += seam * 0.51035;
        thermal += seam * 0.41098;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.13624, -0.62500, 0.76864);
    float alignment = dot(p, center);
    if (alignment <= 0.85919) return;
    float weight = smoothstep(0.85919, 0.98, alignment);
    const float3 east = float3(-0.98465, 0.00000, -0.17453);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(-0.78579, 0.61850);
        float2 offset = local - float2(-0.25080, -0.00072);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29912;
        float edge = 1.0 - smoothstep(0.26953, 0.82862, abs(along));
        float envelope = edge * exp2(-across * across * 8.57801);
        float crevasse = abs(sin(across * 21.65680 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 16.82642);
        rock += envelope * 0.16033 - crack * 0.23747;
        ore -= crack * 0.23362;
        thermal -= envelope * 0.13;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.48101, -0.87671);
        float2 offset = local - float2(0.10931, 0.27875);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60205;
        float edge = 1.0 - smoothstep(0.13007, 0.89849, abs(along));
        float envelope = edge * exp2(-across * across * 11.50595);
        float crevasse = abs(sin(across * 21.48002 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 12.39146);
        rock += envelope * 0.08255 - crack * 0.25448;
        ore -= crack * 0.26418;
        thermal -= envelope * 0.13;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.51034, -0.85997);
        float2 offset = local - float2(0.08164, -0.13275);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61607;
        float edge = 1.0 - smoothstep(0.27863, 0.84441, abs(along));
        float envelope = edge * exp2(-across * across * 23.12693);
        float seam = edge * exp2(-abs(across) * 52.57669);
        float slip = tanh(across * 9.80672) * envelope;
        rock += slip * 0.18164 - seam * 0.13645;
        ore += seam * 0.48282;
        thermal += seam * 0.45792;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.40045, -0.70833, -0.58129);
    float alignment = dot(p, center);
    if (alignment <= 0.82505) return;
    float weight = smoothstep(0.82505, 0.98, alignment);
    const float3 east = float3(0.82351, 0.00000, -0.56731);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.16094, 0.98696);
        float2 offset = local - float2(-0.03012, -0.02379);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48582;
        float edge = 1.0 - smoothstep(0.27195, 0.65973, abs(along));
        float envelope = edge * exp2(-across * across * 14.55451);
        float seam = edge * exp2(-abs(across) * 50.13025);
        float slip = tanh(across * 8.16715) * envelope;
        rock += slip * 0.12353 - seam * 0.09143;
        ore += seam * 0.39027;
        thermal += seam * 0.39637;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.51656, 0.85625);
        float2 offset = local - float2(0.10220, -0.02674);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51208;
        float edge = 1.0 - smoothstep(0.17554, 1.00067, abs(along));
        float envelope = edge * exp2(-across * across * 10.63217);
        float shoal = smoothstep(0.29870, 0.83873, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.16376;
        ore += shore * 0.55576;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.61061, -0.79167, 0.02043);
    float alignment = dot(p, center);
    if (alignment <= 0.86349) return;
    float weight = smoothstep(0.86349, 0.98, alignment);
    const float3 east = float3(-0.03345, 0.00000, 0.99944);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.85356, -0.52099);
        float2 offset = local - float2(-0.24996, -0.29482);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55256;
        float edge = 1.0 - smoothstep(0.14896, 0.77419, abs(along));
        float envelope = edge * exp2(-across * across * 18.50028);
        float bend = sin(along * 4.30692 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.77166);
        rock += spine * 0.16441;
        ore += spine * 0.27357;
        thermal += spine * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(0.99468, 0.10301);
        float2 offset = local - float2(0.29060, 0.31508);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50673;
        float edge = 1.0 - smoothstep(0.21394, 0.75400, abs(along));
        float envelope = edge * exp2(-across * across * 26.06989);
        float crevasse = abs(sin(across * 28.03260 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 12.80703);
        rock += envelope * 0.07767 - crack * 0.13672;
        ore -= crack * 0.42702;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.35739, -0.93396);
        float2 offset = local - float2(0.14476, 0.14427);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13683;
        float edge = 1.0 - smoothstep(0.18579, 0.68625, abs(along));
        float envelope = edge * exp2(-across * across * 16.31400);
        float shoal = smoothstep(0.32786, 0.88543, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.24647;
        ore += shore * 0.54937;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.42941, -0.87500, 0.22357);
    float alignment = dot(p, center);
    if (alignment <= 0.77526) return;
    float weight = smoothstep(0.77526, 0.98, alignment);
    const float3 east = float3(-0.46179, 0.00000, -0.88699);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(-0.30736, -0.95159);
        float2 offset = local - float2(0.19416, 0.30149);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11773;
        float edge = 1.0 - smoothstep(0.20935, 0.85606, abs(along));
        float envelope = edge * exp2(-across * across * 18.77059);
        float crevasse = abs(sin(across * 26.03452 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 14.92726);
        rock += envelope * 0.09246 - crack * 0.16418;
        ore -= crack * 0.46824;
        thermal -= envelope * 0.13;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.30595, -0.95205);
        float2 offset = local - float2(0.15652, 0.19129);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56562;
        float edge = 1.0 - smoothstep(0.23978, 0.85385, abs(along));
        float envelope = edge * exp2(-across * across * 25.75650);
        float seam = edge * exp2(-abs(across) * 45.21715);
        float slip = tanh(across * 15.06308) * envelope;
        rock += slip * 0.15873 - seam * 0.14225;
        ore += seam * 0.53629;
        thermal += seam * 0.71872;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06151, -0.95833, -0.27895);
    float alignment = dot(p, center);
    if (alignment <= 0.78500) return;
    float weight = smoothstep(0.78500, 0.98, alignment);
    const float3 east = float3(0.97654, 0.00000, 0.21534);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.51845, -0.85511);
        float2 offset = local - float2(0.14257, -0.34530);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39446;
        float edge = 1.0 - smoothstep(0.19734, 0.70773, abs(along));
        float envelope = edge * exp2(-across * across * 19.78096);
        float seam = edge * exp2(-abs(across) * 44.45695);
        float slip = tanh(across * 14.88513) * envelope;
        rock += slip * 0.18386 - seam * 0.15291;
        ore += seam * 0.43940;
        thermal += seam * 0.47028;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.53755, -0.84323);
        float2 offset = local - float2(-0.10290, 0.28168);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29895;
        float edge = 1.0 - smoothstep(0.28602, 0.78943, abs(along));
        float envelope = edge * exp2(-across * across * 8.10714);
        float shoal = smoothstep(0.27195, 0.78328, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08749;
        ore += shore * 0.35797;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

float4 main(float2 uv : TEXCOORD0) : SV_Target
{
    float longitude = (uv.x - 0.5) * 2.0 * PI;
    float latitude = (uv.y - 0.5) * PI;
    float3 p = float3(cos(latitude) * sin(longitude), sin(latitude), cos(latitude) * cos(longitude));
    Field field = sampleField(p, 2.17812);
    Survey survey;
    survey.relief = field.bed + field.warp * 0.28;
    survey.mineral = 0.19 + field.strata * 0.51;
    survey.heat = 0.13 + field.warp * 0.4;
    province01(p, field, survey);
    province02(p, field, survey);
    province03(p, field, survey);
    province04(p, field, survey);
    province05(p, field, survey);
    province06(p, field, survey);
    province07(p, field, survey);
    province08(p, field, survey);
    province09(p, field, survey);
    province10(p, field, survey);
    province11(p, field, survey);
    province12(p, field, survey);
    province13(p, field, survey);
    province14(p, field, survey);
    province15(p, field, survey);
    province16(p, field, survey);
    province17(p, field, survey);
    province18(p, field, survey);
    province19(p, field, survey);
    province20(p, field, survey);
    province21(p, field, survey);
    province22(p, field, survey);
    province23(p, field, survey);
    province24(p, field, survey);
    return float4(saturate(survey.relief), saturate(survey.mineral), saturate(survey.heat), 1.0);
}
