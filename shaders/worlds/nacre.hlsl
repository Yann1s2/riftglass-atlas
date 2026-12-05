// Nacre | Pelagic geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28526, 0.95833, -0.01487);
    float alignment = dot(p, center);
    if (alignment <= 0.86395) return;
    float weight = smoothstep(0.86395, 0.98, alignment);
    const float3 east = float3(0.05206, 0.00000, 0.99864);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.18571, 0.98260);
        float2 offset = local - float2(-0.10361, -0.34519);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44177;
        float radius = length(float2(along * 1.07218, across)) * 2.98137;
        float rim = exp2(-abs(radius - 0.86458) * 29.46722);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.58717);
        rock += cone * 0.49196 - core * core * 0.40787;
        ore -= cone * 0.44631;
        thermal += core * core * 0.61229 + rim * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.84287, 0.53811);
        float2 offset = local - float2(0.40199, 0.46579);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34697;
        float edge = 1.0 - smoothstep(0.15875, 0.88190, abs(along));
        float envelope = edge * exp2(-across * across * 18.50353);
        float bend = sin(along * 7.54327 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.54042);
        rock += spine * 0.22921;
        ore += spine * 0.26407;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.33092, -0.94366);
        float2 offset = local - float2(-0.15097, -0.26848);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44101;
        float edge = 1.0 - smoothstep(0.25634, 0.91233, abs(along));
        float envelope = edge * exp2(-across * across * 11.81200);
        float level = saturate(envelope + field.warp * 0.20420);
        float steps = 4.11518;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19607;
        ore += (level - bench) * 1.25351;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.34430, 0.87500, 0.34034);
    float alignment = dot(p, center);
    if (alignment <= 0.78545) return;
    float weight = smoothstep(0.78545, 0.98, alignment);
    const float3 east = float3(-0.70300, 0.00000, -0.71119);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.55036, 0.83493);
        float2 offset = local - float2(-0.19218, 0.47079);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63341;
        float edge = 1.0 - smoothstep(0.20883, 0.92288, abs(along));
        float envelope = edge * exp2(-across * across * 19.95131);
        float level = saturate(envelope + field.warp * 0.33646);
        float steps = 4.44587;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18960;
        ore += (level - bench) * 0.98715;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.72568, 0.68803);
        float2 offset = local - float2(-0.40437, 0.16806);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60086;
        float edge = 1.0 - smoothstep(0.13357, 0.70191, abs(along));
        float envelope = edge * exp2(-across * across * 8.19055);
        float level = saturate(envelope + field.warp * 0.23395);
        float steps = 3.93810;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22468;
        ore += (level - bench) * 1.51252;
        thermal -= bench * 0.04;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.81997, -0.57240);
        float2 offset = local - float2(-0.32367, -0.21292);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55416;
        float edge = 1.0 - smoothstep(0.16275, 0.86967, abs(along));
        float envelope = edge * exp2(-across * across * 18.87991);
        float bend = sin(along * 5.73608 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.62110);
        rock += spine * 0.29144;
        ore += spine * 0.29742;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.07693, 0.79167, -0.60609);
    float alignment = dot(p, center);
    if (alignment <= 0.76865) return;
    float weight = smoothstep(0.76865, 0.98, alignment);
    const float3 east = float3(0.99204, 0.00000, 0.12592);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.76262, -0.64685);
        float2 offset = local - float2(-0.33298, -0.12949);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53875;
        float edge = 1.0 - smoothstep(0.27509, 0.78968, abs(along));
        float envelope = edge * exp2(-across * across * 14.37825);
        float bend = sin(along * 3.37015 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.47428);
        rock += spine * 0.27808;
        ore += spine * 0.13867;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.88095, -0.47322);
        float2 offset = local - float2(0.12304, -0.28922);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60176;
        float edge = 1.0 - smoothstep(0.23696, 0.93240, abs(along));
        float envelope = edge * exp2(-across * across * 14.65639);
        float shoal = smoothstep(0.18004, 0.62016, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14012;
        ore += shore * 0.69435;
        thermal -= shoal * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.85410, -0.52011);
        float2 offset = local - float2(-0.33289, -0.12977);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39517;
        float radius = length(float2(along * 0.85900, across)) * 3.05683;
        float rim = exp2(-abs(radius - 0.61703) * 20.34253);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.73822);
        rock += cone * 0.38058 - core * core * 0.21046;
        ore -= cone * 0.41042;
        thermal += core * core * 0.87869 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.66208, -0.74944);
        float2 offset = local - float2(0.01140, -0.08277);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22666;
        float radius = length(float2(along * 1.08664, across)) * 3.29061;
        float rim = exp2(-abs(radius - 0.64061) * 29.84960);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.24736);
        rock += cone * 0.47784 - core * core * 0.33339;
        ore -= cone * 0.39028;
        thermal += core * core * 0.46486 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.40398, 0.70833, 0.57885);
    float alignment = dot(p, center);
    if (alignment <= 0.81982) return;
    float weight = smoothstep(0.81982, 0.98, alignment);
    const float3 east = float3(-0.82004, 0.00000, 0.57230);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.49914, 0.86652);
        float2 offset = local - float2(0.41457, 0.45659);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46868;
        float radius = length(float2(along * 1.06328, across)) * 2.69946;
        float rim = exp2(-abs(radius - 0.84207) * 20.06228);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.60482);
        rock += cone * 0.46647 - core * core * 0.23635;
        ore -= cone * 0.22608;
        thermal += core * core * 0.85735 + rim * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.12992, 0.99152);
        float2 offset = local - float2(0.01872, 0.23304);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32861;
        float edge = 1.0 - smoothstep(0.20003, 0.77160, abs(along));
        float envelope = edge * exp2(-across * across * 11.79970);
        float shoal = smoothstep(0.22086, 0.85580, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08354;
        ore += shore * 0.56806;
        thermal -= shoal * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.39205, -0.91994);
        float2 offset = local - float2(-0.29966, 0.08117);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08627;
        float edge = 1.0 - smoothstep(0.13654, 0.88227, abs(along));
        float envelope = edge * exp2(-across * across * 10.94104);
        float bend = sin(along * 4.03838 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.63881);
        rock += spine * 0.33066;
        ore += spine * 0.22263;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.76613, 0.62500, -0.14975);
    float alignment = dot(p, center);
    if (alignment <= 0.77415) return;
    float weight = smoothstep(0.77415, 0.98, alignment);
    const float3 east = float3(0.19183, 0.00000, -0.98143);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.93812, 0.34632);
        float2 offset = local - float2(-0.09827, -0.00346);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21312;
        float edge = 1.0 - smoothstep(0.19917, 0.64488, abs(along));
        float envelope = edge * exp2(-across * across * 9.26596);
        float bend = sin(along * 4.78944 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.10337);
        rock += spine * 0.21361;
        ore += spine * 0.29279;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.02745, 0.99962);
        float2 offset = local - float2(-0.41725, -0.03298);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46031;
        float edge = 1.0 - smoothstep(0.16521, 0.78291, abs(along));
        float envelope = edge * exp2(-across * across * 20.92699);
        float level = saturate(envelope + field.warp * 0.18578);
        float steps = 6.77901;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23873;
        ore += (level - bench) * 1.86426;
        thermal -= bench * 0.04;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.09943, 0.99504);
        float2 offset = local - float2(0.06618, 0.44393);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46125;
        float edge = 1.0 - smoothstep(0.24059, 0.84624, abs(along));
        float envelope = edge * exp2(-across * across * 10.64405);
        float bend = sin(along * 7.76335 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.82721);
        rock += spine * 0.34938;
        ore += spine * 0.12858;
        thermal += spine * 0.08;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.99241, -0.12299);
        float2 offset = local - float2(0.02794, 0.38651);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13417;
        float edge = 1.0 - smoothstep(0.26486, 0.71261, abs(along));
        float envelope = edge * exp2(-across * across * 13.78847);
        float level = saturate(envelope + field.warp * 0.31029);
        float steps = 5.98344;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33057;
        ore += (level - bench) * 1.82509;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.72418, 0.54167, -0.42681);
    float alignment = dot(p, center);
    if (alignment <= 0.79955) return;
    float weight = smoothstep(0.79955, 0.98, alignment);
    const float3 east = float3(0.50774, 0.00000, 0.86151);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.96243, 0.27153);
        float2 offset = local - float2(0.29321, 0.14373);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60440;
        float radius = length(float2(along * 1.07378, across)) * 1.54017;
        float rim = exp2(-abs(radius - 0.70191) * 25.69033);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.50764);
        rock += cone * 0.57686 - core * core * 0.28879;
        ore -= cone * 0.26283;
        thermal += core * core * 0.90573 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.41938, -0.90781);
        float2 offset = local - float2(0.22598, 0.43555);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18394;
        float radius = length(float2(along * 0.86601, across)) * 3.73207;
        float rim = exp2(-abs(radius - 0.70300) * 10.80763);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.11834);
        rock += cone * 0.56778 - core * core * 0.30594;
        ore -= cone * 0.25597;
        thermal += core * core * 0.48561 + rim * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.33486, -0.94227);
        float2 offset = local - float2(-0.10284, -0.14731);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30708;
        float edge = 1.0 - smoothstep(0.15413, 0.95363, abs(along));
        float envelope = edge * exp2(-across * across * 18.89735);
        float level = saturate(envelope + field.warp * 0.24771);
        float steps = 6.80887;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28171;
        ore += (level - bench) * 2.30734;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.18375, 0.45833, 0.86958);
    float alignment = dot(p, center);
    if (alignment <= 0.79366) return;
    float weight = smoothstep(0.79366, 0.98, alignment);
    const float3 east = float3(-0.97839, 0.00000, -0.20674);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.98951, -0.14448);
        float2 offset = local - float2(-0.21282, 0.36060);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32889;
        float radius = length(float2(along * 1.16618, across)) * 1.88924;
        float rim = exp2(-abs(radius - 0.89127) * 14.51718);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.16439);
        rock += cone * 0.38373 - core * core * 0.30038;
        ore -= cone * 0.16961;
        thermal += core * core * 0.81383 + rim * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.71905, 0.69496);
        float2 offset = local - float2(-0.15699, 0.29357);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37698;
        float edge = 1.0 - smoothstep(0.27081, 0.80432, abs(along));
        float envelope = edge * exp2(-across * across * 11.86153);
        float bend = sin(along * 6.86468 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.05104);
        rock += spine * 0.18965;
        ore += spine * 0.29470;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.52592, 0.37500, -0.76340);
    float alignment = dot(p, center);
    if (alignment <= 0.76141) return;
    float weight = smoothstep(0.76141, 0.98, alignment);
    const float3 east = float3(0.82350, 0.00000, -0.56732);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.44173, 0.89715);
        float2 offset = local - float2(-0.38019, -0.17340);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39673;
        float edge = 1.0 - smoothstep(0.15186, 1.02489, abs(along));
        float envelope = edge * exp2(-across * across * 25.53677);
        float level = saturate(envelope + field.warp * 0.22613);
        float steps = 8.66702;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22094;
        ore += (level - bench) * 2.29351;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.70025, 0.71390);
        float2 offset = local - float2(-0.44482, 0.37552);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29818;
        float edge = 1.0 - smoothstep(0.16099, 0.95759, abs(along));
        float envelope = edge * exp2(-across * across * 24.93855);
        float level = saturate(envelope + field.warp * 0.36394);
        float steps = 4.89005;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14914;
        ore += (level - bench) * 1.75759;
        thermal -= bench * 0.04;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.60289, -0.79782);
        float2 offset = local - float2(0.23435, -0.05463);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26715;
        float edge = 1.0 - smoothstep(0.23834, 0.95532, abs(along));
        float envelope = edge * exp2(-across * across * 23.88844);
        float bend = sin(along * 3.83932 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.68628);
        rock += spine * 0.17919;
        ore += spine * 0.20294;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.84950, 0.29167, 0.43964);
    float alignment = dot(p, center);
    if (alignment <= 0.80212) return;
    float weight = smoothstep(0.80212, 0.98, alignment);
    const float3 east = float3(-0.45962, 0.00000, 0.88811);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.99787, -0.06521);
        float2 offset = local - float2(0.46501, -0.24172);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21257;
        float edge = 1.0 - smoothstep(0.23246, 0.69231, abs(along));
        float envelope = edge * exp2(-across * across * 25.21575);
        float bend = sin(along * 5.41918 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.65125);
        rock += spine * 0.24776;
        ore += spine * 0.29189;
        thermal += spine * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.36947, 0.92924);
        float2 offset = local - float2(-0.07155, -0.36092);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18992;
        float radius = length(float2(along * 0.96719, across)) * 2.07903;
        float rim = exp2(-abs(radius - 0.84636) * 20.86291);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.38760);
        rock += cone * 0.58302 - core * core * 0.23916;
        ore -= cone * 0.32044;
        thermal += core * core * 0.55633 + rim * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.94301, 0.33276);
        float2 offset = local - float2(0.26074, 0.06841);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37974;
        float edge = 1.0 - smoothstep(0.21904, 0.74968, abs(along));
        float envelope = edge * exp2(-across * across * 13.03651);
        float shoal = smoothstep(0.25689, 0.79186, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15300;
        ore += shore * 0.67459;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.62083, -0.78394);
        float2 offset = local - float2(0.32652, 0.23232);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62627;
        float edge = 1.0 - smoothstep(0.20620, 0.85431, abs(along));
        float envelope = edge * exp2(-across * across * 26.37858);
        float shoal = smoothstep(0.24901, 0.82516, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.10443;
        ore += shore * 0.50825;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.93734, 0.20833, 0.27929);
    float alignment = dot(p, center);
    if (alignment <= 0.83756) return;
    float weight = smoothstep(0.83756, 0.98, alignment);
    const float3 east = float3(-0.28555, 0.00000, -0.95836);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.93309, 0.35965);
        float2 offset = local - float2(-0.22992, -0.28895);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51960;
        float edge = 1.0 - smoothstep(0.22380, 0.85991, abs(along));
        float envelope = edge * exp2(-across * across * 22.42548);
        float shoal = smoothstep(0.28363, 0.77280, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.16871;
        ore += shore * 0.59074;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.99799, -0.06333);
        float2 offset = local - float2(-0.27534, -0.40802);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42089;
        float edge = 1.0 - smoothstep(0.21187, 0.63387, abs(along));
        float envelope = edge * exp2(-across * across * 26.06116);
        float level = saturate(envelope + field.warp * 0.19078);
        float steps = 4.79634;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20446;
        ore += (level - bench) * 1.59903;
        thermal -= bench * 0.04;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.01518, -0.99988);
        float2 offset = local - float2(-0.25254, 0.30146);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56320;
        float edge = 1.0 - smoothstep(0.25083, 0.77290, abs(along));
        float envelope = edge * exp2(-across * across * 24.04700);
        float shoal = smoothstep(0.20479, 0.74841, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09501;
        ore += shore * 0.66082;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.62680, 0.77918);
        float2 offset = local - float2(0.04493, 0.44324);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46148;
        float edge = 1.0 - smoothstep(0.15416, 0.65146, abs(along));
        float envelope = edge * exp2(-across * across * 8.13588);
        float shoal = smoothstep(0.32834, 0.71554, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21215;
        ore += shore * 0.34545;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.52164, 0.12500, -0.84396);
    float alignment = dot(p, center);
    if (alignment <= 0.86790) return;
    float weight = smoothstep(0.86790, 0.98, alignment);
    const float3 east = float3(0.85063, 0.00000, 0.52576);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.25094, -0.96800);
        float2 offset = local - float2(-0.08435, 0.18258);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27047;
        float edge = 1.0 - smoothstep(0.15794, 0.74926, abs(along));
        float envelope = edge * exp2(-across * across * 19.34506);
        float bend = sin(along * 6.84377 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.25093);
        rock += spine * 0.31348;
        ore += spine * 0.26309;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.47649, 0.87918);
        float2 offset = local - float2(0.27654, 0.11334);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36612;
        float edge = 1.0 - smoothstep(0.16460, 0.78780, abs(along));
        float envelope = edge * exp2(-across * across * 10.06881);
        float level = saturate(envelope + field.warp * 0.23943);
        float steps = 8.97858;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27288;
        ore += (level - bench) * 1.79770;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.18596, 0.04167, 0.98167);
    float alignment = dot(p, center);
    if (alignment <= 0.82132) return;
    float weight = smoothstep(0.82132, 0.98, alignment);
    const float3 east = float3(-0.98253, 0.00000, 0.18613);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.57183, 0.82037);
        float2 offset = local - float2(-0.14464, -0.17301);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38438;
        float edge = 1.0 - smoothstep(0.19979, 0.89887, abs(along));
        float envelope = edge * exp2(-across * across * 16.66289);
        float shoal = smoothstep(0.18484, 0.82810, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25117;
        ore += shore * 0.65397;
        thermal -= shoal * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.09760, -0.99523);
        float2 offset = local - float2(-0.29093, 0.39577);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08095;
        float radius = length(float2(along * 0.94519, across)) * 2.77071;
        float rim = exp2(-abs(radius - 0.75019) * 16.35878);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.11037);
        rock += cone * 0.47837 - core * core * 0.28111;
        ore -= cone * 0.27673;
        thermal += core * core * 0.90968 + rim * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.08555, 0.99633);
        float2 offset = local - float2(-0.30405, 0.00399);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55174;
        float edge = 1.0 - smoothstep(0.25757, 0.64638, abs(along));
        float envelope = edge * exp2(-across * across * 20.31221);
        float level = saturate(envelope + field.warp * 0.22249);
        float steps = 4.87369;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20173;
        ore += (level - bench) * 1.28227;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.90296, -0.04167, -0.42770);
    float alignment = dot(p, center);
    if (alignment <= 0.80641) return;
    float weight = smoothstep(0.80641, 0.98, alignment);
    const float3 east = float3(0.42807, 0.00000, -0.90375);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.03550, 0.99937);
        float2 offset = local - float2(-0.00615, -0.02121);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58601;
        float edge = 1.0 - smoothstep(0.21854, 0.94301, abs(along));
        float envelope = edge * exp2(-across * across * 28.55196);
        float level = saturate(envelope + field.warp * 0.25534);
        float steps = 6.08892;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31191;
        ore += (level - bench) * 1.74824;
        thermal -= bench * 0.04;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.51372, 0.85796);
        float2 offset = local - float2(0.21402, 0.13786);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16691;
        float radius = length(float2(along * 1.21148, across)) * 2.88953;
        float rim = exp2(-abs(radius - 0.59487) * 22.94500);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.36312);
        rock += cone * 0.57060 - core * core * 0.40945;
        ore -= cone * 0.27790;
        thermal += core * core * 0.68234 + rim * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.30984, 0.95079);
        float2 offset = local - float2(-0.46576, 0.01887);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27576;
        float edge = 1.0 - smoothstep(0.24073, 0.67565, abs(along));
        float envelope = edge * exp2(-across * across * 27.58010);
        float level = saturate(envelope + field.warp * 0.27040);
        float steps = 3.69431;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23705;
        ore += (level - bench) * 2.11248;
        thermal -= bench * 0.04;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.99774, -0.06726);
        float2 offset = local - float2(-0.44933, 0.29165);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31850;
        float edge = 1.0 - smoothstep(0.18427, 0.75857, abs(along));
        float envelope = edge * exp2(-across * across * 25.17101);
        float shoal = smoothstep(0.20290, 0.78599, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08733;
        ore += shore * 0.37463;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.95170, -0.12500, -0.28043);
    float alignment = dot(p, center);
    if (alignment <= 0.85213) return;
    float weight = smoothstep(0.85213, 0.98, alignment);
    const float3 east = float3(0.28265, 0.00000, 0.95922);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.18351, -0.98302);
        float2 offset = local - float2(0.16473, -0.06024);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39456;
        float edge = 1.0 - smoothstep(0.23250, 1.02603, abs(along));
        float envelope = edge * exp2(-across * across * 25.91176);
        float level = saturate(envelope + field.warp * 0.30365);
        float steps = 4.62267;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30696;
        ore += (level - bench) * 0.90054;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.99040, -0.13820);
        float2 offset = local - float2(0.38789, -0.09600);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19392;
        float edge = 1.0 - smoothstep(0.12260, 0.72529, abs(along));
        float envelope = edge * exp2(-across * across * 22.42853);
        float bend = sin(along * 3.56672 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.85329);
        rock += spine * 0.18451;
        ore += spine * 0.18201;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.50549, -0.20833, 0.83730);
    float alignment = dot(p, center);
    if (alignment <= 0.77678) return;
    float weight = smoothstep(0.77678, 0.98, alignment);
    const float3 east = float3(-0.85609, 0.00000, -0.51683);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.74107, 0.67143);
        float2 offset = local - float2(-0.38177, -0.06200);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62838;
        float edge = 1.0 - smoothstep(0.25123, 0.77974, abs(along));
        float envelope = edge * exp2(-across * across * 8.19321);
        float bend = sin(along * 7.16098 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.77500);
        rock += spine * 0.13948;
        ore += spine * 0.27547;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.34555, -0.93840);
        float2 offset = local - float2(-0.13851, 0.22063);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28140;
        float edge = 1.0 - smoothstep(0.20918, 0.96789, abs(along));
        float envelope = edge * exp2(-across * across * 9.44589);
        float bend = sin(along * 6.13268 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.44044);
        rock += spine * 0.23322;
        ore += spine * 0.25054;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.99990, 0.01398);
        float2 offset = local - float2(-0.26857, 0.05387);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45460;
        float edge = 1.0 - smoothstep(0.25448, 0.79485, abs(along));
        float envelope = edge * exp2(-across * across * 23.62619);
        float level = saturate(envelope + field.warp * 0.29112);
        float steps = 6.97992;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31224;
        ore += (level - bench) * 1.64474;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.46481, 0.88541);
        float2 offset = local - float2(-0.47242, -0.41271);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45225;
        float edge = 1.0 - smoothstep(0.19144, 0.66875, abs(along));
        float envelope = edge * exp2(-across * across * 8.01800);
        float level = saturate(envelope + field.warp * 0.35287);
        float steps = 3.39070;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17603;
        ore += (level - bench) * 1.71145;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.10978, -0.29167, -0.95020);
    float alignment = dot(p, center);
    if (alignment <= 0.79564) return;
    float weight = smoothstep(0.79564, 0.98, alignment);
    const float3 east = float3(0.99339, 0.00000, -0.11477);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.56178, -0.82729);
        float2 offset = local - float2(0.30313, -0.20355);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28807;
        float edge = 1.0 - smoothstep(0.26082, 0.64510, abs(along));
        float envelope = edge * exp2(-across * across * 14.35006);
        float bend = sin(along * 5.82815 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.60449);
        rock += spine * 0.21166;
        ore += spine * 0.15285;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.50455, 0.86338);
        float2 offset = local - float2(-0.24414, -0.03410);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41005;
        float edge = 1.0 - smoothstep(0.18099, 0.91918, abs(along));
        float envelope = edge * exp2(-across * across * 24.03610);
        float bend = sin(along * 4.02803 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.39651);
        rock += spine * 0.25279;
        ore += spine * 0.23002;
        thermal += spine * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.62439, 0.78112);
        float2 offset = local - float2(-0.03942, 0.43420);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22640;
        float radius = length(float2(along * 0.80526, across)) * 1.75017;
        float rim = exp2(-abs(radius - 0.74745) * 27.59107);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.64663);
        rock += cone * 0.46522 - core * core * 0.34355;
        ore -= cone * 0.44149;
        thermal += core * core * 0.41369 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.73213, -0.37500, 0.56864);
    float alignment = dot(p, center);
    if (alignment <= 0.85330) return;
    float weight = smoothstep(0.85330, 0.98, alignment);
    const float3 east = float3(-0.61341, 0.00000, 0.78977);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.74678, -0.66507);
        float2 offset = local - float2(0.21099, -0.32763);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43704;
        float radius = length(float2(along * 1.27747, across)) * 1.79033;
        float rim = exp2(-abs(radius - 0.65673) * 17.55100);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.49717);
        rock += cone * 0.49691 - core * core * 0.20505;
        ore -= cone * 0.32725;
        thermal += core * core * 0.78161 + rim * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.62471, -0.78086);
        float2 offset = local - float2(-0.15860, -0.39376);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43527;
        float edge = 1.0 - smoothstep(0.18455, 0.88714, abs(along));
        float envelope = edge * exp2(-across * across * 13.30376);
        float level = saturate(envelope + field.warp * 0.21031);
        float steps = 3.01760;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.25309;
        ore += (level - bench) * 1.77555;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88724, -0.45833, -0.05235);
    float alignment = dot(p, center);
    if (alignment <= 0.83934) return;
    float weight = smoothstep(0.83934, 0.98, alignment);
    const float3 east = float3(0.05890, 0.00000, -0.99826);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.67862, -0.73449);
        float2 offset = local - float2(0.01439, -0.04635);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58911;
        float radius = length(float2(along * 1.29281, across)) * 2.69785;
        float rim = exp2(-abs(radius - 0.64301) * 10.96557);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.52701);
        rock += cone * 0.41269 - core * core * 0.38596;
        ore -= cone * 0.20388;
        thermal += core * core * 0.61600 + rim * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.03403, -0.99942);
        float2 offset = local - float2(-0.41092, 0.43187);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30282;
        float edge = 1.0 - smoothstep(0.18750, 0.66863, abs(along));
        float envelope = edge * exp2(-across * across * 9.66403);
        float bend = sin(along * 7.50625 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.77847);
        rock += spine * 0.23336;
        ore += spine * 0.29104;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.54210, -0.54167, -0.64244);
    float alignment = dot(p, center);
    if (alignment <= 0.86693) return;
    float weight = smoothstep(0.86693, 0.98, alignment);
    const float3 east = float3(0.76427, 0.00000, 0.64490);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.47338, -0.88086);
        float2 offset = local - float2(0.33248, -0.37259);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30883;
        float edge = 1.0 - smoothstep(0.28046, 1.01351, abs(along));
        float envelope = edge * exp2(-across * across * 10.08236);
        float level = saturate(envelope + field.warp * 0.15302);
        float steps = 4.81936;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32497;
        ore += (level - bench) * 1.27574;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.63846, 0.76965);
        float2 offset = local - float2(-0.28010, 0.25546);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47773;
        float edge = 1.0 - smoothstep(0.22522, 0.84463, abs(along));
        float envelope = edge * exp2(-across * across * 12.97803);
        float shoal = smoothstep(0.27025, 0.89265, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17284;
        ore += shore * 0.65363;
        thermal -= shoal * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.70735, 0.70686);
        float2 offset = local - float2(0.33201, 0.06942);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18678;
        float edge = 1.0 - smoothstep(0.28831, 0.94616, abs(along));
        float envelope = edge * exp2(-across * across * 10.33592);
        float bend = sin(along * 4.96563 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.91029);
        rock += spine * 0.26644;
        ore += spine * 0.20421;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.02013, -0.62500, 0.78037);
    float alignment = dot(p, center);
    if (alignment <= 0.76248) return;
    float weight = smoothstep(0.76248, 0.98, alignment);
    const float3 east = float3(-0.99967, 0.00000, -0.02579);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.73015, -0.68328);
        float2 offset = local - float2(0.01116, 0.05795);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53298;
        float radius = length(float2(along * 1.21532, across)) * 2.29219;
        float rim = exp2(-abs(radius - 0.63746) * 14.62910);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.07238);
        rock += cone * 0.40074 - core * core * 0.20944;
        ore -= cone * 0.15589;
        thermal += core * core * 0.63391 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.83089, -0.55644);
        float2 offset = local - float2(-0.13685, -0.44226);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24120;
        float radius = length(float2(along * 1.18006, across)) * 2.78014;
        float rim = exp2(-abs(radius - 0.67999) * 9.32278);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.46945);
        rock += cone * 0.52648 - core * core * 0.26247;
        ore -= cone * 0.38975;
        thermal += core * core * 0.86006 + rim * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.88464, 0.46627);
        float2 offset = local - float2(-0.34166, -0.33725);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11746;
        float edge = 1.0 - smoothstep(0.17630, 0.77414, abs(along));
        float envelope = edge * exp2(-across * across * 22.69197);
        float level = saturate(envelope + field.warp * 0.25339);
        float steps = 7.07581;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22632;
        ore += (level - bench) * 1.97479;
        thermal -= bench * 0.04;
    }
    // Fold episode 4
    {
        float2 axis = float2(-0.84813, -0.52979);
        float2 offset = local - float2(-0.22328, -0.40034);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22251;
        float edge = 1.0 - smoothstep(0.27625, 0.81141, abs(along));
        float envelope = edge * exp2(-across * across * 12.68362);
        float bend = sin(along * 4.00786 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.66214);
        rock += spine * 0.20595;
        ore += spine * 0.17116;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.49386, -0.70833, -0.50435);
    float alignment = dot(p, center);
    if (alignment <= 0.86531) return;
    float weight = smoothstep(0.86531, 0.98, alignment);
    const float3 east = float3(0.71450, 0.00000, -0.69964);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.67358, -0.73911);
        float2 offset = local - float2(0.32950, 0.33644);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29570;
        float radius = length(float2(along * 0.90913, across)) * 1.68780;
        float rim = exp2(-abs(radius - 0.80295) * 16.31984);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.80271);
        rock += cone * 0.36324 - core * core * 0.20159;
        ore -= cone * 0.28726;
        thermal += core * core * 0.70121 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.21133, -0.97742);
        float2 offset = local - float2(-0.21032, -0.40184);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39871;
        float radius = length(float2(along * 1.00590, across)) * 3.76966;
        float rim = exp2(-abs(radius - 0.84417) * 14.20404);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.31380);
        rock += cone * 0.30170 - core * core * 0.33482;
        ore -= cone * 0.31622;
        thermal += core * core * 0.52970 + rim * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.67020, -0.74218);
        float2 offset = local - float2(-0.15726, -0.15208);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17385;
        float edge = 1.0 - smoothstep(0.18183, 0.98929, abs(along));
        float envelope = edge * exp2(-across * across * 28.19382);
        float level = saturate(envelope + field.warp * 0.29892);
        float steps = 6.71953;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19704;
        ore += (level - bench) * 1.62474;
        thermal -= bench * 0.04;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.04908, 0.99879);
        float2 offset = local - float2(0.08290, 0.09350);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51143;
        float edge = 1.0 - smoothstep(0.28765, 0.64554, abs(along));
        float envelope = edge * exp2(-across * across * 21.62381);
        float shoal = smoothstep(0.28060, 0.62984, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.22642;
        ore += shore * 0.57005;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60448, -0.79167, 0.08872);
    float alignment = dot(p, center);
    if (alignment <= 0.85158) return;
    float weight = smoothstep(0.85158, 0.98, alignment);
    const float3 east = float3(-0.14522, 0.00000, 0.98940);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.93964, -0.34216);
        float2 offset = local - float2(-0.06195, 0.47414);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14084;
        float edge = 1.0 - smoothstep(0.23916, 0.66539, abs(along));
        float envelope = edge * exp2(-across * across * 26.08048);
        float shoal = smoothstep(0.19490, 0.63687, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.23269;
        ore += shore * 0.41545;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.28579, -0.95829);
        float2 offset = local - float2(0.36225, 0.12642);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09261;
        float edge = 1.0 - smoothstep(0.19426, 0.98052, abs(along));
        float envelope = edge * exp2(-across * across * 8.22479);
        float level = saturate(envelope + field.warp * 0.33652);
        float steps = 7.92598;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23205;
        ore += (level - bench) * 1.87252;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.93991, -0.34142);
        float2 offset = local - float2(-0.20497, 0.04570);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28226;
        float edge = 1.0 - smoothstep(0.20165, 0.81253, abs(along));
        float envelope = edge * exp2(-across * across * 12.64102);
        float level = saturate(envelope + field.warp * 0.36067);
        float steps = 5.02488;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17148;
        ore += (level - bench) * 1.98922;
        thermal -= bench * 0.04;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.90386, 0.42782);
        float2 offset = local - float2(-0.08022, -0.23063);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37914;
        float edge = 1.0 - smoothstep(0.26420, 0.98969, abs(along));
        float envelope = edge * exp2(-across * across * 26.93587);
        float shoal = smoothstep(0.26249, 0.79474, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13677;
        ore += shore * 0.51626;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.37770, -0.87500, 0.30285);
    float alignment = dot(p, center);
    if (alignment <= 0.76609) return;
    float weight = smoothstep(0.76609, 0.98, alignment);
    const float3 east = float3(-0.62556, 0.00000, -0.78017);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.87375, 0.48637);
        float2 offset = local - float2(0.34486, -0.17300);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26318;
        float radius = length(float2(along * 0.92440, across)) * 3.70437;
        float rim = exp2(-abs(radius - 0.79364) * 30.50938);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.83086);
        rock += cone * 0.38421 - core * core * 0.36386;
        ore -= cone * 0.33437;
        thermal += core * core * 0.82557 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.03349, 0.99944);
        float2 offset = local - float2(-0.30313, -0.22150);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12156;
        float radius = length(float2(along * 0.85404, across)) * 3.78332;
        float rim = exp2(-abs(radius - 0.59965) * 30.60243);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.46394);
        rock += cone * 0.35442 - core * core * 0.22506;
        ore -= cone * 0.19897;
        thermal += core * core * 0.47446 + rim * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.55061, 0.83477);
        float2 offset = local - float2(-0.13899, -0.23334);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41218;
        float edge = 1.0 - smoothstep(0.15057, 0.70167, abs(along));
        float envelope = edge * exp2(-across * across * 20.59085);
        float bend = sin(along * 7.10539 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.43633);
        rock += spine * 0.17689;
        ore += spine * 0.30671;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.07588, -0.95833, -0.27539);
    float alignment = dot(p, center);
    if (alignment <= 0.85955) return;
    float weight = smoothstep(0.85955, 0.98, alignment);
    const float3 east = float3(0.96408, 0.00000, 0.26562);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.31212, -0.95004);
        float2 offset = local - float2(0.31985, -0.40319);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53269;
        float edge = 1.0 - smoothstep(0.27294, 0.72274, abs(along));
        float envelope = edge * exp2(-across * across * 28.45623);
        float shoal = smoothstep(0.21734, 0.82213, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18452;
        ore += shore * 0.63323;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.52092, 0.85361);
        float2 offset = local - float2(-0.15017, -0.44075);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26376;
        float edge = 1.0 - smoothstep(0.16811, 0.68194, abs(along));
        float envelope = edge * exp2(-across * across * 11.15752);
        float level = saturate(envelope + field.warp * 0.28025);
        float steps = 7.79593;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21232;
        ore += (level - bench) * 1.87337;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.04880, 0.99881);
        float2 offset = local - float2(0.44662, -0.10773);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27145;
        float edge = 1.0 - smoothstep(0.28214, 0.93731, abs(along));
        float envelope = edge * exp2(-across * across * 12.72667);
        float level = saturate(envelope + field.warp * 0.24335);
        float steps = 3.24111;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18380;
        ore += (level - bench) * 1.13927;
        thermal -= bench * 0.04;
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
    Field field = sampleField(p, 9.08723);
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
