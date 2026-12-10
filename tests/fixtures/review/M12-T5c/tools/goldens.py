#!/usr/bin/env python3
"""PLAN 11.6: the golden change of M12-T5c against a base revision, read as data. Every changed golden is a Tv.lean (under
tests/fixtures/expected/lean or lean/ProofRegression/Models); its diff is exactly the header's stage (0, 1 or 2 to 3), records
turned `tv-covered: no` to `yes`, and the theorem line pair written under each (design section 7's form, its `writes` and
words from Ir.lean's entries); no record or theorem is removed, no other golden (IR, manifest, Funs, Types, Ir.lean, Main.lean,
evidence) changes, and the counts are the request's. Every record turned covered has only kinds of stages 1 to 3 (the covered
set's data file) and no record left uncovered has only those kinds unless a callee of its is uncovered (the M12-T4 set's
reading, tools/goldens4.py, is the full oracle; this is the direct check over the diff).
Usage: goldens.py <repo root> <base rev> [<files> <theorems>]."""
import pathlib, re, subprocess, sys

root = pathlib.Path(sys.argv[1]).resolve()
base = sys.argv[2]
want_files, want_theorems = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (None, None)
bad = 0
covered = set()
for line in (root / "frontend/emit/src/main/resources/achates/emit/tv-covered.txt").read_text().splitlines():
    if line.strip() and not line.lstrip().startswith("#"):
        stage, kind = line.split()
        if stage in ("1", "2", "3"): covered.add(kind)
names = subprocess.run(["git", "diff", "--name-only", f"{base}...HEAD", "--", "tests/fixtures/expected", "lean/ProofRegression/Models", "conformance", "tests/fixtures/java", "tests/fixtures/kotlin", "tests/fixtures/public"],
                       cwd=root, capture_output=True, text=True, check=True).stdout.split()
others = [n for n in names if not n.endswith("/Tv.lean")]
if others:
    print("FAIL goldens other than Tv.lean change:", others[:10]); bad += 1
tvs = [n for n in names if n.endswith("/Tv.lean")]
THEOREM = re.compile(r'^theorem (\S+)\.tv : _root_\.Sem\.tv _root_\.(\S+)\.doc "([^"]+)" _root_\.(\S+) \[([^\]]*)\] \[([^\]]*)\] := by$')
added_theorems = 0
products_theorems = 0
diff = subprocess.run(["git", "diff", "--no-color", "-U0", f"{base}...HEAD", "--"] + tvs, cwd=root, capture_output=True, text=True, check=True).stdout
per_file = {}
for chunk in re.split(r"^(?=diff --git )", diff, flags=re.M):
    m = re.match(r"diff --git a/(\S+) b/", chunk)
    if m: per_file[m[1]] = chunk
for n in tvs:
    lines = per_file.get(n, "").splitlines()
    minus = [l[1:] for l in lines if l.startswith("-") and not l.startswith(("--- a/", "--- /dev/null"))]
    plus = [l[1:] for l in lines if l.startswith("+") and not l.startswith(("+++ b/", "+++ /dev/null"))]
    old_stage = [l for l in minus if re.match(r"^-- Translation validation, stage [012] \(design m12-t1 sections 7 and 9\)\.$", l)]
    new_stage = [l for l in plus if l == "-- Translation validation, stage 3 (design m12-t1 sections 7 and 9)."]
    no = [l for l in minus if l == "-- tv-covered: no"]
    yes = [l for l in plus if l == "-- tv-covered: yes"]
    theorems = [l for l in plus if THEOREM.match(l)]
    tactics = [l for l in plus if l == "  achates_tv"]
    state_ok = (len(minus) == len(old_stage) + len(no) and len(plus) == len(new_stage) + len(yes) + len(theorems) + len(tactics)
                and len(old_stage) == len(new_stage) == 1 and len(no) == len(yes) == len(theorems) == len(tactics)
                # a package already covered at an earlier stage is relabelled stage 3 with no new record
                and (len(no) >= 1 or not old_stage[0].startswith("-- Translation validation, stage 0 ")))
    added_theorems += len(theorems) if state_ok else 0
    if n.startswith("lean/ProofRegression/Models/") and state_ok: products_theorems += len(theorems)
    if not state_ok:
        extra = [l for l in minus if l not in old_stage and l != "-- tv-covered: no"] + [l for l in plus if l not in new_stage and l != "-- tv-covered: yes" and l != "  achates_tv" and not THEOREM.match(l)]
        print(f"FAIL {n}: a change beyond the header's stage, a record's coverage and its theorem: {extra[:3]} (-{len(minus)} +{len(plus)})"); bad += 1; continue
    # the whole file still reads: header stage 3, records, theorems exactly under `yes`, covered kinds under `yes`
    text = (root / n).read_text(encoding="utf-8")
    recs = re.findall(r'-- tv-method: "([^"]*)"\n-- tv-kinds: (.*)\n-- tv-covered: (yes|no)\n(theorem [^\n]*\n  achates_tv\n)?', text)
    for mid, kinds, cov, th in recs:
        if (cov == "yes") != bool(th):
            print(f"FAIL {n}: a record's coverage and theorem disagree"); bad += 1; break
        kinds = set(kinds.split(",")) if kinds else set()
        if cov == "yes" and not kinds <= covered:
            print(f"FAIL {n}: {mid} covered with kinds outside stages 1 to 3: {sorted(kinds - covered)}"); bad += 1; break
        if cov == "no" and kinds <= covered and not any(k.startswith("call.") for k in kinds):
            print(f"FAIL {n}: {mid} uncovered with every kind in stages 1 to 3 and no call"); bad += 1; break
    if "\n-- Translation validation, stage 3 (design m12-t1 sections 7 and 9).\n" not in text:
        print(f"FAIL {n}: not at stage 3 after the change"); bad += 1
fixtures = [n for n in tvs if n.startswith("tests/fixtures/expected/")]
products = [n for n in tvs if n.startswith("lean/ProofRegression/Models/")]
print(f"{len(fixtures)} fixture Tv.lean goldens and {len(products)} suite Tv products changed, {added_theorems} theorems added ({products_theorems} in the products), none removed, no other golden changed" if not bad else f"{len(tvs)} files read")
if want_files is not None and (len(fixtures) != want_files or added_theorems - products_theorems != want_theorems):
    print(f"FAIL counts: {len(fixtures)} fixture files / {added_theorems - products_theorems} theorems; the request says {want_files} / {want_theorems}"); bad += 1
sys.exit(1 if bad else 0)
