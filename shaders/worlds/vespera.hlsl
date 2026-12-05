// Vespera | Ferric geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28545, 0.95833, -0.01073);
    float alignment = dot(p, center);
    if (alignment <= 0.83439) return;
    float weight = smoothstep(0.83439, 0.98, alignment);
    const float3 east = float3(0.03756, 0.00000, 0.99929);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.98832, 0.15237);
        float2 offset = local - float2(0.31763, 0.14886);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33449;
        float edge = 1.0 - smoothstep(0.17680, 0.68925, abs(along));
        float envelope = edge * exp2(-across * across * 17.13266);
        float bend = sin(along * 3.92977 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.32399);
        rock += spine * 0.32471;
        ore += spine * 0.13397;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.99146, -0.13039);
        float2 offset = local - float2(-0.36477, 0.30996);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08935;
        float edge = 1.0 - smoothstep(0.18455, 0.94905, abs(along));
        float envelope = edge * exp2(-across * across * 19.02924);
        float bend = sin(along * 6.80844 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.60835);
        rock += spine * 0.19056;
        ore += spine * 0.26137;
        thermal += spine * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.22618, 0.97409);
        float2 offset = local - float2(-0.20437, -0.35729);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42912;
        float radius = length(float2(along * 0.90169, across)) * 2.04552;
        float rim = exp2(-abs(radius - 0.69576) * 11.89735);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15969 - core * 0.17150;
        ore += rim * 0.18504 + core * field.grain * 0.08;
        thermal -= core * 0.03072;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.94882, 0.31582);
        float2 offset = local - float2(-0.44675, -0.31790);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50835;
        float radius = length(float2(along * 0.92085, across)) * 2.00397;
        float rim = exp2(-abs(radius - 0.92253) * 25.84411);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07145 - core * 0.29089;
        ore += rim * 0.13271 + core * field.grain * 0.08;
        thermal -= core * 0.12988;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.31356, 0.87500, 0.36886);
    float alignment = dot(p, center);
    if (alignment <= 0.78638) return;
    float weight = smoothstep(0.78638, 0.98, alignment);
    const float3 east = float3(-0.76191, 0.00000, -0.64768);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.98282, -0.18458);
        float2 offset = local - float2(0.46397, -0.24057);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33165;
        float edge = 1.0 - smoothstep(0.22279, 0.87080, abs(along));
        float envelope = edge * exp2(-across * across * 20.82718);
        float bend = sin(along * 7.00055 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.67350);
        rock += spine * 0.13741;
        ore += spine * 0.30591;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.10610, -0.99436);
        float2 offset = local - float2(-0.03604, -0.28588);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37757;
        float radius = length(float2(along * 1.01598, across)) * 1.96622;
        float rim = exp2(-abs(radius - 0.78586) * 25.39933);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18456 - core * 0.30505;
        ore += rim * 0.22831 + core * field.grain * 0.08;
        thermal -= core * 0.09489;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.13490, -0.99086);
        float2 offset = local - float2(-0.29606, -0.20853);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39410;
        float edge = 1.0 - smoothstep(0.22942, 0.90627, abs(along));
        float envelope = edge * exp2(-across * across * 19.69642);
        float seam = edge * exp2(-abs(across) * 19.33164);
        float slip = tanh(across * 19.26777) * envelope;
        rock += slip * 0.14015 - seam * 0.09442;
        ore += seam * 0.25645;
        thermal += seam * 0.25525;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.33429, -0.94247);
        float2 offset = local - float2(0.11356, -0.38979);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41664;
        float edge = 1.0 - smoothstep(0.22869, 1.01417, abs(along));
        float envelope = edge * exp2(-across * across * 17.74654);
        float level = saturate(envelope + field.warp * 0.25180);
        float steps = 3.14639;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.15109;
        ore += (level - bench) * 1.61841;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.09271, 0.79167, -0.60388);
    float alignment = dot(p, center);
    if (alignment <= 0.84277) return;
    float weight = smoothstep(0.84277, 0.98, alignment);
    const float3 east = float3(0.98842, 0.00000, 0.15175);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.69758, -0.71651);
        float2 offset = local - float2(-0.27828, -0.24955);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19420;
        float edge = 1.0 - smoothstep(0.23071, 0.92055, abs(along));
        float envelope = edge * exp2(-across * across * 21.58058);
        float level = saturate(envelope + field.warp * 0.25341);
        float steps = 4.72505;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23155;
        ore += (level - bench) * 0.99431;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.31629, 0.94866);
        float2 offset = local - float2(-0.06650, -0.38304);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53207;
        float edge = 1.0 - smoothstep(0.19447, 0.96348, abs(along));
        float envelope = edge * exp2(-across * across * 24.59393);
        float bend = sin(along * 3.95867 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.70857);
        rock += spine * 0.23638;
        ore += spine * 0.29706;
        thermal += spine * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.92759, -0.37359);
        float2 offset = local - float2(0.01353, 0.14895);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61974;
        float radius = length(float2(along * 1.14539, across)) * 3.84899;
        float rim = exp2(-abs(radius - 0.91554) * 26.93558);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10107 - core * 0.33925;
        ore += rim * 0.23135 + core * field.grain * 0.08;
        thermal -= core * 0.05750;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.19928, -0.97994);
        float2 offset = local - float2(-0.15181, 0.25146);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35946;
        float radius = length(float2(along * 0.81094, across)) * 3.77876;
        float rim = exp2(-abs(radius - 0.67293) * 9.00236);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10187 - core * 0.29886;
        ore += rim * 0.22923 + core * field.grain * 0.08;
        thermal -= core * 0.04042;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.40633, 0.70833, 0.57720);
    float alignment = dot(p, center);
    if (alignment <= 0.79432) return;
    float weight = smoothstep(0.79432, 0.98, alignment);
    const float3 east = float3(-0.81770, 0.00000, 0.57564);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.02175, 0.99976);
        float2 offset = local - float2(0.14171, -0.40282);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23886;
        float edge = 1.0 - smoothstep(0.23354, 0.77001, abs(along));
        float envelope = edge * exp2(-across * across * 8.45178);
        float bend = sin(along * 7.64692 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.52989);
        rock += spine * 0.23781;
        ore += spine * 0.30942;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.15915, 0.98725);
        float2 offset = local - float2(-0.03312, 0.42821);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25626;
        float edge = 1.0 - smoothstep(0.19537, 0.73009, abs(along));
        float envelope = edge * exp2(-across * across * 10.85183);
        float bend = sin(along * 7.97452 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.20560);
        rock += spine * 0.35623;
        ore += spine * 0.23790;
        thermal += spine * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.99704, -0.07683);
        float2 offset = local - float2(0.07072, 0.10063);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34887;
        float radius = length(float2(along * 1.17359, across)) * 4.00452;
        float rim = exp2(-abs(radius - 0.89423) * 24.29466);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14600 - core * 0.24284;
        ore += rim * 0.19400 + core * field.grain * 0.08;
        thermal -= core * 0.09416;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77775, 0.62500, -0.06691);
    float alignment = dot(p, center);
    if (alignment <= 0.76574) return;
    float weight = smoothstep(0.76574, 0.98, alignment);
    const float3 east = float3(0.08572, 0.00000, -0.99632);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.65981, -0.75143);
        float2 offset = local - float2(0.25169, 0.09145);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38614;
        float edge = 1.0 - smoothstep(0.24313, 0.86534, abs(along));
        float envelope = edge * exp2(-across * across * 7.31522);
        float bend = sin(along * 3.60803 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.96803);
        rock += spine * 0.28565;
        ore += spine * 0.22577;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.19722, -0.98036);
        float2 offset = local - float2(0.12492, 0.03583);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61983;
        float radius = length(float2(along * 1.04034, across)) * 3.87176;
        float rim = exp2(-abs(radius - 0.88908) * 10.49548);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08514 - core * 0.18087;
        ore += rim * 0.34788 + core * field.grain * 0.08;
        thermal -= core * 0.04754;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.11702, -0.99313);
        float2 offset = local - float2(0.26836, 0.42572);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31364;
        float radius = length(float2(along * 1.20296, across)) * 3.79940;
        float rim = exp2(-abs(radius - 0.66192) * 24.93851);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19206 - core * 0.27923;
        ore += rim * 0.27135 + core * field.grain * 0.08;
        thermal -= core * 0.09719;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.75632, 0.54167, -0.36685);
    float alignment = dot(p, center);
    if (alignment <= 0.86083) return;
    float weight = smoothstep(0.86083, 0.98, alignment);
    const float3 east = float3(0.43642, 0.00000, 0.89974);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.96726, -0.25380);
        float2 offset = local - float2(-0.27123, -0.07689);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39725;
        float radius = length(float2(along * 1.26269, across)) * 3.70284;
        float rim = exp2(-abs(radius - 0.68422) * 26.06884);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18836 - core * 0.19324;
        ore += rim * 0.12973 + core * field.grain * 0.08;
        thermal -= core * 0.06735;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.34199, -0.93970);
        float2 offset = local - float2(-0.23525, -0.19294);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63142;
        float radius = length(float2(along * 0.99755, across)) * 3.62333;
        float rim = exp2(-abs(radius - 0.82503) * 20.76224);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09738 - core * 0.17007;
        ore += rim * 0.21148 + core * field.grain * 0.08;
        thermal -= core * 0.09860;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.99403, 0.10910);
        float2 offset = local - float2(-0.30614, -0.43633);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40510;
        float radius = length(float2(along * 1.09534, across)) * 3.24814;
        float rim = exp2(-abs(radius - 0.90745) * 30.47392);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18697 - core * 0.22808;
        ore += rim * 0.23743 + core * field.grain * 0.08;
        thermal -= core * 0.13818;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.28905, 0.45833, 0.84046);
    float alignment = dot(p, center);
    if (alignment <= 0.84002) return;
    float weight = smoothstep(0.84002, 0.98, alignment);
    const float3 east = float3(-0.94564, 0.00000, -0.32522);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.88675, -0.46225);
        float2 offset = local - float2(0.27752, -0.21441);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59467;
        float edge = 1.0 - smoothstep(0.15236, 0.69548, abs(along));
        float envelope = edge * exp2(-across * across * 19.95390);
        float bend = sin(along * 5.69924 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.66968);
        rock += spine * 0.22651;
        ore += spine * 0.29857;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.34693, -0.93789);
        float2 offset = local - float2(0.44730, 0.34060);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08469;
        float edge = 1.0 - smoothstep(0.23228, 1.03333, abs(along));
        float envelope = edge * exp2(-across * across * 21.22796);
        float bend = sin(along * 3.99284 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.56578);
        rock += spine * 0.27847;
        ore += spine * 0.12413;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.33336, 0.37500, -0.86501);
    float alignment = dot(p, center);
    if (alignment <= 0.86509) return;
    float weight = smoothstep(0.86509, 0.98, alignment);
    const float3 east = float3(0.93310, 0.00000, -0.35961);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.92613, 0.37721);
        float2 offset = local - float2(-0.06732, -0.38764);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10427;
        float radius = length(float2(along * 1.22147, across)) * 3.17125;
        float rim = exp2(-abs(radius - 0.91658) * 16.91165);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15501 - core * 0.17608;
        ore += rim * 0.21829 + core * field.grain * 0.08;
        thermal -= core * 0.13620;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.93427, -0.35657);
        float2 offset = local - float2(0.15649, 0.23218);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11682;
        float radius = length(float2(along * 0.91960, across)) * 3.06751;
        float rim = exp2(-abs(radius - 0.72228) * 13.10315);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14977 - core * 0.12117;
        ore += rim * 0.22204 + core * field.grain * 0.08;
        thermal -= core * 0.07727;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.90072, 0.29167, 0.32193);
    float alignment = dot(p, center);
    if (alignment <= 0.87095) return;
    float weight = smoothstep(0.87095, 0.98, alignment);
    const float3 east = float3(-0.33657, 0.00000, 0.94166);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.63016, 0.77646);
        float2 offset = local - float2(-0.34570, -0.45446);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33709;
        float radius = length(float2(along * 0.97221, across)) * 1.91786;
        float rim = exp2(-abs(radius - 0.57647) * 18.80137);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08496 - core * 0.23143;
        ore += rim * 0.24849 + core * field.grain * 0.08;
        thermal -= core * 0.12554;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.37228, 0.92812);
        float2 offset = local - float2(-0.37860, 0.32240);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62400;
        float edge = 1.0 - smoothstep(0.19141, 0.70960, abs(along));
        float envelope = edge * exp2(-across * across * 22.93223);
        float bend = sin(along * 5.42480 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.69942);
        rock += spine * 0.33505;
        ore += spine * 0.12942;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.69816, 0.71594);
        float2 offset = local - float2(0.28566, -0.16636);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26706;
        float edge = 1.0 - smoothstep(0.22040, 0.76950, abs(along));
        float envelope = edge * exp2(-across * across * 19.43031);
        float level = saturate(envelope + field.warp * 0.14439);
        float steps = 6.32237;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14869;
        ore += (level - bench) * 2.29504;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.90217, -0.43139);
        float2 offset = local - float2(0.00657, 0.39302);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64161;
        float edge = 1.0 - smoothstep(0.18762, 0.79198, abs(along));
        float envelope = edge * exp2(-across * across * 11.18508);
        float level = saturate(envelope + field.warp * 0.30406);
        float steps = 5.70497;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24125;
        ore += (level - bench) * 1.89931;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.93763, 0.20833, 0.27830);
    float alignment = dot(p, center);
    if (alignment <= 0.85499) return;
    float weight = smoothstep(0.85499, 0.98, alignment);
    const float3 east = float3(-0.28455, 0.00000, -0.95866);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.59244, -0.80561);
        float2 offset = local - float2(0.05280, -0.40548);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51100;
        float radius = length(float2(along * 0.83493, across)) * 2.15549;
        float rim = exp2(-abs(radius - 0.69037) * 14.53662);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16810 - core * 0.27165;
        ore += rim * 0.24838 + core * field.grain * 0.08;
        thermal -= core * 0.13118;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.95322, 0.30229);
        float2 offset = local - float2(-0.44152, 0.32674);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38978;
        float edge = 1.0 - smoothstep(0.20067, 0.75486, abs(along));
        float envelope = edge * exp2(-across * across * 21.10754);
        float level = saturate(envelope + field.warp * 0.26539);
        float steps = 7.73543;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14485;
        ore += (level - bench) * 2.39936;
        thermal -= bench * 0.04;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.99931, -0.03713);
        float2 offset = local - float2(0.05882, -0.42648);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46467;
        float radius = length(float2(along * 1.18181, across)) * 1.92573;
        float rim = exp2(-abs(radius - 0.57038) * 16.16546);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19086 - core * 0.24850;
        ore += rim * 0.18337 + core * field.grain * 0.08;
        thermal -= core * 0.06413;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.37817, 0.12500, -0.91726);
    float alignment = dot(p, center);
    if (alignment <= 0.84978) return;
    float weight = smoothstep(0.84978, 0.98, alignment);
    const float3 east = float3(0.92451, 0.00000, 0.38116);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.91183, -0.41057);
        float2 offset = local - float2(-0.11328, -0.01142);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44174;
        float edge = 1.0 - smoothstep(0.15620, 0.63793, abs(along));
        float envelope = edge * exp2(-across * across * 12.57901);
        float level = saturate(envelope + field.warp * 0.34015);
        float steps = 7.28374;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14766;
        ore += (level - bench) * 2.37573;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.83865, 0.54467);
        float2 offset = local - float2(0.28715, 0.12260);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16137;
        float edge = 1.0 - smoothstep(0.28624, 1.03874, abs(along));
        float envelope = edge * exp2(-across * across * 23.70378);
        float bend = sin(along * 6.41225 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.50851);
        rock += spine * 0.33465;
        ore += spine * 0.14843;
        thermal += spine * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.89280, -0.45046);
        float2 offset = local - float2(0.47502, -0.08043);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26101;
        float edge = 1.0 - smoothstep(0.25675, 0.80391, abs(along));
        float envelope = edge * exp2(-across * across * 16.43053);
        float bend = sin(along * 5.59158 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.42777);
        rock += spine * 0.16983;
        ore += spine * 0.14406;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.39117, 0.04167, 0.91938);
    float alignment = dot(p, center);
    if (alignment <= 0.87172) return;
    float weight = smoothstep(0.87172, 0.98, alignment);
    const float3 east = float3(-0.92017, 0.00000, 0.39151);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.55913, -0.82908);
        float2 offset = local - float2(0.16085, -0.26511);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31707;
        float edge = 1.0 - smoothstep(0.27248, 0.77353, abs(along));
        float envelope = edge * exp2(-across * across * 10.17793);
        float bend = sin(along * 3.94237 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.89691);
        rock += spine * 0.25859;
        ore += spine * 0.21231;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.96459, 0.26375);
        float2 offset = local - float2(-0.32310, -0.23492);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16182;
        float edge = 1.0 - smoothstep(0.12535, 1.04678, abs(along));
        float envelope = edge * exp2(-across * across * 27.87059);
        float level = saturate(envelope + field.warp * 0.31149);
        float steps = 6.69682;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26948;
        ore += (level - bench) * 1.13694;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.84597, -0.04167, -0.53160);
    float alignment = dot(p, center);
    if (alignment <= 0.76088) return;
    float weight = smoothstep(0.76088, 0.98, alignment);
    const float3 east = float3(0.53206, 0.00000, -0.84671);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.96547, -0.26052);
        float2 offset = local - float2(-0.20061, 0.38901);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37041;
        float edge = 1.0 - smoothstep(0.18036, 0.67020, abs(along));
        float envelope = edge * exp2(-across * across * 27.36317);
        float level = saturate(envelope + field.warp * 0.25362);
        float steps = 3.76622;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27002;
        ore += (level - bench) * 1.83029;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.75415, 0.65670);
        float2 offset = local - float2(0.04379, 0.02180);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34631;
        float edge = 1.0 - smoothstep(0.14135, 0.88365, abs(along));
        float envelope = edge * exp2(-across * across * 8.21680);
        float bend = sin(along * 6.31712 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.67347);
        rock += spine * 0.21563;
        ore += spine * 0.22040;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.94113, -0.12500, -0.31409);
    float alignment = dot(p, center);
    if (alignment <= 0.83390) return;
    float weight = smoothstep(0.83390, 0.98, alignment);
    const float3 east = float3(0.31658, 0.00000, 0.94857);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.37995, -0.92501);
        float2 offset = local - float2(-0.27586, -0.09358);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25231;
        float radius = length(float2(along * 1.01154, across)) * 3.78147;
        float rim = exp2(-abs(radius - 0.75631) * 19.83773);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18466 - core * 0.28968;
        ore += rim * 0.15574 + core * field.grain * 0.08;
        thermal -= core * 0.15307;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.69388, -0.72009);
        float2 offset = local - float2(0.22643, 0.24640);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36658;
        float edge = 1.0 - smoothstep(0.12720, 0.88138, abs(along));
        float envelope = edge * exp2(-across * across * 9.99259);
        float bend = sin(along * 7.44137 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.32557);
        rock += spine * 0.13841;
        ore += spine * 0.19577;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.49779, -0.20833, 0.84190);
    float alignment = dot(p, center);
    if (alignment <= 0.87267) return;
    float weight = smoothstep(0.87267, 0.98, alignment);
    const float3 east = float3(-0.86079, 0.00000, -0.50896);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.79933, 0.60089);
        float2 offset = local - float2(0.33192, 0.34514);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11529;
        float edge = 1.0 - smoothstep(0.24254, 0.73613, abs(along));
        float envelope = edge * exp2(-across * across * 12.95803);
        float level = saturate(envelope + field.warp * 0.18824);
        float steps = 8.28185;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16118;
        ore += (level - bench) * 1.34364;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.92765, -0.37345);
        float2 offset = local - float2(-0.41422, 0.02312);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21759;
        float edge = 1.0 - smoothstep(0.20320, 0.81319, abs(along));
        float envelope = edge * exp2(-across * across * 25.13791);
        float level = saturate(envelope + field.warp * 0.30800);
        float steps = 3.42036;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23449;
        ore += (level - bench) * 0.95917;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.46887, 0.88327);
        float2 offset = local - float2(-0.25488, 0.00724);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42088;
        float edge = 1.0 - smoothstep(0.17669, 0.91770, abs(along));
        float envelope = edge * exp2(-across * across * 27.23481);
        float level = saturate(envelope + field.warp * 0.20999);
        float steps = 6.10028;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20035;
        ore += (level - bench) * 2.11265;
        thermal -= bench * 0.04;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.58015, 0.81451);
        float2 offset = local - float2(0.44733, -0.17720);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62396;
        float radius = length(float2(along * 1.26668, across)) * 1.85930;
        float rim = exp2(-abs(radius - 0.90417) * 26.80186);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19288 - core * 0.29951;
        ore += rim * 0.30479 + core * field.grain * 0.08;
        thermal -= core * 0.15449;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.14763, -0.29167, -0.94506);
    float alignment = dot(p, center);
    if (alignment <= 0.80245) return;
    float weight = smoothstep(0.80245, 0.98, alignment);
    const float3 east = float3(0.98802, 0.00000, -0.15434);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.18484, -0.98277);
        float2 offset = local - float2(-0.04372, -0.30736);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60767;
        float edge = 1.0 - smoothstep(0.19949, 0.69144, abs(along));
        float envelope = edge * exp2(-across * across * 16.94645);
        float bend = sin(along * 4.93395 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.86523);
        rock += spine * 0.29635;
        ore += spine * 0.14638;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.29990, -0.95397);
        float2 offset = local - float2(-0.29098, -0.22271);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62481;
        float edge = 1.0 - smoothstep(0.13292, 0.75204, abs(along));
        float envelope = edge * exp2(-across * across * 20.66882);
        float bend = sin(along * 3.52036 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.98361);
        rock += spine * 0.14926;
        ore += spine * 0.30473;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.05385, 0.99855);
        float2 offset = local - float2(0.12292, 0.20442);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56282;
        float edge = 1.0 - smoothstep(0.28448, 0.85446, abs(along));
        float envelope = edge * exp2(-across * across * 14.35112);
        float level = saturate(envelope + field.warp * 0.27742);
        float steps = 6.92985;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28658;
        ore += (level - bench) * 1.10617;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.67515, -0.37500, 0.63526);
    float alignment = dot(p, center);
    if (alignment <= 0.77421) return;
    float weight = smoothstep(0.77421, 0.98, alignment);
    const float3 east = float3(-0.68526, 0.00000, 0.72830);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.86057, -0.50933);
        float2 offset = local - float2(0.23990, -0.26527);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20312;
        float radius = length(float2(along * 1.04418, across)) * 1.53805;
        float rim = exp2(-abs(radius - 0.83060) * 16.06853);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08461 - core * 0.18367;
        ore += rim * 0.32753 + core * field.grain * 0.08;
        thermal -= core * 0.15190;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.44147, -0.89727);
        float2 offset = local - float2(0.43143, 0.24461);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08503;
        float edge = 1.0 - smoothstep(0.24638, 0.85352, abs(along));
        float envelope = edge * exp2(-across * across * 14.81503);
        float level = saturate(envelope + field.warp * 0.27284);
        float steps = 8.55440;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18967;
        ore += (level - bench) * 1.25520;
        thermal -= bench * 0.04;
    }
    // Impact episode 3
    {
        float2 axis = float2(-1.00000, -0.00275);
        float2 offset = local - float2(0.09426, 0.30567);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57201;
        float radius = length(float2(along * 1.27016, across)) * 3.44169;
        float rim = exp2(-abs(radius - 0.68018) * 10.19147);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10489 - core * 0.33241;
        ore += rim * 0.24597 + core * field.grain * 0.08;
        thermal -= core * 0.03665;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88001, -0.45833, 0.12458);
    float alignment = dot(p, center);
    if (alignment <= 0.87503) return;
    float weight = smoothstep(0.87503, 0.98, alignment);
    const float3 east = float3(-0.14017, 0.00000, -0.99013);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.99438, -0.10588);
        float2 offset = local - float2(-0.37134, 0.22028);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38293;
        float radius = length(float2(along * 1.14047, across)) * 1.90278;
        float rim = exp2(-abs(radius - 0.82178) * 11.63303);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12735 - core * 0.30605;
        ore += rim * 0.29793 + core * field.grain * 0.08;
        thermal -= core * 0.10421;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.77605, 0.63067);
        float2 offset = local - float2(0.36906, 0.03534);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59673;
        float edge = 1.0 - smoothstep(0.25416, 0.81026, abs(along));
        float envelope = edge * exp2(-across * across * 10.68805);
        float seam = edge * exp2(-abs(across) * 32.17881);
        float slip = tanh(across * 19.88598) * envelope;
        rock += slip * 0.15733 - seam * 0.12759;
        ore += seam * 0.38220;
        thermal += seam * 0.36937;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.38310, -0.92371);
        float2 offset = local - float2(0.34224, 0.45838);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23132;
        float edge = 1.0 - smoothstep(0.14864, 0.76872, abs(along));
        float envelope = edge * exp2(-across * across * 8.41062);
        float level = saturate(envelope + field.warp * 0.27724);
        float steps = 7.63866;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24625;
        ore += (level - bench) * 1.10869;
        thermal -= bench * 0.04;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.52246, 0.85266);
        float2 offset = local - float2(-0.29815, -0.38257);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26247;
        float radius = length(float2(along * 0.94500, across)) * 2.79550;
        float rim = exp2(-abs(radius - 0.90251) * 13.23419);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17805 - core * 0.13845;
        ore += rim * 0.21572 + core * field.grain * 0.08;
        thermal -= core * 0.07043;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.52780, -0.54167, -0.65423);
    float alignment = dot(p, center);
    if (alignment <= 0.87707) return;
    float weight = smoothstep(0.87707, 0.98, alignment);
    const float3 east = float3(0.77830, 0.00000, 0.62789);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.84182, 0.53976);
        float2 offset = local - float2(0.01090, -0.07716);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20373;
        float edge = 1.0 - smoothstep(0.22047, 1.02184, abs(along));
        float envelope = edge * exp2(-across * across * 28.79044);
        float level = saturate(envelope + field.warp * 0.31713);
        float steps = 5.98626;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31477;
        ore += (level - bench) * 1.70092;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.92333, 0.38401);
        float2 offset = local - float2(-0.42101, 0.21399);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12661;
        float edge = 1.0 - smoothstep(0.23124, 0.86276, abs(along));
        float envelope = edge * exp2(-across * across * 13.47922);
        float level = saturate(envelope + field.warp * 0.31084);
        float steps = 7.62037;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21643;
        ore += (level - bench) * 2.25942;
        thermal -= bench * 0.04;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.40062, 0.91624);
        float2 offset = local - float2(0.03713, 0.06742);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60182;
        float edge = 1.0 - smoothstep(0.15228, 0.72203, abs(along));
        float envelope = edge * exp2(-across * across * 7.31159);
        float seam = edge * exp2(-abs(across) * 26.66311);
        float slip = tanh(across * 18.38280) * envelope;
        rock += slip * 0.06062 - seam * 0.14771;
        ore += seam * 0.26168;
        thermal += seam * 0.39581;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.59378, 0.80463);
        float2 offset = local - float2(-0.21694, 0.17823);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16779;
        float edge = 1.0 - smoothstep(0.13522, 0.92192, abs(along));
        float envelope = edge * exp2(-across * across * 14.69323);
        float level = saturate(envelope + field.warp * 0.30088);
        float steps = 6.59110;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33561;
        ore += (level - bench) * 2.12596;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06375, -0.62500, 0.77802);
    float alignment = dot(p, center);
    if (alignment <= 0.80186) return;
    float weight = smoothstep(0.80186, 0.98, alignment);
    const float3 east = float3(-0.99666, 0.00000, 0.08166);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.48368, -0.87524);
        float2 offset = local - float2(-0.19530, 0.41969);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37009;
        float edge = 1.0 - smoothstep(0.23677, 0.64412, abs(along));
        float envelope = edge * exp2(-across * across * 15.88364);
        float level = saturate(envelope + field.warp * 0.31555);
        float steps = 7.16597;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27047;
        ore += (level - bench) * 1.63148;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.34575, 0.93833);
        float2 offset = local - float2(-0.47021, -0.18165);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55945;
        float edge = 1.0 - smoothstep(0.25990, 0.86857, abs(along));
        float envelope = edge * exp2(-across * across * 17.51664);
        float level = saturate(envelope + field.warp * 0.20729);
        float steps = 7.86690;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.15457;
        ore += (level - bench) * 1.69987;
        thermal -= bench * 0.04;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.96324, -0.26863);
        float2 offset = local - float2(-0.47210, -0.10932);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14207;
        float radius = length(float2(along * 1.26503, across)) * 3.40044;
        float rim = exp2(-abs(radius - 0.78951) * 16.55301);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18289 - core * 0.29832;
        ore += rim * 0.27446 + core * field.grain * 0.08;
        thermal -= core * 0.11883;
    }
    // Fold episode 4
    {
        float2 axis = float2(-0.99575, 0.09215);
        float2 offset = local - float2(-0.42177, 0.31439);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59525;
        float edge = 1.0 - smoothstep(0.27760, 0.68680, abs(along));
        float envelope = edge * exp2(-across * across * 21.69299);
        float bend = sin(along * 7.17396 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.89287);
        rock += spine * 0.37705;
        ore += spine * 0.16866;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.51622, -0.70833, -0.48144);
    float alignment = dot(p, center);
    if (alignment <= 0.76945) return;
    float weight = smoothstep(0.76945, 0.98, alignment);
    const float3 east = float3(0.68205, 0.00000, -0.73131);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.78787, -0.61584);
        float2 offset = local - float2(-0.00261, 0.28009);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56619;
        float edge = 1.0 - smoothstep(0.24147, 0.63391, abs(along));
        float envelope = edge * exp2(-across * across * 16.42020);
        float bend = sin(along * 5.75822 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.08504);
        rock += spine * 0.37793;
        ore += spine * 0.18348;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.15433, 0.98802);
        float2 offset = local - float2(-0.12659, 0.39316);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61034;
        float edge = 1.0 - smoothstep(0.27490, 0.96587, abs(along));
        float envelope = edge * exp2(-across * across * 13.58956);
        float seam = edge * exp2(-abs(across) * 37.15007);
        float slip = tanh(across * 10.74653) * envelope;
        rock += slip * 0.05124 - seam * 0.22703;
        ore += seam * 0.26999;
        thermal += seam * 0.44121;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.77142, -0.63633);
        float2 offset = local - float2(-0.30343, -0.44776);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15344;
        float edge = 1.0 - smoothstep(0.21830, 0.87402, abs(along));
        float envelope = edge * exp2(-across * across * 8.35989);
        float seam = edge * exp2(-abs(across) * 54.84431);
        float slip = tanh(across * 20.98527) * envelope;
        rock += slip * 0.06960 - seam * 0.22515;
        ore += seam * 0.25983;
        thermal += seam * 0.37260;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.98339, 0.18149);
        float2 offset = local - float2(-0.07321, 0.31715);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12007;
        float radius = length(float2(along * 1.27129, across)) * 3.50278;
        float rim = exp2(-abs(radius - 0.88658) * 20.63513);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15766 - core * 0.33194;
        ore += rim * 0.16100 + core * field.grain * 0.08;
        thermal -= core * 0.06610;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.61030, -0.79167, 0.02834);
    float alignment = dot(p, center);
    if (alignment <= 0.77537) return;
    float weight = smoothstep(0.77537, 0.98, alignment);
    const float3 east = float3(-0.04638, 0.00000, 0.99892);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.77394, 0.63325);
        float2 offset = local - float2(0.38971, -0.45603);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26507;
        float edge = 1.0 - smoothstep(0.13618, 0.92486, abs(along));
        float envelope = edge * exp2(-across * across * 9.08558);
        float seam = edge * exp2(-abs(across) * 46.39822);
        float slip = tanh(across * 17.17804) * envelope;
        rock += slip * 0.17335 - seam * 0.16861;
        ore += seam * 0.35549;
        thermal += seam * 0.61735;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.65309, 0.75728);
        float2 offset = local - float2(-0.32724, 0.35497);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61623;
        float edge = 1.0 - smoothstep(0.22898, 0.92733, abs(along));
        float envelope = edge * exp2(-across * across * 17.64358);
        float bend = sin(along * 5.49659 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.98654);
        rock += spine * 0.23734;
        ore += spine * 0.26023;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.99924, -0.03901);
        float2 offset = local - float2(-0.00787, -0.18746);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23673;
        float edge = 1.0 - smoothstep(0.23852, 0.80437, abs(along));
        float envelope = edge * exp2(-across * across * 26.56300);
        float level = saturate(envelope + field.warp * 0.14335);
        float steps = 3.34030;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30309;
        ore += (level - bench) * 1.66253;
        thermal -= bench * 0.04;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.83842, 0.54503);
        float2 offset = local - float2(0.05230, 0.45829);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30634;
        float radius = length(float2(along * 1.23027, across)) * 1.77394;
        float rim = exp2(-abs(radius - 0.89849) * 29.60287);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14440 - core * 0.31597;
        ore += rim * 0.28430 + core * field.grain * 0.08;
        thermal -= core * 0.13354;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.41021, -0.87500, 0.25710);
    float alignment = dot(p, center);
    if (alignment <= 0.84403) return;
    float weight = smoothstep(0.84403, 0.98, alignment);
    const float3 east = float3(-0.53107, 0.00000, -0.84733);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.91164, 0.41099);
        float2 offset = local - float2(-0.12427, 0.39971);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12672;
        float edge = 1.0 - smoothstep(0.19993, 0.89059, abs(along));
        float envelope = edge * exp2(-across * across * 14.88759);
        float seam = edge * exp2(-abs(across) * 36.08067);
        float slip = tanh(across * 20.29575) * envelope;
        rock += slip * 0.18924 - seam * 0.17147;
        ore += seam * 0.30522;
        thermal += seam * 0.49743;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.65886, 0.75226);
        float2 offset = local - float2(0.44856, -0.41707);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40247;
        float radius = length(float2(along * 0.92867, across)) * 1.71322;
        float rim = exp2(-abs(radius - 0.88421) * 29.95834);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11718 - core * 0.31785;
        ore += rim * 0.17214 + core * field.grain * 0.08;
        thermal -= core * 0.12951;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.44557, 0.89525);
        float2 offset = local - float2(-0.12951, 0.29698);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14025;
        float edge = 1.0 - smoothstep(0.25546, 0.69651, abs(along));
        float envelope = edge * exp2(-across * across * 13.63261);
        float bend = sin(along * 6.17951 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.42379);
        rock += spine * 0.21797;
        ore += spine * 0.22555;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.05155, -0.95833, -0.28096);
    float alignment = dot(p, center);
    if (alignment <= 0.81574) return;
    float weight = smoothstep(0.81574, 0.98, alignment);
    const float3 east = float3(0.98358, 0.00000, 0.18048);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.25220, -0.96767);
        float2 offset = local - float2(-0.19523, -0.39600);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25004;
        float edge = 1.0 - smoothstep(0.28269, 1.02433, abs(along));
        float envelope = edge * exp2(-across * across * 25.63310);
        float bend = sin(along * 7.40236 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.58123);
        rock += spine * 0.24828;
        ore += spine * 0.24099;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.98623, -0.16537);
        float2 offset = local - float2(0.12343, -0.21045);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34223;
        float radius = length(float2(along * 0.98275, across)) * 1.64474;
        float rim = exp2(-abs(radius - 0.82571) * 10.20961);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09534 - core * 0.19061;
        ore += rim * 0.27150 + core * field.grain * 0.08;
        thermal -= core * 0.15910;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.99420, 0.10756);
        float2 offset = local - float2(-0.09480, 0.12223);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49048;
        float edge = 1.0 - smoothstep(0.20589, 0.88126, abs(along));
        float envelope = edge * exp2(-across * across * 26.59250);
        float level = saturate(envelope + field.warp * 0.15240);
        float steps = 4.01186;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16518;
        ore += (level - bench) * 1.41712;
        thermal -= bench * 0.04;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.38731, 0.92195);
        float2 offset = local - float2(-0.18510, -0.26611);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32868;
        float radius = length(float2(along * 1.20424, across)) * 1.51258;
        float rim = exp2(-abs(radius - 0.66474) * 23.83605);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12399 - core * 0.18346;
        ore += rim * 0.19523 + core * field.grain * 0.08;
        thermal -= core * 0.14656;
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
    Field field = sampleField(p, 30.06291);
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
