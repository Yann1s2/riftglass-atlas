// Cauter | Volcanic geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28559, 0.95833, -0.00595);
    float alignment = dot(p, center);
    if (alignment <= 0.84334) return;
    float weight = smoothstep(0.84334, 0.98, alignment);
    const float3 east = float3(0.02081, 0.00000, 0.99978);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.98001, 0.19897);
        float2 offset = local - float2(-0.31363, -0.34782);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64387;
        float radius = length(float2(along * 1.18368, across)) * 3.08688;
        float rim = exp2(-abs(radius - 0.87745) * 28.73309);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.49696);
        rock += cone * 0.37540 - core * core * 0.24849;
        ore -= cone * 0.43863;
        thermal += core * core * 0.51055 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.99557, 0.09399);
        float2 offset = local - float2(0.44860, 0.00892);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35090;
        float radius = length(float2(along * 1.06262, across)) * 1.95771;
        float rim = exp2(-abs(radius - 0.91486) * 18.54533);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16827 - core * 0.31914;
        ore += rim * 0.24409 + core * field.grain * 0.08;
        thermal -= core * 0.08247;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.99537, -0.09617);
        float2 offset = local - float2(-0.26076, -0.03480);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14951;
        float radius = length(float2(along * 1.08798, across)) * 3.53260;
        float rim = exp2(-abs(radius - 0.80723) * 13.59752);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.65308);
        rock += cone * 0.57945 - core * core * 0.27853;
        ore -= cone * 0.37203;
        thermal += core * core * 0.89499 + rim * 0.08;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.77101, 0.63682);
        float2 offset = local - float2(0.15498, -0.42044);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12473;
        float edge = 1.0 - smoothstep(0.23967, 0.63170, abs(along));
        float envelope = edge * exp2(-across * across * 24.89069);
        float seam = edge * exp2(-abs(across) * 57.56322);
        float slip = tanh(across * 11.56645) * envelope;
        rock += slip * 0.13492 - seam * 0.08323;
        ore += seam * 0.39259;
        thermal += seam * 0.67476;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.37537, 0.87500, 0.30573);
    float alignment = dot(p, center);
    if (alignment <= 0.84108) return;
    float weight = smoothstep(0.84108, 0.98, alignment);
    const float3 east = float3(-0.63151, 0.00000, -0.77536);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.84156, -0.54016);
        float2 offset = local - float2(0.31572, -0.31781);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53848;
        float radius = length(float2(along * 0.80852, across)) * 1.90212;
        float rim = exp2(-abs(radius - 0.66485) * 28.90583);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16150 - core * 0.20075;
        ore += rim * 0.20747 + core * field.grain * 0.08;
        thermal -= core * 0.06973;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.55424, -0.83236);
        float2 offset = local - float2(-0.05241, -0.04538);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36516;
        float edge = 1.0 - smoothstep(0.22037, 0.86983, abs(along));
        float envelope = edge * exp2(-across * across * 7.26819);
        float seam = edge * exp2(-abs(across) * 59.86398);
        float slip = tanh(across * 12.44170) * envelope;
        rock += slip * 0.15579 - seam * 0.16873;
        ore += seam * 0.45941;
        thermal += seam * 0.54388;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.99637, -0.08513);
        float2 offset = local - float2(-0.42810, 0.26528);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34277;
        float radius = length(float2(along * 0.86770, across)) * 2.65763;
        float rim = exp2(-abs(radius - 0.57914) * 19.94746);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07794 - core * 0.15942;
        ore += rim * 0.23180 + core * field.grain * 0.08;
        thermal -= core * 0.03764;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.10155, 0.79167, -0.60245);
    float alignment = dot(p, center);
    if (alignment <= 0.82887) return;
    float weight = smoothstep(0.82887, 0.98, alignment);
    const float3 east = float3(0.98609, 0.00000, 0.16621);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.98808, -0.15393);
        float2 offset = local - float2(0.05210, 0.13180);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37292;
        float radius = length(float2(along * 0.90811, across)) * 3.20069;
        float rim = exp2(-abs(radius - 0.62725) * 23.26077);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07162 - core * 0.17294;
        ore += rim * 0.12788 + core * field.grain * 0.08;
        thermal -= core * 0.11943;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.72963, 0.68384);
        float2 offset = local - float2(0.09998, 0.39268);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14375;
        float radius = length(float2(along * 1.00831, across)) * 2.15802;
        float rim = exp2(-abs(radius - 0.82034) * 29.23718);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.75487);
        rock += cone * 0.54221 - core * core * 0.23147;
        ore -= cone * 0.35575;
        thermal += core * core * 0.69461 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.47803, 0.70833, 0.51938);
    float alignment = dot(p, center);
    if (alignment <= 0.83384) return;
    float weight = smoothstep(0.83384, 0.98, alignment);
    const float3 east = float3(-0.73579, 0.00000, 0.67721);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.06778, 0.99770);
        float2 offset = local - float2(-0.45685, 0.05254);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28231;
        float radius = length(float2(along * 0.89372, across)) * 1.70223;
        float rim = exp2(-abs(radius - 0.69198) * 25.17990);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.77088);
        rock += cone * 0.34578 - core * core * 0.22941;
        ore -= cone * 0.13417;
        thermal += core * core * 0.73064 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.95800, 0.28675);
        float2 offset = local - float2(0.44304, 0.39457);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11456;
        float radius = length(float2(along * 1.04711, across)) * 1.74365;
        float rim = exp2(-abs(radius - 0.76270) * 23.84465);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.82436);
        rock += cone * 0.44042 - core * core * 0.32179;
        ore -= cone * 0.20130;
        thermal += core * core * 0.81146 + rim * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.86376, 0.50391);
        float2 offset = local - float2(-0.22997, 0.16490);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58955;
        float radius = length(float2(along * 1.16215, across)) * 3.92666;
        float rim = exp2(-abs(radius - 0.69100) * 15.54629);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.13793 - core * 0.21974;
        ore += rim * 0.21393 + core * field.grain * 0.08;
        thermal -= core * 0.03254;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.75353, 0.62500, -0.20390);
    float alignment = dot(p, center);
    if (alignment <= 0.85051) return;
    float weight = smoothstep(0.85051, 0.98, alignment);
    const float3 east = float3(0.26120, 0.00000, -0.96529);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.31804, -0.94808);
        float2 offset = local - float2(0.07479, -0.17515);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27255;
        float edge = 1.0 - smoothstep(0.22249, 0.66052, abs(along));
        float envelope = edge * exp2(-across * across * 11.30335);
        float seam = edge * exp2(-abs(across) * 33.15331);
        float slip = tanh(across * 11.35944) * envelope;
        rock += slip * 0.15619 - seam * 0.08504;
        ore += seam * 0.39523;
        thermal += seam * 0.47802;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.91605, -0.40107);
        float2 offset = local - float2(-0.31213, -0.05302);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56188;
        float radius = length(float2(along * 1.28821, across)) * 1.51280;
        float rim = exp2(-abs(radius - 0.69985) * 18.15827);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11066 - core * 0.19225;
        ore += rim * 0.33926 + core * field.grain * 0.08;
        thermal -= core * 0.11408;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.72228, 0.54167, -0.43001);
    float alignment = dot(p, center);
    if (alignment <= 0.86901) return;
    float weight = smoothstep(0.86901, 0.98, alignment);
    const float3 east = float3(0.51156, 0.00000, 0.85925);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.86852, -0.49565);
        float2 offset = local - float2(0.45881, -0.15417);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17262;
        float radius = length(float2(along * 0.97554, across)) * 3.54848;
        float rim = exp2(-abs(radius - 0.75102) * 27.94387);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.86358);
        rock += cone * 0.50221 - core * core * 0.36933;
        ore -= cone * 0.28969;
        thermal += core * core * 0.59718 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.98090, -0.19454);
        float2 offset = local - float2(0.40909, 0.15348);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64315;
        float edge = 1.0 - smoothstep(0.13571, 0.77607, abs(along));
        float envelope = edge * exp2(-across * across * 28.97254);
        float seam = edge * exp2(-abs(across) * 20.53240);
        float slip = tanh(across * 19.75962) * envelope;
        rock += slip * 0.10622 - seam * 0.08872;
        ore += seam * 0.42276;
        thermal += seam * 0.53932;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.90376, 0.42803);
        float2 offset = local - float2(0.47502, -0.06995);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27429;
        float radius = length(float2(along * 1.12231, across)) * 2.57407;
        float rim = exp2(-abs(radius - 0.75267) * 26.47049);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.10429);
        rock += cone * 0.47348 - core * core * 0.29885;
        ore -= cone * 0.16527;
        thermal += core * core * 0.53452 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.02375, 0.99972);
        float2 offset = local - float2(0.23827, 0.40057);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51178;
        float radius = length(float2(along * 0.81838, across)) * 1.76011;
        float rim = exp2(-abs(radius - 0.71662) * 17.73519);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.48873);
        rock += cone * 0.57414 - core * core * 0.20451;
        ore -= cone * 0.22634;
        thermal += core * core * 0.65519 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.20702, 0.45833, 0.86433);
    float alignment = dot(p, center);
    if (alignment <= 0.81073) return;
    float weight = smoothstep(0.81073, 0.98, alignment);
    const float3 east = float3(-0.97250, 0.00000, -0.23292);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.97052, 0.24100);
        float2 offset = local - float2(0.26080, 0.02783);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60010;
        float radius = length(float2(along * 0.93537, across)) * 1.98130;
        float rim = exp2(-abs(radius - 0.56325) * 19.64129);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12120 - core * 0.18963;
        ore += rim * 0.23357 + core * field.grain * 0.08;
        thermal -= core * 0.09060;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.33709, -0.94147);
        float2 offset = local - float2(0.02422, -0.06961);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62486;
        float edge = 1.0 - smoothstep(0.19270, 0.94758, abs(along));
        float envelope = edge * exp2(-across * across * 27.28589);
        float seam = edge * exp2(-abs(across) * 25.17701);
        float slip = tanh(across * 8.20767) * envelope;
        rock += slip * 0.14375 - seam * 0.10330;
        ore += seam * 0.48301;
        thermal += seam * 0.31067;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.51557, 0.37500, -0.77043);
    float alignment = dot(p, center);
    if (alignment <= 0.87762) return;
    float weight = smoothstep(0.87762, 0.98, alignment);
    const float3 east = float3(0.83108, 0.00000, -0.55616);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.32130, 0.94698);
        float2 offset = local - float2(-0.35706, -0.14491);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57280;
        float radius = length(float2(along * 1.26786, across)) * 2.73472;
        float rim = exp2(-abs(radius - 0.62487) * 23.23511);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11443 - core * 0.27347;
        ore += rim * 0.20688 + core * field.grain * 0.08;
        thermal -= core * 0.15056;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.36434, 0.93127);
        float2 offset = local - float2(-0.01636, 0.37205);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53781;
        float radius = length(float2(along * 0.87441, across)) * 3.66845;
        float rim = exp2(-abs(radius - 0.70170) * 19.76231);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.53294);
        rock += cone * 0.35559 - core * core * 0.19939;
        ore -= cone * 0.12878;
        thermal += core * core * 0.83031 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.39506, 0.91866);
        float2 offset = local - float2(0.04701, 0.29248);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64310;
        float radius = length(float2(along * 0.81403, across)) * 3.72056;
        float rim = exp2(-abs(radius - 0.72494) * 15.33469);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.63341);
        rock += cone * 0.30614 - core * core * 0.20253;
        ore -= cone * 0.32864;
        thermal += core * core * 0.66787 + rim * 0.08;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.12099, 0.99265);
        float2 offset = local - float2(0.41357, -0.27979);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45157;
        float edge = 1.0 - smoothstep(0.24610, 0.86231, abs(along));
        float envelope = edge * exp2(-across * across * 13.01824);
        float seam = edge * exp2(-abs(across) * 57.89359);
        float slip = tanh(across * 10.84559) * envelope;
        rock += slip * 0.17483 - seam * 0.14518;
        ore += seam * 0.25745;
        thermal += seam * 0.61391;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.93258, 0.29167, 0.21268);
    float alignment = dot(p, center);
    if (alignment <= 0.85790) return;
    float weight = smoothstep(0.85790, 0.98, alignment);
    const float3 east = float3(-0.22235, 0.00000, 0.97497);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.32737, -0.94490);
        float2 offset = local - float2(0.03209, -0.31041);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49286;
        float radius = length(float2(along * 1.02909, across)) * 2.62574;
        float rim = exp2(-abs(radius - 0.55833) * 17.19646);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.39260);
        rock += cone * 0.37423 - core * core * 0.25569;
        ore -= cone * 0.15896;
        thermal += core * core * 0.65744 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.25406, -0.96719);
        float2 offset = local - float2(-0.18383, 0.46685);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18350;
        float edge = 1.0 - smoothstep(0.12773, 0.67766, abs(along));
        float envelope = edge * exp2(-across * across * 10.16339);
        float seam = edge * exp2(-abs(across) * 32.27936);
        float slip = tanh(across * 19.43205) * envelope;
        rock += slip * 0.16601 - seam * 0.14407;
        ore += seam * 0.43035;
        thermal += seam * 0.58431;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.93934, 0.20833, 0.27246);
    float alignment = dot(p, center);
    if (alignment <= 0.86676) return;
    float weight = smoothstep(0.86676, 0.98, alignment);
    const float3 east = float3(-0.27857, 0.00000, -0.96042);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.44459, 0.89573);
        float2 offset = local - float2(-0.32116, 0.19955);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55827;
        float edge = 1.0 - smoothstep(0.18318, 0.94832, abs(along));
        float envelope = edge * exp2(-across * across * 22.84675);
        float seam = edge * exp2(-abs(across) * 55.01207);
        float slip = tanh(across * 20.45470) * envelope;
        rock += slip * 0.16827 - seam * 0.20035;
        ore += seam * 0.35872;
        thermal += seam * 0.34809;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.84586, 0.53340);
        float2 offset = local - float2(-0.46473, -0.24810);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23089;
        float radius = length(float2(along * 1.03959, across)) * 1.67484;
        float rim = exp2(-abs(radius - 0.61512) * 30.48210);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.13101 - core * 0.30343;
        ore += rim * 0.14264 + core * field.grain * 0.08;
        thermal -= core * 0.10579;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.44560, 0.12500, -0.88646);
    float alignment = dot(p, center);
    if (alignment <= 0.80329) return;
    float weight = smoothstep(0.80329, 0.98, alignment);
    const float3 east = float3(0.89347, 0.00000, 0.44912);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.95357, 0.30116);
        float2 offset = local - float2(-0.41018, -0.46126);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47932;
        float edge = 1.0 - smoothstep(0.14904, 0.68954, abs(along));
        float envelope = edge * exp2(-across * across * 18.29532);
        float seam = edge * exp2(-abs(across) * 40.47880);
        float slip = tanh(across * 13.73298) * envelope;
        rock += slip * 0.07050 - seam * 0.20803;
        ore += seam * 0.30727;
        thermal += seam * 0.26222;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.89761, 0.44078);
        float2 offset = local - float2(-0.13659, -0.45187);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14576;
        float radius = length(float2(along * 0.95877, across)) * 3.85641;
        float rim = exp2(-abs(radius - 0.58484) * 22.15295);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.85854);
        rock += cone * 0.47351 - core * core * 0.25036;
        ore -= cone * 0.26235;
        thermal += core * core * 0.61839 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.40276, 0.04167, 0.91435);
    float alignment = dot(p, center);
    if (alignment <= 0.76426) return;
    float weight = smoothstep(0.76426, 0.98, alignment);
    const float3 east = float3(-0.91515, 0.00000, 0.40311);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.10316, -0.99466);
        float2 offset = local - float2(-0.28401, 0.42396);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37591;
        float radius = length(float2(along * 0.82549, across)) * 2.82745;
        float rim = exp2(-abs(radius - 0.88861) * 25.50859);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.12660);
        rock += cone * 0.35264 - core * core * 0.31106;
        ore -= cone * 0.32569;
        thermal += core * core * 0.84987 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.63443, -0.77298);
        float2 offset = local - float2(0.13595, 0.30459);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64625;
        float radius = length(float2(along * 1.25710, across)) * 2.79923;
        float rim = exp2(-abs(radius - 0.79870) * 13.40813);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.49717);
        rock += cone * 0.31151 - core * core * 0.33661;
        ore -= cone * 0.21172;
        thermal += core * core * 0.60534 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.62429, -0.78119);
        float2 offset = local - float2(-0.38413, -0.25070);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33771;
        float radius = length(float2(along * 0.86235, across)) * 4.00620;
        float rim = exp2(-abs(radius - 0.80980) * 19.34084);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.56291);
        rock += cone * 0.29713 - core * core * 0.24448;
        ore -= cone * 0.11600;
        thermal += core * core * 0.62412 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(-0.21555, -0.97649);
        float2 offset = local - float2(-0.24773, 0.02881);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12452;
        float radius = length(float2(along * 1.28492, across)) * 2.47179;
        float rim = exp2(-abs(radius - 0.62780) * 27.85891);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.97593);
        rock += cone * 0.55859 - core * core * 0.36626;
        ore -= cone * 0.29867;
        thermal += core * core * 0.84931 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.82041, -0.04167, -0.57026);
    float alignment = dot(p, center);
    if (alignment <= 0.83385) return;
    float weight = smoothstep(0.83385, 0.98, alignment);
    const float3 east = float3(0.57076, 0.00000, -0.82112);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.58609, 0.81024);
        float2 offset = local - float2(-0.00642, -0.03435);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43245;
        float radius = length(float2(along * 1.05176, across)) * 2.46628;
        float rim = exp2(-abs(radius - 0.78126) * 12.90721);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.84035);
        rock += cone * 0.33763 - core * core * 0.30902;
        ore -= cone * 0.33607;
        thermal += core * core * 0.84053 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.93836, -0.34566);
        float2 offset = local - float2(-0.05690, -0.30369);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36986;
        float radius = length(float2(along * 1.00054, across)) * 1.95859;
        float rim = exp2(-abs(radius - 0.77506) * 11.30521);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.79217);
        rock += cone * 0.38830 - core * core * 0.34971;
        ore -= cone * 0.22420;
        thermal += core * core * 0.49384 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.97380, -0.12500, -0.18996);
    float alignment = dot(p, center);
    if (alignment <= 0.77937) return;
    float weight = smoothstep(0.77937, 0.98, alignment);
    const float3 east = float3(0.19146, 0.00000, 0.98150);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.78006, -0.62570);
        float2 offset = local - float2(0.13334, -0.32048);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44008;
        float radius = length(float2(along * 1.01406, across)) * 3.05934;
        float rim = exp2(-abs(radius - 0.81477) * 20.67236);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15842 - core * 0.25992;
        ore += rim * 0.29455 + core * field.grain * 0.08;
        thermal -= core * 0.03410;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.99983, 0.01828);
        float2 offset = local - float2(0.04755, 0.22093);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20545;
        float radius = length(float2(along * 0.80005, across)) * 3.26674;
        float rim = exp2(-abs(radius - 0.58188) * 20.47546);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.38114);
        rock += cone * 0.45169 - core * core * 0.24990;
        ore -= cone * 0.43912;
        thermal += core * core * 0.58431 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.49670, -0.20833, 0.84255);
    float alignment = dot(p, center);
    if (alignment <= 0.87317) return;
    float weight = smoothstep(0.87317, 0.98, alignment);
    const float3 east = float3(-0.86145, 0.00000, -0.50785);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.58272, 0.81267);
        float2 offset = local - float2(0.47013, 0.46762);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55738;
        float radius = length(float2(along * 0.87184, across)) * 4.12578;
        float rim = exp2(-abs(radius - 0.69793) * 14.14048);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.92607);
        rock += cone * 0.42823 - core * core * 0.37763;
        ore -= cone * 0.15377;
        thermal += core * core * 0.85338 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.20875, 0.97797);
        float2 offset = local - float2(-0.44874, -0.06239);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59410;
        float radius = length(float2(along * 0.90184, across)) * 3.71938;
        float rim = exp2(-abs(radius - 0.60537) * 12.64403);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.53634);
        rock += cone * 0.39158 - core * core * 0.28602;
        ore -= cone * 0.42608;
        thermal += core * core * 0.73551 + rim * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.99999, 0.00388);
        float2 offset = local - float2(0.22025, 0.27038);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16944;
        float edge = 1.0 - smoothstep(0.28379, 0.68315, abs(along));
        float envelope = edge * exp2(-across * across * 11.08661);
        float seam = edge * exp2(-abs(across) * 19.81093);
        float slip = tanh(across * 17.28515) * envelope;
        rock += slip * 0.18503 - seam * 0.14276;
        ore += seam * 0.39336;
        thermal += seam * 0.63762;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.19062, -0.29167, -0.93733);
    float alignment = dot(p, center);
    if (alignment <= 0.76474) return;
    float weight = smoothstep(0.76474, 0.98, alignment);
    const float3 east = float3(0.97994, 0.00000, -0.19929);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.61742, -0.78663);
        float2 offset = local - float2(0.09332, -0.14377);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45613;
        float radius = length(float2(along * 0.92641, across)) * 3.18761;
        float rim = exp2(-abs(radius - 0.72586) * 25.33783);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.24312);
        rock += cone * 0.43286 - core * core * 0.18245;
        ore -= cone * 0.25860;
        thermal += core * core * 0.54452 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.99295, -0.11853);
        float2 offset = local - float2(0.06395, -0.14999);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28448;
        float edge = 1.0 - smoothstep(0.12706, 0.83330, abs(along));
        float envelope = edge * exp2(-across * across * 17.17914);
        float seam = edge * exp2(-abs(across) * 35.78071);
        float slip = tanh(across * 17.51602) * envelope;
        rock += slip * 0.16849 - seam * 0.16719;
        ore += seam * 0.25686;
        thermal += seam * 0.54804;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.64442, -0.37500, 0.66640);
    float alignment = dot(p, center);
    if (alignment <= 0.78701) return;
    float weight = smoothstep(0.78701, 0.98, alignment);
    const float3 east = float3(-0.71886, 0.00000, 0.69515);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.48405, -0.87504);
        float2 offset = local - float2(0.12112, -0.14319);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08230;
        float radius = length(float2(along * 1.13775, across)) * 1.99421;
        float rim = exp2(-abs(radius - 0.56810) * 8.25330);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14366 - core * 0.17395;
        ore += rim * 0.21951 + core * field.grain * 0.08;
        thermal -= core * 0.05269;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.98190, 0.18942);
        float2 offset = local - float2(-0.29742, -0.26074);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47751;
        float radius = length(float2(along * 1.15655, across)) * 3.75039;
        float rim = exp2(-abs(radius - 0.79970) * 22.27269);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.76262);
        rock += cone * 0.47969 - core * core * 0.29427;
        ore -= cone * 0.12929;
        thermal += core * core * 0.46537 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.64677, -0.76268);
        float2 offset = local - float2(-0.07902, -0.21503);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55445;
        float radius = length(float2(along * 0.91883, across)) * 2.63617;
        float rim = exp2(-abs(radius - 0.67703) * 12.80580);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.09770);
        rock += cone * 0.44658 - core * core * 0.38501;
        ore -= cone * 0.29069;
        thermal += core * core * 0.76941 + rim * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.97002, -0.24301);
        float2 offset = local - float2(0.41965, 0.10443);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59539;
        float radius = length(float2(along * 1.24737, across)) * 3.36745;
        float rim = exp2(-abs(radius - 0.82383) * 9.57202);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16045 - core * 0.21411;
        ore += rim * 0.33347 + core * field.grain * 0.08;
        thermal -= core * 0.09604;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88743, -0.45833, 0.04902);
    float alignment = dot(p, center);
    if (alignment <= 0.83096) return;
    float weight = smoothstep(0.83096, 0.98, alignment);
    const float3 east = float3(-0.05515, 0.00000, -0.99848);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.46706, -0.88423);
        float2 offset = local - float2(-0.01123, 0.10239);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23369;
        float radius = length(float2(along * 1.12253, across)) * 1.63217;
        float rim = exp2(-abs(radius - 0.70201) * 10.57218);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.81742);
        rock += cone * 0.41469 - core * core * 0.37613;
        ore -= cone * 0.25562;
        thermal += core * core * 0.84583 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.75373, -0.65718);
        float2 offset = local - float2(-0.05249, 0.37963);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09401;
        float edge = 1.0 - smoothstep(0.22373, 0.65812, abs(along));
        float envelope = edge * exp2(-across * across * 23.73444);
        float seam = edge * exp2(-abs(across) * 21.87268);
        float slip = tanh(across * 11.69641) * envelope;
        rock += slip * 0.09008 - seam * 0.10221;
        ore += seam * 0.25715;
        thermal += seam * 0.29107;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.21340, 0.97697);
        float2 offset = local - float2(0.16534, -0.03231);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22350;
        float radius = length(float2(along * 0.93157, across)) * 2.01793;
        float rim = exp2(-abs(radius - 0.91813) * 8.59475);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.49107);
        rock += cone * 0.29050 - core * core * 0.31990;
        ore -= cone * 0.12692;
        thermal += core * core * 0.76295 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(-0.98847, 0.15143);
        float2 offset = local - float2(0.40464, -0.13593);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57825;
        float radius = length(float2(along * 0.93555, across)) * 2.37177;
        float rim = exp2(-abs(radius - 0.60425) * 20.83198);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.67747);
        rock += cone * 0.52353 - core * core * 0.21667;
        ore -= cone * 0.40707;
        thermal += core * core * 0.56314 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.54188, -0.54167, -0.64262);
    float alignment = dot(p, center);
    if (alignment <= 0.78218) return;
    float weight = smoothstep(0.78218, 0.98, alignment);
    const float3 east = float3(0.76449, 0.00000, 0.64464);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.50204, -0.86484);
        float2 offset = local - float2(0.22275, -0.42457);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22435;
        float radius = length(float2(along * 0.87967, across)) * 3.26675;
        float rim = exp2(-abs(radius - 0.70907) * 14.03406);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.32039);
        rock += cone * 0.41608 - core * core * 0.39662;
        ore -= cone * 0.42753;
        thermal += core * core * 0.56242 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.18369, 0.98298);
        float2 offset = local - float2(-0.25095, 0.02660);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29588;
        float radius = length(float2(along * 0.90321, across)) * 2.40758;
        float rim = exp2(-abs(radius - 0.67538) * 29.72482);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.51046);
        rock += cone * 0.40771 - core * core * 0.38824;
        ore -= cone * 0.17598;
        thermal += core * core * 0.79709 + rim * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.62646, 0.77946);
        float2 offset = local - float2(-0.03548, 0.29414);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43470;
        float edge = 1.0 - smoothstep(0.26032, 0.85680, abs(along));
        float envelope = edge * exp2(-across * across * 15.25945);
        float seam = edge * exp2(-abs(across) * 36.20243);
        float slip = tanh(across * 10.71120) * envelope;
        rock += slip * 0.07393 - seam * 0.14771;
        ore += seam * 0.53001;
        thermal += seam * 0.71395;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.11111, -0.62500, 0.77268);
    float alignment = dot(p, center);
    if (alignment <= 0.81806) return;
    float weight = smoothstep(0.81806, 0.98, alignment);
    const float3 east = float3(-0.98982, 0.00000, -0.14233);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.90472, -0.42601);
        float2 offset = local - float2(-0.18647, -0.15730);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53170;
        float radius = length(float2(along * 1.27862, across)) * 1.75962;
        float rim = exp2(-abs(radius - 0.84206) * 27.56634);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.56400);
        rock += cone * 0.35175 - core * core * 0.23075;
        ore -= cone * 0.44842;
        thermal += core * core * 0.84132 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.98510, -0.17199);
        float2 offset = local - float2(0.12226, -0.47006);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56781;
        float radius = length(float2(along * 0.84475, across)) * 2.84581;
        float rim = exp2(-abs(radius - 0.59002) * 14.58707);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.72250);
        rock += cone * 0.41765 - core * core * 0.25248;
        ore -= cone * 0.12974;
        thermal += core * core * 0.59596 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.47743, -0.70833, -0.51992);
    float alignment = dot(p, center);
    if (alignment <= 0.77205) return;
    float weight = smoothstep(0.77205, 0.98, alignment);
    const float3 east = float3(0.73656, 0.00000, -0.67637);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.62875, 0.77761);
        float2 offset = local - float2(-0.15297, -0.40492);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40203;
        float radius = length(float2(along * 1.10010, across)) * 1.75170;
        float rim = exp2(-abs(radius - 0.84152) * 17.86642);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.16976);
        rock += cone * 0.35689 - core * core * 0.24198;
        ore -= cone * 0.13611;
        thermal += core * core * 0.71986 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.11159, 0.99375);
        float2 offset = local - float2(-0.01489, 0.35869);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27905;
        float edge = 1.0 - smoothstep(0.28052, 0.67360, abs(along));
        float envelope = edge * exp2(-across * across * 17.69195);
        float seam = edge * exp2(-abs(across) * 35.38928);
        float slip = tanh(across * 13.98196) * envelope;
        rock += slip * 0.11901 - seam * 0.17545;
        ore += seam * 0.25769;
        thermal += seam * 0.34526;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60788, -0.79167, 0.06116);
    float alignment = dot(p, center);
    if (alignment <= 0.81987) return;
    float weight = smoothstep(0.81987, 0.98, alignment);
    const float3 east = float3(-0.10011, 0.00000, 0.99498);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.45895, 0.88846);
        float2 offset = local - float2(0.17106, 0.43530);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18927;
        float radius = length(float2(along * 0.95292, across)) * 4.12203;
        float rim = exp2(-abs(radius - 0.80016) * 16.73173);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.90886);
        rock += cone * 0.44494 - core * core * 0.18231;
        ore -= cone * 0.24995;
        thermal += core * core * 0.63967 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.82786, 0.56094);
        float2 offset = local - float2(-0.00647, 0.11613);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42566;
        float edge = 1.0 - smoothstep(0.14148, 1.04809, abs(along));
        float envelope = edge * exp2(-across * across * 10.81592);
        float seam = edge * exp2(-abs(across) * 36.67171);
        float slip = tanh(across * 19.49644) * envelope;
        rock += slip * 0.06578 - seam * 0.20725;
        ore += seam * 0.27405;
        thermal += seam * 0.55147;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.97912, 0.20326);
        float2 offset = local - float2(-0.36947, -0.13522);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40182;
        float edge = 1.0 - smoothstep(0.27959, 0.64256, abs(along));
        float envelope = edge * exp2(-across * across * 18.81889);
        float seam = edge * exp2(-abs(across) * 27.07599);
        float slip = tanh(across * 11.19016) * envelope;
        rock += slip * 0.12185 - seam * 0.08934;
        ore += seam * 0.47940;
        thermal += seam * 0.63038;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.42783, -0.90386);
        float2 offset = local - float2(-0.01263, 0.04602);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45190;
        float radius = length(float2(along * 1.16932, across)) * 1.61107;
        float rim = exp2(-abs(radius - 0.57108) * 19.70318);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.40375);
        rock += cone * 0.41033 - core * core * 0.40284;
        ore -= cone * 0.14797;
        thermal += core * core * 0.76737 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39307, -0.87500, 0.28261);
    float alignment = dot(p, center);
    if (alignment <= 0.79295) return;
    float weight = smoothstep(0.79295, 0.98, alignment);
    const float3 east = float3(-0.58376, 0.00000, -0.81193);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.70904, 0.70516);
        float2 offset = local - float2(0.26165, 0.23656);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24533;
        float radius = length(float2(along * 1.08272, across)) * 2.75140;
        float rim = exp2(-abs(radius - 0.76701) * 24.80965);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.83747);
        rock += cone * 0.56521 - core * core * 0.20799;
        ore -= cone * 0.23861;
        thermal += core * core * 0.70997 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.99813, 0.06105);
        float2 offset = local - float2(-0.34244, -0.36717);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41326;
        float radius = length(float2(along * 1.23026, across)) * 4.06684;
        float rim = exp2(-abs(radius - 0.64971) * 27.87227);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18217 - core * 0.32947;
        ore += rim * 0.30139 + core * field.grain * 0.08;
        thermal -= core * 0.08130;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.03890, -0.95833, -0.28299);
    float alignment = dot(p, center);
    if (alignment <= 0.78399) return;
    float weight = smoothstep(0.78399, 0.98, alignment);
    const float3 east = float3(0.99068, 0.00000, 0.13618);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.85429, 0.51980);
        float2 offset = local - float2(-0.47858, 0.40614);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31738;
        float radius = length(float2(along * 1.23456, across)) * 2.89327;
        float rim = exp2(-abs(radius - 0.71731) * 26.11143);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.49432);
        rock += cone * 0.46609 - core * core * 0.22331;
        ore -= cone * 0.12798;
        thermal += core * core * 0.74676 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.83283, -0.55353);
        float2 offset = local - float2(-0.16473, 0.05576);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50072;
        float edge = 1.0 - smoothstep(0.13064, 0.72733, abs(along));
        float envelope = edge * exp2(-across * across * 27.49220);
        float seam = edge * exp2(-abs(across) * 50.53803);
        float slip = tanh(across * 10.51648) * envelope;
        rock += slip * 0.13453 - seam * 0.13845;
        ore += seam * 0.36089;
        thermal += seam * 0.53975;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.00929, -0.99996);
        float2 offset = local - float2(0.20131, 0.26940);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57376;
        float radius = length(float2(along * 1.19992, across)) * 2.93117;
        float rim = exp2(-abs(radius - 0.71532) * 25.15559);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.30892);
        rock += cone * 0.28867 - core * core * 0.38507;
        ore -= cone * 0.19292;
        thermal += core * core * 0.43733 + rim * 0.08;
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
    Field field = sampleField(p, 24.42893);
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
