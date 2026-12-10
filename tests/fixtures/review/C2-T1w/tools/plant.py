#!/usr/bin/env python3
# plant.py <root> <lib> <out> <file>::<old>::<new> ...: classes of a planted `own` or `emit`, for a class path in front
# of the install's jars. Each edit names a source file under <root>/frontend/{own,emit}/src/main/java and a text that
# must occur exactly once in it; the edited copies go to <out>/src and are compiled alone against <lib>/*.jar into
# <out>/cls. Nothing of the checkout or of the install is changed. The sources are found by their path, never by a
# listing of a directory.
import os, subprocess, sys
root, lib, out = sys.argv[1], sys.argv[2], sys.argv[3]
texts = {}
for arg in sys.argv[4:]:
    f, old, new = arg.split("::", 2)
    t = texts.get(f)
    if t is None:
        t = open(os.path.join(root, f), encoding="utf-8").read()
    if t.count(old) != 1:
        sys.exit("plant: %s: the text to replace occurs %d time(s): %r" % (f, t.count(old), old))
    texts[f] = t.replace(old, new)
files = []
for f, t in texts.items():
    p = os.path.join(out, "src", f)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w", encoding="utf-8").write(t)
    files.append(p)
os.makedirs(os.path.join(out, "cls"), exist_ok=True)
r = subprocess.run(["javac", "-nowarn", "-proc:none", "-cp", os.path.join(lib, "*"), "-d", os.path.join(out, "cls")] + files,
                   capture_output=True, text=True)
if r.returncode != 0:
    sys.exit("plant: javac failed:\n" + r.stderr[-3000:])
