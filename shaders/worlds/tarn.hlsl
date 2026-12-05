// Tarn | Pelagic geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28472, 0.95833, -0.02306);
    float alignment = dot(p, center);
    if (alignment <= 0.82391) return;
    float weight = smoothstep(0.82391, 0.98, alignment);
    const float3 east = float3(0.08073, 0.00000, 0.99674);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.95554, -0.29487);
        float2 offset = local - float2(0.25261, 0.42937);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61794;
        float radius = length(float2(along * 0.99819, across)) * 1.66338;
        float rim = exp2(-abs(radius - 0.73540) * 16.22934);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.69327);
        rock += cone * 0.32582 - core * core * 0.23062;
        ore -= cone * 0.20015;
        thermal += core * core * 0.77349 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.02470, 0.99969);
        float2 offset = local - float2(-0.12192, 0.10317);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59698;
        float radius = length(float2(along * 0.95627, across)) * 3.95275;
        float rim = exp2(-abs(radius - 0.57750) * 23.77018);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.22335);
        rock += cone * 0.37754 - core * core * 0.36323;
        ore -= cone * 0.33701;
        thermal += core * core * 0.51460 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39135, 0.87500, 0.28500);
    float alignment = dot(p, center);
    if (alignment <= 0.85279) return;
    float weight = smoothstep(0.85279, 0.98, alignment);
    const float3 east = float3(-0.58869, 0.00000, -0.80836);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.95781, -0.28741);
        float2 offset = local - float2(0.29369, -0.47513);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20731;
        float edge = 1.0 - smoothstep(0.19219, 0.84672, abs(along));
        float envelope = edge * exp2(-across * across * 17.48991);
        float bend = sin(along * 6.26021 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.71622);
        rock += spine * 0.28027;
        ore += spine * 0.20601;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.55428, 0.83233);
        float2 offset = local - float2(0.35504, -0.33096);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41610;
        float edge = 1.0 - smoothstep(0.20495, 0.84223, abs(along));
        float envelope = edge * exp2(-across * across * 23.41949);
        float level = saturate(envelope + field.warp * 0.21208);
        float steps = 8.58684;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29622;
        ore += (level - bench) * 0.91492;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06650, 0.79167, -0.60732);
    float alignment = dot(p, center);
    if (alignment <= 0.84788) return;
    float weight = smoothstep(0.84788, 0.98, alignment);
    const float3 east = float3(0.99406, 0.00000, 0.10884);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.40727, 0.91331);
        float2 offset = local - float2(0.30385, -0.33100);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26513;
        float edge = 1.0 - smoothstep(0.23667, 0.69025, abs(along));
        float envelope = edge * exp2(-across * across * 18.71098);
        float shoal = smoothstep(0.20452, 0.82548, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.11699;
        ore += shore * 0.50791;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.27506, 0.96143);
        float2 offset = local - float2(0.13731, -0.34870);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46720;
        float edge = 1.0 - smoothstep(0.16164, 0.69451, abs(along));
        float envelope = edge * exp2(-across * across * 15.19731);
        float bend = sin(along * 5.60427 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.64796);
        rock += spine * 0.32316;
        ore += spine * 0.16103;
        thermal += spine * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.84188, 0.53966);
        float2 offset = local - float2(-0.42397, -0.34068);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28210;
        float radius = length(float2(along * 1.14017, across)) * 2.05704;
        float rim = exp2(-abs(radius - 0.82061) * 23.36827);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.69219);
        rock += cone * 0.34805 - core * core * 0.32942;
        ore -= cone * 0.12342;
        thermal += core * core * 0.44882 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.38758, 0.70833, 0.58996);
    float alignment = dot(p, center);
    if (alignment <= 0.81960) return;
    float weight = smoothstep(0.81960, 0.98, alignment);
    const float3 east = float3(-0.83578, 0.00000, 0.54907);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.44653, -0.89477);
        float2 offset = local - float2(0.22298, 0.22402);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58424;
        float edge = 1.0 - smoothstep(0.22217, 0.96689, abs(along));
        float envelope = edge * exp2(-across * across * 17.04689);
        float shoal = smoothstep(0.24006, 0.65537, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.23104;
        ore += shore * 0.41647;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.16693, 0.98597);
        float2 offset = local - float2(0.28602, 0.02001);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47577;
        float edge = 1.0 - smoothstep(0.18583, 0.86340, abs(along));
        float envelope = edge * exp2(-across * across * 14.85241);
        float bend = sin(along * 4.48487 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.93990);
        rock += spine * 0.31810;
        ore += spine * 0.19396;
        thermal += spine * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.99102, 0.13371);
        float2 offset = local - float2(-0.20023, -0.47053);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15799;
        float edge = 1.0 - smoothstep(0.21321, 0.78148, abs(along));
        float envelope = edge * exp2(-across * across * 25.80748);
        float shoal = smoothstep(0.33284, 0.82174, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08229;
        ore += shore * 0.50735;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.76199, 0.62500, -0.16953);
    float alignment = dot(p, center);
    if (alignment <= 0.77625) return;
    float weight = smoothstep(0.77625, 0.98, alignment);
    const float3 east = float3(0.21717, 0.00000, -0.97613);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.00129, -1.00000);
        float2 offset = local - float2(-0.44327, 0.28778);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61254;
        float edge = 1.0 - smoothstep(0.14840, 0.64377, abs(along));
        float envelope = edge * exp2(-across * across * 9.38249);
        float shoal = smoothstep(0.24243, 0.80901, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21270;
        ore += shore * 0.51065;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.42519, 0.90510);
        float2 offset = local - float2(-0.45627, 0.43928);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30391;
        float edge = 1.0 - smoothstep(0.27747, 0.98712, abs(along));
        float envelope = edge * exp2(-across * across * 27.42220);
        float bend = sin(along * 5.98057 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.61371);
        rock += spine * 0.22819;
        ore += spine * 0.16799;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(-0.97372, -0.22775);
        float2 offset = local - float2(-0.38906, 0.06382);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63001;
        float edge = 1.0 - smoothstep(0.28898, 0.95878, abs(along));
        float envelope = edge * exp2(-across * across * 17.60230);
        float level = saturate(envelope + field.warp * 0.15490);
        float steps = 7.55380;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19472;
        ore += (level - bench) * 1.05882;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.65235, 0.54167, -0.53013);
    float alignment = dot(p, center);
    if (alignment <= 0.78682) return;
    float weight = smoothstep(0.78682, 0.98, alignment);
    const float3 east = float3(0.63067, 0.00000, 0.77605);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.99191, 0.12693);
        float2 offset = local - float2(0.41754, 0.25556);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22127;
        float edge = 1.0 - smoothstep(0.17615, 0.88404, abs(along));
        float envelope = edge * exp2(-across * across * 23.83327);
        float shoal = smoothstep(0.21276, 0.89455, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21501;
        ore += shore * 0.44821;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.98786, 0.15535);
        float2 offset = local - float2(0.15286, 0.00070);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38062;
        float edge = 1.0 - smoothstep(0.16060, 0.73984, abs(along));
        float envelope = edge * exp2(-across * across * 7.18525);
        float bend = sin(along * 4.29203 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.48261);
        rock += spine * 0.35524;
        ore += spine * 0.17539;
        thermal += spine * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.96558, 0.26009);
        float2 offset = local - float2(-0.32151, -0.40534);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35167;
        float edge = 1.0 - smoothstep(0.19269, 0.74630, abs(along));
        float envelope = edge * exp2(-across * across * 14.89929);
        float shoal = smoothstep(0.18672, 0.72824, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12759;
        ore += shore * 0.47267;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.55530, -0.83165);
        float2 offset = local - float2(0.39100, 0.25077);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14206;
        float edge = 1.0 - smoothstep(0.28779, 0.79961, abs(along));
        float envelope = edge * exp2(-across * across * 19.71328);
        float shoal = smoothstep(0.19023, 0.85346, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17138;
        ore += shore * 0.60707;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.18236, 0.45833, 0.86987);
    float alignment = dot(p, center);
    if (alignment <= 0.86398) return;
    float weight = smoothstep(0.86398, 0.98, alignment);
    const float3 east = float3(-0.97872, 0.00000, -0.20519);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.55923, 0.82901);
        float2 offset = local - float2(0.21341, 0.11870);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62560;
        float radius = length(float2(along * 1.18499, across)) * 3.20867;
        float rim = exp2(-abs(radius - 0.63598) * 27.20560);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.42891);
        rock += cone * 0.47197 - core * core * 0.22126;
        ore -= cone * 0.17825;
        thermal += core * core * 0.57878 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.96640, 0.25704);
        float2 offset = local - float2(0.10719, 0.23308);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58074;
        float radius = length(float2(along * 1.04426, across)) * 2.58883;
        float rim = exp2(-abs(radius - 0.79819) * 19.29810);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.14455);
        rock += cone * 0.28410 - core * core * 0.39815;
        ore -= cone * 0.33387;
        thermal += core * core * 0.82403 + rim * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.95902, 0.28333);
        float2 offset = local - float2(-0.11029, 0.36989);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64968;
        float edge = 1.0 - smoothstep(0.25426, 0.95141, abs(along));
        float envelope = edge * exp2(-across * across * 25.93775);
        float bend = sin(along * 3.12710 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.94510);
        rock += spine * 0.14598;
        ore += spine * 0.27563;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.32375, 0.37500, -0.86866);
    float alignment = dot(p, center);
    if (alignment <= 0.80088) return;
    float weight = smoothstep(0.80088, 0.98, alignment);
    const float3 east = float3(0.93704, 0.00000, -0.34923);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.81699, -0.57665);
        float2 offset = local - float2(-0.00721, -0.38853);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32975;
        float edge = 1.0 - smoothstep(0.21743, 0.90963, abs(along));
        float envelope = edge * exp2(-across * across * 23.60869);
        float level = saturate(envelope + field.warp * 0.23718);
        float steps = 8.80710;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32324;
        ore += (level - bench) * 1.58741;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.99121, 0.13230);
        float2 offset = local - float2(-0.36614, 0.04674);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21947;
        float edge = 1.0 - smoothstep(0.17904, 0.71994, abs(along));
        float envelope = edge * exp2(-across * across * 19.86027);
        float bend = sin(along * 6.94571 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.68460);
        rock += spine * 0.14817;
        ore += spine * 0.28262;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.90635, 0.29167, 0.30571);
    float alignment = dot(p, center);
    if (alignment <= 0.80352) return;
    float weight = smoothstep(0.80352, 0.98, alignment);
    const float3 east = float3(-0.31961, 0.00000, 0.94755);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.98976, 0.14274);
        float2 offset = local - float2(-0.13291, 0.09853);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55132;
        float edge = 1.0 - smoothstep(0.14176, 0.91632, abs(along));
        float envelope = edge * exp2(-across * across * 23.97801);
        float level = saturate(envelope + field.warp * 0.35313);
        float steps = 5.35606;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24536;
        ore += (level - bench) * 1.16531;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.00803, -0.99997);
        float2 offset = local - float2(-0.26842, -0.28687);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41350;
        float edge = 1.0 - smoothstep(0.17166, 0.91992, abs(along));
        float envelope = edge * exp2(-across * across * 19.14157);
        float shoal = smoothstep(0.23322, 0.86557, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.09469;
        ore += shore * 0.62382;
        thermal -= shoal * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.32479, 0.94578);
        float2 offset = local - float2(0.39577, -0.43839);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.08738;
        float edge = 1.0 - smoothstep(0.24895, 0.81823, abs(along));
        float envelope = edge * exp2(-across * across * 17.41164);
        float bend = sin(along * 4.56870 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.16037);
        rock += spine * 0.29847;
        ore += spine * 0.27780;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.86203, 0.20833, 0.46206);
    float alignment = dot(p, center);
    if (alignment <= 0.82105) return;
    float weight = smoothstep(0.82105, 0.98, alignment);
    const float3 east = float3(-0.47243, 0.00000, -0.88137);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.44312, -0.89646);
        float2 offset = local - float2(0.02325, 0.26376);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39304;
        float edge = 1.0 - smoothstep(0.28671, 0.80699, abs(along));
        float envelope = edge * exp2(-across * across * 14.88020);
        float bend = sin(along * 5.61874 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.48339);
        rock += spine * 0.26173;
        ore += spine * 0.22868;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.99953, -0.03067);
        float2 offset = local - float2(-0.28731, -0.04122);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52656;
        float edge = 1.0 - smoothstep(0.12096, 0.99311, abs(along));
        float envelope = edge * exp2(-across * across * 18.51933);
        float bend = sin(along * 4.29875 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.98048);
        rock += spine * 0.29905;
        ore += spine * 0.15335;
        thermal += spine * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.35577, -0.93457);
        float2 offset = local - float2(0.32506, 0.02009);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42676;
        float edge = 1.0 - smoothstep(0.24873, 0.89798, abs(along));
        float envelope = edge * exp2(-across * across * 17.24517);
        float bend = sin(along * 6.24755 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.18141);
        rock += spine * 0.20278;
        ore += spine * 0.18254;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.47395, 0.12500, -0.87163);
    float alignment = dot(p, center);
    if (alignment <= 0.77998) return;
    float weight = smoothstep(0.77998, 0.98, alignment);
    const float3 east = float3(0.87853, 0.00000, 0.47770);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.06387, 0.99796);
        float2 offset = local - float2(-0.07550, -0.29266);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56050;
        float radius = length(float2(along * 1.08714, across)) * 2.90359;
        float rim = exp2(-abs(radius - 0.91286) * 10.89074);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.65441);
        rock += cone * 0.42882 - core * core * 0.30428;
        ore -= cone * 0.27592;
        thermal += core * core * 0.57732 + rim * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.52059, 0.85381);
        float2 offset = local - float2(0.17550, -0.08658);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11815;
        float edge = 1.0 - smoothstep(0.25487, 0.86867, abs(along));
        float envelope = edge * exp2(-across * across * 28.20932);
        float level = saturate(envelope + field.warp * 0.25287);
        float steps = 5.77278;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.22849;
        ore += (level - bench) * 1.78766;
        thermal -= bench * 0.04;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.99729, 0.07356);
        float2 offset = local - float2(0.03039, -0.18900);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63854;
        float edge = 1.0 - smoothstep(0.14815, 0.76909, abs(along));
        float envelope = edge * exp2(-across * across * 9.35252);
        float shoal = smoothstep(0.18634, 0.85058, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.10443;
        ore += shore * 0.69755;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.27971, 0.04167, 0.95918);
    float alignment = dot(p, center);
    if (alignment <= 0.84044) return;
    float weight = smoothstep(0.84044, 0.98, alignment);
    const float3 east = float3(-0.96001, 0.00000, 0.27996);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.70369, 0.71051);
        float2 offset = local - float2(-0.23782, -0.01908);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35917;
        float edge = 1.0 - smoothstep(0.16513, 0.66415, abs(along));
        float envelope = edge * exp2(-across * across * 15.46465);
        float level = saturate(envelope + field.warp * 0.17422);
        float steps = 5.89707;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24195;
        ore += (level - bench) * 1.74027;
        thermal -= bench * 0.04;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.86598, 0.50007);
        float2 offset = local - float2(0.22658, 0.03182);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10789;
        float edge = 1.0 - smoothstep(0.16140, 0.86646, abs(along));
        float envelope = edge * exp2(-across * across * 9.59166);
        float level = saturate(envelope + field.warp * 0.19726);
        float steps = 5.64963;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.27432;
        ore += (level - bench) * 2.13418;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.92229, -0.38650);
        float2 offset = local - float2(0.36902, 0.02714);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57864;
        float edge = 1.0 - smoothstep(0.27395, 1.00472, abs(along));
        float envelope = edge * exp2(-across * across * 26.79106);
        float level = saturate(envelope + field.warp * 0.34942);
        float steps = 5.37254;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17585;
        ore += (level - bench) * 1.92474;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.87673, -0.04167, -0.47918);
    float alignment = dot(p, center);
    if (alignment <= 0.82755) return;
    float weight = smoothstep(0.82755, 0.98, alignment);
    const float3 east = float3(0.47960, 0.00000, -0.87749);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.08992, 0.99595);
        float2 offset = local - float2(0.26903, 0.41661);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16375;
        float edge = 1.0 - smoothstep(0.27925, 0.85295, abs(along));
        float envelope = edge * exp2(-across * across * 26.61196);
        float bend = sin(along * 4.39281 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.90558);
        rock += spine * 0.28422;
        ore += spine * 0.21717;
        thermal += spine * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.62404, -0.78139);
        float2 offset = local - float2(0.03277, -0.34544);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17815;
        float radius = length(float2(along * 0.94267, across)) * 3.88540;
        float rim = exp2(-abs(radius - 0.88101) * 20.01223);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.72728);
        rock += cone * 0.51090 - core * core * 0.39771;
        ore -= cone * 0.15454;
        thermal += core * core * 0.47607 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.69300, 0.72094);
        float2 offset = local - float2(0.26067, 0.47915);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64830;
        float radius = length(float2(along * 0.96074, across)) * 3.60905;
        float rim = exp2(-abs(radius - 0.89879) * 15.10629);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.09296);
        rock += cone * 0.47050 - core * core * 0.21020;
        ore -= cone * 0.34728;
        thermal += core * core * 0.43258 + rim * 0.08;
    }
    // Fold episode 4
    {
        float2 axis = float2(-0.95784, 0.28730);
        float2 offset = local - float2(0.27962, 0.10978);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55849;
        float edge = 1.0 - smoothstep(0.17208, 0.87223, abs(along));
        float envelope = edge * exp2(-across * across * 21.04582);
        float bend = sin(along * 4.79299 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.13505);
        rock += spine * 0.25759;
        ore += spine * 0.22701;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.97183, -0.12500, -0.19982);
    float alignment = dot(p, center);
    if (alignment <= 0.86085) return;
    float weight = smoothstep(0.86085, 0.98, alignment);
    const float3 east = float3(0.20140, 0.00000, 0.97951);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.98621, 0.16549);
        float2 offset = local - float2(0.21479, 0.07481);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19802;
        float radius = length(float2(along * 0.89135, across)) * 1.68847;
        float rim = exp2(-abs(radius - 0.61588) * 22.18431);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.62386);
        rock += cone * 0.29361 - core * core * 0.25700;
        ore -= cone * 0.32744;
        thermal += core * core * 0.72084 + rim * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.97471, 0.22346);
        float2 offset = local - float2(0.15171, 0.00351);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12066;
        float edge = 1.0 - smoothstep(0.12142, 0.97330, abs(along));
        float envelope = edge * exp2(-across * across * 21.12507);
        float bend = sin(along * 6.33197 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.75441);
        rock += spine * 0.27560;
        ore += spine * 0.18535;
        thermal += spine * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.71954, -0.69445);
        float2 offset = local - float2(-0.01034, 0.34551);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13858;
        float edge = 1.0 - smoothstep(0.17684, 0.79191, abs(along));
        float envelope = edge * exp2(-across * across * 10.56834);
        float level = saturate(envelope + field.warp * 0.25349);
        float steps = 7.16017;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16790;
        ore += (level - bench) * 1.91012;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.97177, -0.23592);
        float2 offset = local - float2(0.39363, -0.01266);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62954;
        float edge = 1.0 - smoothstep(0.20848, 0.86507, abs(along));
        float envelope = edge * exp2(-across * across * 28.13266);
        float level = saturate(envelope + field.warp * 0.15641);
        float steps = 3.42088;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.15846;
        ore += (level - bench) * 1.70783;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.62112, -0.20833, 0.75552);
    float alignment = dot(p, center);
    if (alignment <= 0.83652) return;
    float weight = smoothstep(0.83652, 0.98, alignment);
    const float3 east = float3(-0.77247, 0.00000, -0.63505);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.99620, 0.08710);
        float2 offset = local - float2(-0.37572, -0.26984);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54766;
        float edge = 1.0 - smoothstep(0.20472, 0.71143, abs(along));
        float envelope = edge * exp2(-across * across * 19.18364);
        float bend = sin(along * 3.76385 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.79469);
        rock += spine * 0.35837;
        ore += spine * 0.25436;
        thermal += spine * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.76071, 0.64909);
        float2 offset = local - float2(0.40904, -0.01378);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35962;
        float radius = length(float2(along * 1.23725, across)) * 3.15296;
        float rim = exp2(-abs(radius - 0.88097) * 24.29704);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.67840);
        rock += cone * 0.52824 - core * core * 0.21211;
        ore -= cone * 0.18324;
        thermal += core * core * 0.64737 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.00454, -0.29167, -0.95651);
    float alignment = dot(p, center);
    if (alignment <= 0.84515) return;
    float weight = smoothstep(0.84515, 0.98, alignment);
    const float3 east = float3(0.99999, 0.00000, -0.00475);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.94555, 0.32547);
        float2 offset = local - float2(-0.40015, -0.33646);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44538;
        float radius = length(float2(along * 1.05223, across)) * 1.73151;
        float rim = exp2(-abs(radius - 0.77450) * 15.41712);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.82156);
        rock += cone * 0.42589 - core * core * 0.29148;
        ore -= cone * 0.19175;
        thermal += core * core * 0.66964 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.25489, -0.96697);
        float2 offset = local - float2(0.35303, -0.22910);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37695;
        float radius = length(float2(along * 0.80198, across)) * 1.73711;
        float rim = exp2(-abs(radius - 0.59374) * 10.01491);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.14827);
        rock += cone * 0.52335 - core * core * 0.28832;
        ore -= cone * 0.31754;
        thermal += core * core * 0.45220 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.99717, -0.07523);
        float2 offset = local - float2(-0.21471, -0.29138);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40564;
        float radius = length(float2(along * 1.04675, across)) * 2.60090;
        float rim = exp2(-abs(radius - 0.62081) * 27.02345);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.76547);
        rock += cone * 0.28828 - core * core * 0.28530;
        ore -= cone * 0.22697;
        thermal += core * core * 0.56306 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.70493, -0.37500, 0.60203);
    float alignment = dot(p, center);
    if (alignment <= 0.87831) return;
    float weight = smoothstep(0.87831, 0.98, alignment);
    const float3 east = float3(-0.64942, 0.00000, 0.76043);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.18516, -0.98271);
        float2 offset = local - float2(-0.33062, 0.14807);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37033;
        float radius = length(float2(along * 1.24594, across)) * 3.02441;
        float rim = exp2(-abs(radius - 0.76508) * 26.10823);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.65464);
        rock += cone * 0.53007 - core * core * 0.29047;
        ore -= cone * 0.40248;
        thermal += core * core * 0.51840 + rim * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.60866, -0.79343);
        float2 offset = local - float2(0.41260, 0.12909);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38720;
        float edge = 1.0 - smoothstep(0.26315, 0.91083, abs(along));
        float envelope = edge * exp2(-across * across * 25.05588);
        float level = saturate(envelope + field.warp * 0.20329);
        float steps = 8.66577;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.30217;
        ore += (level - bench) * 2.15894;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.87648, -0.45833, 0.14738);
    float alignment = dot(p, center);
    if (alignment <= 0.83329) return;
    float weight = smoothstep(0.83329, 0.98, alignment);
    const float3 east = float3(-0.16582, 0.00000, -0.98616);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.55692, -0.83056);
        float2 offset = local - float2(0.16431, -0.06340);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58682;
        float edge = 1.0 - smoothstep(0.12148, 1.01763, abs(along));
        float envelope = edge * exp2(-across * across * 16.26416);
        float level = saturate(envelope + field.warp * 0.24447);
        float steps = 5.82486;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29441;
        ore += (level - bench) * 1.81316;
        thermal -= bench * 0.04;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.16195, 0.98680);
        float2 offset = local - float2(0.41908, 0.02555);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18019;
        float radius = length(float2(along * 0.91288, across)) * 2.96884;
        float rim = exp2(-abs(radius - 0.87738) * 25.44604);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.03766);
        rock += cone * 0.32327 - core * core * 0.28751;
        ore -= cone * 0.24898;
        thermal += core * core * 0.81103 + rim * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.92992, 0.36775);
        float2 offset = local - float2(0.41055, 0.16248);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25916;
        float edge = 1.0 - smoothstep(0.14354, 0.89879, abs(along));
        float envelope = edge * exp2(-across * across * 14.79889);
        float bend = sin(along * 7.76097 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.97195);
        rock += spine * 0.23858;
        ore += spine * 0.19482;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.57094, -0.54167, -0.61695);
    float alignment = dot(p, center);
    if (alignment <= 0.81008) return;
    float weight = smoothstep(0.81008, 0.98, alignment);
    const float3 east = float3(0.73394, 0.00000, 0.67921);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.70295, 0.71123);
        float2 offset = local - float2(-0.31243, 0.42476);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11974;
        float edge = 1.0 - smoothstep(0.23479, 0.70257, abs(along));
        float envelope = edge * exp2(-across * across * 14.83167);
        float bend = sin(along * 5.42182 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.61621);
        rock += spine * 0.36135;
        ore += spine * 0.20742;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.02042, 0.99979);
        float2 offset = local - float2(0.37492, -0.33621);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11767;
        float edge = 1.0 - smoothstep(0.14164, 0.90675, abs(along));
        float envelope = edge * exp2(-across * across * 12.36666);
        float level = saturate(envelope + field.warp * 0.20272);
        float steps = 8.26058;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33700;
        ore += (level - bench) * 1.00514;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.01752, -0.62500, 0.78043);
    float alignment = dot(p, center);
    if (alignment <= 0.77647) return;
    float weight = smoothstep(0.77647, 0.98, alignment);
    const float3 east = float3(-0.99975, 0.00000, -0.02244);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.75839, 0.65180);
        float2 offset = local - float2(-0.03878, -0.02076);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46173;
        float edge = 1.0 - smoothstep(0.18874, 0.99654, abs(along));
        float envelope = edge * exp2(-across * across * 12.05313);
        float shoal = smoothstep(0.23114, 0.63345, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21009;
        ore += shore * 0.33141;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.79755, 0.60326);
        float2 offset = local - float2(-0.18028, -0.44445);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49746;
        float edge = 1.0 - smoothstep(0.16494, 1.01684, abs(along));
        float envelope = edge * exp2(-across * across * 21.55232);
        float bend = sin(along * 4.73424 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.86073);
        rock += spine * 0.31904;
        ore += spine * 0.16511;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.49723, -0.70833, -0.50103);
    float alignment = dot(p, center);
    if (alignment <= 0.87820) return;
    float weight = smoothstep(0.87820, 0.98, alignment);
    const float3 east = float3(0.70979, 0.00000, -0.70441);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.62346, -0.78185);
        float2 offset = local - float2(-0.35756, -0.28248);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35471;
        float edge = 1.0 - smoothstep(0.13934, 0.94431, abs(along));
        float envelope = edge * exp2(-across * across * 26.92301);
        float bend = sin(along * 3.36554 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.87776);
        rock += spine * 0.20494;
        ore += spine * 0.19667;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.99941, 0.03439);
        float2 offset = local - float2(0.04828, 0.11204);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26629;
        float edge = 1.0 - smoothstep(0.27059, 0.84540, abs(along));
        float envelope = edge * exp2(-across * across * 18.61790);
        float shoal = smoothstep(0.31994, 0.80866, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20228;
        ore += shore * 0.43106;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.72982, -0.68364);
        float2 offset = local - float2(0.13429, -0.07754);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36638;
        float edge = 1.0 - smoothstep(0.27177, 0.88487, abs(along));
        float envelope = edge * exp2(-across * across * 17.87455);
        float level = saturate(envelope + field.warp * 0.17437);
        float steps = 3.85547;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24461;
        ore += (level - bench) * 1.52694;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.61090, -0.79167, 0.00773);
    float alignment = dot(p, center);
    if (alignment <= 0.80226) return;
    float weight = smoothstep(0.80226, 0.98, alignment);
    const float3 east = float3(-0.01264, 0.00000, 0.99992);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.35050, -0.93656);
        float2 offset = local - float2(0.00121, -0.02876);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43485;
        float edge = 1.0 - smoothstep(0.28490, 0.85805, abs(along));
        float envelope = edge * exp2(-across * across * 24.05406);
        float shoal = smoothstep(0.30481, 0.74549, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17426;
        ore += shore * 0.49014;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.99406, -0.10879);
        float2 offset = local - float2(-0.15056, -0.13692);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17273;
        float edge = 1.0 - smoothstep(0.20760, 0.64912, abs(along));
        float envelope = edge * exp2(-across * across * 9.96700);
        float shoal = smoothstep(0.24975, 0.79877, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14050;
        ore += shore * 0.33403;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.46571, -0.88494);
        float2 offset = local - float2(0.35609, -0.32704);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55330;
        float edge = 1.0 - smoothstep(0.27017, 0.64782, abs(along));
        float envelope = edge * exp2(-across * across * 17.56557);
        float shoal = smoothstep(0.27271, 0.61651, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12206;
        ore += shore * 0.65227;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.72311, -0.69073);
        float2 offset = local - float2(0.01291, -0.36184);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56861;
        float edge = 1.0 - smoothstep(0.14640, 1.03666, abs(along));
        float envelope = edge * exp2(-across * across * 7.80319);
        float shoal = smoothstep(0.24131, 0.87775, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12797;
        ore += shore * 0.55045;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39083, -0.87500, 0.28571);
    float alignment = dot(p, center);
    if (alignment <= 0.87970) return;
    float weight = smoothstep(0.87970, 0.98, alignment);
    const float3 east = float3(-0.59016, 0.00000, -0.80729);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.47147, -0.88188);
        float2 offset = local - float2(0.11650, 0.22337);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45949;
        float edge = 1.0 - smoothstep(0.24380, 0.98671, abs(along));
        float envelope = edge * exp2(-across * across * 19.25909);
        float bend = sin(along * 5.10400 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.11311);
        rock += spine * 0.36068;
        ore += spine * 0.19059;
        thermal += spine * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.03041, 0.99954);
        float2 offset = local - float2(0.18288, 0.35536);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60642;
        float radius = length(float2(along * 1.26342, across)) * 1.66103;
        float rim = exp2(-abs(radius - 0.87763) * 19.45225);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.44866);
        rock += cone * 0.53617 - core * core * 0.35872;
        ore -= cone * 0.36405;
        thermal += core * core * 0.83034 + rim * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.66641, 0.74559);
        float2 offset = local - float2(-0.15735, 0.03018);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28266;
        float edge = 1.0 - smoothstep(0.23415, 0.83135, abs(along));
        float envelope = edge * exp2(-across * across * 14.77543);
        float level = saturate(envelope + field.warp * 0.14505);
        float steps = 4.36318;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14608;
        ore += (level - bench) * 1.60380;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.07854, -0.95833, -0.27464);
    float alignment = dot(p, center);
    if (alignment <= 0.84466) return;
    float weight = smoothstep(0.84466, 0.98, alignment);
    const float3 east = float3(0.96145, 0.00000, 0.27497);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.74999, -0.66145);
        float2 offset = local - float2(-0.17889, -0.28893);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37460;
        float radius = length(float2(along * 0.93113, across)) * 2.60024;
        float rim = exp2(-abs(radius - 0.88999) * 13.60920);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.73160);
        rock += cone * 0.41374 - core * core * 0.34685;
        ore -= cone * 0.42625;
        thermal += core * core * 0.80280 + rim * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.70941, -0.70479);
        float2 offset = local - float2(-0.42668, 0.14854);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17565;
        float edge = 1.0 - smoothstep(0.23740, 0.69122, abs(along));
        float envelope = edge * exp2(-across * across * 9.90084);
        float level = saturate(envelope + field.warp * 0.15260);
        float steps = 3.42966;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.18670;
        ore += (level - bench) * 1.45077;
        thermal -= bench * 0.04;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.58208, 0.81313);
        float2 offset = local - float2(-0.17389, -0.35644);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62715;
        float edge = 1.0 - smoothstep(0.20154, 0.81144, abs(along));
        float envelope = edge * exp2(-across * across * 26.99776);
        float level = saturate(envelope + field.warp * 0.36822);
        float steps = 6.17735;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.24723;
        ore += (level - bench) * 1.36789;
        thermal -= bench * 0.04;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.00330, -0.99999);
        float2 offset = local - float2(0.04443, -0.09610);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64975;
        float edge = 1.0 - smoothstep(0.20283, 0.87849, abs(along));
        float envelope = edge * exp2(-across * across * 16.88153);
        float shoal = smoothstep(0.31553, 0.60519, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12988;
        ore += shore * 0.45958;
        thermal -= shoal * 0.08;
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
    Field field = sampleField(p, 29.69138);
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
