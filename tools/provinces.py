"""Compile a seeded, spatially bounded tectonic history into HLSL.

A province is a tangent frame on the sphere. Events operate in that frame,
depositing rock, ore and residual heat. Later events can erode earlier ones.
"""
import math
import random
from pathlib import Path

from worlds import WORLDS

ROOT = Path(__file__).resolve().parents[1]
RECIPES = {
    "Ferric": ("impact", "terrace", "fold", "fault"),
    "Pelagic": ("shelf", "vent", "fold", "terrace"),
    "Volcanic": ("vent", "fault", "impact", "vent"),
    "Glacial": ("glacier", "fault", "fold", "shelf"),
    "Aeolian": ("dune", "terrace", "impact", "fold"),
    "Karst": ("sink", "terrace", "shelf", "sink"),
}

def number(x):
    return f"{x:.5f}"

def vec(xyz):
    return "float3(" + ", ".join(map(number, xyz)) + ")"

def deposit(rng, kind):
    """Create one local geological event with its own oriented footprint."""
    n = lambda a, b: number(rng.uniform(a, b))
    angle = rng.uniform(-math.pi, math.pi)
    axis = f"float2({number(math.cos(angle))}, {number(math.sin(angle))})"
    prefix = [
        "{",
        f"    float2 axis = {axis};",
        f"    float2 offset = local - float2({n(-.48,.48)}, {n(-.48,.48)});",
        "    float along = dot(offset, axis);",
        "    float across = dot(offset, float2(-axis.y, axis.x));",
        f"    across += field.warp * {n(.08,.65)};",
    ]
    if kind in ("impact", "vent", "sink"):
        prefix += [
            f"    float radius = length(float2(along * {n(.8,1.3)}, across)) * {n(1.5,4.2)};",
            f"    float rim = exp2(-abs(radius - {n(.55,.93)}) * {n(8,31)});",
            "    float core = 1.0 - smoothstep(0.0, 1.0, radius);",
        ]
        if kind == "impact":
            body = [f"rock += rim * {n(.07,.2)} - core * {n(.12,.34)};",
                    f"ore += rim * {n(.12,.36)} + core * field.grain * 0.08;",
                    f"thermal -= core * {n(.03,.16)};"]
        elif kind == "vent":
            body = [f"float cone = exp2(-radius * {n(1.4,3.9)});",
                    f"rock += cone * {n(.28,.59)} - core * core * {n(.18,.42)};",
                    f"ore -= cone * {n(.1,.45)};",
                    f"thermal += core * core * {n(.4,.92)} + rim * 0.08;"]
        else:
            body = [f"float lip = smoothstep({n(.15,.35)}, {n(.5,.85)}, core);",
                    f"rock -= lip * {n(.14,.37)};",
                    f"ore += (core - lip) * {n(.3,.51)};",
                    f"thermal += rim * {n(.05,.22)};"]
    else:
        prefix += [
            f"    float edge = 1.0 - smoothstep({n(.12,.29)}, {n(.63,1.05)}, abs(along));",
            f"    float envelope = edge * exp2(-across * across * {n(7,29)});",
        ]
        if kind == "dune":
            body = [f"float wave = along * {n(15,40)} + across * across * {n(3,12)};",
                    "float crest = pow(0.5 + 0.5 * sin(wave + field.strata * 3.0), 3.0);",
                    f"rock += envelope * crest * {n(.08,.23)};",
                    f"ore += envelope * (crest - 0.4) * {n(.19,.47)};",
                    "thermal += envelope * (1.0 - crest) * 0.06;"]
        elif kind == "glacier":
            body = [f"float crevasse = abs(sin(across * {n(12,31)} + sin(along * 5.0)));",
                    f"float crack = envelope * exp2(-crevasse * {n(5,18)});",
                    f"rock += envelope * {n(.06,.17)} - crack * {n(.12,.28)};",
                    f"ore -= crack * {n(.2,.53)};",
                    "thermal -= envelope * 0.13;"]
        elif kind == "terrace":
            body = [f"float level = saturate(envelope + field.warp * {n(.13,.37)});",
                    f"float steps = {n(3,9)};",
                    "float bench = (floor(level * steps) + smoothstep(0.28, 0.72, frac(level * steps))) / steps;",
                    f"rock += bench * {n(.14,.34)};",
                    f"ore += (level - bench) * {n(.9,2.4)};",
                    "thermal -= bench * 0.04;"]
        elif kind == "fault":
            body = [f"float seam = edge * exp2(-abs(across) * {n(19,60)});",
                    f"float slip = tanh(across * {n(8,21)}) * envelope;",
                    f"rock += slip * {n(.05,.19)} - seam * {n(.08,.23)};",
                    f"ore += seam * {n(.24,.57)};",
                    f"thermal += seam * {n(.25,.72)};"]
        elif kind == "shelf":
            body = [f"float shoal = smoothstep({n(.18,.34)}, {n(.59,.9)}, envelope + field.warp);",
                    "float shore = max(0.0, envelope - shoal);",
                    f"rock += shoal * {n(.08,.26)};",
                    f"ore += shore * {n(.3,.71)};",
                    "thermal -= shoal * 0.08;"]
        else:
            body = [f"float bend = sin(along * {n(3,8)} + field.strata * 2.0);",
                    f"float spine = envelope * exp2(-abs(across + bend * 0.11) * {n(6,19)});",
                    f"rock += spine * {n(.13,.38)};",
                    f"ore += spine * {n(.12,.31)};",
                    "thermal += spine * 0.08;"]
    return prefix + ["    " + line for line in body] + ["}"]

def province(rng, kind, index, count):
    # Fibonacci lattice puts a frame at both high and low latitudes.
    y = 1 - 2 * (index + .5) / count
    angle = index * math.pi * (3 - math.sqrt(5)) + rng.uniform(-.13,.13)
    radius = math.sqrt(1 - y*y)
    center = vec((radius * math.cos(angle), y, radius * math.sin(angle)))
    tangent = vec((-math.sin(angle), 0, math.cos(angle)))
    name = f"province{index + 1:02d}"
    aperture = number(rng.uniform(.76,.88))
    lines = [f"void {name}(float3 p, Field field, inout Survey survey)", "{",
             f"    const float3 center = {center};",
             "    float alignment = dot(p, center);",
             f"    if (alignment <= {aperture}) return;",
             f"    float weight = smoothstep({aperture}, 0.98, alignment);",
             f"    const float3 east = {tangent};",
             "    float3 north = cross(center, east);",
             "    float2 local = float2(dot(p, east), dot(p, north)) * 2.6;",
             "    float rock = 0.0;", "    float ore = 0.0;", "    float thermal = 0.0;"]
    for i in range(rng.randint(2, 4)):
        event = rng.choice(RECIPES[kind])
        lines += [f"    // {event.capitalize()} episode {i + 1}"]
        lines += ["    " + s for s in deposit(rng, event)]
    lines += ["    survey.relief += rock * weight;", "    survey.mineral += ore * weight;",
              "    survey.heat += thermal * weight;", "}", ""]
    return name, lines

def generate():
    for idx, (name, kind, *_) in enumerate(WORLDS):
        rng = random.Random(44881 + 7919 * idx)
        lines = [f"// {name} | {kind} geology. Rebuild with tools/provinces.py.",
                 '#include "../core/terrain.hlsl"', ""]
        calls = []
        for i in range(24):
            fn, module = province(rng, kind, i, 24)
            lines.extend(module)
            calls.append(f"    {fn}(p, field, survey);")
        lines += ["float4 main(float2 uv : TEXCOORD0) : SV_Target", "{",
                  "    float longitude = (uv.x - 0.5) * 2.0 * PI;",
                  "    float latitude = (uv.y - 0.5) * PI;",
                  "    float3 p = float3(cos(latitude) * sin(longitude), sin(latitude), cos(latitude) * cos(longitude));",
                  f"    Field field = sampleField(p, {number(rng.uniform(1,37))});",
                  "    Survey survey;", "    survey.relief = field.bed + field.warp * 0.28;",
                  "    survey.mineral = 0.19 + field.strata * 0.51;",
                  "    survey.heat = 0.13 + field.warp * 0.4;",
                  *calls, "    return float4(saturate(survey.relief), saturate(survey.mineral), saturate(survey.heat), 1.0);", "}"]
        (ROOT / "shaders/worlds" / f"{name.lower()}.hlsl").write_text("\n".join(lines) + "\n")

if __name__ == "__main__":
    generate()
