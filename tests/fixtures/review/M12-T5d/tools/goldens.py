#!/usr/bin/env python3
"""PLAN 11.6: the golden change of M12-T5d against a base revision, read as data. Every changed golden is a Tv.lean (under
tests/fixtures/expected/lean or lean/ProofRegression/Models) or one of the five Ir.lean of the marker packages. A Tv.lean's
records are read on both sides as a map from the method id to (kinds, covered, theorem line): the same methods with the same
kinds on both sides (the records' order may change: the theorems are written callee-first since M12-T5d; the M12-T4 set's
tools/goldens4.py pins that order and the coverage reading against the IR); no record turns `yes` to `no`; a record already
covered keeps its theorem line; a record turned covered has only kinds of stages 1 to 4 and gets a theorem line in section 7's
form whose writes and words are its Ir.lean entries row; a record turned covered has a stage-4 kind, or calls (in the model of
its package, Funs.lean) a method of the package that turned covered (the callee closure); a record left uncovered carries
call.overlap or calls one that is uncovered; the header's stage is 4 exactly when a record is covered. An Ir.lean changes only by a
`def helpers` block before `end Ir` (the M12-T4 set reads its rows). The counts are the request's. Usage: goldens.py <repo root>
<base rev> [<Tv files> <theorems> <Ir files>]."""
import pathlib, re, subprocess, sys

root = pathlib.Path(sys.argv[1]).resolve()
base = sys.argv[2]
want = tuple(int(a) for a in sys.argv[3:6]) if len(sys.argv) > 5 else None
bad = 0


def fail(msg):
    global bad
    print("FAIL " + msg); bad += 1


covered = {}
for line in (root / "frontend/emit/src/main/resources/achates/emit/tv-covered.txt").read_text().splitlines():
    if line.strip() and not line.lstrip().startswith("#"):
        stage, kind = line.split()
        covered[kind] = int(stage)
names = subprocess.run(["git", "diff", "--name-only", f"{base}...HEAD", "--", "tests/fixtures/expected", "lean/ProofRegression/Models", "conformance",
                        "tests/fixtures/java", "tests/fixtures/kotlin", "tests/fixtures/public"], cwd=root, capture_output=True, text=True, check=True).stdout.split()
tvs = [n for n in names if n.endswith("/Tv.lean")]
irs = [n for n in names if n.endswith("/Ir.lean")]
others = [n for n in names if n not in tvs and n not in irs]
if others:
    fail(f"goldens other than Tv.lean and Ir.lean change: {others[:10]}")
RECORD = re.compile(r'-- tv-method: "((?:[^"\\]|\\.)*)"\n-- tv-kinds: (.*)\n-- tv-covered: (yes|no)\n(theorem [^\n]*\n  achates_tv\n)?')
THEOREM = re.compile(r'^theorem (\S+)\.tv : _root_\.Sem\.tv _root_\.(?:\S+\.)?Ir\.doc "((?:[^"\\]|\\.)*)" _root_\.(\S+) \[([^\]]*)\] \[([^\]]*)\] := by\n  achates_tv\n$')
STAGE = re.compile(r"^-- Translation validation, stage ([0-4]) \(design m12-t1 sections 7 and 9\)\.$", re.M)
ENTRY = re.compile(r'^  , \[\("((?:[^"\\]|\\.)*)", \[([^\]]*)\], \[([^\]]*)\]\)\]$', re.M)


def show(rev, path):
    return subprocess.run(["git", "show", f"{rev}:{path}"], cwd=root, capture_output=True, text=True, check=True).stdout


def records(text):
    out = {}
    for mid, kinds, cov, th in RECORD.findall(text):
        out[mid] = (frozenset(kinds.split(",")) if kinds else frozenset(), cov == "yes", th)
    return out


def calls(funs, lean_names):
    """The lifted methods each model function calls, by Lean name: a token `<name>` or `_root_.<name>` (a recursive block writes
    its members' names without the root prefix) inside the block under `-- <id> (<compiler>)`, the method's own join and loop
    functions included."""
    out, key = {}, None
    for line in funs.splitlines():
        m = re.match(r"^-- (\S+#\S+) \((?:javac|ecj|kotlinc|assembler)\)$", line)
        if m:
            key = m[1]; out.setdefault(key, set()); continue
        m = re.match(r"^-- (\S+#\S+) (?:loop|join|outline) \d+$", line)
        if m:
            key = m[1]; out.setdefault(key, set()); continue
        if key is None: continue
        for n in re.findall(r"(?:_root_\.)?((?:[^\s()«»,:=]|«[^»]*»)+)", line):
            if n in lean_names: out[key].add(lean_names[n])
    return out


added = products_added = 0
for n in tvs:
    old, new = records(show(base, n)), records((root / n).read_text(encoding="utf-8"))
    text = (root / n).read_text(encoding="utf-8")
    if set(old) != set(new):
        fail(f"{n}: the records' methods differ: -{sorted(set(old) - set(new))[:3]} +{sorted(set(new) - set(old))[:3]}"); continue
    ir = (root / n).with_name("Ir.lean").read_text(encoding="utf-8") if (root / n).with_name("Ir.lean").exists() else ""
    entries = {m[1]: (m[2], m[3]) for m in ENTRY.finditer(ir.split("def helpers", 1)[0])}
    funs = (root / n).with_name("Funs.lean").read_text(encoding="utf-8") if (root / n).with_name("Funs.lean").exists() else ""
    lean_names = {}
    for mid, (kinds, cov, th) in new.items():
        m = THEOREM.match(th) if th else None
        if m: lean_names[m[3]] = mid
    for mid in new:
        m = re.search(r"^-- " + re.escape(mid) + r" \((?:javac|ecj|kotlinc|assembler)\)\ndef (\S+)", funs, re.M)
        if m: lean_names[m[1]] = mid
    callees = calls(funs, lean_names)
    turned = {mid for mid in new if new[mid][1] and not old[mid][1]}
    for mid, (kinds, cov, th) in new.items():
        okinds, ocov, oth = old[mid]
        if kinds != okinds: fail(f"{n}: {mid}: kinds changed {sorted(okinds ^ kinds)}"); break
        if ocov and not cov: fail(f"{n}: {mid}: covered on {base}, uncovered now"); break
        if cov != bool(th): fail(f"{n}: {mid}: coverage and theorem disagree"); break
        if ocov and th != oth: fail(f"{n}: {mid}: the theorem line of an already covered record changed"); break
        if cov:
            if not all(k in covered for k in kinds): fail(f"{n}: {mid}: covered with kinds outside the set {sorted(k for k in kinds if k not in covered)}"); break
            m = THEOREM.match(th)
            if not m or m[2] != mid: fail(f"{n}: {mid}: the theorem line is not section 7's form: {th[:120]}"); break
            if mid not in entries: fail(f"{n}: {mid}: no Ir.entries row"); break
            if (m[4], m[5]) != entries[mid]: fail(f"{n}: {mid}: writes/words differ from the Ir.entries row"); break
            if not ocov and not any(covered[k] == 4 for k in kinds) and not any(c in turned for c in callees.get(mid, ())):
                fail(f"{n}: {mid}: turned covered with no stage-4 kind and no callee that turned covered"); break
        else:
            if "call.overlap" not in kinds and not any(not new[c][1] for c in callees.get(mid, ()) if c in new):
                fail(f"{n}: {mid}: uncovered without call.overlap or an uncovered callee"); break
    stages = STAGE.findall(text)
    if len(stages) != 1 or stages[0] != ("4" if any(c for _, c, _ in new.values()) else "0"):
        fail(f"{n}: the header's stage is {stages}, records covered: {any(c for _, c, _ in new.values())}")
    k = len(turned)
    added += k
    if n.startswith("lean/ProofRegression/Models/"): products_added += k
for n in irs:
    old, new = show(base, n), (root / n).read_text(encoding="utf-8")
    stripped = re.sub(r"\ndef helpers : _root_\.List \(_root_\.String × _root_\.List _root_\.Nat × _root_\.List _root_\.Sem\.Word\) :=\n  _root_\.List\.flatten \[ \[\]\n(?:\n  , \[\(.*\)\]\n)+\n  \]\n(?=\nend Ir\n)", "", new)
    if stripped != old:
        fail(f"{n}: changes beyond a def helpers block before end Ir")
    if not (root / n).with_name("Tv.lean").exists() or str(pathlib.Path(n).with_name("Tv.lean")) not in tvs:
        fail(f"{n}: its Tv.lean did not change (the marker callers turn covered)")
fixtures = [n for n in tvs if n.startswith("tests/fixtures/expected/")]
products = [n for n in tvs if n.startswith("lean/ProofRegression/Models/")]
print(f"{len(fixtures)} fixture Tv.lean goldens, {len(products)} suite Tv products and {len(irs)} Ir.lean goldens changed; {added - products_added} theorems added in the fixtures"
      f" ({products_added} in the products), none removed, no other golden changed" if not bad else f"{len(tvs)} Tv and {len(irs)} Ir files read")
if want is not None and (len(fixtures), added - products_added, len(irs)) != want:
    fail(f"counts: {len(fixtures)} Tv files / {added - products_added} theorems / {len(irs)} Ir files; the request says {want}")
sys.exit(1 if bad else 0)
