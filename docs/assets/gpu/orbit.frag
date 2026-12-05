#version 300 es
precision highp float;
precision highp int;

layout(std140) uniform Frame
{
    highp vec4 viewport;
    highp vec4 optics;
    highp vec4 abyss;
    highp vec4 lowland;
    highp vec4 plateau;
    highp vec4 summit;
    highp vec4 haze;
    highp vec4 body;
} _91;

uniform highp sampler2D SPIRV_Cross_CombinedsurveyMapsurveySampler;

in highp vec2 vUv;
layout(location = 0) out highp vec4 _entryPointOutput;

highp float random2(highp vec2 p)
{
    highp vec3 k = fract(p.xyx * 0.103100001811981201171875);
    k += vec3(dot(k, k.yzx + vec3(33.3300018310546875)));
    return fract((k.x + k.y) * k.z);
}

highp float stars(highp vec2 p, highp float scale)
{
    highp vec2 cell = floor(p * scale);
    highp vec2 param = cell;
    highp float key = random2(param);
    highp vec2 param_1 = cell + vec2(1.2000000476837158203125);
    highp vec2 param_2 = cell - vec2(4.30000019073486328125);
    highp vec2 center = vec2(0.20000000298023223876953125) + (vec2(random2(param_1), random2(param_2)) * 0.60000002384185791015625);
    highp float _distance = length(fract(p * scale) - center);
    return (step(0.810000002384185791015625, key) * exp2(((-_distance) * _distance) * 350.0)) * (0.1500000059604644775390625 + (0.60000002384185791015625 * key));
}

highp vec3 geology(highp vec2 uv)
{
    return textureLod(SPIRV_Cross_CombinedsurveyMapsurveySampler, uv, 0.0).xyz;
}

highp vec3 material(highp vec3 d, highp vec3 n)
{
    highp float hill = clamp((d.x - 0.2800000011920928955078125) * 2.2999999523162841796875, 0.0, 1.0);
    highp vec3 color = mix(_91.abyss.xyz, _91.lowland.xyz, vec3(smoothstep(0.0599999986588954925537109375, 0.36000001430511474609375, hill)));
    color = mix(color, _91.plateau.xyz, vec3(smoothstep(0.319999992847442626953125, 0.62999999523162841796875, hill)));
    color = mix(color, _91.summit.xyz, vec3(smoothstep(0.62999999523162841796875, 0.959999978542327880859375, hill)));
    highp float bands = 0.5 + (0.5 * cos((d.x * 138.0) + (d.y * 16.0)));
    color *= ((0.829999983310699462890625 + (0.17000000178813934326171875 * bands)) + ((d.y - 0.4000000059604644775390625) * 0.2800000011920928955078125));
    if (_91.body.x == 1.0)
    {
        color = mix(_91.abyss.xyz * (0.85000002384185791015625 + d.x), color, vec3(smoothstep(0.4600000083446502685546875, 0.4900000095367431640625, d.x)));
        color += (vec3(0.07999999821186065673828125, 0.23000000417232513427734375, 0.180000007152557373046875) * exp2((-abs(d.x - 0.4749999940395355224609375)) * 115.0));
    }
    if (_91.body.x == 3.0)
    {
        color = mix(color, _91.summit.xyz, vec3(smoothstep(0.62000000476837158203125, 0.9700000286102294921875, abs(n.y)) * 0.5));
    }
    return max(color, vec3(0.0));
}

highp vec3 thermalColor(highp float heat)
{
    highp vec3 cold = vec3(0.10999999940395355224609375, 0.119999997317790985107421875, 0.2899999916553497314453125);
    highp vec3 middle = vec3(0.670000016689300537109375, 0.23000000417232513427734375, 0.4099999964237213134765625);
    highp vec3 warm = vec3(1.0, 0.60000002384185791015625, 0.23000000417232513427734375);
    return mix(mix(cold, middle, vec3(smoothstep(0.07999999821186065673828125, 0.4600000083446502685546875, heat))), mix(warm, vec3(1.0, 0.949999988079071044921875, 0.699999988079071044921875), vec3(smoothstep(0.680000007152557373046875, 0.9900000095367431640625, heat))), vec3(smoothstep(0.3499999940395355224609375, 0.7400000095367431640625, heat)));
}

highp vec3 sensor(highp vec3 data, highp vec3 n, highp float light)
{
    if (_91.optics.z < 0.5)
    {
        highp vec3 param = data;
        highp vec3 param_1 = n;
        return material(param, param_1);
    }
    if (_91.optics.z < 1.5)
    {
        highp float height = clamp((data.x - 0.23999999463558197021484375) * 1.85000002384185791015625, 0.0, 1.0);
        highp vec3 color = mix(vec3(0.0350000001490116119384765625, 0.12999999523162841796875, 0.1599999964237213134765625), vec3(0.64999997615814208984375, 0.89999997615814208984375, 0.75), vec3(height));
        highp float stripe = abs(fract((data.x * 22.0) + 0.5) - 0.5);
        return color * (0.62999999523162841796875 + (0.37000000476837158203125 * smoothstep(0.014999999664723873138427734375, 0.14000000059604644775390625, stripe)));
    }
    highp float param_2 = clamp(((data.z * 1.5499999523162841796875) + (light * 0.2800000011920928955078125)) + ((1.0 - data.x) * 0.12999999523162841796875), 0.0, 1.0);
    return thermalColor(param_2);
}

highp vec3 rotateWorld(inout highp vec3 n)
{
    highp float s = sin(_91.viewport.w);
    highp float c = cos(_91.viewport.w);
    n = vec3(n.x, (n.y * c) + (n.z * s), ((-n.y) * s) + (n.z * c));
    s = sin(_91.viewport.z);
    c = cos(_91.viewport.z);
    return vec3((c * n.x) + (s * n.z), n.y, ((-s) * n.x) + (c * n.z));
}

highp vec2 atlasUV(highp vec3 n)
{
    return vec2((atan(n.x, n.z) / 6.283185482025146484375) + 0.5, (asin(clamp(n.y, -1.0, 1.0)) / 3.1415927410125732421875) + 0.5);
}

highp float ringDensity(highp float radius)
{
    highp float outer = smoothstep(1.2200000286102294921875, 1.2999999523162841796875, radius) * (1.0 - smoothstep(1.87999999523162841796875, 1.96000003814697265625, radius));
    highp float band = ((0.540000021457672119140625 + (0.23000000417232513427734375 * sin(radius * 78.0))) + (0.119999997317790985107421875 * cos(radius * 201.0))) + (0.070000000298023223876953125 * sin(radius * 559.0));
    highp float division = smoothstep(0.004999999888241291046142578125, 0.02199999988079071044921875, abs(radius - 1.690000057220458984375));
    return clamp((outer * band) * division, 0.0, 1.0);
}

highp vec3 surface(highp vec3 viewNormal, highp vec3 sun, highp vec3 ringNormal)
{
    highp vec3 param = viewNormal;
    highp vec3 _546 = rotateWorld(param);
    highp vec3 world = _546;
    highp vec3 param_1 = world;
    highp vec2 uv = atlasUV(param_1);
    highp vec2 param_2 = uv;
    highp vec3 data = geology(param_2);
    highp vec2 param_3 = uv + vec2(1.0 / _91.body.z, 0.0);
    highp vec2 param_4 = uv - vec2(1.0 / _91.body.z, 0.0);
    highp float dx = geology(param_3).x - geology(param_4).x;
    highp vec2 param_5 = uv + vec2(0.0, 1.0 / _91.body.w);
    highp vec2 param_6 = uv - vec2(0.0, 1.0 / _91.body.w);
    highp float dy = geology(param_5).x - geology(param_6).x;
    highp vec3 east = normalize(vec3(world.z + 1.0000000116860974230803549289703e-07, 0.0, -world.x));
    highp vec3 north = cross(world, east);
    highp float strength = (_91.body.x == 1.0) ? mix(0.100000001490116119384765625, 3.2999999523162841796875, smoothstep(0.4600000083446502685546875, 0.5, data.x)) : 2.900000095367431640625;
    highp vec3 normal = normalize(world - (((east * dx) + (north * dy)) * strength));
    highp vec3 param_7 = sun;
    highp vec3 _638 = rotateWorld(param_7);
    highp float lighting = dot(normal, _638);
    highp float day = clamp(lighting, 0.0, 1.0);
    highp vec3 param_8 = data;
    highp vec3 param_9 = world;
    highp float param_10 = day;
    highp vec3 color = sensor(param_8, param_9, param_10);
    highp float dark = (_91.optics.z > 0.5) ? 0.3499999940395355224609375 : 0.104999996721744537353515625;
    color *= (dark + ((1.15999996662139892578125 - dark) * pow(day, 0.769999980926513671875)));
    if ((_91.body.x == 1.0) && (_91.optics.z < 0.5))
    {
        highp vec3 param_11 = normalize(sun + vec3(0.0, 0.0, 1.0));
        highp vec3 _684 = rotateWorld(param_11);
        highp float specular = pow(clamp(dot(normal, _684), 0.0, 1.0), 42.0);
        color += ((_91.haze.xyz * ((1.0 - smoothstep(0.4600000083446502685546875, 0.5, data.x)) * specular)) * 0.699999988079071044921875);
    }
    if ((_91.body.x == 2.0) && (_91.optics.z < 0.5))
    {
        color += (vec3(1.0, 0.2199999988079071044921875, 0.0350000001490116119384765625) * smoothstep(0.3499999940395355224609375, 0.829999983310699462890625, data.z));
    }
    if ((abs(_91.optics.y) > 0.00999999977648258209228515625) && (abs(dot(sun, ringNormal)) > 0.001000000047497451305389404296875))
    {
        highp float t = (-dot(viewNormal, ringNormal)) / dot(sun, ringNormal);
        if (t > 0.0)
        {
            highp float param_12 = length(viewNormal + (sun * t));
            color *= (1.0 - (0.4699999988079071044921875 * ringDensity(param_12)));
        }
    }
    highp float rim = pow(1.0 - viewNormal.z, 3.400000095367431640625);
    color += ((_91.haze.xyz * rim) * (0.0900000035762786865234375 + (0.540000021457672119140625 * clamp(dot(viewNormal, sun) + 0.20000000298023223876953125, 0.0, 1.0))));
    return color;
}

highp vec4 _main(highp vec2 uv)
{
    highp vec2 screen = ((uv * 2.0) - vec2(1.0)) * vec2(_91.viewport.x, 1.0);
    highp vec2 param = screen + vec2(_91.body.y * 0.007000000216066837310791015625);
    highp float param_1 = 39.0;
    highp vec2 param_2 = screen - vec2(1.39999997615814208984375);
    highp float param_3 = 76.0;
    highp float star = stars(param, param_1) + (stars(param_2, param_3) * 0.519999980926513671875);
    highp vec3 color = vec3(0.02700000070035457611083984375, 0.04500000178813934326171875, 0.064999997615814208984375) + (vec3(0.7400000095367431640625, 0.819999992847442626953125, 0.910000026226043701171875) * star);
    highp vec3 sun = normalize(vec3(sin(_91.optics.x), 0.4099999964237213134765625, cos(_91.optics.x)));
    if (_91.optics.w > 0.5)
    {
        highp vec2 map = (screen / vec2(2.0, 1.0)) / vec2(min(0.800000011920928955078125, _91.viewport.x * 0.4600000083446502685546875));
        if (max(abs(map.x), abs(map.y)) <= 1.0)
        {
            highp vec2 coord = (map * 0.5) + vec2(0.5);
            coord.x += (_91.viewport.z / 6.283185482025146484375);
            highp float lat = (map.y * 0.5) * 3.1415927410125732421875;
            highp float lon = ((coord.x * 2.0) * 3.1415927410125732421875) - 3.1415927410125732421875;
            highp vec3 n = vec3(sin(lon) * cos(lat), sin(lat), cos(lon) * cos(lat));
            highp vec2 param_4 = coord;
            highp vec3 d = geology(param_4);
            highp vec2 param_5 = coord + vec2(1.0 / _91.body.z, 0.0);
            highp float elevationEast = geology(param_5).x - d.x;
            highp vec2 param_6 = coord + vec2(0.0, 1.0 / _91.body.w);
            highp float elevationNorth = geology(param_6).x - d.x;
            highp vec2 localSun = vec2(sin(_91.optics.x), cos(_91.optics.x));
            highp float shade = clamp(0.920000016689300537109375 - (dot(vec2(elevationEast, elevationNorth), localSun) * 2.7999999523162841796875), 0.60000002384185791015625, 1.2000000476837158203125);
            highp vec3 param_7 = d;
            highp vec3 param_8 = n;
            highp float param_9 = clamp(dot(n, sun), 0.0, 1.0);
            color = sensor(param_7, param_8, param_9) * shade;
            highp vec2 grid = abs(fract((coord * vec2(12.0, 6.0)) + vec2(0.5)) - vec2(0.5));
            color += vec3(0.0900000035762786865234375 * (1.0 - smoothstep(0.0, 0.01200000010430812835693359375, min(grid.x, grid.y))));
        }
        return vec4(color, 1.0);
    }
    highp vec2 p = screen / vec2(_91.viewport.y * min(0.7799999713897705078125, _91.viewport.x * ((abs(_91.optics.y) > 0.00999999977648258209228515625) ? 0.4900000095367431640625 : 0.7799999713897705078125)));
    highp float radius = length(p);
    highp vec3 ringNormal = normalize(vec3(-0.310000002384185791015625, 1.0, _91.optics.y));
    color += (((_91.haze.xyz * exp2((-abs(radius - 1.0)) * 74.0)) * 0.23000000417232513427734375) * clamp(dot(normalize(vec3(p, 0.02999999932944774627685546875)), sun) + 0.23999999463558197021484375, 0.0, 1.0));
    highp float sphereZ = -3.0;
    if (radius < 1.0)
    {
        sphereZ = sqrt(1.0 - (radius * radius));
        highp vec3 param_10 = vec3(p, sphereZ);
        highp vec3 param_11 = sun;
        highp vec3 param_12 = ringNormal;
        color = surface(param_10, param_11, param_12);
    }
    if (abs(_91.optics.y) > 0.00999999977648258209228515625)
    {
        highp float ringZ = (-dot(p, ringNormal.xy)) / ringNormal.z;
        highp vec3 hit = vec3(p, ringZ);
        highp float radial = length(hit);
        if ((((radius >= 1.0) || (ringZ > sphereZ)) && (radial < 1.96000003814697265625)) && (radial > 1.2200000286102294921875))
        {
            highp float shadowDistance = length(hit - (sun * dot(hit, sun)));
            highp float sunlight = (dot(hit, sun) > 0.0) ? 1.0 : smoothstep(0.9700000286102294921875, 1.059999942779541015625, shadowDistance);
            highp vec3 dust = mix(_91.plateau.xyz, _91.summit.xyz, vec3(0.60000002384185791015625 + (0.2199999988079071044921875 * sin(radial * 46.0))));
            highp float param_13 = radial;
            color = mix(color, dust * (0.189999997615814208984375 + (0.86000001430511474609375 * sunlight)), vec3(ringDensity(param_13) * 0.89999997615814208984375));
        }
    }
    return vec4(color, 1.0);
}

void main()
{
    highp vec2 uv = vUv;
    highp vec2 param = uv;
    _entryPointOutput = _main(param);
}
