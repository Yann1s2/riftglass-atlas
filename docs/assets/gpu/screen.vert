#version 300 es

struct Vertex
{
    vec4 position;
    vec2 uv;
};

out vec2 vUv;

Vertex _main(uint id)
{
    vec2 corner = vec2(float((id << uint(1)) & 2u), float(id & 2u));
    Vertex result;
    result.uv = corner;
    result.position = vec4((corner * 2.0) - vec2(1.0), 0.0, 1.0);
    return result;
}

void main()
{
    uint id = uint(gl_VertexID);
    uint param = id;
    Vertex flattenTemp = _main(param);
    gl_Position = flattenTemp.position;
    vUv = flattenTemp.uv;
}
