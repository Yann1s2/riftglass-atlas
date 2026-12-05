// Orthographic orbital camera. All positions use one planetary radius as the unit.
Texture2D<float4> surveyMap : register(t0);
SamplerState surveySampler : register(s0);
cbuffer Frame : register(b0)
{
    float4 viewport; // aspect, zoom, longitude, latitude
    float4 optics;   // sun azimuth, ring slope, sensor index, map projection
    float4 abyss;
    float4 lowland;
    float4 plateau;
    float4 summit;
    float4 haze;
    float4 body;     // material class, catalogue index, map width, map height
};
static const float PI = 3.14159265359;
float2 atlasUV(float3 n)
{
    return float2(atan2(n.x, n.z) / (2.0 * PI) + 0.5, asin(clamp(n.y, -1.0, 1.0)) / PI + 0.5);
}
float3 rotateWorld(float3 n)
{
    float s = sin(viewport.w), c = cos(viewport.w);
    n = float3(n.x, n.y * c + n.z * s, -n.y * s + n.z * c);
    s = sin(viewport.z);
    c = cos(viewport.z);
    return float3(c * n.x + s * n.z, n.y, -s * n.x + c * n.z);
}
float3 geology(float2 uv)
{
    return surveyMap.SampleLevel(surveySampler, uv, 0.0).rgb;
}
float3 material(float3 d, float3 n)
{
    float hill = saturate((d.r - 0.28) * 2.3);
    float3 color = lerp(abyss.rgb, lowland.rgb, smoothstep(0.06,0.36,hill));
    color = lerp(color, plateau.rgb, smoothstep(0.32,0.63,hill));
    color = lerp(color, summit.rgb, smoothstep(0.63,0.96,hill));
    float bands = 0.5 + 0.5 * cos(d.r * 138.0 + d.g * 16.0);
    color *= 0.83 + 0.17 * bands + (d.g - 0.4) * 0.28;
    if (body.x == 1.0) // drowned coastal shelves
    {
        color = lerp(abyss.rgb * (0.85 + d.r), color, smoothstep(0.46,0.49,d.r));
        color += float3(0.08,0.23,0.18) * exp2(-abs(d.r - 0.475) * 115.0);
    }
    if (body.x == 3.0) // frost at high geographic latitudes
        color = lerp(color, summit.rgb, smoothstep(0.62,0.97,abs(n.y)) * 0.5);
    return max(color, 0.0);
}
float3 thermalColor(float heat)
{
    float3 cold = float3(0.11,0.12,0.29);
    float3 middle = float3(0.67,0.23,0.41);
    float3 warm = float3(1.0,0.60,0.23);
    return lerp(lerp(cold, middle, smoothstep(0.08,0.46,heat)),
                lerp(warm, float3(1,0.95,0.70), smoothstep(0.68,0.99,heat)),
                smoothstep(0.35,0.74,heat));
}
float3 sensor(float3 data, float3 n, float light)
{
    if (optics.z < 0.5) return material(data,n);
    if (optics.z < 1.5)
    {
        float height = saturate((data.r - 0.24) * 1.85);
        float3 color = lerp(float3(0.035,0.13,0.16), float3(0.65,0.90,0.75), height);
        float stripe = abs(frac(data.r * 22.0 + 0.5) - 0.5);
        return color * (0.63 + 0.37 * smoothstep(0.015,0.14,stripe));
    }
    return thermalColor(saturate(data.b * 1.55 + light * 0.28 + (1.0 - data.r) * 0.13));
}
float random2(float2 p)
{
    float3 k = frac(p.xyx * 0.1031);
    k += dot(k, k.yzx + 33.33);
    return frac((k.x + k.y) * k.z);
}
float stars(float2 p, float scale)
{
    float2 cell = floor(p * scale);
    float key = random2(cell);
    float2 center = 0.2 + 0.6 * float2(random2(cell + 1.2),random2(cell - 4.3));
    float distance = length(frac(p * scale) - center);
    return step(0.81,key) * exp2(-distance * distance * 350.0) * (0.15 + 0.6 * key);
}
float ringDensity(float radius)
{
    float outer = smoothstep(1.22,1.30,radius) * (1.0 - smoothstep(1.88,1.96,radius));
    float band = 0.54 + 0.23 * sin(radius * 78.0) + 0.12 * cos(radius * 201.0) + 0.07 * sin(radius * 559.0);
    float division = smoothstep(0.005,0.022,abs(radius - 1.69));
    return saturate(outer * band * division);
}
float3 surface(float3 viewNormal, float3 sun, float3 ringNormal)
{
    float3 world = rotateWorld(viewNormal);
    float2 uv = atlasUV(world);
    float3 data = geology(uv);
    float dx = geology(uv + float2(1.0 / body.z,0)).r - geology(uv - float2(1.0 / body.z,0)).r;
    float dy = geology(uv + float2(0,1.0 / body.w)).r - geology(uv - float2(0,1.0 / body.w)).r;
    float3 east = normalize(float3(world.z + 1e-7,0,-world.x));
    float3 north = cross(world,east);
    float strength = body.x == 1.0 ? lerp(0.1,3.3,smoothstep(0.46,0.5,data.r)) : 2.9;
    float3 normal = normalize(world - strength * (east * dx + north * dy));
    float lighting = dot(normal,rotateWorld(sun));
    float day = saturate(lighting);
    float3 color = sensor(data,world,day);
    float dark = optics.z > 0.5 ? 0.35 : 0.105;
    color *= dark + (1.16 - dark) * pow(day,0.77);
    if (body.x == 1.0 && optics.z < 0.5)
    {
        float specular = pow(saturate(dot(normal,rotateWorld(normalize(sun + float3(0,0,1))))),42.0);
        color += (1.0 - smoothstep(0.46,0.5,data.r)) * specular * haze.rgb * 0.7;
    }
    if (body.x == 2.0 && optics.z < 0.5)
        color += float3(1.0,0.22,0.035) * smoothstep(0.35,0.83,data.b);
    if (abs(optics.y) > 0.01 && abs(dot(sun,ringNormal)) > 0.001)
    {
        float t = -dot(viewNormal,ringNormal) / dot(sun,ringNormal);
        if (t > 0.0) color *= 1.0 - 0.47 * ringDensity(length(viewNormal + t * sun));
    }
    float rim = pow(1.0 - viewNormal.z,3.4);
    color += haze.rgb * rim * (0.09 + 0.54 * saturate(dot(viewNormal,sun) + 0.2));
    return color;
}
float4 main(float2 uv : TEXCOORD0) : SV_Target
{
    float2 screen = (uv * 2.0 - 1.0) * float2(viewport.x,1.0);
    float star = stars(screen + body.y * 0.007, 39.0) + stars(screen - 1.4, 76.0) * 0.52;
    float3 color = float3(0.027,0.045,0.065) + star * float3(0.74,0.82,0.91);
    float3 sun = normalize(float3(sin(optics.x),0.41,cos(optics.x)));
    if (optics.w > 0.5)
    {
        float2 map = screen / float2(2.0,1.0) / min(0.80, viewport.x * 0.46);
        if (max(abs(map.x),abs(map.y)) <= 1.0)
        {
            float2 coord = map * 0.5 + 0.5;
            coord.x += viewport.z / (2.0 * PI);
            float lat = map.y * 0.5 * PI;
            float lon = coord.x * 2.0 * PI - PI;
            float3 n = float3(sin(lon) * cos(lat), sin(lat), cos(lon) * cos(lat));
            float3 d = geology(coord);
            float elevationEast = geology(coord + float2(1.0 / body.z,0)).r - d.r;
            float elevationNorth = geology(coord + float2(0,1.0 / body.w)).r - d.r;
            float2 localSun = float2(sin(optics.x),cos(optics.x));
            float shade = clamp(0.92 - dot(float2(elevationEast,elevationNorth),localSun) * 2.8, 0.60, 1.20);
            color = sensor(d,n,saturate(dot(n,sun))) * shade;
            float2 grid = abs(frac(coord * float2(12,6) + 0.5) - 0.5);
            color += 0.09 * (1.0 - smoothstep(0.0,0.012,min(grid.x,grid.y)));
        }
        return float4(color,1);
    }
    float2 p = screen / (viewport.y * min(0.78,viewport.x * (abs(optics.y) > 0.01 ? 0.49 : 0.78)));
    float radius = length(p);
    float3 ringNormal = normalize(float3(-0.31,1.0,optics.y));
    color += haze.rgb * exp2(-abs(radius - 1.0) * 74.0) * 0.23 * saturate(dot(normalize(float3(p,0.03)),sun) + 0.24);
    float sphereZ = -3.0;
    if (radius < 1.0)
    {
        sphereZ = sqrt(1.0 - radius * radius);
        color = surface(float3(p,sphereZ),sun,ringNormal);
    }
    if (abs(optics.y) > 0.01)
    {
        float ringZ = -dot(p,ringNormal.xy) / ringNormal.z;
        float3 hit = float3(p,ringZ);
        float radial = length(hit);
        if ((radius >= 1.0 || ringZ > sphereZ) && radial < 1.96 && radial > 1.22)
        {
            float shadowDistance = length(hit - sun * dot(hit,sun));
            float sunlight = dot(hit,sun) > 0.0 ? 1.0 : smoothstep(0.97,1.06,shadowDistance);
            float3 dust = lerp(plateau.rgb,summit.rgb,0.6 + 0.22 * sin(radial * 46.0));
            color = lerp(color,dust * (0.19 + 0.86 * sunlight),ringDensity(radial) * 0.90);
        }
    }
    return float4(color,1);
}
