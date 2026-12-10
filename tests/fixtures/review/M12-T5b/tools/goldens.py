#!/usr/bin/env python3
"""PLAN 11.6: the golden change of M12-T5b against a base revision, read as data. Every changed golden is a Tv.lean (under
tests/fixtures/expected/lean or lean/ProofRegression/Models); its diff is exactly the header's stage (0 or 1 to 2), records
turned `tv-covered: no` to `yes`, and the theorem line pair written under each (section 7's form); no record or theorem is
removed, no other golden (IR, manifest, Funs, Ir.lean, Main.lean, evidence) changes, and the counts are the request's
(772 files, 1,106 theorems). The construct reading of each record (kinds vs the covered set, callee closure) is the
M12-T4 set's (tools/goldens4.py, brought to stage 2). Usage: goldens.py <repo root> <base rev> [<files> <theorems>]."""
import pathlib, re, subprocess, sys

root = pathlib.Path(sys.argv[1]).resolve()
base = sys.argv[2]
want_files, want_theorems = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (None, None)
bad = 0
names = subprocess.run(["git", "diff", "--name-only", f"{base}...HEAD", "--", "tests/fixtures/expected", "lean/ProofRegression/Models", "conformance", "tests/fixtures/java", "tests/fixtures/kotlin", "tests/fixtures/public"],
                       cwd=root, capture_output=True, text=True, check=True).stdout.split()
others = [n for n in names if not n.endswith("/Tv.lean")]
if others:
    print("FAIL goldens other than Tv.lean change:", others[:10]); bad += 1
tvs = [n for n in names if n.endswith("/Tv.lean")]
THEOREM = re.compile(r'^theorem (\S+)\.tv : _root_\.Sem\.tv _root_\.(\S+)\.doc "([^"]+)" _root_\.(\S+) \[([^\]]*)\] \[([^\]]*)\] := by$')
added_theorems = 0
products_theorems = 0
for n in tvs:
    diff = subprocess.run(["git", "diff", "--no-color", f"{base}...HEAD", "--", n], cwd=root, capture_output=True, text=True, check=True).stdout
    lines = diff.splitlines()
    # git groups a hunk's deleted lines before its added lines: compare the two sides as counts
    # a deleted Lean comment starts with `---` in the diff: exclude only the two file headers
    minus = [l[1:] for l in lines if l.startswith("-") and not l.startswith(("--- a/", "--- /dev/null"))]
    plus = [l[1:] for l in lines if l.startswith("+") and not l.startswith(("+++ b/", "+++ /dev/null"))]
    old_stage = [l for l in minus if re.match(r"^-- Translation validation, stage [01] \(design m12-t1 sections 7 and 9\)\.$", l)]
    new_stage = [l for l in plus if l == "-- Translation validation, stage 2 (design m12-t1 sections 7 and 9)."]
    no = [l for l in minus if l == "-- tv-covered: no"]
    yes = [l for l in plus if l == "-- tv-covered: yes"]
    theorems = [l for l in plus if THEOREM.match(l)]
    tactics = [l for l in plus if l == "  achates_tv"]
    state_ok = (len(minus) == len(old_stage) + len(no) and len(plus) == len(new_stage) + len(yes) + len(theorems) + len(tactics)
                and len(old_stage) == len(new_stage) == 1 and len(no) == len(yes) == len(theorems) == len(tactics)
                # a package already covered at stage 1 is relabelled stage 2 (the table's highest stage) with no new record
                and (len(no) >= 1 or old_stage[0].startswith("-- Translation validation, stage 1 ")))
    stage_seen, turned = bool(old_stage), len(no)
    added_theorems += len(theorems) if state_ok else 0
    if n.startswith("lean/ProofRegression/Models/") and state_ok: products_theorems += len(theorems)
    if not state_ok:
        extra = [l for l in minus if l not in old_stage and l != "-- tv-covered: no"] + [l for l in plus if l not in new_stage and l != "-- tv-covered: yes" and l != "  achates_tv" and not THEOREM.match(l)]
        print(f"FAIL {n}: a change beyond the header's stage, a record's coverage and its theorem: {extra[:3]} (-{len(minus)} +{len(plus)})"); bad += 1; continue
    # the whole file still reads: header stage 2, records, theorems exactly under `yes`
    text = (root / n).read_text(encoding="utf-8")
    recs = re.findall(r'-- tv-method: ".*"\n-- tv-kinds: .*\n-- tv-covered: (yes|no)\n(theorem [^\n]*\n  achates_tv\n)?', text)
    for cov, th in recs:
        if (cov == "yes") != bool(th):
            print(f"FAIL {n}: a record's coverage and theorem disagree"); bad += 1; break
    if "\n-- Translation validation, stage 2 (design m12-t1 sections 7 and 9).\n" not in text:
        print(f"FAIL {n}: not at stage 2 after the change"); bad += 1
fixtures = [n for n in tvs if n.startswith("tests/fixtures/expected/")]
products = [n for n in tvs if n.startswith("lean/ProofRegression/Models/")]
print(f"{len(fixtures)} fixture Tv.lean goldens and {len(products)} suite Tv products changed, {added_theorems} theorems added, none removed, no other golden changed" if not bad else f"{len(tvs)} files read")
if want_files is not None and (len(fixtures) != want_files or added_theorems - products_theorems != want_theorems):
    print(f"FAIL counts: {len(fixtures)} fixture files / {added_theorems - products_theorems} theorems; the request says {want_files} / {want_theorems}"); bad += 1
sys.exit(1 if bad else 0)
