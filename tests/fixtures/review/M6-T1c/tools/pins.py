"""pins.py <repo root> <flags-k.tsv> <flags-fx.tsv>: for every flagged member of a review set (flags-k.tsv: probe-only files; flags-fx.tsv: promoted ones), the files under the set's
expected/ (and tools/, probes/, run.sh) that name the member's method or field name, with counts. Output: set \t member \t flags \t hits."""
import os, re, sys, collections
root, fk, ffx = sys.argv[1], sys.argv[2], sys.argv[3]
rows = []
for tsv, kind in ((fk, "probe"), (ffx, "promoted")):
    for line in open(tsv):
        rel, member, flags = line.rstrip("\n").split("\t")
        if kind == "promoted":
            if not rel.startswith("review/"): continue
            st = rel.split("/")[1]
        else:
            st = rel.split("/")[0]
        rows.append((st, kind, member, flags))
cache = {}
def files_of(st):
    if st in cache: return cache[st]
    out = []
    d = os.path.join(root, "tests/fixtures/review", st)
    for dp, dn, fn in os.walk(d):
        for f in fn:
            p = os.path.join(dp, f)
            try: out.append((os.path.relpath(p, d), open(p, encoding="utf-8", errors="replace").read()))
            except Exception: pass
    cache[st] = out
    return out
def name_of(member):
    if "#" in member:
        m = member.split("#", 1)[1]
        return m.split("(")[0]
    return member.split(".", 1)[1].split(":")[0]
for st, kind, member, flags in rows:
    name = name_of(member)
    cls = (member.split("#")[0] if "#" in member else member.split(".")[0]).split("/")[-1]
    hits = collections.Counter()
    pat = re.compile(r"(?<![A-Za-z0-9_$])" + re.escape(name) + r"(?![A-Za-z0-9_])")
    for rel, text in files_of(st):
        if rel.endswith(".kt"): continue
        n = len(pat.findall(text))
        if n: hits[rel] += n
    print("\t".join([st, kind, member, flags, "; ".join(f"{k}:{v}" for k, v in sorted(hits.items()))]))
