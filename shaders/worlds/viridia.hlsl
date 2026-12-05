// Viridia | Karst geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28564, 0.95833, -0.00213);
    float alignment = dot(p, center);
    if (alignment <= 0.78676) return;
    float weight = smoothstep(0.78676, 0.98, alignment);
    const float3 east = float3(0.00747, 0.00000, 0.99997);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.08376, -0.99649);
        float2 offset = local - float2(-0.21294, 0.43542);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49139;
        float radius = length(float2(along * 0.86939, across)) * 2.38320;
        float rim = exp2(-abs(radius - 0.62556) * 13.18491);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.16666, 0.62373, core);
        rock -= lip * 0.24070;
        ore += (core - lip) * 0.36552;
        thermal += rim * 0.09839;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.18467, 0.98280);
        float2 offset = local - float2(-0.32671, 0.29313);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18968;
        float edge = 1.0 - smoothstep(0.12554, 0.72930, abs(along));
        float envelope = edge * exp2(-across * across * 22.77576);
        float level = saturate(envelope + field.warp * 0.31094);
        float steps = 5.50086;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18854;
        ore += (level - bench) * 1.27248;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.84343, -0.53724);
        float2 offset = local - float2(0.39438, 0.41710);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56443;
        float radius = length(float2(along * 1.07146, across)) * 4.16658;
        float rim = exp2(-abs(radius - 0.83348) * 13.34585);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.21519, 0.80846, core);
        rock -= lip * 0.34904;
        ore += (core - lip) * 0.30408;
        thermal += rim * 0.12281;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.37892, 0.87500, 0.30132);
    float alignment = dot(p, center);
    if (alignment <= 0.80044) return;
    float weight = smoothstep(0.80044, 0.98, alignment);
    const float3 east = float3(-0.62240, 0.00000, -0.78270);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.96654, -0.25651);
        float2 offset = local - float2(0.42624, -0.03745);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40793;
        float edge = 1.0 - smoothstep(0.18294, 0.83524, abs(along));
        float envelope = edge * exp2(-across * across * 18.31641);
        float level = saturate(envelope + field.warp * 0.27104);
        float steps = 7.06401;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26004;
        ore += (level - bench) * 1.94423;
        thermal -= bench * 0.04;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.95545, 0.29516);
        float2 offset = local - float2(-0.16159, 0.16402);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08604;
        float radius = length(float2(along * 1.14986, across)) * 1.76095;
        float rim = exp2(-abs(radius - 0.77259) * 26.11883);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.21306, 0.52302, core);
        rock -= lip * 0.23886;
        ore += (core - lip) * 0.47826;
        thermal += rim * 0.17454;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.11806, 0.79167, -0.59944);
    float alignment = dot(p, center);
    if (alignment <= 0.79258) return;
    float weight = smoothstep(0.79258, 0.98, alignment);
    const float3 east = float3(0.98115, 0.00000, 0.19324);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.85547, 0.51786);
        float2 offset = local - float2(0.15040, 0.43594);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38265;
        float edge = 1.0 - smoothstep(0.23220, 0.98742, abs(along));
        float envelope = edge * exp2(-across * across * 20.49210);
        float shoal = smoothstep(0.33567, 0.88667, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.10897;
        ore += shore * 0.49984;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.99089, 0.13467);
        float2 offset = local - float2(-0.27855, 0.23977);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60987;
        float radius = length(float2(along * 1.25333, across)) * 1.87361;
        float rim = exp2(-abs(radius - 0.69116) * 16.43585);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30535, 0.77403, core);
        rock -= lip * 0.33873;
        ore += (core - lip) * 0.45910;
        thermal += rim * 0.11208;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.36256, 0.70833, 0.60565);
    float alignment = dot(p, center);
    if (alignment <= 0.81880) return;
    float weight = smoothstep(0.81880, 0.98, alignment);
    const float3 east = float3(-0.85801, 0.00000, 0.51363);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.77373, 0.63352);
        float2 offset = local - float2(0.41626, -0.39313);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48802;
        float radius = length(float2(along * 1.26924, across)) * 3.13832;
        float rim = exp2(-abs(radius - 0.71526) * 17.05089);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.18448, 0.55209, core);
        rock -= lip * 0.20655;
        ore += (core - lip) * 0.43516;
        thermal += rim * 0.19224;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.93682, -0.34981);
        float2 offset = local - float2(-0.01490, 0.47703);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24241;
        float radius = length(float2(along * 1.05265, across)) * 1.83543;
        float rim = exp2(-abs(radius - 0.82114) * 9.62813);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.15903, 0.62167, core);
        rock -= lip * 0.30287;
        ore += (core - lip) * 0.35473;
        thermal += rim * 0.16654;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.53604, 0.84419);
        float2 offset = local - float2(-0.38224, -0.19953);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44071;
        float edge = 1.0 - smoothstep(0.24450, 1.00415, abs(along));
        float envelope = edge * exp2(-across * across * 23.95071);
        float level = saturate(envelope + field.warp * 0.29022);
        float steps = 6.73358;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18548;
        ore += (level - bench) * 1.07829;
        thermal -= bench * 0.04;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.81617, 0.57781);
        float2 offset = local - float2(0.20279, -0.06131);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25481;
        float radius = length(float2(along * 1.24244, across)) * 2.11639;
        float rim = exp2(-abs(radius - 0.88842) * 11.79660);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.18586, 0.77270, core);
        rock -= lip * 0.17108;
        ore += (core - lip) * 0.47831;
        thermal += rim * 0.06595;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77922, 0.62500, -0.04689);
    float alignment = dot(p, center);
    if (alignment <= 0.85849) return;
    float weight = smoothstep(0.85849, 0.98, alignment);
    const float3 east = float3(0.06007, 0.00000, -0.99819);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.51527, 0.85703);
        float2 offset = local - float2(0.25258, 0.03101);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11917;
        float radius = length(float2(along * 0.90003, across)) * 2.09747;
        float rim = exp2(-abs(radius - 0.68853) * 18.04496);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.19815, 0.50429, core);
        rock -= lip * 0.27349;
        ore += (core - lip) * 0.40395;
        thermal += rim * 0.20474;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.27193, 0.96232);
        float2 offset = local - float2(-0.11103, -0.22669);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43143;
        float edge = 1.0 - smoothstep(0.18102, 1.01949, abs(along));
        float envelope = edge * exp2(-across * across * 13.31316);
        float shoal = smoothstep(0.27644, 0.72548, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.16280;
        ore += shore * 0.40424;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.86725, 0.49788);
        float2 offset = local - float2(-0.35966, 0.06549);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44132;
        float edge = 1.0 - smoothstep(0.23424, 0.75412, abs(along));
        float envelope = edge * exp2(-across * across * 8.12772);
        float shoal = smoothstep(0.21087, 0.66989, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09433;
        ore += shore * 0.51910;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.72030, 0.54167, -0.43331);
    float alignment = dot(p, center);
    if (alignment <= 0.83635) return;
    float weight = smoothstep(0.83635, 0.98, alignment);
    const float3 east = float3(0.51548, 0.00000, 0.85690);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.98473, -0.17409);
        float2 offset = local - float2(0.47116, 0.34105);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27168;
        float radius = length(float2(along * 1.07364, across)) * 3.82697;
        float rim = exp2(-abs(radius - 0.84995) * 19.44728);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30214, 0.69651, core);
        rock -= lip * 0.16732;
        ore += (core - lip) * 0.30087;
        thermal += rim * 0.19073;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.53792, -0.84299);
        float2 offset = local - float2(-0.21857, -0.32300);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22881;
        float radius = length(float2(along * 1.29575, across)) * 1.55809;
        float rim = exp2(-abs(radius - 0.65492) * 19.81208);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.26599, 0.62963, core);
        rock -= lip * 0.23829;
        ore += (core - lip) * 0.32999;
        thermal += rim * 0.20198;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.22583, 0.45833, 0.85961);
    float alignment = dot(p, center);
    if (alignment <= 0.77251) return;
    float weight = smoothstep(0.77251, 0.98, alignment);
    const float3 east = float3(-0.96718, 0.00000, -0.25409);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.99859, 0.05316);
        float2 offset = local - float2(-0.03864, -0.43208);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14362;
        float edge = 1.0 - smoothstep(0.18582, 0.78058, abs(along));
        float envelope = edge * exp2(-across * across * 15.33614);
        float level = saturate(envelope + field.warp * 0.25151);
        float steps = 7.18366;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19314;
        ore += (level - bench) * 1.91811;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.09155, 0.99580);
        float2 offset = local - float2(-0.23133, 0.22748);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31903;
        float edge = 1.0 - smoothstep(0.24863, 0.87465, abs(along));
        float envelope = edge * exp2(-across * across * 16.31009);
        float shoal = smoothstep(0.26847, 0.67115, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21016;
        ore += shore * 0.63426;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.81363, -0.58138);
        float2 offset = local - float2(-0.32807, 0.25224);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16524;
        float edge = 1.0 - smoothstep(0.27675, 0.80620, abs(along));
        float envelope = edge * exp2(-across * across * 18.33853);
        float level = saturate(envelope + field.warp * 0.25627);
        float steps = 6.64172;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30944;
        ore += (level - bench) * 1.06380;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.37912, 0.37500, -0.84596);
    float alignment = dot(p, center);
    if (alignment <= 0.79451) return;
    float weight = smoothstep(0.79451, 0.98, alignment);
    const float3 east = float3(0.91255, 0.00000, -0.40896);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.34576, -0.93832);
        float2 offset = local - float2(-0.02499, -0.16416);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39011;
        float edge = 1.0 - smoothstep(0.22105, 0.88606, abs(along));
        float envelope = edge * exp2(-across * across * 23.56929);
        float level = saturate(envelope + field.warp * 0.23849);
        float steps = 7.43763;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30862;
        ore += (level - bench) * 1.85354;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.03151, 0.99950);
        float2 offset = local - float2(0.06289, -0.43541);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17689;
        float edge = 1.0 - smoothstep(0.24914, 0.74147, abs(along));
        float envelope = edge * exp2(-across * across * 14.79815);
        float level = saturate(envelope + field.warp * 0.21482);
        float steps = 5.24395;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27887;
        ore += (level - bench) * 1.33275;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.88532, 0.29167, 0.36214);
    float alignment = dot(p, center);
    if (alignment <= 0.85696) return;
    float weight = smoothstep(0.85696, 0.98, alignment);
    const float3 east = float3(-0.37860, 0.00000, 0.92556);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.60632, -0.79522);
        float2 offset = local - float2(0.06125, 0.22960);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16403;
        float radius = length(float2(along * 0.86784, across)) * 3.77814;
        float rim = exp2(-abs(radius - 0.68810) * 18.30675);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.27537, 0.83340, core);
        rock -= lip * 0.26999;
        ore += (core - lip) * 0.39651;
        thermal += rim * 0.20231;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.98415, 0.17734);
        float2 offset = local - float2(-0.07059, 0.36839);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09738;
        float edge = 1.0 - smoothstep(0.19559, 0.84657, abs(along));
        float envelope = edge * exp2(-across * across * 9.34752);
        float level = saturate(envelope + field.warp * 0.15575);
        float steps = 8.95873;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24548;
        ore += (level - bench) * 1.24522;
        thermal -= bench * 0.04;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.59751, -0.80186);
        float2 offset = local - float2(0.02326, 0.14606);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13298;
        float edge = 1.0 - smoothstep(0.12074, 0.90395, abs(along));
        float envelope = edge * exp2(-across * across * 18.14845);
        float shoal = smoothstep(0.31346, 0.84174, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.19230;
        ore += shore * 0.66565;
        thermal -= shoal * 0.08;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.44865, -0.89371);
        float2 offset = local - float2(0.09375, -0.26152);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12788;
        float radius = length(float2(along * 1.17763, across)) * 4.13753;
        float rim = exp2(-abs(radius - 0.70660) * 21.50745);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.17879, 0.53899, core);
        rock -= lip * 0.33721;
        ore += (core - lip) * 0.36074;
        thermal += rim * 0.16542;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.90384, 0.20833, 0.37372);
    float alignment = dot(p, center);
    if (alignment <= 0.85241) return;
    float weight = smoothstep(0.85241, 0.98, alignment);
    const float3 east = float3(-0.38210, 0.00000, -0.92412);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.47753, -0.87861);
        float2 offset = local - float2(-0.36222, -0.01198);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39387;
        float edge = 1.0 - smoothstep(0.19891, 0.94930, abs(along));
        float envelope = edge * exp2(-across * across * 7.18143);
        float level = saturate(envelope + field.warp * 0.28178);
        float steps = 5.68168;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33142;
        ore += (level - bench) * 1.50689;
        thermal -= bench * 0.04;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.47642, -0.87922);
        float2 offset = local - float2(-0.03639, 0.13557);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29200;
        float radius = length(float2(along * 0.96879, across)) * 1.57206;
        float rim = exp2(-abs(radius - 0.76078) * 10.07876);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.15462, 0.79009, core);
        rock -= lip * 0.26012;
        ore += (core - lip) * 0.44256;
        thermal += rim * 0.09442;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.34296, 0.12500, -0.93100);
    float alignment = dot(p, center);
    if (alignment <= 0.76123) return;
    float weight = smoothstep(0.76123, 0.98, alignment);
    const float3 east = float3(0.93835, 0.00000, 0.34567);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.20435, 0.97890);
        float2 offset = local - float2(-0.02201, -0.19643);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52752;
        float edge = 1.0 - smoothstep(0.14441, 0.64102, abs(along));
        float envelope = edge * exp2(-across * across * 25.43735);
        float level = saturate(envelope + field.warp * 0.17857);
        float steps = 3.59093;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21701;
        ore += (level - bench) * 1.17561;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.44896, -0.89355);
        float2 offset = local - float2(-0.31935, 0.18197);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26161;
        float edge = 1.0 - smoothstep(0.19145, 0.87757, abs(along));
        float envelope = edge * exp2(-across * across * 8.42667);
        float shoal = smoothstep(0.26306, 0.76828, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14993;
        ore += shore * 0.44945;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28231, 0.04167, 0.95842);
    float alignment = dot(p, center);
    if (alignment <= 0.79696) return;
    float weight = smoothstep(0.79696, 0.98, alignment);
    const float3 east = float3(-0.95925, 0.00000, 0.28256);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.35011, 0.93671);
        float2 offset = local - float2(0.09663, 0.22641);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63597;
        float radius = length(float2(along * 1.19930, across)) * 2.32143;
        float rim = exp2(-abs(radius - 0.74374) * 13.69128);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.19851, 0.81810, core);
        rock -= lip * 0.18326;
        ore += (core - lip) * 0.30647;
        thermal += rim * 0.12272;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.72848, 0.68507);
        float2 offset = local - float2(-0.16675, -0.08960);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12256;
        float edge = 1.0 - smoothstep(0.26638, 0.78248, abs(along));
        float envelope = edge * exp2(-across * across * 14.59629);
        float level = saturate(envelope + field.warp * 0.22389);
        float steps = 3.86130;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20240;
        ore += (level - bench) * 1.81834;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.56142, 0.82753);
        float2 offset = local - float2(-0.25843, 0.24010);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43241;
        float radius = length(float2(along * 1.06235, across)) * 3.48088;
        float rim = exp2(-abs(radius - 0.60831) * 25.75182);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34526, 0.52487, core);
        rock -= lip * 0.17351;
        ore += (core - lip) * 0.36895;
        thermal += rim * 0.17876;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.89625, -0.04167, -0.44160);
    float alignment = dot(p, center);
    if (alignment <= 0.78290) return;
    float weight = smoothstep(0.78290, 0.98, alignment);
    const float3 east = float3(0.44198, 0.00000, -0.89702);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.96378, 0.26671);
        float2 offset = local - float2(-0.37242, 0.03715);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18496;
        float radius = length(float2(along * 0.98990, across)) * 3.32713;
        float rim = exp2(-abs(radius - 0.80560) * 30.16372);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.22253, 0.79267, core);
        rock -= lip * 0.20104;
        ore += (core - lip) * 0.40371;
        thermal += rim * 0.13456;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.95276, -0.30373);
        float2 offset = local - float2(0.07170, 0.39692);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46298;
        float edge = 1.0 - smoothstep(0.14621, 0.93105, abs(along));
        float envelope = edge * exp2(-across * across * 11.64175);
        float level = saturate(envelope + field.warp * 0.22026);
        float steps = 7.67259;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18540;
        ore += (level - bench) * 2.15472;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.97894, -0.12500, -0.16142);
    float alignment = dot(p, center);
    if (alignment <= 0.78297) return;
    float weight = smoothstep(0.78297, 0.98, alignment);
    const float3 east = float3(0.16270, 0.00000, 0.98668);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.31834, 0.94798);
        float2 offset = local - float2(-0.25321, 0.33708);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11081;
        float edge = 1.0 - smoothstep(0.14484, 0.79248, abs(along));
        float envelope = edge * exp2(-across * across * 23.42272);
        float level = saturate(envelope + field.warp * 0.36448);
        float steps = 8.45720;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17149;
        ore += (level - bench) * 2.06928;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.84349, 0.53714);
        float2 offset = local - float2(-0.03451, 0.27250);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20463;
        float edge = 1.0 - smoothstep(0.19490, 0.64047, abs(along));
        float envelope = edge * exp2(-across * across * 28.25341);
        float shoal = smoothstep(0.23672, 0.79743, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18241;
        ore += shore * 0.68263;
        thermal -= shoal * 0.08;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.44496, 0.89555);
        float2 offset = local - float2(-0.30438, 0.35250);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39387;
        float radius = length(float2(along * 0.86851, across)) * 2.49651;
        float rim = exp2(-abs(radius - 0.91204) * 29.74364);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30842, 0.66840, core);
        rock -= lip * 0.32334;
        ore += (core - lip) * 0.41399;
        thermal += rim * 0.20161;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.59943, -0.20833, 0.77284);
    float alignment = dot(p, center);
    if (alignment <= 0.82233) return;
    float weight = smoothstep(0.82233, 0.98, alignment);
    const float3 east = float3(-0.79018, 0.00000, -0.61287);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.45351, -0.89125);
        float2 offset = local - float2(-0.17887, -0.39605);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35132;
        float edge = 1.0 - smoothstep(0.25181, 0.94465, abs(along));
        float envelope = edge * exp2(-across * across * 13.04137);
        float shoal = smoothstep(0.27990, 0.77563, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25649;
        ore += shore * 0.41771;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.99137, -0.13107);
        float2 offset = local - float2(0.27732, -0.30724);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24062;
        float edge = 1.0 - smoothstep(0.22584, 0.70454, abs(along));
        float envelope = edge * exp2(-across * across * 24.72885);
        float level = saturate(envelope + field.warp * 0.22738);
        float steps = 3.63453;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23756;
        ore += (level - bench) * 1.93347;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.86184, 0.50718);
        float2 offset = local - float2(-0.39039, -0.21481);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26883;
        float radius = length(float2(along * 0.89391, across)) * 3.80675;
        float rim = exp2(-abs(radius - 0.73407) * 21.77607);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.18128, 0.64327, core);
        rock -= lip * 0.28841;
        ore += (core - lip) * 0.34911;
        thermal += rim * 0.09784;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.14270, -0.29167, -0.94582);
    float alignment = dot(p, center);
    if (alignment <= 0.82376) return;
    float weight = smoothstep(0.82376, 0.98, alignment);
    const float3 east = float3(0.98881, 0.00000, -0.14919);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.58278, 0.81263);
        float2 offset = local - float2(-0.18314, -0.29980);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22000;
        float edge = 1.0 - smoothstep(0.20581, 0.95392, abs(along));
        float envelope = edge * exp2(-across * across * 9.86596);
        float shoal = smoothstep(0.27958, 0.59161, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17779;
        ore += shore * 0.37807;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.87195, 0.48959);
        float2 offset = local - float2(-0.04063, 0.02090);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36966;
        float radius = length(float2(along * 0.90803, across)) * 2.22857;
        float rim = exp2(-abs(radius - 0.67657) * 28.60664);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30521, 0.59752, core);
        rock -= lip * 0.27692;
        ore += (core - lip) * 0.42230;
        thermal += rim * 0.19042;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.25685, -0.96645);
        float2 offset = local - float2(-0.35190, -0.34620);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57271;
        float radius = length(float2(along * 1.26803, across)) * 4.08047;
        float rim = exp2(-abs(radius - 0.59632) * 20.96783);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23441, 0.74248, core);
        rock -= lip * 0.19444;
        ore += (core - lip) * 0.39099;
        thermal += rim * 0.08095;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.68871, -0.37500, 0.62053);
    float alignment = dot(p, center);
    if (alignment <= 0.76290) return;
    float weight = smoothstep(0.76290, 0.98, alignment);
    const float3 east = float3(-0.66938, 0.00000, 0.74292);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.90672, 0.42174);
        float2 offset = local - float2(0.34601, 0.05081);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56362;
        float radius = length(float2(along * 0.93775, across)) * 2.74971;
        float rim = exp2(-abs(radius - 0.62249) * 26.40787);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.31969, 0.65069, core);
        rock -= lip * 0.18319;
        ore += (core - lip) * 0.38384;
        thermal += rim * 0.16649;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.18317, 0.98308);
        float2 offset = local - float2(-0.22955, -0.05089);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20914;
        float edge = 1.0 - smoothstep(0.12090, 0.81313, abs(along));
        float envelope = edge * exp2(-across * across * 27.45698);
        float level = saturate(envelope + field.warp * 0.31613);
        float steps = 3.33610;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20815;
        ore += (level - bench) * 1.51835;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88608, -0.45833, 0.06920);
    float alignment = dot(p, center);
    if (alignment <= 0.82631) return;
    float weight = smoothstep(0.82631, 0.98, alignment);
    const float3 east = float3(-0.07786, 0.00000, -0.99696);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.52681, -0.84998);
        float2 offset = local - float2(0.09922, 0.19342);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35130;
        float radius = length(float2(along * 1.03827, across)) * 3.25012;
        float rim = exp2(-abs(radius - 0.82687) * 24.28877);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.28175, 0.76325, core);
        rock -= lip * 0.27821;
        ore += (core - lip) * 0.43040;
        thermal += rim * 0.13692;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.08023, 0.99678);
        float2 offset = local - float2(-0.46310, -0.31071);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33933;
        float radius = length(float2(along * 0.87302, across)) * 2.72530;
        float rim = exp2(-abs(radius - 0.72988) * 19.37857);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.22645, 0.71161, core);
        rock -= lip * 0.29954;
        ore += (core - lip) * 0.34485;
        thermal += rim * 0.08595;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.87516, -0.48383);
        float2 offset = local - float2(-0.30566, 0.43109);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52686;
        float edge = 1.0 - smoothstep(0.20696, 0.73729, abs(along));
        float envelope = edge * exp2(-across * across * 13.51022);
        float shoal = smoothstep(0.29686, 0.69316, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18755;
        ore += shore * 0.57377;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.82894, -0.55934);
        float2 offset = local - float2(0.38242, -0.43072);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27071;
        float edge = 1.0 - smoothstep(0.21394, 0.63935, abs(along));
        float envelope = edge * exp2(-across * across * 28.64870);
        float level = saturate(envelope + field.warp * 0.16783);
        float steps = 8.03457;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28887;
        ore += (level - bench) * 1.01646;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.53491, -0.54167, -0.64844);
    float alignment = dot(p, center);
    if (alignment <= 0.82476) return;
    float weight = smoothstep(0.82476, 0.98, alignment);
    const float3 east = float3(0.77140, 0.00000, 0.63635);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.68141, -0.73190);
        float2 offset = local - float2(-0.00353, -0.40876);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22423;
        float radius = length(float2(along * 0.98342, across)) * 3.03921;
        float rim = exp2(-abs(radius - 0.68220) * 21.03530);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23884, 0.59490, core);
        rock -= lip * 0.20980;
        ore += (core - lip) * 0.35893;
        thermal += rim * 0.09699;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.99843, 0.05596);
        float2 offset = local - float2(0.10622, 0.25119);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51723;
        float edge = 1.0 - smoothstep(0.17833, 0.79821, abs(along));
        float envelope = edge * exp2(-across * across * 22.51435);
        float level = saturate(envelope + field.warp * 0.28464);
        float steps = 4.34450;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33789;
        ore += (level - bench) * 2.13608;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.08480, -0.62500, 0.77601);
    float alignment = dot(p, center);
    if (alignment <= 0.85474) return;
    float weight = smoothstep(0.85474, 0.98, alignment);
    const float3 east = float3(-0.99408, 0.00000, -0.10863);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-1.00000, 0.00030);
        float2 offset = local - float2(-0.43748, 0.35127);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15101;
        float radius = length(float2(along * 0.89284, across)) * 2.79578;
        float rim = exp2(-abs(radius - 0.65894) * 27.72817);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.33643, 0.55712, core);
        rock -= lip * 0.31004;
        ore += (core - lip) * 0.36920;
        thermal += rim * 0.17678;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.09171, 0.99579);
        float2 offset = local - float2(0.38543, 0.41844);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45014;
        float radius = length(float2(along * 1.11145, across)) * 1.74243;
        float rim = exp2(-abs(radius - 0.92718) * 29.75783);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.16661, 0.66438, core);
        rock -= lip * 0.17687;
        ore += (core - lip) * 0.41939;
        thermal += rim * 0.06172;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.28152, 0.95955);
        float2 offset = local - float2(-0.40189, -0.27942);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09177;
        float edge = 1.0 - smoothstep(0.14201, 0.80349, abs(along));
        float envelope = edge * exp2(-across * across * 24.69033);
        float level = saturate(envelope + field.warp * 0.21991);
        float steps = 5.35101;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33453;
        ore += (level - bench) * 1.54356;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.43805, -0.70833, -0.55351);
    float alignment = dot(p, center);
    if (alignment <= 0.80010) return;
    float weight = smoothstep(0.80010, 0.98, alignment);
    const float3 east = float3(0.78415, 0.00000, -0.62058);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.04079, 0.99917);
        float2 offset = local - float2(-0.31937, 0.38220);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53711;
        float edge = 1.0 - smoothstep(0.16802, 0.74953, abs(along));
        float envelope = edge * exp2(-across * across * 12.38697);
        float level = saturate(envelope + field.warp * 0.27718);
        float steps = 4.50977;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23501;
        ore += (level - bench) * 1.56604;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.56787, 0.82312);
        float2 offset = local - float2(-0.35594, -0.30329);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29041;
        float edge = 1.0 - smoothstep(0.12728, 1.02805, abs(along));
        float envelope = edge * exp2(-across * across * 18.52065);
        float level = saturate(envelope + field.warp * 0.24323);
        float steps = 8.30938;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.15799;
        ore += (level - bench) * 1.53301;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.05825, -0.99830);
        float2 offset = local - float2(0.00046, -0.32205);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15655;
        float edge = 1.0 - smoothstep(0.21244, 0.68424, abs(along));
        float envelope = edge * exp2(-across * across * 27.41662);
        float level = saturate(envelope + field.warp * 0.24483);
        float steps = 4.59776;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29911;
        ore += (level - bench) * 1.18125;
        thermal -= bench * 0.04;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.54850, -0.83615);
        float2 offset = local - float2(0.26783, -0.08145);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56476;
        float edge = 1.0 - smoothstep(0.20887, 0.93791, abs(along));
        float envelope = edge * exp2(-across * across * 8.63071);
        float shoal = smoothstep(0.21887, 0.89563, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.23899;
        ore += shore * 0.51220;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60035, -0.79167, 0.11333);
    float alignment = dot(p, center);
    if (alignment <= 0.76327) return;
    float weight = smoothstep(0.76327, 0.98, alignment);
    const float3 east = float3(-0.18550, 0.00000, 0.98264);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.92856, -0.37119);
        float2 offset = local - float2(-0.06945, 0.07452);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26614;
        float radius = length(float2(along * 1.14791, across)) * 4.11764;
        float rim = exp2(-abs(radius - 0.58580) * 9.32145);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.24046, 0.71218, core);
        rock -= lip * 0.23919;
        ore += (core - lip) * 0.35873;
        thermal += rim * 0.05134;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.21736, -0.97609);
        float2 offset = local - float2(-0.31065, -0.09166);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33215;
        float radius = length(float2(along * 1.25607, across)) * 2.63913;
        float rim = exp2(-abs(radius - 0.90035) * 16.68744);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.25276, 0.67171, core);
        rock -= lip * 0.24913;
        ore += (core - lip) * 0.41923;
        thermal += rim * 0.07226;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.81585, 0.57826);
        float2 offset = local - float2(-0.37788, 0.11117);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09585;
        float edge = 1.0 - smoothstep(0.14037, 0.85136, abs(along));
        float envelope = edge * exp2(-across * across * 17.29366);
        float level = saturate(envelope + field.warp * 0.27233);
        float steps = 5.67646;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14261;
        ore += (level - bench) * 1.45271;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.38889, -0.87500, 0.28834);
    float alignment = dot(p, center);
    if (alignment <= 0.85191) return;
    float weight = smoothstep(0.85191, 0.98, alignment);
    const float3 east = float3(-0.59560, 0.00000, -0.80328);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.41056, -0.91184);
        float2 offset = local - float2(0.08333, -0.04862);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46359;
        float radius = length(float2(along * 1.20808, across)) * 2.76454;
        float rim = exp2(-abs(radius - 0.86227) * 13.18907);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.21502, 0.81601, core);
        rock -= lip * 0.33640;
        ore += (core - lip) * 0.39511;
        thermal += rim * 0.15730;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.89976, 0.43638);
        float2 offset = local - float2(0.10829, 0.43869);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46550;
        float radius = length(float2(along * 0.89842, across)) * 2.70000;
        float rim = exp2(-abs(radius - 0.57620) * 13.03456);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.31419, 0.50752, core);
        rock -= lip * 0.26663;
        ore += (core - lip) * 0.40670;
        thermal += rim * 0.05277;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.62811, 0.77812);
        float2 offset = local - float2(-0.18379, 0.31183);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50362;
        float radius = length(float2(along * 1.07931, across)) * 2.54412;
        float rim = exp2(-abs(radius - 0.83315) * 23.87136);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32728, 0.61776, core);
        rock -= lip * 0.31465;
        ore += (core - lip) * 0.48835;
        thermal += rim * 0.10003;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.05264, -0.95833, -0.28076);
    float alignment = dot(p, center);
    if (alignment <= 0.87581) return;
    float weight = smoothstep(0.87581, 0.98, alignment);
    const float3 east = float3(0.98287, 0.00000, 0.18428);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.78314, -0.62184);
        float2 offset = local - float2(0.25521, 0.34053);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38670;
        float radius = length(float2(along * 1.17037, across)) * 1.54861;
        float rim = exp2(-abs(radius - 0.75803) * 14.24032);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.26790, 0.83121, core);
        rock -= lip * 0.31366;
        ore += (core - lip) * 0.42933;
        thermal += rim * 0.13599;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.90470, -0.42605);
        float2 offset = local - float2(0.37310, 0.30282);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57983;
        float edge = 1.0 - smoothstep(0.15617, 1.04504, abs(along));
        float envelope = edge * exp2(-across * across * 12.78802);
        float level = saturate(envelope + field.warp * 0.21856);
        float steps = 5.24165;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22717;
        ore += (level - bench) * 2.18941;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.55234, 0.83362);
        float2 offset = local - float2(0.23839, -0.18653);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45594;
        float edge = 1.0 - smoothstep(0.25098, 0.97265, abs(along));
        float envelope = edge * exp2(-across * across * 21.42772);
        float level = saturate(envelope + field.warp * 0.18179);
        float steps = 8.47588;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22859;
        ore += (level - bench) * 1.38618;
        thermal -= bench * 0.04;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.15490, 0.98793);
        float2 offset = local - float2(0.14383, -0.34944);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55148;
        float radius = length(float2(along * 1.26018, across)) * 2.44241;
        float rim = exp2(-abs(radius - 0.76617) * 27.06950);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.26884, 0.64006, core);
        rock -= lip * 0.18304;
        ore += (core - lip) * 0.38519;
        thermal += rim * 0.05276;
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
    Field field = sampleField(p, 6.87029);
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
