"""Compile the checked-in HLSL sources and emit WebGL 2 deployment inputs."""
import argparse
import json
import shutil
import subprocess
import tempfile
from pathlib import Path
from worlds import WORLDS

ROOT = Path(__file__).resolve().parents[1]
WEB = ROOT / "docs/assets"
CLASSES = ["Ferric", "Pelagic", "Volcanic", "Glacial", "Aeolian", "Karst"]

def compile_shader(source, output, vertex=False):
    stage = "vert" if vertex else "frag"
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as directory:
        binary = Path(directory) / "shader.spv"
        compiler = shutil.which("glslangValidator") or shutil.which("glslang")
        if not compiler:
            raise SystemExit("Install glslang to compile HLSL.")
        subprocess.run([compiler, "-D", "-V", "-Od", "-S", stage, "-e", "main",
                        "-o", str(binary), str(source)], check=True)
        subprocess.run(["spirv-val", str(binary)], check=True)
        direction = "out" if vertex else "in"
        subprocess.run(["spirv-cross", str(binary), "--es", "--version", "300",
                        "--rename-interface-variable", direction, "0", "vUv",
                        "--output", str(output)], check=True)
        # World space noise and the UV -> longitude conversion require highp on mobile GPUs.
        source_text = output.read_text().replace("precision mediump float;", "precision highp float;")
        output.write_text(source_text.rstrip() + "\n")

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--world-dir", type=Path, default=ROOT / "build/worlds")
    args = parser.parse_args()
    compile_shader(ROOT / "shaders/fullscreen.hlsl", WEB / "gpu/screen.vert", True)
    compile_shader(ROOT / "shaders/observatory.hlsl", WEB / "gpu/orbit.frag")
    manifest = []
    for i, (name, kind, palette, haze, ring, notes) in enumerate(WORLDS):
        slug = name.lower()
        compile_shader(ROOT / "shaders/worlds" / f"{slug}.hlsl", args.world_dir / f"{slug}.frag")
        manifest.append(dict(name=name, slug=slug, kind=kind, family=CLASSES.index(kind),
                             palette=palette.split(), haze=haze, ring=ring, notes=notes,
                             id=f"RG–{i+1:03}"))
    (WEB / "worlds.json").write_text(json.dumps(manifest, indent=2) + "\n")

if __name__ == "__main__":
    main()
