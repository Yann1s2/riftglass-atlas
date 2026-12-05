"""Count physical HLSL code lines after removing line and block comments."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1] / "shaders"
total = 0
for shader in sorted(root.rglob("*.hlsl")):
    source = re.sub(r"/\*.*?\*/", lambda m: "\n" * m[0].count("\n"), shader.read_text(), flags=re.S)
    lines = sum(bool(line.split("//", 1)[0].strip()) for line in source.splitlines())
    print(f"{lines:5}  {shader.relative_to(root)}")
    total += lines
print(f"{total:5}  Total HLSL code lines")
