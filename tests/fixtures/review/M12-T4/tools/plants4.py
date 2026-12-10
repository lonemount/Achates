#!/usr/bin/env python3
"""M12-T4 review: the power of goldens4.py on a fake root (plan M12-T5d R4 and R4' and the stage pins).

usage: plants4.py <repo root> <scratch dir>

Builds a root under <scratch> holding only what goldens4.py reads: the emitter's covered data file and the IR, manifest
and Lean package goldens of two packages with marker methods (TvKtDefault; KtDefaultArgs, whose `fillWith$default` writes
its array). The control copy must pass; each plant below is one text edit of the copy that goldens4.py must refuse with
the message named, so that the reading keeps the power the set was filed for. No product code is read or run.

Since C2-T1x the root also holds six packages of the validation's bound (C2-T1n; decision "C2-T1ze", item 2; the test
writer's `MutualBoundTv*` fixtures, javac): a block at each limit and one past two of them. The control passes only when
the reading gives `call.component` to the twelve methods of the two blocks past a limit and to none at one; nine plants
move a record's kind or coverage, or the model's text one step across a limit (the five measures, WIDTH_TV on parameters
and on result components, CALL_WIDTH_TV, CALL_PARAMS_TV, and the limits on methods read on a method's own function).
"""
import hashlib, re, shutil, subprocess, sys
from pathlib import Path

root, scratch = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve()
tool = Path(__file__).resolve().parent / "goldens4.py"
BOUND = "javac/java/ownership/MutualBoundTv"
PKGS = ["kotlinc/kotlin/spec/TvKtDefault", "kotlinc/kotlin/tricky/KtDefaultArgs", "javac/java/spec/Arith"] \
    + [BOUND + s for s in ("CallEachAt", "CallEachPast", "LoopParamsAt", "LoopResultsAt", "CallAllPast", "PlainAt")]
DATA = "frontend/emit/src/main/resources/achates/emit/tv-covered.txt"
TV = "tests/fixtures/expected/lean/kotlinc/kotlin/spec/TvKtDefault/Tv.lean"
IR = "tests/fixtures/expected/lean/kotlinc/kotlin/spec/TvKtDefault/Ir.lean"
IRK = "tests/fixtures/expected/lean/kotlinc/kotlin/tricky/KtDefaultArgs/Ir.lean"
FUNSK = "tests/fixtures/expected/lean/kotlinc/kotlin/tricky/KtDefaultArgs/Funs.lean"
IRA = "tests/fixtures/expected/lean/javac/java/spec/Arith/Ir.lean"
TABLE = "def helpers : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :="
SCALE = '  , [("spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I", [], [.clinitOk, .noStackOverflow, .noOom])]\n\n'
OFFSET = '  , [("spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I", [], [.clinitOk, .noStackOverflow, .noOom])]\n\n'
FILL = '  , [("tricky.KtDefaultArgsKt#fillWith$default([IIILjava/lang/Object;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]'
IRJ = "tests/fixtures/expected/ir/kotlinc/kotlin/tricky/KtDefaultArgs.ir.json"
MANK = "tests/fixtures/expected/manifest/kotlinc/kotlin/tricky/KtDefaultArgs.manifest.json"
OFF_LINE = '\nachates_tv_helper _root_.Ir.doc "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I" _root_.spec.TvKtDefaultKt.«offset$default»\n'
SCALE_LINE = '\nachates_tv_helper _root_.Ir.doc "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I" _root_.spec.TvKtDefaultKt.«scale$default»\n'
PREP = '\nachates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")\n'
FORM = "more than the header, the records, their theorems and the helper lines"
def bfile(stem, f): return f"tests/fixtures/expected/lean/{BOUND}{stem}/{f}"
def bdef(stem, fn): return f"def ownership.MutualBoundTv{stem}.{fn} (n : _root_.JInt)"
def brec(stem, m): return f'-- tv-method: "ownership.MutualBoundTv{stem}#{m}"\n-- tv-kinds: '
F0 = "f0(IIIIIIIIIIIIIIII)I"
ABOVE = "; above the validation's bound: "
HEADER_END = "-- Each record has a Lean string method id, sorted construct kinds, and coverage.\n"
HELPER_REC = ('\n-- tv-method: "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"\n'
              '-- tv-kinds: call.marker,call.static,expr.load,place.local,stmt.assign,stmt.return,type.I\n-- tv-covered: yes\n'
              'theorem spec.TvKtDefaultKt.«offset$default».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"'
              ' _root_.spec.TvKtDefaultKt.«offset$default» [] [.clinitOk, .noStackOverflow, .noOom] := by\n  achates_tv\n')

def edit(path, old, new, count=1):
    f = scratch / "fake" / path
    t = f.read_text(encoding="utf-8")
    assert t.count(old) == count, (path, old[:60], t.count(old))
    f.write_text(t.replace(old, new), encoding="utf-8")

# (name, edit, expected message substring); R4's five first, then R4' (round 2: the helper lines; decision "M12-T5d, marker
# helpers" items 10 to 19), then the stage, header and order pins of the earlier steps
PLANTS = [
    ("R4a helper record and theorem in Tv.lean", lambda: edit(TV, HEADER_END, HEADER_END + HELPER_REC), "differ from the accepted methods"),
    ("R4b def _root_.Ir.tvMetadata_… in Tv.lean", lambda: edit(TV, HEADER_END, HEADER_END + "\ndef _root_.Ir.tvMetadata_6f : _root_.List _root_.Nat := []\n"),
     "more than the header, the records, their theorems and the helper lines"),
    ("R4c helper row moved into Ir.entries", lambda: (edit(IR, SCALE, ""), edit(IR, "  ]\n\ndef helpers", SCALE + "  ]\n\ndef helpers")), "entries differ"),
    ("R4c' the moved row is missing from Ir.helpers", None, "Ir.helpers rows"),
    ("R4d a row dropped while its caller useScale is covered", lambda: edit(IR, SCALE, ""), "differ from the marker methods of S*"),
    ("R4e a row with an activation word no caller lists", lambda: edit(IR, OFFSET, OFFSET.replace(".clinitOk, ", ".clinitOk, .closedWorld, ")),
     "which its caller spec.TvKtDefaultKt#useOffsetOne(I)I does not list"),
    ("R4e' the same row against the reviewer's reading of section 4", None, "assumptions section 4 gives"),
    ("R4'a a line for an accepted method", lambda: edit(TV, OFF_LINE, OFF_LINE + '\nachates_tv_helper _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I" _root_.spec.TvKtDefaultKt.offset\n'),
     "helper line for spec.TvKtDefaultKt#offset(III)I, an accepted method"),
    ("R4'b a line for a marker method that is not eligible (wide$default's cmp op made uncovered in the IR, digests kept)", lambda: uncover_wide(),
     "helper line for tricky.KtDefaultArgsKt#wide$default(JJIILjava/lang/Object;)J, a marker method that is not eligible"),
    ("R4'c a second line for one method", lambda: edit(TV, OFF_LINE, OFF_LINE + OFF_LINE), "written 2 times"),
    ("R4'd a line after a caller's theorem outside its component (offset$default after useOffsetOne)", lambda: move_line_after("useOffsetOne"),
     "not callee-first"),
    ("R4'e a line naming another function", lambda: edit(TV, OFF_LINE, OFF_LINE.replace("«offset$default»", "«scale$default»")),
     "names _root_.spec.TvKtDefaultKt.«scale$default»; Funs.lean defines spec.TvKtDefaultKt.«offset$default»"),
    ("R4'f a line for an id with no Ir.helpers row", lambda: edit(TV, OFF_LINE, OFF_LINE + '\nachates_tv_helper _root_.Ir.doc "spec.TvKtDefaultKt#gone$default(ILjava/lang/Object;)I" _root_.spec.TvKtDefaultKt.«gone$default»\n'),
     "helper line for spec.TvKtDefaultKt#gone$default(ILjava/lang/Object;)I, which has no Ir.helpers row"),
    ("R4'g a line dropped while its method is eligible", lambda: edit(TV, SCALE_LINE, ""),
     "no helper line for spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I, an eligible marker method"),
    ("R4'h a helper line's text beside the form (a trailing comment)", lambda: edit(TV, OFF_LINE, OFF_LINE[:-1] + " -- x\n"),
     "helper lines (section 7's form)"),
    # C2-T1n (decision "C2-T1m", item 1 (a) and (b)): preparation lines are library commands with closed arguments, one a
    # line; no option, proof, comment or declaration rides on one, and `achates_tv_helper` keeps its own rule
    ("C2-T1n an option before a preparation line", lambda: edit(TV, PREP, "\nset_option maxHeartbeats 400000 in" + PREP), FORM),
    ("C2-T1n an option in a preparation line", lambda: edit(TV, PREP, "\nset_option maxHeartbeats 400000 in " + PREP[1:]), FORM),
    ("C2-T1n a preparation line with a comment", lambda: edit(TV, PREP, PREP[:-1] + " -- x\n"), FORM),
    ("C2-T1n a preparation line with a proof", lambda: edit(TV, PREP, PREP[:-1] + " := by decide\n"), FORM),
    ("C2-T1n a preparation line with an open bracket", lambda: edit(TV, PREP, PREP[:-2] + "\n"), FORM),
    ("C2-T1n a preparation line continued on the next line", lambda: edit(TV, PREP, PREP + "  (_root_.Ir.doc)\n"), FORM),
    ("C2-T1n a theorem among the preparation lines", lambda: edit(TV, PREP, PREP + "\ntheorem spare : _root_.True := _root_.trivial\n"), FORM),
    ("C2-T1n an axiom among the preparation lines", lambda: edit(TV, PREP, PREP + "\naxiom spare : _root_.False\n"), FORM),
    ("C2-T1n a helper line in a preparation line's form (no blank line before it)", lambda: edit(TV, OFF_LINE, OFF_LINE[1:]), FORM),
    ("R3 positions on a scalar parameter", lambda: edit(IR, OFFSET, OFFSET.replace("I\", [], [", "I\", [0], [")), "are not increasing reference-parameter positions"),
    ("R3 a written parameter's position dropped (a void method with no written parameter)", lambda: edit(IRK, FILL, FILL.replace('V", [0], [', 'V", [], [')),
     "has no result tuple"),
    ("R3 Funs.lean's result tuple disagrees with the positions", lambda: edit(FUNSK, "(p2 : _root_.JInt) : _root_.JResult (_root_.JArrayRef _root_.JInt) := do",
                                                                            "(p2 : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.JArrayRef _root_.JInt) := do"),
     "Funs.lean's result is"),
    ("R3 Ir.helpers present with no marker method in S* (Arith)", lambda: edit(IRA, "  ]\n\nend Ir\n", "  ]\n\n" + TABLE + "\n  _root_.List.flatten [ []\n\n" + OFFSET + "  ]\n\nend Ir\n"),
     "Ir.helpers present; S* holds 0 marker method(s)"),
    ("R3 a reference parameter's nonnull dropped", lambda: edit(IRK, FILL, FILL.replace("(.nonnull 0), ", "")), "assumptions section 4 gives"),
    ("R3 Ir.helpers of another type line", lambda: edit(IR, TABLE, TABLE + " -- x"), "Ir.helpers is not of the type"),
    ("R1 a definition between the tables", lambda: edit(IR, "\ndef helpers", "\ndef spare : _root_.Nat := 0\n\ndef helpers"), "unread line in Ir.entries"),
    ("stage: a row of a later stage in the data file", lambda: edit(DATA, "4 sealed\n", "4 sealed\n5 expr.foo\n"), "unread line '5 expr.foo'"),
    ("stage: a stage-4 row moved to stage 3", lambda: edit(DATA, "4 sealed\n", "3 sealed\n"), "stage-3 rows"),
    ("header: stage 3 over a covered method", lambda: edit(TV, "stage 4 (design", "stage 3 (design"), "Tv.lean header"),
    ("order: a caller's record before its callee's", lambda: swap_records(), "not callee-first"),
    ("order: a caller through a marker callee before the callee's record (useOffsetOne before offset)", lambda: swap_records("useOffsetOne"), "not callee-first"),
    # C2-T1x (C2-T1n's validation bound; docs/naming.md "The IR semantics", decision "C2-T1ze", item 2). On the records:
    ("bound: `call.component` dropped from a record of a block one past a limit (CallEachPast f0)",
     lambda: edit(bfile("CallEachPast", "Tv.lean"), brec("CallEachPast", F0) + "call.component,", brec("CallEachPast", F0)),
     "reading-only ['call.component']" + ABOVE + "method ownership.MutualBoundTvCallEachPast.f2: 17 parameters > CALL_WIDTH_TV 16"),
    ("bound: `call.component` in a record of a block at the limit (CallEachAt f0)",
     lambda: edit(bfile("CallEachAt", "Tv.lean"), brec("CallEachAt", F0), brec("CallEachAt", F0) + "call.component,"),
     "MutualBoundTvCallEachAt#f0(IIIIIIIIIIIIIIII)I kinds: product-only ['call.component'], reading-only []"),
    ("bound: the caller of a method above the bound said covered (CallEachPast entry)", lambda: cover_entry(),
     "MutualBoundTvCallEachPast#entry(II)I tv-covered yes; the covered set and its kinds say no"),
    # on the model's text, one step across each limit: the reading must follow, so the unchanged Tv.lean is refused
    ("bound: CALL_WIDTH_TV, a method of the block at 16 parameters given a 17th (CallEachAt f2)",
     lambda: edit(bfile("CallEachAt", "Funs.lean"), bdef("CallEachAt", "f2"), bdef("CallEachAt", "f2") + " (extra : _root_.JInt)"),
     "expected: no covered method" + ABOVE + "method ownership.MutualBoundTvCallEachAt.f2: 17 parameters > CALL_WIDTH_TV 16"),
    ("bound: WIDTH_TV, a loop's function at 48 parameters given a 49th (LoopParamsAt loop0)",
     lambda: edit(bfile("LoopParamsAt", "Funs.lean"), bdef("LoopParamsAt", "run.loop0"), bdef("LoopParamsAt", "run.loop0") + " (extra : _root_.JInt)"),
     "expected: no covered method" + ABOVE + "ownership.MutualBoundTvLoopParamsAt.run.loop0: 49 parameters > WIDTH_TV 48"),
    ("bound: WIDTH_TV, a loop's result of 48 components given a 49th (LoopResultsAt loop0)",
     lambda: edit(bfile("LoopResultsAt", "Funs.lean"), bdef("LoopResultsAt", "run.loop0") + " (s : _root_.JInt) (i : _root_.JInt) : _root_.JResult (",
                  bdef("LoopResultsAt", "run.loop0") + " (s : _root_.JInt) (i : _root_.JInt) : _root_.JResult (_root_.JInt × "),
     "expected: no covered method" + ABOVE + "ownership.MutualBoundTvLoopResultsAt.run.loop0: 49 result components > WIDTH_TV 48"),
    ("bound: CALL_PARAMS_TV, the ninth method's one parameter removed, 129 in all to 128 (CallAllPast f8)",
     lambda: edit(bfile("CallAllPast", "Funs.lean"), bdef("CallAllPast", "f8") + " :", "def ownership.MutualBoundTvCallAllPast.f8 :"),
     "MutualBoundTvCallAllPast: Tv.lean header (stage 4 expected: a covered method)"),
    ("bound: the limits on methods read a method's own function, not a loop's (LoopParamsAt loop0's comment as a method's)",
     lambda: edit(bfile("LoopParamsAt", "Funs.lean"), "-- ownership.MutualBoundTvLoopParamsAt#run(II)I loop 0\n", "-- ownership.MutualBoundTvLoopParamsAt#run(II)I (javac)\n"),
     "expected: no covered method" + ABOVE + "method ownership.MutualBoundTvLoopParamsAt.run.loop0: 48 parameters > CALL_WIDTH_TV 16"),
    ("bound: the five measures, one more assignment in the long function at the face (PlainAt a)",
     lambda: edit(bfile("PlainAt", "Funs.lean"), PLAIN_LAST, PLAIN_LAST + PLAIN_LAST),
     "expected: no covered method" + ABOVE + "five measures: "),
]

PLAIN_LAST = "    let x := _root_.Java.ixor x 347#32  -- line 366\n"

def cover_entry():
    f = scratch / "fake" / bfile("CallEachPast", "Tv.lean")
    t = f.read_text(encoding="utf-8")
    i = t.index(brec("CallEachPast", "entry(II)I"))
    assert t.count("-- tv-covered: no\n", i) == 1
    f.write_text(t[:i] + t[i:].replace("-- tv-covered: no\n", "-- tv-covered: yes\n"), encoding="utf-8")

def swap_records(caller="useOffsetAll"):
    f = scratch / "fake" / TV
    t = f.read_text(encoding="utf-8")
    recs = re.split(r"(?=\n-- tv-method: )", t)
    head, body = recs[0], recs[1:]
    i = next(k for k, r in enumerate(body) if '#offset(III)I"' in r.split("\n")[1])
    j = next(k for k, r in enumerate(body) if f"#{caller}(I)I\"" in r.split("\n")[1])
    body[i], body[j] = body[j], body[i]
    f.write_text(head + "".join(body), encoding="utf-8")

def move_line_after(caller):
    """Moves offset$default's helper line to just after the record and theorem of `caller` (a caller outside its component)."""
    f = scratch / "fake" / TV
    t = f.read_text(encoding="utf-8")
    assert t.count(OFF_LINE) == 1
    t = t.replace(OFF_LINE, "\n")
    items = re.split(r"(?=\n-- tv-method: )", t)
    j = next(k for k, r in enumerate(items) if f"#{caller}(I)I\"" in r.split("\n")[1])
    items[j] = items[j].rstrip("\n") + "\n" + OFF_LINE
    f.write_text("".join(items), encoding="utf-8")

def uncover_wide():
    """Makes wide$default ineligible by the reading: its first `icmpne` becomes an op of no stage in the IR golden; the IR
    file's digest is recomputed into Ir.lean and the manifest so that only the eligibility changes (useWide's record then
    also reads as uncovered, a second failure; the named one is the line's)."""
    f = scratch / "fake" / IRJ
    t = f.read_text(encoding="utf-8")
    old = hashlib.sha256(t.encode("utf-8")).hexdigest()
    i = t.index('"id": "tricky.KtDefaultArgsKt#wide$default')
    j = t.index('"id": "', i + 10)
    seg = t[i:j]
    assert seg.count('"op":"icmpne"') == 2
    t = t[:i] + seg.replace('"op":"icmpne"', '"op":"icmpzz"', 1) + t[j:]
    f.write_text(t, encoding="utf-8")
    new = hashlib.sha256(t.encode("utf-8")).hexdigest()
    edit(IRK, old, new); edit(MANK, old, new)

def build_fake():
    fake = scratch / "fake"
    if fake.exists(): shutil.rmtree(fake)
    for rel in [DATA] + [f"tests/fixtures/expected/ir/{p}.ir.json" for p in PKGS] + [f"tests/fixtures/expected/manifest/{p}.manifest.json" for p in PKGS]:
        (fake / rel).parent.mkdir(parents=True, exist_ok=True); shutil.copy(root / rel, fake / rel)
    for p in PKGS:
        for f in ("Ir.lean", "Tv.lean", "Funs.lean"):
            rel = f"tests/fixtures/expected/lean/{p}/{f}"
            (fake / rel).parent.mkdir(parents=True, exist_ok=True); shutil.copy(root / rel, fake / rel)

def run():
    r = subprocess.run([sys.executable, "-I", str(tool), str(scratch / "fake")], capture_output=True, text=True)
    return r.returncode, r.stdout + r.stderr

bad = 0
build_fake()
rc, out = run()
if rc != 0 or "9 packages read" not in out or "2 packages with Ir.helpers (7 rows, 7 helper lines)" not in out \
        or "6 `mutual` commands counted, 12 methods of 2 packages above the validation's bound" not in out:
    print("FAIL control: the fake root does not pass:", out.strip()[-400:]); bad += 1
else:
    print("ok   control: the nine packages pass on the fake root (12 methods of 2 blocks past a limit, none of the 4 at one)")
last_out = None
for name, do, msg in PLANTS:
    if do is not None:
        build_fake(); do()
        rc, last_out = run()
    if do is None and last_out is None:
        print(f"FAIL {name}: no plant before it"); bad += 1; continue
    if rc == 0 or msg not in last_out:
        print(f"FAIL {name}: expected '{msg}', got rc {rc}:"); print("\n".join("       " + l[:200] for l in last_out.strip().split("\n")[-6:])); bad += 1
    else:
        print(f"ok   {name}: refused ('{msg}')")
print(f"plants4: {len(PLANTS)} plants, {bad} failure(s)")
sys.exit(1 if bad else 0)
