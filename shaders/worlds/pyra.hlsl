// Pyra | Volcanic geology. Rebuild with tools/provinces.py.
#include "../core/terrain.hlsl"

void province01(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.28358, 0.95833, 0.03433);
    float alignment = dot(p, center);
    if (alignment <= 0.83974) return;
    float weight = smoothstep(0.83974, 0.98, alignment);
    const float3 east = float3(-0.12019, 0.00000, 0.99275);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.74641, 0.66549);
        float2 offset = local - float2(-0.32237, 0.15402);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.64511;
        float radius = length(float2(along * 0.87301, across)) * 2.72579;
        float rim = exp2(-abs(radius - 0.64586) * 27.46313);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.28200);
        rock += cone * 0.46663 - core * core * 0.18499;
        ore -= cone * 0.25741;
        thermal += core * core * 0.45610 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.53867, 0.84252);
        float2 offset = local - float2(-0.19163, 0.41602);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59228;
        float edge = 1.0 - smoothstep(0.13973, 0.98764, abs(along));
        float envelope = edge * exp2(-across * across * 27.72283);
        float seam = edge * exp2(-abs(across) * 51.62619);
        float slip = tanh(across * 17.59459) * envelope;
        rock += slip * 0.18341 - seam * 0.14760;
        ore += seam * 0.24333;
        thermal += seam * 0.31509;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.99463, -0.10353);
        float2 offset = local - float2(0.13457, -0.05547);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48004;
        float radius = length(float2(along * 1.20195, across)) * 3.10465;
        float rim = exp2(-abs(radius - 0.92795) * 28.37769);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.43466);
        rock += cone * 0.56442 - core * core * 0.41960;
        ore -= cone * 0.43156;
        thermal += core * core * 0.45408 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.36858, -0.92959);
        float2 offset = local - float2(0.19384, 0.16300);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46335;
        float radius = length(float2(along * 0.85764, across)) * 3.59688;
        float rim = exp2(-abs(radius - 0.63552) * 8.32705);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.44114);
        rock += cone * 0.40067 - core * core * 0.29465;
        ore -= cone * 0.15686;
        thermal += core * core * 0.57620 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province02(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.37202, 0.87500, 0.30979);
    float alignment = dot(p, center);
    if (alignment <= 0.77361) return;
    float weight = smoothstep(0.77361, 0.98, alignment);
    const float3 east = float3(-0.63991, 0.00000, -0.76845);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.63689, 0.77096);
        float2 offset = local - float2(0.46038, 0.19263);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62904;
        float radius = length(float2(along * 0.95438, across)) * 1.98000;
        float rim = exp2(-abs(radius - 0.84881) * 17.40041);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.08842 - core * 0.32816;
        ore += rim * 0.28528 + core * field.grain * 0.08;
        thermal -= core * 0.12192;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.56913, 0.82225);
        float2 offset = local - float2(0.06768, -0.35842);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.63691;
        float edge = 1.0 - smoothstep(0.16116, 0.67125, abs(along));
        float envelope = edge * exp2(-across * across * 10.33642);
        float seam = edge * exp2(-abs(across) * 49.33723);
        float slip = tanh(across * 17.80752) * envelope;
        rock += slip * 0.12273 - seam * 0.22291;
        ore += seam * 0.56372;
        thermal += seam * 0.57982;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.91163, -0.41102);
        float2 offset = local - float2(-0.35155, -0.15058);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.18562;
        float edge = 1.0 - smoothstep(0.21924, 0.76478, abs(along));
        float envelope = edge * exp2(-across * across * 26.98158);
        float seam = edge * exp2(-abs(across) * 19.79183);
        float slip = tanh(across * 10.24472) * envelope;
        rock += slip * 0.17862 - seam * 0.11759;
        ore += seam * 0.24275;
        thermal += seam * 0.42497;
    }
    // Vent episode 4
    {
        float2 axis = float2(-0.54670, -0.83733);
        float2 offset = local - float2(0.16446, 0.28091);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32843;
        float radius = length(float2(along * 0.92009, across)) * 1.66164;
        float rim = exp2(-abs(radius - 0.59840) * 28.93921);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.71380);
        rock += cone * 0.31160 - core * core * 0.21334;
        ore -= cone * 0.13358;
        thermal += core * core * 0.50623 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province03(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.04062, 0.79167, -0.60960);
    float alignment = dot(p, center);
    if (alignment <= 0.85728) return;
    float weight = smoothstep(0.85728, 0.98, alignment);
    const float3 east = float3(0.99779, 0.00000, 0.06648);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.71229, -0.70189);
        float2 offset = local - float2(-0.47876, 0.10599);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52632;
        float radius = length(float2(along * 1.07480, across)) * 2.05194;
        float rim = exp2(-abs(radius - 0.79809) * 11.73246);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.19817);
        rock += cone * 0.58479 - core * core * 0.18304;
        ore -= cone * 0.28837;
        thermal += core * core * 0.53010 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.82662, -0.56276);
        float2 offset = local - float2(-0.19390, -0.42459);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58567;
        float radius = length(float2(along * 0.89516, across)) * 3.43659;
        float rim = exp2(-abs(radius - 0.82380) * 11.67786);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.27764);
        rock += cone * 0.44176 - core * core * 0.23735;
        ore -= cone * 0.14009;
        thermal += core * core * 0.69303 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.72501, 0.68874);
        float2 offset = local - float2(-0.22230, -0.23830);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61856;
        float radius = length(float2(along * 1.21214, across)) * 3.40792;
        float rim = exp2(-abs(radius - 0.65269) * 11.34864);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.05377);
        rock += cone * 0.49748 - core * core * 0.34403;
        ore -= cone * 0.21592;
        thermal += core * core * 0.74530 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(0.99910, -0.04237);
        float2 offset = local - float2(-0.23338, -0.30395);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28496;
        float radius = length(float2(along * 1.11112, across)) * 3.54668;
        float rim = exp2(-abs(radius - 0.91051) * 29.89062);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.60492);
        rock += cone * 0.51374 - core * core * 0.26927;
        ore -= cone * 0.29793;
        thermal += core * core * 0.79230 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province04(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.39916, 0.70833, 0.58218);
    float alignment = dot(p, center);
    if (alignment <= 0.85014) return;
    float weight = smoothstep(0.85014, 0.98, alignment);
    const float3 east = float3(-0.82476, 0.00000, 0.56548);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.99485, -0.10131);
        float2 offset = local - float2(0.15129, -0.26092);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39414;
        float radius = length(float2(along * 0.84912, across)) * 1.82492;
        float rim = exp2(-abs(radius - 0.55443) * 13.65923);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.85096);
        rock += cone * 0.32875 - core * core * 0.34481;
        ore -= cone * 0.18613;
        thermal += core * core * 0.77245 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.17654, 0.98429);
        float2 offset = local - float2(0.22036, -0.15347);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40506;
        float radius = length(float2(along * 1.18412, across)) * 3.11521;
        float rim = exp2(-abs(radius - 0.77623) * 21.99305);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.97084);
        rock += cone * 0.39752 - core * core * 0.27165;
        ore -= cone * 0.40216;
        thermal += core * core * 0.63040 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province05(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.77289, 0.62500, -0.10965);
    float alignment = dot(p, center);
    if (alignment <= 0.87394) return;
    float weight = smoothstep(0.87394, 0.98, alignment);
    const float3 east = float3(0.14046, 0.00000, -0.99009);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(-0.99899, 0.04491);
        float2 offset = local - float2(0.35662, -0.34105);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54163;
        float edge = 1.0 - smoothstep(0.22583, 0.76370, abs(along));
        float envelope = edge * exp2(-across * across * 24.26850);
        float seam = edge * exp2(-abs(across) * 25.52945);
        float slip = tanh(across * 16.64992) * envelope;
        rock += slip * 0.15246 - seam * 0.13921;
        ore += seam * 0.53803;
        thermal += seam * 0.46372;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.66446, 0.74732);
        float2 offset = local - float2(-0.31880, 0.29879);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.29529;
        float radius = length(float2(along * 1.21642, across)) * 2.00795;
        float rim = exp2(-abs(radius - 0.89826) * 30.35969);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15662 - core * 0.21844;
        ore += rim * 0.24989 + core * field.grain * 0.08;
        thermal -= core * 0.03729;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.33705, -0.94149);
        float2 offset = local - float2(0.00135, -0.43210);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12664;
        float edge = 1.0 - smoothstep(0.25869, 0.66419, abs(along));
        float envelope = edge * exp2(-across * across * 14.87300);
        float seam = edge * exp2(-abs(across) * 24.60765);
        float slip = tanh(across * 18.43789) * envelope;
        rock += slip * 0.15371 - seam * 0.18186;
        ore += seam * 0.34390;
        thermal += seam * 0.36399;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province06(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.74052, 0.54167, -0.39777);
    float alignment = dot(p, center);
    if (alignment <= 0.78107) return;
    float weight = smoothstep(0.78107, 0.98, alignment);
    const float3 east = float3(0.47320, 0.00000, 0.88095);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.01654, 0.99986);
        float2 offset = local - float2(0.02803, -0.39680);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.59410;
        float radius = length(float2(along * 1.20771, across)) * 3.91645;
        float rim = exp2(-abs(radius - 0.75131) * 27.56958);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.63095);
        rock += cone * 0.28841 - core * core * 0.30355;
        ore -= cone * 0.44465;
        thermal += core * core * 0.69734 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.94008, -0.34095);
        float2 offset = local - float2(-0.40599, 0.23222);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16614;
        float radius = length(float2(along * 1.05304, across)) * 3.57815;
        float rim = exp2(-abs(radius - 0.82369) * 19.18255);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14797 - core * 0.16418;
        ore += rim * 0.29026 + core * field.grain * 0.08;
        thermal -= core * 0.08999;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.51842, 0.85513);
        float2 offset = local - float2(0.29548, 0.39358);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36967;
        float radius = length(float2(along * 1.25250, across)) * 3.24374;
        float rim = exp2(-abs(radius - 0.67139) * 27.98780);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.95226);
        rock += cone * 0.33330 - core * core * 0.30314;
        ore -= cone * 0.29248;
        thermal += core * core * 0.76352 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(-0.33099, -0.94363);
        float2 offset = local - float2(0.11537, -0.35458);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38568;
        float radius = length(float2(along * 0.86773, across)) * 2.91410;
        float rim = exp2(-abs(radius - 0.81907) * 21.22130);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.26016);
        rock += cone * 0.56719 - core * core * 0.20332;
        ore -= cone * 0.28554;
        thermal += core * core * 0.90433 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province07(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.16465, 0.45833, 0.87340);
    float alignment = dot(p, center);
    if (alignment <= 0.86713) return;
    float weight = smoothstep(0.86713, 0.98, alignment);
    const float3 east = float3(-0.98269, 0.00000, -0.18525);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.92016, 0.39154);
        float2 offset = local - float2(0.22448, 0.38346);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.39511;
        float radius = length(float2(along * 0.83086, across)) * 3.96480;
        float rim = exp2(-abs(radius - 0.60129) * 17.07287);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.54151);
        rock += cone * 0.52929 - core * core * 0.23928;
        ore -= cone * 0.18119;
        thermal += core * core * 0.73715 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.84306, -0.53782);
        float2 offset = local - float2(-0.44404, 0.14221);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50662;
        float radius = length(float2(along * 1.24386, across)) * 2.64041;
        float rim = exp2(-abs(radius - 0.76716) * 13.37378);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.17588 - core * 0.25473;
        ore += rim * 0.28074 + core * field.grain * 0.08;
        thermal -= core * 0.12067;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province08(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.39796, 0.37500, -0.83726);
    float alignment = dot(p, center);
    if (alignment <= 0.83033) return;
    float weight = smoothstep(0.83033, 0.98, alignment);
    const float3 east = float3(0.90317, 0.00000, -0.42929);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.73735, 0.67551);
        float2 offset = local - float2(0.37603, -0.21882);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.38911;
        float radius = length(float2(along * 1.00168, across)) * 3.15947;
        float rim = exp2(-abs(radius - 0.74109) * 29.65014);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.75316);
        rock += cone * 0.33294 - core * core * 0.19150;
        ore -= cone * 0.35256;
        thermal += core * core * 0.56993 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.39027, 0.92070);
        float2 offset = local - float2(-0.42123, -0.46853);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44462;
        float radius = length(float2(along * 1.08839, across)) * 3.11709;
        float rim = exp2(-abs(radius - 0.61865) * 14.91317);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.76793);
        rock += cone * 0.38869 - core * core * 0.41912;
        ore -= cone * 0.36370;
        thermal += core * core * 0.71805 + rim * 0.08;
    }
    // Impact episode 3
    {
        float2 axis = float2(0.50896, -0.86079);
        float2 offset = local - float2(-0.04863, -0.29118);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.22657;
        float radius = length(float2(along * 1.06978, across)) * 3.13663;
        float rim = exp2(-abs(radius - 0.88675) * 18.87014);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.11711 - core * 0.20246;
        ore += rim * 0.24186 + core * field.grain * 0.08;
        thermal -= core * 0.05771;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.89247, 0.45110);
        float2 offset = local - float2(0.25424, 0.40702);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.32717;
        float edge = 1.0 - smoothstep(0.20734, 0.82280, abs(along));
        float envelope = edge * exp2(-across * across * 19.67496);
        float seam = edge * exp2(-abs(across) * 20.88791);
        float slip = tanh(across * 19.08082) * envelope;
        rock += slip * 0.07206 - seam * 0.13341;
        ore += seam * 0.47289;
        thermal += seam * 0.70092;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province09(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.91755, 0.29167, 0.27026);
    float alignment = dot(p, center);
    if (alignment <= 0.86525) return;
    float weight = smoothstep(0.86525, 0.98, alignment);
    const float3 east = float3(-0.28255, 0.00000, 0.95925);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.92909, -0.36986);
        float2 offset = local - float2(0.01628, 0.28997);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10634;
        float radius = length(float2(along * 0.95715, across)) * 3.33450;
        float rim = exp2(-abs(radius - 0.76967) * 10.13309);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.30361);
        rock += cone * 0.28201 - core * core * 0.23351;
        ore -= cone * 0.10249;
        thermal += core * core * 0.69705 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.99893, 0.04634);
        float2 offset = local - float2(0.30181, 0.41383);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62475;
        float radius = length(float2(along * 1.21298, across)) * 4.01761;
        float rim = exp2(-abs(radius - 0.90406) * 19.88834);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10469 - core * 0.30127;
        ore += rim * 0.25162 + core * field.grain * 0.08;
        thermal -= core * 0.15766;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.40464, -0.91448);
        float2 offset = local - float2(0.21813, 0.01541);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42038;
        float radius = length(float2(along * 0.85647, across)) * 2.10234;
        float rim = exp2(-abs(radius - 0.72522) * 9.91610);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.55707);
        rock += cone * 0.58338 - core * core * 0.19469;
        ore -= cone * 0.35074;
        thermal += core * core * 0.40457 + rim * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(0.99936, 0.03564);
        float2 offset = local - float2(-0.35541, 0.47300);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36465;
        float radius = length(float2(along * 1.12628, across)) * 3.41807;
        float rim = exp2(-abs(radius - 0.92653) * 27.59997);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10664 - core * 0.28800;
        ore += rim * 0.33500 + core * field.grain * 0.08;
        thermal -= core * 0.05345;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province10(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.86839, 0.20833, 0.44999);
    float alignment = dot(p, center);
    if (alignment <= 0.86965) return;
    float weight = smoothstep(0.86965, 0.98, alignment);
    const float3 east = float3(-0.46009, 0.00000, -0.88787);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.23557, -0.97186);
        float2 offset = local - float2(-0.22511, -0.07209);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16717;
        float radius = length(float2(along * 0.89526, across)) * 3.97993;
        float rim = exp2(-abs(radius - 0.60537) * 8.90037);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.68339);
        rock += cone * 0.57784 - core * core * 0.28140;
        ore -= cone * 0.24832;
        thermal += core * core * 0.51464 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.78331, 0.62163);
        float2 offset = local - float2(0.14442, 0.11583);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28863;
        float edge = 1.0 - smoothstep(0.16455, 0.88945, abs(along));
        float envelope = edge * exp2(-across * across * 12.49992);
        float seam = edge * exp2(-abs(across) * 20.11295);
        float slip = tanh(across * 11.99475) * envelope;
        rock += slip * 0.13898 - seam * 0.20147;
        ore += seam * 0.37548;
        thermal += seam * 0.56958;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province11(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.33636, 0.12500, -0.93340);
    float alignment = dot(p, center);
    if (alignment <= 0.78477) return;
    float weight = smoothstep(0.78477, 0.98, alignment);
    const float3 east = float3(0.94078, 0.00000, 0.33902);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.93424, 0.35665);
        float2 offset = local - float2(-0.26298, -0.00157);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.43792;
        float radius = length(float2(along * 1.24731, across)) * 2.43126;
        float rim = exp2(-abs(radius - 0.81850) * 14.19265);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.27150);
        rock += cone * 0.58043 - core * core * 0.28815;
        ore -= cone * 0.31254;
        thermal += core * core * 0.56850 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.44810, -0.89398);
        float2 offset = local - float2(-0.16022, -0.27290);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53233;
        float radius = length(float2(along * 0.89359, across)) * 3.46491;
        float rim = exp2(-abs(radius - 0.80984) * 14.29993);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.04134);
        rock += cone * 0.39934 - core * core * 0.19073;
        ore -= cone * 0.41547;
        thermal += core * core * 0.73464 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.98410, -0.17764);
        float2 offset = local - float2(-0.32340, 0.15622);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17302;
        float radius = length(float2(along * 0.92853, across)) * 1.95509;
        float rim = exp2(-abs(radius - 0.66377) * 25.14932);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.10452);
        rock += cone * 0.58856 - core * core * 0.26309;
        ore -= cone * 0.41072;
        thermal += core * core * 0.85971 + rim * 0.08;
    }
    // Vent episode 4
    {
        float2 axis = float2(-0.81185, -0.58387);
        float2 offset = local - float2(0.30926, -0.28354);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.23870;
        float radius = length(float2(along * 1.12075, across)) * 2.04815;
        float rim = exp2(-abs(radius - 0.87485) * 18.09433);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.84827);
        rock += cone * 0.52636 - core * core * 0.40814;
        ore -= cone * 0.12407;
        thermal += core * core * 0.77708 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province12(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.21043, 0.04167, 0.97672);
    float alignment = dot(p, center);
    if (alignment <= 0.79150) return;
    float weight = smoothstep(0.79150, 0.98, alignment);
    const float3 east = float3(-0.97757, 0.00000, 0.21062);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.99067, 0.13629);
        float2 offset = local - float2(0.47516, -0.44234);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.20528;
        float radius = length(float2(along * 0.85929, across)) * 2.82883;
        float rim = exp2(-abs(radius - 0.90617) * 16.10472);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.59662);
        rock += cone * 0.55682 - core * core * 0.25100;
        ore -= cone * 0.23306;
        thermal += core * core * 0.65517 + rim * 0.08;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.96938, 0.24555);
        float2 offset = local - float2(-0.35010, 0.27384);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58795;
        float radius = length(float2(along * 1.29514, across)) * 2.33574;
        float rim = exp2(-abs(radius - 0.60075) * 16.49843);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.56585);
        rock += cone * 0.30596 - core * core * 0.28184;
        ore -= cone * 0.26451;
        thermal += core * core * 0.68295 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.86735, -0.49769);
        float2 offset = local - float2(0.05368, 0.31506);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16489;
        float radius = length(float2(along * 1.01863, across)) * 3.63434;
        float rim = exp2(-abs(radius - 0.72459) * 9.47834);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.99561);
        rock += cone * 0.30694 - core * core * 0.23541;
        ore -= cone * 0.18868;
        thermal += core * core * 0.62604 + rim * 0.08;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.74505, -0.66701);
        float2 offset = local - float2(-0.21032, -0.30672);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50574;
        float radius = length(float2(along * 1.07003, across)) * 2.29363;
        float rim = exp2(-abs(radius - 0.58540) * 20.47653);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09702 - core * 0.18432;
        ore += rim * 0.29074 + core * field.grain * 0.08;
        thermal -= core * 0.13311;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province13(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.91498, -0.04167, -0.40133);
    float alignment = dot(p, center);
    if (alignment <= 0.77444) return;
    float weight = smoothstep(0.77444, 0.98, alignment);
    const float3 east = float3(0.40168, 0.00000, -0.91578);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.19780, -0.98024);
        float2 offset = local - float2(-0.13770, -0.00099);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.40620;
        float radius = length(float2(along * 1.21786, across)) * 2.23363;
        float rim = exp2(-abs(radius - 0.85647) * 23.74436);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.65225);
        rock += cone * 0.47573 - core * core * 0.33947;
        ore -= cone * 0.44543;
        thermal += core * core * 0.52327 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.97662, -0.21498);
        float2 offset = local - float2(0.46159, 0.35425);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54148;
        float radius = length(float2(along * 1.01839, across)) * 3.85215;
        float rim = exp2(-abs(radius - 0.72715) * 17.21822);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12127 - core * 0.21543;
        ore += rim * 0.16690 + core * field.grain * 0.08;
        thermal -= core * 0.09242;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province14(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.97617, -0.12500, -0.17738);
    float alignment = dot(p, center);
    if (alignment <= 0.84070) return;
    float weight = smoothstep(0.84070, 0.98, alignment);
    const float3 east = float3(0.17878, 0.00000, 0.98389);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.99037, 0.13845);
        float2 offset = local - float2(-0.09940, -0.25878);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.27245;
        float radius = length(float2(along * 1.07106, across)) * 2.28344;
        float rim = exp2(-abs(radius - 0.64330) * 27.83983);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19116 - core * 0.22689;
        ore += rim * 0.26349 + core * field.grain * 0.08;
        thermal -= core * 0.13151;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.42238, 0.90642);
        float2 offset = local - float2(0.35461, 0.03692);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61021;
        float radius = length(float2(along * 1.10069, across)) * 2.85613;
        float rim = exp2(-abs(radius - 0.70935) * 18.02061);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.75763);
        rock += cone * 0.53732 - core * core * 0.36765;
        ore -= cone * 0.30681;
        thermal += core * core * 0.40361 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province15(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.53115, -0.20833, 0.82126);
    float alignment = dot(p, center);
    if (alignment <= 0.87616) return;
    float weight = smoothstep(0.87616, 0.98, alignment);
    const float3 east = float3(-0.83969, 0.00000, -0.54307);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(0.48819, -0.87273);
        float2 offset = local - float2(0.05625, 0.38629);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34487;
        float radius = length(float2(along * 1.04350, across)) * 2.15779;
        float rim = exp2(-abs(radius - 0.59213) * 23.93882);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.42723);
        rock += cone * 0.51059 - core * core * 0.24453;
        ore -= cone * 0.29031;
        thermal += core * core * 0.79865 + rim * 0.08;
    }
    // Fault episode 2
    {
        float2 axis = float2(-0.72000, -0.69397);
        float2 offset = local - float2(0.29462, -0.21992);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.15424;
        float edge = 1.0 - smoothstep(0.25892, 1.04883, abs(along));
        float envelope = edge * exp2(-across * across * 9.22919);
        float seam = edge * exp2(-abs(across) * 55.14641);
        float slip = tanh(across * 13.16536) * envelope;
        rock += slip * 0.15859 - seam * 0.18801;
        ore += seam * 0.25358;
        thermal += seam * 0.41741;
    }
    // Impact episode 3
    {
        float2 axis = float2(-0.94787, -0.31866);
        float2 offset = local - float2(0.12890, -0.18365);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26412;
        float radius = length(float2(along * 1.07576, across)) * 1.55819;
        float rim = exp2(-abs(radius - 0.71403) * 26.72880);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.19194 - core * 0.28139;
        ore += rim * 0.24220 + core * field.grain * 0.08;
        thermal -= core * 0.09294;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province16(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.04202, -0.29167, -0.95560);
    float alignment = dot(p, center);
    if (alignment <= 0.81048) return;
    float weight = smoothstep(0.81048, 0.98, alignment);
    const float3 east = float3(0.99903, 0.00000, -0.04393);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.29041, -0.95690);
        float2 offset = local - float2(-0.47918, 0.34688);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.36211;
        float edge = 1.0 - smoothstep(0.24126, 0.93233, abs(along));
        float envelope = edge * exp2(-across * across * 20.79587);
        float seam = edge * exp2(-abs(across) * 59.55634);
        float slip = tanh(across * 16.17157) * envelope;
        rock += slip * 0.18163 - seam * 0.09274;
        ore += seam * 0.41387;
        thermal += seam * 0.35978;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.62905, -0.77737);
        float2 offset = local - float2(-0.40808, -0.13034);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.16294;
        float radius = length(float2(along * 1.29233, across)) * 3.44047;
        float rim = exp2(-abs(radius - 0.71825) * 15.28947);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.46012);
        rock += cone * 0.53699 - core * core * 0.25450;
        ore -= cone * 0.41091;
        thermal += core * core * 0.49086 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province17(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.74680, -0.37500, 0.54924);
    float alignment = dot(p, center);
    if (alignment <= 0.76344) return;
    float weight = smoothstep(0.76344, 0.98, alignment);
    const float3 east = float3(-0.59248, 0.00000, 0.80558);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.46222, 0.88676);
        float2 offset = local - float2(0.03651, -0.11649);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.44677;
        float radius = length(float2(along * 0.82036, across)) * 3.90800;
        float rim = exp2(-abs(radius - 0.80356) * 23.96227);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.14068 - core * 0.21952;
        ore += rim * 0.18889 + core * field.grain * 0.08;
        thermal -= core * 0.09279;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.18207, 0.98329);
        float2 offset = local - float2(-0.34409, -0.05992);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.31453;
        float radius = length(float2(along * 0.95322, across)) * 3.74203;
        float rim = exp2(-abs(radius - 0.83720) * 10.12379);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.38481);
        rock += cone * 0.29034 - core * core * 0.33057;
        ore -= cone * 0.26178;
        thermal += core * core * 0.47320 + rim * 0.08;
    }
    // Fault episode 3
    {
        float2 axis = float2(-0.98785, 0.15538);
        float2 offset = local - float2(0.12095, 0.18311);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47844;
        float edge = 1.0 - smoothstep(0.23754, 0.94465, abs(along));
        float envelope = edge * exp2(-across * across * 13.97525);
        float seam = edge * exp2(-abs(across) * 35.01915);
        float slip = tanh(across * 9.67613) * envelope;
        rock += slip * 0.15025 - seam * 0.14733;
        ore += seam * 0.43509;
        thermal += seam * 0.53742;
    }
    // Impact episode 4
    {
        float2 axis = float2(-0.28228, 0.95933);
        float2 offset = local - float2(0.29482, 0.23381);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.56890;
        float radius = length(float2(along * 0.86336, across)) * 1.83071;
        float rim = exp2(-abs(radius - 0.85191) * 11.41535);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.16737 - core * 0.20040;
        ore += rim * 0.19149 + core * field.grain * 0.08;
        thermal -= core * 0.03819;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province18(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.88746, -0.45833, 0.04842);
    float alignment = dot(p, center);
    if (alignment <= 0.83946) return;
    float weight = smoothstep(0.83946, 0.98, alignment);
    const float3 east = float3(-0.05448, 0.00000, -0.99851);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.89224, 0.45156);
        float2 offset = local - float2(-0.00171, -0.26312);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.48158;
        float radius = length(float2(along * 1.09034, across)) * 2.82324;
        float rim = exp2(-abs(radius - 0.68775) * 23.81171);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.13291 - core * 0.20581;
        ore += rim * 0.30892 + core * field.grain * 0.08;
        thermal -= core * 0.06641;
    }
    // Vent episode 2
    {
        float2 axis = float2(0.99949, -0.03206);
        float2 offset = local - float2(-0.27391, 0.01274);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.11300;
        float radius = length(float2(along * 0.96920, across)) * 3.29165;
        float rim = exp2(-abs(radius - 0.59671) * 16.81336);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.01588);
        rock += cone * 0.40871 - core * core * 0.20325;
        ore -= cone * 0.41700;
        thermal += core * core * 0.87795 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.83933, -0.54362);
        float2 offset = local - float2(-0.19265, -0.07867);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61966;
        float radius = length(float2(along * 0.91174, across)) * 3.84051;
        float rim = exp2(-abs(radius - 0.80060) * 26.60586);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.24051);
        rock += cone * 0.45249 - core * core * 0.33461;
        ore -= cone * 0.25421;
        thermal += core * core * 0.55984 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province19(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.59200, -0.54167, -0.59677);
    float alignment = dot(p, center);
    if (alignment <= 0.85245) return;
    float weight = smoothstep(0.85245, 0.98, alignment);
    const float3 east = float3(0.70993, 0.00000, 0.70427);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.92388, 0.38268);
        float2 offset = local - float2(-0.33119, 0.03647);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.37206;
        float radius = length(float2(along * 0.90717, across)) * 3.76890;
        float rim = exp2(-abs(radius - 0.65115) * 9.35307);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12708 - core * 0.28601;
        ore += rim * 0.27734 + core * field.grain * 0.08;
        thermal -= core * 0.13073;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.92988, -0.36787);
        float2 offset = local - float2(0.20663, -0.16634);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.17112;
        float radius = length(float2(along * 1.22564, across)) * 3.99596;
        float rim = exp2(-abs(radius - 0.69950) * 29.04878);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.04925);
        rock += cone * 0.44959 - core * core * 0.36339;
        ore -= cone * 0.37783;
        thermal += core * core * 0.70136 + rim * 0.08;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.99948, -0.03225);
        float2 offset = local - float2(-0.24159, -0.13474);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.26900;
        float radius = length(float2(along * 1.00895, across)) * 2.58459;
        float rim = exp2(-abs(radius - 0.68413) * 21.90846);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.68635);
        rock += cone * 0.47712 - core * core * 0.41648;
        ore -= cone * 0.40194;
        thermal += core * core * 0.86629 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province20(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.03890, -0.62500, 0.77965);
    float alignment = dot(p, center);
    if (alignment <= 0.84623) return;
    float weight = smoothstep(0.84623, 0.98, alignment);
    const float3 east = float3(-0.99876, 0.00000, -0.04983);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Fault episode 1
    {
        float2 axis = float2(0.99910, -0.04252);
        float2 offset = local - float2(-0.29181, -0.07545);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12555;
        float edge = 1.0 - smoothstep(0.26127, 1.03303, abs(along));
        float envelope = edge * exp2(-across * across * 11.65242);
        float seam = edge * exp2(-abs(across) * 35.94928);
        float slip = tanh(across * 19.57789) * envelope;
        rock += slip * 0.11606 - seam * 0.20051;
        ore += seam * 0.56724;
        thermal += seam * 0.59950;
    }
    // Vent episode 2
    {
        float2 axis = float2(-0.41167, 0.91133);
        float2 offset = local - float2(0.23383, 0.04730);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.54048;
        float radius = length(float2(along * 0.85528, across)) * 2.00030;
        float rim = exp2(-abs(radius - 0.91798) * 23.89318);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 1.97922);
        rock += cone * 0.38613 - core * core * 0.36612;
        ore -= cone * 0.12188;
        thermal += core * core * 0.42681 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province21(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.49861, -0.70833, -0.49965);
    float alignment = dot(p, center);
    if (alignment <= 0.77354) return;
    float weight = smoothstep(0.77354, 0.98, alignment);
    const float3 east = float3(0.70784, 0.00000, -0.70637);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.99989, 0.01458);
        float2 offset = local - float2(0.03067, 0.47679);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.58681;
        float radius = length(float2(along * 1.25183, across)) * 3.33223;
        float rim = exp2(-abs(radius - 0.82709) * 14.42050);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.11950);
        rock += cone * 0.35620 - core * core * 0.21354;
        ore -= cone * 0.22879;
        thermal += core * core * 0.57696 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.94258, -0.33399);
        float2 offset = local - float2(0.14791, -0.07888);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.46723;
        float radius = length(float2(along * 0.86829, across)) * 1.51669;
        float rim = exp2(-abs(radius - 0.72779) * 18.98307);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.10282 - core * 0.16945;
        ore += rim * 0.31736 + core * field.grain * 0.08;
        thermal -= core * 0.07918;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.44976, -0.89315);
        float2 offset = local - float2(-0.40063, -0.10443);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.34384;
        float radius = length(float2(along * 1.09887, across)) * 2.75842;
        float rim = exp2(-abs(radius - 0.90923) * 19.86702);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.61612);
        rock += cone * 0.51270 - core * core * 0.36066;
        ore -= cone * 0.23751;
        thermal += core * core * 0.45862 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province22(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.60285, -0.79167, 0.09920);
    float alignment = dot(p, center);
    if (alignment <= 0.79872) return;
    float weight = smoothstep(0.79872, 0.98, alignment);
    const float3 east = float3(-0.16236, 0.00000, 0.98673);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Vent episode 1
    {
        float2 axis = float2(-0.71987, -0.69410);
        float2 offset = local - float2(0.19317, 0.21463);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.52501;
        float radius = length(float2(along * 0.93057, across)) * 3.36638;
        float rim = exp2(-abs(radius - 0.60495) * 25.90141);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 2.94329);
        rock += cone * 0.47074 - core * core * 0.28935;
        ore -= cone * 0.44442;
        thermal += core * core * 0.86526 + rim * 0.08;
    }
    // Impact episode 2
    {
        float2 axis = float2(0.63148, 0.77539);
        float2 offset = local - float2(-0.24583, -0.30135);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.61571;
        float radius = length(float2(along * 1.18679, across)) * 2.32726;
        float rim = exp2(-abs(radius - 0.64126) * 19.96557);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18655 - core * 0.31732;
        ore += rim * 0.30848 + core * field.grain * 0.08;
        thermal -= core * 0.07477;
    }
    // Vent episode 3
    {
        float2 axis = float2(-0.49757, 0.86742);
        float2 offset = local - float2(0.47742, 0.22729);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.12205;
        float radius = length(float2(along * 0.86639, across)) * 2.00736;
        float rim = exp2(-abs(radius - 0.78480) * 25.15006);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.59364);
        rock += cone * 0.42684 - core * core * 0.40324;
        ore -= cone * 0.36205;
        thermal += core * core * 0.61645 + rim * 0.08;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province23(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(-0.36974, -0.87500, 0.31252);
    float alignment = dot(p, center);
    if (alignment <= 0.85117) return;
    float weight = smoothstep(0.85117, 0.98, alignment);
    const float3 east = float3(-0.64553, 0.00000, -0.76373);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(-0.41897, 0.90800);
        float2 offset = local - float2(-0.47634, 0.31131);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.53358;
        float radius = length(float2(along * 0.92372, across)) * 4.10758;
        float rim = exp2(-abs(radius - 0.65148) * 29.43789);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.15538 - core * 0.27202;
        ore += rim * 0.12921 + core * field.grain * 0.08;
        thermal -= core * 0.12232;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.42394, -0.90569);
        float2 offset = local - float2(0.40756, -0.17682);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.28106;
        float radius = length(float2(along * 0.88153, across)) * 2.68067;
        float rim = exp2(-abs(radius - 0.86853) * 14.47174);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.12610 - core * 0.12351;
        ore += rim * 0.22290 + core * field.grain * 0.08;
        thermal -= core * 0.08134;
    }
    // Fault episode 3
    {
        float2 axis = float2(0.44212, -0.89695);
        float2 offset = local - float2(-0.13039, 0.21008);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.42758;
        float edge = 1.0 - smoothstep(0.14582, 0.96330, abs(along));
        float envelope = edge * exp2(-across * across * 26.05310);
        float seam = edge * exp2(-abs(across) * 24.14249);
        float slip = tanh(across * 10.36773) * envelope;
        rock += slip * 0.11544 - seam * 0.08759;
        ore += seam * 0.52486;
        thermal += seam * 0.64739;
    }
    // Fault episode 4
    {
        float2 axis = float2(-0.10572, 0.99440);
        float2 offset = local - float2(0.09367, -0.24897);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.47789;
        float edge = 1.0 - smoothstep(0.28407, 0.84201, abs(along));
        float envelope = edge * exp2(-across * across * 15.10611);
        float seam = edge * exp2(-abs(across) * 33.30490);
        float slip = tanh(across * 8.70769) * envelope;
        rock += slip * 0.18507 - seam * 0.14374;
        ore += seam * 0.38021;
        thermal += seam * 0.37027;
    }
    survey.relief += rock * weight;
    survey.mineral += ore * weight;
    survey.heat += thermal * weight;
}

void province24(float3 p, Field field, inout Survey survey)
{
    const float3 center = float3(0.03784, -0.95833, -0.28314);
    float alignment = dot(p, center);
    if (alignment <= 0.77346) return;
    float weight = smoothstep(0.77346, 0.98, alignment);
    const float3 east = float3(0.99119, 0.00000, 0.13245);
    float3 north = cross(center, east);
    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;
    float rock = 0.0;
    float ore = 0.0;
    float thermal = 0.0;
    // Impact episode 1
    {
        float2 axis = float2(0.98627, 0.16515);
        float2 offset = local - float2(0.12136, 0.28680);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.62962;
        float radius = length(float2(along * 0.94964, across)) * 3.47903;
        float rim = exp2(-abs(radius - 0.66707) * 18.38224);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.18733 - core * 0.19284;
        ore += rim * 0.34346 + core * field.grain * 0.08;
        thermal -= core * 0.13013;
    }
    // Impact episode 2
    {
        float2 axis = float2(-0.45705, 0.88944);
        float2 offset = local - float2(-0.19296, -0.37395);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.50141;
        float radius = length(float2(along * 0.86316, across)) * 3.34603;
        float rim = exp2(-abs(radius - 0.60323) * 14.18459);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        rock += rim * 0.09852 - core * 0.14972;
        ore += rim * 0.13475 + core * field.grain * 0.08;
        thermal -= core * 0.13523;
    }
    // Vent episode 3
    {
        float2 axis = float2(0.97452, -0.22432);
        float2 offset = local - float2(-0.01689, -0.44251);
        float along = dot(offset, axis);
        float across = dot(offset, float2(-axis.y, axis.x));
        across += field.warp * 0.10286;
        float radius = length(float2(along * 1.09678, across)) * 1.90015;
        float rim = exp2(-abs(radius - 0.68050) * 29.56824);
        float core = 1.0 - smoothstep(0.0, 1.0, radius);
        float cone = exp2(-radius * 3.53910);
        rock += cone * 0.37902 - core * core * 0.34141;
        ore -= cone * 0.18179;
        thermal += core * core * 0.87097 + rim * 0.08;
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
    Field field = sampleField(p, 35.80855);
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
