struct Vertex
{
    float4 position : SV_Position;
    float2 uv : TEXCOORD0;
};
Vertex main(uint id : SV_VertexID)
{
    Vertex result;
    float2 corner = float2((id << 1) & 2, id & 2);
    result.uv = corner;
    result.position = float4(corner * 2.0 - 1.0, 0.0, 1.0);
    return result;
}
