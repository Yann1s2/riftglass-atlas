// Fumar | Volcanic geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28564, 0.95833, -0.00290);
    float alignment = dot(p, center);
    if (alignment <= 0.87587) return;
    float weight = smoothstep(0.87587, 0.98, alignment);
    const float3 east = float3(0.01017, 0.00000, 0.99995);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.83082, -0.55654);
        float2 offset = local - float2(0.32469, -0.44109);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51003;
        float radius = length(float2(along * 1.02988, across)) * 2.70516;
        float rim = exp2(-abs(radius - 0.76286) * 16.23900);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.17053);
        rock += cone * 0.39179 - core * core * 0.18675;
        ore -= cone * 0.30698;
        thermal += core * core * 0.72019 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.44468, 0.89569);
        float2 offset = local - float2(0.46611, -0.27417);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19455;
        float radius = length(float2(along * 0.82382, across)) * 3.73551;
        float rim = exp2(-abs(radius - 0.88058) * 11.34801);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.66197);
        rock += cone * 0.34649 - core * core * 0.31451;
        ore -= cone * 0.39392;
        thermal += core * core * 0.84044 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.35691, 0.87500, 0.32710);
    float alignment = dot(p, center);
    if (alignment <= 0.86186) return;
    float weight = smoothstep(0.86186, 0.98, alignment);
    const float3 east = float3(-0.67565, 0.00000, -0.73722);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.43119, 0.90226);
        float2 offset = local - float2(-0.04529, -0.26897);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26073;
        float radius = length(float2(along * 0.82985, across)) * 3.87040;
        float rim = exp2(-abs(radius - 0.80670) * 20.27387);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.87938);
        rock += cone * 0.29158 - core * core * 0.31249;
        ore -= cone * 0.22027;
        thermal += core * core * 0.40331 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.11998, -0.99278);
        float2 offset = local - float2(-0.37836, 0.44734);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26671;
        float radius = length(float2(along * 0.92421, across)) * 3.27866;
        float rim = exp2(-abs(radius - 0.92120) * 22.02051);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07448 - core * 0.32977;
        ore += rim * 0.23680 + core * field.grain * 0.08;
        thermal -= core * 0.08748;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.99943, -0.03380);
        float2 offset = local - float2(0.20366, -0.25041);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17129;
        float radius = length(float2(along * 0.85940, across)) * 1.94977;
        float rim = exp2(-abs(radius - 0.90460) * 21.23563);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11343 - core * 0.12341;
        ore += rim * 0.23439 + core * field.grain * 0.08;
        thermal -= core * 0.09060;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.01471, 0.79167, -0.61078);
    float alignment = dot(p, center);
    if (alignment <= 0.86760) return;
    float weight = smoothstep(0.86760, 0.98, alignment);
    const float3 east = float3(0.99971, 0.00000, -0.02408);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.24611, 0.96924);
        float2 offset = local - float2(0.07295, 0.05333);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24558;
        float edge = 1.0 - smoothstep(0.28973, 0.77937, abs(along));
        float envelope = edge * exp2(-across * across * 8.40234);
        float seam = edge * exp2(-abs(across) * 56.45182);
        float slip = tanh(across * 16.51941) * envelope;
        rock += slip * 0.16986 - seam * 0.11777;
        ore += seam * 0.44799;
        thermal += seam * 0.44478;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.95225, 0.30532);
        float2 offset = local - float2(-0.24944, -0.10472);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54325;
        float radius = length(float2(along * 0.84416, across)) * 4.16675;
        float rim = exp2(-abs(radius - 0.67942) * 14.78910);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.41914);
        rock += cone * 0.33054 - core * core * 0.40798;
        ore -= cone * 0.27732;
        thermal += core * core * 0.91495 + rim * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.59072, 0.80688);
        float2 offset = local - float2(0.00658, -0.03263);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49902;
        float edge = 1.0 - smoothstep(0.19613, 0.89760, abs(along));
        float envelope = edge * exp2(-across * across * 21.36574);
        float seam = edge * exp2(-abs(across) * 45.71643);
        float slip = tanh(across * 15.63666) * envelope;
        rock += slip * 0.09266 - seam * 0.12618;
        ore += seam * 0.48159;
        thermal += seam * 0.52033;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.51941, 0.85452);
        float2 offset = local - float2(0.38272, -0.44769);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52012;
        float edge = 1.0 - smoothstep(0.25589, 0.77895, abs(along));
        float envelope = edge * exp2(-across * across * 20.11637);
        float seam = edge * exp2(-abs(across) * 24.19071);
        float slip = tanh(across * 16.54942) * envelope;
        rock += slip * 0.14439 - seam * 0.11784;
        ore += seam * 0.36994;
        thermal += seam * 0.43038;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.47149, 0.70833, 0.52532);
    float alignment = dot(p, center);
    if (alignment <= 0.78240) return;
    float weight = smoothstep(0.78240, 0.98, alignment);
    const float3 east = float3(-0.74420, 0.00000, 0.66795);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.45828, 0.88881);
        float2 offset = local - float2(0.17157, -0.42220);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08041;
        float radius = length(float2(along * 1.27421, across)) * 2.03338;
        float rim = exp2(-abs(radius - 0.68752) * 22.90464);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.13838);
        rock += cone * 0.38915 - core * core * 0.33921;
        ore -= cone * 0.19384;
        thermal += core * core * 0.48332 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.55282, -0.83330);
        float2 offset = local - float2(-0.45110, 0.22372);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62125;
        float radius = length(float2(along * 0.97972, across)) * 2.82751;
        float rim = exp2(-abs(radius - 0.76564) * 9.53393);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.36875);
        rock += cone * 0.36537 - core * core * 0.33075;
        ore -= cone * 0.27902;
        thermal += core * core * 0.69725 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.51529, -0.85702);
        float2 offset = local - float2(0.01040, 0.05517);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37200;
        float radius = length(float2(along * 1.11717, across)) * 3.63811;
        float rim = exp2(-abs(radius - 0.89562) * 20.22213);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.74770);
        rock += cone * 0.54132 - core * core * 0.19449;
        ore -= cone * 0.36959;
        thermal += core * core * 0.44279 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77201, 0.62500, -0.11567);
    float alignment = dot(p, center);
    if (alignment <= 0.86411) return;
    float weight = smoothstep(0.86411, 0.98, alignment);
    const float3 east = float3(0.14817, 0.00000, -0.98896);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.70879, -0.70542);
        float2 offset = local - float2(-0.28577, -0.09696);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63109;
        float edge = 1.0 - smoothstep(0.28449, 0.74700, abs(along));
        float envelope = edge * exp2(-across * across * 24.16545);
        float seam = edge * exp2(-abs(across) * 39.26948);
        float slip = tanh(across * 14.66213) * envelope;
        rock += slip * 0.06835 - seam * 0.19299;
        ore += seam * 0.54780;
        thermal += seam * 0.26832;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.64318, 0.76572);
        float2 offset = local - float2(0.06333, -0.18907);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59961;
        float radius = length(float2(along * 0.87785, across)) * 3.47590;
        float rim = exp2(-abs(radius - 0.71666) * 19.34017);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.64035);
        rock += cone * 0.51776 - core * core * 0.19979;
        ore -= cone * 0.14168;
        thermal += core * core * 0.86650 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.65710, 0.54167, -0.52423);
    float alignment = dot(p, center);
    if (alignment <= 0.78370) return;
    float weight = smoothstep(0.78370, 0.98, alignment);
    const float3 east = float3(0.62365, 0.00000, 0.78171);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.65755, -0.75341);
        float2 offset = local - float2(-0.22378, -0.38074);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28050;
        float radius = length(float2(along * 1.11069, across)) * 1.63487;
        float rim = exp2(-abs(radius - 0.66030) * 8.09876);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17279 - core * 0.16006;
        ore += rim * 0.13971 + core * field.grain * 0.08;
        thermal -= core * 0.13818;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.69508, -0.71893);
        float2 offset = local - float2(0.22685, 0.32354);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17813;
        float radius = length(float2(along * 1.01450, across)) * 2.31201;
        float rim = exp2(-abs(radius - 0.66737) * 9.78418);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07243 - core * 0.31626;
        ore += rim * 0.13213 + core * field.grain * 0.08;
        thermal -= core * 0.15911;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.99409, -0.10853);
        float2 offset = local - float2(0.41464, 0.01093);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42796;
        float radius = length(float2(along * 0.90769, across)) * 1.64809;
        float rim = exp2(-abs(radius - 0.68290) * 25.47328);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.15719);
        rock += cone * 0.39714 - core * core * 0.25744;
        ore -= cone * 0.30840;
        thermal += core * core * 0.62018 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.50253, 0.86456);
        float2 offset = local - float2(0.40008, 0.10297);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44632;
        float radius = length(float2(along * 1.23159, across)) * 2.06346;
        float rim = exp2(-abs(radius - 0.91498) * 15.53617);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.41336);
        rock += cone * 0.34537 - core * core * 0.33008;
        ore -= cone * 0.18664;
        thermal += core * core * 0.46767 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.27461, 0.45833, 0.84529);
    float alignment = dot(p, center);
    if (alignment <= 0.83697) return;
    float weight = smoothstep(0.83697, 0.98, alignment);
    const float3 east = float3(-0.95107, 0.00000, -0.30898);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.99957, 0.02933);
        float2 offset = local - float2(0.10608, 0.34326);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27922;
        float edge = 1.0 - smoothstep(0.17040, 1.04520, abs(along));
        float envelope = edge * exp2(-across * across * 14.06879);
        float seam = edge * exp2(-abs(across) * 47.56075);
        float slip = tanh(across * 20.60100) * envelope;
        rock += slip * 0.12081 - seam * 0.12600;
        ore += seam * 0.38797;
        thermal += seam * 0.62654;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.70216, 0.71202);
        float2 offset = local - float2(0.13440, -0.05071);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59757;
        float radius = length(float2(along * 0.84220, across)) * 2.97163;
        float rim = exp2(-abs(radius - 0.91637) * 22.02784);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15524 - core * 0.29150;
        ore += rim * 0.22762 + core * field.grain * 0.08;
        thermal -= core * 0.13743;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.92649, 0.37632);
        float2 offset = local - float2(0.10511, 0.33982);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12420;
        float radius = length(float2(along * 0.96992, across)) * 3.70630;
        float rim = exp2(-abs(radius - 0.57622) * 20.19699);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.55022);
        rock += cone * 0.58950 - core * core * 0.32205;
        ore -= cone * 0.27555;
        thermal += core * core * 0.73476 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.36496, 0.37500, -0.85216);
    float alignment = dot(p, center);
    if (alignment <= 0.81048) return;
    float weight = smoothstep(0.81048, 0.98, alignment);
    const float3 east = float3(0.91924, 0.00000, -0.39369);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.93200, 0.36246);
        float2 offset = local - float2(0.37188, -0.39684);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08934;
        float radius = length(float2(along * 1.16391, across)) * 2.41730;
        float rim = exp2(-abs(radius - 0.76369) * 8.23089);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.04531);
        rock += cone * 0.31157 - core * core * 0.24156;
        ore -= cone * 0.11768;
        thermal += core * core * 0.88171 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.75379, -0.65712);
        float2 offset = local - float2(0.37403, 0.29005);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33815;
        float radius = length(float2(along * 0.87594, across)) * 2.39177;
        float rim = exp2(-abs(radius - 0.62985) * 9.36381);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.42931);
        rock += cone * 0.46893 - core * core * 0.39439;
        ore -= cone * 0.12684;
        thermal += core * core * 0.91634 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.85536, 0.29167, 0.42813);
    float alignment = dot(p, center);
    if (alignment <= 0.85622) return;
    float weight = smoothstep(0.85622, 0.98, alignment);
    const float3 east = float3(-0.44759, 0.00000, 0.89424);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.98706, -0.16037);
        float2 offset = local - float2(-0.42994, 0.33530);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57193;
        float edge = 1.0 - smoothstep(0.15051, 0.72910, abs(along));
        float envelope = edge * exp2(-across * across * 7.78447);
        float seam = edge * exp2(-abs(across) * 27.99279);
        float slip = tanh(across * 20.98273) * envelope;
        rock += slip * 0.12752 - seam * 0.19963;
        ore += seam * 0.28865;
        thermal += seam * 0.71576;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.40639, 0.91370);
        float2 offset = local - float2(-0.46642, 0.44024);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12707;
        float radius = length(float2(along * 0.82249, across)) * 2.91419;
        float rim = exp2(-abs(radius - 0.73735) * 30.18627);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.56709);
        rock += cone * 0.28092 - core * core * 0.32369;
        ore -= cone * 0.44755;
        thermal += core * core * 0.79702 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.75884, -0.65128);
        float2 offset = local - float2(0.07780, 0.20743);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36344;
        float radius = length(float2(along * 0.99881, across)) * 2.15868;
        float rim = exp2(-abs(radius - 0.89546) * 22.38680);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.81266);
        rock += cone * 0.32307 - core * core * 0.40760;
        ore -= cone * 0.22112;
        thermal += core * core * 0.55220 + rim * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.27030, -0.96278);
        float2 offset = local - float2(0.35362, 0.39329);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59471;
        float radius = length(float2(along * 1.05679, across)) * 2.42898;
        float rim = exp2(-abs(radius - 0.92172) * 11.78871);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09259 - core * 0.30797;
        ore += rim * 0.15268 + core * field.grain * 0.08;
        thermal -= core * 0.08619;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.94374, 0.20833, 0.25681);
    float alignment = dot(p, center);
    if (alignment <= 0.78258) return;
    float weight = smoothstep(0.78258, 0.98, alignment);
    const float3 east = float3(-0.26257, 0.00000, -0.96491);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.97010, -0.24271);
        float2 offset = local - float2(-0.18505, -0.15176);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17052;
        float radius = length(float2(along * 1.12746, across)) * 2.67272;
        float rim = exp2(-abs(radius - 0.84925) * 9.68949);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.91109);
        rock += cone * 0.49293 - core * core * 0.18569;
        ore -= cone * 0.26350;
        thermal += core * core * 0.86119 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.31576, 0.94884);
        float2 offset = local - float2(-0.46207, -0.10959);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50163;
        float radius = length(float2(along * 1.25534, across)) * 1.66401;
        float rim = exp2(-abs(radius - 0.67599) * 9.00644);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.47894);
        rock += cone * 0.54911 - core * core * 0.28676;
        ore -= cone * 0.29746;
        thermal += core * core * 0.77286 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.33791, 0.94118);
        float2 offset = local - float2(0.06691, 0.36400);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31760;
        float radius = length(float2(along * 0.95779, across)) * 2.55979;
        float rim = exp2(-abs(radius - 0.91050) * 16.27173);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.60075);
        rock += cone * 0.51618 - core * core * 0.34171;
        ore -= cone * 0.24070;
        thermal += core * core * 0.72137 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.42101, 0.12500, -0.89840);
    float alignment = dot(p, center);
    if (alignment <= 0.81071) return;
    float weight = smoothstep(0.81071, 0.98, alignment);
    const float3 east = float3(0.90551, 0.00000, 0.42433);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.83119, 0.55598);
        float2 offset = local - float2(-0.28383, -0.27898);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63680;
        float radius = length(float2(along * 1.28667, across)) * 3.05964;
        float rim = exp2(-abs(radius - 0.65542) * 9.60749);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.11048);
        rock += cone * 0.45753 - core * core * 0.37392;
        ore -= cone * 0.13685;
        thermal += core * core * 0.64183 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.83380, 0.55207);
        float2 offset = local - float2(0.41851, 0.14849);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64946;
        float radius = length(float2(along * 1.24643, across)) * 1.98159;
        float rim = exp2(-abs(radius - 0.72461) * 9.86348);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.15261);
        rock += cone * 0.36783 - core * core * 0.27833;
        ore -= cone * 0.44045;
        thermal += core * core * 0.43460 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.24107, 0.04167, 0.96961);
    float alignment = dot(p, center);
    if (alignment <= 0.82745) return;
    float weight = smoothstep(0.82745, 0.98, alignment);
    const float3 east = float3(-0.97046, 0.00000, 0.24128);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.99998, -0.00632);
        float2 offset = local - float2(0.21252, 0.35234);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37431;
        float radius = length(float2(along * 1.09222, across)) * 3.97386;
        float rim = exp2(-abs(radius - 0.70826) * 22.41108);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.65625);
        rock += cone * 0.55123 - core * core * 0.35325;
        ore -= cone * 0.34865;
        thermal += core * core * 0.80199 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.99982, 0.01889);
        float2 offset = local - float2(-0.05704, 0.14713);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22126;
        float radius = length(float2(along * 1.27479, across)) * 4.02043;
        float rim = exp2(-abs(radius - 0.90556) * 17.15173);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09943 - core * 0.23986;
        ore += rim * 0.15451 + core * field.grain * 0.08;
        thermal -= core * 0.06508;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.81251, -0.04167, -0.58145);
    float alignment = dot(p, center);
    if (alignment <= 0.82513) return;
    float weight = smoothstep(0.82513, 0.98, alignment);
    const float3 east = float3(0.58196, 0.00000, -0.81322);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.67008, -0.74229);
        float2 offset = local - float2(0.32542, 0.07343);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08913;
        float radius = length(float2(along * 1.18556, across)) * 3.88742;
        float rim = exp2(-abs(radius - 0.91740) * 8.15921);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15324 - core * 0.31739;
        ore += rim * 0.16501 + core * field.grain * 0.08;
        thermal -= core * 0.10087;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.99661, -0.08228);
        float2 offset = local - float2(0.25203, 0.00714);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10703;
        float radius = length(float2(along * 0.90853, across)) * 3.79948;
        float rim = exp2(-abs(radius - 0.61102) * 8.59479);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15154 - core * 0.29984;
        ore += rim * 0.25338 + core * field.grain * 0.08;
        thermal -= core * 0.08742;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.91472, -0.40409);
        float2 offset = local - float2(0.27333, 0.33254);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35268;
        float radius = length(float2(along * 1.25870, across)) * 1.91915;
        float rim = exp2(-abs(radius - 0.91839) * 20.23614);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.59358);
        rock += cone * 0.44186 - core * core * 0.24020;
        ore -= cone * 0.39216;
        thermal += core * core * 0.88864 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.79596, -0.60535);
        float2 offset = local - float2(-0.19921, -0.13068);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54290;
        float radius = length(float2(along * 0.98740, across)) * 2.76407;
        float rim = exp2(-abs(radius - 0.65413) * 18.72664);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.66598);
        rock += cone * 0.58383 - core * core * 0.33816;
        ore -= cone * 0.13991;
        thermal += core * core * 0.84395 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.98823, -0.12500, -0.08823);
    float alignment = dot(p, center);
    if (alignment <= 0.86261) return;
    float weight = smoothstep(0.86261, 0.98, alignment);
    const float3 east = float3(0.08893, 0.00000, 0.99604);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.69102, -0.72284);
        float2 offset = local - float2(0.05599, 0.32372);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15050;
        float radius = length(float2(along * 1.27511, across)) * 4.01917;
        float rim = exp2(-abs(radius - 0.85001) * 15.91674);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.57700);
        rock += cone * 0.53021 - core * core * 0.18812;
        ore -= cone * 0.27001;
        thermal += core * core * 0.87784 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.75480, 0.65596);
        float2 offset = local - float2(-0.05651, -0.27622);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54766;
        float radius = length(float2(along * 0.89614, across)) * 2.83788;
        float rim = exp2(-abs(radius - 0.56635) * 23.41669);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.94597);
        rock += cone * 0.35557 - core * core * 0.19537;
        ore -= cone * 0.27920;
        thermal += core * core * 0.86784 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.98777, -0.15593);
        float2 offset = local - float2(0.38888, 0.45502);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45495;
        float radius = length(float2(along * 0.80256, across)) * 3.93572;
        float rim = exp2(-abs(radius - 0.61699) * 15.33138);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.86731);
        rock += cone * 0.52237 - core * core * 0.25248;
        ore -= cone * 0.43354;
        thermal += core * core * 0.64132 + rim * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.26754, 0.96355);
        float2 offset = local - float2(-0.25854, -0.03462);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45689;
        float radius = length(float2(along * 0.83284, across)) * 2.85391;
        float rim = exp2(-abs(radius - 0.56815) * 12.71969);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.13248 - core * 0.12164;
        ore += rim * 0.24082 + core * field.grain * 0.08;
        thermal -= core * 0.07116;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.62322, -0.20833, 0.75379);
    float alignment = dot(p, center);
    if (alignment <= 0.81116) return;
    float weight = smoothstep(0.81116, 0.98, alignment);
    const float3 east = float3(-0.77070, 0.00000, -0.63720);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.99910, 0.04241);
        float2 offset = local - float2(0.27106, 0.10016);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38127;
        float edge = 1.0 - smoothstep(0.18301, 0.71981, abs(along));
        float envelope = edge * exp2(-across * across * 14.83526);
        float seam = edge * exp2(-abs(across) * 45.03285);
        float slip = tanh(across * 14.22187) * envelope;
        rock += slip * 0.06677 - seam * 0.08595;
        ore += seam * 0.47773;
        thermal += seam * 0.67697;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.92809, -0.37236);
        float2 offset = local - float2(0.46563, 0.37093);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37515;
        float radius = length(float2(along * 1.04296, across)) * 3.63104;
        float rim = exp2(-abs(radius - 0.79057) * 9.83079);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.19896);
        rock += cone * 0.56254 - core * core * 0.40557;
        ore -= cone * 0.23950;
        thermal += core * core * 0.91178 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.26308, -0.96477);
        float2 offset = local - float2(0.17371, -0.33844);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62281;
        float radius = length(float2(along * 0.81443, across)) * 2.03626;
        float rim = exp2(-abs(radius - 0.69196) * 21.44384);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.74226);
        rock += cone * 0.43628 - core * core * 0.39667;
        ore -= cone * 0.22177;
        thermal += core * core * 0.82346 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.13809, -0.29167, -0.94650);
    float alignment = dot(p, center);
    if (alignment <= 0.84940) return;
    float weight = smoothstep(0.84940, 0.98, alignment);
    const float3 east = float3(0.98952, 0.00000, -0.14436);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.23709, 0.97149);
        float2 offset = local - float2(-0.30400, -0.16001);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47061;
        float edge = 1.0 - smoothstep(0.15141, 0.80615, abs(along));
        float envelope = edge * exp2(-across * across * 15.43137);
        float seam = edge * exp2(-abs(across) * 49.95306);
        float slip = tanh(across * 15.67719) * envelope;
        rock += slip * 0.12665 - seam * 0.20745;
        ore += seam * 0.33361;
        thermal += seam * 0.35487;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.34948, 0.93695);
        float2 offset = local - float2(-0.39736, -0.03101);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16754;
        float radius = length(float2(along * 0.86364, across)) * 2.41239;
        float rim = exp2(-abs(radius - 0.75488) * 12.43140);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.50265);
        rock += cone * 0.47753 - core * core * 0.33611;
        ore -= cone * 0.41312;
        thermal += core * core * 0.71239 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.71627, -0.37500, 0.58850);
    float alignment = dot(p, center);
    if (alignment <= 0.79413) return;
    float weight = smoothstep(0.79413, 0.98, alignment);
    const float3 east = float3(-0.63483, 0.00000, 0.77265);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.84171, -0.53994);
        float2 offset = local - float2(0.27390, 0.29060);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38575;
        float radius = length(float2(along * 0.86455, across)) * 3.91348;
        float rim = exp2(-abs(radius - 0.92764) * 23.99753);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.98937);
        rock += cone * 0.38123 - core * core * 0.18065;
        ore -= cone * 0.23024;
        thermal += core * core * 0.75621 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.14816, -0.98896);
        float2 offset = local - float2(0.22152, -0.07458);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34038;
        float radius = length(float2(along * 1.18854, across)) * 2.89843;
        float rim = exp2(-abs(radius - 0.71983) * 20.12303);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.65566);
        rock += cone * 0.51655 - core * core * 0.39303;
        ore -= cone * 0.28267;
        thermal += core * core * 0.48498 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88878, -0.45833, -0.00296);
    float alignment = dot(p, center);
    if (alignment <= 0.77697) return;
    float weight = smoothstep(0.77697, 0.98, alignment);
    const float3 east = float3(0.00333, 0.00000, -0.99999);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.99867, -0.05162);
        float2 offset = local - float2(0.17723, -0.24953);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63515;
        float radius = length(float2(along * 1.26605, across)) * 3.50652;
        float rim = exp2(-abs(radius - 0.92704) * 26.22269);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.09808);
        rock += cone * 0.53731 - core * core * 0.22359;
        ore -= cone * 0.28778;
        thermal += core * core * 0.77692 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.92713, -0.37473);
        float2 offset = local - float2(0.47381, -0.46766);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58696;
        float edge = 1.0 - smoothstep(0.12086, 0.99718, abs(along));
        float envelope = edge * exp2(-across * across * 26.32650);
        float seam = edge * exp2(-abs(across) * 57.95823);
        float slip = tanh(across * 13.55984) * envelope;
        rock += slip * 0.18788 - seam * 0.17900;
        ore += seam * 0.55790;
        thermal += seam * 0.30726;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.65133, 0.75880);
        float2 offset = local - float2(-0.01839, 0.34570);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15385;
        float radius = length(float2(along * 1.13011, across)) * 2.98047;
        float rim = exp2(-abs(radius - 0.85663) * 30.26155);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.43395);
        rock += cone * 0.35856 - core * core * 0.33088;
        ore -= cone * 0.22799;
        thermal += core * core * 0.86582 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.66159, -0.54167, -0.51855);
    float alignment = dot(p, center);
    if (alignment <= 0.81826) return;
    float weight = smoothstep(0.81826, 0.98, alignment);
    const float3 east = float3(0.61689, 0.00000, 0.78705);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.85736, 0.51471);
        float2 offset = local - float2(0.11505, -0.18244);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38599;
        float edge = 1.0 - smoothstep(0.14580, 0.84717, abs(along));
        float envelope = edge * exp2(-across * across * 15.25021);
        float seam = edge * exp2(-abs(across) * 54.42420);
        float slip = tanh(across * 20.75806) * envelope;
        rock += slip * 0.12539 - seam * 0.20262;
        ore += seam * 0.25365;
        thermal += seam * 0.34747;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.85080, -0.52549);
        float2 offset = local - float2(0.19555, 0.13931);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54031;
        float radius = length(float2(along * 1.16203, across)) * 3.16114;
        float rim = exp2(-abs(radius - 0.89573) * 14.01831);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12356 - core * 0.16351;
        ore += rim * 0.21113 + core * field.grain * 0.08;
        thermal -= core * 0.03203;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.95312, 0.30259);
        float2 offset = local - float2(0.36779, -0.13148);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60009;
        float edge = 1.0 - smoothstep(0.25530, 0.88954, abs(along));
        float envelope = edge * exp2(-across * across * 20.06032);
        float seam = edge * exp2(-abs(across) * 51.58490);
        float slip = tanh(across * 9.23025) * envelope;
        rock += slip * 0.08421 - seam * 0.09426;
        ore += seam * 0.33442;
        thermal += seam * 0.60464;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.04282, -0.62500, 0.77945);
    float alignment = dot(p, center);
    if (alignment <= 0.85620) return;
    float weight = smoothstep(0.85620, 0.98, alignment);
    const float3 east = float3(-0.99849, 0.00000, -0.05485);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.92170, 0.38791);
        float2 offset = local - float2(-0.29904, 0.26208);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64025;
        float radius = length(float2(along * 0.98725, across)) * 3.00418;
        float rim = exp2(-abs(radius - 0.63660) * 10.76578);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14288 - core * 0.23396;
        ore += rim * 0.14809 + core * field.grain * 0.08;
        thermal -= core * 0.07951;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.87661, -0.48120);
        float2 offset = local - float2(0.47729, -0.42688);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57875;
        float radius = length(float2(along * 1.16497, across)) * 3.02461;
        float rim = exp2(-abs(radius - 0.67534) * 13.54986);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15823 - core * 0.14205;
        ore += rim * 0.16774 + core * field.grain * 0.08;
        thermal -= core * 0.12882;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.83766, 0.54619);
        float2 offset = local - float2(-0.09331, -0.20953);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39215;
        float edge = 1.0 - smoothstep(0.25666, 0.75963, abs(along));
        float envelope = edge * exp2(-across * across * 28.13979);
        float seam = edge * exp2(-abs(across) * 19.55882);
        float slip = tanh(across * 11.62286) * envelope;
        rock += slip * 0.05057 - seam * 0.18922;
        ore += seam * 0.26172;
        thermal += seam * 0.36009;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.04786, 0.99885);
        float2 offset = local - float2(0.07960, -0.21596);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18702;
        float radius = length(float2(along * 1.07147, across)) * 2.19899;
        float rim = exp2(-abs(radius - 0.62870) * 16.36167);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.91758);
        rock += cone * 0.46055 - core * core * 0.34701;
        ore -= cone * 0.23791;
        thermal += core * core * 0.47078 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.42722, -0.70833, -0.56192);
    float alignment = dot(p, center);
    if (alignment <= 0.85936) return;
    float weight = smoothstep(0.85936, 0.98, alignment);
    const float3 east = float3(0.79605, 0.00000, -0.60523);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.59950, 0.80038);
        float2 offset = local - float2(0.20869, 0.16505);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42859;
        float edge = 1.0 - smoothstep(0.13385, 0.81467, abs(along));
        float envelope = edge * exp2(-across * across * 28.18590);
        float seam = edge * exp2(-abs(across) * 32.15930);
        float slip = tanh(across * 15.52111) * envelope;
        rock += slip * 0.14591 - seam * 0.15961;
        ore += seam * 0.32219;
        thermal += seam * 0.41671;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.98395, -0.17844);
        float2 offset = local - float2(-0.11168, -0.47593);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23048;
        float radius = length(float2(along * 1.16210, across)) * 3.02311;
        float rim = exp2(-abs(radius - 0.75325) * 11.90485);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.79821);
        rock += cone * 0.40135 - core * core * 0.27776;
        ore -= cone * 0.43270;
        thermal += core * core * 0.40159 + rim * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.92275, 0.38540);
        float2 offset = local - float2(-0.36550, 0.24184);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17136;
        float radius = length(float2(along * 1.14604, across)) * 1.96122;
        float rim = exp2(-abs(radius - 0.87223) * 15.98324);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10528 - core * 0.12393;
        ore += rim * 0.35383 + core * field.grain * 0.08;
        thermal -= core * 0.14230;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60922, -0.79167, 0.04593);
    float alignment = dot(p, center);
    if (alignment <= 0.81783) return;
    float weight = smoothstep(0.81783, 0.98, alignment);
    const float3 east = float3(-0.07517, 0.00000, 0.99717);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.26043, 0.96549);
        float2 offset = local - float2(-0.27776, -0.22202);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49892;
        float radius = length(float2(along * 0.80384, across)) * 2.81066;
        float rim = exp2(-abs(radius - 0.61240) * 15.08607);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08353 - core * 0.21372;
        ore += rim * 0.27779 + core * field.grain * 0.08;
        thermal -= core * 0.08895;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.26886, -0.96318);
        float2 offset = local - float2(0.27801, 0.41506);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32804;
        float radius = length(float2(along * 1.02432, across)) * 2.32350;
        float rim = exp2(-abs(radius - 0.90774) * 13.40126);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.70157);
        rock += cone * 0.41705 - core * core * 0.22310;
        ore -= cone * 0.35535;
        thermal += core * core * 0.73440 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.40389, -0.87500, 0.26692);
    float alignment = dot(p, center);
    if (alignment <= 0.83363) return;
    float weight = smoothstep(0.83363, 0.98, alignment);
    const float3 east = float3(-0.55134, 0.00000, -0.83428);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.59851, -0.80112);
        float2 offset = local - float2(-0.24271, -0.33343);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60319;
        float radius = length(float2(along * 1.22052, across)) * 2.35645;
        float rim = exp2(-abs(radius - 0.89823) * 24.53904);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.76568);
        rock += cone * 0.31722 - core * core * 0.26249;
        ore -= cone * 0.14227;
        thermal += core * core * 0.58174 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.94845, 0.31694);
        float2 offset = local - float2(0.36161, 0.28534);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20789;
        float radius = length(float2(along * 0.84741, across)) * 2.02685;
        float rim = exp2(-abs(radius - 0.73884) * 28.84689);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07990 - core * 0.26231;
        ore += rim * 0.15137 + core * field.grain * 0.08;
        thermal -= core * 0.08626;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.11122, -0.99380);
        float2 offset = local - float2(-0.10478, -0.06833);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39159;
        float radius = length(float2(along * 1.08371, across)) * 3.18547;
        float rim = exp2(-abs(radius - 0.56745) * 17.87596);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.71135);
        rock += cone * 0.29537 - core * core * 0.29999;
        ore -= cone * 0.37391;
        thermal += core * core * 0.41660 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.07138, -0.95833, -0.27659);
    float alignment = dot(p, center);
    if (alignment <= 0.83477) return;
    float weight = smoothstep(0.83477, 0.98, alignment);
    const float3 east = float3(0.96828, 0.00000, 0.24987);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.82348, 0.56735);
        float2 offset = local - float2(0.09290, 0.02617);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61738;
        float edge = 1.0 - smoothstep(0.28750, 0.98832, abs(along));
        float envelope = edge * exp2(-across * across * 10.36113);
        float seam = edge * exp2(-abs(across) * 51.93088);
        float slip = tanh(across * 9.34736) * envelope;
        rock += slip * 0.15183 - seam * 0.19637;
        ore += seam * 0.47875;
        thermal += seam * 0.66829;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.46008, 0.88788);
        float2 offset = local - float2(0.27923, -0.22901);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12360;
        float radius = length(float2(along * 1.14334, across)) * 3.21717;
        float rim = exp2(-abs(radius - 0.78704) * 16.95605);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.64709);
        rock += cone * 0.50877 - core * core * 0.37637;
        ore -= cone * 0.42399;
        thermal += core * core * 0.80727 + rim * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.99672, 0.08093);
        float2 offset = local - float2(0.43109, -0.17811);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59490;
        float edge = 1.0 - smoothstep(0.27140, 0.99202, abs(along));
        float envelope = edge * exp2(-across * across * 24.29713);
        float seam = edge * exp2(-abs(across) * 19.82911);
        float slip = tanh(across * 10.74293) * envelope;
        rock += slip * 0.18090 - seam * 0.17733;
        ore += seam * 0.55998;
        thermal += seam * 0.50779;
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
    Field field = sampleField(p, 36.53493);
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
