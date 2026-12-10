"""dry.py <repo root> <flags tsv> <scratch dir> [<file key>...]: dry run of the flag activation on today's goldens: for every kotlinc file with a flagged member (flags-fx.tsv), set the reader's
flags on a copy of its IR golden, then the product's validate-ir, check and lean (main's checker and emitter already read the flags,
M6-T1e), and diff against the IR, manifest and Lean goldens. Prints one block per file (paths under the root are printed relative)."""
import os, sys, json, subprocess, shutil, collections, difflib
root, tsv, scratch = sys.argv[1], sys.argv[2], sys.argv[3]
only = sys.argv[4:]
A = os.path.join(root, "frontend/cli/build/install/achates/bin/achates")
by_file = collections.OrderedDict()
for line in open(tsv):
    rel, member, flags = line.rstrip("\n").split("\t")
    parts = rel.split("/")
    key = "/".join(parts[:3])  # kotlin/ownership/X or review/M4/KAccepts
    by_file.setdefault(key, []).append((member, flags.split(",")))
env = dict(os.environ, ACHATES_NO_REBUILD="1")
for key, members in by_file.items():
    if only and key not in only: continue
    ir = os.path.join(root, "tests/fixtures/expected/ir/kotlinc", key + ".ir.json")
    mf = os.path.join(root, "tests/fixtures/expected/manifest/kotlinc", key + ".manifest.json")
    ld = os.path.join(root, "tests/fixtures/expected/lean/kotlinc", key)
    print("=== " + key)
    if not os.path.exists(ir):
        print("  no IR golden (" + ir.replace(root + "/", "") + "): " + ", ".join(m for m, _ in members)); continue
    doc = json.load(open(ir))
    methods = {m["id"]: m for m in doc["methods"]}
    classes = {c["name"]: c for c in doc.get("classes", [])}
    applied = []
    for member, flags in members:
        if "#" in member:
            cls, rest = member.split("#", 1)
            mid = cls.replace("/", ".") + "#" + rest
            m = methods.get(mid)
            if m is None: print("  not in the document: " + mid + " " + ",".join(flags)); continue
            if "refused" in m: print("  refused by the lifter, no slot: " + mid + " " + ",".join(flags) + " [" + ",".join(r["code"] for r in m["refused"]) + "]"); continue
            params = [p for p in m["params"] if p["name"] != "this"] if m["params"] and m["params"][0]["name"] == "this" else m["params"]
            for f in flags:
                pos, fl = f.split(":")
                if pos == "ret": m["ret"][fl] = True; applied.append(mid + " ret " + fl)
                else:
                    i = int(pos[1:]); params[i][fl] = True; applied.append(mid + " " + params[i]["name"] + " " + fl)
        else:
            cls, rest = member.split(".", 1)
            fname, fdesc = rest.split(":", 1)
            c = classes.get(cls.replace("/", "."))
            if c is None: print("  no class record: " + cls.replace("/", ".") + "." + fname + " " + ",".join(flags)); continue
            fld = [x for x in c["fields"] if x["name"] == fname]
            if not fld: print("  no field record: " + cls + "." + fname); continue
            for f in flags:
                fld[0][f.split(":")[1]] = True; applied.append(cls.replace("/", ".") + "." + fname + " field " + f.split(":")[1])
    for a in applied: print("  set: " + a)
    if not applied: continue
    out = os.path.join(scratch, key.replace("/", "_"))
    shutil.rmtree(out, ignore_errors=True); os.makedirs(out)
    # canonical bytes: achates writes them; a json.dump is not canonical, so round-trip through the product is not possible without
    # extract. Compare the golden's lines after a textual flag flip instead (the flag flip keeps section 9's layout).
    text = open(ir).read()
    lines = text.split("\n")
    # textual flip: walk the methods in the golden text by id, flip the named flags
    cur = None; curparams = []; flipped = 0; moved = []
    want = collections.defaultdict(set)
    for a in applied:
        f = a.split(" ")
        want[f[0]].add((f[1], f[2]))
    for i, l in enumerate(lines):
        s = l.strip()
        if s.startswith('"id": '):
            cur = json.loads("{" + s.rstrip(",") + "}")["id"]; curparams = list(want.get(cur, []))
        elif s.startswith('{"name":') and cur is not None and '"type"' in s and '"nullable"' in s and '"final"' not in s:
            o = json.loads(s.rstrip(","))
            for (what, fl) in list(curparams):
                if what == o.get("name"):
                    lines[i] = l.replace('"%s":false' % fl, '"%s":true' % fl); flipped += 1; moved.append(i + 1)
        elif s.startswith('"ret": ') and cur is not None:
            for (what, fl) in list(curparams):
                if what == "ret":
                    lines[i] = l.replace('"%s":false' % fl, '"%s":true' % fl); flipped += 1; moved.append(i + 1)
        elif s.startswith('"name": ') and '"kind"' not in s:
            pass
    # fields: class records are {"name":..., "type":..., "final":..., "nullable":..., "unsigned":...} lines under "fields"
    incls = None
    for i, l in enumerate(lines):
        s = l.strip()
        if s.startswith('"name": "') and i + 1 < len(lines) and '"kind"' in lines[i + 1]:
            incls = json.loads("{" + s.rstrip(",") + "}")["name"]
        elif s.startswith('{"name":') and '"final"' in s and incls is not None:
            o = json.loads(s.rstrip(","))
            for (what, fl) in want.get(incls + "." + o["name"], set()) | set((w, f) for (w, f) in want.get(incls, set()) if False):
                pass
            for a in applied:
                f = a.split(" ")
                if f[1] == "field" and f[0] == incls + "." + o["name"] and ('"%s":false' % f[2]) in l:
                    lines[i] = l.replace('"%s":false' % f[2], '"%s":true' % f[2]); flipped += 1; moved.append(i + 1)
    new_ir = os.path.join(out, "flagged.ir.json")
    open(new_ir, "w").write("\n".join(lines))
    print("  IR golden lines that flip (%d): %s" % (flipped, " ".join(str(x) for x in moved)))
    if flipped != len(applied): print("  WARNING: applied %d flags but flipped %d lines" % (len(applied), flipped))
    r = subprocess.run([A, "validate-ir", new_ir], capture_output=True, text=True, env=env)
    print("  validate-ir: rc=%d %s" % (r.returncode, (r.stdout + r.stderr).strip().replace("\n", " | ").replace(root + "/", "")[:300]))
    new_mf = os.path.join(out, "flagged.manifest.json")
    r = subprocess.run([A, "check", "--out=" + new_mf, new_ir], capture_output=True, text=True, env=env)
    if r.returncode != 0: print("  check: rc=%d %s" % (r.returncode, (r.stdout + r.stderr).strip()[:300])); continue
    old = json.load(open(mf)); new = json.load(open(new_mf))
    om = {m["id"]: m for m in old["methods"]}; nm = {m["id"]: m for m in new["methods"]}
    def show(m):
        if m["status"] == "ACCEPTED":
            return "ACCEPTED reads=%s writes=%s ret=%s assumes=%s" % (m.get("reads"), m.get("writes"), (m.get("returns") or {}).get("kind"), [a for a in m.get("assumes", []) if a.startswith("nonnull") or a.startswith("unshared")])
        return "REJECTED " + " ".join(r["code"] + ("@%d" % r["line"] if "line" in r else "") + (":" + r["detail"] if "detail" in r else "") for r in m["reasons"])
    for mid in sorted(set(om) | set(nm)):
        a = show(om[mid]) if mid in om else "(absent)"; b = show(nm[mid]) if mid in nm else "(absent)"
        if a != b: print("  manifest moves: %s\n     today: %s\n     flagged: %s" % (mid, a, b))
    print("  manifest ir_sha256 moves: %s -> %s" % (old["ir_sha256"][:12], new["ir_sha256"][:12]))
    new_ld = os.path.join(out, "lean")
    r = subprocess.run([A, "lean", "--manifest=" + new_mf, "--out=" + new_ld, new_ir], capture_output=True, text=True, env=env)
    if r.returncode != 0: print("  lean: rc=%d %s" % (r.returncode, (r.stdout + r.stderr).strip()[:300])); continue
    for fn in sorted(os.listdir(ld)):
        a = open(os.path.join(ld, fn)).read().splitlines(); b = open(os.path.join(new_ld, fn)).read().splitlines() if os.path.exists(os.path.join(new_ld, fn)) else []
        d = [l for l in difflib.unified_diff(a, b, lineterm="", n=0) if l.startswith(("+", "-")) and not l.startswith(("+++", "---"))]
        if d: print("  lean %s: %d changed lines, e.g. %s" % (fn, len(d), " / ".join(d[:4])[:300]))
    for fn in sorted(os.listdir(new_ld)):
        if not os.path.exists(os.path.join(ld, fn)) and fn.endswith(".lean"): print("  lean new file: " + fn)
