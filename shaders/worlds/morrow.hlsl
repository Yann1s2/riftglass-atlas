// Morrow | Ferric geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28468, 0.95833, 0.02353);
    float alignment = dot(p, center);
    if (alignment <= 0.76042) return;
    float weight = smoothstep(0.76042, 0.98, alignment);
    const float3 east = float3(-0.08236, 0.00000, 0.99660);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.52966, -0.84821);
        float2 offset = local - float2(-0.12740, 0.47036);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53442;
        float radius = length(float2(along * 1.18061, across)) * 3.14303;
        float rim = exp2(-abs(radius - 0.77967) * 23.62127);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18736 - core * 0.19324;
        ore += rim * 0.27831 + core * field.grain * 0.08;
        thermal -= core * 0.03675;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.41710, 0.90886);
        float2 offset = local - float2(0.04084, -0.38532);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25363;
        float radius = length(float2(along * 0.85121, across)) * 2.15052;
        float rim = exp2(-abs(radius - 0.60907) * 21.75223);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14694 - core * 0.22837;
        ore += rim * 0.30194 + core * field.grain * 0.08;
        thermal -= core * 0.15288;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.38678, 0.87500, 0.29116);
    float alignment = dot(p, center);
    if (alignment <= 0.81905) return;
    float weight = smoothstep(0.81905, 0.98, alignment);
    const float3 east = float3(-0.60142, 0.00000, -0.79893);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.29097, -0.95673);
        float2 offset = local - float2(0.23127, -0.21207);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42752;
        float edge = 1.0 - smoothstep(0.22380, 0.88823, abs(along));
        float envelope = edge * exp2(-across * across * 20.10067);
        float seam = edge * exp2(-abs(across) * 19.61893);
        float slip = tanh(across * 8.46717) * envelope;
        rock += slip * 0.12537 - seam * 0.09480;
        ore += seam * 0.48140;
        thermal += seam * 0.60820;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.57696, 0.81677);
        float2 offset = local - float2(-0.20578, 0.09121);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36190;
        float edge = 1.0 - smoothstep(0.19293, 0.94194, abs(along));
        float envelope = edge * exp2(-across * across * 10.70560);
        float bend = sin(along * 6.39437 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.58879);
        rock += spine * 0.34759;
        ore += spine * 0.20623;
        thermal += spine * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.17967, -0.98373);
        float2 offset = local - float2(0.31680, 0.14279);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09001;
        float edge = 1.0 - smoothstep(0.14232, 0.78505, abs(along));
        float envelope = edge * exp2(-across * across * 9.57576);
        float seam = edge * exp2(-abs(across) * 36.14619);
        float slip = tanh(across * 10.85429) * envelope;
        rock += slip * 0.18805 - seam * 0.13321;
        ore += seam * 0.35879;
        thermal += seam * 0.60060;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.42593, -0.90475);
        float2 offset = local - float2(-0.26729, -0.18727);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61414;
        float edge = 1.0 - smoothstep(0.19045, 1.01173, abs(along));
        float envelope = edge * exp2(-across * across * 19.82057);
        float seam = edge * exp2(-abs(across) * 54.50745);
        float slip = tanh(across * 9.51131) * envelope;
        rock += slip * 0.17775 - seam * 0.09469;
        ore += seam * 0.41844;
        thermal += seam * 0.33851;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.09541, 0.79167, -0.60346);
    float alignment = dot(p, center);
    if (alignment <= 0.87528) return;
    float weight = smoothstep(0.87528, 0.98, alignment);
    const float3 east = float3(0.98773, 0.00000, 0.15616);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.98487, -0.17332);
        float2 offset = local - float2(0.25286, -0.16753);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43423;
        float edge = 1.0 - smoothstep(0.25528, 0.91887, abs(along));
        float envelope = edge * exp2(-across * across * 24.98460);
        float seam = edge * exp2(-abs(across) * 39.41424);
        float slip = tanh(across * 11.55732) * envelope;
        rock += slip * 0.12267 - seam * 0.16591;
        ore += seam * 0.46615;
        thermal += seam * 0.62998;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.51810, -0.85532);
        float2 offset = local - float2(0.08563, 0.21014);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34477;
        float edge = 1.0 - smoothstep(0.20642, 0.76549, abs(along));
        float envelope = edge * exp2(-across * across * 27.71716);
        float bend = sin(along * 4.37801 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.17701);
        rock += spine * 0.30925;
        ore += spine * 0.22739;
        thermal += spine * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.89939, 0.43715);
        float2 offset = local - float2(-0.07154, 0.17865);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14938;
        float edge = 1.0 - smoothstep(0.16105, 0.77751, abs(along));
        float envelope = edge * exp2(-across * across * 8.14735);
        float bend = sin(along * 3.50699 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.28227);
        rock += spine * 0.15060;
        ore += spine * 0.19653;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.38762, 0.70833, 0.58993);
    float alignment = dot(p, center);
    if (alignment <= 0.85706) return;
    float weight = smoothstep(0.85706, 0.98, alignment);
    const float3 east = float3(-0.83574, 0.00000, 0.54913);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.37506, -0.92700);
        float2 offset = local - float2(0.13086, 0.06932);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16590;
        float edge = 1.0 - smoothstep(0.21947, 0.83998, abs(along));
        float envelope = edge * exp2(-across * across * 8.36474);
        float level = saturate(envelope + field.warp * 0.29415);
        float steps = 8.03658;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24473;
        ore += (level - bench) * 1.31354;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.51866, 0.85498);
        float2 offset = local - float2(-0.21653, -0.08684);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41377;
        float edge = 1.0 - smoothstep(0.16704, 1.00791, abs(along));
        float envelope = edge * exp2(-across * across * 8.91885);
        float level = saturate(envelope + field.warp * 0.24561);
        float steps = 7.55026;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14276;
        ore += (level - bench) * 1.28912;
        thermal -= bench * 0.04;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.93312, 0.35955);
        float2 offset = local - float2(-0.22184, -0.34148);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59359;
        float edge = 1.0 - smoothstep(0.24756, 0.75529, abs(along));
        float envelope = edge * exp2(-across * across * 17.10847);
        float bend = sin(along * 3.93209 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.84010);
        rock += spine * 0.13482;
        ore += spine * 0.21504;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.76856, 0.62500, -0.13674);
    float alignment = dot(p, center);
    if (alignment <= 0.82197) return;
    float weight = smoothstep(0.82197, 0.98, alignment);
    const float3 east = float3(0.17517, 0.00000, -0.98454);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.79447, 0.60730);
        float2 offset = local - float2(-0.45118, -0.14104);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44365;
        float edge = 1.0 - smoothstep(0.19333, 0.70100, abs(along));
        float envelope = edge * exp2(-across * across * 22.08907);
        float seam = edge * exp2(-abs(across) * 44.82434);
        float slip = tanh(across * 15.39323) * envelope;
        rock += slip * 0.13062 - seam * 0.09089;
        ore += seam * 0.52863;
        thermal += seam * 0.64531;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.89935, -0.43724);
        float2 offset = local - float2(0.01130, -0.44025);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12990;
        float radius = length(float2(along * 1.26968, across)) * 2.00891;
        float rim = exp2(-abs(radius - 0.83737) * 15.91172);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14992 - core * 0.26434;
        ore += rim * 0.17901 + core * field.grain * 0.08;
        thermal -= core * 0.14687;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.43961, -0.89819);
        float2 offset = local - float2(0.32091, -0.41267);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12366;
        float edge = 1.0 - smoothstep(0.14431, 1.02959, abs(along));
        float envelope = edge * exp2(-across * across * 20.98129);
        float seam = edge * exp2(-abs(across) * 41.22519);
        float slip = tanh(across * 11.25462) * envelope;
        rock += slip * 0.17916 - seam * 0.20640;
        ore += seam * 0.41090;
        thermal += seam * 0.45725;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.70323, 0.54167, -0.46051);
    float alignment = dot(p, center);
    if (alignment <= 0.84863) return;
    float weight = smoothstep(0.84863, 0.98, alignment);
    const float3 east = float3(0.54784, 0.00000, 0.83659);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.47243, -0.88137);
        float2 offset = local - float2(0.00229, -0.18823);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62931;
        float edge = 1.0 - smoothstep(0.28649, 0.75240, abs(along));
        float envelope = edge * exp2(-across * across * 18.39205);
        float bend = sin(along * 4.59503 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.32459);
        rock += spine * 0.28397;
        ore += spine * 0.25661;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.56759, -0.82331);
        float2 offset = local - float2(0.11129, -0.22454);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28452;
        float edge = 1.0 - smoothstep(0.27788, 1.01070, abs(along));
        float envelope = edge * exp2(-across * across * 22.39298);
        float seam = edge * exp2(-abs(across) * 39.77930);
        float slip = tanh(across * 10.38612) * envelope;
        rock += slip * 0.09532 - seam * 0.19486;
        ore += seam * 0.28331;
        thermal += seam * 0.53194;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.16708, 0.45833, 0.87293);
    float alignment = dot(p, center);
    if (alignment <= 0.79870) return;
    float weight = smoothstep(0.79870, 0.98, alignment);
    const float3 east = float3(-0.98217, 0.00000, -0.18799);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.66620, 0.74577);
        float2 offset = local - float2(0.11368, -0.34582);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53923;
        float edge = 1.0 - smoothstep(0.27046, 0.69948, abs(along));
        float envelope = edge * exp2(-across * across * 27.99107);
        float seam = edge * exp2(-abs(across) * 21.73308);
        float slip = tanh(across * 10.36830) * envelope;
        rock += slip * 0.06596 - seam * 0.20929;
        ore += seam * 0.55802;
        thermal += seam * 0.48549;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.60629, -0.79524);
        float2 offset = local - float2(0.18619, 0.41679);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59965;
        float edge = 1.0 - smoothstep(0.12131, 0.64060, abs(along));
        float envelope = edge * exp2(-across * across * 23.58639);
        float bend = sin(along * 6.62836 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.42482);
        rock += spine * 0.17203;
        ore += spine * 0.16367;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.38929, 0.37500, -0.84133);
    float alignment = dot(p, center);
    if (alignment <= 0.82724) return;
    float weight = smoothstep(0.82724, 0.98, alignment);
    const float3 east = float3(0.90756, 0.00000, -0.41993);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.61549, 0.78815);
        float2 offset = local - float2(0.06822, -0.09782);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60484;
        float edge = 1.0 - smoothstep(0.13767, 0.98161, abs(along));
        float envelope = edge * exp2(-across * across * 28.54501);
        float bend = sin(along * 3.28361 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.55415);
        rock += spine * 0.22918;
        ore += spine * 0.19504;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.88925, -0.45742);
        float2 offset = local - float2(-0.01383, -0.43533);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18579;
        float edge = 1.0 - smoothstep(0.28515, 0.86754, abs(along));
        float envelope = edge * exp2(-across * across * 7.15218);
        float bend = sin(along * 4.39551 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.49587);
        rock += spine * 0.30592;
        ore += spine * 0.25506;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.91050, 0.29167, 0.29313);
    float alignment = dot(p, center);
    if (alignment <= 0.87567) return;
    float weight = smoothstep(0.87567, 0.98, alignment);
    const float3 east = float3(-0.30646, 0.00000, 0.95188);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.63349, 0.77375);
        float2 offset = local - float2(0.39484, -0.26551);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62908;
        float edge = 1.0 - smoothstep(0.16391, 0.75672, abs(along));
        float envelope = edge * exp2(-across * across * 12.61169);
        float level = saturate(envelope + field.warp * 0.28846);
        float steps = 6.07802;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27884;
        ore += (level - bench) * 1.51139;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.94359, -0.33112);
        float2 offset = local - float2(0.02916, -0.42325);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52058;
        float radius = length(float2(along * 0.85703, across)) * 2.33928;
        float rim = exp2(-abs(radius - 0.76995) * 19.44189);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12331 - core * 0.28275;
        ore += rim * 0.23775 + core * field.grain * 0.08;
        thermal -= core * 0.06234;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.90930, -0.41615);
        float2 offset = local - float2(-0.37140, -0.45683);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36936;
        float edge = 1.0 - smoothstep(0.16766, 1.04299, abs(along));
        float envelope = edge * exp2(-across * across * 9.69596);
        float bend = sin(along * 6.61674 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.55226);
        rock += spine * 0.13963;
        ore += spine * 0.30911;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.89547, 0.20833, 0.39335);
    float alignment = dot(p, center);
    if (alignment <= 0.83360) return;
    float weight = smoothstep(0.83360, 0.98, alignment);
    const float3 east = float3(-0.40217, 0.00000, -0.91556);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.04519, -0.99898);
        float2 offset = local - float2(-0.28464, -0.20442);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58378;
        float edge = 1.0 - smoothstep(0.22265, 0.73003, abs(along));
        float envelope = edge * exp2(-across * across * 14.89884);
        float level = saturate(envelope + field.warp * 0.15371);
        float steps = 6.51956;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26496;
        ore += (level - bench) * 1.45012;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.95006, 0.31207);
        float2 offset = local - float2(0.40937, -0.13025);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58617;
        float radius = length(float2(along * 1.28913, across)) * 3.55207;
        float rim = exp2(-abs(radius - 0.78856) * 10.57936);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10852 - core * 0.22149;
        ore += rim * 0.20106 + core * field.grain * 0.08;
        thermal -= core * 0.12235;
    }
    // Fold episode 3
    {
        float2 axis = float2(1.00000, 0.00154);
        float2 offset = local - float2(0.01257, 0.01421);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50433;
        float edge = 1.0 - smoothstep(0.23176, 0.89460, abs(along));
        float envelope = edge * exp2(-across * across * 14.50669);
        float bend = sin(along * 4.51208 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.50471);
        rock += spine * 0.17018;
        ore += spine * 0.24212;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.36415, 0.12500, -0.92292);
    float alignment = dot(p, center);
    if (alignment <= 0.84242) return;
    float weight = smoothstep(0.84242, 0.98, alignment);
    const float3 east = float3(0.93021, 0.00000, 0.36702);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.81543, 0.57885);
        float2 offset = local - float2(0.47142, -0.19364);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25255;
        float radius = length(float2(along * 1.05951, across)) * 3.10197;
        float rim = exp2(-abs(radius - 0.70969) * 27.18703);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11531 - core * 0.12150;
        ore += rim * 0.20562 + core * field.grain * 0.08;
        thermal -= core * 0.09637;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.24633, 0.96919);
        float2 offset = local - float2(-0.09525, 0.34117);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54601;
        float edge = 1.0 - smoothstep(0.19848, 1.04396, abs(along));
        float envelope = edge * exp2(-across * across * 26.38241);
        float bend = sin(along * 6.96833 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.21179);
        rock += spine * 0.21206;
        ore += spine * 0.14533;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.29301, 0.04167, 0.95520);
    float alignment = dot(p, center);
    if (alignment <= 0.83224) return;
    float weight = smoothstep(0.83224, 0.98, alignment);
    const float3 east = float3(-0.95603, 0.00000, 0.29327);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.90061, 0.43463);
        float2 offset = local - float2(0.28013, 0.44359);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47462;
        float edge = 1.0 - smoothstep(0.17578, 0.72878, abs(along));
        float envelope = edge * exp2(-across * across * 22.51931);
        float bend = sin(along * 7.25200 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.16852);
        rock += spine * 0.32567;
        ore += spine * 0.24297;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.93679, 0.34988);
        float2 offset = local - float2(-0.07692, 0.06690);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52182;
        float edge = 1.0 - smoothstep(0.19646, 0.63535, abs(along));
        float envelope = edge * exp2(-across * across * 17.55425);
        float level = saturate(envelope + field.warp * 0.34933);
        float steps = 7.10956;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14779;
        ore += (level - bench) * 1.41789;
        thermal -= bench * 0.04;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.98762, 0.15688);
        float2 offset = local - float2(0.18657, 0.27872);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20348;
        float radius = length(float2(along * 0.82407, across)) * 2.02217;
        float rim = exp2(-abs(radius - 0.67745) * 13.79782);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16821 - core * 0.18252;
        ore += rim * 0.29012 + core * field.grain * 0.08;
        thermal -= core * 0.04716;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.89093, -0.04167, -0.45223);
    float alignment = dot(p, center);
    if (alignment <= 0.85935) return;
    float weight = smoothstep(0.85935, 0.98, alignment);
    const float3 east = float3(0.45262, 0.00000, -0.89170);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.99636, 0.08520);
        float2 offset = local - float2(0.22555, -0.47510);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52432;
        float radius = length(float2(along * 1.13963, across)) * 2.41449;
        float rim = exp2(-abs(radius - 0.81510) * 15.91270);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11778 - core * 0.28973;
        ore += rim * 0.30448 + core * field.grain * 0.08;
        thermal -= core * 0.09710;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.98346, -0.18113);
        float2 offset = local - float2(-0.12189, -0.30558);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42060;
        float edge = 1.0 - smoothstep(0.20373, 0.66504, abs(along));
        float envelope = edge * exp2(-across * across * 25.68816);
        float seam = edge * exp2(-abs(across) * 55.56459);
        float slip = tanh(across * 16.89058) * envelope;
        rock += slip * 0.07849 - seam * 0.20296;
        ore += seam * 0.26963;
        thermal += seam * 0.67556;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.65795, -0.75306);
        float2 offset = local - float2(-0.18010, -0.28992);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15487;
        float radius = length(float2(along * 1.28512, across)) * 2.00085;
        float rim = exp2(-abs(radius - 0.87345) * 30.56941);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09343 - core * 0.28815;
        ore += rim * 0.25633 + core * field.grain * 0.08;
        thermal -= core * 0.07338;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.11041, 0.99389);
        float2 offset = local - float2(0.26023, -0.08509);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60541;
        float radius = length(float2(along * 0.94979, across)) * 3.61385;
        float rim = exp2(-abs(radius - 0.66094) * 14.53257);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09955 - core * 0.30950;
        ore += rim * 0.20111 + core * field.grain * 0.08;
        thermal -= core * 0.03576;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.95680, -0.12500, -0.26251);
    float alignment = dot(p, center);
    if (alignment <= 0.86028) return;
    float weight = smoothstep(0.86028, 0.98, alignment);
    const float3 east = float3(0.26459, 0.00000, 0.96436);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.52548, 0.85081);
        float2 offset = local - float2(-0.31845, -0.37788);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19300;
        float edge = 1.0 - smoothstep(0.17997, 0.83189, abs(along));
        float envelope = edge * exp2(-across * across * 26.23308);
        float level = saturate(envelope + field.warp * 0.30934);
        float steps = 8.85563;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.25011;
        ore += (level - bench) * 1.35483;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.33071, -0.94373);
        float2 offset = local - float2(-0.17759, 0.01756);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12994;
        float radius = length(float2(along * 0.97516, across)) * 4.19738;
        float rim = exp2(-abs(radius - 0.84588) * 13.77060);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14455 - core * 0.29362;
        ore += rim * 0.29604 + core * field.grain * 0.08;
        thermal -= core * 0.08458;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.52022, 0.85403);
        float2 offset = local - float2(0.29457, 0.01996);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31785;
        float edge = 1.0 - smoothstep(0.25506, 0.98300, abs(along));
        float envelope = edge * exp2(-across * across * 24.84211);
        float bend = sin(along * 5.96459 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.12745);
        rock += spine * 0.27579;
        ore += spine * 0.29282;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.57266, -0.20833, 0.79288);
    float alignment = dot(p, center);
    if (alignment <= 0.83736) return;
    float weight = smoothstep(0.83736, 0.98, alignment);
    const float3 east = float3(-0.81067, 0.00000, -0.58551);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.57598, 0.81747);
        float2 offset = local - float2(-0.10893, 0.02604);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32711;
        float edge = 1.0 - smoothstep(0.20136, 0.81301, abs(along));
        float envelope = edge * exp2(-across * across * 23.26648);
        float level = saturate(envelope + field.warp * 0.29878);
        float steps = 8.80315;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14881;
        ore += (level - bench) * 2.28351;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.66168, 0.74979);
        float2 offset = local - float2(-0.24407, 0.08935);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64721;
        float edge = 1.0 - smoothstep(0.25760, 1.01601, abs(along));
        float envelope = edge * exp2(-across * across * 22.23995);
        float level = saturate(envelope + field.warp * 0.20630);
        float steps = 3.77082;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14831;
        ore += (level - bench) * 1.73265;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.58050, -0.81426);
        float2 offset = local - float2(0.16582, -0.06312);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63080;
        float edge = 1.0 - smoothstep(0.28377, 0.85578, abs(along));
        float envelope = edge * exp2(-across * across * 26.10502);
        float level = saturate(envelope + field.warp * 0.32709);
        float steps = 5.06052;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24914;
        ore += (level - bench) * 1.71781;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.87102, 0.49124);
        float2 offset = local - float2(-0.33119, -0.03977);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34230;
        float edge = 1.0 - smoothstep(0.25705, 0.64192, abs(along));
        float envelope = edge * exp2(-across * across * 26.27476);
        float level = saturate(envelope + field.warp * 0.21589);
        float steps = 5.01878;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22055;
        ore += (level - bench) * 2.05891;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.00489, -0.29167, -0.95651);
    float alignment = dot(p, center);
    if (alignment <= 0.76365) return;
    float weight = smoothstep(0.76365, 0.98, alignment);
    const float3 east = float3(0.99999, 0.00000, -0.00511);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.05039, -0.99873);
        float2 offset = local - float2(-0.36098, -0.26773);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57254;
        float edge = 1.0 - smoothstep(0.15870, 0.79249, abs(along));
        float envelope = edge * exp2(-across * across * 7.98364);
        float seam = edge * exp2(-abs(across) * 59.69390);
        float slip = tanh(across * 11.22817) * envelope;
        rock += slip * 0.05649 - seam * 0.21492;
        ore += seam * 0.53556;
        thermal += seam * 0.39912;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.92304, 0.38471);
        float2 offset = local - float2(0.08700, 0.18282);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47235;
        float edge = 1.0 - smoothstep(0.15275, 1.03990, abs(along));
        float envelope = edge * exp2(-across * across * 22.54861);
        float level = saturate(envelope + field.warp * 0.13549);
        float steps = 3.38444;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17886;
        ore += (level - bench) * 1.51524;
        thermal -= bench * 0.04;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.66082, -0.75054);
        float2 offset = local - float2(0.08161, 0.28891);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50392;
        float edge = 1.0 - smoothstep(0.24062, 0.67926, abs(along));
        float envelope = edge * exp2(-across * across * 27.97751);
        float seam = edge * exp2(-abs(across) * 50.98314);
        float slip = tanh(across * 19.90353) * envelope;
        rock += slip * 0.18481 - seam * 0.08885;
        ore += seam * 0.48131;
        thermal += seam * 0.29285;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.64402, -0.37500, 0.66679);
    float alignment = dot(p, center);
    if (alignment <= 0.85016) return;
    float weight = smoothstep(0.85016, 0.98, alignment);
    const float3 east = float3(-0.71928, 0.00000, 0.69472);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.47776, 0.87849);
        float2 offset = local - float2(0.43332, -0.16245);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25410;
        float edge = 1.0 - smoothstep(0.13771, 0.89990, abs(along));
        float envelope = edge * exp2(-across * across * 22.03877);
        float seam = edge * exp2(-abs(across) * 37.66289);
        float slip = tanh(across * 19.98916) * envelope;
        rock += slip * 0.14007 - seam * 0.08806;
        ore += seam * 0.44583;
        thermal += seam * 0.25669;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.10538, 0.99443);
        float2 offset = local - float2(0.13405, 0.45691);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58931;
        float radius = length(float2(along * 0.88379, across)) * 2.29686;
        float rim = exp2(-abs(radius - 0.59974) * 10.82790);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18137 - core * 0.17178;
        ore += rim * 0.12988 + core * field.grain * 0.08;
        thermal -= core * 0.05012;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88822, -0.45833, -0.03161);
    float alignment = dot(p, center);
    if (alignment <= 0.84556) return;
    float weight = smoothstep(0.84556, 0.98, alignment);
    const float3 east = float3(0.03556, 0.00000, -0.99937);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.92653, -0.37623);
        float2 offset = local - float2(0.28998, 0.42061);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63433;
        float edge = 1.0 - smoothstep(0.26818, 1.00933, abs(along));
        float envelope = edge * exp2(-across * across * 16.97826);
        float level = saturate(envelope + field.warp * 0.34657);
        float steps = 6.96973;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22111;
        ore += (level - bench) * 1.01416;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.82387, 0.56678);
        float2 offset = local - float2(0.05343, -0.13307);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32263;
        float radius = length(float2(along * 0.84089, across)) * 3.59697;
        float rim = exp2(-abs(radius - 0.90359) * 20.37600);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09099 - core * 0.22884;
        ore += rim * 0.20097 + core * field.grain * 0.08;
        thermal -= core * 0.10698;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.62298, -0.54167, -0.56435);
    float alignment = dot(p, center);
    if (alignment <= 0.77008) return;
    float weight = smoothstep(0.77008, 0.98, alignment);
    const float3 east = float3(0.67137, 0.00000, 0.74112);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.79726, 0.60364);
        float2 offset = local - float2(-0.32368, -0.20094);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30287;
        float edge = 1.0 - smoothstep(0.14419, 0.65713, abs(along));
        float envelope = edge * exp2(-across * across * 16.43407);
        float seam = edge * exp2(-abs(across) * 54.60236);
        float slip = tanh(across * 10.40437) * envelope;
        rock += slip * 0.13732 - seam * 0.15179;
        ore += seam * 0.34083;
        thermal += seam * 0.59359;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.96132, 0.27544);
        float2 offset = local - float2(-0.34651, -0.28829);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33352;
        float edge = 1.0 - smoothstep(0.20070, 1.03144, abs(along));
        float envelope = edge * exp2(-across * across * 13.42759);
        float bend = sin(along * 6.44665 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.22696);
        rock += spine * 0.30278;
        ore += spine * 0.15082;
        thermal += spine * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.99257, 0.12169);
        float2 offset = local - float2(-0.32728, -0.39151);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47476;
        float edge = 1.0 - smoothstep(0.26294, 0.76538, abs(along));
        float envelope = edge * exp2(-across * across * 21.76425);
        float seam = edge * exp2(-abs(across) * 31.38957);
        float slip = tanh(across * 12.98317) * envelope;
        rock += slip * 0.12814 - seam * 0.18224;
        ore += seam * 0.27690;
        thermal += seam * 0.67025;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.12684, -0.62500, 0.77025);
    float alignment = dot(p, center);
    if (alignment <= 0.78886) return;
    float weight = smoothstep(0.78886, 0.98, alignment);
    const float3 east = float3(-0.98671, 0.00000, -0.16249);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.13215, -0.99123);
        float2 offset = local - float2(-0.33782, -0.20956);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10848;
        float radius = length(float2(along * 1.16244, across)) * 2.23299;
        float rim = exp2(-abs(radius - 0.77404) * 20.71329);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14624 - core * 0.24148;
        ore += rim * 0.32515 + core * field.grain * 0.08;
        thermal -= core * 0.08298;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.04375, 0.99904);
        float2 offset = local - float2(-0.34657, 0.39770);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12686;
        float edge = 1.0 - smoothstep(0.28060, 1.03466, abs(along));
        float envelope = edge * exp2(-across * across * 7.67644);
        float bend = sin(along * 6.14631 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.63118);
        rock += spine * 0.32897;
        ore += spine * 0.27976;
        thermal += spine * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.76047, -0.64937);
        float2 offset = local - float2(-0.28385, -0.05509);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47593;
        float radius = length(float2(along * 0.85550, across)) * 3.74162;
        float rim = exp2(-abs(radius - 0.74711) * 16.55015);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14429 - core * 0.29468;
        ore += rim * 0.24148 + core * field.grain * 0.08;
        thermal -= core * 0.06659;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.43672, -0.70833, -0.55456);
    float alignment = dot(p, center);
    if (alignment <= 0.85440) return;
    float weight = smoothstep(0.85440, 0.98, alignment);
    const float3 east = float3(0.78563, 0.00000, -0.61869);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.12797, -0.99178);
        float2 offset = local - float2(0.40462, -0.12298);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51505;
        float radius = length(float2(along * 0.93316, across)) * 1.63041;
        float rim = exp2(-abs(radius - 0.84262) * 23.10049);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19001 - core * 0.18306;
        ore += rim * 0.22757 + core * field.grain * 0.08;
        thermal -= core * 0.11437;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.99634, -0.08554);
        float2 offset = local - float2(-0.06867, -0.14575);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10043;
        float edge = 1.0 - smoothstep(0.15438, 0.94731, abs(along));
        float envelope = edge * exp2(-across * across * 28.99445);
        float bend = sin(along * 5.16042 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.89094);
        rock += spine * 0.14687;
        ore += spine * 0.23699;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.59919, -0.79167, 0.11929);
    float alignment = dot(p, center);
    if (alignment <= 0.83559) return;
    float weight = smoothstep(0.83559, 0.98, alignment);
    const float3 east = float3(-0.19525, 0.00000, 0.98075);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.64993, -0.75999);
        float2 offset = local - float2(-0.39901, 0.25485);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48578;
        float edge = 1.0 - smoothstep(0.25153, 0.80645, abs(along));
        float envelope = edge * exp2(-across * across * 10.66107);
        float level = saturate(envelope + field.warp * 0.20788);
        float steps = 6.17663;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26024;
        ore += (level - bench) * 1.46432;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.99561, -0.09362);
        float2 offset = local - float2(0.14511, 0.15727);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60209;
        float edge = 1.0 - smoothstep(0.19054, 0.93899, abs(along));
        float envelope = edge * exp2(-across * across * 17.75375);
        float level = saturate(envelope + field.warp * 0.23209);
        float steps = 7.78176;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14614;
        ore += (level - bench) * 2.04641;
        thermal -= bench * 0.04;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.14684, 0.98916);
        float2 offset = local - float2(-0.20430, -0.16058);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52549;
        float edge = 1.0 - smoothstep(0.13938, 0.84271, abs(along));
        float envelope = edge * exp2(-across * across * 21.52208);
        float seam = edge * exp2(-abs(across) * 29.54437);
        float slip = tanh(across * 19.71334) * envelope;
        rock += slip * 0.10296 - seam * 0.17635;
        ore += seam * 0.39610;
        thermal += seam * 0.68493;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.06846, -0.99765);
        float2 offset = local - float2(-0.40233, -0.17121);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57961;
        float radius = length(float2(along * 1.23410, across)) * 3.50951;
        float rim = exp2(-abs(radius - 0.57609) * 27.34438);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19296 - core * 0.14622;
        ore += rim * 0.20193 + core * field.grain * 0.08;
        thermal -= core * 0.14407;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39866, -0.87500, 0.27467);
    float alignment = dot(p, center);
    if (alignment <= 0.86745) return;
    float weight = smoothstep(0.86745, 0.98, alignment);
    const float3 east = float3(-0.56735, 0.00000, -0.82348);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.29094, -0.95674);
        float2 offset = local - float2(-0.20200, 0.30761);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42829;
        float radius = length(float2(along * 0.86821, across)) * 2.68029;
        float rim = exp2(-abs(radius - 0.62577) * 28.30125);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.13958 - core * 0.14395;
        ore += rim * 0.16133 + core * field.grain * 0.08;
        thermal -= core * 0.03937;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.13298, 0.99112);
        float2 offset = local - float2(-0.06030, -0.06316);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09938;
        float edge = 1.0 - smoothstep(0.25663, 0.95420, abs(along));
        float envelope = edge * exp2(-across * across * 23.95957);
        float bend = sin(along * 7.88198 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.72509);
        rock += spine * 0.16436;
        ore += spine * 0.22146;
        thermal += spine * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.48296, -0.87564);
        float2 offset = local - float2(-0.27204, 0.15136);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14475;
        float radius = length(float2(along * 0.92165, across)) * 2.89218;
        float rim = exp2(-abs(radius - 0.55170) * 21.65981);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17633 - core * 0.21522;
        ore += rim * 0.13375 + core * field.grain * 0.08;
        thermal -= core * 0.04311;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.74792, -0.66379);
        float2 offset = local - float2(0.14788, -0.41220);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41656;
        float edge = 1.0 - smoothstep(0.22689, 0.67182, abs(along));
        float envelope = edge * exp2(-across * across * 17.36136);
        float seam = edge * exp2(-abs(across) * 57.92129);
        float slip = tanh(across * 15.63733) * envelope;
        rock += slip * 0.12245 - seam * 0.16623;
        ore += seam * 0.37026;
        thermal += seam * 0.31800;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.08349, -0.95833, -0.27318);
    float alignment = dot(p, center);
    if (alignment <= 0.81021) return;
    float weight = smoothstep(0.81021, 0.98, alignment);
    const float3 east = float3(0.95634, 0.00000, 0.29227);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.76870, -0.63961);
        float2 offset = local - float2(-0.45133, -0.46913);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16693;
        float radius = length(float2(along * 1.28056, across)) * 2.82009;
        float rim = exp2(-abs(radius - 0.71979) * 23.32907);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08753 - core * 0.22566;
        ore += rim * 0.28678 + core * field.grain * 0.08;
        thermal -= core * 0.15175;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.55383, 0.83263);
        float2 offset = local - float2(0.07036, 0.35064);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22486;
        float edge = 1.0 - smoothstep(0.13758, 0.99838, abs(along));
        float envelope = edge * exp2(-across * across * 26.02763);
        float bend = sin(along * 4.15884 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.25371);
        rock += spine * 0.15762;
        ore += spine * 0.12947;
        thermal += spine * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.96492, -0.26254);
        float2 offset = local - float2(0.21221, 0.28519);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28097;
        float edge = 1.0 - smoothstep(0.13624, 0.80235, abs(along));
        float envelope = edge * exp2(-across * across * 15.56487);
        float seam = edge * exp2(-abs(across) * 25.12251);
        float slip = tanh(across * 17.58825) * envelope;
        rock += slip * 0.05992 - seam * 0.16361;
        ore += seam * 0.55191;
        thermal += seam * 0.27711;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.03627, 0.99934);
        float2 offset = local - float2(-0.42692, -0.25240);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14602;
        float edge = 1.0 - smoothstep(0.24360, 0.72377, abs(along));
        float envelope = edge * exp2(-across * across * 15.02874);
        float seam = edge * exp2(-abs(across) * 58.39321);
        float slip = tanh(across * 9.73339) * envelope;
        rock += slip * 0.06902 - seam * 0.17769;
        ore += seam * 0.42073;
        thermal += seam * 0.70074;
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
    Field field = sampleField(p, 35.45286);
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
