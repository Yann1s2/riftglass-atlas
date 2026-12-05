// Thalassa | Pelagic geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28337, 0.95833, -0.03601);
    float alignment = dot(p, center);
    if (alignment <= 0.82807) return;
    float weight = smoothstep(0.82807, 0.98, alignment);
    const float3 east = float3(0.12608, 0.00000, 0.99202);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.36969, -0.92915);
        float2 offset = local - float2(0.36159, -0.43564);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43117;
        float edge = 1.0 - smoothstep(0.20244, 0.84285, abs(along));
        float envelope = edge * exp2(-across * across * 27.74469);
        float shoal = smoothstep(0.24772, 0.72852, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15651;
        ore += shore * 0.63713;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.77153, -0.63619);
        float2 offset = local - float2(-0.23617, 0.27533);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42281;
        float edge = 1.0 - smoothstep(0.21754, 0.97912, abs(along));
        float envelope = edge * exp2(-across * across * 13.13306);
        float level = saturate(envelope + field.warp * 0.20351);
        float steps = 8.02444;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28504;
        ore += (level - bench) * 1.05733;
        thermal -= bench * 0.04;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.65457, 0.75600);
        float2 offset = local - float2(-0.35297, -0.20919);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47971;
        float radius = length(float2(along * 0.88201, across)) * 1.55311;
        float rim = exp2(-abs(radius - 0.61582) * 22.22898);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.26657);
        rock += cone * 0.43174 - core * core * 0.33188;
        ore -= cone * 0.20758;
        thermal += core * core * 0.60570 + rim * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.95545, 0.29515);
        float2 offset = local - float2(-0.01368, -0.19301);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19572;
        float edge = 1.0 - smoothstep(0.17797, 0.89387, abs(along));
        float envelope = edge * exp2(-across * across * 26.07950);
        float shoal = smoothstep(0.29862, 0.83726, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17499;
        ore += shore * 0.63634;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.32435, 0.87500, 0.35940);
    float alignment = dot(p, center);
    if (alignment <= 0.79188) return;
    float weight = smoothstep(0.79188, 0.98, alignment);
    const float3 east = float3(-0.74238, 0.00000, -0.66998);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(-0.20461, -0.97884);
        float2 offset = local - float2(-0.24981, -0.45555);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20583;
        float edge = 1.0 - smoothstep(0.18239, 0.71010, abs(along));
        float envelope = edge * exp2(-across * across * 17.77717);
        float bend = sin(along * 4.52496 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 11.08214);
        rock += spine * 0.24115;
        ore += spine * 0.30282;
        thermal += spine * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.96198, 0.27314);
        float2 offset = local - float2(0.04020, 0.42145);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26296;
        float radius = length(float2(along * 1.12700, across)) * 2.21543;
        float rim = exp2(-abs(radius - 0.64048) * 18.78643);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.70850);
        rock += cone * 0.30008 - core * core * 0.30804;
        ore -= cone * 0.23691;
        thermal += core * core * 0.80709 + rim * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.88689, 0.46199);
        float2 offset = local - float2(-0.23600, 0.34900);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20292;
        float edge = 1.0 - smoothstep(0.28532, 0.96601, abs(along));
        float envelope = edge * exp2(-across * across * 7.40752);
        float level = saturate(envelope + field.warp * 0.26561);
        float steps = 7.89748;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.25051;
        ore += (level - bench) * 2.20797;
        thermal -= bench * 0.04;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.18331, 0.98306);
        float2 offset = local - float2(-0.33095, 0.04531);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20739;
        float radius = length(float2(along * 1.24799, across)) * 1.58152;
        float rim = exp2(-abs(radius - 0.91030) * 10.02597);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.87573);
        rock += cone * 0.49028 - core * core * 0.26190;
        ore -= cone * 0.17751;
        thermal += core * core * 0.62711 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.06050, 0.79167, -0.60795);
    float alignment = dot(p, center);
    if (alignment <= 0.81446) return;
    float weight = smoothstep(0.81446, 0.98, alignment);
    const float3 east = float3(0.99508, 0.00000, 0.09903);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.99890, 0.04688);
        float2 offset = local - float2(-0.44543, -0.21163);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.45747;
        float edge = 1.0 - smoothstep(0.26603, 0.82930, abs(along));
        float envelope = edge * exp2(-across * across * 27.72156);
        float shoal = smoothstep(0.21127, 0.85865, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.22856;
        ore += shore * 0.59838;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.22220, 0.97500);
        float2 offset = local - float2(-0.10440, -0.19474);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.09346;
        float edge = 1.0 - smoothstep(0.22352, 1.03188, abs(along));
        float envelope = edge * exp2(-across * across * 25.16682);
        float level = saturate(envelope + field.warp * 0.20145);
        float steps = 3.42278;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.32355;
        ore += (level - bench) * 1.61738;
        thermal -= bench * 0.04;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.52314, 0.85225);
        float2 offset = local - float2(-0.40208, -0.27435);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44472;
        float radius = length(float2(along * 1.02904, across)) * 3.46783;
        float rim = exp2(-abs(radius - 0.59164) * 21.71343);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.88091);
        rock += cone * 0.43057 - core * core * 0.20537;
        ore -= cone * 0.44472;
        thermal += core * core * 0.87644 + rim * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.68918, 0.72459);
        float2 offset = local - float2(-0.35905, 0.11234);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51119;
        float edge = 1.0 - smoothstep(0.28727, 0.82700, abs(along));
        float envelope = edge * exp2(-across * across * 26.14073);
        float shoal = smoothstep(0.21979, 0.76599, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15125;
        ore += shore * 0.45824;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.38529, 0.70833, 0.59145);
    float alignment = dot(p, center);
    if (alignment <= 0.76544) return;
    float weight = smoothstep(0.76544, 0.98, alignment);
    const float3 east = float3(-0.83789, 0.00000, 0.54584);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.73024, -0.68319);
        float2 offset = local - float2(0.47438, -0.18597);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54470;
        float edge = 1.0 - smoothstep(0.25868, 0.81413, abs(along));
        float envelope = edge * exp2(-across * across * 12.21654);
        float shoal = smoothstep(0.22434, 0.63802, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.11994;
        ore += shore * 0.36856;
        thermal -= shoal * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.99962, 0.02775);
        float2 offset = local - float2(-0.20471, 0.33017);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.41986;
        float radius = length(float2(along * 1.17022, across)) * 4.19996;
        float rim = exp2(-abs(radius - 0.64570) * 21.03476);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.96419);
        rock += cone * 0.36204 - core * core * 0.37951;
        ore -= cone * 0.32337;
        thermal += core * core * 0.88702 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77341, 0.62500, -0.10588);
    float alignment = dot(p, center);
    if (alignment <= 0.87676) return;
    float weight = smoothstep(0.87676, 0.98, alignment);
    const float3 east = float3(0.13563, 0.00000, -0.99076);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.99232, -0.12369);
        float2 offset = local - float2(0.01932, 0.31220);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22895;
        float radius = length(float2(along * 1.11913, across)) * 3.58263;
        float rim = exp2(-abs(radius - 0.65126) * 24.86417);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.70802);
        rock += cone * 0.38722 - core * core * 0.30661;
        ore -= cone * 0.17988;
        thermal += core * core * 0.77524 + rim * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(0.78809, -0.61556);
        float2 offset = local - float2(0.43049, -0.27576);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53083;
        float edge = 1.0 - smoothstep(0.22303, 0.70653, abs(along));
        float envelope = edge * exp2(-across * across * 20.29949);
        float bend = sin(along * 3.27982 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.13268);
        rock += spine * 0.25217;
        ore += spine * 0.19960;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.73941, 0.54167, -0.39983);
    float alignment = dot(p, center);
    if (alignment <= 0.77887) return;
    float weight = smoothstep(0.77887, 0.98, alignment);
    const float3 east = float3(0.47565, 0.00000, 0.87963);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.01252, 0.99992);
        float2 offset = local - float2(-0.08909, -0.46804);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38774;
        float edge = 1.0 - smoothstep(0.13611, 0.71515, abs(along));
        float envelope = edge * exp2(-across * across * 23.11332);
        float shoal = smoothstep(0.25208, 0.73374, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.16928;
        ore += shore * 0.38486;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.96425, -0.26500);
        float2 offset = local - float2(-0.21306, -0.31634);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64494;
        float edge = 1.0 - smoothstep(0.12612, 0.92840, abs(along));
        float envelope = edge * exp2(-across * across * 17.18705);
        float shoal = smoothstep(0.21655, 0.75063, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.15495;
        ore += shore * 0.33737;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.28397, 0.45833, 0.84219);
    float alignment = dot(p, center);
    if (alignment <= 0.83899) return;
    float weight = smoothstep(0.83899, 0.98, alignment);
    const float3 east = float3(-0.94758, 0.00000, -0.31951);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.59056, 0.80699);
        float2 offset = local - float2(0.06925, 0.36381);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15607;
        float radius = length(float2(along * 1.19457, across)) * 3.19917;
        float rim = exp2(-abs(radius - 0.91781) * 9.02360);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.96804);
        rock += cone * 0.40393 - core * core * 0.33098;
        ore -= cone * 0.32442;
        thermal += core * core * 0.44143 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.82115, 0.57071);
        float2 offset = local - float2(0.20763, 0.35586);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15207;
        float radius = length(float2(along * 1.28833, across)) * 3.42006;
        float rim = exp2(-abs(radius - 0.66788) * 17.83367);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.34145);
        rock += cone * 0.51146 - core * core * 0.25174;
        ore -= cone * 0.38306;
        thermal += core * core * 0.74505 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.31781, 0.37500, -0.87085);
    float alignment = dot(p, center);
    if (alignment <= 0.80607) return;
    float weight = smoothstep(0.80607, 0.98, alignment);
    const float3 east = float3(0.93940, 0.00000, -0.34282);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.78404, -0.62071);
        float2 offset = local - float2(-0.08204, -0.09724);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17826;
        float edge = 1.0 - smoothstep(0.21585, 0.75347, abs(along));
        float envelope = edge * exp2(-across * across * 8.55202);
        float shoal = smoothstep(0.22387, 0.87364, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.16696;
        ore += shore * 0.32561;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(0.26417, 0.96447);
        float2 offset = local - float2(-0.17706, 0.15763);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14392;
        float edge = 1.0 - smoothstep(0.18654, 0.86400, abs(along));
        float envelope = edge * exp2(-across * across * 12.61103);
        float level = saturate(envelope + field.warp * 0.34236);
        float steps = 5.75252;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21699;
        ore += (level - bench) * 1.68876;
        thermal -= bench * 0.04;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.38780, -0.92174);
        float2 offset = local - float2(-0.34174, -0.19467);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23283;
        float radius = length(float2(along * 1.21309, across)) * 2.10649;
        float rim = exp2(-abs(radius - 0.59493) * 18.72729);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.24299);
        rock += cone * 0.30437 - core * core * 0.29767;
        ore -= cone * 0.36079;
        thermal += core * core * 0.88145 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.85465, 0.29167, 0.42953);
    float alignment = dot(p, center);
    if (alignment <= 0.87383) return;
    float weight = smoothstep(0.87383, 0.98, alignment);
    const float3 east = float3(-0.44906, 0.00000, 0.89350);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.43893, 0.89852);
        float2 offset = local - float2(0.46593, -0.04753);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33073;
        float radius = length(float2(along * 1.20610, across)) * 3.09667;
        float rim = exp2(-abs(radius - 0.91409) * 29.63493);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.12582);
        rock += cone * 0.53661 - core * core * 0.39660;
        ore -= cone * 0.23133;
        thermal += core * core * 0.76705 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.97772, 0.20990);
        float2 offset = local - float2(-0.15283, 0.22974);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40540;
        float radius = length(float2(along * 1.21894, across)) * 4.03938;
        float rim = exp2(-abs(radius - 0.57578) * 19.50154);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.31064);
        rock += cone * 0.46440 - core * core * 0.18550;
        ore -= cone * 0.17426;
        thermal += core * core * 0.68775 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.91300, -0.40796);
        float2 offset = local - float2(-0.36207, 0.08972);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48245;
        float radius = length(float2(along * 1.25288, across)) * 2.09938;
        float rim = exp2(-abs(radius - 0.59246) * 20.77052);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.62509);
        rock += cone * 0.41945 - core * core * 0.22359;
        ore -= cone * 0.40200;
        thermal += core * core * 0.86620 + rim * 0.08;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.98817, -0.15338);
        float2 offset = local - float2(0.31572, -0.33810);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28299;
        float edge = 1.0 - smoothstep(0.23836, 0.93009, abs(along));
        float envelope = edge * exp2(-across * across * 22.55851);
        float level = saturate(envelope + field.warp * 0.14287);
        float steps = 3.03662;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.23956;
        ore += (level - bench) * 1.85653;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.91697, 0.20833, 0.34023);
    float alignment = dot(p, center);
    if (alignment <= 0.87846) return;
    float weight = smoothstep(0.87846, 0.98, alignment);
    const float3 east = float3(-0.34787, 0.00000, -0.93754);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.88392, -0.46763);
        float2 offset = local - float2(-0.00080, -0.06700);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39149;
        float radius = length(float2(along * 0.89099, across)) * 2.39184;
        float rim = exp2(-abs(radius - 0.75417) * 29.46292);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.68682);
        rock += cone * 0.33881 - core * core * 0.26735;
        ore -= cone * 0.38390;
        thermal += core * core * 0.43482 + rim * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.87310, -0.48754);
        float2 offset = local - float2(-0.42147, 0.11980);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35326;
        float edge = 1.0 - smoothstep(0.15309, 0.65489, abs(along));
        float envelope = edge * exp2(-across * across * 25.71517);
        float shoal = smoothstep(0.28031, 0.71031, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25167;
        ore += shore * 0.34239;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.50047, 0.12500, -0.85668);
    float alignment = dot(p, center);
    if (alignment <= 0.82941) return;
    float weight = smoothstep(0.82941, 0.98, alignment);
    const float3 east = float3(0.86345, 0.00000, 0.50443);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.58161, -0.81346);
        float2 offset = local - float2(-0.42874, -0.10966);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58727;
        float edge = 1.0 - smoothstep(0.26552, 0.86383, abs(along));
        float envelope = edge * exp2(-across * across * 19.40882);
        float bend = sin(along * 7.24874 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.47680);
        rock += spine * 0.34246;
        ore += spine * 0.18120;
        thermal += spine * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.98329, -0.18204);
        float2 offset = local - float2(0.30754, -0.21077);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28179;
        float edge = 1.0 - smoothstep(0.21200, 0.77160, abs(along));
        float envelope = edge * exp2(-across * across * 22.78029);
        float shoal = smoothstep(0.23760, 0.59555, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21254;
        ore += shore * 0.49494;
        thermal -= shoal * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.90665, -0.42187);
        float2 offset = local - float2(-0.15479, -0.24573);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50741;
        float radius = length(float2(along * 1.29568, across)) * 3.91946;
        float rim = exp2(-abs(radius - 0.76694) * 11.17932);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.21920);
        rock += cone * 0.35757 - core * core * 0.22858;
        ore -= cone * 0.21584;
        thermal += core * core * 0.44412 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.30890, 0.04167, 0.95018);
    float alignment = dot(p, center);
    if (alignment <= 0.82850) return;
    float weight = smoothstep(0.82850, 0.98, alignment);
    const float3 east = float3(-0.95101, 0.00000, 0.30917);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.85450, -0.51945);
        float2 offset = local - float2(-0.04504, -0.15505);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46516;
        float edge = 1.0 - smoothstep(0.12556, 0.75096, abs(along));
        float envelope = edge * exp2(-across * across * 22.15839);
        float level = saturate(envelope + field.warp * 0.18952);
        float steps = 6.86844;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.21383;
        ore += (level - bench) * 1.47590;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.98806, -0.15405);
        float2 offset = local - float2(-0.34747, 0.19524);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27695;
        float edge = 1.0 - smoothstep(0.17058, 0.95878, abs(along));
        float envelope = edge * exp2(-across * across * 9.41297);
        float bend = sin(along * 5.30482 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.04542);
        rock += spine * 0.37580;
        ore += spine * 0.20929;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.87259, -0.04167, -0.48668);
    float alignment = dot(p, center);
    if (alignment <= 0.78123) return;
    float weight = smoothstep(0.78123, 0.98, alignment);
    const float3 east = float3(0.48710, 0.00000, -0.87335);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.71091, -0.70328);
        float2 offset = local - float2(0.09580, 0.08100);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54123;
        float edge = 1.0 - smoothstep(0.14751, 0.85691, abs(along));
        float envelope = edge * exp2(-across * across * 9.85147);
        float level = saturate(envelope + field.warp * 0.13293);
        float steps = 5.22855;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.31518;
        ore += (level - bench) * 2.16476;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.82439, 0.56602);
        float2 offset = local - float2(-0.03717, 0.12509);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.25008;
        float edge = 1.0 - smoothstep(0.13430, 0.63008, abs(along));
        float envelope = edge * exp2(-across * across * 14.61649);
        float bend = sin(along * 6.99810 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 6.04741);
        rock += spine * 0.18936;
        ore += spine * 0.28210;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.93713, -0.12500, -0.32582);
    float alignment = dot(p, center);
    if (alignment <= 0.79632) return;
    float weight = smoothstep(0.79632, 0.98, alignment);
    const float3 east = float3(0.32840, 0.00000, 0.94454);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.71270, 0.70147);
        float2 offset = local - float2(-0.01159, 0.40616);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22157;
        float edge = 1.0 - smoothstep(0.12820, 0.91079, abs(along));
        float envelope = edge * exp2(-across * across * 21.00809);
        float shoal = smoothstep(0.19448, 0.69223, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.12027;
        ore += shore * 0.62894;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.93895, 0.34404);
        float2 offset = local - float2(-0.44115, 0.28987);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34314;
        float edge = 1.0 - smoothstep(0.26118, 1.02689, abs(along));
        float envelope = edge * exp2(-across * across * 21.21661);
        float level = saturate(envelope + field.warp * 0.22347);
        float steps = 6.04387;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.28197;
        ore += (level - bench) * 1.01239;
        thermal -= bench * 0.04;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.95301, 0.30295);
        float2 offset = local - float2(-0.42423, 0.00307);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54362;
        float radius = length(float2(along * 1.07161, across)) * 2.20135;
        float rim = exp2(-abs(radius - 0.67138) * 29.46542);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.83886);
        rock += cone * 0.48670 - core * core * 0.33777;
        ore -= cone * 0.11267;
        thermal += core * core * 0.58347 + rim * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.84939, -0.52777);
        float2 offset = local - float2(-0.07235, 0.45886);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63442;
        float edge = 1.0 - smoothstep(0.17723, 1.00162, abs(along));
        float envelope = edge * exp2(-across * across * 8.77303);
        float shoal = smoothstep(0.18783, 0.89339, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.08526;
        ore += shore * 0.45001;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.62828, -0.20833, 0.74958);
    float alignment = dot(p, center);
    if (alignment <= 0.78899) return;
    float weight = smoothstep(0.78899, 0.98, alignment);
    const float3 east = float3(-0.76639, 0.00000, -0.64237);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.79043, -0.61255);
        float2 offset = local - float2(0.21445, 0.05611);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12925;
        float edge = 1.0 - smoothstep(0.24061, 0.80169, abs(along));
        float envelope = edge * exp2(-across * across * 9.94523);
        float shoal = smoothstep(0.25664, 0.69739, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.20146;
        ore += shore * 0.33347;
        thermal -= shoal * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.88437, -0.46679);
        float2 offset = local - float2(-0.06440, 0.10562);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62954;
        float edge = 1.0 - smoothstep(0.20460, 0.92345, abs(along));
        float envelope = edge * exp2(-across * across * 11.42260);
        float shoal = smoothstep(0.27992, 0.61156, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.22663;
        ore += shore * 0.70853;
        thermal -= shoal * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.22607, -0.97411);
        float2 offset = local - float2(0.45002, 0.21544);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.57628;
        float edge = 1.0 - smoothstep(0.22751, 0.79862, abs(along));
        float envelope = edge * exp2(-across * across * 11.65708);
        float bend = sin(along * 5.16251 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 7.87421);
        rock += spine * 0.35836;
        ore += spine * 0.16693;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.15732, -0.29167, -0.94349);
    float alignment = dot(p, center);
    if (alignment <= 0.80978) return;
    float weight = smoothstep(0.80978, 0.98, alignment);
    const float3 east = float3(0.98638, 0.00000, -0.16447);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.37973, -0.92510);
        float2 offset = local - float2(-0.09046, -0.32668);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47076;
        float edge = 1.0 - smoothstep(0.25734, 1.01039, abs(along));
        float envelope = edge * exp2(-across * across * 19.59575);
        float level = saturate(envelope + field.warp * 0.18704);
        float steps = 7.66949;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14734;
        ore += (level - bench) * 1.57477;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.96626, -0.25756);
        float2 offset = local - float2(0.04668, 0.44346);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21397;
        float edge = 1.0 - smoothstep(0.17935, 0.99044, abs(along));
        float envelope = edge * exp2(-across * across * 17.44655);
        float shoal = smoothstep(0.31535, 0.76420, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.17262;
        ore += shore * 0.34544;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 3
    {
        float2 axis = float2(0.89668, -0.44267);
        float2 offset = local - float2(0.14266, -0.21929);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47836;
        float edge = 1.0 - smoothstep(0.16069, 0.89777, abs(along));
        float envelope = edge * exp2(-across * across * 14.89759);
        float level = saturate(envelope + field.warp * 0.20012);
        float steps = 3.69305;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19677;
        ore += (level - bench) * 1.67251;
        thermal -= bench * 0.04;
    }
    // Terrace episode 4
    {
        float2 axis = float2(0.77332, 0.63402);
        float2 offset = local - float2(-0.13671, -0.29946);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51417;
        float edge = 1.0 - smoothstep(0.25802, 0.77357, abs(along));
        float envelope = edge * exp2(-across * across * 22.88781);
        float level = saturate(envelope + field.warp * 0.25755);
        float steps = 8.12684;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.14367;
        ore += (level - bench) * 1.23341;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.73567, -0.37500, 0.56407);
    float alignment = dot(p, center);
    if (alignment <= 0.81270) return;
    float weight = smoothstep(0.81270, 0.98, alignment);
    const float3 east = float3(-0.60847, 0.00000, 0.79358);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.99942, 0.03415);
        float2 offset = local - float2(-0.43574, 0.23161);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.19903;
        float edge = 1.0 - smoothstep(0.15429, 0.95240, abs(along));
        float envelope = edge * exp2(-across * across * 15.76257);
        float shoal = smoothstep(0.22513, 0.76754, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.19688;
        ore += shore * 0.44919;
        thermal -= shoal * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.82580, 0.56396);
        float2 offset = local - float2(0.04384, 0.37737);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15961;
        float radius = length(float2(along * 1.28328, across)) * 2.02330;
        float rim = exp2(-abs(radius - 0.81038) * 25.97533);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.98862);
        rock += cone * 0.41817 - core * core * 0.37748;
        ore -= cone * 0.11849;
        thermal += core * core * 0.71287 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.87742, -0.45833, 0.14165);
    float alignment = dot(p, center);
    if (alignment <= 0.79193) return;
    float weight = smoothstep(0.79193, 0.98, alignment);
    const float3 east = float3(-0.15938, 0.00000, -0.98722);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(-0.75670, 0.65376);
        float2 offset = local - float2(0.24909, -0.15344);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.21802;
        float edge = 1.0 - smoothstep(0.12933, 0.98892, abs(along));
        float envelope = edge * exp2(-across * across * 23.23245);
        float shoal = smoothstep(0.23910, 0.85070, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.14219;
        ore += shore * 0.42536;
        thermal -= shoal * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.96029, -0.27900);
        float2 offset = local - float2(0.11333, -0.32689);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26407;
        float edge = 1.0 - smoothstep(0.16419, 0.71839, abs(along));
        float envelope = edge * exp2(-across * across * 8.56972);
        float level = saturate(envelope + field.warp * 0.33705);
        float steps = 8.86438;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.33306;
        ore += (level - bench) * 1.91419;
        thermal -= bench * 0.04;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.92906, 0.36993);
        float2 offset = local - float2(-0.10639, -0.27301);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54221;
        float radius = length(float2(along * 1.13264, across)) * 1.63432;
        float rim = exp2(-abs(radius - 0.57151) * 18.00133);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.42207);
        rock += cone * 0.37025 - core * core * 0.39214;
        ore -= cone * 0.44070;
        thermal += core * core * 0.51937 + rim * 0.08;
    }
    // Terrace episode 4
    {
        float2 axis = float2(-0.96345, -0.26789);
        float2 offset = local - float2(-0.10993, 0.21401);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52059;
        float edge = 1.0 - smoothstep(0.15883, 0.94993, abs(along));
        float envelope = edge * exp2(-across * across * 28.91587);
        float level = saturate(envelope + field.warp * 0.22216);
        float steps = 8.53047;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.29530;
        ore += (level - bench) * 1.55018;
        thermal -= bench * 0.04;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60855, -0.54167, -0.57989);
    float alignment = dot(p, center);
    if (alignment <= 0.86749) return;
    float weight = smoothstep(0.86749, 0.98, alignment);
    const float3 east = float3(0.68985, 0.00000, 0.72395);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Shelf episode 1
    {
        float2 axis = float2(0.37868, 0.92553);
        float2 offset = local - float2(0.27472, 0.22991);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.51526;
        float edge = 1.0 - smoothstep(0.17218, 0.98222, abs(along));
        float envelope = edge * exp2(-across * across * 21.39811);
        float shoal = smoothstep(0.31340, 0.77651, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.22533;
        ore += shore * 0.53496;
        thermal -= shoal * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.53043, 0.84773);
        float2 offset = local - float2(-0.00081, -0.25932);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29102;
        float radius = length(float2(along * 0.90686, across)) * 4.05062;
        float rim = exp2(-abs(radius - 0.59662) * 14.97143);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.81643);
        rock += cone * 0.49440 - core * core * 0.32992;
        ore -= cone * 0.12048;
        thermal += core * core * 0.47065 + rim * 0.08;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.43333, 0.90123);
        float2 offset = local - float2(-0.47869, 0.09903);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44912;
        float edge = 1.0 - smoothstep(0.27950, 1.02799, abs(along));
        float envelope = edge * exp2(-across * across * 9.91883);
        float bend = sin(along * 3.52349 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.75702);
        rock += spine * 0.23845;
        ore += spine * 0.20842;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.01488, -0.62500, 0.78048);
    float alignment = dot(p, center);
    if (alignment <= 0.76545) return;
    float weight = smoothstep(0.76545, 0.98, alignment);
    const float3 east = float3(-0.99982, 0.00000, 0.01906);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.40760, 0.91316);
        float2 offset = local - float2(-0.27103, -0.35451);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33349;
        float edge = 1.0 - smoothstep(0.25314, 0.86153, abs(along));
        float envelope = edge * exp2(-across * across * 11.09984);
        float bend = sin(along * 6.06340 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 14.07283);
        rock += spine * 0.17445;
        ore += spine * 0.19667;
        thermal += spine * 0.08;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.99986, 0.01688);
        float2 offset = local - float2(-0.07748, 0.43374);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.14026;
        float edge = 1.0 - smoothstep(0.14425, 0.95406, abs(along));
        float envelope = edge * exp2(-across * across * 11.08616);
        float bend = sin(along * 6.39974 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 10.45936);
        rock += spine * 0.25770;
        ore += spine * 0.26663;
        thermal += spine * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.99575, 0.09211);
        float2 offset = local - float2(-0.06695, 0.24470);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28463;
        float radius = length(float2(along * 1.29372, across)) * 3.55022;
        float rim = exp2(-abs(radius - 0.66830) * 29.32613);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.44047);
        rock += cone * 0.49981 - core * core * 0.20862;
        ore -= cone * 0.30105;
        thermal += core * core * 0.57524 + rim * 0.08;
    }
    // Shelf episode 4
    {
        float2 axis = float2(-0.95647, 0.29182);
        float2 offset = local - float2(-0.27929, 0.43715);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46704;
        float edge = 1.0 - smoothstep(0.24342, 0.92482, abs(along));
        float envelope = edge * exp2(-across * across * 18.24796);
        float shoal = smoothstep(0.22614, 0.68554, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.23906;
        ore += shore * 0.30813;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.45024, -0.70833, -0.54365);
    float alignment = dot(p, center);
    if (alignment <= 0.77910) return;
    float weight = smoothstep(0.77910, 0.98, alignment);
    const float3 east = float3(0.77017, 0.00000, -0.63784);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fold episode 1
    {
        float2 axis = float2(0.91915, -0.39390);
        float2 offset = local - float2(0.19859, 0.46277);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34904;
        float edge = 1.0 - smoothstep(0.23956, 0.96732, abs(along));
        float envelope = edge * exp2(-across * across * 17.73419);
        float bend = sin(along * 4.75184 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 8.98814);
        rock += spine * 0.16579;
        ore += spine * 0.26866;
        thermal += spine * 0.08;
    }
    // Terrace episode 2
    {
        float2 axis = float2(-0.92219, -0.38673);
        float2 offset = local - float2(-0.08723, -0.09742);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.33734;
        float edge = 1.0 - smoothstep(0.26958, 1.04455, abs(along));
        float envelope = edge * exp2(-across * across * 27.26057);
        float level = saturate(envelope + field.warp * 0.29391);
        float steps = 8.20246;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.19150;
        ore += (level - bench) * 1.30127;
        thermal -= bench * 0.04;
    }
    // Fold episode 3
    {
        float2 axis = float2(-0.35838, -0.93358);
        float2 offset = local - float2(0.34327, -0.25023);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.60217;
        float edge = 1.0 - smoothstep(0.14728, 0.80894, abs(along));
        float envelope = edge * exp2(-across * across * 21.27405);
        float bend = sin(along * 4.87688 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 16.32987);
        rock += spine * 0.17627;
        ore += spine * 0.21190;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60345, -0.79167, 0.09543);
    float alignment = dot(p, center);
    if (alignment <= 0.86509) return;
    float weight = smoothstep(0.86509, 0.98, alignment);
    const float3 east = float3(-0.15619, 0.00000, 0.98773);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.93920, -0.34338);
        float2 offset = local - float2(-0.31834, -0.07190);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50815;
        float radius = length(float2(along * 0.91056, across)) * 4.12049;
        float rim = exp2(-abs(radius - 0.89277) * 10.51235);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.84371);
        rock += cone * 0.37099 - core * core * 0.26466;
        ore -= cone * 0.20948;
        thermal += core * core * 0.89690 + rim * 0.08;
    }
    // Shelf episode 2
    {
        float2 axis = float2(0.11959, 0.99282);
        float2 offset = local - float2(-0.42967, 0.00826);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.35072;
        float edge = 1.0 - smoothstep(0.13937, 1.02631, abs(along));
        float envelope = edge * exp2(-across * across * 7.70233);
        float shoal = smoothstep(0.33776, 0.64074, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.25278;
        ore += shore * 0.68369;
        thermal -= shoal * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.36789, -0.87500, 0.31469);
    float alignment = dot(p, center);
    if (alignment <= 0.78353) return;
    float weight = smoothstep(0.78353, 0.98, alignment);
    const float3 east = float3(-0.65003, 0.00000, -0.75991);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(-0.57527, 0.81797);
        float2 offset = local - float2(-0.05391, -0.39712);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26120;
        float edge = 1.0 - smoothstep(0.16283, 0.90372, abs(along));
        float envelope = edge * exp2(-across * across * 20.54601);
        float level = saturate(envelope + field.warp * 0.22588);
        float steps = 7.89239;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.17867;
        ore += (level - bench) * 1.24677;
        thermal -= bench * 0.04;
    }
    // Fold episode 2
    {
        float2 axis = float2(-0.23252, 0.97259);
        float2 offset = local - float2(0.43569, 0.47487);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30827;
        float edge = 1.0 - smoothstep(0.16443, 0.79927, abs(along));
        float envelope = edge * exp2(-across * across * 25.72995);
        float bend = sin(along * 3.20403 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 12.89272);
        rock += spine * 0.18240;
        ore += spine * 0.27177;
        thermal += spine * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.87850, 0.47775);
        float2 offset = local - float2(0.37056, 0.05421);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20878;
        float radius = length(float2(along * 1.21303, across)) * 2.70753;
        float rim = exp2(-abs(radius - 0.82113) * 28.41184);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.00129);
        rock += cone * 0.31232 - core * core * 0.40962;
        ore -= cone * 0.32072;
        thermal += core * core * 0.64920 + rim * 0.08;
    }
    // Fold episode 4
    {
        float2 axis = float2(0.86270, -0.50571);
        float2 offset = local - float2(0.38586, 0.35383);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10062;
        float edge = 1.0 - smoothstep(0.17784, 0.99670, abs(along));
        float envelope = edge * exp2(-across * across * 9.35557);
        float bend = sin(along * 7.54881 + field.strata * 2.0);
        float spine = envelope * exp2(-abs(across + bend * 0.11) * 15.83309);
        rock += spine * 0.16132;
        ore += spine * 0.20253;
        thermal += spine * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.08798, -0.95833, -0.27177);
    float alignment = dot(p, center);
    if (alignment <= 0.84583) return;
    float weight = smoothstep(0.84583, 0.98, alignment);
    const float3 east = float3(0.95138, 0.00000, 0.30800);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Terrace episode 1
    {
        float2 axis = float2(0.83051, -0.55701);
        float2 offset = local - float2(-0.36480, 0.34749);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.30761;
        float edge = 1.0 - smoothstep(0.25794, 0.84763, abs(along));
        float envelope = edge * exp2(-across * across * 20.39294);
        float level = saturate(envelope + field.warp * 0.25363);
        float steps = 3.88982;
        float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;
        rock += bench * 0.16321;
        ore += (level - bench) * 1.23797;
        thermal -= bench * 0.04;
    }
    // Shelf episode 2
    {
        float2 axis = float2(-0.50885, 0.86086);
        float2 offset = local - float2(0.35954, 0.30311);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34219;
        float edge = 1.0 - smoothstep(0.21253, 0.88473, abs(along));
        float envelope = edge * exp2(-across * across * 17.04168);
        float shoal = smoothstep(0.25334, 0.76135, envelope + field.warp);
        float shore = max(0.0, envelope - shoal);
        rock += shoal * 0.21967;
        ore += shore * 0.68449;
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
    Field field = sampleField(p, 21.10201);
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
