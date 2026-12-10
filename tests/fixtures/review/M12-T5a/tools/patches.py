#!/usr/bin/env python3
"""The six emitter plants as patches (the M3-T18 form): each applies strictly, outside any repository, to a copy of the one
existing file of frontend/emit/src/main/java it names; each has exactly one deleted and one added line, and the changed lines of
all patches hash to expected/changed-lines.sha256 (a refreshed patch whose changed lines differ fails until the reviewer re-pins
it; a context-only refresh passes). Usage: patches.py <repo root> <set dir>."""
import hashlib
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile

root, here = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]).resolve()
patches = sorted((here / "patches").glob("*.patch"))
bad = 0
digest = hashlib.sha256()
for patch in patches:
    text = patch.read_text()
    files = re.findall(r"^\+\+\+ b/(\S+)$", text, re.M)
    minus = [l for l in text.splitlines() if l.startswith("-") and not l.startswith("---")]
    plus = [l for l in text.splitlines() if l.startswith("+") and not l.startswith("+++")]
    if len(files) != 1 or not files[0].startswith("frontend/emit/src/main/java/achates/emit/") or len(minus) != 1 or len(plus) != 1:
        print(f"FAIL {patch.name}: one file of frontend/emit, one deleted and one added line"); bad += 1; continue
    source = root / files[0]
    if not source.is_file():
        print(f"FAIL {patch.name}: {files[0]} does not exist"); bad += 1; continue
    with tempfile.TemporaryDirectory() as tmp:
        copy = pathlib.Path(tmp) / files[0]
        copy.parent.mkdir(parents=True)
        shutil.copyfile(source, copy)
        env = dict(os.environ, GIT_CEILING_DIRECTORIES=str(pathlib.Path(tmp).parent))
        r = subprocess.run(["git", "apply", "--check", "-p1", "--unsafe-paths", "--directory=" + tmp, str(patch)],
                           cwd=tmp, env=env, capture_output=True, text=True)
        if r.returncode != 0:
            print(f"FAIL {patch.name}: does not apply strictly: {r.stderr.strip()}"); bad += 1; continue
    digest.update(f"{patch.name}\n{minus[0]}\n{plus[0]}\n".encode())
    print(f"ok {patch.name}: {files[0]}")
expected = (here / "expected/changed-lines.sha256").read_text().split()[0]
actual = digest.hexdigest()
if actual != expected:
    print(f"FAIL changed lines hash {actual}, pinned {expected}"); bad += 1
sys.exit(1 if bad else 0)
