// Brumal | Glacial geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28546, 0.95833, -0.01041);
    float alignment = dot(p, center);
    if (alignment <= 0.82093) return;
    float weight = smoothstep(0.82093, 0.98, alignment);
    const float3 east = float3(0.03643, 0.00000, 0.99934);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.63571, -0.77192);
        float2 offset = local - float2(-0.32889, 0.09818);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54777;
        float edge = 1.0 - smoothstep(0.20912, 0.84387, abs(along));
        float envelope = edge * exp2(-across * across * 11.86910);
        float bend = sin(along * 4.56323 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.69338);
        rock += spine * 0.17938;
        ore += spine * 0.28269;
        thermal += spine * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(0.06519, 0.99787);
        float2 offset = local - float2(-0.30331, 0.18604);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64053;
        float edge = 1.0 - smoothstep(0.18955, 0.89284, abs(along));
        float envelope = edge * exp2(-across * across * 9.01808);
        float crevasse = abs(sin(across * 20.89169 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 7.39148);
        rock += envelope * 0.07689 - crack * 0.14093;
        ore -= crack * 0.50546;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39342, 0.87500, 0.28213);
    float alignment = dot(p, center);
    if (alignment <= 0.83002) return;
    float weight = smoothstep(0.83002, 0.98, alignment);
    const float3 east = float3(-0.58277, 0.00000, -0.81264);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.32819, -0.94461);
        float2 offset = local - float2(0.42908, -0.18196);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60766;
        float edge = 1.0 - smoothstep(0.25180, 0.82224, abs(along));
        float envelope = edge * exp2(-across * across * 10.08442);
        float crevasse = abs(sin(across * 22.64364 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 11.09536);
        rock += envelope * 0.10461 - crack * 0.24691;
        ore -= crack * 0.34470;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.74500, 0.66706);
        float2 offset = local - float2(-0.27402, 0.35882);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12164;
        float edge = 1.0 - smoothstep(0.23742, 0.80113, abs(along));
        float envelope = edge * exp2(-across * across * 22.49812);
        float shoal = smoothstep(0.20252, 0.60652, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.23974;
        ore += shore * 0.51613;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 3
    {
        float2 axis = float2(-0.88707, 0.46164);
        float2 offset = local - float2(0.02225, 0.12976);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35785;
        float edge = 1.0 - smoothstep(0.17918, 0.98250, abs(along));
        float envelope = edge * exp2(-across * across * 18.55296);
        float crevasse = abs(sin(across * 30.19022 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 10.91545);
        rock += envelope * 0.14965 - crack * 0.26577;
        ore -= crack * 0.38248;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06342, 0.79167, -0.60765);
    float alignment = dot(p, center);
    if (alignment <= 0.85717) return;
    float weight = smoothstep(0.85717, 0.98, alignment);
    const float3 east = float3(0.99460, 0.00000, 0.10381);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.98430, -0.17649);
        float2 offset = local - float2(-0.29926, -0.14183);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40879;
        float edge = 1.0 - smoothstep(0.23965, 0.75910, abs(along));
        float envelope = edge * exp2(-across * across * 23.13774);
        float crevasse = abs(sin(across * 26.16331 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 12.50276);
        rock += envelope * 0.11372 - crack * 0.13128;
        ore -= crack * 0.41264;
        thermal -= envelope * 0.13;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.11948, -0.99284);
        float2 offset = local - float2(-0.25975, -0.32284);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50550;
        float edge = 1.0 - smoothstep(0.20514, 0.91061, abs(along));
        float envelope = edge * exp2(-across * across * 21.67309);
        float bend = sin(along * 7.09815 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.54942);
        rock += spine * 0.30880;
        ore += spine * 0.18467;
        thermal += spine * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.49926, 0.86645);
        float2 offset = local - float2(-0.03578, -0.02909);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36484;
        float edge = 1.0 - smoothstep(0.27271, 0.93677, abs(along));
        float envelope = edge * exp2(-across * across * 16.21314);
        float bend = sin(along * 7.89777 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.86207);
        rock += spine * 0.13382;
        ore += spine * 0.30587;
        thermal += spine * 0.08;
    }
    // Glacier episode 4
    {
        float2 axis = float2(-0.46131, -0.88724);
        float2 offset = local - float2(-0.20971, -0.16198);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29140;
        float edge = 1.0 - smoothstep(0.16270, 0.81882, abs(along));
        float envelope = edge * exp2(-across * across * 13.74918);
        float crevasse = abs(sin(across * 24.98723 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 11.97876);
        rock += envelope * 0.09585 - crack * 0.23403;
        ore -= crack * 0.38828;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.45727, 0.70833, 0.53774);
    float alignment = dot(p, center);
    if (alignment <= 0.86182) return;
    float weight = smoothstep(0.86182, 0.98, alignment);
    const float3 east = float3(-0.76180, 0.00000, 0.64781);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.73462, 0.67848);
        float2 offset = local - float2(0.28644, -0.31750);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59646;
        float edge = 1.0 - smoothstep(0.19773, 0.67180, abs(along));
        float envelope = edge * exp2(-across * across * 15.82914);
        float bend = sin(along * 6.78911 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.11723);
        rock += spine * 0.37354;
        ore += spine * 0.16964;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.08166, -0.99666);
        float2 offset = local - float2(-0.12884, 0.09550);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60288;
        float edge = 1.0 - smoothstep(0.26311, 1.04759, abs(along));
        float envelope = edge * exp2(-across * across * 24.85453);
        float bend = sin(along * 7.38798 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.56247);
        rock += spine * 0.36139;
        ore += spine * 0.20326;
        thermal += spine * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.59063, 0.80694);
        float2 offset = local - float2(-0.18335, 0.39132);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34225;
        float edge = 1.0 - smoothstep(0.25539, 0.90708, abs(along));
        float envelope = edge * exp2(-across * across * 10.68004);
        float bend = sin(along * 5.93519 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.46959);
        rock += spine * 0.36582;
        ore += spine * 0.29277;
        thermal += spine * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(0.83896, -0.54419);
        float2 offset = local - float2(0.38200, -0.45235);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48401;
        float edge = 1.0 - smoothstep(0.20475, 1.04018, abs(along));
        float envelope = edge * exp2(-across * across * 9.95416);
        float shoal = smoothstep(0.27599, 0.66415, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12653;
        ore += shore * 0.31363;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77682, 0.62500, -0.07701);
    float alignment = dot(p, center);
    if (alignment <= 0.78216) return;
    float weight = smoothstep(0.78216, 0.98, alignment);
    const float3 east = float3(0.09866, 0.00000, -0.99512);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.51239, 0.85875);
        float2 offset = local - float2(-0.29228, -0.33427);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33768;
        float edge = 1.0 - smoothstep(0.24311, 0.71014, abs(along));
        float envelope = edge * exp2(-across * across * 19.17242);
        float crevasse = abs(sin(across * 13.45527 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 11.76531);
        rock += envelope * 0.12833 - crack * 0.18143;
        ore -= crack * 0.46476;
        thermal -= envelope * 0.13;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.17738, -0.98414);
        float2 offset = local - float2(-0.00038, -0.09409);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41652;
        float edge = 1.0 - smoothstep(0.20298, 0.73668, abs(along));
        float envelope = edge * exp2(-across * across * 15.96993);
        float crevasse = abs(sin(across * 26.25033 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 8.59486);
        rock += envelope * 0.08319 - crack * 0.21817;
        ore -= crack * 0.46387;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.99166, 0.12885);
        float2 offset = local - float2(0.33087, -0.17512);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51390;
        float edge = 1.0 - smoothstep(0.19370, 0.87983, abs(along));
        float envelope = edge * exp2(-across * across * 26.93398);
        float shoal = smoothstep(0.27739, 0.75004, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.18286;
        ore += shore * 0.38674;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.67861, 0.54167, -0.49607);
    float alignment = dot(p, center);
    if (alignment <= 0.78657) return;
    float weight = smoothstep(0.78657, 0.98, alignment);
    const float3 east = float3(0.59015, 0.00000, 0.80729);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.87990, 0.47515);
        float2 offset = local - float2(0.25211, -0.15667);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46434;
        float edge = 1.0 - smoothstep(0.18514, 0.74124, abs(along));
        float envelope = edge * exp2(-across * across * 18.21049);
        float crevasse = abs(sin(across * 17.06973 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 7.51527);
        rock += envelope * 0.08031 - crack * 0.19911;
        ore -= crack * 0.39951;
        thermal -= envelope * 0.13;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.22615, 0.97409);
        float2 offset = local - float2(0.47826, -0.16735);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47143;
        float edge = 1.0 - smoothstep(0.15215, 1.04049, abs(along));
        float envelope = edge * exp2(-across * across * 21.38365);
        float seam = edge * exp2(-abs(across) * 55.00754);
        float slip = tanh(across * 19.89066) * envelope;
        rock += slip * 0.12829 - seam * 0.22590;
        ore += seam * 0.39738;
        thermal += seam * 0.60673;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.28744, 0.45833, 0.84101);
    float alignment = dot(p, center);
    if (alignment <= 0.85266) return;
    float weight = smoothstep(0.85266, 0.98, alignment);
    const float3 east = float3(-0.94626, 0.00000, -0.32341);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.99484, 0.10144);
        float2 offset = local - float2(-0.21241, 0.32042);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52354;
        float edge = 1.0 - smoothstep(0.12258, 0.65261, abs(along));
        float envelope = edge * exp2(-across * across * 23.52039);
        float bend = sin(along * 6.36573 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 13.71373);
        rock += spine * 0.17381;
        ore += spine * 0.18509;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.80434, -0.59417);
        float2 offset = local - float2(-0.43843, 0.35366);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36454;
        float edge = 1.0 - smoothstep(0.20186, 0.64004, abs(along));
        float envelope = edge * exp2(-across * across * 9.45606);
        float seam = edge * exp2(-abs(across) * 30.42408);
        float slip = tanh(across * 14.44224) * envelope;
        rock += slip * 0.08157 - seam * 0.13437;
        ore += seam * 0.55171;
        thermal += seam * 0.42769;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.50420, -0.86359);
        float2 offset = local - float2(-0.47264, -0.33675);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40245;
        float edge = 1.0 - smoothstep(0.13142, 0.92620, abs(along));
        float envelope = edge * exp2(-across * across * 21.45958);
        float bend = sin(along * 3.40926 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.30291);
        rock += spine * 0.27223;
        ore += spine * 0.22201;
        thermal += spine * 0.08;
    }
    // Fault episode 4
    {
        float2 axis = float2(0.98579, 0.16796);
        float2 offset = local - float2(-0.36192, -0.07296);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62755;
        float edge = 1.0 - smoothstep(0.24280, 0.87256, abs(along));
        float envelope = edge * exp2(-across * across * 18.26856);
        float seam = edge * exp2(-abs(across) * 24.92090);
        float slip = tanh(across * 12.01687) * envelope;
        rock += slip * 0.12689 - seam * 0.18649;
        ore += seam * 0.34720;
        thermal += seam * 0.58845;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.42575, 0.37500, -0.82347);
    float alignment = dot(p, center);
    if (alignment <= 0.84656) return;
    float weight = smoothstep(0.84656, 0.98, alignment);
    const float3 east = float3(0.88830, 0.00000, -0.45927);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.48286, 0.87570);
        float2 offset = local - float2(-0.15475, -0.30331);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33146;
        float edge = 1.0 - smoothstep(0.16669, 0.96844, abs(along));
        float envelope = edge * exp2(-across * across * 24.83107);
        float seam = edge * exp2(-abs(across) * 37.14609);
        float slip = tanh(across * 14.62599) * envelope;
        rock += slip * 0.07686 - seam * 0.08132;
        ore += seam * 0.39008;
        thermal += seam * 0.30425;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.95415, 0.29933);
        float2 offset = local - float2(-0.16906, 0.11291);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63177;
        float edge = 1.0 - smoothstep(0.22439, 0.80737, abs(along));
        float envelope = edge * exp2(-across * across * 9.67266);
        float shoal = smoothstep(0.28614, 0.64983, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08518;
        ore += shore * 0.70117;
        thermal -= shoal * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.24354, 0.96989);
        float2 offset = local - float2(-0.22615, -0.35228);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34670;
        float edge = 1.0 - smoothstep(0.25302, 0.67020, abs(along));
        float envelope = edge * exp2(-across * across * 16.86853);
        float seam = edge * exp2(-abs(across) * 29.55478);
        float slip = tanh(across * 12.34478) * envelope;
        rock += slip * 0.15529 - seam * 0.17733;
        ore += seam * 0.33490;
        thermal += seam * 0.47338;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.92784, 0.29167, 0.23246);
    float alignment = dot(p, center);
    if (alignment <= 0.80716) return;
    float weight = smoothstep(0.80716, 0.98, alignment);
    const float3 east = float3(-0.24303, 0.00000, 0.97002);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.99900, -0.04481);
        float2 offset = local - float2(-0.12600, -0.33483);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39845;
        float edge = 1.0 - smoothstep(0.18912, 0.80417, abs(along));
        float envelope = edge * exp2(-across * across * 13.54115);
        float crevasse = abs(sin(across * 23.14230 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 8.24728);
        rock += envelope * 0.07723 - crack * 0.14552;
        ore -= crack * 0.25813;
        thermal -= envelope * 0.13;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.98289, 0.18418);
        float2 offset = local - float2(-0.37329, -0.12254);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14886;
        float edge = 1.0 - smoothstep(0.25039, 1.04610, abs(along));
        float envelope = edge * exp2(-across * across * 16.87977);
        float seam = edge * exp2(-abs(across) * 43.41497);
        float slip = tanh(across * 10.20759) * envelope;
        rock += slip * 0.14303 - seam * 0.15163;
        ore += seam * 0.37200;
        thermal += seam * 0.48586;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.99533, 0.09655);
        float2 offset = local - float2(0.43569, 0.39206);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29034;
        float edge = 1.0 - smoothstep(0.20519, 0.68174, abs(along));
        float envelope = edge * exp2(-across * across * 7.40184);
        float seam = edge * exp2(-abs(across) * 40.78537);
        float slip = tanh(across * 11.93954) * envelope;
        rock += slip * 0.11102 - seam * 0.12580;
        ore += seam * 0.52531;
        thermal += seam * 0.28380;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.90219, 0.20833, 0.37769);
    float alignment = dot(p, center);
    if (alignment <= 0.84727) return;
    float weight = smoothstep(0.84727, 0.98, alignment);
    const float3 east = float3(-0.38616, 0.00000, -0.92243);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(-0.97936, -0.20213);
        float2 offset = local - float2(0.35544, 0.42231);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60248;
        float edge = 1.0 - smoothstep(0.17337, 0.65930, abs(along));
        float envelope = edge * exp2(-across * across * 10.87523);
        float crevasse = abs(sin(across * 26.83148 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 9.69317);
        rock += envelope * 0.06739 - crack * 0.14364;
        ore -= crack * 0.26154;
        thermal -= envelope * 0.13;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.67380, -0.73892);
        float2 offset = local - float2(-0.17344, -0.35059);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62997;
        float edge = 1.0 - smoothstep(0.25685, 0.77302, abs(along));
        float envelope = edge * exp2(-across * across * 11.42690);
        float bend = sin(along * 6.61926 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.20185);
        rock += spine * 0.13553;
        ore += spine * 0.13170;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.49857, 0.12500, -0.85779);
    float alignment = dot(p, center);
    if (alignment <= 0.82770) return;
    float weight = smoothstep(0.82770, 0.98, alignment);
    const float3 east = float3(0.86457, 0.00000, 0.50251);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.20429, 0.97891);
        float2 offset = local - float2(-0.42568, -0.30197);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28829;
        float edge = 1.0 - smoothstep(0.27723, 1.02218, abs(along));
        float envelope = edge * exp2(-across * across * 11.87196);
        float bend = sin(along * 4.29166 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.83968);
        rock += spine * 0.37069;
        ore += spine * 0.14024;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.65402, 0.75648);
        float2 offset = local - float2(-0.25131, 0.43668);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38084;
        float edge = 1.0 - smoothstep(0.13960, 0.95232, abs(along));
        float envelope = edge * exp2(-across * across * 16.41364);
        float bend = sin(along * 7.55087 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 9.47397);
        rock += spine * 0.32710;
        ore += spine * 0.17798;
        thermal += spine * 0.08;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.51013, 0.86010);
        float2 offset = local - float2(0.11926, 0.05137);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16121;
        float edge = 1.0 - smoothstep(0.21108, 1.02069, abs(along));
        float envelope = edge * exp2(-across * across * 25.02198);
        float shoal = smoothstep(0.30078, 0.88237, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.11806;
        ore += shore * 0.53143;
        thermal -= shoal * 0.08;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.92651, 0.37627);
        float2 offset = local - float2(-0.13788, -0.42146);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10554;
        float edge = 1.0 - smoothstep(0.19909, 0.75816, abs(along));
        float envelope = edge * exp2(-across * across * 19.12737);
        float bend = sin(along * 4.80023 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.34037);
        rock += spine * 0.19673;
        ore += spine * 0.26325;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.41654, 0.04167, 0.90816);
    float alignment = dot(p, center);
    if (alignment <= 0.85473) return;
    float weight = smoothstep(0.85473, 0.98, alignment);
    const float3 east = float3(-0.90895, 0.00000, 0.41690);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(-0.46813, -0.88366);
        float2 offset = local - float2(0.11280, -0.08410);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15858;
        float edge = 1.0 - smoothstep(0.27119, 0.74549, abs(along));
        float envelope = edge * exp2(-across * across * 9.32434);
        float crevasse = abs(sin(across * 22.30721 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 12.39468);
        rock += envelope * 0.10642 - crack * 0.23657;
        ore -= crack * 0.22183;
        thermal -= envelope * 0.13;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.73329, -0.67991);
        float2 offset = local - float2(0.25893, 0.33191);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32530;
        float edge = 1.0 - smoothstep(0.26353, 0.90675, abs(along));
        float envelope = edge * exp2(-across * across * 24.24350);
        float bend = sin(along * 7.11934 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.89334);
        rock += spine * 0.36055;
        ore += spine * 0.23493;
        thermal += spine * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.16674, 0.98600);
        float2 offset = local - float2(-0.45760, -0.13430);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38852;
        float edge = 1.0 - smoothstep(0.26432, 0.64373, abs(along));
        float envelope = edge * exp2(-across * across * 23.77685);
        float seam = edge * exp2(-abs(across) * 44.57082);
        float slip = tanh(across * 12.03607) * envelope;
        rock += slip * 0.08610 - seam * 0.15866;
        ore += seam * 0.32892;
        thermal += seam * 0.50905;
    }
    // Fault episode 4
    {
        float2 axis = float2(0.89156, -0.45290);
        float2 offset = local - float2(-0.06860, 0.42290);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33630;
        float edge = 1.0 - smoothstep(0.20989, 0.85445, abs(along));
        float envelope = edge * exp2(-across * across * 9.53256);
        float seam = edge * exp2(-abs(across) * 42.56589);
        float slip = tanh(across * 14.32462) * envelope;
        rock += slip * 0.08368 - seam * 0.13375;
        ore += seam * 0.47684;
        thermal += seam * 0.56399;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.87369, -0.04167, -0.48470);
    float alignment = dot(p, center);
    if (alignment <= 0.79771) return;
    float weight = smoothstep(0.79771, 0.98, alignment);
    const float3 east = float3(0.48512, 0.00000, -0.87445);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.54720, -0.83700);
        float2 offset = local - float2(-0.47452, 0.10070);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52411;
        float edge = 1.0 - smoothstep(0.22716, 0.84637, abs(along));
        float envelope = edge * exp2(-across * across * 8.37514);
        float crevasse = abs(sin(across * 12.04219 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 5.68805);
        rock += envelope * 0.08201 - crack * 0.19183;
        ore -= crack * 0.46346;
        thermal -= envelope * 0.13;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.89827, -0.43945);
        float2 offset = local - float2(0.41154, 0.14132);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33540;
        float edge = 1.0 - smoothstep(0.15064, 0.88633, abs(along));
        float envelope = edge * exp2(-across * across * 13.62452);
        float shoal = smoothstep(0.32377, 0.79942, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25630;
        ore += shore * 0.67244;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 3
    {
        float2 axis = float2(-0.98024, 0.19780);
        float2 offset = local - float2(0.09608, 0.45495);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35759;
        float edge = 1.0 - smoothstep(0.20100, 0.76283, abs(along));
        float envelope = edge * exp2(-across * across * 10.63308);
        float crevasse = abs(sin(across * 19.76036 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 12.85677);
        rock += envelope * 0.11261 - crack * 0.21753;
        ore -= crack * 0.35839;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.96191, -0.12500, -0.24312);
    float alignment = dot(p, center);
    if (alignment <= 0.79086) return;
    float weight = smoothstep(0.79086, 0.98, alignment);
    const float3 east = float3(0.24505, 0.00000, 0.96951);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.99391, 0.11015);
        float2 offset = local - float2(-0.36967, -0.00571);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32789;
        float edge = 1.0 - smoothstep(0.16121, 0.64019, abs(along));
        float envelope = edge * exp2(-across * across * 14.13715);
        float seam = edge * exp2(-abs(across) * 42.84276);
        float slip = tanh(across * 15.25344) * envelope;
        rock += slip * 0.18925 - seam * 0.08674;
        ore += seam * 0.52929;
        thermal += seam * 0.28929;
    }
    // Glacier episode 2
    {
        float2 axis = float2(0.90198, -0.43178);
        float2 offset = local - float2(-0.19854, -0.44889);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19801;
        float edge = 1.0 - smoothstep(0.16615, 1.00023, abs(along));
        float envelope = edge * exp2(-across * across * 19.30524);
        float crevasse = abs(sin(across * 15.98589 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 13.80995);
        rock += envelope * 0.15834 - crack * 0.24022;
        ore -= crack * 0.39633;
        thermal -= envelope * 0.13;
    }
    // Fold episode 3
    {
        float2 axis = float2(0.83733, 0.54671);
        float2 offset = local - float2(-0.24197, -0.46690);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.24282;
        float edge = 1.0 - smoothstep(0.25733, 0.96428, abs(along));
        float envelope = edge * exp2(-across * across * 28.62514);
        float bend = sin(along * 5.16489 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.11567);
        rock += spine * 0.23761;
        ore += spine * 0.22912;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.64265, -0.20833, 0.73729);
    float alignment = dot(p, center);
    if (alignment <= 0.77694) return;
    float weight = smoothstep(0.77694, 0.98, alignment);
    const float3 east = float3(-0.75383, 0.00000, -0.65706);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.74902, 0.66254);
        float2 offset = local - float2(0.24518, 0.09631);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50206;
        float edge = 1.0 - smoothstep(0.13394, 0.81903, abs(along));
        float envelope = edge * exp2(-across * across * 12.39134);
        float shoal = smoothstep(0.32979, 0.82591, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12576;
        ore += shore * 0.34039;
        thermal -= shoal * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.93776, -0.34728);
        float2 offset = local - float2(0.44473, 0.02707);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18125;
        float edge = 1.0 - smoothstep(0.26213, 0.72728, abs(along));
        float envelope = edge * exp2(-across * across * 15.22253);
        float bend = sin(along * 6.67344 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.48887);
        rock += spine * 0.32397;
        ore += spine * 0.21463;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.17120, -0.29167, -0.94107);
    float alignment = dot(p, center);
    if (alignment <= 0.81637) return;
    float weight = smoothstep(0.81637, 0.98, alignment);
    const float3 east = float3(0.98385, 0.00000, -0.17898);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(-0.74948, -0.66203);
        float2 offset = local - float2(0.11526, 0.04370);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60683;
        float edge = 1.0 - smoothstep(0.18323, 0.81861, abs(along));
        float envelope = edge * exp2(-across * across * 21.75884);
        float crevasse = abs(sin(across * 26.72060 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 14.30196);
        rock += envelope * 0.12609 - crack * 0.14614;
        ore -= crack * 0.40776;
        thermal -= envelope * 0.13;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.87454, 0.48496);
        float2 offset = local - float2(-0.46430, -0.30795);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.13026;
        float edge = 1.0 - smoothstep(0.16463, 0.94566, abs(along));
        float envelope = edge * exp2(-across * across * 18.95362);
        float seam = edge * exp2(-abs(across) * 52.96710);
        float slip = tanh(across * 16.26508) * envelope;
        rock += slip * 0.16518 - seam * 0.15668;
        ore += seam * 0.49729;
        thermal += seam * 0.38438;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.64234, -0.37500, 0.66842);
    float alignment = dot(p, center);
    if (alignment <= 0.86746) return;
    float weight = smoothstep(0.86746, 0.98, alignment);
    const float3 east = float3(-0.72103, 0.00000, 0.69290);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.39613, -0.91819);
        float2 offset = local - float2(0.31313, -0.26312);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21468;
        float edge = 1.0 - smoothstep(0.21309, 0.73953, abs(along));
        float envelope = edge * exp2(-across * across * 14.46533);
        float shoal = smoothstep(0.30266, 0.61491, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20901;
        ore += shore * 0.60939;
        thermal -= shoal * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.11459, -0.99341);
        float2 offset = local - float2(0.24139, 0.09389);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41009;
        float edge = 1.0 - smoothstep(0.21642, 0.86474, abs(along));
        float envelope = edge * exp2(-across * across * 15.60579);
        float seam = edge * exp2(-abs(across) * 35.17038);
        float slip = tanh(across * 12.11556) * envelope;
        rock += slip * 0.08382 - seam * 0.13603;
        ore += seam * 0.42945;
        thermal += seam * 0.71205;
    }
    // Shelf episode 3
    {
        float2 axis = float2(-0.81151, -0.58433);
        float2 offset = local - float2(0.28568, 0.07830);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47020;
        float edge = 1.0 - smoothstep(0.12003, 0.73894, abs(along));
        float envelope = edge * exp2(-across * across * 13.01876);
        float shoal = smoothstep(0.31798, 0.88779, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20155;
        ore += shore * 0.38504;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88746, -0.45833, 0.04852);
    float alignment = dot(p, center);
    if (alignment <= 0.82178) return;
    float weight = smoothstep(0.82178, 0.98, alignment);
    const float3 east = float3(-0.05459, 0.00000, -0.99851);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.69823, -0.71587);
        float2 offset = local - float2(-0.01206, -0.35164);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10175;
        float edge = 1.0 - smoothstep(0.25772, 0.73353, abs(along));
        float envelope = edge * exp2(-across * across * 18.55966);
        float shoal = smoothstep(0.33383, 0.73409, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15268;
        ore += shore * 0.68833;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.97412, -0.22602);
        float2 offset = local - float2(0.33533, -0.36081);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36987;
        float edge = 1.0 - smoothstep(0.17715, 0.81397, abs(along));
        float envelope = edge * exp2(-across * across * 25.76113);
        float shoal = smoothstep(0.23300, 0.68887, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25828;
        ore += shore * 0.46373;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 3
    {
        float2 axis = float2(0.70491, 0.70930);
        float2 offset = local - float2(-0.17618, 0.01562);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62864;
        float edge = 1.0 - smoothstep(0.25487, 0.76679, abs(along));
        float envelope = edge * exp2(-across * across * 26.47093);
        float crevasse = abs(sin(across * 21.87300 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 7.01526);
        rock += envelope * 0.09052 - crack * 0.20161;
        ore -= crack * 0.29027;
        thermal -= envelope * 0.13;
    }
    // Fold episode 4
    {
        float2 axis = float2(-0.07084, -0.99749);
        float2 offset = local - float2(0.09326, 0.25037);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.49613;
        float edge = 1.0 - smoothstep(0.17635, 0.99176, abs(along));
        float envelope = edge * exp2(-across * across * 23.39154);
        float bend = sin(along * 5.62582 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 17.50856);
        rock += spine * 0.27627;
        ore += spine * 0.12053;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.64979, -0.54167, -0.53326);
    float alignment = dot(p, center);
    if (alignment <= 0.84569) return;
    float weight = smoothstep(0.84569, 0.98, alignment);
    const float3 east = float3(0.63439, 0.00000, 0.77301);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.99655, -0.08297);
        float2 offset = local - float2(-0.21098, 0.28464);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17235;
        float edge = 1.0 - smoothstep(0.28717, 0.98097, abs(along));
        float envelope = edge * exp2(-across * across * 21.56993);
        float bend = sin(along * 7.41207 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.36444);
        rock += spine * 0.28436;
        ore += spine * 0.16976;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.74655, 0.66533);
        float2 offset = local - float2(0.37459, 0.39637);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19005;
        float edge = 1.0 - smoothstep(0.22565, 0.87495, abs(along));
        float envelope = edge * exp2(-across * across * 25.28517);
        float bend = sin(along * 7.38514 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.28110);
        rock += spine * 0.28228;
        ore += spine * 0.13944;
        thermal += spine * 0.08;
    }
    // Glacier episode 3
    {
        float2 axis = float2(-0.53928, 0.84213);
        float2 offset = local - float2(-0.01660, 0.43919);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64871;
        float edge = 1.0 - smoothstep(0.26522, 1.03026, abs(along));
        float envelope = edge * exp2(-across * across * 25.85983);
        float crevasse = abs(sin(across * 30.06764 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 5.82730);
        rock += envelope * 0.06079 - crack * 0.25117;
        ore -= crack * 0.37489;
        thermal -= envelope * 0.13;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.17407, 0.98473);
        float2 offset = local - float2(0.24790, -0.42049);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27157;
        float edge = 1.0 - smoothstep(0.24265, 0.96106, abs(along));
        float envelope = edge * exp2(-across * across * 23.85512);
        float seam = edge * exp2(-abs(across) * 36.00123);
        float slip = tanh(across * 9.43275) * envelope;
        rock += slip * 0.11436 - seam * 0.22538;
        ore += seam * 0.28453;
        thermal += seam * 0.40706;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.02060, -0.62500, 0.78035);
    float alignment = dot(p, center);
    if (alignment <= 0.77278) return;
    float weight = smoothstep(0.77278, 0.98, alignment);
    const float3 east = float3(-0.99965, 0.00000, 0.02638);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.93841, 0.34552);
        float2 offset = local - float2(0.33309, -0.39067);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15851;
        float edge = 1.0 - smoothstep(0.21431, 0.93150, abs(along));
        float envelope = edge * exp2(-across * across * 12.71381);
        float bend = sin(along * 6.05108 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.73976);
        rock += spine * 0.31508;
        ore += spine * 0.12046;
        thermal += spine * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(0.99738, -0.07232);
        float2 offset = local - float2(-0.14348, -0.04368);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43766;
        float edge = 1.0 - smoothstep(0.19231, 0.94941, abs(along));
        float envelope = edge * exp2(-across * across * 28.40945);
        float crevasse = abs(sin(across * 21.51507 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 16.78816);
        rock += envelope * 0.06888 - crack * 0.13307;
        ore -= crack * 0.34071;
        thermal -= envelope * 0.13;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.44555, -0.70833, -0.54749);
    float alignment = dot(p, center);
    if (alignment <= 0.76846) return;
    float weight = smoothstep(0.76846, 0.98, alignment);
    const float3 east = float3(0.77562, 0.00000, -0.63121);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.86675, -0.49874);
        float2 offset = local - float2(0.38512, -0.20108);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62484;
        float edge = 1.0 - smoothstep(0.20958, 1.00768, abs(along));
        float envelope = edge * exp2(-across * across * 7.68603);
        float bend = sin(along * 6.39998 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 18.45947);
        rock += spine * 0.13874;
        ore += spine * 0.28858;
        thermal += spine * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.01233, 0.99992);
        float2 offset = local - float2(0.36010, 0.06752);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55649;
        float edge = 1.0 - smoothstep(0.20458, 0.82604, abs(along));
        float envelope = edge * exp2(-across * across * 22.02209);
        float seam = edge * exp2(-abs(across) * 27.13789);
        float slip = tanh(across * 9.49758) * envelope;
        rock += slip * 0.09093 - seam * 0.18478;
        ore += seam * 0.37490;
        thermal += seam * 0.28419;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.61071, -0.79167, 0.01713);
    float alignment = dot(p, center);
    if (alignment <= 0.84826) return;
    float weight = smoothstep(0.84826, 0.98, alignment);
    const float3 east = float3(-0.02803, 0.00000, 0.99961);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.09250, 0.99571);
        float2 offset = local - float2(0.12898, 0.02339);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35129;
        float edge = 1.0 - smoothstep(0.19860, 0.96079, abs(along));
        float envelope = edge * exp2(-across * across * 24.81732);
        float crevasse = abs(sin(across * 13.56116 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 15.23535);
        rock += envelope * 0.16330 - crack * 0.16205;
        ore -= crack * 0.42913;
        thermal -= envelope * 0.13;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.99437, -0.10593);
        float2 offset = local - float2(-0.33409, 0.17823);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23098;
        float edge = 1.0 - smoothstep(0.27095, 0.96603, abs(along));
        float envelope = edge * exp2(-across * across * 13.28755);
        float seam = edge * exp2(-abs(across) * 33.94185);
        float slip = tanh(across * 17.62345) * envelope;
        rock += slip * 0.17603 - seam * 0.15698;
        ore += seam * 0.27985;
        thermal += seam * 0.28476;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.40563, -0.87500, 0.26427);
    float alignment = dot(p, center);
    if (alignment <= 0.82613) return;
    float weight = smoothstep(0.82613, 0.98, alignment);
    const float3 east = float3(-0.54587, 0.00000, -0.83787);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Glacier episode 1
    {
        float2 axis = float2(0.70171, 0.71246);
        float2 offset = local - float2(-0.43565, 0.11819);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33293;
        float edge = 1.0 - smoothstep(0.25742, 0.86790, abs(along));
        float envelope = edge * exp2(-across * across * 28.36567);
        float crevasse = abs(sin(across * 15.24174 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 13.12253);
        rock += envelope * 0.16493 - crack * 0.27962;
        ore -= crack * 0.45043;
        thermal -= envelope * 0.13;
    }
    // Fault episode 2
    {
        float2 axis = float2(0.18986, -0.98181);
        float2 offset = local - float2(0.36935, 0.25854);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42978;
        float edge = 1.0 - smoothstep(0.27511, 0.91135, abs(along));
        float envelope = edge * exp2(-across * across * 16.64493);
        float seam = edge * exp2(-abs(across) * 27.37352);
        float slip = tanh(across * 14.01980) * envelope;
        rock += slip * 0.13112 - seam * 0.20683;
        ore += seam * 0.40740;
        thermal += seam * 0.61922;
    }
    // Shelf episode 3
    {
        float2 axis = float2(0.48744, 0.87316);
        float2 offset = local - float2(0.37484, 0.00126);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29449;
        float edge = 1.0 - smoothstep(0.12420, 0.82554, abs(along));
        float envelope = edge * exp2(-across * across * 13.84932);
        float shoal = smoothstep(0.23096, 0.87403, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15293;
        ore += shore * 0.61587;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06462, -0.95833, -0.27825);
    float alignment = dot(p, center);
    if (alignment <= 0.85941) return;
    float weight = smoothstep(0.85941, 0.98, alignment);
    const float3 east = float3(0.97408, 0.00000, 0.22622);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.02394, 0.99971);
        float2 offset = local - float2(-0.30242, -0.29748);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.55135;
        float edge = 1.0 - smoothstep(0.18896, 1.03678, abs(along));
        float envelope = edge * exp2(-across * across * 22.63277);
        float shoal = smoothstep(0.28091, 0.68245, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08793;
        ore += shore * 0.46768;
        thermal -= shoal * 0.08;
    }
    // Glacier episode 2
    {
        float2 axis = float2(-0.98301, -0.18353);
        float2 offset = local - float2(0.14933, 0.40472);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11918;
        float edge = 1.0 - smoothstep(0.19230, 1.01037, abs(along));
        float envelope = edge * exp2(-across * across * 19.12723);
        float crevasse = abs(sin(across * 14.58058 + sin(along * 5.0)));
        float crack = envelope * exp2(-crevasse * 10.13195);
        rock += envelope * 0.16069 - crack * 0.17340;
        ore -= crack * 0.37904;
        thermal -= envelope * 0.13;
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
    Field field = sampleField(p, 12.75152);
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
