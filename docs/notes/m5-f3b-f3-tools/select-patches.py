#!/usr/bin/env python3
"""The plan's selection rule, in catalog order; run from the task worktree root."""
from pathlib import Path
import subprocess
import tomllib

changed = set(subprocess.check_output(["git", "diff", "--name-only", "main"], text=True).splitlines())
selected = []
for entry in tomllib.loads(Path("mutation/catalog.toml").read_text())["mutant"]:
    if entry.get("kind") != "java-patch":
        continue
    patch = Path("mutation/patches") / (entry["id"] + ".patch")
    touched = {line.split(" b/", 1)[1] for line in patch.read_text().splitlines() if line.startswith("diff --git ")}
    if touched & changed:
        selected.append(entry["id"])
print(",".join(selected))
