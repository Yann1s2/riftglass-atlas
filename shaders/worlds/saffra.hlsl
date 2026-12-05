// Saffra | Aeolian geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28474, 0.95833, -0.02287);
    float alignment = dot(p, center);
    if (alignment <= 0.82544) return;
    float weight = smoothstep(0.82544, 0.98, alignment);
    const float3 east = float3(0.08007, 0.00000, 0.99679);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.46955, 0.88290);
        float2 offset = local - float2(-0.35493, 0.38392);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18530;
        float edge = 1.0 - smoothstep(0.20718, 0.86372, abs(along));
        float envelope = edge * exp2(-across * across * 26.19298);
        float wave = along * 17.38330 + across * across * 7.17470;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.18308;
        ore += envelope * (crest - 0.4) * 0.22438;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.35399, -0.93525);
        float2 offset = local - float2(-0.38796, 0.14662);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53256;
        float radius = length(float2(along * 0.97593, across)) * 1.87770;
        float rim = exp2(-abs(radius - 0.55124) * 11.80368);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.13197 - core * 0.21345;
        ore += rim * 0.12331 + core * field.grain * 0.08;
        thermal -= core * 0.05290;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.32890, 0.94436);
        float2 offset = local - float2(-0.14037, -0.05621);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64608;
        float radius = length(float2(along * 1.23501, across)) * 3.69794;
        float rim = exp2(-abs(radius - 0.76077) * 30.24146);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19667 - core * 0.12615;
        ore += rim * 0.32323 + core * field.grain * 0.08;
        thermal -= core * 0.08645;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.35512, 0.87500, 0.32903);
    float alignment = dot(p, center);
    if (alignment <= 0.86927) return;
    float weight = smoothstep(0.86927, 0.98, alignment);
    const float3 east = float3(-0.67965, 0.00000, -0.73354);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.90492, -0.42558);
        float2 offset = local - float2(0.43542, -0.35674);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30313;
        float edge = 1.0 - smoothstep(0.27345, 0.82295, abs(along));
        float envelope = edge * exp2(-across * across * 27.98606);
        float wave = along * 35.73254 + across * across * 7.02750;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.11660;
        ore += envelope * (crest - 0.4) * 0.23442;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.84022, -0.54225);
        float2 offset = local - float2(0.41221, -0.28062);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59802;
        float edge = 1.0 - smoothstep(0.26431, 0.92605, abs(along));
        float envelope = edge * exp2(-across * across * 15.39703);
        float level = saturate(envelope + field.warp * 0.13995);
        float steps = 6.46454;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19684;
        ore += (level - bench) * 1.27600;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.72677, -0.68689);
        float2 offset = local - float2(0.21881, 0.35598);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63141;
        float edge = 1.0 - smoothstep(0.26956, 0.80283, abs(along));
        float envelope = edge * exp2(-across * across * 22.42010);
        float level = saturate(envelope + field.warp * 0.22157);
        float steps = 6.27799;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.25538;
        ore += (level - bench) * 2.32364;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.01872, 0.79167, -0.61067);
    float alignment = dot(p, center);
    if (alignment <= 0.77628) return;
    float weight = smoothstep(0.77628, 0.98, alignment);
    const float3 east = float3(0.99953, 0.00000, -0.03065);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.09371, 0.99560);
        float2 offset = local - float2(0.21061, 0.04110);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37334;
        float radius = length(float2(along * 1.04392, across)) * 1.55964;
        float rim = exp2(-abs(radius - 0.55078) * 19.16361);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17222 - core * 0.15738;
        ore += rim * 0.13321 + core * field.grain * 0.08;
        thermal -= core * 0.15842;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.87920, 0.47646);
        float2 offset = local - float2(-0.21328, 0.26480);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58812;
        float edge = 1.0 - smoothstep(0.22625, 0.70032, abs(along));
        float envelope = edge * exp2(-across * across * 13.13910);
        float wave = along * 29.25225 + across * across * 9.62137;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.21241;
        ore += envelope * (crest - 0.4) * 0.35698;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.67007, 0.74230);
        float2 offset = local - float2(-0.12780, 0.17761);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29254;
        float edge = 1.0 - smoothstep(0.12334, 1.04579, abs(along));
        float envelope = edge * exp2(-across * across * 23.27095);
        float bend = sin(along * 4.27478 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.02535);
        rock += spine * 0.20629;
        ore += spine * 0.25594;
        thermal += spine * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.72577, 0.68794);
        float2 offset = local - float2(0.29167, -0.05669);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63479;
        float radius = length(float2(along * 0.88953, across)) * 1.64127;
        float rim = exp2(-abs(radius - 0.91995) * 22.46630);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16294 - core * 0.19539;
        ore += rim * 0.29518 + core * field.grain * 0.08;
        thermal -= core * 0.10626;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.40916, 0.70833, 0.57520);
    float alignment = dot(p, center);
    if (alignment <= 0.83306) return;
    float weight = smoothstep(0.83306, 0.98, alignment);
    const float3 east = float3(-0.81487, 0.00000, 0.57964);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.62094, -0.78386);
        float2 offset = local - float2(0.10291, -0.20378);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56700;
        float edge = 1.0 - smoothstep(0.18741, 0.69062, abs(along));
        float envelope = edge * exp2(-across * across * 28.73255);
        float level = saturate(envelope + field.warp * 0.22321);
        float steps = 5.21397;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21531;
        ore += (level - bench) * 1.14698;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.17382, -0.98478);
        float2 offset = local - float2(0.22178, 0.09163);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23881;
        float edge = 1.0 - smoothstep(0.12852, 0.68604, abs(along));
        float envelope = edge * exp2(-across * across * 19.38239);
        float level = saturate(envelope + field.warp * 0.20635);
        float steps = 6.95438;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24364;
        ore += (level - bench) * 1.80255;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.59069, 0.80690);
        float2 offset = local - float2(0.18061, 0.36012);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18103;
        float edge = 1.0 - smoothstep(0.26764, 0.87250, abs(along));
        float envelope = edge * exp2(-across * across * 12.84823);
        float level = saturate(envelope + field.warp * 0.28043);
        float steps = 6.45760;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22287;
        ore += (level - bench) * 0.97879;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.80705, 0.59048);
        float2 offset = local - float2(0.25302, 0.24509);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45762;
        float edge = 1.0 - smoothstep(0.21865, 0.66978, abs(along));
        float envelope = edge * exp2(-across * across * 25.33294);
        float level = saturate(envelope + field.warp * 0.24270);
        float steps = 3.50797;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18207;
        ore += (level - bench) * 1.14829;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.76826, 0.62500, -0.13838);
    float alignment = dot(p, center);
    if (alignment <= 0.77888) return;
    float weight = smoothstep(0.77888, 0.98, alignment);
    const float3 east = float3(0.17727, 0.00000, -0.98416);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.40573, -0.91399);
        float2 offset = local - float2(0.02463, -0.41641);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21263;
        float radius = length(float2(along * 1.11997, across)) * 1.56254;
        float rim = exp2(-abs(radius - 0.73573) * 20.93708);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07489 - core * 0.25425;
        ore += rim * 0.24716 + core * field.grain * 0.08;
        thermal -= core * 0.15618;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.28336, 0.95901);
        float2 offset = local - float2(-0.41113, -0.19043);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38487;
        float radius = length(float2(along * 1.07443, across)) * 2.04809;
        float rim = exp2(-abs(radius - 0.72357) * 30.86654);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16172 - core * 0.14229;
        ore += rim * 0.25977 + core * field.grain * 0.08;
        thermal -= core * 0.07583;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.72614, 0.54167, -0.42346);
    float alignment = dot(p, center);
    if (alignment <= 0.86000) return;
    float weight = smoothstep(0.86000, 0.98, alignment);
    const float3 east = float3(0.50376, 0.00000, 0.86384);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.26841, -0.96330);
        float2 offset = local - float2(-0.32827, 0.01197);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15290;
        float radius = length(float2(along * 1.17659, across)) * 2.09312;
        float rim = exp2(-abs(radius - 0.92775) * 22.31159);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14147 - core * 0.19017;
        ore += rim * 0.19580 + core * field.grain * 0.08;
        thermal -= core * 0.07683;
    }
    // Dune episode 2
    {
        float2 axis = float2(-0.44220, -0.89692);
        float2 offset = local - float2(-0.42129, -0.14503);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59474;
        float edge = 1.0 - smoothstep(0.24811, 0.75986, abs(along));
        float envelope = edge * exp2(-across * across * 19.09760);
        float wave = along * 24.79700 + across * across * 5.86724;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.09211;
        ore += envelope * (crest - 0.4) * 0.19139;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.27767, 0.96068);
        float2 offset = local - float2(0.39664, -0.40093);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51027;
        float radius = length(float2(along * 1.20618, across)) * 1.68384;
        float rim = exp2(-abs(radius - 0.58281) * 11.30082);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16010 - core * 0.15471;
        ore += rim * 0.33179 + core * field.grain * 0.08;
        thermal -= core * 0.08509;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.25575, 0.45833, 0.85119);
    float alignment = dot(p, center);
    if (alignment <= 0.80259) return;
    float weight = smoothstep(0.80259, 0.98, alignment);
    const float3 east = float3(-0.95771, 0.00000, -0.28775);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.75556, -0.65508);
        float2 offset = local - float2(0.32428, -0.32856);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46350;
        float edge = 1.0 - smoothstep(0.23996, 0.65116, abs(along));
        float envelope = edge * exp2(-across * across * 23.71481);
        float level = saturate(envelope + field.warp * 0.22387);
        float steps = 3.48254;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19011;
        ore += (level - bench) * 1.80793;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.48700, 0.87340);
        float2 offset = local - float2(0.13358, -0.35092);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55089;
        float radius = length(float2(along * 0.84313, across)) * 1.50288;
        float rim = exp2(-abs(radius - 0.66650) * 30.21053);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18679 - core * 0.32621;
        ore += rim * 0.29925 + core * field.grain * 0.08;
        thermal -= core * 0.09459;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.43036, 0.37500, -0.82107);
    float alignment = dot(p, center);
    if (alignment <= 0.78116) return;
    float weight = smoothstep(0.78116, 0.98, alignment);
    const float3 east = float3(0.88571, 0.00000, -0.46424);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.06179, 0.99809);
        float2 offset = local - float2(-0.36121, 0.11685);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63966;
        float edge = 1.0 - smoothstep(0.18628, 0.93513, abs(along));
        float envelope = edge * exp2(-across * across * 13.25592);
        float bend = sin(along * 3.70584 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.11052);
        rock += spine * 0.35536;
        ore += spine * 0.28885;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.99817, 0.06055);
        float2 offset = local - float2(-0.41846, 0.17440);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20801;
        float edge = 1.0 - smoothstep(0.14933, 1.01441, abs(along));
        float envelope = edge * exp2(-across * across * 8.14483);
        float level = saturate(envelope + field.warp * 0.36985);
        float steps = 5.16260;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19917;
        ore += (level - bench) * 1.59179;
        thermal -= bench * 0.04;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.61211, -0.79077);
        float2 offset = local - float2(0.36516, 0.21699);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59603;
        float radius = length(float2(along * 1.12865, across)) * 3.75661;
        float rim = exp2(-abs(radius - 0.83359) * 21.24484);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11750 - core * 0.16322;
        ore += rim * 0.15739 + core * field.grain * 0.08;
        thermal -= core * 0.12639;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.88548, -0.46467);
        float2 offset = local - float2(-0.10586, -0.12693);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30212;
        float edge = 1.0 - smoothstep(0.19601, 0.80586, abs(along));
        float envelope = edge * exp2(-across * across * 9.44383);
        float level = saturate(envelope + field.warp * 0.23865);
        float steps = 8.40425;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27894;
        ore += (level - bench) * 1.53527;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.85936, 0.29167, 0.42003);
    float alignment = dot(p, center);
    if (alignment <= 0.85355) return;
    float weight = smoothstep(0.85355, 0.98, alignment);
    const float3 east = float3(-0.43913, 0.00000, 0.89842);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.99026, -0.13921);
        float2 offset = local - float2(0.14128, -0.29407);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44913;
        float radius = length(float2(along * 1.11137, across)) * 3.20063;
        float rim = exp2(-abs(radius - 0.92977) * 24.64575);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17458 - core * 0.27434;
        ore += rim * 0.12283 + core * field.grain * 0.08;
        thermal -= core * 0.14319;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.99425, -0.10708);
        float2 offset = local - float2(-0.41097, 0.09198);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33444;
        float radius = length(float2(along * 0.97793, across)) * 3.45988;
        float rim = exp2(-abs(radius - 0.90156) * 21.04537);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10076 - core * 0.19496;
        ore += rim * 0.21831 + core * field.grain * 0.08;
        thermal -= core * 0.12874;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.98284, -0.18446);
        float2 offset = local - float2(-0.14470, -0.14480);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11656;
        float edge = 1.0 - smoothstep(0.18051, 0.83472, abs(along));
        float envelope = edge * exp2(-across * across * 26.44096);
        float level = saturate(envelope + field.warp * 0.17453);
        float steps = 4.17973;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28825;
        ore += (level - bench) * 2.29785;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.97105, -0.23889);
        float2 offset = local - float2(0.24417, -0.45182);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30970;
        float edge = 1.0 - smoothstep(0.17819, 0.65406, abs(along));
        float envelope = edge * exp2(-across * across * 16.20177);
        float level = saturate(envelope + field.warp * 0.29871);
        float steps = 6.38731;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26466;
        ore += (level - bench) * 2.11617;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.85825, 0.20833, 0.46904);
    float alignment = dot(p, center);
    if (alignment <= 0.79620) return;
    float weight = smoothstep(0.79620, 0.98, alignment);
    const float3 east = float3(-0.47956, 0.00000, -0.87751);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.84803, 0.52994);
        float2 offset = local - float2(-0.44796, 0.03019);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56636;
        float edge = 1.0 - smoothstep(0.24441, 0.70570, abs(along));
        float envelope = edge * exp2(-across * across * 20.27124);
        float bend = sin(along * 3.44385 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.14853);
        rock += spine * 0.31979;
        ore += spine * 0.21500;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.51937, -0.85455);
        float2 offset = local - float2(0.18738, -0.42997);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40585;
        float edge = 1.0 - smoothstep(0.16059, 0.63640, abs(along));
        float envelope = edge * exp2(-across * across * 19.19362);
        float bend = sin(along * 4.98343 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.35810);
        rock += spine * 0.19702;
        ore += spine * 0.25531;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.31843, 0.12500, -0.93967);
    float alignment = dot(p, center);
    if (alignment <= 0.78125) return;
    float weight = smoothstep(0.78125, 0.98, alignment);
    const float3 east = float3(0.94710, 0.00000, 0.32095);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.49619, 0.86821);
        float2 offset = local - float2(-0.16884, -0.36451);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55803;
        float edge = 1.0 - smoothstep(0.28138, 0.65719, abs(along));
        float envelope = edge * exp2(-across * across * 8.61546);
        float bend = sin(along * 4.37949 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.75465);
        rock += spine * 0.17307;
        ore += spine * 0.26958;
        thermal += spine * 0.08;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.49605, -0.86829);
        float2 offset = local - float2(-0.27243, -0.03324);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38197;
        float edge = 1.0 - smoothstep(0.18655, 0.63250, abs(along));
        float envelope = edge * exp2(-across * across * 11.68470);
        float wave = along * 31.82823 + across * across * 9.59608;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.09145;
        ore += envelope * (crest - 0.4) * 0.26455;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.35596, 0.93450);
        float2 offset = local - float2(-0.45651, -0.33861);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48310;
        float edge = 1.0 - smoothstep(0.16516, 0.79258, abs(along));
        float envelope = edge * exp2(-across * across * 15.43084);
        float bend = sin(along * 4.55188 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.43253);
        rock += spine * 0.16123;
        ore += spine * 0.17545;
        thermal += spine * 0.08;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.37466, -0.92716);
        float2 offset = local - float2(-0.36032, -0.37467);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26931;
        float edge = 1.0 - smoothstep(0.15950, 0.70655, abs(along));
        float envelope = edge * exp2(-across * across * 15.86816);
        float level = saturate(envelope + field.warp * 0.20979);
        float steps = 7.47000;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24198;
        ore += (level - bench) * 1.82978;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.35732, 0.04167, 0.93305);
    float alignment = dot(p, center);
    if (alignment <= 0.87335) return;
    float weight = smoothstep(0.87335, 0.98, alignment);
    const float3 east = float3(-0.93386, 0.00000, 0.35763);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.41250, -0.91096);
        float2 offset = local - float2(0.12277, -0.01248);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56962;
        float edge = 1.0 - smoothstep(0.16811, 0.95364, abs(along));
        float envelope = edge * exp2(-across * across * 17.59313);
        float level = saturate(envelope + field.warp * 0.16059);
        float steps = 7.86187;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22413;
        ore += (level - bench) * 1.29185;
        thermal -= bench * 0.04;
    }
    // Dune episode 2
    {
        float2 axis = float2(-0.97012, 0.24261);
        float2 offset = local - float2(0.02758, 0.36365);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60457;
        float edge = 1.0 - smoothstep(0.13290, 1.00045, abs(along));
        float envelope = edge * exp2(-across * across * 14.23578);
        float wave = along * 34.48304 + across * across * 3.95391;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.09716;
        ore += envelope * (crest - 0.4) * 0.42160;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.69837, -0.71573);
        float2 offset = local - float2(0.44541, 0.05627);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22136;
        float edge = 1.0 - smoothstep(0.17182, 0.94820, abs(along));
        float envelope = edge * exp2(-across * across * 28.44065);
        float bend = sin(along * 3.76722 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.52780);
        rock += spine * 0.13332;
        ore += spine * 0.21210;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.89062, -0.04167, -0.45284);
    float alignment = dot(p, center);
    if (alignment <= 0.80032) return;
    float weight = smoothstep(0.80032, 0.98, alignment);
    const float3 east = float3(0.45323, 0.00000, -0.89139);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.99764, 0.06873);
        float2 offset = local - float2(0.02760, 0.14186);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51905;
        float edge = 1.0 - smoothstep(0.24910, 0.63681, abs(along));
        float envelope = edge * exp2(-across * across * 11.15076);
        float level = saturate(envelope + field.warp * 0.31827);
        float steps = 3.01251;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21374;
        ore += (level - bench) * 2.07408;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.38207, 0.92414);
        float2 offset = local - float2(0.35199, 0.05769);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42035;
        float edge = 1.0 - smoothstep(0.20179, 0.79600, abs(along));
        float envelope = edge * exp2(-across * across * 13.19431);
        float level = saturate(envelope + field.warp * 0.36445);
        float steps = 7.13986;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28593;
        ore += (level - bench) * 1.51368;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.96567, -0.12500, -0.22772);
    float alignment = dot(p, center);
    if (alignment <= 0.82708) return;
    float weight = smoothstep(0.82708, 0.98, alignment);
    const float3 east = float3(0.22952, 0.00000, 0.97330);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.86988, -0.49326);
        float2 offset = local - float2(0.28036, 0.39006);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55887;
        float edge = 1.0 - smoothstep(0.23915, 0.72450, abs(along));
        float envelope = edge * exp2(-across * across * 12.31448);
        float level = saturate(envelope + field.warp * 0.25850);
        float steps = 6.22970;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28127;
        ore += (level - bench) * 2.02611;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.71256, 0.70162);
        float2 offset = local - float2(-0.44890, 0.11361);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60325;
        float radius = length(float2(along * 1.28561, across)) * 2.65502;
        float rim = exp2(-abs(radius - 0.86595) * 21.27147);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08743 - core * 0.32228;
        ore += rim * 0.14833 + core * field.grain * 0.08;
        thermal -= core * 0.06998;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.93924, 0.34326);
        float2 offset = local - float2(0.21858, 0.29430);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15877;
        float radius = length(float2(along * 0.95690, across)) * 3.43130;
        float rim = exp2(-abs(radius - 0.74998) * 14.17809);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12162 - core * 0.24786;
        ore += rim * 0.22483 + core * field.grain * 0.08;
        thermal -= core * 0.12530;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.63878, 0.76939);
        float2 offset = local - float2(0.45918, 0.10966);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61222;
        float edge = 1.0 - smoothstep(0.22634, 0.88381, abs(along));
        float envelope = edge * exp2(-across * across * 14.11967);
        float level = saturate(envelope + field.warp * 0.27291);
        float steps = 4.97682;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18689;
        ore += (level - bench) * 2.08551;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.62456, -0.20833, 0.75268);
    float alignment = dot(p, center);
    if (alignment <= 0.80786) return;
    float weight = smoothstep(0.80786, 0.98, alignment);
    const float3 east = float3(-0.76957, 0.00000, -0.63857);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.56401, -0.82577);
        float2 offset = local - float2(-0.08371, -0.14375);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24078;
        float edge = 1.0 - smoothstep(0.19335, 0.94829, abs(along));
        float envelope = edge * exp2(-across * across * 8.59938);
        float level = saturate(envelope + field.warp * 0.23355);
        float steps = 6.40596;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21325;
        ore += (level - bench) * 1.89597;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.70966, 0.70455);
        float2 offset = local - float2(-0.06256, -0.43834);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14773;
        float edge = 1.0 - smoothstep(0.20813, 0.79926, abs(along));
        float envelope = edge * exp2(-across * across * 21.92352);
        float bend = sin(along * 4.73813 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.95785);
        rock += spine * 0.25712;
        ore += spine * 0.27169;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.20744, -0.29167, -0.93376);
    float alignment = dot(p, center);
    if (alignment <= 0.85875) return;
    float weight = smoothstep(0.85875, 0.98, alignment);
    const float3 east = float3(0.97620, 0.00000, -0.21686);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.52685, 0.84996);
        float2 offset = local - float2(0.30236, -0.43721);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44001;
        float edge = 1.0 - smoothstep(0.15867, 0.74497, abs(along));
        float envelope = edge * exp2(-across * across * 14.50826);
        float wave = along * 28.15397 + across * across * 7.91670;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.12627;
        ore += envelope * (crest - 0.4) * 0.26469;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.99880, 0.04902);
        float2 offset = local - float2(-0.42433, 0.02953);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34692;
        float edge = 1.0 - smoothstep(0.26817, 0.75489, abs(along));
        float envelope = edge * exp2(-across * across * 13.21631);
        float wave = along * 26.51356 + across * across * 3.56376;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.14968;
        ore += envelope * (crest - 0.4) * 0.20543;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.98148, -0.19159);
        float2 offset = local - float2(-0.06605, 0.01524);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53812;
        float edge = 1.0 - smoothstep(0.20927, 0.86868, abs(along));
        float envelope = edge * exp2(-across * across * 21.05695);
        float bend = sin(along * 7.43633 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.58997);
        rock += spine * 0.35575;
        ore += spine * 0.23558;
        thermal += spine * 0.08;
    }
    // Dune episode 4
    {
        float2 axis = float2(0.46962, -0.88287);
        float2 offset = local - float2(-0.35603, -0.01705);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21535;
        float edge = 1.0 - smoothstep(0.28479, 0.81532, abs(along));
        float envelope = edge * exp2(-across * across * 11.17688);
        float wave = along * 27.19113 + across * across * 3.89485;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.13681;
        ore += envelope * (crest - 0.4) * 0.23418;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.77662, -0.37500, 0.50620);
    float alignment = dot(p, center);
    if (alignment <= 0.84269) return;
    float weight = smoothstep(0.84269, 0.98, alignment);
    const float3 east = float3(-0.54604, 0.00000, 0.83776);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.05945, 0.99823);
        float2 offset = local - float2(0.47215, -0.28826);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23225;
        float edge = 1.0 - smoothstep(0.27766, 0.94077, abs(along));
        float envelope = edge * exp2(-across * across * 7.48230);
        float level = saturate(envelope + field.warp * 0.13331);
        float steps = 5.46011;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22585;
        ore += (level - bench) * 1.25590;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.97169, -0.23626);
        float2 offset = local - float2(0.27140, -0.29413);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61582;
        float edge = 1.0 - smoothstep(0.12570, 1.04290, abs(along));
        float envelope = edge * exp2(-across * across * 11.89561);
        float bend = sin(along * 5.19672 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.79915);
        rock += spine * 0.20274;
        ore += spine * 0.28354;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88868, -0.45833, 0.01355);
    float alignment = dot(p, center);
    if (alignment <= 0.78327) return;
    float weight = smoothstep(0.78327, 0.98, alignment);
    const float3 east = float3(-0.01525, 0.00000, -0.99988);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.99410, 0.10850);
        float2 offset = local - float2(-0.30217, -0.36316);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31048;
        float edge = 1.0 - smoothstep(0.27579, 0.65433, abs(along));
        float envelope = edge * exp2(-across * across * 17.67081);
        float wave = along * 24.10319 + across * across * 9.80807;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.12509;
        ore += envelope * (crest - 0.4) * 0.24972;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.71830, -0.69574);
        float2 offset = local - float2(-0.10827, -0.37119);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47834;
        float edge = 1.0 - smoothstep(0.17013, 1.03808, abs(along));
        float envelope = edge * exp2(-across * across * 24.16672);
        float bend = sin(along * 3.37934 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.54361);
        rock += spine * 0.24763;
        ore += spine * 0.14534;
        thermal += spine * 0.08;
    }
    // Dune episode 3
    {
        float2 axis = float2(0.74241, -0.66995);
        float2 offset = local - float2(-0.14785, 0.31348);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33888;
        float edge = 1.0 - smoothstep(0.24767, 0.68030, abs(along));
        float envelope = edge * exp2(-across * across * 24.12220);
        float wave = along * 36.04143 + across * across * 8.87109;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.13568;
        ore += envelope * (crest - 0.4) * 0.28099;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Dune episode 4
    {
        float2 axis = float2(0.27781, 0.96064);
        float2 offset = local - float2(0.05412, 0.38528);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33174;
        float edge = 1.0 - smoothstep(0.25052, 0.68637, abs(along));
        float envelope = edge * exp2(-across * across * 13.12540);
        float wave = along * 27.86433 + across * across * 7.90203;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.12384;
        ore += envelope * (crest - 0.4) * 0.30322;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.57553, -0.54167, -0.61267);
    float alignment = dot(p, center);
    if (alignment <= 0.86464) return;
    float weight = smoothstep(0.86464, 0.98, alignment);
    const float3 east = float3(0.72886, 0.00000, 0.68467);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(0.00693, -0.99998);
        float2 offset = local - float2(-0.38870, 0.24812);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10448;
        float edge = 1.0 - smoothstep(0.15238, 0.78923, abs(along));
        float envelope = edge * exp2(-across * across * 17.37589);
        float wave = along * 27.42685 + across * across * 4.49886;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.21451;
        ore += envelope * (crest - 0.4) * 0.30507;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.65833, 0.75273);
        float2 offset = local - float2(-0.29235, 0.00739);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64811;
        float radius = length(float2(along * 0.81341, across)) * 2.65260;
        float rim = exp2(-abs(radius - 0.81251) * 30.82385);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15756 - core * 0.13142;
        ore += rim * 0.30019 + core * field.grain * 0.08;
        thermal -= core * 0.04357;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.00177, -0.62500, 0.78062);
    float alignment = dot(p, center);
    if (alignment <= 0.84353) return;
    float weight = smoothstep(0.84353, 0.98, alignment);
    const float3 east = float3(-1.00000, 0.00000, 0.00227);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.56289, 0.82653);
        float2 offset = local - float2(-0.16721, -0.23015);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28409;
        float radius = length(float2(along * 1.20083, across)) * 2.46947;
        float rim = exp2(-abs(radius - 0.68621) * 15.97704);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11867 - core * 0.23306;
        ore += rim * 0.30773 + core * field.grain * 0.08;
        thermal -= core * 0.14984;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.53670, -0.84377);
        float2 offset = local - float2(-0.46264, 0.40613);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62377;
        float edge = 1.0 - smoothstep(0.19697, 0.97698, abs(along));
        float envelope = edge * exp2(-across * across * 22.19813);
        float level = saturate(envelope + field.warp * 0.19590);
        float steps = 6.80507;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24468;
        ore += (level - bench) * 1.71184;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.31850, -0.94792);
        float2 offset = local - float2(-0.16981, 0.39466);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45453;
        float edge = 1.0 - smoothstep(0.18905, 0.63934, abs(along));
        float envelope = edge * exp2(-across * across * 11.66901);
        float level = saturate(envelope + field.warp * 0.16778);
        float steps = 6.33512;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19345;
        ore += (level - bench) * 2.10661;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.50268, -0.70833, -0.49555);
    float alignment = dot(p, center);
    if (alignment <= 0.86850) return;
    float weight = smoothstep(0.86850, 0.98, alignment);
    const float3 east = float3(0.70204, 0.00000, -0.71214);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.99610, -0.08822);
        float2 offset = local - float2(0.20483, -0.19711);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57137;
        float edge = 1.0 - smoothstep(0.23204, 0.75880, abs(along));
        float envelope = edge * exp2(-across * across * 14.90051);
        float bend = sin(along * 3.74775 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.24360);
        rock += spine * 0.24631;
        ore += spine * 0.14197;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.55832, 0.82963);
        float2 offset = local - float2(0.03804, -0.20832);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21568;
        float edge = 1.0 - smoothstep(0.26404, 0.90658, abs(along));
        float envelope = edge * exp2(-across * across * 12.00037);
        float level = saturate(envelope + field.warp * 0.33269);
        float steps = 4.01256;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29445;
        ore += (level - bench) * 1.74526;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.61063, -0.79167, 0.01985);
    float alignment = dot(p, center);
    if (alignment <= 0.83379) return;
    float weight = smoothstep(0.83379, 0.98, alignment);
    const float3 east = float3(-0.03249, 0.00000, 0.99947);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.14323, -0.98969);
        float2 offset = local - float2(0.37483, -0.33402);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22945;
        float edge = 1.0 - smoothstep(0.28984, 0.76704, abs(along));
        float envelope = edge * exp2(-across * across * 27.25769);
        float level = saturate(envelope + field.warp * 0.32558);
        float steps = 4.49375;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26617;
        ore += (level - bench) * 1.68220;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.88572, -0.46421);
        float2 offset = local - float2(-0.42938, -0.33703);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42244;
        float edge = 1.0 - smoothstep(0.17941, 0.92152, abs(along));
        float envelope = edge * exp2(-across * across * 23.06145);
        float bend = sin(along * 6.57259 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.50779);
        rock += spine * 0.14706;
        ore += spine * 0.16283;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.36006, -0.87500, 0.32362);
    float alignment = dot(p, center);
    if (alignment <= 0.80499) return;
    float weight = smoothstep(0.80499, 0.98, alignment);
    const float3 east = float3(-0.66847, 0.00000, -0.74374);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Dune episode 1
    {
        float2 axis = float2(-0.96091, 0.27685);
        float2 offset = local - float2(0.44329, 0.16529);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60346;
        float edge = 1.0 - smoothstep(0.21831, 0.98830, abs(along));
        float envelope = edge * exp2(-across * across * 18.08203);
        float wave = along * 36.50913 + across * across * 9.49592;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.12667;
        ore += envelope * (crest - 0.4) * 0.42716;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.63132, 0.77552);
        float2 offset = local - float2(0.00696, -0.01245);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13063;
        float radius = length(float2(along * 1.14453, across)) * 2.38845;
        float rim = exp2(-abs(radius - 0.92961) * 25.49915);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.07595 - core * 0.32509;
        ore += rim * 0.14437 + core * field.grain * 0.08;
        thermal -= core * 0.05457;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.63320, -0.77398);
        float2 offset = local - float2(0.37579, -0.20231);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47489;
        float edge = 1.0 - smoothstep(0.15187, 1.01233, abs(along));
        float envelope = edge * exp2(-across * across * 14.49222);
        float level = saturate(envelope + field.warp * 0.20059);
        float steps = 8.08998;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33687;
        ore += (level - bench) * 1.20053;
        thermal -= bench * 0.04;
    }
    // Dune episode 4
    {
        float2 axis = float2(0.27106, 0.96256);
        float2 offset = local - float2(-0.26760, 0.29524);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09550;
        float edge = 1.0 - smoothstep(0.12216, 0.73193, abs(along));
        float envelope = edge * exp2(-across * across * 9.98071);
        float wave = along * 24.75718 + across * across * 4.57501;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.19482;
        ore += envelope * (crest - 0.4) * 0.39812;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06204, -0.95833, -0.27883);
    float alignment = dot(p, center);
    if (alignment <= 0.78678) return;
    float weight = smoothstep(0.78678, 0.98, alignment);
    const float3 east = float3(0.97613, 0.00000, 0.21718);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.68583, 0.72776);
        float2 offset = local - float2(0.44402, -0.37746);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08637;
        float edge = 1.0 - smoothstep(0.16433, 0.77794, abs(along));
        float envelope = edge * exp2(-across * across * 26.08079);
        float level = saturate(envelope + field.warp * 0.21123);
        float steps = 5.43598;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26070;
        ore += (level - bench) * 1.30659;
        thermal -= bench * 0.04;
    }
    // Dune episode 2
    {
        float2 axis = float2(0.94682, -0.32176);
        float2 offset = local - float2(0.20897, 0.38849);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40222;
        float edge = 1.0 - smoothstep(0.28405, 0.75698, abs(along));
        float envelope = edge * exp2(-across * across * 9.93955);
        float wave = along * 26.75262 + across * across * 4.04102;
        float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);
        rock += envelope * crest * 0.17878;
        ore += envelope * (crest - 0.4) * 0.36753;
        thermal += envelope * (1.0 - crest) * 0.06;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.94743, -0.31995);
        float2 offset = local - float2(0.44095, 0.19668);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36941;
        float edge = 1.0 - smoothstep(0.17005, 0.76649, abs(along));
        float envelope = edge * exp2(-across * across * 14.02078);
        float bend = sin(along * 6.07856 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.70303);
        rock += spine * 0.26153;
        ore += spine * 0.12488;
        thermal += spine * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.93854, 0.34517);
        float2 offset = local - float2(0.04817, 0.20205);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25033;
        float radius = length(float2(along * 1.26974, across)) * 2.43520;
        float rim = exp2(-abs(radius - 0.55727) * 28.07711);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19122 - core * 0.32937;
        ore += rim * 0.26217 + core * field.grain * 0.08;
        thermal -= core * 0.12202;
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
    Field field = sampleField(p, 19.07577);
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
