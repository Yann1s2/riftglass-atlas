// Orison | Karst geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28565, 0.95833, -0.00174);
    float alignment = dot(p, center);
    if (alignment <= 0.83692) return;
    float weight = smoothstep(0.83692, 0.98, alignment);
    const float3 east = float3(0.00610, 0.00000, 0.99998);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.98379, 0.17931);
        float2 offset = local - float2(0.21682, -0.03684);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52233;
        float edge = 1.0 - smoothstep(0.13807, 0.63508, abs(along));
        float envelope = edge * exp2(-across * across * 26.04564);
        float shoal = smoothstep(0.19920, 0.74261, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13888;
        ore += shore * 0.69532;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.76692, 0.64175);
        float2 offset = local - float2(0.34266, 0.31073);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12454;
        float edge = 1.0 - smoothstep(0.26747, 0.70759, abs(along));
        float envelope = edge * exp2(-across * across * 20.93303);
        float level = saturate(envelope + field.warp * 0.27763);
        float steps = 6.84892;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20233;
        ore += (level - bench) * 1.56798;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.00068, 1.00000);
        float2 offset = local - float2(0.24659, -0.28856);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47951;
        float radius = length(float2(along * 1.09844, across)) * 2.40221;
        float rim = exp2(-abs(radius - 0.81030) * 16.97778);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.15203, 0.84682, core);
        rock -= lip * 0.21755;
        ore += (core - lip) * 0.37041;
        thermal += rim * 0.21746;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.86593, -0.50017);
        float2 offset = local - float2(0.11372, -0.30615);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15573;
        float edge = 1.0 - smoothstep(0.14346, 0.82903, abs(along));
        float envelope = edge * exp2(-across * across * 10.07592);
        float shoal = smoothstep(0.27824, 0.62310, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.13166;
        ore += shore * 0.60613;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.32491, 0.87500, 0.35890);
    float alignment = dot(p, center);
    if (alignment <= 0.83767) return;
    float weight = smoothstep(0.83767, 0.98, alignment);
    const float3 east = float3(-0.74134, 0.00000, -0.67113);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.79436, -0.60744);
        float2 offset = local - float2(0.16750, -0.05942);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52271;
        float edge = 1.0 - smoothstep(0.19905, 0.86813, abs(along));
        float envelope = edge * exp2(-across * across * 24.53373);
        float level = saturate(envelope + field.warp * 0.19005);
        float steps = 5.46321;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24225;
        ore += (level - bench) * 1.93989;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.00654, -0.99998);
        float2 offset = local - float2(-0.23026, 0.09346);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11786;
        float edge = 1.0 - smoothstep(0.23559, 1.00620, abs(along));
        float envelope = edge * exp2(-across * across * 28.31889);
        float shoal = smoothstep(0.25896, 0.79437, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17533;
        ore += shore * 0.48308;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.60507, -0.79617);
        float2 offset = local - float2(-0.17716, 0.39751);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29380;
        float edge = 1.0 - smoothstep(0.18194, 0.88368, abs(along));
        float envelope = edge * exp2(-across * across * 9.26369);
        float level = saturate(envelope + field.warp * 0.17387);
        float steps = 3.46102;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.15558;
        ore += (level - bench) * 1.42789;
        thermal -= bench * 0.04;
    }
    // Sink episode 4
    {
        float2 axis = float2(-0.95081, -0.30977);
        float2 offset = local - float2(-0.31925, -0.21240);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22413;
        float radius = length(float2(along * 1.29193, across)) * 3.82924;
        float rim = exp2(-abs(radius - 0.75493) * 24.77407);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.27920, 0.58864, core);
        rock -= lip * 0.35664;
        ore += (core - lip) * 0.50742;
        thermal += rim * 0.07206;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.07930, 0.79167, -0.60578);
    float alignment = dot(p, center);
    if (alignment <= 0.83617) return;
    float weight = smoothstep(0.83617, 0.98, alignment);
    const float3 east = float3(0.99154, 0.00000, 0.12980);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.84224, -0.53911);
        float2 offset = local - float2(-0.45945, 0.10381);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36276;
        float radius = length(float2(along * 0.94227, across)) * 1.75333;
        float rim = exp2(-abs(radius - 0.88390) * 19.96736);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30738, 0.59820, core);
        rock -= lip * 0.14807;
        ore += (core - lip) * 0.41415;
        thermal += rim * 0.16214;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.96854, -0.24887);
        float2 offset = local - float2(0.28405, -0.09665);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46113;
        float radius = length(float2(along * 0.93114, across)) * 2.01673;
        float rim = exp2(-abs(radius - 0.73274) * 16.11229);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34048, 0.52474, core);
        rock -= lip * 0.27403;
        ore += (core - lip) * 0.45622;
        thermal += rim * 0.10653;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.51597, 0.85661);
        float2 offset = local - float2(-0.25683, 0.06084);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08656;
        float edge = 1.0 - smoothstep(0.24676, 0.70545, abs(along));
        float envelope = edge * exp2(-across * across * 19.55201);
        float level = saturate(envelope + field.warp * 0.21437);
        float steps = 4.13364;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28371;
        ore += (level - bench) * 2.26697;
        thermal -= bench * 0.04;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.44766, 0.89420);
        float2 offset = local - float2(-0.07516, 0.37910);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54322;
        float radius = length(float2(along * 0.80634, across)) * 2.48316;
        float rim = exp2(-abs(radius - 0.89493) * 28.82964);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.28737, 0.74475, core);
        rock -= lip * 0.26432;
        ore += (core - lip) * 0.49168;
        thermal += rim * 0.19724;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.36236, 0.70833, 0.60577);
    float alignment = dot(p, center);
    if (alignment <= 0.82327) return;
    float weight = smoothstep(0.82327, 0.98, alignment);
    const float3 east = float3(-0.85818, 0.00000, 0.51335);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.14135, 0.98996);
        float2 offset = local - float2(0.23173, 0.16398);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61858;
        float edge = 1.0 - smoothstep(0.13615, 0.89801, abs(along));
        float envelope = edge * exp2(-across * across * 13.87972);
        float shoal = smoothstep(0.26021, 0.84680, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.23962;
        ore += shore * 0.30570;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-1.00000, 0.00031);
        float2 offset = local - float2(-0.05759, -0.21984);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33915;
        float edge = 1.0 - smoothstep(0.21280, 1.00875, abs(along));
        float envelope = edge * exp2(-across * across * 15.84733);
        float shoal = smoothstep(0.30644, 0.78907, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09791;
        ore += shore * 0.39989;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.91040, -0.41374);
        float2 offset = local - float2(0.35794, -0.23348);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33207;
        float edge = 1.0 - smoothstep(0.26229, 0.63989, abs(along));
        float envelope = edge * exp2(-across * across * 21.29724);
        float level = saturate(envelope + field.warp * 0.31023);
        float steps = 8.38874;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22086;
        ore += (level - bench) * 0.93706;
        thermal -= bench * 0.04;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.43878, -0.89859);
        float2 offset = local - float2(0.39212, -0.05722);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50631;
        float radius = length(float2(along * 1.12468, across)) * 4.18747;
        float rim = exp2(-abs(radius - 0.81963) * 20.89179);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.20421, 0.60239, core);
        rock -= lip * 0.17603;
        ore += (core - lip) * 0.40713;
        thermal += rim * 0.11106;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77644, 0.62500, -0.08070);
    float alignment = dot(p, center);
    if (alignment <= 0.86058) return;
    float weight = smoothstep(0.86058, 0.98, alignment);
    const float3 east = float3(0.10337, 0.00000, -0.99464);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.98722, -0.15939);
        float2 offset = local - float2(0.16047, 0.41950);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18414;
        float radius = length(float2(along * 0.81244, across)) * 3.08666;
        float rim = exp2(-abs(radius - 0.70828) * 27.31448);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.27199, 0.77354, core);
        rock -= lip * 0.32750;
        ore += (core - lip) * 0.30551;
        thermal += rim * 0.06669;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.37138, -0.92848);
        float2 offset = local - float2(-0.24472, 0.43018);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46194;
        float radius = length(float2(along * 0.84349, across)) * 3.61044;
        float rim = exp2(-abs(radius - 0.79928) * 25.55742);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.28448, 0.77609, core);
        rock -= lip * 0.23782;
        ore += (core - lip) * 0.45419;
        thermal += rim * 0.11803;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.12545, 0.99210);
        float2 offset = local - float2(-0.17092, -0.22584);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52785;
        float radius = length(float2(along * 1.06101, across)) * 3.70087;
        float rim = exp2(-abs(radius - 0.74847) * 13.39039);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23731, 0.58071, core);
        rock -= lip * 0.27697;
        ore += (core - lip) * 0.47493;
        thermal += rim * 0.10758;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.65625, 0.54167, -0.52529);
    float alignment = dot(p, center);
    if (alignment <= 0.78429) return;
    float weight = smoothstep(0.78429, 0.98, alignment);
    const float3 east = float3(0.62490, 0.00000, 0.78070);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.35809, 0.93369);
        float2 offset = local - float2(0.11954, 0.00275);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51113;
        float edge = 1.0 - smoothstep(0.28287, 0.93528, abs(along));
        float envelope = edge * exp2(-across * across * 7.99868);
        float level = saturate(envelope + field.warp * 0.36275);
        float steps = 6.15646;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32481;
        ore += (level - bench) * 1.80079;
        thermal -= bench * 0.04;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.90199, -0.43176);
        float2 offset = local - float2(-0.47333, -0.10698);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24843;
        float radius = length(float2(along * 0.90582, across)) * 3.26700;
        float rim = exp2(-abs(radius - 0.63221) * 16.62780);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23894, 0.53724, core);
        rock -= lip * 0.31243;
        ore += (core - lip) * 0.42090;
        thermal += rim * 0.05992;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.75470, -0.65607);
        float2 offset = local - float2(-0.27055, -0.31742);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44376;
        float edge = 1.0 - smoothstep(0.22111, 0.93653, abs(along));
        float envelope = edge * exp2(-across * across * 11.04590);
        float level = saturate(envelope + field.warp * 0.22335);
        float steps = 6.18175;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14423;
        ore += (level - bench) * 1.79508;
        thermal -= bench * 0.04;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.95996, 0.28012);
        float2 offset = local - float2(-0.27061, -0.38149);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54838;
        float edge = 1.0 - smoothstep(0.15171, 0.83271, abs(along));
        float envelope = edge * exp2(-across * across * 14.74777);
        float shoal = smoothstep(0.31046, 0.62951, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.24762;
        ore += shore * 0.30004;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.31458, 0.45833, 0.83125);
    float alignment = dot(p, center);
    if (alignment <= 0.84937) return;
    float weight = smoothstep(0.84937, 0.98, alignment);
    const float3 east = float3(-0.93527, 0.00000, -0.35394);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.87947, 0.47595);
        float2 offset = local - float2(-0.00802, 0.40847);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48314;
        float edge = 1.0 - smoothstep(0.20531, 0.95980, abs(along));
        float envelope = edge * exp2(-across * across * 28.17600);
        float shoal = smoothstep(0.20805, 0.63636, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.24786;
        ore += shore * 0.70224;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.61273, -0.79030);
        float2 offset = local - float2(0.36393, -0.30277);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40358;
        float radius = length(float2(along * 0.81683, across)) * 4.03569;
        float rim = exp2(-abs(radius - 0.77367) * 17.10899);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.30839, 0.50766, core);
        rock -= lip * 0.22333;
        ore += (core - lip) * 0.35340;
        thermal += rim * 0.07282;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.95355, -0.30122);
        float2 offset = local - float2(-0.27478, -0.25995);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38087;
        float radius = length(float2(along * 1.00270, across)) * 2.02698;
        float rim = exp2(-abs(radius - 0.92057) * 24.01387);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.22434, 0.55011, core);
        rock -= lip * 0.29017;
        ore += (core - lip) * 0.40352;
        thermal += rim * 0.05120;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.45995, 0.37500, -0.80487);
    float alignment = dot(p, center);
    if (alignment <= 0.79935) return;
    float weight = smoothstep(0.79935, 0.98, alignment);
    const float3 east = float3(0.86823, 0.00000, -0.49616);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.28316, 0.95907);
        float2 offset = local - float2(0.04044, 0.21366);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42400;
        float radius = length(float2(along * 0.89028, across)) * 2.89780;
        float rim = exp2(-abs(radius - 0.66583) * 9.33631);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.15668, 0.83617, core);
        rock -= lip * 0.36412;
        ore += (core - lip) * 0.44072;
        thermal += rim * 0.15960;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.99567, 0.09294);
        float2 offset = local - float2(0.30060, -0.28264);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33519;
        float edge = 1.0 - smoothstep(0.24935, 0.81704, abs(along));
        float envelope = edge * exp2(-across * across * 24.62932);
        float level = saturate(envelope + field.warp * 0.31800);
        float steps = 3.61926;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16710;
        ore += (level - bench) * 1.96655;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.87543, 0.29167, 0.38542);
    float alignment = dot(p, center);
    if (alignment <= 0.78588) return;
    float weight = smoothstep(0.78588, 0.98, alignment);
    const float3 east = float3(-0.40294, 0.00000, 0.91523);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.52053, -0.85384);
        float2 offset = local - float2(-0.45253, -0.11889);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28224;
        float edge = 1.0 - smoothstep(0.21239, 0.98901, abs(along));
        float envelope = edge * exp2(-across * across * 12.36137);
        float level = saturate(envelope + field.warp * 0.21583);
        float steps = 8.46861;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24980;
        ore += (level - bench) * 1.51547;
        thermal -= bench * 0.04;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.92505, 0.37984);
        float2 offset = local - float2(-0.10099, 0.00192);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08199;
        float radius = length(float2(along * 0.95254, across)) * 3.55936;
        float rim = exp2(-abs(radius - 0.78411) * 17.24607);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32204, 0.64266, core);
        rock -= lip * 0.35718;
        ore += (core - lip) * 0.37473;
        thermal += rim * 0.10290;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.83512, -0.55007);
        float2 offset = local - float2(-0.26401, -0.35143);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23377;
        float radius = length(float2(along * 1.19003, across)) * 4.08543;
        float rim = exp2(-abs(radius - 0.92919) * 25.99191);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.28651, 0.71087, core);
        rock -= lip * 0.16955;
        ore += (core - lip) * 0.33265;
        thermal += rim * 0.18476;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.08790, -0.99613);
        float2 offset = local - float2(-0.37176, -0.08457);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51832;
        float edge = 1.0 - smoothstep(0.25949, 0.91623, abs(along));
        float envelope = edge * exp2(-across * across * 17.59968);
        float shoal = smoothstep(0.30785, 0.71247, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09265;
        ore += shore * 0.61119;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.84930, 0.20833, 0.48506);
    float alignment = dot(p, center);
    if (alignment <= 0.86527) return;
    float weight = smoothstep(0.86527, 0.98, alignment);
    const float3 east = float3(-0.49594, 0.00000, -0.86836);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.44606, 0.89500);
        float2 offset = local - float2(-0.37323, 0.33305);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11913;
        float radius = length(float2(along * 0.92353, across)) * 2.04905;
        float rim = exp2(-abs(radius - 0.83066) * 8.79182);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.19763, 0.52103, core);
        rock -= lip * 0.14054;
        ore += (core - lip) * 0.39157;
        thermal += rim * 0.11230;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.89436, 0.44735);
        float2 offset = local - float2(0.12457, -0.22664);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36287;
        float radius = length(float2(along * 1.14982, across)) * 1.75258;
        float rim = exp2(-abs(radius - 0.66979) * 13.37140);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.25836, 0.51457, core);
        rock -= lip * 0.33729;
        ore += (core - lip) * 0.42783;
        thermal += rim * 0.15157;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.43780, -0.89907);
        float2 offset = local - float2(-0.23327, 0.26124);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63836;
        float radius = length(float2(along * 0.94798, across)) * 2.72229;
        float rim = exp2(-abs(radius - 0.70459) * 22.09204);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.28749, 0.69851, core);
        rock -= lip * 0.30238;
        ore += (core - lip) * 0.43416;
        thermal += rim * 0.09293;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.42816, 0.12500, -0.89501);
    float alignment = dot(p, center);
    if (alignment <= 0.84683) return;
    float weight = smoothstep(0.84683, 0.98, alignment);
    const float3 east = float3(0.90209, 0.00000, 0.43155);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.70923, 0.70498);
        float2 offset = local - float2(-0.28833, 0.32981);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42694;
        float radius = length(float2(along * 1.20386, across)) * 1.93381;
        float rim = exp2(-abs(radius - 0.92772) * 22.83914);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.16539, 0.80271, core);
        rock -= lip * 0.17115;
        ore += (core - lip) * 0.33623;
        thermal += rim * 0.11495;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.79272, -0.60959);
        float2 offset = local - float2(0.11922, -0.31624);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47520;
        float radius = length(float2(along * 0.95271, across)) * 2.68142;
        float rim = exp2(-abs(radius - 0.73667) * 29.04633);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23139, 0.75305, core);
        rock -= lip * 0.18870;
        ore += (core - lip) * 0.33084;
        thermal += rim * 0.07649;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.38981, -0.92090);
        float2 offset = local - float2(0.11570, -0.22383);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28969;
        float edge = 1.0 - smoothstep(0.25377, 1.04059, abs(along));
        float envelope = edge * exp2(-across * across * 11.03881);
        float shoal = smoothstep(0.31448, 0.73107, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.11035;
        ore += shore * 0.50690;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.25111, 0.04167, 0.96706);
    float alignment = dot(p, center);
    if (alignment <= 0.78267) return;
    float weight = smoothstep(0.78267, 0.98, alignment);
    const float3 east = float3(-0.96790, 0.00000, 0.25133);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.66227, -0.74927);
        float2 offset = local - float2(-0.06845, -0.17287);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44431;
        float edge = 1.0 - smoothstep(0.18241, 0.71259, abs(along));
        float envelope = edge * exp2(-across * across * 10.51155);
        float shoal = smoothstep(0.23412, 0.84485, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.22396;
        ore += shore * 0.39709;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.94861, -0.31643);
        float2 offset = local - float2(0.12656, 0.04280);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50283;
        float edge = 1.0 - smoothstep(0.14005, 0.83596, abs(along));
        float envelope = edge * exp2(-across * across * 20.86704);
        float level = saturate(envelope + field.warp * 0.33430);
        float steps = 7.13355;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27120;
        ore += (level - bench) * 2.11439;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.83410, -0.04167, -0.55004);
    float alignment = dot(p, center);
    if (alignment <= 0.82250) return;
    float weight = smoothstep(0.82250, 0.98, alignment);
    const float3 east = float3(0.55052, 0.00000, -0.83482);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.87531, 0.48356);
        float2 offset = local - float2(-0.44330, 0.30947);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25592;
        float edge = 1.0 - smoothstep(0.18597, 0.81319, abs(along));
        float envelope = edge * exp2(-across * across * 24.84833);
        float shoal = smoothstep(0.21783, 0.64108, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15085;
        ore += shore * 0.37679;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.99822, 0.05971);
        float2 offset = local - float2(-0.24686, -0.02270);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45167;
        float radius = length(float2(along * 1.11508, across)) * 1.71388;
        float rim = exp2(-abs(radius - 0.73377) * 28.29760);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.27959, 0.72760, core);
        rock -= lip * 0.18635;
        ore += (core - lip) * 0.34955;
        thermal += rim * 0.17510;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.83332, 0.55279);
        float2 offset = local - float2(0.04442, 0.13995);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34053;
        float edge = 1.0 - smoothstep(0.13242, 0.69190, abs(along));
        float envelope = edge * exp2(-across * across * 20.71432);
        float shoal = smoothstep(0.26602, 0.87265, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.22232;
        ore += shore * 0.70360;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.93630, -0.12500, -0.32820);
    float alignment = dot(p, center);
    if (alignment <= 0.86284) return;
    float weight = smoothstep(0.86284, 0.98, alignment);
    const float3 east = float3(0.33080, 0.00000, 0.94370);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.89889, 0.43818);
        float2 offset = local - float2(0.26476, -0.07194);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19812;
        float radius = length(float2(along * 0.96116, across)) * 3.51412;
        float rim = exp2(-abs(radius - 0.79150) * 12.81444);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.33486, 0.63216, core);
        rock -= lip * 0.26028;
        ore += (core - lip) * 0.48783;
        thermal += rim * 0.10587;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.46354, 0.88608);
        float2 offset = local - float2(-0.33881, 0.08242);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26685;
        float edge = 1.0 - smoothstep(0.15648, 1.03087, abs(along));
        float envelope = edge * exp2(-across * across * 26.25819);
        float shoal = smoothstep(0.22444, 0.60934, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25582;
        ore += shore * 0.52552;
        thermal -= shoal * 0.08;
    }
    // Sink episode 3
    {
        float2 axis = float2(0.98059, 0.19606);
        float2 offset = local - float2(0.30729, 0.00121);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10806;
        float radius = length(float2(along * 1.16679, across)) * 2.30034;
        float rim = exp2(-abs(radius - 0.88190) * 21.31045);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34806, 0.77714, core);
        rock -= lip * 0.34269;
        ore += (core - lip) * 0.37288;
        thermal += rim * 0.06555;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.50767, -0.20833, 0.83598);
    float alignment = dot(p, center);
    if (alignment <= 0.77411) return;
    float weight = smoothstep(0.77411, 0.98, alignment);
    const float3 east = float3(-0.85474, 0.00000, -0.51906);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.45934, -0.88826);
        float2 offset = local - float2(0.05621, -0.34848);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37341;
        float radius = length(float2(along * 1.23656, across)) * 4.06498;
        float rim = exp2(-abs(radius - 0.57166) * 29.98606);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.24780, 0.61514, core);
        rock -= lip * 0.23278;
        ore += (core - lip) * 0.31590;
        thermal += rim * 0.10148;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.46186, -0.88695);
        float2 offset = local - float2(-0.12531, -0.00814);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62650;
        float edge = 1.0 - smoothstep(0.26777, 0.90657, abs(along));
        float envelope = edge * exp2(-across * across * 16.78708);
        float level = saturate(envelope + field.warp * 0.25235);
        float steps = 4.33717;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22466;
        ore += (level - bench) * 1.03368;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.13298, -0.29167, -0.94723);
    float alignment = dot(p, center);
    if (alignment <= 0.77680) return;
    float weight = smoothstep(0.77680, 0.98, alignment);
    const float3 east = float3(0.99029, 0.00000, -0.13903);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.72526, 0.68848);
        float2 offset = local - float2(-0.07551, 0.13071);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23514;
        float radius = length(float2(along * 1.29909, across)) * 2.07225;
        float rim = exp2(-abs(radius - 0.86321) * 18.78201);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23509, 0.53298, core);
        rock -= lip * 0.24800;
        ore += (core - lip) * 0.44163;
        thermal += rim * 0.11866;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.26827, -0.96334);
        float2 offset = local - float2(0.20487, 0.23800);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44226;
        float radius = length(float2(along * 0.84111, across)) * 2.62205;
        float rim = exp2(-abs(radius - 0.55182) * 28.46616);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.16447, 0.81466, core);
        rock -= lip * 0.29364;
        ore += (core - lip) * 0.45843;
        thermal += rim * 0.19259;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.96990, -0.24350);
        float2 offset = local - float2(0.47382, 0.00199);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61815;
        float edge = 1.0 - smoothstep(0.23008, 0.75030, abs(along));
        float envelope = edge * exp2(-across * across * 28.97195);
        float shoal = smoothstep(0.25198, 0.72940, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.19055;
        ore += shore * 0.52444;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.72950, -0.37500, 0.57201);
    float alignment = dot(p, center);
    if (alignment <= 0.81137) return;
    float weight = smoothstep(0.81137, 0.98, alignment);
    const float3 east = float3(-0.61704, 0.00000, 0.78693);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.56429, -0.82558);
        float2 offset = local - float2(0.26692, 0.20147);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24527;
        float edge = 1.0 - smoothstep(0.15888, 0.96957, abs(along));
        float envelope = edge * exp2(-across * across * 23.61736);
        float shoal = smoothstep(0.22865, 0.84162, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.10398;
        ore += shore * 0.33482;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.81484, -0.57969);
        float2 offset = local - float2(0.21026, 0.13556);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27270;
        float edge = 1.0 - smoothstep(0.21874, 0.95738, abs(along));
        float envelope = edge * exp2(-across * across * 26.93827);
        float level = saturate(envelope + field.warp * 0.14335);
        float steps = 5.95506;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28901;
        ore += (level - bench) * 1.91541;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88424, -0.45833, 0.08969);
    float alignment = dot(p, center);
    if (alignment <= 0.81510) return;
    float weight = smoothstep(0.81510, 0.98, alignment);
    const float3 east = float3(-0.10092, 0.00000, -0.99489);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.48498, -0.87453);
        float2 offset = local - float2(0.20219, -0.36161);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41107;
        float edge = 1.0 - smoothstep(0.13889, 1.02585, abs(along));
        float envelope = edge * exp2(-across * across * 25.08984);
        float level = saturate(envelope + field.warp * 0.36068);
        float steps = 5.18293;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31683;
        ore += (level - bench) * 2.31359;
        thermal -= bench * 0.04;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.45017, -0.89294);
        float2 offset = local - float2(-0.27331, -0.46993);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27441;
        float radius = length(float2(along * 1.02447, across)) * 2.64052;
        float rim = exp2(-abs(radius - 0.65017) * 9.99398);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.26598, 0.69185, core);
        rock -= lip * 0.21530;
        ore += (core - lip) * 0.37537;
        thermal += rim * 0.11466;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.86693, 0.49842);
        float2 offset = local - float2(-0.10970, 0.17410);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48108;
        float radius = length(float2(along * 1.05549, across)) * 1.85483;
        float rim = exp2(-abs(radius - 0.68633) * 24.52588);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32366, 0.66747, core);
        rock -= lip * 0.30529;
        ore += (core - lip) * 0.46395;
        thermal += rim * 0.11625;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.62282, 0.78237);
        float2 offset = local - float2(0.23339, 0.12517);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08133;
        float radius = length(float2(along * 0.84735, across)) * 3.67319;
        float rim = exp2(-abs(radius - 0.73277) * 22.24361);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.23952, 0.65037, core);
        rock -= lip * 0.22045;
        ore += (core - lip) * 0.46081;
        thermal += rim * 0.14707;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.52965, -0.54167, -0.65274);
    float alignment = dot(p, center);
    if (alignment <= 0.84040) return;
    float weight = smoothstep(0.84040, 0.98, alignment);
    const float3 east = float3(0.77653, 0.00000, 0.63009);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.99612, -0.08797);
        float2 offset = local - float2(0.46416, 0.20542);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52624;
        float edge = 1.0 - smoothstep(0.22753, 0.89775, abs(along));
        float envelope = edge * exp2(-across * across * 10.98086);
        float shoal = smoothstep(0.29314, 0.74325, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.19989;
        ore += shore * 0.35816;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.30968, 0.95084);
        float2 offset = local - float2(0.24952, -0.25968);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46380;
        float radius = length(float2(along * 1.18970, across)) * 1.86958;
        float rim = exp2(-abs(radius - 0.57215) * 27.48830);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34985, 0.53087, core);
        rock -= lip * 0.27551;
        ore += (core - lip) * 0.37917;
        thermal += rim * 0.10642;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.48414, -0.87499);
        float2 offset = local - float2(-0.01064, 0.09970);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55866;
        float radius = length(float2(along * 1.24104, across)) * 3.51429;
        float rim = exp2(-abs(radius - 0.56048) * 30.09519);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.28571, 0.73778, core);
        rock -= lip * 0.35680;
        ore += (core - lip) * 0.36210;
        thermal += rim * 0.18334;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.12487, 0.99217);
        float2 offset = local - float2(-0.11825, 0.18264);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38749;
        float radius = length(float2(along * 1.27095, across)) * 1.66012;
        float rim = exp2(-abs(radius - 0.64569) * 12.46799);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.25260, 0.74784, core);
        rock -= lip * 0.33387;
        ore += (core - lip) * 0.49730;
        thermal += rim * 0.10669;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.02516, -0.62500, 0.78022);
    float alignment = dot(p, center);
    if (alignment <= 0.80928) return;
    float weight = smoothstep(0.80928, 0.98, alignment);
    const float3 east = float3(-0.99948, 0.00000, -0.03223);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(1.00000, 0.00219);
        float2 offset = local - float2(-0.40665, -0.25139);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22069;
        float edge = 1.0 - smoothstep(0.23957, 0.73569, abs(along));
        float envelope = edge * exp2(-across * across * 8.18205);
        float shoal = smoothstep(0.31181, 0.81810, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25024;
        ore += shore * 0.58909;
        thermal -= shoal * 0.08;
    }
    // Sink episode 2
    {
        float2 axis = float2(0.22099, -0.97528);
        float2 offset = local - float2(-0.30807, 0.34789);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44860;
        float radius = length(float2(along * 1.16551, across)) * 3.24454;
        float rim = exp2(-abs(radius - 0.58676) * 20.01438);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.20534, 0.68490, core);
        rock -= lip * 0.15783;
        ore += (core - lip) * 0.34968;
        thermal += rim * 0.14217;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.99154, 0.12984);
        float2 offset = local - float2(0.45093, -0.22673);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46122;
        float edge = 1.0 - smoothstep(0.28936, 0.65135, abs(along));
        float envelope = edge * exp2(-across * across * 20.65535);
        float shoal = smoothstep(0.25038, 0.64089, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09376;
        ore += shore * 0.40271;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.40469, -0.70833, -0.57835);
    float alignment = dot(p, center);
    if (alignment <= 0.76160) return;
    float weight = smoothstep(0.76160, 0.98, alignment);
    const float3 east = float3(0.81934, 0.00000, -0.57331);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.40705, -0.91341);
        float2 offset = local - float2(0.31754, -0.44725);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53480;
        float radius = length(float2(along * 0.92465, across)) * 2.89177;
        float rim = exp2(-abs(radius - 0.63244) * 16.77888);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.19590, 0.56105, core);
        rock -= lip * 0.34871;
        ore += (core - lip) * 0.34235;
        thermal += rim * 0.21084;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.99962, -0.02763);
        float2 offset = local - float2(0.18900, 0.28341);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09590;
        float edge = 1.0 - smoothstep(0.18559, 0.64588, abs(along));
        float envelope = edge * exp2(-across * across * 13.62968);
        float level = saturate(envelope + field.warp * 0.17568);
        float steps = 5.08308;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29358;
        ore += (level - bench) * 2.09732;
        thermal -= bench * 0.04;
    }
    // Sink episode 3
    {
        float2 axis = float2(-0.98914, -0.14699);
        float2 offset = local - float2(-0.01941, 0.24611);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55741;
        float radius = length(float2(along * 1.03307, across)) * 3.51092;
        float rim = exp2(-abs(radius - 0.78551) * 23.95555);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.34476, 0.59801, core);
        rock -= lip * 0.29641;
        ore += (core - lip) * 0.43872;
        thermal += rim * 0.21220;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.84183, 0.53974);
        float2 offset = local - float2(0.21750, -0.00389);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48463;
        float edge = 1.0 - smoothstep(0.26611, 0.84441, abs(along));
        float envelope = edge * exp2(-across * across * 25.02760);
        float shoal = smoothstep(0.24267, 0.83817, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.16239;
        ore += shore * 0.30205;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.59728, -0.79167, 0.12853);
    float alignment = dot(p, center);
    if (alignment <= 0.77174) return;
    float weight = smoothstep(0.77174, 0.98, alignment);
    const float3 east = float3(-0.21037, 0.00000, 0.97762);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(0.85724, 0.51492);
        float2 offset = local - float2(-0.19270, -0.02300);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62736;
        float radius = length(float2(along * 1.17926, across)) * 3.52200;
        float rim = exp2(-abs(radius - 0.76465) * 22.14264);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.33328, 0.67232, core);
        rock -= lip * 0.25553;
        ore += (core - lip) * 0.37584;
        thermal += rim * 0.11414;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.87929, -0.47629);
        float2 offset = local - float2(0.39414, 0.11695);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36986;
        float edge = 1.0 - smoothstep(0.25560, 0.79826, abs(along));
        float envelope = edge * exp2(-across * across * 9.96165);
        float level = saturate(envelope + field.warp * 0.20029);
        float steps = 7.18184;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17369;
        ore += (level - bench) * 2.27559;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.07365, -0.99728);
        float2 offset = local - float2(-0.26717, 0.39224);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13207;
        float edge = 1.0 - smoothstep(0.27599, 0.95252, abs(along));
        float envelope = edge * exp2(-across * across * 10.17617);
        float level = saturate(envelope + field.warp * 0.21525);
        float steps = 8.85110;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16066;
        ore += (level - bench) * 1.52178;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.42042, -0.87500, 0.24004);
    float alignment = dot(p, center);
    if (alignment <= 0.78206) return;
    float weight = smoothstep(0.78206, 0.98, alignment);
    const float3 east = float3(-0.49583, 0.00000, -0.86842);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.49509, -0.86884);
        float2 offset = local - float2(-0.33587, -0.40222);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51439;
        float radius = length(float2(along * 0.95100, across)) * 3.85231;
        float rim = exp2(-abs(radius - 0.60844) * 23.78001);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.24244, 0.69174, core);
        rock -= lip * 0.32232;
        ore += (core - lip) * 0.46728;
        thermal += rim * 0.10237;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.56676, 0.82389);
        float2 offset = local - float2(-0.32191, 0.07567);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62525;
        float edge = 1.0 - smoothstep(0.23551, 0.93596, abs(along));
        float envelope = edge * exp2(-across * across * 16.18794);
        float level = saturate(envelope + field.warp * 0.24028);
        float steps = 6.22171;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21497;
        ore += (level - bench) * 1.30482;
        thermal -= bench * 0.04;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.94112, -0.33807);
        float2 offset = local - float2(0.10676, -0.43504);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35678;
        float edge = 1.0 - smoothstep(0.21658, 0.76949, abs(along));
        float envelope = edge * exp2(-across * across * 17.96847);
        float shoal = smoothstep(0.23530, 0.83600, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20427;
        ore += shore * 0.65879;
        thermal -= shoal * 0.08;
    }
    // Sink episode 4
    {
        float2 axis = float2(0.89647, -0.44311);
        float2 offset = local - float2(0.35440, 0.47384);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20546;
        float radius = length(float2(along * 1.25101, across)) * 3.01688;
        float rim = exp2(-abs(radius - 0.84046) * 25.43643);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.25013, 0.77642, core);
        rock -= lip * 0.16394;
        ore += (core - lip) * 0.39840;
        thermal += rim * 0.20738;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.08979, -0.95833, -0.27117);
    float alignment = dot(p, center);
    if (alignment <= 0.80172) return;
    float weight = smoothstep(0.80172, 0.98, alignment);
    const float3 east = float3(0.94931, 0.00000, 0.31435);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Sink episode 1
    {
        float2 axis = float2(-0.74921, 0.66233);
        float2 offset = local - float2(0.36109, 0.10506);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26273;
        float radius = length(float2(along * 1.08592, across)) * 1.73096;
        float rim = exp2(-abs(radius - 0.66387) * 20.75442);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.16554, 0.55410, core);
        rock -= lip * 0.32128;
        ore += (core - lip) * 0.35797;
        thermal += rim * 0.17378;
    }
    // Sink episode 2
    {
        float2 axis = float2(-0.04120, 0.99915);
        float2 offset = local - float2(-0.22609, 0.42014);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59622;
        float radius = length(float2(along * 1.14612, across)) * 4.10877;
        float rim = exp2(-abs(radius - 0.66489) * 8.55664);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float lip = smoothstep(0.32442, 0.66028, core);
        rock -= lip * 0.34816;
        ore += (core - lip) * 0.43908;
        thermal += rim * 0.18577;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.01373, -0.99991);
        float2 offset = local - float2(0.04068, 0.32760);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32324;
        float edge = 1.0 - smoothstep(0.17040, 0.97643, abs(along));
        float envelope = edge * exp2(-across * across * 7.71285);
        float level = saturate(envelope + field.warp * 0.16449);
        float steps = 7.12829;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14755;
        ore += (level - bench) * 1.49609;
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
    Field field = sampleField(p, 14.98349);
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
