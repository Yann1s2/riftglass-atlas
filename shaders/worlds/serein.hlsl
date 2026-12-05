// Serein | Aeolian geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28564, 0.95833, 0.00265);
    float alignment = dot(p, center);
    if (alignment <= 0.83303) return;
    float weight = smoothstep(0.83303, 0.98, alignment);
    const float3 east = float3(-0.00926, 0.00000, 0.99996);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.84445, -0.53563);
        float2 offset = local - float2(-0.42926, 0.37244);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35839;
        float radius = length(float2(along * 0.83119, across)) * 3.93423;
        float rim = exp2(-abs(radius - 0.79278) * 19.12608);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16178 - core * 0.14014;
        ore += rim * 0.24056 + core * field.grain * 0.08;
        thermal -= core * 0.07538;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.95144, -0.30782);
        float2 offset = local - float2(-0.19749, 0.09044);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52399;
        float edge = 1.0 - smoothstep(0.24195, 0.80960, abs(along));
        float envelope = edge * exp2(-across * across * 20.65172);
        float level = saturate(envelope + field.warp * 0.28599);
        float steps = 8.56933;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31020;
        ore += (level - bench) * 1.26008;
        thermal -= bench * 0.04;
    }
    // Dune episode 3
    {
        float2 axis = float2(0.02707, -0.99963);
        float2 offset = local - float2(-0.04776, -0.46927);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28776;
        float edge = 1.0 - smoothstep(0.27176, 0.64732, abs(along));
        float envelope = edge * exp2(-across * across * 7.95443);
        float wave = along * 31.11623 + across * across * 6.82349;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.16093;
        ore += envelope * (crest - 0.4) * 0.25061;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.38591, 0.87500, 0.29232);
    float alignment = dot(p, center);
    if (alignment <= 0.87490) return;
    float weight = smoothstep(0.87490, 0.98, alignment);
    const float3 east = float3(-0.60382, 0.00000, -0.79712);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.38977, 0.92091);
        float2 offset = local - float2(-0.19321, 0.02479);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59282;
        float edge = 1.0 - smoothstep(0.15475, 0.76034, abs(along));
        float envelope = edge * exp2(-across * across * 25.49229);
        float bend = sin(along * 6.22998 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.78650);
        rock += spine * 0.34371;
        ore += spine * 0.19056;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.73956, -0.67309);
        float2 offset = local - float2(-0.35609, 0.18016);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51586;
        float edge = 1.0 - smoothstep(0.26891, 1.04450, abs(along));
        float envelope = edge * exp2(-across * across * 16.06527);
        float bend = sin(along * 6.56922 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.57097);
        rock += spine * 0.14599;
        ore += spine * 0.15911;
        thermal += spine * 0.08;
    }
    // Dune episode 3
    {
        float2 axis = float2(0.99865, 0.05192);
        float2 offset = local - float2(0.30977, 0.08596);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30948;
        float edge = 1.0 - smoothstep(0.25984, 0.92102, abs(along));
        float envelope = edge * exp2(-across * across * 23.48551);
        float wave = along * 33.76266 + across * across * 4.23151;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.11976;
        ore += envelope * (crest - 0.4) * 0.24393;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.94727, -0.32043);
        float2 offset = local - float2(0.26815, 0.34861);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49811;
        float edge = 1.0 - smoothstep(0.21800, 0.99775, abs(along));
        float envelope = edge * exp2(-across * across * 15.57109);
        float bend = sin(along * 4.27501 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.32713);
        rock += spine * 0.21187;
        ore += spine * 0.19770;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.04261, 0.79167, -0.60947);
    float alignment = dot(p, center);
    if (alignment <= 0.86913) return;
    float weight = smoothstep(0.86913, 0.98, alignment);
    const float3 east = float3(0.99757, 0.00000, 0.06974);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.43076, -0.90247);
        float2 offset = local - float2(0.38113, -0.12851);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51076;
        float edge = 1.0 - smoothstep(0.16749, 0.87409, abs(along));
        float envelope = edge * exp2(-across * across * 11.92467);
        float wave = along * 23.48328 + across * across * 6.04312;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.21371;
        ore += envelope * (crest - 0.4) * 0.20616;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.68172, -0.73161);
        float2 offset = local - float2(0.21640, -0.44016);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10334;
        float radius = length(float2(along * 1.11645, across)) * 1.61516;
        float rim = exp2(-abs(radius - 0.88968) * 21.78213);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07487 - core * 0.12734;
        ore += rim * 0.28828 + core * field.grain * 0.08;
        thermal -= core * 0.10767;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.52326, -0.85217);
        float2 offset = local - float2(-0.30331, -0.17689);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55463;
        float radius = length(float2(along * 0.89082, across)) * 2.30265;
        float rim = exp2(-abs(radius - 0.92342) * 11.42029);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07017 - core * 0.27802;
        ore += rim * 0.15726 + core * field.grain * 0.08;
        thermal -= core * 0.07739;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.37054, 0.70833, 0.60081);
    float alignment = dot(p, center);
    if (alignment <= 0.79220) return;
    float weight = smoothstep(0.79220, 0.98, alignment);
    const float3 east = float3(-0.85115, 0.00000, 0.52493);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.39103, -0.92038);
        float2 offset = local - float2(0.41243, 0.29946);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64425;
        float edge = 1.0 - smoothstep(0.13350, 0.80952, abs(along));
        float envelope = edge * exp2(-across * across * 27.35229);
        float wave = along * 24.03733 + across * across * 8.34257;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.17003;
        ore += envelope * (crest - 0.4) * 0.28540;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.85341, 0.52123);
        float2 offset = local - float2(-0.45980, 0.00173);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32862;
        float radius = length(float2(along * 1.10263, across)) * 2.43981;
        float rim = exp2(-abs(radius - 0.67261) * 28.31106);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16614 - core * 0.27012;
        ore += rim * 0.34307 + core * field.grain * 0.08;
        thermal -= core * 0.14834;
    }
    // Dune episode 3
    {
        float2 axis = float2(-0.00296, -1.00000);
        float2 offset = local - float2(0.41777, 0.43047);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37051;
        float edge = 1.0 - smoothstep(0.26489, 0.64893, abs(along));
        float envelope = edge * exp2(-across * across * 27.28918);
        float wave = along * 29.00266 + across * across * 6.97441;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.15439;
        ore += envelope * (crest - 0.4) * 0.38419;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.74871, 0.62500, -0.22093);
    float alignment = dot(p, center);
    if (alignment <= 0.86769) return;
    float weight = smoothstep(0.86769, 0.98, alignment);
    const float3 east = float3(0.28301, 0.00000, -0.95912);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.30696, 0.95172);
        float2 offset = local - float2(0.22975, 0.32015);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61397;
        float radius = length(float2(along * 0.93394, across)) * 4.17311;
        float rim = exp2(-abs(radius - 0.72099) * 14.63450);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17393 - core * 0.14422;
        ore += rim * 0.21779 + core * field.grain * 0.08;
        thermal -= core * 0.13823;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.54464, -0.83867);
        float2 offset = local - float2(-0.46888, -0.26803);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37191;
        float edge = 1.0 - smoothstep(0.12469, 0.83038, abs(along));
        float envelope = edge * exp2(-across * across * 20.62684);
        float level = saturate(envelope + field.warp * 0.21400);
        float steps = 7.68328;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32452;
        ore += (level - bench) * 2.36630;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.65063, 0.54167, -0.53224);
    float alignment = dot(p, center);
    if (alignment <= 0.80217) return;
    float weight = smoothstep(0.80217, 0.98, alignment);
    const float3 east = float3(0.63317, 0.00000, 0.77401);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.81455, 0.58009);
        float2 offset = local - float2(-0.10143, -0.24909);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62946;
        float radius = length(float2(along * 1.15297, across)) * 3.32582;
        float rim = exp2(-abs(radius - 0.57872) * 8.39207);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12582 - core * 0.30727;
        ore += rim * 0.34477 + core * field.grain * 0.08;
        thermal -= core * 0.08666;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.93100, 0.36501);
        float2 offset = local - float2(0.26071, 0.23913);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60243;
        float edge = 1.0 - smoothstep(0.26634, 0.85961, abs(along));
        float envelope = edge * exp2(-across * across * 10.32316);
        float bend = sin(along * 3.79299 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.14671);
        rock += spine * 0.22249;
        ore += spine * 0.27210;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.19890, 0.45833, 0.86624);
    float alignment = dot(p, center);
    if (alignment <= 0.77328) return;
    float weight = smoothstep(0.77328, 0.98, alignment);
    const float3 east = float3(-0.97464, 0.00000, -0.22379);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.93288, -0.36019);
        float2 offset = local - float2(0.12651, -0.35576);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49199;
        float edge = 1.0 - smoothstep(0.27953, 0.65421, abs(along));
        float envelope = edge * exp2(-across * across * 27.93744);
        float bend = sin(along * 3.86256 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.85091);
        rock += spine * 0.19188;
        ore += spine * 0.28760;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.45852, 0.88869);
        float2 offset = local - float2(0.10992, 0.00842);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25314;
        float radius = length(float2(along * 1.27908, across)) * 3.06355;
        float rim = exp2(-abs(radius - 0.81918) * 12.09755);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11537 - core * 0.30240;
        ore += rim * 0.26669 + core * field.grain * 0.08;
        thermal -= core * 0.06714;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.38246, 0.37500, -0.84445);
    float alignment = dot(p, center);
    if (alignment <= 0.85458) return;
    float weight = smoothstep(0.85458, 0.98, alignment);
    const float3 east = float3(0.91093, 0.00000, -0.41257);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.65648, -0.75434);
        float2 offset = local - float2(0.39005, 0.38086);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25538;
        float edge = 1.0 - smoothstep(0.25744, 0.85525, abs(along));
        float envelope = edge * exp2(-across * across * 21.02405);
        float bend = sin(along * 5.44499 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.34366);
        rock += spine * 0.34792;
        ore += spine * 0.23690;
        thermal += spine * 0.08;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.99541, 0.09566);
        float2 offset = local - float2(0.32647, 0.40589);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45257;
        float edge = 1.0 - smoothstep(0.26121, 0.80701, abs(along));
        float envelope = edge * exp2(-across * across * 13.06748);
        float wave = along * 18.77381 + across * across * 10.68215;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.12965;
        ore += envelope * (crest - 0.4) * 0.39121;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.99972, 0.02363);
        float2 offset = local - float2(0.09588, -0.01743);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54876;
        float radius = length(float2(along * 1.04560, across)) * 1.53601;
        float rim = exp2(-abs(radius - 0.91675) * 17.68954);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15596 - core * 0.13674;
        ore += rim * 0.21962 + core * field.grain * 0.08;
        thermal -= core * 0.12416;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.61197, 0.79088);
        float2 offset = local - float2(-0.21468, 0.36178);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45415;
        float radius = length(float2(along * 1.06111, across)) * 2.01987;
        float rim = exp2(-abs(radius - 0.60328) * 24.54062);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16411 - core * 0.21699;
        ore += rim * 0.16965 + core * field.grain * 0.08;
        thermal -= core * 0.05047;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.89997, 0.29167, 0.32401);
    float alignment = dot(p, center);
    if (alignment <= 0.86473) return;
    float weight = smoothstep(0.86473, 0.98, alignment);
    const float3 east = float3(-0.33874, 0.00000, 0.94088);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.36063, 0.93271);
        float2 offset = local - float2(0.38193, -0.02327);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08857;
        float edge = 1.0 - smoothstep(0.24024, 0.66671, abs(along));
        float envelope = edge * exp2(-across * across * 11.23713);
        float bend = sin(along * 3.07900 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.40989);
        rock += spine * 0.16283;
        ore += spine * 0.29925;
        thermal += spine * 0.08;
    }
    // Dune episode 2
    {
        float2 axis = float2(-0.71102, 0.70317);
        float2 offset = local - float2(0.23564, 0.07691);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21642;
        float edge = 1.0 - smoothstep(0.19632, 0.96710, abs(along));
        float envelope = edge * exp2(-across * across * 18.32630);
        float wave = along * 20.56781 + across * across * 8.26222;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.17188;
        ore += envelope * (crest - 0.4) * 0.45609;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.57562, 0.81772);
        float2 offset = local - float2(-0.25012, 0.36779);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35435;
        float radius = length(float2(along * 1.18368, across)) * 3.67263;
        float rim = exp2(-abs(radius - 0.60026) * 14.68649);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10117 - core * 0.16991;
        ore += rim * 0.25348 + core * field.grain * 0.08;
        thermal -= core * 0.07368;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.97579, -0.21872);
        float2 offset = local - float2(-0.16392, -0.00656);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58525;
        float radius = length(float2(along * 1.26587, across)) * 3.78353;
        float rim = exp2(-abs(radius - 0.63270) * 29.13410);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12485 - core * 0.12453;
        ore += rim * 0.19218 + core * field.grain * 0.08;
        thermal -= core * 0.10275;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.84832, 0.20833, 0.48677);
    float alignment = dot(p, center);
    if (alignment <= 0.85948) return;
    float weight = smoothstep(0.85948, 0.98, alignment);
    const float3 east = float3(-0.49769, 0.00000, -0.86735);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.77087, 0.63700);
        float2 offset = local - float2(0.17398, -0.23997);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48912;
        float edge = 1.0 - smoothstep(0.21697, 0.72980, abs(along));
        float envelope = edge * exp2(-across * across * 16.96794);
        float bend = sin(along * 5.78901 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.33661);
        rock += spine * 0.28171;
        ore += spine * 0.23120;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.99867, -0.05152);
        float2 offset = local - float2(-0.03429, -0.43767);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45108;
        float edge = 1.0 - smoothstep(0.23011, 0.96372, abs(along));
        float envelope = edge * exp2(-across * across * 21.03892);
        float bend = sin(along * 4.24475 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.44230);
        rock += spine * 0.26388;
        ore += spine * 0.12658;
        thermal += spine * 0.08;
    }
    // Dune episode 3
    {
        float2 axis = float2(-0.98837, 0.15205);
        float2 offset = local - float2(0.16951, 0.24767);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57891;
        float edge = 1.0 - smoothstep(0.28495, 0.65615, abs(along));
        float envelope = edge * exp2(-across * across * 28.57561);
        float wave = along * 19.67688 + across * across * 5.79740;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.19831;
        ore += envelope * (crest - 0.4) * 0.30783;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.50004, 0.12500, -0.85693);
    float alignment = dot(p, center);
    if (alignment <= 0.76814) return;
    float weight = smoothstep(0.76814, 0.98, alignment);
    const float3 east = float3(0.86371, 0.00000, 0.50399);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.92789, 0.37284);
        float2 offset = local - float2(0.36582, -0.26096);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45781;
        float edge = 1.0 - smoothstep(0.17601, 0.99107, abs(along));
        float envelope = edge * exp2(-across * across * 23.17730);
        float bend = sin(along * 4.59485 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.25271);
        rock += spine * 0.30051;
        ore += spine * 0.18459;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.26776, -0.96349);
        float2 offset = local - float2(-0.13458, 0.33435);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51872;
        float radius = length(float2(along * 1.23662, across)) * 1.55133;
        float rim = exp2(-abs(radius - 0.69293) * 29.35641);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12950 - core * 0.13946;
        ore += rim * 0.12723 + core * field.grain * 0.08;
        thermal -= core * 0.09455;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.10965, 0.99397);
        float2 offset = local - float2(-0.10487, -0.02557);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19688;
        float edge = 1.0 - smoothstep(0.14559, 0.75473, abs(along));
        float envelope = edge * exp2(-across * across * 10.12489);
        float level = saturate(envelope + field.warp * 0.25322);
        float steps = 7.26462;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33406;
        ore += (level - bench) * 2.13617;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.33178, 0.04167, 0.94244);
    float alignment = dot(p, center);
    if (alignment <= 0.83484) return;
    float weight = smoothstep(0.83484, 0.98, alignment);
    const float3 east = float3(-0.94325, 0.00000, 0.33207);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.96239, -0.27166);
        float2 offset = local - float2(0.08744, 0.09661);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37962;
        float radius = length(float2(along * 0.98678, across)) * 3.44959;
        float rim = exp2(-abs(radius - 0.87184) * 23.75726);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08606 - core * 0.15030;
        ore += rim * 0.16740 + core * field.grain * 0.08;
        thermal -= core * 0.14107;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.81116, -0.58483);
        float2 offset = local - float2(-0.13674, -0.20153);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28709;
        float edge = 1.0 - smoothstep(0.12497, 0.75344, abs(along));
        float envelope = edge * exp2(-across * across * 26.04162);
        float bend = sin(along * 5.52569 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.35258);
        rock += spine * 0.24327;
        ore += spine * 0.24458;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.06571, -0.99784);
        float2 offset = local - float2(-0.32397, 0.47120);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62490;
        float edge = 1.0 - smoothstep(0.28060, 1.04654, abs(along));
        float envelope = edge * exp2(-across * across * 23.99859);
        float level = saturate(envelope + field.warp * 0.18884);
        float steps = 3.02121;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32121;
        ore += (level - bench) * 1.08440;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.98990, 0.14180);
        float2 offset = local - float2(0.29912, -0.36981);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27929;
        float edge = 1.0 - smoothstep(0.19962, 0.80117, abs(along));
        float envelope = edge * exp2(-across * across * 16.61013);
        float level = saturate(envelope + field.warp * 0.30874);
        float steps = 5.48198;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.15908;
        ore += (level - bench) * 2.24080;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.89632, -0.04167, -0.44144);
    float alignment = dot(p, center);
    if (alignment <= 0.77111) return;
    float weight = smoothstep(0.77111, 0.98, alignment);
    const float3 east = float3(0.44183, 0.00000, -0.89710);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.29214, -0.95638);
        float2 offset = local - float2(0.02447, -0.32349);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30284;
        float edge = 1.0 - smoothstep(0.14961, 0.74496, abs(along));
        float envelope = edge * exp2(-across * across * 15.35933);
        float wave = along * 26.20979 + across * across * 10.98099;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.10707;
        ore += envelope * (crest - 0.4) * 0.42468;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.99982, 0.01893);
        float2 offset = local - float2(0.41394, -0.30791);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15392;
        float radius = length(float2(along * 1.03212, across)) * 3.55820;
        float rim = exp2(-abs(radius - 0.69658) * 29.03127);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18943 - core * 0.30741;
        ore += rim * 0.27864 + core * field.grain * 0.08;
        thermal -= core * 0.12609;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.27626, 0.96108);
        float2 offset = local - float2(0.06716, 0.12416);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53359;
        float edge = 1.0 - smoothstep(0.20845, 0.84082, abs(along));
        float envelope = edge * exp2(-across * across * 28.56679);
        float bend = sin(along * 4.18331 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.50356);
        rock += spine * 0.35928;
        ore += spine * 0.14551;
        thermal += spine * 0.08;
    }
    // Dune episode 4
    {
        float2 axis = float2(-0.93510, 0.35439);
        float2 offset = local - float2(0.12350, 0.04299);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43397;
        float edge = 1.0 - smoothstep(0.26672, 0.84298, abs(along));
        float envelope = edge * exp2(-across * across * 18.44397);
        float wave = along * 26.66623 + across * across * 6.65354;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.15227;
        ore += envelope * (crest - 0.4) * 0.45325;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.94835, -0.12500, -0.29157);
    float alignment = dot(p, center);
    if (alignment <= 0.77383) return;
    float weight = smoothstep(0.77383, 0.98, alignment);
    const float3 east = float3(0.29387, 0.00000, 0.95584);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.21225, -0.97722);
        float2 offset = local - float2(0.14791, -0.06569);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29718;
        float radius = length(float2(along * 0.93732, across)) * 3.37671;
        float rim = exp2(-abs(radius - 0.88070) * 16.52473);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17258 - core * 0.30343;
        ore += rim * 0.16760 + core * field.grain * 0.08;
        thermal -= core * 0.09449;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.98722, -0.15935);
        float2 offset = local - float2(-0.36164, -0.08509);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38635;
        float radius = length(float2(along * 1.11050, across)) * 2.37949;
        float rim = exp2(-abs(radius - 0.74567) * 25.16850);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19760 - core * 0.19666;
        ore += rim * 0.21035 + core * field.grain * 0.08;
        thermal -= core * 0.15132;
    }
    // Dune episode 3
    {
        float2 axis = float2(-0.29731, -0.95478);
        float2 offset = local - float2(-0.11085, 0.24366);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23159;
        float edge = 1.0 - smoothstep(0.15123, 0.86111, abs(along));
        float envelope = edge * exp2(-across * across * 18.53349);
        float wave = along * 22.54625 + across * across * 7.31705;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.14343;
        ore += envelope * (crest - 0.4) * 0.39071;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 4
    {
        float2 axis = float2(-0.92410, -0.38216);
        float2 offset = local - float2(0.40047, 0.32807);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24300;
        float edge = 1.0 - smoothstep(0.20703, 0.91433, abs(along));
        float envelope = edge * exp2(-across * across * 22.72621);
        float bend = sin(along * 6.94920 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.45251);
        rock += spine * 0.30806;
        ore += spine * 0.15311;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.54706, -0.20833, 0.81075);
    float alignment = dot(p, center);
    if (alignment <= 0.76806) return;
    float weight = smoothstep(0.76806, 0.98, alignment);
    const float3 east = float3(-0.82894, 0.00000, -0.55933);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.62829, -0.77798);
        float2 offset = local - float2(-0.42323, 0.45851);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28261;
        float radius = length(float2(along * 0.91163, across)) * 1.90411;
        float rim = exp2(-abs(radius - 0.70147) * 15.46699);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08495 - core * 0.24692;
        ore += rim * 0.16339 + core * field.grain * 0.08;
        thermal -= core * 0.09484;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.31074, -0.95049);
        float2 offset = local - float2(0.30094, -0.04610);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30785;
        float edge = 1.0 - smoothstep(0.14086, 1.03077, abs(along));
        float envelope = edge * exp2(-across * across * 19.60393);
        float bend = sin(along * 6.75399 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.87710);
        rock += spine * 0.30366;
        ore += spine * 0.22914;
        thermal += spine * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.13965, 0.99020);
        float2 offset = local - float2(-0.13023, 0.12241);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48073;
        float radius = length(float2(along * 0.92991, across)) * 1.74383;
        float rim = exp2(-abs(radius - 0.60720) * 8.97269);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17724 - core * 0.16369;
        ore += rim * 0.27339 + core * field.grain * 0.08;
        thermal -= core * 0.11579;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.13936, -0.29167, -0.94631);
    float alignment = dot(p, center);
    if (alignment <= 0.80407) return;
    float weight = smoothstep(0.80407, 0.98, alignment);
    const float3 east = float3(0.98933, 0.00000, -0.14569);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.91796, -0.39667);
        float2 offset = local - float2(0.41408, -0.46267);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16965;
        float edge = 1.0 - smoothstep(0.16551, 0.87159, abs(along));
        float envelope = edge * exp2(-across * across * 10.03902);
        float bend = sin(along * 7.67268 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.39863);
        rock += spine * 0.28135;
        ore += spine * 0.20521;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.27004, -0.96285);
        float2 offset = local - float2(-0.02879, 0.36191);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24663;
        float edge = 1.0 - smoothstep(0.12579, 0.65383, abs(along));
        float envelope = edge * exp2(-across * across * 18.60303);
        float bend = sin(along * 4.31062 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.73620);
        rock += spine * 0.21118;
        ore += spine * 0.22296;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.71732, -0.37500, 0.58722);
    float alignment = dot(p, center);
    if (alignment <= 0.82903) return;
    float weight = smoothstep(0.82903, 0.98, alignment);
    const float3 east = float3(-0.63345, 0.00000, 0.77378);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.33671, 0.94161);
        float2 offset = local - float2(0.30584, 0.47100);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13224;
        float edge = 1.0 - smoothstep(0.24604, 1.04186, abs(along));
        float envelope = edge * exp2(-across * across * 12.34320);
        float wave = along * 22.06112 + across * across * 3.87319;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.20050;
        ore += envelope * (crest - 0.4) * 0.34497;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.53484, 0.84495);
        float2 offset = local - float2(0.21343, -0.18911);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55731;
        float radius = length(float2(along * 1.11405, across)) * 3.80510;
        float rim = exp2(-abs(radius - 0.90187) * 26.24784);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17434 - core * 0.28985;
        ore += rim * 0.17118 + core * field.grain * 0.08;
        thermal -= core * 0.07205;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88062, -0.45833, 0.12017);
    float alignment = dot(p, center);
    if (alignment <= 0.81177) return;
    float weight = smoothstep(0.81177, 0.98, alignment);
    const float3 east = float3(-0.13520, 0.00000, -0.99082);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.04902, 0.99880);
        float2 offset = local - float2(-0.02964, -0.43492);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63629;
        float radius = length(float2(along * 1.22282, across)) * 2.09329;
        float rim = exp2(-abs(radius - 0.91680) * 18.46869);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15829 - core * 0.22225;
        ore += rim * 0.33452 + core * field.grain * 0.08;
        thermal -= core * 0.09227;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.41397, 0.91029);
        float2 offset = local - float2(0.47425, -0.31252);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64637;
        float edge = 1.0 - smoothstep(0.13965, 0.86631, abs(along));
        float envelope = edge * exp2(-across * across * 23.81684);
        float level = saturate(envelope + field.warp * 0.33817);
        float steps = 6.99866;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21233;
        ore += (level - bench) * 1.02469;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.63659, -0.54167, -0.54896);
    float alignment = dot(p, center);
    if (alignment <= 0.80734) return;
    float weight = smoothstep(0.80734, 0.98, alignment);
    const float3 east = float3(0.65306, 0.00000, 0.75730);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.67522, 0.73762);
        float2 offset = local - float2(0.14718, 0.36481);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48414;
        float edge = 1.0 - smoothstep(0.15518, 0.96504, abs(along));
        float envelope = edge * exp2(-across * across * 28.02860);
        float bend = sin(along * 4.69833 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.09819);
        rock += spine * 0.30663;
        ore += spine * 0.30282;
        thermal += spine * 0.08;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.25232, -0.96764);
        float2 offset = local - float2(0.26951, -0.05563);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46533;
        float edge = 1.0 - smoothstep(0.16784, 1.00934, abs(along));
        float envelope = edge * exp2(-across * across * 22.21396);
        float wave = along * 33.23946 + across * across * 9.81231;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.20021;
        ore += envelope * (crest - 0.4) * 0.45212;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.43763, -0.89916);
        float2 offset = local - float2(-0.13720, -0.12379);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24848;
        float edge = 1.0 - smoothstep(0.26655, 0.67156, abs(along));
        float envelope = edge * exp2(-across * across * 22.04993);
        float bend = sin(along * 7.75397 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.93666);
        rock += spine * 0.25266;
        ore += spine * 0.30961;
        thermal += spine * 0.08;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.83887, -0.54433);
        float2 offset = local - float2(-0.42375, -0.18036);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59686;
        float edge = 1.0 - smoothstep(0.19153, 0.65449, abs(along));
        float envelope = edge * exp2(-across * across * 16.05299);
        float bend = sin(along * 5.68599 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.51373);
        rock += spine * 0.35107;
        ore += spine * 0.25456;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.04047, -0.62500, 0.77958);
    float alignment = dot(p, center);
    if (alignment <= 0.77792) return;
    float weight = smoothstep(0.77792, 0.98, alignment);
    const float3 east = float3(-0.99866, 0.00000, 0.05184);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.41233, -0.91103);
        float2 offset = local - float2(0.22961, -0.09831);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09566;
        float edge = 1.0 - smoothstep(0.19602, 0.96254, abs(along));
        float envelope = edge * exp2(-across * across * 25.44323);
        float level = saturate(envelope + field.warp * 0.23895);
        float steps = 6.53461;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16910;
        ore += (level - bench) * 1.33493;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.58832, 0.80863);
        float2 offset = local - float2(0.40285, 0.29008);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50244;
        float edge = 1.0 - smoothstep(0.16562, 0.88745, abs(along));
        float envelope = edge * exp2(-across * across * 8.06614);
        float level = saturate(envelope + field.warp * 0.31814);
        float steps = 8.21487;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21581;
        ore += (level - bench) * 1.50043;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39414, -0.70833, -0.58559);
    float alignment = dot(p, center);
    if (alignment <= 0.81558) return;
    float weight = smoothstep(0.81558, 0.98, alignment);
    const float3 east = float3(0.82960, 0.00000, -0.55837);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.51754, 0.85566);
        float2 offset = local - float2(0.03441, -0.01295);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30940;
        float edge = 1.0 - smoothstep(0.18046, 0.76579, abs(along));
        float envelope = edge * exp2(-across * across * 19.15337);
        float wave = along * 30.05915 + across * across * 7.10481;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.13239;
        ore += envelope * (crest - 0.4) * 0.20715;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.96285, 0.27004);
        float2 offset = local - float2(0.06096, -0.29144);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51355;
        float edge = 1.0 - smoothstep(0.28731, 0.68036, abs(along));
        float envelope = edge * exp2(-across * across * 22.13323);
        float bend = sin(along * 3.17967 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.03587);
        rock += spine * 0.18353;
        ore += spine * 0.22825;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60621, -0.79167, 0.07602);
    float alignment = dot(p, center);
    if (alignment <= 0.87244) return;
    float weight = smoothstep(0.87244, 0.98, alignment);
    const float3 east = float3(-0.12443, 0.00000, 0.99223);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.34755, 0.93766);
        float2 offset = local - float2(-0.42324, -0.37523);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38429;
        float edge = 1.0 - smoothstep(0.28521, 0.87096, abs(along));
        float envelope = edge * exp2(-across * across * 21.28121);
        float level = saturate(envelope + field.warp * 0.19945);
        float steps = 6.93585;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16837;
        ore += (level - bench) * 2.27023;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.20057, -0.97968);
        float2 offset = local - float2(-0.21691, 0.29249);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18733;
        float radius = length(float2(along * 1.10015, across)) * 3.94597;
        float rim = exp2(-abs(radius - 0.73179) * 15.50843);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12247 - core * 0.24659;
        ore += rim * 0.19622 + core * field.grain * 0.08;
        thermal -= core * 0.04825;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39808, -0.87500, 0.27551);
    float alignment = dot(p, center);
    if (alignment <= 0.87098) return;
    float weight = smoothstep(0.87098, 0.98, alignment);
    const float3 east = float3(-0.56909, 0.00000, -0.82228);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.24153, -0.97039);
        float2 offset = local - float2(0.20337, -0.07368);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32008;
        float edge = 1.0 - smoothstep(0.18378, 0.85601, abs(along));
        float envelope = edge * exp2(-across * across * 27.76574);
        float bend = sin(along * 4.27760 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.92119);
        rock += spine * 0.29825;
        ore += spine * 0.25367;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.88554, -0.46457);
        float2 offset = local - float2(0.25461, -0.07556);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57328;
        float edge = 1.0 - smoothstep(0.27319, 0.64522, abs(along));
        float envelope = edge * exp2(-across * across * 13.29521);
        float level = saturate(envelope + field.warp * 0.32648);
        float steps = 8.61414;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31471;
        ore += (level - bench) * 1.28669;
        thermal -= bench * 0.04;
    }
    // Dune episode 3
    {
        float2 axis = float2(-0.60370, 0.79721);
        float2 offset = local - float2(0.17242, 0.11871);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47029;
        float edge = 1.0 - smoothstep(0.19483, 0.93154, abs(along));
        float envelope = edge * exp2(-across * across * 23.04526);
        float wave = along * 21.80922 + across * across * 10.94586;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.22703;
        ore += envelope * (crest - 0.4) * 0.30455;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.68866, 0.72509);
        float2 offset = local - float2(-0.26860, -0.12295);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37631;
        float edge = 1.0 - smoothstep(0.27012, 0.65575, abs(along));
        float envelope = edge * exp2(-across * across * 25.44649);
        float level = saturate(envelope + field.warp * 0.35290);
        float steps = 5.58546;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31083;
        ore += (level - bench) * 2.29174;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.02942, -0.95833, -0.28413);
    float alignment = dot(p, center);
    if (alignment <= 0.79240) return;
    float weight = smoothstep(0.79240, 0.98, alignment);
    const float3 east = float3(0.99468, 0.00000, 0.10298);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.88954, 0.45685);
        float2 offset = local - float2(0.01595, -0.08545);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15336;
        float edge = 1.0 - smoothstep(0.24109, 0.67430, abs(along));
        float envelope = edge * exp2(-across * across * 9.62360);
        float level = saturate(envelope + field.warp * 0.32788);
        float steps = 6.14119;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22969;
        ore += (level - bench) * 0.92348;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.48786, 0.87292);
        float2 offset = local - float2(-0.39969, -0.42081);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43839;
        float edge = 1.0 - smoothstep(0.27591, 0.78885, abs(along));
        float envelope = edge * exp2(-across * across * 28.19940);
        float level = saturate(envelope + field.warp * 0.29219);
        float steps = 6.20433;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17970;
        ore += (level - bench) * 2.10828;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.60793, 0.79399);
        float2 offset = local - float2(0.36239, -0.35533);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64326;
        float edge = 1.0 - smoothstep(0.16190, 1.01007, abs(along));
        float envelope = edge * exp2(-across * across * 8.60799);
        float level = saturate(envelope + field.warp * 0.30267);
        float steps = 5.12266;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32559;
        ore += (level - bench) * 1.52158;
        thermal -= bench * 0.04;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.85108, 0.52503);
        float2 offset = local - float2(0.21050, -0.42558);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64462;
        float edge = 1.0 - smoothstep(0.14587, 0.87111, abs(along));
        float envelope = edge * exp2(-across * across * 15.22081);
        float bend = sin(along * 6.58255 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.88733);
        rock += spine * 0.13996;
        ore += spine * 0.22407;
        thermal += spine * 0.08;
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
    Field field = sampleField(p, 33.64730);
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
