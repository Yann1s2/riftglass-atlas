// Oolite | Karst geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28452, 0.95833, 0.02536);
    float alignment = dot(p, center);
    if (alignment <= 0.82605) return;
    float weight = smoothstep(0.82605, 0.98, alignment);
    const float3 east = float3(-0.08879, 0.00000, 0.99605);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.93483, 0.35509);
        float2 offset = local - float2(0.40749, 0.31468);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18702;
        float edge = 1.0 - smoothstep(0.28076, 0.83806, abs(along));
        float envelope = edge * exp2(-across * across * 21.87049);
        float shoal = smoothstep(0.30216, 0.75624, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12879;
        ore += shore * 0.64071;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.97633, -0.21627);
        float2 offset = local - float2(0.21761, -0.36278);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12541;
        float radius = length(float2(along * 0.95521, across)) * 2.41513;
        float rim = exp2(-abs(radius - 0.73540) * 29.40541);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.31698, 0.53411, core);
        rock -= lip * 0.36391;
        ore += (core - lip) * 0.37935;
        thermal += rim * 0.09169;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.95425, -0.29900);
        float2 offset = local - float2(0.47213, 0.40917);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39975;
        float radius = length(float2(along * 0.93395, across)) * 2.08344;
        float rim = exp2(-abs(radius - 0.70226) * 26.60414);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.25065, 0.64865, core);
        rock -= lip * 0.28927;
        ore += (core - lip) * 0.49298;
        thermal += rim * 0.07483;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.33497, 0.87500, 0.34953);
    float alignment = dot(p, center);
    if (alignment <= 0.77173) return;
    float weight = smoothstep(0.77173, 0.98, alignment);
    const float3 east = float3(-0.72199, 0.00000, -0.69190);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.69306, 0.72088);
        float2 offset = local - float2(0.17203, -0.08673);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37817;
        float edge = 1.0 - smoothstep(0.18303, 0.88492, abs(along));
        float envelope = edge * exp2(-across * across * 14.43489);
        float shoal = smoothstep(0.28939, 0.76639, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08711;
        ore += shore * 0.35942;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.99812, 0.06126);
        float2 offset = local - float2(0.20456, 0.14500);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09465;
        float edge = 1.0 - smoothstep(0.14765, 0.88086, abs(along));
        float envelope = edge * exp2(-across * across * 8.36404);
        float level = saturate(envelope + field.warp * 0.21396);
        float steps = 3.30029;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28996;
        ore += (level - bench) * 1.70784;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.08526, 0.79167, -0.60497);
    float alignment = dot(p, center);
    if (alignment <= 0.78675) return;
    float weight = smoothstep(0.78675, 0.98, alignment);
    const float3 east = float3(0.99021, 0.00000, 0.13956);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.77164, 0.63606);
        float2 offset = local - float2(-0.33784, 0.44635);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22431;
        float radius = length(float2(along * 0.85059, across)) * 3.88435;
        float rim = exp2(-abs(radius - 0.84021) * 22.16880);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30709, 0.51083, core);
        rock -= lip * 0.18674;
        ore += (core - lip) * 0.38340;
        thermal += rim * 0.21817;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.78697, -0.61699);
        float2 offset = local - float2(-0.31789, -0.28960);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46499;
        float edge = 1.0 - smoothstep(0.15902, 0.65932, abs(along));
        float envelope = edge * exp2(-across * across * 7.66112);
        float level = saturate(envelope + field.warp * 0.22936);
        float steps = 4.84834;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32130;
        ore += (level - bench) * 1.94362;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.71722, 0.69685);
        float2 offset = local - float2(0.27289, -0.19304);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23233;
        float edge = 1.0 - smoothstep(0.21897, 0.79403, abs(along));
        float envelope = edge * exp2(-across * across * 18.31465);
        float level = saturate(envelope + field.warp * 0.20029);
        float steps = 3.86409;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19955;
        ore += (level - bench) * 1.50898;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.36802, 0.70833, 0.60235);
    float alignment = dot(p, center);
    if (alignment <= 0.82428) return;
    float weight = smoothstep(0.82428, 0.98, alignment);
    const float3 east = float3(-0.85334, 0.00000, 0.52136);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.99266, 0.12092);
        float2 offset = local - float2(-0.02738, 0.09602);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33315;
        float edge = 1.0 - smoothstep(0.14025, 1.00279, abs(along));
        float envelope = edge * exp2(-across * across * 20.21244);
        float shoal = smoothstep(0.27704, 0.69463, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14843;
        ore += shore * 0.44514;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.47575, 0.87958);
        float2 offset = local - float2(0.32106, -0.15553);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31276;
        float edge = 1.0 - smoothstep(0.24767, 1.02295, abs(along));
        float envelope = edge * exp2(-across * across * 7.83572);
        float level = saturate(envelope + field.warp * 0.32631);
        float steps = 7.02931;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16329;
        ore += (level - bench) * 1.60183;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.53240, 0.84649);
        float2 offset = local - float2(0.23654, 0.27310);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58430;
        float radius = length(float2(along * 0.92279, across)) * 3.97198;
        float rim = exp2(-abs(radius - 0.74339) * 26.17608);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.28952, 0.65327, core);
        rock -= lip * 0.22413;
        ore += (core - lip) * 0.46524;
        thermal += rim * 0.14605;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77870, 0.62500, -0.05481);
    float alignment = dot(p, center);
    if (alignment <= 0.81418) return;
    float weight = smoothstep(0.81418, 0.98, alignment);
    const float3 east = float3(0.07021, 0.00000, -0.99753);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.99400, -0.10937);
        float2 offset = local - float2(0.46709, -0.41677);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41409;
        float edge = 1.0 - smoothstep(0.15857, 0.87348, abs(along));
        float envelope = edge * exp2(-across * across * 24.94336);
        float level = saturate(envelope + field.warp * 0.32612);
        float steps = 3.17032;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32859;
        ore += (level - bench) * 1.10378;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.77106, -0.63676);
        float2 offset = local - float2(0.31528, -0.26812);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33115;
        float edge = 1.0 - smoothstep(0.27650, 0.83030, abs(along));
        float envelope = edge * exp2(-across * across * 19.54012);
        float level = saturate(envelope + field.warp * 0.14517);
        float steps = 7.90560;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24372;
        ore += (level - bench) * 1.50338;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.19964, -0.97987);
        float2 offset = local - float2(-0.20768, -0.30188);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57477;
        float radius = length(float2(along * 1.01680, across)) * 3.19136;
        float rim = exp2(-abs(radius - 0.86170) * 29.47993);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.15439, 0.50144, core);
        rock -= lip * 0.29698;
        ore += (core - lip) * 0.43363;
        thermal += rim * 0.18516;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.73263, -0.68062);
        float2 offset = local - float2(-0.05581, -0.27880);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21419;
        float edge = 1.0 - smoothstep(0.12410, 0.87130, abs(along));
        float envelope = edge * exp2(-across * across * 23.24534);
        float shoal = smoothstep(0.28628, 0.83361, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17057;
        ore += shore * 0.58648;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.67846, 0.54167, -0.49627);
    float alignment = dot(p, center);
    if (alignment <= 0.84312) return;
    float weight = smoothstep(0.84312, 0.98, alignment);
    const float3 east = float3(0.59038, 0.00000, 0.80712);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.07952, 0.99683);
        float2 offset = local - float2(0.29510, 0.32457);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25101;
        float edge = 1.0 - smoothstep(0.13288, 0.73739, abs(along));
        float envelope = edge * exp2(-across * across * 28.21206);
        float level = saturate(envelope + field.warp * 0.30540);
        float steps = 5.18102;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24654;
        ore += (level - bench) * 1.44512;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.17939, -0.98378);
        float2 offset = local - float2(-0.44917, -0.01632);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61142;
        float edge = 1.0 - smoothstep(0.14762, 0.91311, abs(along));
        float envelope = edge * exp2(-across * across * 17.50661);
        float shoal = smoothstep(0.24626, 0.63118, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09616;
        ore += shore * 0.65915;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.19964, 0.45833, 0.86607);
    float alignment = dot(p, center);
    if (alignment <= 0.76755) return;
    float weight = smoothstep(0.76755, 0.98, alignment);
    const float3 east = float3(-0.97445, 0.00000, -0.22462);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.92320, -0.38432);
        float2 offset = local - float2(0.27048, -0.20541);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38499;
        float edge = 1.0 - smoothstep(0.26483, 0.65427, abs(along));
        float envelope = edge * exp2(-across * across * 10.74750);
        float level = saturate(envelope + field.warp * 0.32272);
        float steps = 6.36182;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30480;
        ore += (level - bench) * 1.71073;
        thermal -= bench * 0.04;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.66872, -0.74352);
        float2 offset = local - float2(0.13913, -0.33871);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56998;
        float radius = length(float2(along * 1.04345, across)) * 3.19120;
        float rim = exp2(-abs(radius - 0.66223) * 28.09342);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32895, 0.54574, core);
        rock -= lip * 0.33992;
        ore += (core - lip) * 0.46468;
        thermal += rim * 0.11278;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.34138, 0.37500, -0.86188);
    float alignment = dot(p, center);
    if (alignment <= 0.77468) return;
    float weight = smoothstep(0.77468, 0.98, alignment);
    const float3 east = float3(0.92973, 0.00000, -0.36825);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.97968, -0.20058);
        float2 offset = local - float2(-0.15152, -0.01402);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40448;
        float radius = length(float2(along * 0.86581, across)) * 3.42330;
        float rim = exp2(-abs(radius - 0.64240) * 23.46005);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.27319, 0.63795, core);
        rock -= lip * 0.17729;
        ore += (core - lip) * 0.38275;
        thermal += rim * 0.20163;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.99400, -0.10939);
        float2 offset = local - float2(0.42867, 0.01737);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42183;
        float radius = length(float2(along * 1.02130, across)) * 2.15901;
        float rim = exp2(-abs(radius - 0.58487) * 30.33673);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32665, 0.79178, core);
        rock -= lip * 0.18142;
        ore += (core - lip) * 0.36394;
        thermal += rim * 0.17433;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.92622, 0.29167, 0.23883);
    float alignment = dot(p, center);
    if (alignment <= 0.78469) return;
    float weight = smoothstep(0.78469, 0.98, alignment);
    const float3 east = float3(-0.24969, 0.00000, 0.96833);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.97985, 0.19975);
        float2 offset = local - float2(-0.05077, -0.38814);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08377;
        float radius = length(float2(along * 0.92312, across)) * 3.47890;
        float rim = exp2(-abs(radius - 0.78584) * 10.05503);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.25851, 0.69181, core);
        rock -= lip * 0.20486;
        ore += (core - lip) * 0.39420;
        thermal += rim * 0.07081;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.89265, -0.45074);
        float2 offset = local - float2(0.33198, -0.45294);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13679;
        float edge = 1.0 - smoothstep(0.28885, 1.03735, abs(along));
        float envelope = edge * exp2(-across * across * 12.07910);
        float level = saturate(envelope + field.warp * 0.29883);
        float steps = 8.86404;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32105;
        ore += (level - bench) * 1.72645;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.87458, 0.48488);
        float2 offset = local - float2(0.01074, -0.23662);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41158;
        float radius = length(float2(along * 1.28397, across)) * 3.75991;
        float rim = exp2(-abs(radius - 0.55830) * 30.54265);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.31588, 0.71054, core);
        rock -= lip * 0.14540;
        ore += (core - lip) * 0.40726;
        thermal += rim * 0.07812;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.90340, 0.20833, 0.37479);
    float alignment = dot(p, center);
    if (alignment <= 0.87785) return;
    float weight = smoothstep(0.87785, 0.98, alignment);
    const float3 east = float3(-0.38320, 0.00000, -0.92367);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.91215, 0.40986);
        float2 offset = local - float2(-0.17644, 0.18808);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49973;
        float radius = length(float2(along * 0.92501, across)) * 2.99066;
        float rim = exp2(-abs(radius - 0.80016) * 19.38391);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.33846, 0.63714, core);
        rock -= lip * 0.21180;
        ore += (core - lip) * 0.44176;
        thermal += rim * 0.11124;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.32515, 0.94566);
        float2 offset = local - float2(0.09164, -0.03365);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33734;
        float radius = length(float2(along * 1.00350, across)) * 1.98825;
        float rim = exp2(-abs(radius - 0.57275) * 14.67064);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30547, 0.56489, core);
        rock -= lip * 0.36367;
        ore += (core - lip) * 0.30491;
        thermal += rim * 0.13812;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.49749, 0.12500, -0.85842);
    float alignment = dot(p, center);
    if (alignment <= 0.86718) return;
    float weight = smoothstep(0.86718, 0.98, alignment);
    const float3 east = float3(0.86520, 0.00000, 0.50142);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.85342, -0.52122);
        float2 offset = local - float2(-0.19735, 0.16326);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57258;
        float radius = length(float2(along * 0.99431, across)) * 3.66346;
        float rim = exp2(-abs(radius - 0.90310) * 18.78518);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.31863, 0.54764, core);
        rock -= lip * 0.30016;
        ore += (core - lip) * 0.49725;
        thermal += rim * 0.11852;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.99721, -0.07460);
        float2 offset = local - float2(-0.37253, 0.26715);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37180;
        float edge = 1.0 - smoothstep(0.15823, 0.88323, abs(along));
        float envelope = edge * exp2(-across * across * 14.69948);
        float level = saturate(envelope + field.warp * 0.18844);
        float steps = 7.73894;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33940;
        ore += (level - bench) * 1.50943;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.43009, -0.90278);
        float2 offset = local - float2(-0.14010, 0.29426);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12125;
        float edge = 1.0 - smoothstep(0.15778, 1.02708, abs(along));
        float envelope = edge * exp2(-across * across * 26.82690);
        float level = saturate(envelope + field.warp * 0.20508);
        float steps = 3.80624;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29486;
        ore += (level - bench) * 2.26939;
        thermal -= bench * 0.04;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.55490, -0.83191);
        float2 offset = local - float2(0.06656, 0.09914);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64672;
        float edge = 1.0 - smoothstep(0.12087, 1.02175, abs(along));
        float envelope = edge * exp2(-across * across * 10.28630);
        float shoal = smoothstep(0.28135, 0.86579, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18836;
        ore += shore * 0.48270;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.31914, 0.04167, 0.94679);
    float alignment = dot(p, center);
    if (alignment <= 0.87661) return;
    float weight = smoothstep(0.87661, 0.98, alignment);
    const float3 east = float3(-0.94761, 0.00000, 0.31942);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.08132, 0.99669);
        float2 offset = local - float2(0.41449, -0.41424);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42998;
        float radius = length(float2(along * 1.14062, across)) * 2.40220;
        float rim = exp2(-abs(radius - 0.68418) * 13.09848);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32935, 0.60048, core);
        rock -= lip * 0.15061;
        ore += (core - lip) * 0.48088;
        thermal += rim * 0.20559;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.94570, -0.32504);
        float2 offset = local - float2(0.38094, 0.42788);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14327;
        float radius = length(float2(along * 1.24905, across)) * 3.32607;
        float rim = exp2(-abs(radius - 0.79452) * 23.00137);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.29063, 0.79666, core);
        rock -= lip * 0.19297;
        ore += (core - lip) * 0.37160;
        thermal += rim * 0.12658;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.80432, -0.04167, -0.59273);
    float alignment = dot(p, center);
    if (alignment <= 0.80357) return;
    float weight = smoothstep(0.80357, 0.98, alignment);
    const float3 east = float3(0.59324, 0.00000, -0.80502);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.16254, -0.98670);
        float2 offset = local - float2(0.06574, -0.30377);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39577;
        float radius = length(float2(along * 1.25254, across)) * 2.27096;
        float rim = exp2(-abs(radius - 0.63059) * 20.26735);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34391, 0.83463, core);
        rock -= lip * 0.28012;
        ore += (core - lip) * 0.39735;
        thermal += rim * 0.14695;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.33579, 0.94194);
        float2 offset = local - float2(-0.11780, 0.39505);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46234;
        float radius = length(float2(along * 1.16820, across)) * 3.97600;
        float rim = exp2(-abs(radius - 0.92275) * 23.38288);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.27281, 0.62976, core);
        rock -= lip * 0.18026;
        ore += (core - lip) * 0.39750;
        thermal += rim * 0.20583;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.97366, -0.12500, -0.19067);
    float alignment = dot(p, center);
    if (alignment <= 0.79256) return;
    float weight = smoothstep(0.79256, 0.98, alignment);
    const float3 east = float3(0.19218, 0.00000, 0.98136);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.97057, -0.24082);
        float2 offset = local - float2(0.01445, -0.15003);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53240;
        float radius = length(float2(along * 0.84323, across)) * 3.73155;
        float rim = exp2(-abs(radius - 0.89154) * 17.97977);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.20365, 0.84572, core);
        rock -= lip * 0.32754;
        ore += (core - lip) * 0.31391;
        thermal += rim * 0.16848;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.96113, 0.27610);
        float2 offset = local - float2(0.01785, 0.45994);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63095;
        float radius = length(float2(along * 1.04015, across)) * 2.19631;
        float rim = exp2(-abs(radius - 0.83948) * 16.97480);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.26114, 0.71504, core);
        rock -= lip * 0.35231;
        ore += (core - lip) * 0.39325;
        thermal += rim * 0.09737;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.45167, 0.89218);
        float2 offset = local - float2(-0.08074, -0.39920);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15728;
        float edge = 1.0 - smoothstep(0.22978, 0.84606, abs(along));
        float envelope = edge * exp2(-across * across * 10.93477);
        float level = saturate(envelope + field.warp * 0.15297);
        float steps = 7.27887;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29796;
        ore += (level - bench) * 1.79452;
        thermal -= bench * 0.04;
    }
    // Sink episode 4
    {
        float2 axis = float2(-0.08311, -0.99654);
        float2 offset = local - float2(-0.13432, 0.42258);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36376;
        float radius = length(float2(along * 1.02392, across)) * 3.53249;
        float rim = exp2(-abs(radius - 0.88786) * 16.62899);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.15172, 0.65828, core);
        rock -= lip * 0.32692;
        ore += (core - lip) * 0.38130;
        thermal += rim * 0.19445;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.49620, -0.20833, 0.84284);
    float alignment = dot(p, center);
    if (alignment <= 0.78255) return;
    float weight = smoothstep(0.78255, 0.98, alignment);
    const float3 east = float3(-0.86175, 0.00000, -0.50734);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.41775, 0.90856);
        float2 offset = local - float2(-0.23252, 0.02461);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30657;
        float radius = length(float2(along * 1.08221, across)) * 3.65335;
        float rim = exp2(-abs(radius - 0.62656) * 24.96086);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.31934, 0.67130, core);
        rock -= lip * 0.35518;
        ore += (core - lip) * 0.50027;
        thermal += rim * 0.15705;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.03126, -0.99951);
        float2 offset = local - float2(0.36277, 0.41125);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64096;
        float radius = length(float2(along * 1.10127, across)) * 4.16164;
        float rim = exp2(-abs(radius - 0.64736) * 25.17016);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.33923, 0.73967, core);
        rock -= lip * 0.28423;
        ore += (core - lip) * 0.38605;
        thermal += rim * 0.05215;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.99769, -0.06794);
        float2 offset = local - float2(-0.09322, 0.29434);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39178;
        float radius = length(float2(along * 0.95362, across)) * 3.97223;
        float rim = exp2(-abs(radius - 0.67283) * 15.05120);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30633, 0.70328, core);
        rock -= lip * 0.21125;
        ore += (core - lip) * 0.30845;
        thermal += rim * 0.08385;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.11101, -0.29167, -0.95006);
    float alignment = dot(p, center);
    if (alignment <= 0.85241) return;
    float weight = smoothstep(0.85241, 0.98, alignment);
    const float3 east = float3(0.99324, 0.00000, -0.11606);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.12380, -0.99231);
        float2 offset = local - float2(-0.07252, -0.12781);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47262;
        float edge = 1.0 - smoothstep(0.17671, 1.01441, abs(along));
        float envelope = edge * exp2(-across * across * 8.65925);
        float shoal = smoothstep(0.25848, 0.66449, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12827;
        ore += shore * 0.58499;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.99980, -0.01984);
        float2 offset = local - float2(0.01851, 0.32632);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44859;
        float radius = length(float2(along * 1.28221, across)) * 2.13710;
        float rim = exp2(-abs(radius - 0.72041) * 15.25488);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.21039, 0.83090, core);
        rock -= lip * 0.32855;
        ore += (core - lip) * 0.40264;
        thermal += rim * 0.06125;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.91167, -0.41093);
        float2 offset = local - float2(0.42556, -0.43561);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64689;
        float radius = length(float2(along * 0.80497, across)) * 3.44133;
        float rim = exp2(-abs(radius - 0.70347) * 14.27354);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34791, 0.55686, core);
        rock -= lip * 0.22299;
        ore += (core - lip) * 0.47743;
        thermal += rim * 0.06838;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.35768, 0.93384);
        float2 offset = local - float2(0.34286, 0.03563);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64849;
        float edge = 1.0 - smoothstep(0.25517, 0.85633, abs(along));
        float envelope = edge * exp2(-across * across * 10.00306);
        float level = saturate(envelope + field.warp * 0.28407);
        float steps = 3.18640;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23608;
        ore += (level - bench) * 2.32272;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.69874, -0.37500, 0.60921);
    float alignment = dot(p, center);
    if (alignment <= 0.80324) return;
    float weight = smoothstep(0.80324, 0.98, alignment);
    const float3 east = float3(-0.65717, 0.00000, 0.75375);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.05909, -0.99825);
        float2 offset = local - float2(0.43146, -0.03151);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55235;
        float edge = 1.0 - smoothstep(0.22671, 0.84948, abs(along));
        float envelope = edge * exp2(-across * across * 23.40486);
        float shoal = smoothstep(0.25564, 0.61822, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20051;
        ore += shore * 0.45506;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.92232, 0.38642);
        float2 offset = local - float2(0.32213, 0.14016);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24639;
        float radius = length(float2(along * 1.25322, across)) * 2.21180;
        float rim = exp2(-abs(radius - 0.62448) * 11.75426);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32933, 0.67643, core);
        rock -= lip * 0.27101;
        ore += (core - lip) * 0.45579;
        thermal += rim * 0.09596;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.51281, 0.85850);
        float2 offset = local - float2(-0.36988, 0.04091);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42277;
        float radius = length(float2(along * 1.15004, across)) * 2.30875;
        float rim = exp2(-abs(radius - 0.90364) * 26.42183);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.17169, 0.76955, core);
        rock -= lip * 0.29055;
        ore += (core - lip) * 0.35484;
        thermal += rim * 0.06721;
    }
    // Sink episode 4
    {
        float2 axis = float2(-0.75107, 0.66022);
        float2 offset = local - float2(-0.05585, -0.21481);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50689;
        float radius = length(float2(along * 1.24745, across)) * 2.50987;
        float rim = exp2(-abs(radius - 0.60817) * 12.29305);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.20200, 0.72358, core);
        rock -= lip * 0.24031;
        ore += (core - lip) * 0.44909;
        thermal += rim * 0.13997;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88615, -0.45833, 0.06833);
    float alignment = dot(p, center);
    if (alignment <= 0.81475) return;
    float weight = smoothstep(0.81475, 0.98, alignment);
    const float3 east = float3(-0.07688, 0.00000, -0.99704);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.87211, -0.48931);
        float2 offset = local - float2(-0.25796, 0.16732);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13216;
        float radius = length(float2(along * 1.16242, across)) * 2.75567;
        float rim = exp2(-abs(radius - 0.73941) * 15.18458);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.22002, 0.72808, core);
        rock -= lip * 0.23937;
        ore += (core - lip) * 0.37239;
        thermal += rim * 0.18649;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.94559, 0.32536);
        float2 offset = local - float2(0.34232, 0.13921);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55656;
        float radius = length(float2(along * 1.15494, across)) * 2.51429;
        float rim = exp2(-abs(radius - 0.75684) * 20.30050);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23438, 0.72515, core);
        rock -= lip * 0.14987;
        ore += (core - lip) * 0.39300;
        thermal += rim * 0.20510;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.65630, -0.54167, -0.52524);
    float alignment = dot(p, center);
    if (alignment <= 0.87461) return;
    float weight = smoothstep(0.87461, 0.98, alignment);
    const float3 east = float3(0.62484, 0.00000, 0.78075);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.04709, -0.99889);
        float2 offset = local - float2(-0.44815, 0.37269);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25784;
        float edge = 1.0 - smoothstep(0.18250, 0.99489, abs(along));
        float envelope = edge * exp2(-across * across * 11.15131);
        float shoal = smoothstep(0.22974, 0.65652, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14060;
        ore += shore * 0.64640;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.32200, -0.94674);
        float2 offset = local - float2(0.42998, 0.31860);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44159;
        float edge = 1.0 - smoothstep(0.13052, 0.84096, abs(along));
        float envelope = edge * exp2(-across * across * 11.87363);
        float shoal = smoothstep(0.22338, 0.59197, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08446;
        ore += shore * 0.61246;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.00908, -0.62500, 0.78057);
    float alignment = dot(p, center);
    if (alignment <= 0.85706) return;
    float weight = smoothstep(0.85706, 0.98, alignment);
    const float3 east = float3(-0.99993, 0.00000, -0.01163);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.95981, -0.28066);
        float2 offset = local - float2(0.13858, 0.26623);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39391;
        float radius = length(float2(along * 0.93889, across)) * 3.58608;
        float rim = exp2(-abs(radius - 0.72765) * 19.16044);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.15543, 0.79355, core);
        rock -= lip * 0.34633;
        ore += (core - lip) * 0.50068;
        thermal += rim * 0.20267;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.66548, -0.74642);
        float2 offset = local - float2(0.26666, -0.39516);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11225;
        float radius = length(float2(along * 1.24828, across)) * 2.07703;
        float rim = exp2(-abs(radius - 0.72526) * 24.45983);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.19181, 0.77766, core);
        rock -= lip * 0.25412;
        ore += (core - lip) * 0.41820;
        thermal += rim * 0.14911;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.90174, 0.43228);
        float2 offset = local - float2(0.39611, 0.40345);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60109;
        float edge = 1.0 - smoothstep(0.28957, 0.71435, abs(along));
        float envelope = edge * exp2(-across * across * 28.12626);
        float level = saturate(envelope + field.warp * 0.27426);
        float steps = 7.96470;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28088;
        ore += (level - bench) * 1.02027;
        thermal -= bench * 0.04;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.51933, 0.85457);
        float2 offset = local - float2(-0.14897, 0.35383);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43502;
        float radius = length(float2(along * 1.19520, across)) * 3.97665;
        float rim = exp2(-abs(radius - 0.66442) * 15.61903);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.26989, 0.61606, core);
        rock -= lip * 0.17529;
        ore += (core - lip) * 0.40119;
        thermal += rim * 0.07135;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.44439, -0.70833, -0.54843);
    float alignment = dot(p, center);
    if (alignment <= 0.86283) return;
    float weight = smoothstep(0.86283, 0.98, alignment);
    const float3 east = float3(0.77695, 0.00000, -0.62956);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.08454, -0.99642);
        float2 offset = local - float2(-0.33251, -0.37570);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47981;
        float radius = length(float2(along * 1.18298, across)) * 1.61860;
        float rim = exp2(-abs(radius - 0.65090) * 26.41592);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.19143, 0.67887, core);
        rock -= lip * 0.27361;
        ore += (core - lip) * 0.30900;
        thermal += rim * 0.17096;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.99939, -0.03486);
        float2 offset = local - float2(0.05628, 0.03277);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47262;
        float edge = 1.0 - smoothstep(0.20041, 0.98869, abs(along));
        float envelope = edge * exp2(-across * across * 14.25091);
        float level = saturate(envelope + field.warp * 0.24716);
        float steps = 8.31147;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23061;
        ore += (level - bench) * 1.76032;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.87531, 0.48357);
        float2 offset = local - float2(0.23858, -0.32130);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18470;
        float radius = length(float2(along * 0.89051, across)) * 1.62288;
        float rim = exp2(-abs(radius - 0.85137) * 9.91130);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34436, 0.72002, core);
        rock -= lip * 0.34681;
        ore += (core - lip) * 0.50841;
        thermal += rim * 0.08432;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.88567, -0.46431);
        float2 offset = local - float2(-0.33897, 0.36970);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28748;
        float edge = 1.0 - smoothstep(0.13121, 0.70328, abs(along));
        float envelope = edge * exp2(-across * across * 22.70537);
        float shoal = smoothstep(0.29127, 0.77268, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18951;
        ore += shore * 0.32855;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60303, -0.79167, 0.09805);
    float alignment = dot(p, center);
    if (alignment <= 0.83435) return;
    float weight = smoothstep(0.83435, 0.98, alignment);
    const float3 east = float3(-0.16048, 0.00000, 0.98704);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.93861, -0.34498);
        float2 offset = local - float2(0.26449, 0.43147);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24633;
        float edge = 1.0 - smoothstep(0.26866, 0.71370, abs(along));
        float envelope = edge * exp2(-across * across * 15.35332);
        float level = saturate(envelope + field.warp * 0.33183);
        float steps = 5.30864;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17813;
        ore += (level - bench) * 1.13641;
        thermal -= bench * 0.04;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.94087, 0.33875);
        float2 offset = local - float2(0.16503, 0.37401);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41344;
        float radius = length(float2(along * 0.83372, across)) * 2.34775;
        float rim = exp2(-abs(radius - 0.70446) * 12.15163);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.17834, 0.64293, core);
        rock -= lip * 0.15450;
        ore += (core - lip) * 0.44816;
        thermal += rim * 0.16253;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.40934, -0.87500, 0.25849);
    float alignment = dot(p, center);
    if (alignment <= 0.80880) return;
    float weight = smoothstep(0.80880, 0.98, alignment);
    const float3 east = float3(-0.53393, 0.00000, -0.84553);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.83314, 0.55306);
        float2 offset = local - float2(0.15756, 0.18250);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55018;
        float edge = 1.0 - smoothstep(0.26923, 0.76014, abs(along));
        float envelope = edge * exp2(-across * across * 27.32151);
        float shoal = smoothstep(0.29584, 0.70232, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20916;
        ore += shore * 0.35956;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.67099, -0.74147);
        float2 offset = local - float2(-0.36611, 0.38478);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50235;
        float radius = length(float2(along * 1.24964, across)) * 3.20842;
        float rim = exp2(-abs(radius - 0.87717) * 25.91620);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30480, 0.52076, core);
        rock -= lip * 0.18270;
        ore += (core - lip) * 0.49996;
        thermal += rim * 0.05890;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.03651, -0.95833, -0.28331);
    float alignment = dot(p, center);
    if (alignment <= 0.85707) return;
    float weight = smoothstep(0.85707, 0.98, alignment);
    const float3 east = float3(0.99180, 0.00000, 0.12782);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.99863, 0.05230);
        float2 offset = local - float2(0.40943, -0.11217);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46641;
        float edge = 1.0 - smoothstep(0.22675, 0.80225, abs(along));
        float envelope = edge * exp2(-across * across * 24.60319);
        float level = saturate(envelope + field.warp * 0.24129);
        float steps = 7.08523;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26718;
        ore += (level - bench) * 1.50851;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.97545, 0.22021);
        float2 offset = local - float2(-0.21230, 0.33122);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39454;
        float edge = 1.0 - smoothstep(0.20736, 0.94978, abs(along));
        float envelope = edge * exp2(-across * across * 21.15733);
        float level = saturate(envelope + field.warp * 0.21126);
        float steps = 4.60471;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32200;
        ore += (level - bench) * 1.45142;
        thermal -= bench * 0.04;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.04849, 0.99882);
        float2 offset = local - float2(-0.22966, 0.31086);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49385;
        float edge = 1.0 - smoothstep(0.17562, 0.78105, abs(along));
        float envelope = edge * exp2(-across * across * 7.58507);
        float shoal = smoothstep(0.23318, 0.79949, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.11362;
        ore += shore * 0.50739;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.91501, -0.40344);
        float2 offset = local - float2(-0.28749, 0.19564);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57675;
        float edge = 1.0 - smoothstep(0.12172, 0.75942, abs(along));
        float envelope = edge * exp2(-across * across * 20.48916);
        float level = saturate(envelope + field.warp * 0.24273);
        float steps = 8.40613;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26478;
        ore += (level - bench) * 2.36274;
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
    Field field = sampleField(p, 17.89887);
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
