// Umbrielis | Ferric geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28362, 0.95833, 0.03397);
    float alignment = dot(p, center);
    if (alignment <= 0.82205) return;
    float weight = smoothstep(0.82205, 0.98, alignment);
    const float3 east = float3(-0.11894, 0.00000, 0.99290);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.17314, -0.98490);
        float2 offset = local - float2(-0.32978, -0.21992);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13385;
        float edge = 1.0 - smoothstep(0.12043, 1.03240, abs(along));
        float envelope = edge * exp2(-across * across * 23.19482);
        float bend = sin(along * 3.69271 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.06977);
        rock += spine * 0.14927;
        ore += spine * 0.30315;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.94689, -0.32155);
        float2 offset = local - float2(0.18738, -0.30806);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32120;
        float radius = length(float2(along * 1.24678, across)) * 4.00268;
        float rim = exp2(-abs(radius - 0.82707) * 29.26191);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18148 - core * 0.20961;
        ore += rim * 0.26374 + core * field.grain * 0.08;
        thermal -= core * 0.15854;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.32481, 0.87500, 0.35899);
    float alignment = dot(p, center);
    if (alignment <= 0.83398) return;
    float weight = smoothstep(0.83398, 0.98, alignment);
    const float3 east = float3(-0.74153, 0.00000, -0.67092);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.95300, 0.30297);
        float2 offset = local - float2(0.12059, -0.23455);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28507;
        float edge = 1.0 - smoothstep(0.20919, 0.74904, abs(along));
        float envelope = edge * exp2(-across * across * 24.05364);
        float bend = sin(along * 7.15320 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.33940);
        rock += spine * 0.23537;
        ore += spine * 0.29660;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.63421, 0.77316);
        float2 offset = local - float2(0.43232, 0.22418);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39872;
        float radius = length(float2(along * 0.83340, across)) * 2.10607;
        float rim = exp2(-abs(radius - 0.73773) * 18.17645);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14007 - core * 0.29961;
        ore += rim * 0.33489 + core * field.grain * 0.08;
        thermal -= core * 0.07061;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.39175, 0.92007);
        float2 offset = local - float2(-0.30250, 0.34690);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52821;
        float edge = 1.0 - smoothstep(0.25201, 1.03952, abs(along));
        float envelope = edge * exp2(-across * across * 15.92126);
        float level = saturate(envelope + field.warp * 0.35920);
        float steps = 5.07934;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23872;
        ore += (level - bench) * 1.70703;
        thermal -= bench * 0.04;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.99293, 0.11869);
        float2 offset = local - float2(-0.08914, 0.36908);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09041;
        float radius = length(float2(along * 1.16250, across)) * 2.97945;
        float rim = exp2(-abs(radius - 0.65878) * 24.41587);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14081 - core * 0.17332;
        ore += rim * 0.34054 + core * field.grain * 0.08;
        thermal -= core * 0.08609;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.10307, 0.79167, -0.60220);
    float alignment = dot(p, center);
    if (alignment <= 0.76348) return;
    float weight = smoothstep(0.76348, 0.98, alignment);
    const float3 east = float3(0.98567, 0.00000, 0.16870);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.99323, 0.11620);
        float2 offset = local - float2(-0.18242, -0.28656);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37802;
        float edge = 1.0 - smoothstep(0.14156, 0.72486, abs(along));
        float envelope = edge * exp2(-across * across * 26.90713);
        float seam = edge * exp2(-abs(across) * 31.11240);
        float slip = tanh(across * 15.79006) * envelope;
        rock += slip * 0.18552 - seam * 0.11917;
        ore += seam * 0.38537;
        thermal += seam * 0.25583;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.02421, -0.99971);
        float2 offset = local - float2(-0.36335, 0.22867);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54467;
        float radius = length(float2(along * 1.03447, across)) * 3.86280;
        float rim = exp2(-abs(radius - 0.56953) * 30.49442);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18665 - core * 0.15798;
        ore += rim * 0.20229 + core * field.grain * 0.08;
        thermal -= core * 0.14653;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.45583, 0.70833, 0.53896);
    float alignment = dot(p, center);
    if (alignment <= 0.86533) return;
    float weight = smoothstep(0.86533, 0.98, alignment);
    const float3 east = float3(-0.76353, 0.00000, 0.64577);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.95277, -0.30368);
        float2 offset = local - float2(-0.25120, 0.19353);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25883;
        float edge = 1.0 - smoothstep(0.19606, 0.76544, abs(along));
        float envelope = edge * exp2(-across * across * 7.37094);
        float level = saturate(envelope + field.warp * 0.23958);
        float steps = 6.03171;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17939;
        ore += (level - bench) * 1.22216;
        thermal -= bench * 0.04;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.86481, -0.50209);
        float2 offset = local - float2(-0.06205, 0.14277);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28526;
        float radius = length(float2(along * 1.07874, across)) * 3.25095;
        float rim = exp2(-abs(radius - 0.84536) * 10.89123);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.13848 - core * 0.13408;
        ore += rim * 0.32115 + core * field.grain * 0.08;
        thermal -= core * 0.05827;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.72984, 0.68362);
        float2 offset = local - float2(0.10348, 0.12309);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28594;
        float edge = 1.0 - smoothstep(0.13124, 0.71822, abs(along));
        float envelope = edge * exp2(-across * across * 19.34196);
        float bend = sin(along * 4.76326 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.93936);
        rock += spine * 0.32687;
        ore += spine * 0.16798;
        thermal += spine * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.47132, 0.88196);
        float2 offset = local - float2(-0.07965, 0.26645);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45637;
        float radius = length(float2(along * 1.20066, across)) * 2.92216;
        float rim = exp2(-abs(radius - 0.70980) * 14.99760);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15053 - core * 0.14026;
        ore += rim * 0.23153 + core * field.grain * 0.08;
        thermal -= core * 0.06276;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77711, 0.62500, -0.07396);
    float alignment = dot(p, center);
    if (alignment <= 0.76731) return;
    float weight = smoothstep(0.76731, 0.98, alignment);
    const float3 east = float3(0.09474, 0.00000, -0.99550);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.10010, 0.99498);
        float2 offset = local - float2(-0.25816, -0.00987);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18698;
        float radius = length(float2(along * 0.96056, across)) * 2.57854;
        float rim = exp2(-abs(radius - 0.72192) * 11.70454);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15359 - core * 0.30386;
        ore += rim * 0.16885 + core * field.grain * 0.08;
        thermal -= core * 0.10512;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.36405, -0.93138);
        float2 offset = local - float2(0.00692, -0.31381);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18605;
        float edge = 1.0 - smoothstep(0.14038, 0.85650, abs(along));
        float envelope = edge * exp2(-across * across * 16.61840);
        float seam = edge * exp2(-abs(across) * 50.15923);
        float slip = tanh(across * 19.78866) * envelope;
        rock += slip * 0.14133 - seam * 0.12069;
        ore += seam * 0.44089;
        thermal += seam * 0.46291;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.69806, 0.54167, -0.46830);
    float alignment = dot(p, center);
    if (alignment <= 0.86345) return;
    float weight = smoothstep(0.86345, 0.98, alignment);
    const float3 east = float3(0.55710, 0.00000, 0.83044);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.89090, -0.45420);
        float2 offset = local - float2(0.31561, 0.19925);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30630;
        float edge = 1.0 - smoothstep(0.25842, 0.73045, abs(along));
        float envelope = edge * exp2(-across * across * 11.40658);
        float bend = sin(along * 7.08407 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.81280);
        rock += spine * 0.22344;
        ore += spine * 0.13864;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.31187, 0.95013);
        float2 offset = local - float2(-0.37360, 0.44918);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10316;
        float edge = 1.0 - smoothstep(0.27476, 0.80087, abs(along));
        float envelope = edge * exp2(-across * across * 24.34176);
        float level = saturate(envelope + field.warp * 0.13162);
        float steps = 4.12329;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27519;
        ore += (level - bench) * 2.30888;
        thermal -= bench * 0.04;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.29444, 0.95567);
        float2 offset = local - float2(-0.16029, -0.11079);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58088;
        float edge = 1.0 - smoothstep(0.23852, 0.89115, abs(along));
        float envelope = edge * exp2(-across * across * 17.12698);
        float seam = edge * exp2(-abs(across) * 48.79201);
        float slip = tanh(across * 8.60002) * envelope;
        rock += slip * 0.12324 - seam * 0.21702;
        ore += seam * 0.56302;
        thermal += seam * 0.57658;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.72832, -0.68524);
        float2 offset = local - float2(-0.46444, -0.10212);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35540;
        float radius = length(float2(along * 1.03951, across)) * 2.59086;
        float rim = exp2(-abs(radius - 0.70121) * 21.03754);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18053 - core * 0.27006;
        ore += rim * 0.15256 + core * field.grain * 0.08;
        thermal -= core * 0.15780;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.29074, 0.45833, 0.83988);
    float alignment = dot(p, center);
    if (alignment <= 0.78390) return;
    float weight = smoothstep(0.78390, 0.98, alignment);
    const float3 east = float3(-0.94498, 0.00000, -0.32713);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.69533, 0.71869);
        float2 offset = local - float2(0.18921, -0.24079);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41404;
        float edge = 1.0 - smoothstep(0.28879, 0.85581, abs(along));
        float envelope = edge * exp2(-across * across * 25.74105);
        float level = saturate(envelope + field.warp * 0.34364);
        float steps = 5.93976;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.25731;
        ore += (level - bench) * 1.40373;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.76799, 0.64046);
        float2 offset = local - float2(0.29292, 0.00373);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57351;
        float edge = 1.0 - smoothstep(0.19999, 0.87010, abs(along));
        float envelope = edge * exp2(-across * across * 19.60937);
        float bend = sin(along * 4.39030 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.15076);
        rock += spine * 0.29199;
        ore += spine * 0.22036;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.06572, -0.99784);
        float2 offset = local - float2(0.36315, 0.14926);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47509;
        float edge = 1.0 - smoothstep(0.22443, 0.76669, abs(along));
        float envelope = edge * exp2(-across * across * 23.00009);
        float level = saturate(envelope + field.warp * 0.24779);
        float steps = 5.03341;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23693;
        ore += (level - bench) * 2.11398;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.42240, 0.37500, -0.82520);
    float alignment = dot(p, center);
    if (alignment <= 0.76892) return;
    float weight = smoothstep(0.76892, 0.98, alignment);
    const float3 east = float3(0.89016, 0.00000, -0.45565);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.26447, 0.96439);
        float2 offset = local - float2(-0.24786, -0.40826);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58343;
        float edge = 1.0 - smoothstep(0.19144, 0.92157, abs(along));
        float envelope = edge * exp2(-across * across * 19.37440);
        float seam = edge * exp2(-abs(across) * 41.83947);
        float slip = tanh(across * 12.69048) * envelope;
        rock += slip * 0.08758 - seam * 0.20637;
        ore += seam * 0.43585;
        thermal += seam * 0.29146;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.56151, -0.82747);
        float2 offset = local - float2(0.19494, -0.18565);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41191;
        float edge = 1.0 - smoothstep(0.23250, 0.76821, abs(along));
        float envelope = edge * exp2(-across * across * 20.81034);
        float bend = sin(along * 4.92717 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.70899);
        rock += spine * 0.19855;
        ore += spine * 0.15852;
        thermal += spine * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.55040, 0.83490);
        float2 offset = local - float2(-0.22071, -0.45821);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33111;
        float edge = 1.0 - smoothstep(0.20765, 0.77759, abs(along));
        float envelope = edge * exp2(-across * across * 28.08781);
        float seam = edge * exp2(-abs(across) * 47.82630);
        float slip = tanh(across * 12.78249) * envelope;
        rock += slip * 0.12295 - seam * 0.21482;
        ore += seam * 0.29772;
        thermal += seam * 0.65290;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.63400, -0.77333);
        float2 offset = local - float2(-0.21655, 0.09586);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54344;
        float edge = 1.0 - smoothstep(0.12463, 0.71131, abs(along));
        float envelope = edge * exp2(-across * across * 17.37630);
        float level = saturate(envelope + field.warp * 0.20475);
        float steps = 8.50763;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32984;
        ore += (level - bench) * 1.17157;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.88562, 0.29167, 0.36140);
    float alignment = dot(p, center);
    if (alignment <= 0.81121) return;
    float weight = smoothstep(0.81121, 0.98, alignment);
    const float3 east = float3(-0.37783, 0.00000, 0.92588);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.47024, -0.88254);
        float2 offset = local - float2(0.29713, 0.14920);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55331;
        float edge = 1.0 - smoothstep(0.19918, 0.76290, abs(along));
        float envelope = edge * exp2(-across * across * 28.85595);
        float bend = sin(along * 7.36664 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.35307);
        rock += spine * 0.14164;
        ore += spine * 0.21747;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.33127, -0.94354);
        float2 offset = local - float2(-0.22155, 0.35673);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21996;
        float edge = 1.0 - smoothstep(0.26069, 0.77475, abs(along));
        float envelope = edge * exp2(-across * across * 24.25377);
        float level = saturate(envelope + field.warp * 0.28119);
        float steps = 8.31918;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33880;
        ore += (level - bench) * 2.35182;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.98758, -0.15709);
        float2 offset = local - float2(-0.45663, 0.03517);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42604;
        float edge = 1.0 - smoothstep(0.18019, 0.86169, abs(along));
        float envelope = edge * exp2(-across * across * 22.05334);
        float level = saturate(envelope + field.warp * 0.31042);
        float steps = 7.29119;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.25393;
        ore += (level - bench) * 1.25030;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88571, 0.20833, 0.41486);
    float alignment = dot(p, center);
    if (alignment <= 0.76346) return;
    float weight = smoothstep(0.76346, 0.98, alignment);
    const float3 east = float3(-0.42417, 0.00000, -0.90558);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.51804, -0.85536);
        float2 offset = local - float2(0.39889, 0.10032);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13398;
        float edge = 1.0 - smoothstep(0.21228, 0.73395, abs(along));
        float envelope = edge * exp2(-across * across * 24.63994);
        float seam = edge * exp2(-abs(across) * 42.81707);
        float slip = tanh(across * 16.90451) * envelope;
        rock += slip * 0.12305 - seam * 0.13200;
        ore += seam * 0.27939;
        thermal += seam * 0.69827;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.43394, 0.90094);
        float2 offset = local - float2(0.23927, -0.31311);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24315;
        float edge = 1.0 - smoothstep(0.19167, 0.99164, abs(along));
        float envelope = edge * exp2(-across * across * 26.98180);
        float seam = edge * exp2(-abs(across) * 23.28306);
        float slip = tanh(across * 13.32861) * envelope;
        rock += slip * 0.17329 - seam * 0.20662;
        ore += seam * 0.25238;
        thermal += seam * 0.50463;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.80209, -0.59720);
        float2 offset = local - float2(-0.24755, -0.28465);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41812;
        float edge = 1.0 - smoothstep(0.17953, 0.96861, abs(along));
        float envelope = edge * exp2(-across * across * 16.69408);
        float seam = edge * exp2(-abs(across) * 33.30513);
        float slip = tanh(across * 17.22012) * envelope;
        rock += slip * 0.11233 - seam * 0.18972;
        ore += seam * 0.35000;
        thermal += seam * 0.56909;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.52389, 0.12500, -0.84256);
    float alignment = dot(p, center);
    if (alignment <= 0.85966) return;
    float weight = smoothstep(0.85966, 0.98, alignment);
    const float3 east = float3(0.84922, 0.00000, 0.52804);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.85208, 0.52342);
        float2 offset = local - float2(-0.00668, 0.04325);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16298;
        float edge = 1.0 - smoothstep(0.24925, 0.63980, abs(along));
        float envelope = edge * exp2(-across * across * 20.38687);
        float bend = sin(along * 5.39121 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.03384);
        rock += spine * 0.33715;
        ore += spine * 0.15189;
        thermal += spine * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.99981, -0.01964);
        float2 offset = local - float2(-0.40444, -0.23393);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57223;
        float radius = length(float2(along * 1.24664, across)) * 1.61264;
        float rim = exp2(-abs(radius - 0.56163) * 29.09954);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09997 - core * 0.19935;
        ore += rim * 0.25005 + core * field.grain * 0.08;
        thermal -= core * 0.12254;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.86244, 0.50616);
        float2 offset = local - float2(0.40379, 0.29205);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42696;
        float edge = 1.0 - smoothstep(0.24720, 0.93981, abs(along));
        float envelope = edge * exp2(-across * across * 22.23832);
        float seam = edge * exp2(-abs(across) * 24.57148);
        float slip = tanh(across * 20.39901) * envelope;
        rock += slip * 0.06881 - seam * 0.19096;
        ore += seam * 0.47532;
        thermal += seam * 0.61374;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.34083, 0.04167, 0.93920);
    float alignment = dot(p, center);
    if (alignment <= 0.80940) return;
    float weight = smoothstep(0.80940, 0.98, alignment);
    const float3 east = float3(-0.94002, 0.00000, 0.34113);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.95753, -0.28832);
        float2 offset = local - float2(-0.15834, -0.42747);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60273;
        float edge = 1.0 - smoothstep(0.20833, 1.01872, abs(along));
        float envelope = edge * exp2(-across * across * 16.00020);
        float bend = sin(along * 6.27875 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.12869);
        rock += spine * 0.31514;
        ore += spine * 0.18251;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.35200, -0.93600);
        float2 offset = local - float2(-0.26757, 0.13427);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43843;
        float edge = 1.0 - smoothstep(0.15592, 0.73742, abs(along));
        float envelope = edge * exp2(-across * across * 16.93069);
        float level = saturate(envelope + field.warp * 0.32051);
        float steps = 8.21688;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21213;
        ore += (level - bench) * 1.11664;
        thermal -= bench * 0.04;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.75850, -0.65167);
        float2 offset = local - float2(-0.47338, -0.20719);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08689;
        float edge = 1.0 - smoothstep(0.17210, 0.73365, abs(along));
        float envelope = edge * exp2(-across * across * 7.69724);
        float seam = edge * exp2(-abs(across) * 20.33025);
        float slip = tanh(across * 20.73087) * envelope;
        rock += slip * 0.18664 - seam * 0.20670;
        ore += seam * 0.34445;
        thermal += seam * 0.64236;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.84142, -0.04167, -0.53877);
    float alignment = dot(p, center);
    if (alignment <= 0.79258) return;
    float weight = smoothstep(0.79258, 0.98, alignment);
    const float3 east = float3(0.53924, 0.00000, -0.84215);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.84429, 0.53588);
        float2 offset = local - float2(-0.05576, 0.23775);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61404;
        float edge = 1.0 - smoothstep(0.16359, 0.69705, abs(along));
        float envelope = edge * exp2(-across * across * 20.39825);
        float level = saturate(envelope + field.warp * 0.22025);
        float steps = 4.62194;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31822;
        ore += (level - bench) * 1.07059;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.34675, 0.93796);
        float2 offset = local - float2(0.03108, -0.17995);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20892;
        float edge = 1.0 - smoothstep(0.18504, 0.67454, abs(along));
        float envelope = edge * exp2(-across * across * 10.25070);
        float level = saturate(envelope + field.warp * 0.24725);
        float steps = 4.35090;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23499;
        ore += (level - bench) * 1.72580;
        thermal -= bench * 0.04;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.30481, -0.95241);
        float2 offset = local - float2(0.38959, -0.13889);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23996;
        float edge = 1.0 - smoothstep(0.19140, 0.93260, abs(along));
        float envelope = edge * exp2(-across * across * 14.74872);
        float bend = sin(along * 5.45977 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.53768);
        rock += spine * 0.27816;
        ore += spine * 0.14457;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.98528, -0.12500, -0.11657);
    float alignment = dot(p, center);
    if (alignment <= 0.77396) return;
    float weight = smoothstep(0.77396, 0.98, alignment);
    const float3 east = float3(0.11749, 0.00000, 0.99307);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.16587, 0.98615);
        float2 offset = local - float2(-0.31394, -0.11282);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48654;
        float edge = 1.0 - smoothstep(0.19367, 0.72245, abs(along));
        float envelope = edge * exp2(-across * across * 13.53218);
        float bend = sin(along * 5.00342 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.35123);
        rock += spine * 0.30668;
        ore += spine * 0.15841;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.96493, -0.26250);
        float2 offset = local - float2(0.00464, 0.44247);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54882;
        float edge = 1.0 - smoothstep(0.12734, 0.80170, abs(along));
        float envelope = edge * exp2(-across * across * 25.94927);
        float level = saturate(envelope + field.warp * 0.32312);
        float steps = 7.87284;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27513;
        ore += (level - bench) * 1.89415;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.50827, -0.20833, 0.83562);
    float alignment = dot(p, center);
    if (alignment <= 0.80407) return;
    float weight = smoothstep(0.80407, 0.98, alignment);
    const float3 east = float3(-0.85437, 0.00000, -0.51967);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.99928, -0.03801);
        float2 offset = local - float2(0.36007, 0.13956);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58325;
        float edge = 1.0 - smoothstep(0.17332, 0.93826, abs(along));
        float envelope = edge * exp2(-across * across * 28.03815);
        float level = saturate(envelope + field.warp * 0.26498);
        float steps = 6.36752;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33377;
        ore += (level - bench) * 0.97074;
        thermal -= bench * 0.04;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.77157, 0.63614);
        float2 offset = local - float2(-0.45768, 0.22763);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12909;
        float edge = 1.0 - smoothstep(0.23905, 0.63366, abs(along));
        float envelope = edge * exp2(-across * across * 11.03788);
        float seam = edge * exp2(-abs(across) * 21.65431);
        float slip = tanh(across * 11.46818) * envelope;
        rock += slip * 0.08824 - seam * 0.14293;
        ore += seam * 0.33389;
        thermal += seam * 0.37222;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.13980, -0.29167, -0.94625);
    float alignment = dot(p, center);
    if (alignment <= 0.84472) return;
    float weight = smoothstep(0.84472, 0.98, alignment);
    const float3 east = float3(0.98926, 0.00000, -0.14615);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.68208, -0.73127);
        float2 offset = local - float2(-0.22677, 0.42343);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19740;
        float edge = 1.0 - smoothstep(0.27439, 0.63197, abs(along));
        float envelope = edge * exp2(-across * across * 24.17856);
        float bend = sin(along * 7.38500 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.01809);
        rock += spine * 0.30365;
        ore += spine * 0.14389;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.77071, 0.63718);
        float2 offset = local - float2(-0.23477, -0.28870);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40835;
        float edge = 1.0 - smoothstep(0.18209, 0.97961, abs(along));
        float envelope = edge * exp2(-across * across * 25.53670);
        float seam = edge * exp2(-abs(across) * 22.34623);
        float slip = tanh(across * 8.82668) * envelope;
        rock += slip * 0.07916 - seam * 0.08678;
        ore += seam * 0.30960;
        thermal += seam * 0.69905;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.69039, -0.37500, 0.61866);
    float alignment = dot(p, center);
    if (alignment <= 0.79236) return;
    float weight = smoothstep(0.79236, 0.98, alignment);
    const float3 east = float3(-0.66736, 0.00000, 0.74474);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.54167, -0.84059);
        float2 offset = local - float2(-0.09945, 0.01362);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64156;
        float edge = 1.0 - smoothstep(0.23324, 1.04689, abs(along));
        float envelope = edge * exp2(-across * across * 26.96172);
        float seam = edge * exp2(-abs(across) * 51.99408);
        float slip = tanh(across * 8.02200) * envelope;
        rock += slip * 0.07202 - seam * 0.12781;
        ore += seam * 0.28789;
        thermal += seam * 0.54031;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.91603, -0.40111);
        float2 offset = local - float2(-0.25313, -0.21826);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13895;
        float edge = 1.0 - smoothstep(0.13261, 0.67253, abs(along));
        float envelope = edge * exp2(-across * across * 7.26565);
        float level = saturate(envelope + field.warp * 0.13585);
        float steps = 6.51017;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20654;
        ore += (level - bench) * 1.87218;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.99908, -0.04280);
        float2 offset = local - float2(-0.33864, 0.32551);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26228;
        float edge = 1.0 - smoothstep(0.27961, 0.91365, abs(along));
        float envelope = edge * exp2(-across * across * 26.24934);
        float level = saturate(envelope + field.warp * 0.23610);
        float steps = 5.02510;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29649;
        ore += (level - bench) * 0.94113;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88555, -0.45833, -0.07574);
    float alignment = dot(p, center);
    if (alignment <= 0.87695) return;
    float weight = smoothstep(0.87695, 0.98, alignment);
    const float3 east = float3(0.08522, 0.00000, -0.99636);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.72978, -0.68368);
        float2 offset = local - float2(-0.22186, 0.19451);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51421;
        float edge = 1.0 - smoothstep(0.19012, 0.90575, abs(along));
        float envelope = edge * exp2(-across * across * 22.67939);
        float seam = edge * exp2(-abs(across) * 54.88564);
        float slip = tanh(across * 11.64213) * envelope;
        rock += slip * 0.17628 - seam * 0.20430;
        ore += seam * 0.27956;
        thermal += seam * 0.26576;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.98074, 0.19534);
        float2 offset = local - float2(0.27305, -0.32928);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36317;
        float radius = length(float2(along * 1.27114, across)) * 2.89321;
        float rim = exp2(-abs(radius - 0.63361) * 26.05068);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15214 - core * 0.25233;
        ore += rim * 0.26908 + core * field.grain * 0.08;
        thermal -= core * 0.09886;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.61491, -0.54167, -0.57313);
    float alignment = dot(p, center);
    if (alignment <= 0.78147) return;
    float weight = smoothstep(0.78147, 0.98, alignment);
    const float3 east = float3(0.68182, 0.00000, 0.73152);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.17500, -0.98457);
        float2 offset = local - float2(-0.47798, 0.15645);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53074;
        float edge = 1.0 - smoothstep(0.12498, 1.01875, abs(along));
        float envelope = edge * exp2(-across * across * 22.62266);
        float bend = sin(along * 5.75433 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.91117);
        rock += spine * 0.17025;
        ore += spine * 0.22484;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.95181, -0.30669);
        float2 offset = local - float2(0.14690, -0.11209);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35184;
        float edge = 1.0 - smoothstep(0.25179, 0.78263, abs(along));
        float envelope = edge * exp2(-across * across * 22.06036);
        float level = saturate(envelope + field.warp * 0.17562);
        float steps = 6.15542;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33338;
        ore += (level - bench) * 1.60438;
        thermal -= bench * 0.04;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.79410, 0.60779);
        float2 offset = local - float2(0.13465, -0.47762);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28900;
        float edge = 1.0 - smoothstep(0.23144, 0.72033, abs(along));
        float envelope = edge * exp2(-across * across * 11.01432);
        float seam = edge * exp2(-abs(across) * 24.08225);
        float slip = tanh(across * 20.38319) * envelope;
        rock += slip * 0.05538 - seam * 0.14865;
        ore += seam * 0.35362;
        thermal += seam * 0.59454;
    }
    // Fault episode 4
    {
        float2 axis = float2(0.92961, 0.36855);
        float2 offset = local - float2(0.39213, 0.06210);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60432;
        float edge = 1.0 - smoothstep(0.25973, 0.96110, abs(along));
        float envelope = edge * exp2(-across * across * 13.23891);
        float seam = edge * exp2(-abs(across) * 24.97227);
        float slip = tanh(across * 17.36402) * envelope;
        rock += slip * 0.06540 - seam * 0.22856;
        ore += seam * 0.48166;
        thermal += seam * 0.35630;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.00638, -0.62500, 0.78060);
    float alignment = dot(p, center);
    if (alignment <= 0.82482) return;
    float weight = smoothstep(0.82482, 0.98, alignment);
    const float3 east = float3(-0.99997, 0.00000, 0.00818);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.27388, 0.96176);
        float2 offset = local - float2(0.29855, -0.39881);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20027;
        float edge = 1.0 - smoothstep(0.15079, 0.72258, abs(along));
        float envelope = edge * exp2(-across * across * 11.43069);
        float bend = sin(along * 3.40713 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.58439);
        rock += spine * 0.36694;
        ore += spine * 0.15028;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.99771, -0.06757);
        float2 offset = local - float2(-0.17775, 0.18652);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10162;
        float edge = 1.0 - smoothstep(0.13903, 0.63428, abs(along));
        float envelope = edge * exp2(-across * across * 21.99958);
        float seam = edge * exp2(-abs(across) * 38.42900);
        float slip = tanh(across * 20.15381) * envelope;
        rock += slip * 0.14242 - seam * 0.19449;
        ore += seam * 0.24047;
        thermal += seam * 0.46283;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.43631, -0.70833, -0.55489);
    float alignment = dot(p, center);
    if (alignment <= 0.79693) return;
    float weight = smoothstep(0.79693, 0.98, alignment);
    const float3 east = float3(0.78610, 0.00000, -0.61810);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.43598, 0.89995);
        float2 offset = local - float2(0.11758, -0.25264);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41287;
        float edge = 1.0 - smoothstep(0.26955, 0.87941, abs(along));
        float envelope = edge * exp2(-across * across * 11.85921);
        float seam = edge * exp2(-abs(across) * 34.04968);
        float slip = tanh(across * 8.23156) * envelope;
        rock += slip * 0.09892 - seam * 0.21411;
        ore += seam * 0.49040;
        thermal += seam * 0.67930;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.45098, 0.89253);
        float2 offset = local - float2(0.02501, -0.27461);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56436;
        float edge = 1.0 - smoothstep(0.23916, 0.70328, abs(along));
        float envelope = edge * exp2(-across * across * 19.97534);
        float bend = sin(along * 6.43914 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.62584);
        rock += spine * 0.14351;
        ore += spine * 0.14927;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.76849, 0.63986);
        float2 offset = local - float2(0.19532, 0.26338);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33663;
        float edge = 1.0 - smoothstep(0.24874, 0.86365, abs(along));
        float envelope = edge * exp2(-across * across * 11.56057);
        float level = saturate(envelope + field.warp * 0.28316);
        float steps = 8.26392;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27055;
        ore += (level - bench) * 2.30972;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.59086, -0.79167, 0.15541);
    float alignment = dot(p, center);
    if (alignment <= 0.82263) return;
    float weight = smoothstep(0.82263, 0.98, alignment);
    const float3 east = float3(-0.25438, 0.00000, 0.96710);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.64386, -0.76514);
        float2 offset = local - float2(-0.11683, 0.21749);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27850;
        float edge = 1.0 - smoothstep(0.18226, 1.00778, abs(along));
        float envelope = edge * exp2(-across * across * 21.46455);
        float seam = edge * exp2(-abs(across) * 40.04732);
        float slip = tanh(across * 19.91685) * envelope;
        rock += slip * 0.09758 - seam * 0.10633;
        ore += seam * 0.43885;
        thermal += seam * 0.28847;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.80893, 0.58791);
        float2 offset = local - float2(-0.20457, 0.01089);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13916;
        float edge = 1.0 - smoothstep(0.27659, 0.78357, abs(along));
        float envelope = edge * exp2(-across * across * 8.68914);
        float seam = edge * exp2(-abs(across) * 37.44055);
        float slip = tanh(across * 10.97695) * envelope;
        rock += slip * 0.15769 - seam * 0.22853;
        ore += seam * 0.52235;
        thermal += seam * 0.44904;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.82337, 0.56751);
        float2 offset = local - float2(-0.06149, 0.19632);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30610;
        float radius = length(float2(along * 1.13662, across)) * 3.89495;
        float rim = exp2(-abs(radius - 0.79790) * 27.45880);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14418 - core * 0.12022;
        ore += rim * 0.24962 + core * field.grain * 0.08;
        thermal -= core * 0.05872;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.41387, -0.87500, 0.25118);
    float alignment = dot(p, center);
    if (alignment <= 0.85696) return;
    float weight = smoothstep(0.85696, 0.98, alignment);
    const float3 east = float3(-0.51883, 0.00000, -0.85488);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.56693, -0.82376);
        float2 offset = local - float2(0.17654, 0.06028);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20604;
        float edge = 1.0 - smoothstep(0.13023, 0.87898, abs(along));
        float envelope = edge * exp2(-across * across * 19.03198);
        float seam = edge * exp2(-abs(across) * 57.79361);
        float slip = tanh(across * 10.26984) * envelope;
        rock += slip * 0.14419 - seam * 0.09932;
        ore += seam * 0.51630;
        thermal += seam * 0.65008;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.05666, 0.99839);
        float2 offset = local - float2(-0.16356, -0.31301);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32692;
        float edge = 1.0 - smoothstep(0.13609, 0.63032, abs(along));
        float envelope = edge * exp2(-across * across * 19.83847);
        float level = saturate(envelope + field.warp * 0.18758);
        float steps = 4.72588;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.26552;
        ore += (level - bench) * 1.35886;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.00521, -0.99999);
        float2 offset = local - float2(-0.27734, 0.25417);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25185;
        float edge = 1.0 - smoothstep(0.17259, 0.72220, abs(along));
        float envelope = edge * exp2(-across * across * 25.47743);
        float level = saturate(envelope + field.warp * 0.19812);
        float steps = 7.95886;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31006;
        ore += (level - bench) * 2.29546;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.77817, -0.62806);
        float2 offset = local - float2(0.24966, 0.17600);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24213;
        float edge = 1.0 - smoothstep(0.15458, 0.75226, abs(along));
        float envelope = edge * exp2(-across * across * 27.20910);
        float level = saturate(envelope + field.warp * 0.22241);
        float steps = 5.82430;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31802;
        ore += (level - bench) * 1.94259;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06708, -0.95833, -0.27766);
    float alignment = dot(p, center);
    if (alignment <= 0.87780) return;
    float weight = smoothstep(0.87780, 0.98, alignment);
    const float3 east = float3(0.97203, 0.00000, 0.23485);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.63193, -0.77503);
        float2 offset = local - float2(-0.36562, -0.01089);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25531;
        float edge = 1.0 - smoothstep(0.25120, 0.99800, abs(along));
        float envelope = edge * exp2(-across * across * 9.27792);
        float level = saturate(envelope + field.warp * 0.15947);
        float steps = 8.05748;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.20269;
        ore += (level - bench) * 1.85128;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.80220, -0.59706);
        float2 offset = local - float2(0.26545, 0.30062);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36218;
        float edge = 1.0 - smoothstep(0.28505, 1.04162, abs(along));
        float envelope = edge * exp2(-across * across * 27.27167);
        float level = saturate(envelope + field.warp * 0.21622);
        float steps = 4.13846;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32112;
        ore += (level - bench) * 2.09461;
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
    Field field = sampleField(p, 8.05719);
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
