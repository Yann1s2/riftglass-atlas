// Common field sampled by every geological province in object space.
static const float PI = 3.14159265359;
float hash3(float3 p)
{
    p = frac(p * float3(0.1031, 0.1030, 0.0973));
    p += dot(p, p.yxz + 33.33);
    return frac((p.x + p.y) * p.z);
}
float noise3(float3 p)
{
    float3 cell = floor(p);
    float3 f = frac(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = lerp(hash3(cell), hash3(cell + float3(1,0,0)), f.x);
    float b = lerp(hash3(cell + float3(0,1,0)), hash3(cell + float3(1,1,0)), f.x);
    float c = lerp(hash3(cell + float3(0,0,1)), hash3(cell + float3(1,0,1)), f.x);
    float d = lerp(hash3(cell + float3(0,1,1)), hash3(cell + 1.0), f.x);
    return lerp(lerp(a,b,f.y), lerp(c,d,f.y), f.z);
}
float fbm(float3 p)
{
    float sum = 0.0;
    float amplitude = 0.51;
    for (int octave = 0; octave < 6; ++octave)
    {
        sum += noise3(p) * amplitude;
        p = p.yzx * 2.07 + float3(3.7, 8.9, 1.4);
        amplitude *= 0.49;
    }
    return sum;
}
struct Survey
{
    float relief;
    float mineral;
    float heat;
};
struct Field
{
    float bed;
    float warp;
    float strata;
    float grain;
};
Field sampleField(float3 p, float seed)
{
    float3 q = p * 2.6 + seed;
    float3 distortion = float3(fbm(q), fbm(q.zxy + 7.2), fbm(q.yzx - 3.4));
    Field field;
    field.bed = fbm(p * 3.1 + distortion * 3.7 + seed);
    field.warp = fbm(p * 8.7 + distortion * 4.3 - seed) - 0.5;
    field.strata = fbm(p * 19.0 + distortion * 5.2 + seed);
    field.grain = noise3(p * 217.0 + seed);
    return field;
}
