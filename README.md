# Riftglass Atlas

An interactive HLSL observatory for eighteen fictional worlds. Turn a planet into the light to see relief along the terminator, then switch to its thermal survey to find buried volcanic arcs. On ringed worlds the rings cast shadows on the surface, and the planet eclipses the rings.

**[Open the observatory](https://yann1s2.github.io/riftglass-atlas/)** · **[Visit the ice world Iskra](https://yann1s2.github.io/riftglass-atlas/#iskra)**

![Riftglass Atlas showing the ringed ferric world Vespera](media/observatory.jpg)

## At the eyepiece

- Drag the globe to turn it. With the viewport focused, the arrow keys turn the camera and Space pauses or resumes rotation.
- Move **Sun angle** across the horizon to see terrain and ring shadows move. **Magnification** changes the scale of the globe.
- **Optical** shows surface materials, **Relief** shows elevation contours, and **Thermal** combines residual geological heat with illumination.
- **Surface map** unfolds the same survey into a longitude–latitude map. Drag horizontally to pan. **Capture** downloads the current viewport as a PNG.
- Select a world in the catalogue or move between plates with the arrows. The URL fragment links directly to your selected world. Rotation starts paused when reduced motion is enabled.

## Run locally

With Python 3 installed, run the following from the repository root, then open **http://localhost:8000** in a WebGL 2 browser.

```sh
python3 -m http.server 8000 --directory docs
```

All runtime assets ship with the repository. The browser loads one survey map at a time.

## Inside the instrument

| Source | Purpose |
| --- | --- |
| `shaders/worlds/*.hlsl` | Eighteen planet-specific terrain programs. Each evaluates 24 local tangent frames distributed over a sphere. |
| `shaders/core/terrain.hlsl` | Seamless object-space noise, warped continental fields, strata and fine grain. |
| `shaders/observatory.hlsl` | Live globe and map projections, relief shading, atmosphere, sensors, illumination and analytic rings. |
| `shaders/fullscreen.hlsl` | A vertex-ID-driven fullscreen triangle shared by both passes. |
| `tools/provinces.py`, `tools/worlds.py` | Deterministic geological program generator and the authored world catalogue. |
| `docs/` | The static WebGL 2 viewer, compiled display shaders, survey textures and catalogue portraits. |

The HLSL sources contain **25,866 code lines**, excluding comments and blank lines. Of these, **25,626** belong to the generated, checked-in world programs. Each province combines multiple oriented events such as a fault, dune field, impact basin or volcanic vent. Each event changes elevation, mineral abundance or residual heat inside its footprint. The generator uses fixed seeds so its output can be inspected, edited and reproduced. Run `python3 tools/count.py` for the per-file count.

At build time, glslang compiles each world to SPIR-V, spirv-val validates it, and SPIRV-Cross translates it to GLSL ES. The baker runs the translated programs on a 1536 × 768 grid and saves elevation, mineral abundance and heat in the RGB channels of a lossless texture. The browser uses the translated **display** shader to light these maps in real time. Every planet and catalogue portrait comes from this pipeline.

## Rebuild the shaders and maps

Install Python 3, Node.js 20 or later, glslang, SPIRV-Tools and SPIRV-Cross. The three shader tools must be on your PATH. From the repository root:

```sh
npm ci
npx playwright install chromium
python3 tools/provinces.py
python3 tools/build.py
npm run bake
```

To preserve direct edits to a world shader, start at `tools/build.py` after installing dependencies. The provinces step regenerates the eighteen world files. The intermediate world fragment shaders go to `build/worlds/`. The browser assets go to `docs/assets/`. Set `CHROMIUM_PATH` to use an existing Chromium executable for baking.
