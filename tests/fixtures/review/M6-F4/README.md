# Review set M6-F4

The reviewer's checks of M6-F4 (`docs/reviews/M6-F4.md`): the test writer's part-1 files, twelve Kotlin near-misses in
`kotlin/ownership/` (`OwnKtRequire`, `OwnKtStdlibCall`, `OwnKtEqualsOp`, `OwnKtLocalFun`, `OwnKtSpread`, `OwnKtPair`,
`OwnKtTopLevelVar`, `OwnKtInner`, `OwnKtInitOrder`, `OwnKtNothing`, `OwnKtDelegation`, and `OwnKtLateinitIs`, group N), their
catalog rows, and the triage step's goldens of the eleven group-none files.

**The property.** For each group-none file, the header's verdicts, reasons and evidence kinds are what the texts give for its class
files; every golden (IR, manifest, Lean) and the evidence result say the same; the group-N file waited with no golden until
M6-T1c's activation, and from it on has no waiting line and every golden; and the catalog keeps every row it had, with one row
for each new file. The goldens are checked against the texts and the class files, never against the tool.

| File | What it is |
|---|---|
| `run.sh` | The checks, run by the gate (`bash run.sh .`); `--deep` adds the regeneration with no cache and a deep-profile evidence run |
| `reads` | What the set reads (`docs/testing.md` section 7): the CLI, the waiting entries, the twelve fixtures and the eleven's goldens, the catalog |
| `tools/headers7.py` | The goldens against the headers by `docs/fixture-format.md`'s rules (2 to 4, 6.1, 6.2, 8, 12.1): selectors and witnesses by `javap`, 3.2's comparison, the evidence details of 6.2, Funs/Main/Consts.lean; 26 plants. From `review/M6-F1`'s `headers6.py`, with its selector parser fixed for a full descriptor (`<init>()V`) |
| `tools/scan7.py` | Every method record derived again from `javap` by `docs/ir-spec.md` section 7 (steps 1, 2, 4; 7.1 with M*; 7.2's E1/E2; L19, L29, L31 to L35, L38.1 to L38.3), platform calls resolved in the CLI's `kotlin-stdlib` jar and the JDK, then the checker's S* (`docs/ownership.md` section 8) over the pinned own reasons; compared with the manifest and the IR byte for byte as JSON; 90 plants (91 before M6-T4c). `--probe` judges a CLI manifest against `expected/probes.txt` |
| `tools/catalog7.py` | CATALOG.md sections 3.15 (the twelve rows) and 3.14 (M3-F1's thirteen rows, finding F1), no waiting line in `STATUS.md` for any of the twelve (a file's line or a directory's), the twelve's goldens; 15 plants |
| `expected/checker.tsv` | The checker's own reasons of the three methods it refuses on its own (`Early`, `Left`: `NULLABLE_FIELD`; `OwnKtInner$In`: `ALIAS_STORE`), derived by hand |
| `expected/records.tsv` | The 28 accepted records (reads, writes, returns, callees, externals, assumes), derived by hand from the source and `docs/ownership.md` |
| `expected/probes.txt` | The verdicts of `probes/Probes7.kt`, written from the texts before the run |
| `probes/Probes7.kt` | A probe compiled and judged through the CLI in a scratch root; not a fixture of the suite (`run.sh` writes its header there) |

No file here carries the `// achates-fixture` marker as a judged fixture: the probe is compiled in a scratch root by check 4.

**Finding F1 (round 1).** The test writer's catalog commit (`3d975ba3`) wrote section 3.15 in the place of section 3.14,
"Access paths and callee models (M3-F1)": the thirteen rows of written M3 files (`OwnPathStillValid` … `OwnCalleeAfterNpe`,
25 files under `java/ownership/` and `kotlin/ownership/`) have no catalog row on the branch, where `main` has them. Check 3 is red
until the section is back; with `main`'s section 3.14 put back unchanged before 3.15, the whole set passes, and so does
`scripts/gate.sh --prove-reads M6-F4`. Closed in round 2: the test writer's `a4648fc5` put the section back byte for byte,
and check 3 is green on the branch.

CPU: about 18 CPU s alone (`time`, load 7 to 10), 26 with `--deep`. Not a timed set.

**M6-T3a-f2 (reviewer, 2026-10-20): 6.1's new row.** fixture-format.md 6.1 gained `OBJECT_METHOD` (evidence `none`, a cautious rule) on M6-T3a-f2. `tools/headers7.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `OBJECT_METHOD` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row and deciding `none` (taken), `monitor`, `static-read`, `shared-vs-copied` (refused) and `OBJECT_METHOD, ALIAS_STORE` (`monitor` only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M6-T3a-f2, sets before the gate").

**M6-T3b-F2, step (4) (reviewer, 2026-10-21; decision "M6-T3b-F2", items 2 and 7).** `tools/scan7.py` gave every lifted method
outside its S\* its pinned own reasons and `UNKNOWN_EXTERNAL` for each analysed call outside S, the scope M6-T3a's sentence had. It
now follows `docs/ownership.md` 8, "Callees", as the decision gives it: a method with checker pins has exactly those, a method of S
outside S\* exactly the closure's `UNKNOWN_EXTERNAL`, and a lifted method of L40's marker form (a static `$default` whose last
parameter is `Object`, or an `<init>` whose last is `DefaultConstructorMarker`; javap without `-v` shows no `ACC_SYNTHETIC`) is
`not derived`, since the tool does not read the marker's case. No input here has a pinned method that calls a method outside S\*
or a lifted method of that form, so no result moved.

**Group N after its activation (the reviewer's step after M6-T1c's dry run, 2026-10-22; `docs/reviews/M6-T1c.md`, "Step after the
dry run").** Check 3 pinned `OwnKtLateinitIs` before M6-T1c's activation: a waiting line naming M6-T1b, M6-T1e, M6-T1c, M6-T1d,
and no golden. The activation removes the line and writes the goldens, by design (`plan/M6-tasks.md`, "Waiting fixtures"; the
M6-S1 comment in `STATUS.md`'s section: "M6-T1c's activation commit removes them"). `tools/catalog7.py` now holds it to the
eleven's rule: no waiting line, and its IR, manifest, evidence and Lean goldens. It also counts a directory line over a file as
the file's line (`docs/fixture-format.md` 3.1). "The waiting line of OwnKtLateinitIs dropped" is now "back"; the plant of a line
for a judged file puts its line first in the section. Nine plants are new: a line naming M6-T1c alone, a directory line over
`kotlin/ownership/`, each of the four goldens gone, all four gone, the whole state before the activation (the line back and no
golden), and a judged file's Lean package gone. That makes 15 plants, all caught. `reads` declares its goldens, since check 3
reads which exist; `scripts/gate.sh --prove-reads M6-F4` passes on the activated copy. On the branch before the activation, check 3
is red (the line and the four missing goldens), as it must be. Checks 1, 2 and 4 still judge the eleven group-none files only.

**M6-T4c reviewer step before round 1 (2026-10-22).** M6-T4c lifts KS4 (docs/ir-spec.md 2.6.1, "Kotlin library exceptions"; 6.1,
"L35's library constructors"), and the test writer derived `OwnKtNothing.kt`'s header again (`viaNothing`: REJECT,
`UNKNOWN_EXTERNAL:ownership.OwnKtNothingKt#fail()Ljava/lang/Void;` alone). `tools/scan7.py` reads the sentence on the pinned jar
(`World.library_exception`: a class of the jar, 2.6's name rule, a superclass chain through the jar to a predefined class, L35's
trivial code for every constructor of `()V` and `(Ljava/lang/String;)V` of the chain with (b)'s link, and no `fillInStackTrace`), never
by the five names the text lists; over the jar's 15 throwables it models exactly the text's five and refuses its ten. A modeled one
gives L31's `new` (not abstract, accessible), L35's constructor (those two descriptors, declared, a `Methodref`, accessible; any other
is `UNKNOWN_EXTERNAL` at the call) and the `ldc` of its text. kotlinc's `pop; new KotlinNothingValueException; dup; <init>()V; athrow`
after the call of `fail` then gives no reason, and the derivation equals the IR and manifest goldens (54 records). Check 2's plant
count is 90: the swap of two reasons no longer applies to OwnKtNothing, whose refused record has one reason now (the other 90
applications are as before). Check 1 waits for triage's regeneration of
`tests/fixtures/expected/evidence/kotlinc/kotlin/ownership/OwnKtNothing.evidence.json` (its reasons are the old three); on a scratch
root with that one file rewritten to the manifest's reason, every check of this set is ok, 26 plants caught. `--deep` check 5 counts
61 Lean modules (62 before): OwnKtNothing's `JdkExternal_Template.lean` held one entry, `kotlin.KotlinNothingValueException#<init>()V`,
which KS4 models, so the template is gone (the builder's golden change 4), and six of the eleven packages have one.

**M12-T10a (reviewer, 2026-10-30): 6.1's new row.** fixture-format.md 6.1 gained `CTOR_EARLY_STORE` (evidence `none`, a cautious rule; detail the storing constructor's id) on M12-T10a. `tools/headers7.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `CTOR_EARLY_STORE` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (22 rows) and deciding `CTOR_EARLY_STORE` and `CTOR_EARLY_STORE:<id>` with `none` (taken), with a witness, `monitor`, `static-read`, `shared-vs-copied` (refused), and `CTOR_EARLY_STORE, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M12-T10a, sets before the gate").

**C2-T1w (reviewer, 2026-11-21): 6.1's new row.** fixture-format.md 6.1 gained `FIXPOINT_BLOCK` (evidence `none`, a cautious rule: a method with a function in a `mutual` block above the model-size bound, `docs/ownership.md` section 7) on C2-T1w. `tools/headers7.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `FIXPOINT_BLOCK` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (23 rows) and deciding `FIXPOINT_BLOCK`, `FIXPOINT_BLOCK:<detail>` and `FIXPOINT_BLOCK, UNKNOWN_EXTERNAL` with `none` (taken), with a witness, `monitor`, `static-write`, `static-read`, `shared-vs-copied` (refused), and `FIXPOINT_BLOCK, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code yet (C2-T1x's fixtures will), so the set's output did not move; it passed alone on the branch before and after (`tests/fixtures/review/M5-T1a/README.md`, "C2-T1w, the set at the gate").

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` check 5's pin: `83 module(s) in 11 package(s)` (61): the seven modules of each package since M12-T4 (`1c894e1e0`), 77, and the six templates, counted from the tree.
