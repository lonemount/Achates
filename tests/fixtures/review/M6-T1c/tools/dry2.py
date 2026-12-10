"""Set-level dry run: dry2.py <repo root> <class dir> <flags tsv> <dump root> <scratch dir>: extract every method of the class files under
<class dir> (compiler kotlinc, the pinned stdlib on the class path), check it; then set the reader's flags (the tsv lines whose
class files are under the dir) on the document and check again; print the IR flag lines and every method whose verdict or reasons move.
The flags tsv is Dump1c's output over <dump root>; only the lines whose class file sits under <class dir> are set."""
import os, sys, json, subprocess, shutil
root, cdir, tsv, dumproot, scratch = sys.argv[1], os.path.realpath(sys.argv[2]), sys.argv[3], os.path.realpath(sys.argv[4]), sys.argv[5]
A = os.path.join(root, "frontend/cli/build/install/achates/bin/achates")
lib = os.path.join(root, "frontend/cli/build/install/achates/lib")
stdlib = [os.path.join(lib, f) for f in os.listdir(lib) if f.startswith("kotlin-stdlib-")][0]
rcp = os.environ["RCP"]  # the class path Dump1c and List1c were compiled with (README)
env = dict(os.environ, ACHATES_NO_REBUILD="1")
out = os.path.join(scratch, cdir.replace("/", "_").strip("_"))
shutil.rmtree(out, ignore_errors=True); os.makedirs(out)
ids = subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-cp", os.environ["CLS"] + ":" + rcp, "List1c", cdir], capture_output=True, text=True, check=True).stdout.split()
ir = os.path.join(out, "today.ir.json")
r = subprocess.run([A, "extract", "--compiler=kotlinc", "--classpath=" + cdir + ":" + stdlib, "--out=" + ir] + ["--entry=" + i for i in ids], capture_output=True, text=True, env=env)
if r.returncode != 0: print("extract rc=%d %s" % (r.returncode, (r.stdout + r.stderr)[:500])); sys.exit(1)
doc = json.load(open(ir))
methods = {m["id"]: m for m in doc["methods"]}
classes = {c["name"]: c for c in doc.get("classes", [])}
applied = []; notes = []
for line in open(tsv):
    rel, member, flags = line.rstrip("\n").split("\t")
    if not os.path.realpath(os.path.join(dumproot, rel)).startswith(cdir + "/"): continue
    if "#" in member:
        cls, rest = member.split("#", 1); mid = cls.replace("/", ".") + "#" + rest
        m = methods.get(mid)
        if m is None: notes.append("not in the document: " + mid); continue
        if "refused" in m: notes.append("refused by the lifter, no slot: " + mid + " [" + ",".join(x["code"] for x in m["refused"]) + "] " + flags); continue
        params = m["params"][1:] if m["params"] and m["params"][0]["name"] == "this" else m["params"]
        for f in flags.split(","):
            pos, fl = f.split(":")
            if pos == "ret": m["ret"][fl] = True; applied.append(mid + " ret " + fl)
            else: params[int(pos[1:])][fl] = True; applied.append(mid + " " + params[int(pos[1:])]["name"] + " " + fl)
    else:
        cls, rest = member.split(".", 1); fname = rest.split(":")[0]
        c = classes.get(cls.replace("/", "."))
        if c is None: notes.append("no class record: " + cls.replace("/", ".") + "." + fname + " " + flags); continue
        fld = [x for x in c["fields"] if x["name"] == fname]
        if not fld: notes.append("no field record: " + cls + "." + fname); continue
        for f in flags.split(","): fld[0][f.split(":")[1]] = True; applied.append(cls.replace("/", ".") + "." + fname + " field " + f.split(":")[1])
for n in notes: print("  " + n)
for a in applied: print("  set: " + a)
ir2 = os.path.join(out, "flagged.ir.json")
json.dump(doc, open(ir2, "w"), indent=1)
r = subprocess.run([A, "validate-ir", ir2], capture_output=True, text=True, env=env)
print("  validate-ir (flagged, non-canonical bytes): rc=%d %s" % (r.returncode, (r.stdout + r.stderr).strip().replace("\n", " | ").replace(root + "/", "")[:200]))
def check(irf, mf):
    r = subprocess.run([A, "check", "--out=" + mf, irf], capture_output=True, text=True, env=env)
    if r.returncode != 0: print("  check rc=%d %s" % (r.returncode, (r.stdout + r.stderr)[:400])); sys.exit(1)
    return {m["id"]: m for m in json.load(open(mf))["methods"]}
def show(m):
    if m["status"] == "ACCEPTED":
        return "ACCEPTED reads=%s writes=%s ret=%s" % (m.get("reads"), m.get("writes"), (m.get("returns") or {}).get("kind"))
    return "REJECTED " + " ".join(r["code"] + ("@%d" % r["line"] if "line" in r else "") + (":" + r["detail"] if "detail" in r else "") for r in m["reasons"])
om = check(ir, os.path.join(out, "today.manifest.json")); nm = check(ir2, os.path.join(out, "flagged.manifest.json"))
moved = 0
for mid in sorted(set(om) | set(nm)):
    a = show(om[mid]) if mid in om else "(absent)"; b = show(nm[mid]) if mid in nm else "(absent)"
    if a != b: moved += 1; print("  moves: %s\n     today:   %s\n     flagged: %s" % (mid, a, b))
print("  %d methods in the document, %d flags set, %d verdicts move" % (len(om), len(applied), moved))
