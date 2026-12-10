"""reads.py <repo root> <flags-fx.tsv>: per review set: which flagged product files, golden dirs or whole fixture dirs its `reads` file names."""
import os, sys, glob
root, ffx = sys.argv[1], sys.argv[2]
flagged = {}
for line in open(ffx):
    rel, member, flags = line.rstrip("\n").split("\t")
    parts = rel.split("/")
    src = "tests/fixtures/" + "/".join(parts[:3]) + ".kt"   # kotlin/ownership/X/... -> tests/fixtures/kotlin/ownership/X.kt
    if parts[0] == "review": src = "tests/fixtures/review/" + parts[1] + "/" + parts[2] + ".kt"
    flagged.setdefault(src, []).append((member, flags))
golden_dirs = ["tests/fixtures/expected/ir", "tests/fixtures/expected/manifest", "tests/fixtures/expected/lean", "tests/fixtures/expected/evidence"]
for rf in sorted(glob.glob(os.path.join(root, "tests/fixtures/review/*/reads"))):
    st = rf.split("/")[-2]
    hits = []
    for line in open(rf):
        line = line.strip()
        if not line or line.startswith("#"): continue
        f = line.split()
        if f[0] not in ("fixture", "path", "cli", "status"): pass
        if len(f) < 2: continue
        p = f[1]
        # whole dirs
        for d in golden_dirs + ["tests/fixtures/expected", "tests/fixtures/kotlin", "tests/fixtures/review", "tests/fixtures"]:
            if p == d or p == d + "/": hits.append(("dir", p)); break
        else:
            if p in flagged: hits.append(("flagged-src", p))
            elif p.startswith("tests/fixtures/expected/") and "kotlinc" in p:
                # a golden of a flagged file?
                stem = p.split("kotlinc/")[1].split(".")[0]
                for src in flagged:
                    if src.replace("tests/fixtures/", "").rsplit(".", 1)[0] == stem: hits.append(("flagged-golden", p)); break
            elif p.startswith("tests/fixtures/expected/") and ("/kotlin/" in p or "/review/" in p):
                pass
            elif p.startswith("tests/fixtures/kotlin/") and os.path.isdir(os.path.join(root, p)): hits.append(("dir", p))
            elif p.startswith("tests/fixtures/expected/") and os.path.isdir(os.path.join(root, p)): hits.append(("dir", p))
    if hits:
        kinds = sorted(set(k for k, _ in hits))
        print(st, "|", "; ".join(f"{k}:{p}" for k, p in hits[:12]) + (" ..." if len(hits) > 12 else ""))
