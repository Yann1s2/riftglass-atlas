// Rime | Glacial geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28408, 0.95833, -0.02992);
    float alignment = dot(p, center);
    if (alignment <= 0.79592) return;
    float weight = smoothstep(0.79592, 0.98, alignment);
    const float3 east = float3(0.10474, 0.00000, 0.99450);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.80737, -0.59004);
        float2 offset = local - float2(0.40400, -0.08075);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23303;
        float edge = 1.0 - smoothstep(0.20936, 0.84808, abs(along));
        float envelope = edge * exp2(-across * across * 20.34202);
        float shoal = smoothstep(0.27644, 0.72851, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13829;
        ore += shore * 0.57586;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(0.55605, 0.83115);
        float2 offset = local - float2(0.46893, 0.14074);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18384;
        float edge = 1.0 - smoothstep(0.13001, 0.96154, abs(along));
        float envelope = edge * exp2(-across * across * 12.17936);
        float crevasse = abs(sin(across * 21.09995 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 8.44047);
        rock += envelope * 0.08165 - crack * 0.21086;
        ore -= crack * 0.34424;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.66857, 0.74365);
        float2 offset = local - float2(0.47622, 0.35058);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08117;
        float edge = 1.0 - smoothstep(0.12521, 0.74566, abs(along));
        float envelope = edge * exp2(-across * across * 24.44393);
        float shoal = smoothstep(0.32727, 0.78152, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.11161;
        ore += shore * 0.69981;
        thermal -= shoal * 0.08;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.48766, -0.87303);
        float2 offset = local - float2(0.22487, -0.03729);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26951;
        float edge = 1.0 - smoothstep(0.16404, 0.72448, abs(along));
        float envelope = edge * exp2(-across * across * 21.92214);
        float seam = edge * exp2(-abs(across) * 41.02532);
        float slip = tanh(across * 8.83458) * envelope;
        rock += slip * 0.15324 - seam * 0.10477;
        ore += seam * 0.54495;
        thermal += seam * 0.56053;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.36632, 0.87500, 0.31652);
    float alignment = dot(p, center);
    if (alignment <= 0.77289) return;
    float weight = smoothstep(0.77289, 0.98, alignment);
    const float3 east = float3(-0.65380, 0.00000, -0.75666);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.99823, 0.05942);
        float2 offset = local - float2(0.03573, -0.12604);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27073;
        float edge = 1.0 - smoothstep(0.26706, 0.95433, abs(along));
        float envelope = edge * exp2(-across * across * 23.74466);
        float bend = sin(along * 4.06556 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.31530);
        rock += spine * 0.24867;
        ore += spine * 0.23174;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.76908, 0.63915);
        float2 offset = local - float2(-0.40477, -0.15337);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31982;
        float edge = 1.0 - smoothstep(0.27839, 0.73434, abs(along));
        float envelope = edge * exp2(-across * across * 25.93006);
        float bend = sin(along * 6.48037 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.24835);
        rock += spine * 0.15192;
        ore += spine * 0.20182;
        thermal += spine * 0.08;
    }
    // Glacier episode 3
    {
        float2 axis = float2(-0.60943, 0.79284);
        float2 offset = local - float2(-0.05891, 0.31736);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22738;
        float edge = 1.0 - smoothstep(0.27784, 0.72320, abs(along));
        float envelope = edge * exp2(-across * across * 8.98242);
        float crevasse = abs(sin(across * 23.84679 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 6.72645);
        rock += envelope * 0.08084 - crack * 0.16493;
        ore -= crack * 0.36417;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.00630, 0.79167, -0.61092);
    float alignment = dot(p, center);
    if (alignment <= 0.83980) return;
    float weight = smoothstep(0.83980, 0.98, alignment);
    const float3 east = float3(0.99995, 0.00000, -0.01031);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.48700, 0.87340);
        float2 offset = local - float2(0.31304, -0.32109);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18152;
        float edge = 1.0 - smoothstep(0.20957, 0.79182, abs(along));
        float envelope = edge * exp2(-across * across * 27.00113);
        float shoal = smoothstep(0.18237, 0.88996, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21992;
        ore += shore * 0.32963;
        thermal -= shoal * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.42231, -0.90645);
        float2 offset = local - float2(-0.13332, 0.07878);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30789;
        float edge = 1.0 - smoothstep(0.27938, 0.78338, abs(along));
        float envelope = edge * exp2(-across * across * 10.18271);
        float seam = edge * exp2(-abs(across) * 58.39739);
        float slip = tanh(across * 11.01095) * envelope;
        rock += slip * 0.05258 - seam * 0.18473;
        ore += seam * 0.42533;
        thermal += seam * 0.30393;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.46845, 0.70833, 0.52803);
    float alignment = dot(p, center);
    if (alignment <= 0.85094) return;
    float weight = smoothstep(0.85094, 0.98, alignment);
    const float3 east = float3(-0.74805, 0.00000, 0.66364);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.97324, -0.22980);
        float2 offset = local - float2(0.40418, -0.30232);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63389;
        float edge = 1.0 - smoothstep(0.15043, 0.80271, abs(along));
        float envelope = edge * exp2(-across * across * 8.62341);
        float shoal = smoothstep(0.23770, 0.71815, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14417;
        ore += shore * 0.53440;
        thermal -= shoal * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.85578, 0.51733);
        float2 offset = local - float2(-0.00588, -0.07680);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10264;
        float edge = 1.0 - smoothstep(0.23894, 0.69853, abs(along));
        float envelope = edge * exp2(-across * across * 8.64133);
        float seam = edge * exp2(-abs(across) * 47.87320);
        float slip = tanh(across * 10.97121) * envelope;
        rock += slip * 0.13912 - seam * 0.22719;
        ore += seam * 0.28277;
        thermal += seam * 0.71354;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.75197, 0.62500, -0.20955);
    float alignment = dot(p, center);
    if (alignment <= 0.83494) return;
    float weight = smoothstep(0.83494, 0.98, alignment);
    const float3 east = float3(0.26844, 0.00000, -0.96330);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.15497, 0.98792);
        float2 offset = local - float2(-0.17738, 0.11834);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32276;
        float edge = 1.0 - smoothstep(0.14982, 0.79013, abs(along));
        float envelope = edge * exp2(-across * across * 19.62739);
        float bend = sin(along * 5.24527 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.64967);
        rock += spine * 0.22387;
        ore += spine * 0.30577;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.88706, 0.46166);
        float2 offset = local - float2(0.37134, 0.09984);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12044;
        float edge = 1.0 - smoothstep(0.28762, 0.70064, abs(along));
        float envelope = edge * exp2(-across * across * 7.59967);
        float shoal = smoothstep(0.18536, 0.80473, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18570;
        ore += shore * 0.64982;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.74214, 0.54167, -0.39474);
    float alignment = dot(p, center);
    if (alignment <= 0.79886) return;
    float weight = smoothstep(0.79886, 0.98, alignment);
    const float3 east = float3(0.46960, 0.00000, 0.88288);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.94154, -0.33690);
        float2 offset = local - float2(-0.32412, 0.25056);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10082;
        float edge = 1.0 - smoothstep(0.20667, 1.00031, abs(along));
        float envelope = edge * exp2(-across * across * 14.15742);
        float shoal = smoothstep(0.22340, 0.83348, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13239;
        ore += shore * 0.49567;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.53564, 0.84444);
        float2 offset = local - float2(0.31270, 0.10495);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24105;
        float edge = 1.0 - smoothstep(0.26668, 0.81438, abs(along));
        float envelope = edge * exp2(-across * across * 16.58025);
        float shoal = smoothstep(0.24934, 0.76765, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09326;
        ore += shore * 0.55442;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.12275, 0.45833, 0.88026);
    float alignment = dot(p, center);
    if (alignment <= 0.84761) return;
    float weight = smoothstep(0.84761, 0.98, alignment);
    const float3 east = float3(-0.99042, 0.00000, -0.13811);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.24084, 0.97057);
        float2 offset = local - float2(-0.10686, 0.16679);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21019;
        float edge = 1.0 - smoothstep(0.19157, 0.93636, abs(along));
        float envelope = edge * exp2(-across * across * 13.17885);
        float crevasse = abs(sin(across * 14.00679 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 5.43170);
        rock += envelope * 0.15797 - crack * 0.27902;
        ore -= crack * 0.21374;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.96931, -0.24585);
        float2 offset = local - float2(0.24717, -0.23927);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59400;
        float edge = 1.0 - smoothstep(0.28989, 1.02611, abs(along));
        float envelope = edge * exp2(-across * across * 7.69779);
        float shoal = smoothstep(0.23324, 0.84718, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15675;
        ore += shore * 0.60950;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.02158, 0.99977);
        float2 offset = local - float2(-0.02413, 0.14336);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24833;
        float edge = 1.0 - smoothstep(0.16389, 0.74084, abs(along));
        float envelope = edge * exp2(-across * across * 19.78951);
        float shoal = smoothstep(0.19678, 0.62163, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12379;
        ore += shore * 0.42487;
        thermal -= shoal * 0.08;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.18747, 0.98227);
        float2 offset = local - float2(-0.13932, -0.14953);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32748;
        float edge = 1.0 - smoothstep(0.20517, 0.74156, abs(along));
        float envelope = edge * exp2(-across * across * 20.09244);
        float bend = sin(along * 4.82483 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.69227);
        rock += spine * 0.18891;
        ore += spine * 0.13184;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.43635, 0.37500, -0.81791);
    float alignment = dot(p, center);
    if (alignment <= 0.79579) return;
    float weight = smoothstep(0.79579, 0.98, alignment);
    const float3 east = float3(0.88230, 0.00000, -0.47070);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.30498, -0.95236);
        float2 offset = local - float2(-0.38036, 0.01128);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62064;
        float edge = 1.0 - smoothstep(0.20460, 0.73351, abs(along));
        float envelope = edge * exp2(-across * across * 7.69666);
        float bend = sin(along * 5.05339 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.32110);
        rock += spine * 0.28133;
        ore += spine * 0.28508;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.46030, -0.88777);
        float2 offset = local - float2(-0.23616, -0.28243);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30768;
        float edge = 1.0 - smoothstep(0.16034, 0.63348, abs(along));
        float envelope = edge * exp2(-across * across * 27.05901);
        float shoal = smoothstep(0.26803, 0.89213, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20850;
        ore += shore * 0.68275;
        thermal -= shoal * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.98804, -0.15420);
        float2 offset = local - float2(-0.25487, -0.20393);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20351;
        float edge = 1.0 - smoothstep(0.27708, 0.81815, abs(along));
        float envelope = edge * exp2(-across * across * 8.07016);
        float seam = edge * exp2(-abs(across) * 36.54442);
        float slip = tanh(across * 11.06426) * envelope;
        rock += slip * 0.08655 - seam * 0.09093;
        ore += seam * 0.46114;
        thermal += seam * 0.63318;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.91067, 0.29167, 0.29261);
    float alignment = dot(p, center);
    if (alignment <= 0.87241) return;
    float weight = smoothstep(0.87241, 0.98, alignment);
    const float3 east = float3(-0.30591, 0.00000, 0.95206);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.27932, 0.96020);
        float2 offset = local - float2(0.06288, 0.12434);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57673;
        float edge = 1.0 - smoothstep(0.12436, 0.67132, abs(along));
        float envelope = edge * exp2(-across * across * 9.07076);
        float shoal = smoothstep(0.33959, 0.88879, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.11102;
        ore += shore * 0.60544;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.70984, -0.70436);
        float2 offset = local - float2(0.08409, -0.20335);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33077;
        float edge = 1.0 - smoothstep(0.28734, 0.63661, abs(along));
        float envelope = edge * exp2(-across * across * 14.85676);
        float bend = sin(along * 7.55970 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.06796);
        rock += spine * 0.24919;
        ore += spine * 0.18461;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.86304, 0.20833, 0.46017);
    float alignment = dot(p, center);
    if (alignment <= 0.85273) return;
    float weight = smoothstep(0.85273, 0.98, alignment);
    const float3 east = float3(-0.47049, 0.00000, -0.88240);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.87488, 0.48434);
        float2 offset = local - float2(0.35239, 0.20553);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52385;
        float edge = 1.0 - smoothstep(0.21093, 0.66151, abs(along));
        float envelope = edge * exp2(-across * across * 22.83462);
        float shoal = smoothstep(0.19535, 0.68369, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21298;
        ore += shore * 0.49199;
        thermal -= shoal * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.14313, 0.98970);
        float2 offset = local - float2(-0.07905, 0.11811);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23287;
        float edge = 1.0 - smoothstep(0.25947, 0.83047, abs(along));
        float envelope = edge * exp2(-across * across * 26.54433);
        float seam = edge * exp2(-abs(across) * 37.90041);
        float slip = tanh(across * 10.83492) * envelope;
        rock += slip * 0.09473 - seam * 0.17921;
        ore += seam * 0.50060;
        thermal += seam * 0.25983;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.95893, 0.28365);
        float2 offset = local - float2(0.40149, -0.43942);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45197;
        float edge = 1.0 - smoothstep(0.15522, 0.97439, abs(along));
        float envelope = edge * exp2(-across * across * 21.20030);
        float bend = sin(along * 5.87056 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.54562);
        rock += spine * 0.16926;
        ore += spine * 0.14259;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.41757, 0.12500, -0.90001);
    float alignment = dot(p, center);
    if (alignment <= 0.86688) return;
    float weight = smoothstep(0.86688, 0.98, alignment);
    const float3 east = float3(0.90712, 0.00000, 0.42087);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.54928, 0.83564);
        float2 offset = local - float2(0.02118, 0.18511);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21783;
        float edge = 1.0 - smoothstep(0.14899, 0.70615, abs(along));
        float envelope = edge * exp2(-across * across * 26.31984);
        float seam = edge * exp2(-abs(across) * 31.06701);
        float slip = tanh(across * 17.34590) * envelope;
        rock += slip * 0.10706 - seam * 0.18227;
        ore += seam * 0.47139;
        thermal += seam * 0.48701;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.78791, 0.61579);
        float2 offset = local - float2(-0.30901, -0.34992);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37078;
        float edge = 1.0 - smoothstep(0.21346, 0.65057, abs(along));
        float envelope = edge * exp2(-across * across * 12.55047);
        float bend = sin(along * 5.96884 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.70959);
        rock += spine * 0.32541;
        ore += spine * 0.24692;
        thermal += spine * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.98344, -0.18125);
        float2 offset = local - float2(0.08470, 0.06235);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58642;
        float edge = 1.0 - smoothstep(0.24093, 0.81505, abs(along));
        float envelope = edge * exp2(-across * across * 23.10373);
        float bend = sin(along * 4.46741 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.60283);
        rock += spine * 0.36569;
        ore += spine * 0.14411;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.37091, 0.04167, 0.92773);
    float alignment = dot(p, center);
    if (alignment <= 0.80606) return;
    float weight = smoothstep(0.80606, 0.98, alignment);
    const float3 east = float3(-0.92854, 0.00000, 0.37123);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.94051, -0.33978);
        float2 offset = local - float2(-0.26005, 0.06034);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24747;
        float edge = 1.0 - smoothstep(0.18365, 0.74462, abs(along));
        float envelope = edge * exp2(-across * across * 11.88655);
        float shoal = smoothstep(0.30225, 0.59323, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25720;
        ore += shore * 0.57027;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.99702, -0.07717);
        float2 offset = local - float2(0.09085, -0.41462);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40754;
        float edge = 1.0 - smoothstep(0.12111, 0.70477, abs(along));
        float envelope = edge * exp2(-across * across * 13.78965);
        float crevasse = abs(sin(across * 30.16979 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 16.30489);
        rock += envelope * 0.15190 - crack * 0.18030;
        ore -= crack * 0.23159;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.83611, -0.54856);
        float2 offset = local - float2(-0.07771, 0.43553);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52363;
        float edge = 1.0 - smoothstep(0.27701, 1.02905, abs(along));
        float envelope = edge * exp2(-across * across * 10.68394);
        float shoal = smoothstep(0.23834, 0.61063, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09253;
        ore += shore * 0.70936;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88336, -0.04167, -0.46685);
    float alignment = dot(p, center);
    if (alignment <= 0.76135) return;
    float weight = smoothstep(0.76135, 0.98, alignment);
    const float3 east = float3(0.46725, 0.00000, -0.88412);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.02215, 0.99975);
        float2 offset = local - float2(-0.06680, 0.07354);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64537;
        float edge = 1.0 - smoothstep(0.16488, 0.71885, abs(along));
        float envelope = edge * exp2(-across * across * 11.19980);
        float bend = sin(along * 4.00657 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.06387);
        rock += spine * 0.20586;
        ore += spine * 0.13399;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.76710, 0.64153);
        float2 offset = local - float2(0.07939, 0.24103);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18234;
        float edge = 1.0 - smoothstep(0.19869, 0.91549, abs(along));
        float envelope = edge * exp2(-across * across * 12.13675);
        float shoal = smoothstep(0.26600, 0.72763, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20171;
        ore += shore * 0.43342;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.99086, -0.13492);
        float2 offset = local - float2(-0.17240, -0.20461);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12997;
        float edge = 1.0 - smoothstep(0.26662, 1.03036, abs(along));
        float envelope = edge * exp2(-across * across * 9.16785);
        float shoal = smoothstep(0.24095, 0.68111, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13901;
        ore += shore * 0.56893;
        thermal -= shoal * 0.08;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.45668, -0.88963);
        float2 offset = local - float2(-0.18928, 0.01866);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18079;
        float edge = 1.0 - smoothstep(0.25716, 0.72384, abs(along));
        float envelope = edge * exp2(-across * across * 23.93316);
        float bend = sin(along * 5.30389 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.23265);
        rock += spine * 0.30843;
        ore += spine * 0.14155;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.96341, -0.12500, -0.23712);
    float alignment = dot(p, center);
    if (alignment <= 0.78891) return;
    float weight = smoothstep(0.78891, 0.98, alignment);
    const float3 east = float3(0.23899, 0.00000, 0.97102);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.98057, -0.19616);
        float2 offset = local - float2(0.32895, 0.34946);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59460;
        float edge = 1.0 - smoothstep(0.16440, 0.63050, abs(along));
        float envelope = edge * exp2(-across * across * 24.83330);
        float crevasse = abs(sin(across * 12.90744 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 12.52360);
        rock += envelope * 0.15972 - crack * 0.17405;
        ore -= crack * 0.38333;
        thermal -= envelope * 0.13;
    }
    // Glacier episode 2
    {
        float2 axis = float2(0.95708, -0.28983);
        float2 offset = local - float2(-0.18923, 0.02391);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46857;
        float edge = 1.0 - smoothstep(0.20030, 0.70900, abs(along));
        float envelope = edge * exp2(-across * across * 10.49242);
        float crevasse = abs(sin(across * 27.77307 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 6.36221);
        rock += envelope * 0.11969 - crack * 0.25590;
        ore -= crack * 0.25246;
        thermal -= envelope * 0.13;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.35407, -0.93522);
        float2 offset = local - float2(-0.32563, 0.14451);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10395;
        float edge = 1.0 - smoothstep(0.15548, 0.90914, abs(along));
        float envelope = edge * exp2(-across * across * 7.52391);
        float seam = edge * exp2(-abs(across) * 43.48864);
        float slip = tanh(across * 9.76019) * envelope;
        rock += slip * 0.05586 - seam * 0.11512;
        ore += seam * 0.34017;
        thermal += seam * 0.43429;
    }
    // Fold episode 4
    {
        float2 axis = float2(-0.98739, 0.15829);
        float2 offset = local - float2(-0.34883, 0.41807);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39976;
        float edge = 1.0 - smoothstep(0.19867, 0.96501, abs(along));
        float envelope = edge * exp2(-across * across * 14.71785);
        float bend = sin(along * 5.75312 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.76764);
        rock += spine * 0.20359;
        ore += spine * 0.30044;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.52105, -0.20833, 0.82771);
    float alignment = dot(p, center);
    if (alignment <= 0.83670) return;
    float weight = smoothstep(0.83670, 0.98, alignment);
    const float3 east = float3(-0.84628, 0.00000, -0.53274);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.92971, -0.36828);
        float2 offset = local - float2(-0.20949, 0.25894);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18084;
        float edge = 1.0 - smoothstep(0.12361, 0.75353, abs(along));
        float envelope = edge * exp2(-across * across * 16.16694);
        float seam = edge * exp2(-abs(across) * 25.18109);
        float slip = tanh(across * 12.07671) * envelope;
        rock += slip * 0.10638 - seam * 0.16338;
        ore += seam * 0.46942;
        thermal += seam * 0.70991;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.67040, -0.74200);
        float2 offset = local - float2(-0.13679, -0.04682);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62580;
        float edge = 1.0 - smoothstep(0.14582, 0.77814, abs(along));
        float envelope = edge * exp2(-across * across * 12.79506);
        float bend = sin(along * 5.31819 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.11821);
        rock += spine * 0.20064;
        ore += spine * 0.15565;
        thermal += spine * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.39305, -0.91952);
        float2 offset = local - float2(-0.22314, -0.32736);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60058;
        float edge = 1.0 - smoothstep(0.18687, 0.93016, abs(along));
        float envelope = edge * exp2(-across * across * 13.86786);
        float bend = sin(along * 7.92532 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.35467);
        rock += spine * 0.21559;
        ore += spine * 0.18412;
        thermal += spine * 0.08;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.02262, 0.99974);
        float2 offset = local - float2(-0.25269, 0.38859);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48250;
        float edge = 1.0 - smoothstep(0.16156, 0.71531, abs(along));
        float envelope = edge * exp2(-across * across * 12.44581);
        float bend = sin(along * 3.69877 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.53569);
        rock += spine * 0.26198;
        ore += spine * 0.28496;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.09901, -0.29167, -0.95138);
    float alignment = dot(p, center);
    if (alignment <= 0.78573) return;
    float weight = smoothstep(0.78573, 0.98, alignment);
    const float3 east = float3(0.99463, 0.00000, -0.10351);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.90761, 0.41982);
        float2 offset = local - float2(-0.02184, 0.16489);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18961;
        float edge = 1.0 - smoothstep(0.18319, 0.89926, abs(along));
        float envelope = edge * exp2(-across * across * 16.84794);
        float seam = edge * exp2(-abs(across) * 28.27616);
        float slip = tanh(across * 20.61664) * envelope;
        rock += slip * 0.09367 - seam * 0.20230;
        ore += seam * 0.28013;
        thermal += seam * 0.36361;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.90360, -0.42838);
        float2 offset = local - float2(-0.36130, 0.06971);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56519;
        float edge = 1.0 - smoothstep(0.24185, 0.94619, abs(along));
        float envelope = edge * exp2(-across * across * 18.10706);
        float bend = sin(along * 5.79564 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.10033);
        rock += spine * 0.31993;
        ore += spine * 0.12059;
        thermal += spine * 0.08;
    }
    // Glacier episode 3
    {
        float2 axis = float2(-0.98813, -0.15364);
        float2 offset = local - float2(0.11250, 0.47033);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38909;
        float edge = 1.0 - smoothstep(0.20916, 0.86155, abs(along));
        float envelope = edge * exp2(-across * across * 18.84372);
        float crevasse = abs(sin(across * 19.85723 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 8.94114);
        rock += envelope * 0.10653 - crack * 0.22724;
        ore -= crack * 0.51532;
        thermal -= envelope * 0.13;
    }
    // Glacier episode 4
    {
        float2 axis = float2(-0.39581, 0.91833);
        float2 offset = local - float2(-0.10824, -0.06282);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64189;
        float edge = 1.0 - smoothstep(0.21005, 0.67341, abs(along));
        float envelope = edge * exp2(-across * across * 8.16042);
        float crevasse = abs(sin(across * 15.59836 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 10.94481);
        rock += envelope * 0.15992 - crack * 0.19123;
        ore -= crack * 0.44981;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.77876, -0.37500, 0.50290);
    float alignment = dot(p, center);
    if (alignment <= 0.79174) return;
    float weight = smoothstep(0.79174, 0.98, alignment);
    const float3 east = float3(-0.54249, 0.00000, 0.84006);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.21012, 0.97768);
        float2 offset = local - float2(0.19195, 0.02762);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40875;
        float edge = 1.0 - smoothstep(0.28559, 0.73453, abs(along));
        float envelope = edge * exp2(-across * across * 15.56574);
        float bend = sin(along * 4.60445 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.69414);
        rock += spine * 0.28837;
        ore += spine * 0.29308;
        thermal += spine * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.36625, 0.93051);
        float2 offset = local - float2(-0.42293, -0.31226);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10148;
        float edge = 1.0 - smoothstep(0.13921, 0.70616, abs(along));
        float envelope = edge * exp2(-across * across * 28.35706);
        float crevasse = abs(sin(across * 21.31620 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 11.27498);
        rock += envelope * 0.13918 - crack * 0.26888;
        ore -= crack * 0.49997;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88633, -0.45833, -0.06589);
    float alignment = dot(p, center);
    if (alignment <= 0.83720) return;
    float weight = smoothstep(0.83720, 0.98, alignment);
    const float3 east = float3(0.07413, 0.00000, -0.99725);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.21031, 0.97764);
        float2 offset = local - float2(0.18617, 0.02142);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30238;
        float edge = 1.0 - smoothstep(0.20009, 0.77559, abs(along));
        float envelope = edge * exp2(-across * across * 13.54837);
        float shoal = smoothstep(0.19497, 0.80112, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17222;
        ore += shore * 0.45392;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.99088, -0.13477);
        float2 offset = local - float2(-0.28551, -0.01663);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17520;
        float edge = 1.0 - smoothstep(0.25356, 0.79434, abs(along));
        float envelope = edge * exp2(-across * across * 21.12689);
        float bend = sin(along * 3.86226 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.78459);
        rock += spine * 0.14590;
        ore += spine * 0.22772;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.57114, -0.54167, -0.61677);
    float alignment = dot(p, center);
    if (alignment <= 0.81477) return;
    float weight = smoothstep(0.81477, 0.98, alignment);
    const float3 east = float3(0.73373, 0.00000, 0.67944);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.35137, -0.93624);
        float2 offset = local - float2(-0.41953, 0.40006);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47657;
        float edge = 1.0 - smoothstep(0.17485, 0.69340, abs(along));
        float envelope = edge * exp2(-across * across * 17.07599);
        float shoal = smoothstep(0.28872, 0.66379, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13851;
        ore += shore * 0.53109;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.02805, -0.99961);
        float2 offset = local - float2(0.18609, 0.30289);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60924;
        float edge = 1.0 - smoothstep(0.16475, 0.99079, abs(along));
        float envelope = edge * exp2(-across * across * 13.57154);
        float shoal = smoothstep(0.19599, 0.59195, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14866;
        ore += shore * 0.50890;
        thermal -= shoal * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.99435, 0.10619);
        float2 offset = local - float2(0.21266, -0.09278);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45711;
        float edge = 1.0 - smoothstep(0.14442, 0.91809, abs(along));
        float envelope = edge * exp2(-across * across * 19.46104);
        float seam = edge * exp2(-abs(across) * 48.62817);
        float slip = tanh(across * 16.22766) * envelope;
        rock += slip * 0.09752 - seam * 0.09807;
        ore += seam * 0.25255;
        thermal += seam * 0.33069;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.39257, -0.91972);
        float2 offset = local - float2(-0.40606, -0.41807);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58057;
        float edge = 1.0 - smoothstep(0.22510, 1.00917, abs(along));
        float envelope = edge * exp2(-across * across * 12.91640);
        float shoal = smoothstep(0.20193, 0.71032, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13004;
        ore += shore * 0.39157;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.04000, -0.62500, 0.77960);
    float alignment = dot(p, center);
    if (alignment <= 0.79570) return;
    float weight = smoothstep(0.79570, 0.98, alignment);
    const float3 east = float3(-0.99869, 0.00000, -0.05124);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.97887, -0.20446);
        float2 offset = local - float2(0.34009, 0.40508);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46413;
        float edge = 1.0 - smoothstep(0.23862, 0.79468, abs(along));
        float envelope = edge * exp2(-across * across * 26.04075);
        float bend = sin(along * 7.54969 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.54507);
        rock += spine * 0.26861;
        ore += spine * 0.29803;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.89666, -0.44273);
        float2 offset = local - float2(-0.39699, -0.27560);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08514;
        float edge = 1.0 - smoothstep(0.13210, 0.92089, abs(along));
        float envelope = edge * exp2(-across * across * 26.94982);
        float shoal = smoothstep(0.33763, 0.69943, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13821;
        ore += shore * 0.60607;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.02900, -0.99958);
        float2 offset = local - float2(0.22739, 0.00769);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50732;
        float edge = 1.0 - smoothstep(0.20955, 0.72870, abs(along));
        float envelope = edge * exp2(-across * across * 15.63578);
        float shoal = smoothstep(0.33031, 0.87949, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.24527;
        ore += shore * 0.57865;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.42886, -0.70833, -0.56067);
    float alignment = dot(p, center);
    if (alignment <= 0.81895) return;
    float weight = smoothstep(0.81895, 0.98, alignment);
    const float3 east = float3(0.79428, 0.00000, -0.60755);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.80198, 0.59736);
        float2 offset = local - float2(0.46394, -0.46499);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51080;
        float edge = 1.0 - smoothstep(0.18393, 1.04200, abs(along));
        float envelope = edge * exp2(-across * across * 14.30373);
        float shoal = smoothstep(0.30203, 0.63325, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.16473;
        ore += shore * 0.62253;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.50172, 0.86503);
        float2 offset = local - float2(-0.05128, 0.40717);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35369;
        float edge = 1.0 - smoothstep(0.23347, 0.80272, abs(along));
        float envelope = edge * exp2(-across * across * 19.48769);
        float shoal = smoothstep(0.20157, 0.86808, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.22143;
        ore += shore * 0.48844;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.60930, 0.79294);
        float2 offset = local - float2(0.01619, 0.36091);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48150;
        float edge = 1.0 - smoothstep(0.16709, 0.96221, abs(along));
        float envelope = edge * exp2(-across * across * 20.19004);
        float shoal = smoothstep(0.31033, 0.64539, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17501;
        ore += shore * 0.41450;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60347, -0.79167, 0.09530);
    float alignment = dot(p, center);
    if (alignment <= 0.82585) return;
    float weight = smoothstep(0.82585, 0.98, alignment);
    const float3 east = float3(-0.15599, 0.00000, 0.98776);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.11413, -0.99347);
        float2 offset = local - float2(0.35727, -0.44253);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19805;
        float edge = 1.0 - smoothstep(0.27264, 1.04230, abs(along));
        float envelope = edge * exp2(-across * across * 22.67057);
        float seam = edge * exp2(-abs(across) * 51.62637);
        float slip = tanh(across * 19.17465) * envelope;
        rock += slip * 0.15148 - seam * 0.22707;
        ore += seam * 0.46579;
        thermal += seam * 0.55990;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.64618, -0.76318);
        float2 offset = local - float2(-0.30500, -0.27502);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64217;
        float edge = 1.0 - smoothstep(0.28556, 0.92851, abs(along));
        float envelope = edge * exp2(-across * across * 7.55576);
        float shoal = smoothstep(0.31247, 0.67030, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12353;
        ore += shore * 0.52474;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.99782, 0.06607);
        float2 offset = local - float2(-0.24711, 0.29822);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63302;
        float edge = 1.0 - smoothstep(0.19176, 0.98285, abs(along));
        float envelope = edge * exp2(-across * across * 22.57357);
        float shoal = smoothstep(0.19635, 0.64743, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17347;
        ore += shore * 0.69723;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 4
    {
        float2 axis = float2(-0.38319, 0.92367);
        float2 offset = local - float2(-0.38154, -0.18574);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57127;
        float edge = 1.0 - smoothstep(0.12314, 0.94681, abs(along));
        float envelope = edge * exp2(-across * across * 11.02823);
        float crevasse = abs(sin(across * 25.19759 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 9.47917);
        rock += envelope * 0.13225 - crack * 0.27124;
        ore -= crack * 0.42292;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39691, -0.87500, 0.27719);
    float alignment = dot(p, center);
    if (alignment <= 0.77729) return;
    float weight = smoothstep(0.77729, 0.98, alignment);
    const float3 east = float3(-0.57256, 0.00000, -0.81986);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.15955, -0.98719);
        float2 offset = local - float2(0.31706, 0.20014);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28962;
        float edge = 1.0 - smoothstep(0.28880, 0.83671, abs(along));
        float envelope = edge * exp2(-across * across * 23.84772);
        float seam = edge * exp2(-abs(across) * 30.05705);
        float slip = tanh(across * 15.02127) * envelope;
        rock += slip * 0.16811 - seam * 0.13772;
        ore += seam * 0.52021;
        thermal += seam * 0.31625;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.08943, 0.99599);
        float2 offset = local - float2(-0.41956, 0.47691);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61538;
        float edge = 1.0 - smoothstep(0.14566, 0.96465, abs(along));
        float envelope = edge * exp2(-across * across * 18.88999);
        float seam = edge * exp2(-abs(across) * 37.46039);
        float slip = tanh(across * 13.31347) * envelope;
        rock += slip * 0.17176 - seam * 0.20802;
        ore += seam * 0.54382;
        thermal += seam * 0.26412;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.89105, -0.45391);
        float2 offset = local - float2(0.01651, 0.16513);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24310;
        float edge = 1.0 - smoothstep(0.25518, 0.78546, abs(along));
        float envelope = edge * exp2(-across * across * 14.87946);
        float seam = edge * exp2(-abs(across) * 42.65200);
        float slip = tanh(across * 14.06133) * envelope;
        rock += slip * 0.16498 - seam * 0.20060;
        ore += seam * 0.46259;
        thermal += seam * 0.57171;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.07358, -0.95833, -0.27601);
    float alignment = dot(p, center);
    if (alignment <= 0.80583) return;
    float weight = smoothstep(0.80583, 0.98, alignment);
    const float3 east = float3(0.96626, 0.00000, 0.25759);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.67232, -0.74026);
        float2 offset = local - float2(-0.30001, 0.26166);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29181;
        float edge = 1.0 - smoothstep(0.27550, 0.92706, abs(along));
        float envelope = edge * exp2(-across * across * 24.72380);
        float seam = edge * exp2(-abs(across) * 30.26886);
        float slip = tanh(across * 17.23520) * envelope;
        rock += slip * 0.14156 - seam * 0.11004;
        ore += seam * 0.34465;
        thermal += seam * 0.32273;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.99938, -0.03523);
        float2 offset = local - float2(0.26450, 0.36706);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32157;
        float edge = 1.0 - smoothstep(0.18457, 0.74951, abs(along));
        float envelope = edge * exp2(-across * across * 10.28641);
        float shoal = smoothstep(0.20079, 0.69357, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.19088;
        ore += shore * 0.34497;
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
    Field field = sampleField(p, 9.86695);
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
