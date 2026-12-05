// Halcyon | Aeolian geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28543, 0.95833, -0.01135);
    float alignment = dot(p, center);
    if (alignment <= 0.87033) return;
    float weight = smoothstep(0.87033, 0.98, alignment);
    const float3 east = float3(0.03972, 0.00000, 0.99921);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.58247, -0.81285);
        float2 offset = local - float2(0.29777, 0.19500);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52854;
        float edge = 1.0 - smoothstep(0.16593, 0.81862, abs(along));
        float envelope = edge * exp2(-across * across * 19.90223);
        float wave = along * 24.74262 + across * across * 7.09880;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.22136;
        ore += envelope * (crest - 0.4) * 0.45924;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Dune episode 2
    {
        float2 axis = float2(-0.99120, 0.13234);
        float2 offset = local - float2(-0.27498, -0.43367);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43010;
        float edge = 1.0 - smoothstep(0.27567, 0.75446, abs(along));
        float envelope = edge * exp2(-across * across * 13.57879);
        float wave = along * 39.17966 + across * across * 8.22873;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.08343;
        ore += envelope * (crest - 0.4) * 0.20344;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.34071, 0.87500, 0.34394);
    float alignment = dot(p, center);
    if (alignment <= 0.78304) return;
    float weight = smoothstep(0.78304, 0.98, alignment);
    const float3 east = float3(-0.71043, 0.00000, -0.70376);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.10212, 0.99477);
        float2 offset = local - float2(0.30044, -0.45206);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50247;
        float edge = 1.0 - smoothstep(0.25809, 0.85678, abs(along));
        float envelope = edge * exp2(-across * across * 17.80365);
        float wave = along * 27.02138 + across * across * 10.77404;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.10511;
        ore += envelope * (crest - 0.4) * 0.43084;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.74177, 0.67066);
        float2 offset = local - float2(-0.04575, -0.42614);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61171;
        float edge = 1.0 - smoothstep(0.12956, 0.87524, abs(along));
        float envelope = edge * exp2(-across * across * 18.81405);
        float bend = sin(along * 3.42622 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.37419);
        rock += spine * 0.33577;
        ore += spine * 0.26719;
        thermal += spine * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.36455, -0.93119);
        float2 offset = local - float2(0.30880, -0.18306);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61497;
        float radius = length(float2(along * 1.01775, across)) * 2.12953;
        float rim = exp2(-abs(radius - 0.67247) * 14.97601);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10170 - core * 0.18154;
        ore += rim * 0.12219 + core * field.grain * 0.08;
        thermal -= core * 0.12911;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.08448, 0.79167, -0.60508);
    float alignment = dot(p, center);
    if (alignment <= 0.84577) return;
    float weight = smoothstep(0.84577, 0.98, alignment);
    const float3 east = float3(0.99039, 0.00000, 0.13827);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.81654, 0.57729);
        float2 offset = local - float2(0.16275, 0.13184);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49658;
        float edge = 1.0 - smoothstep(0.16445, 0.95781, abs(along));
        float envelope = edge * exp2(-across * across * 25.06964);
        float bend = sin(along * 6.58661 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.81798);
        rock += spine * 0.14970;
        ore += spine * 0.22604;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.28185, -0.95946);
        float2 offset = local - float2(-0.21750, 0.38545);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31021;
        float edge = 1.0 - smoothstep(0.25983, 0.91294, abs(along));
        float envelope = edge * exp2(-across * across * 17.28329);
        float bend = sin(along * 4.63459 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.58500);
        rock += spine * 0.26386;
        ore += spine * 0.18382;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.38924, 0.70833, 0.58886);
    float alignment = dot(p, center);
    if (alignment <= 0.79304) return;
    float weight = smoothstep(0.79304, 0.98, alignment);
    const float3 east = float3(-0.83423, 0.00000, 0.55142);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.91452, -0.40454);
        float2 offset = local - float2(-0.16550, -0.45144);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12005;
        float edge = 1.0 - smoothstep(0.25235, 0.70247, abs(along));
        float envelope = edge * exp2(-across * across * 26.72964);
        float bend = sin(along * 3.65481 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.05176);
        rock += spine * 0.29304;
        ore += spine * 0.18162;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.16624, -0.98609);
        float2 offset = local - float2(0.38027, -0.13923);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34271;
        float edge = 1.0 - smoothstep(0.13834, 1.02634, abs(along));
        float envelope = edge * exp2(-across * across * 23.51520);
        float level = saturate(envelope + field.warp * 0.17819);
        float steps = 8.62155;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19195;
        ore += (level - bench) * 1.81254;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.75150, 0.62500, -0.21125);
    float alignment = dot(p, center);
    if (alignment <= 0.82651) return;
    float weight = smoothstep(0.82651, 0.98, alignment);
    const float3 east = float3(0.27062, 0.00000, -0.96269);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.81648, 0.57737);
        float2 offset = local - float2(0.13745, 0.29923);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46160;
        float edge = 1.0 - smoothstep(0.21455, 0.73377, abs(along));
        float envelope = edge * exp2(-across * across * 21.51536);
        float level = saturate(envelope + field.warp * 0.17915);
        float steps = 7.36710;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18709;
        ore += (level - bench) * 1.12327;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.38279, -0.92383);
        float2 offset = local - float2(-0.01409, -0.19887);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29361;
        float radius = length(float2(along * 0.90231, across)) * 2.45087;
        float rim = exp2(-abs(radius - 0.60833) * 25.48813);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08083 - core * 0.30047;
        ore += rim * 0.24155 + core * field.grain * 0.08;
        thermal -= core * 0.12637;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.09595, -0.99539);
        float2 offset = local - float2(-0.28023, 0.44422);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51131;
        float edge = 1.0 - smoothstep(0.20091, 0.99793, abs(along));
        float envelope = edge * exp2(-across * across * 14.30945);
        float level = saturate(envelope + field.warp * 0.29403);
        float steps = 8.82199;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31001;
        ore += (level - bench) * 2.18974;
        thermal -= bench * 0.04;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.34100, 0.94006);
        float2 offset = local - float2(0.33385, 0.18210);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44870;
        float radius = length(float2(along * 0.87562, across)) * 1.89260;
        float rim = exp2(-abs(radius - 0.85788) * 29.48988);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12296 - core * 0.24706;
        ore += rim * 0.15627 + core * field.grain * 0.08;
        thermal -= core * 0.06393;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.70033, 0.54167, -0.46491);
    float alignment = dot(p, center);
    if (alignment <= 0.86012) return;
    float weight = smoothstep(0.86012, 0.98, alignment);
    const float3 east = float3(0.55307, 0.00000, 0.83313);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.00994, 0.99995);
        float2 offset = local - float2(-0.10216, 0.37905);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35970;
        float edge = 1.0 - smoothstep(0.23863, 0.80892, abs(along));
        float envelope = edge * exp2(-across * across * 23.84130);
        float level = saturate(envelope + field.warp * 0.21099);
        float steps = 6.25033;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14785;
        ore += (level - bench) * 1.02305;
        thermal -= bench * 0.04;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.72131, 0.69261);
        float2 offset = local - float2(-0.36318, 0.03611);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28962;
        float edge = 1.0 - smoothstep(0.24372, 0.96899, abs(along));
        float envelope = edge * exp2(-across * across * 25.59127);
        float wave = along * 25.42748 + across * across * 5.73531;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.17289;
        ore += envelope * (crest - 0.4) * 0.22525;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.26283, 0.45833, 0.84903);
    float alignment = dot(p, center);
    if (alignment <= 0.80421) return;
    float weight = smoothstep(0.80421, 0.98, alignment);
    const float3 east = float3(-0.95528, 0.00000, -0.29572);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.23158, 0.97282);
        float2 offset = local - float2(-0.11013, 0.39531);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15219;
        float edge = 1.0 - smoothstep(0.22386, 0.64383, abs(along));
        float envelope = edge * exp2(-across * across * 16.22333);
        float level = saturate(envelope + field.warp * 0.28769);
        float steps = 3.64421;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29890;
        ore += (level - bench) * 2.03321;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.07384, -0.99727);
        float2 offset = local - float2(0.33112, -0.00151);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27410;
        float edge = 1.0 - smoothstep(0.22456, 0.70054, abs(along));
        float envelope = edge * exp2(-across * across * 25.40851);
        float bend = sin(along * 5.81562 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.75714);
        rock += spine * 0.18165;
        ore += spine * 0.27335;
        thermal += spine * 0.08;
    }
    // Dune episode 3
    {
        float2 axis = float2(-0.60928, 0.79295);
        float2 offset = local - float2(0.04973, 0.14971);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60557;
        float edge = 1.0 - smoothstep(0.26310, 0.68324, abs(along));
        float envelope = edge * exp2(-across * across * 9.54778);
        float wave = along * 26.64085 + across * across * 10.86801;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.21402;
        ore += envelope * (crest - 0.4) * 0.24165;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.66727, -0.74482);
        float2 offset = local - float2(0.21977, -0.26224);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18092;
        float edge = 1.0 - smoothstep(0.18399, 1.03581, abs(along));
        float envelope = edge * exp2(-across * across * 11.72036);
        float level = saturate(envelope + field.warp * 0.26801);
        float steps = 6.78528;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22337;
        ore += (level - bench) * 1.08003;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.52871, 0.37500, -0.76148);
    float alignment = dot(p, center);
    if (alignment <= 0.78138) return;
    float weight = smoothstep(0.78138, 0.98, alignment);
    const float3 east = float3(0.82142, 0.00000, -0.57033);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.69007, -0.72374);
        float2 offset = local - float2(0.38416, -0.47796);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46661;
        float edge = 1.0 - smoothstep(0.16445, 1.03122, abs(along));
        float envelope = edge * exp2(-across * across * 24.01219);
        float wave = along * 33.61415 + across * across * 3.69298;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.13303;
        ore += envelope * (crest - 0.4) * 0.31072;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.36431, -0.93128);
        float2 offset = local - float2(-0.12797, -0.34239);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17206;
        float edge = 1.0 - smoothstep(0.26607, 0.65777, abs(along));
        float envelope = edge * exp2(-across * across * 27.66778);
        float level = saturate(envelope + field.warp * 0.22982);
        float steps = 8.76388;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19964;
        ore += (level - bench) * 1.17194;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.37270, 0.92795);
        float2 offset = local - float2(0.24028, 0.44520);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41309;
        float edge = 1.0 - smoothstep(0.12278, 0.96214, abs(along));
        float envelope = edge * exp2(-across * across * 13.72477);
        float level = saturate(envelope + field.warp * 0.27724);
        float steps = 4.90633;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17254;
        ore += (level - bench) * 1.39984;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.93047, 0.29167, 0.22170);
    float alignment = dot(p, center);
    if (alignment <= 0.87171) return;
    float weight = smoothstep(0.87171, 0.98, alignment);
    const float3 east = float3(-0.23178, 0.00000, 0.97277);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.75631, 0.65421);
        float2 offset = local - float2(0.08630, -0.32360);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10181;
        float edge = 1.0 - smoothstep(0.17288, 0.96239, abs(along));
        float envelope = edge * exp2(-across * across * 7.21220);
        float level = saturate(envelope + field.warp * 0.27275);
        float steps = 7.00047;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24926;
        ore += (level - bench) * 2.32878;
        thermal -= bench * 0.04;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.21909, -0.97570);
        float2 offset = local - float2(-0.36239, 0.11517);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19984;
        float edge = 1.0 - smoothstep(0.22074, 0.74360, abs(along));
        float envelope = edge * exp2(-across * across * 26.74473);
        float wave = along * 26.00696 + across * across * 5.38870;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.22582;
        ore += envelope * (crest - 0.4) * 0.23404;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Dune episode 3
    {
        float2 axis = float2(-0.83297, 0.55331);
        float2 offset = local - float2(-0.36212, 0.19815);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40197;
        float edge = 1.0 - smoothstep(0.20030, 0.75121, abs(along));
        float envelope = edge * exp2(-across * across * 25.20583);
        float wave = along * 18.19294 + across * across * 9.38493;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.19993;
        ore += envelope * (crest - 0.4) * 0.45126;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Dune episode 4
    {
        float2 axis = float2(0.78619, 0.61799);
        float2 offset = local - float2(0.27063, 0.11089);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36913;
        float edge = 1.0 - smoothstep(0.14904, 0.92543, abs(along));
        float envelope = edge * exp2(-across * across * 28.26950);
        float wave = along * 38.24522 + across * across * 9.52549;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.15602;
        ore += envelope * (crest - 0.4) * 0.37859;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88973, 0.20833, 0.40617);
    float alignment = dot(p, center);
    if (alignment <= 0.85017) return;
    float weight = smoothstep(0.85017, 0.98, alignment);
    const float3 east = float3(-0.41528, 0.00000, -0.90969);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.06022, -0.99819);
        float2 offset = local - float2(0.18714, -0.46804);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45050;
        float radius = length(float2(along * 1.12348, across)) * 3.77759;
        float rim = exp2(-abs(radius - 0.64159) * 23.70806);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15581 - core * 0.19603;
        ore += rim * 0.14006 + core * field.grain * 0.08;
        thermal -= core * 0.11702;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.03074, -0.99953);
        float2 offset = local - float2(-0.46109, -0.17253);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24086;
        float edge = 1.0 - smoothstep(0.27800, 0.89204, abs(along));
        float envelope = edge * exp2(-across * across * 21.82197);
        float level = saturate(envelope + field.warp * 0.24185);
        float steps = 7.51393;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27476;
        ore += (level - bench) * 1.76487;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.48712, 0.12500, -0.86435);
    float alignment = dot(p, center);
    if (alignment <= 0.83867) return;
    float weight = smoothstep(0.83867, 0.98, alignment);
    const float3 east = float3(0.87118, 0.00000, 0.49097);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.96160, -0.27446);
        float2 offset = local - float2(0.39654, -0.42015);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45736;
        float edge = 1.0 - smoothstep(0.21851, 0.79078, abs(along));
        float envelope = edge * exp2(-across * across * 13.78528);
        float level = saturate(envelope + field.warp * 0.20420);
        float steps = 4.71004;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26240;
        ore += (level - bench) * 2.10028;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.94966, 0.31328);
        float2 offset = local - float2(-0.23902, -0.21536);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49552;
        float radius = length(float2(along * 0.88829, across)) * 3.98375;
        float rim = exp2(-abs(radius - 0.89981) * 17.74352);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10400 - core * 0.22524;
        ore += rim * 0.16707 + core * field.grain * 0.08;
        thermal -= core * 0.14535;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.94036, 0.34019);
        float2 offset = local - float2(0.44412, -0.44894);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47997;
        float edge = 1.0 - smoothstep(0.25003, 0.82589, abs(along));
        float envelope = edge * exp2(-across * across * 8.58254);
        float level = saturate(envelope + field.warp * 0.30739);
        float steps = 6.63339;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31781;
        ore += (level - bench) * 1.37959;
        thermal -= bench * 0.04;
    }
    // Dune episode 4
    {
        float2 axis = float2(0.95379, 0.30048);
        float2 offset = local - float2(0.12518, 0.45145);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20286;
        float edge = 1.0 - smoothstep(0.19481, 0.90882, abs(along));
        float envelope = edge * exp2(-across * across * 21.37152);
        float wave = along * 37.64198 + across * across * 7.56069;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.12042;
        ore += envelope * (crest - 0.4) * 0.30355;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.24122, 0.04167, 0.96958);
    float alignment = dot(p, center);
    if (alignment <= 0.80783) return;
    float weight = smoothstep(0.80783, 0.98, alignment);
    const float3 east = float3(-0.97042, 0.00000, 0.24143);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.96386, -0.26641);
        float2 offset = local - float2(-0.14686, -0.30816);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50601;
        float edge = 1.0 - smoothstep(0.18764, 0.72297, abs(along));
        float envelope = edge * exp2(-across * across * 15.58725);
        float bend = sin(along * 5.13456 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.56239);
        rock += spine * 0.23731;
        ore += spine * 0.15246;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.92498, -0.38002);
        float2 offset = local - float2(0.13375, -0.34171);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50233;
        float edge = 1.0 - smoothstep(0.12251, 0.86356, abs(along));
        float envelope = edge * exp2(-across * across * 16.30695);
        float bend = sin(along * 4.27448 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.80315);
        rock += spine * 0.34410;
        ore += spine * 0.23240;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.91704, -0.04167, -0.39661);
    float alignment = dot(p, center);
    if (alignment <= 0.87518) return;
    float weight = smoothstep(0.87518, 0.98, alignment);
    const float3 east = float3(0.39695, 0.00000, -0.91784);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.39511, -0.91863);
        float2 offset = local - float2(-0.03123, 0.07935);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26974;
        float edge = 1.0 - smoothstep(0.28497, 0.81621, abs(along));
        float envelope = edge * exp2(-across * across * 13.42170);
        float wave = along * 33.40088 + across * across * 6.08200;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.21840;
        ore += envelope * (crest - 0.4) * 0.38979;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.12090, 0.99266);
        float2 offset = local - float2(-0.45663, -0.42002);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57532;
        float edge = 1.0 - smoothstep(0.13101, 0.82778, abs(along));
        float envelope = edge * exp2(-across * across * 21.55099);
        float level = saturate(envelope + field.warp * 0.34115);
        float steps = 8.05821;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30622;
        ore += (level - bench) * 2.23018;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.98394, -0.12500, -0.12741);
    float alignment = dot(p, center);
    if (alignment <= 0.81967) return;
    float weight = smoothstep(0.81967, 0.98, alignment);
    const float3 east = float3(0.12842, 0.00000, 0.99172);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.65339, 0.75702);
        float2 offset = local - float2(0.05023, -0.31645);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42899;
        float radius = length(float2(along * 1.16988, across)) * 2.05349;
        float rim = exp2(-abs(radius - 0.68068) * 23.64571);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19979 - core * 0.21784;
        ore += rim * 0.16635 + core * field.grain * 0.08;
        thermal -= core * 0.13310;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.71103, -0.70316);
        float2 offset = local - float2(0.31790, -0.14858);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30809;
        float edge = 1.0 - smoothstep(0.15627, 1.04282, abs(along));
        float envelope = edge * exp2(-across * across * 19.30767);
        float level = saturate(envelope + field.warp * 0.17593);
        float steps = 5.42356;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20592;
        ore += (level - bench) * 1.96284;
        thermal -= bench * 0.04;
    }
    // Dune episode 3
    {
        float2 axis = float2(0.42471, 0.90533);
        float2 offset = local - float2(0.29796, -0.05626);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64039;
        float edge = 1.0 - smoothstep(0.14419, 0.65123, abs(along));
        float envelope = edge * exp2(-across * across * 24.09685);
        float wave = along * 35.10596 + across * across * 10.10622;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.13629;
        ore += envelope * (crest - 0.4) * 0.27799;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.65909, -0.20833, 0.72263);
    float alignment = dot(p, center);
    if (alignment <= 0.80980) return;
    float weight = smoothstep(0.80980, 0.98, alignment);
    const float3 east = float3(-0.73884, 0.00000, -0.67388);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.92478, -0.38051);
        float2 offset = local - float2(0.43287, 0.17090);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33349;
        float edge = 1.0 - smoothstep(0.26478, 0.84120, abs(along));
        float envelope = edge * exp2(-across * across * 28.50239);
        float wave = along * 36.36224 + across * across * 7.99454;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.15033;
        ore += envelope * (crest - 0.4) * 0.22252;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.99391, 0.11024);
        float2 offset = local - float2(0.30362, -0.19900);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13853;
        float edge = 1.0 - smoothstep(0.28812, 0.70867, abs(along));
        float envelope = edge * exp2(-across * across * 15.13502);
        float wave = along * 35.96535 + across * across * 5.77492;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.12796;
        ore += envelope * (crest - 0.4) * 0.26690;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.81720, -0.57636);
        float2 offset = local - float2(0.15592, 0.43612);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26247;
        float radius = length(float2(along * 1.20338, across)) * 3.09343;
        float rim = exp2(-abs(radius - 0.86441) * 29.01305);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07019 - core * 0.31476;
        ore += rim * 0.12618 + core * field.grain * 0.08;
        thermal -= core * 0.15026;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.15362, -0.29167, -0.94410);
    float alignment = dot(p, center);
    if (alignment <= 0.86626) return;
    float weight = smoothstep(0.86626, 0.98, alignment);
    const float3 east = float3(0.98702, 0.00000, -0.16060);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.12198, 0.99253);
        float2 offset = local - float2(-0.20770, 0.19332);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30383;
        float edge = 1.0 - smoothstep(0.19347, 0.98837, abs(along));
        float envelope = edge * exp2(-across * across * 13.62035);
        float wave = along * 15.09371 + across * across * 11.30973;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.16366;
        ore += envelope * (crest - 0.4) * 0.40855;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.59366, -0.80472);
        float2 offset = local - float2(0.03973, -0.33823);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08695;
        float radius = length(float2(along * 1.05467, across)) * 2.21381;
        float rim = exp2(-abs(radius - 0.83255) * 25.35349);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08487 - core * 0.14446;
        ore += rim * 0.18270 + core * field.grain * 0.08;
        thermal -= core * 0.10577;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.63829, -0.37500, 0.67228);
    float alignment = dot(p, center);
    if (alignment <= 0.76948) return;
    float weight = smoothstep(0.76948, 0.98, alignment);
    const float3 east = float3(-0.72520, 0.00000, 0.68854);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.33051, 0.94380);
        float2 offset = local - float2(0.28077, 0.35190);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11552;
        float edge = 1.0 - smoothstep(0.22103, 0.83114, abs(along));
        float envelope = edge * exp2(-across * across * 25.82407);
        float bend = sin(along * 7.43867 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.06438);
        rock += spine * 0.25758;
        ore += spine * 0.16157;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.03809, 0.99927);
        float2 offset = local - float2(0.36633, 0.18462);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36444;
        float edge = 1.0 - smoothstep(0.28481, 0.81080, abs(along));
        float envelope = edge * exp2(-across * across * 14.39207);
        float bend = sin(along * 5.81523 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.09168);
        rock += spine * 0.37332;
        ore += spine * 0.27685;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88365, -0.45833, 0.09537);
    float alignment = dot(p, center);
    if (alignment <= 0.77392) return;
    float weight = smoothstep(0.77392, 0.98, alignment);
    const float3 east = float3(-0.10730, 0.00000, -0.99423);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.69227, 0.72164);
        float2 offset = local - float2(-0.01397, -0.41031);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51013;
        float radius = length(float2(along * 0.80565, across)) * 4.14392;
        float rim = exp2(-abs(radius - 0.71631) * 20.50025);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17612 - core * 0.31595;
        ore += rim * 0.33967 + core * field.grain * 0.08;
        thermal -= core * 0.11279;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.02256, 0.99975);
        float2 offset = local - float2(-0.03073, 0.16120);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26783;
        float edge = 1.0 - smoothstep(0.26256, 0.68937, abs(along));
        float envelope = edge * exp2(-across * across * 7.27373);
        float level = saturate(envelope + field.warp * 0.28688);
        float steps = 7.30496;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31211;
        ore += (level - bench) * 1.12002;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.35400, -0.93525);
        float2 offset = local - float2(0.30080, -0.03188);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19390;
        float edge = 1.0 - smoothstep(0.23040, 0.63578, abs(along));
        float envelope = edge * exp2(-across * across * 10.15033);
        float level = saturate(envelope + field.warp * 0.25941);
        float steps = 4.90732;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30733;
        ore += (level - bench) * 1.17388;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.65068, -0.54167, -0.53218);
    float alignment = dot(p, center);
    if (alignment <= 0.86369) return;
    float weight = smoothstep(0.86369, 0.98, alignment);
    const float3 east = float3(0.63310, 0.00000, 0.77407);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.18201, -0.98330);
        float2 offset = local - float2(-0.09412, -0.01726);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28552;
        float edge = 1.0 - smoothstep(0.14124, 1.02825, abs(along));
        float envelope = edge * exp2(-across * across * 11.08294);
        float wave = along * 32.84794 + across * across * 4.31929;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.09428;
        ore += envelope * (crest - 0.4) * 0.40561;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.97737, -0.21152);
        float2 offset = local - float2(0.24989, -0.22593);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27354;
        float radius = length(float2(along * 1.03831, across)) * 1.53236;
        float rim = exp2(-abs(radius - 0.77895) * 22.49697);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19898 - core * 0.21856;
        ore += rim * 0.35583 + core * field.grain * 0.08;
        thermal -= core * 0.11860;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.02802, -0.62500, 0.78012);
    float alignment = dot(p, center);
    if (alignment <= 0.86420) return;
    float weight = smoothstep(0.86420, 0.98, alignment);
    const float3 east = float3(-0.99936, 0.00000, -0.03590);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.52430, 0.85153);
        float2 offset = local - float2(0.43116, -0.35775);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53349;
        float radius = length(float2(along * 1.04036, across)) * 2.77470;
        float rim = exp2(-abs(radius - 0.86859) * 8.04345);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10983 - core * 0.18196;
        ore += rim * 0.16257 + core * field.grain * 0.08;
        thermal -= core * 0.10026;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.66064, -0.75070);
        float2 offset = local - float2(-0.35473, -0.28037);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19179;
        float edge = 1.0 - smoothstep(0.22781, 0.78541, abs(along));
        float envelope = edge * exp2(-across * across * 22.56390);
        float level = saturate(envelope + field.warp * 0.33084);
        float steps = 6.05304;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18967;
        ore += (level - bench) * 1.02407;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.42323, -0.70833, -0.56493);
    float alignment = dot(p, center);
    if (alignment <= 0.78107) return;
    float weight = smoothstep(0.78107, 0.98, alignment);
    const float3 east = float3(0.80032, 0.00000, -0.59958);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.99963, -0.02729);
        float2 offset = local - float2(0.46258, 0.11772);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36092;
        float edge = 1.0 - smoothstep(0.14193, 0.91644, abs(along));
        float envelope = edge * exp2(-across * across * 25.62129);
        float wave = along * 23.34241 + across * across * 9.29978;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.10015;
        ore += envelope * (crest - 0.4) * 0.42358;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.06484, 0.99790);
        float2 offset = local - float2(-0.10787, 0.43922);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24692;
        float radius = length(float2(along * 1.11668, across)) * 3.10568;
        float rim = exp2(-abs(radius - 0.58275) * 27.17432);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07680 - core * 0.25926;
        ore += rim * 0.19582 + core * field.grain * 0.08;
        thermal -= core * 0.14321;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60491, -0.79167, 0.08575);
    float alignment = dot(p, center);
    if (alignment <= 0.87305) return;
    float weight = smoothstep(0.87305, 0.98, alignment);
    const float3 east = float3(-0.14036, 0.00000, 0.99010);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.37090, 0.92867);
        float2 offset = local - float2(0.09373, -0.02193);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25778;
        float radius = length(float2(along * 1.21649, across)) * 4.07863;
        float rim = exp2(-abs(radius - 0.71778) * 18.90625);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16926 - core * 0.14567;
        ore += rim * 0.30520 + core * field.grain * 0.08;
        thermal -= core * 0.10764;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.27369, -0.96182);
        float2 offset = local - float2(0.11255, -0.27000);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43335;
        float edge = 1.0 - smoothstep(0.26490, 0.79550, abs(along));
        float envelope = edge * exp2(-across * across * 23.57444);
        float bend = sin(along * 7.86958 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.45855);
        rock += spine * 0.31525;
        ore += spine * 0.16153;
        thermal += spine * 0.08;
    }
    // Dune episode 3
    {
        float2 axis = float2(-0.90089, 0.43404);
        float2 offset = local - float2(-0.08569, 0.27532);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27526;
        float edge = 1.0 - smoothstep(0.16414, 0.97759, abs(along));
        float envelope = edge * exp2(-across * across * 28.86484);
        float wave = along * 36.21735 + across * across * 9.03509;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.11652;
        ore += envelope * (crest - 0.4) * 0.45715;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.13669, 0.99061);
        float2 offset = local - float2(-0.39961, -0.13832);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36291;
        float edge = 1.0 - smoothstep(0.25363, 0.74311, abs(along));
        float envelope = edge * exp2(-across * across * 15.75458);
        float level = saturate(envelope + field.warp * 0.19016);
        float steps = 3.75417;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27081;
        ore += (level - bench) * 1.94290;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.38319, -0.87500, 0.29587);
    float alignment = dot(p, center);
    if (alignment <= 0.80652) return;
    float weight = smoothstep(0.80652, 0.98, alignment);
    const float3 east = float3(-0.61115, 0.00000, -0.79151);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.61414, -0.78920);
        float2 offset = local - float2(-0.41960, -0.35227);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41221;
        float edge = 1.0 - smoothstep(0.19571, 0.84833, abs(along));
        float envelope = edge * exp2(-across * across * 13.70010);
        float bend = sin(along * 5.00098 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.06461);
        rock += spine * 0.35798;
        ore += spine * 0.19492;
        thermal += spine * 0.08;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.36586, 0.93067);
        float2 offset = local - float2(-0.04503, 0.00783);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40493;
        float edge = 1.0 - smoothstep(0.18245, 0.73194, abs(along));
        float envelope = edge * exp2(-across * across * 28.22307);
        float wave = along * 36.41293 + across * across * 11.23168;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.22343;
        ore += envelope * (crest - 0.4) * 0.33496;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.04296, -0.95833, -0.28240);
    float alignment = dot(p, center);
    if (alignment <= 0.80915) return;
    float weight = smoothstep(0.80915, 0.98, alignment);
    const float3 east = float3(0.98863, 0.00000, 0.15039);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.95285, -0.30344);
        float2 offset = local - float2(-0.22846, -0.15221);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33916;
        float edge = 1.0 - smoothstep(0.24029, 0.89206, abs(along));
        float envelope = edge * exp2(-across * across * 8.88110);
        float bend = sin(along * 5.08781 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.82103);
        rock += spine * 0.20736;
        ore += spine * 0.21482;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.80698, -0.59058);
        float2 offset = local - float2(-0.12664, -0.35839);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47296;
        float edge = 1.0 - smoothstep(0.17939, 0.66733, abs(along));
        float envelope = edge * exp2(-across * across * 7.70553);
        float bend = sin(along * 7.33581 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.34158);
        rock += spine * 0.32723;
        ore += spine * 0.12575;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.86944, 0.49403);
        float2 offset = local - float2(0.06776, 0.00600);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41434;
        float edge = 1.0 - smoothstep(0.26527, 0.81721, abs(along));
        float envelope = edge * exp2(-across * across * 8.05048);
        float level = saturate(envelope + field.warp * 0.13513);
        float steps = 5.80670;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20040;
        ore += (level - bench) * 1.21027;
        thermal -= bench * 0.04;
    }
    // Fold episode 4
    {
        float2 axis = float2(-0.39036, -0.92066);
        float2 offset = local - float2(0.34470, -0.43116);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16534;
        float edge = 1.0 - smoothstep(0.18642, 0.67373, abs(along));
        float envelope = edge * exp2(-across * across * 19.74658);
        float bend = sin(along * 3.95981 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.73647);
        rock += spine * 0.24535;
        ore += spine * 0.30384;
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
    Field field = sampleField(p, 12.84259);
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
