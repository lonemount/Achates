status: approved

# Review request: M3-D2spike, sealed runtime operations so that `partial_fixpoint` builds

**Diff range:** `main...M3-D2spike`.

**What this is.** A spike for the person's decision on D2 (`docs/notes/d2-spike.md`: the answer, every case, the costs). It asks for review only because the spike recommends keeping its change if the person wants `partial_fixpoint` back as D2's form. **It changes no decision and no default:** the emitter still writes `partial_fixpoint` unless asked for fuel, decision "D2 at scale" stands, `PLAN.md` is not edited. If the person leaves D2 at fuel, there is nothing to merge and this request is closed unread.

Trusted code: `lean/AchatesExec/Java/Sealed.lean` (new, the macro `sealed def`), `lean/AchatesExec/Java/{Prim,Conv,Bool,Cmp}.lean` (each operation becomes `sealed def`), the import in `lean/AchatesExec.lean`. The checks and the proofs: `lean/AchatesProof/{SealedEquations,Sealed}.lean` (new), `lean/AchatesProof/{Compare,Fixpoint,Runtime}.lean` (67 proof edits, no statement changed). Documents: `docs/naming.md` ("Sealed definitions"), `docs/notes/d2-spike.md` and `docs/notes/d2-spike/` (driver, minimal examples, raw results), and `frontend/emit/src/test/java/achates/emit/D2SpikeDump.java` (a deep-tagged test that writes the random documents; it does nothing without `D2SPIKE_OUT`).

**Implements:** PLAN D2 (the form of loops: this keeps `partial_fixpoint` buildable; it does not choose between the two), D6 (Lean core only), D7 (`AchatesExec` holds definitions only: see question 4), §8 (the operations keep their definitions), §13 (nothing is promised differently).

**Run it** (the agent image, from the repository root):

```
cd lean && lake build AchatesExec && lake build AchatesProof           # AchatesProof.Sealed prints nothing and passes
cd .. && bash scripts/exec-keywords.sh                                 # no forbidden word in lean/AchatesExec
bash tests/fixtures/review/M0-T3b/run.sh .                             # the root imports every module
bash tests/fixtures/review/M1-T3/run.sh .                              # the JDK grid and RandDiff run the compiled operations
for f in Prim Conv Bool Cmp; do diff <(git show main:lean/AchatesExec/Java/$f.lean) <(sed 's/^sealed def /def /' lean/AchatesExec/Java/$f.lean); done
make gate
```

The `diff` loop prints only the new import and a paragraph of the docstring of `Prim.lean`: **the 36 definitions are the old ones, word for word.**

To see the statements of `AchatesProof` unchanged: run `lake env lean docs/notes/d2-spike/dump_statements.lean` from `lean/` against `main`'s `lean/` (a copy) and against this branch and diff the two outputs (204 theorem statements; identical, apart from the auxiliary `_simp_` lemmas that the script leaves out).

To see a case: `docs/notes/d2-spike.md`, "How the cases were run", and `docs/notes/d2-spike/run_cases.py` (header). For instance, the document of 52 methods: `D2SPIKE_OUT=$PWD/build/d2spike/pkgs ./gradlew :frontend:emit:deepTest --tests achates.emit.D2SpikeDump --rerun`, then `python3 docs/notes/d2-spike/run_cases.py packages --pkgs build/d2spike/pkgs --only '^run54-' --runtime lean --label sealed --out /dev/stdout`.

## What to attack

1. **Does sealing change what any operation means?** Each definition is `Java.f.real`, the old `def`; the compiled code of a model must call it and nothing else. Read `Sealed.lean`: the holder is `⟨@f.real, rfl⟩`, `f := holder.val`, `csimp : @f = @f.real`. Is there a way for the compiler to call something else (a module compiled before the `csimp` theorem; a generic call through a closure; the interpreter used by `#eval` and `#guard`)? What the author saw: the IR of the counting loop calls `Java.icmpge.real` and `Java.iadd.real`; `JdkGrid`'s 26 checksums, `RandDiff`'s 52,000 rows and the 4,685-method differential all pass on this branch; the conformance runner is built from the same library.
2. **Is anything assumed?** `opaque` with a value is a declaration, not an assumption; `AchatesProof/Sealed.lean` checks with `collectAxioms` that the equation and the `csimp` theorem use no assumption beyond `f.real`'s, and the pins of `Runtime.lean` and `Compare.lean` (`#print axioms Java.iadd`, `Java.idiv`, ...) still hold. Can you build a `sealed def` whose equation is false, or a proof of a false statement through `Java.Sealed`? (`Sealed v` is `{ val : α // val = v }` as a structure; any value of it is `v`.)
3. **Does the check bite?** Mutants the author ran, each caught by `AchatesProof.Sealed`: a plain `def` directly in `Java`; the holder as a transparent `def` (also by the kernel probe alone); the macro without `@[csimp]`; `seal_equations` skipping an operation. Others to try: an operation in another namespace (the check does not cover it: say if that matters), a `sealed def` whose `real` is changed after the holder is built.
4. **D7.** The library now holds a macro and one theorem for each operation (`csimp`, which the compiler has to read where a model is compiled: the library's README names `@[csimp]` with a proof as the way to substitute). The equations are in `AchatesProof`. Is that inside D7's letter ("definitions only")? If not, what is the alternative?
5. **Names.** `Java.f.real`, `.holder`, `.csimp`, `Java.f_def` and `Java.Sealed` are new names under `Java`; a class of a program can meet one (a class `Java.iadd` with a method `real`). `docs/naming.md` ("What the emitter cannot see") says the backstop is the build of generated code. Does a clash ever give a wrong model instead of an error?
6. **Does the claim of the note hold?** Build the cases in `docs/notes/d2-spike.md` yourself; try a document that the author's generators do not make: a callee that divides, a hash-sized constant inside a `switch`, a `long` shift of a negative constant by a variable, a mutual block of four. The mechanism says the kernel stops at the first operation; what else does the kernel open in a `partial_fixpoint` proof that is not an operation? (The note's "What this does not show" lists what the author did not run: nothing larger than 52 methods, no M8 proof on an emitted model.)
7. **Proofs.** 67 edits, all `f_def` for an unfolding: is any statement weaker or any proof now relying on a different fact? (`dump_statements.lean` says the statements are equal.)

## Evidence in the diff

- 36 operations sealed; `AchatesProof/Sealed.lean` pins the count (36), checks the four companions of each, the assumptions, the compiler's table, and four kernel probes (the kernel does not reduce `Java.iadd 1#32 2#32`, `Java.idiv 7#32 2#32`, `Java.icmplt 1#32 2#32`, `Java.checkDivisor 5#32` to their values, and does reduce the `.real` of each).
- The cases (`docs/notes/d2-spike.md`): 18 minimal examples (the 7 that failed build in 0.4 s), 12 of 12 full-range documents with `partial_fixpoint` (5 failed before), the 52-method document (17 s; killed at 74 s before), 24 small-constant documents in both modes, 53 fixture packages and 15 seed packages, all in the default mode; no case that built before fails now.
- `./gradlew test`, `make t0` and the whole smoke differential (4,685 methods, 0 mismatches, 248,010 rows) pass on this branch; the loop runs at the same speed (367 to 377 ns an iteration, both modes, both runtimes).
- `make gate`, once, on `e719f08`: every step ok, 558.3 s of 600 (the table is in `docs/notes/d2-spike.md`, "The differential and the tests"; it includes the fixpoint check on every generated package and `lake build AchatesProof`).

## Review, round 1 (reviewer, 2026-10-03): approved

**The property.** Every operation `Java.f` means what it meant on `main`: `Java.f = Java.f.real` is a theorem that rests on no assumption beyond the definition's own, the compiled code of a model runs `Java.f.real` (the old text, word for word), no statement of `AchatesProof` changes, and the kernel cannot unfold `Java.f`, so a `partial_fixpoint` definition whose bind argument is an operation of a variable and a large or negative constant builds.

**Fixtures filed:** `tests/fixtures/review/M3-D2spike/` (`run.sh` in the gate: 0 failed, 21 CPU s and 32 s wall alone at a load of 4; `--deep` runs the power check against a copy of `lean/` with `sealed def` read as `def`). The README describes each file.

| fixture | what it pins | result on the branch |
|---|---|---|
| `shapes/s01..s14-*.lean` | 14 `partial_fixpoint` definitions in shapes the spike's generators did not make: long shifts of a negative constant by a variable (s01 to s03), a hash-sized constant inside a `switch` chain (s04), a mutual block of four (s05), a callee chain that divides (s06), conversions (s07) and booleans (s08) as the divisor, `lcmp` before a division (s09), `lneg MAX` in a `lrem` (s10), `ixor` with a constant (s11), a callee that is itself a `partial_fixpoint` loop (s12), a join function that divides (s13), a multiplication by a constant as the divisor (s14) | all 14 build in under 1 s each. With the operations transparent: **8 fail in the kernel** (s04 to s09, s13, s14: "excessive memory consumption" after 17 to 32 s under `-M 2000`); s01 to s03, s10 to s12 build either way |
| `D2Shapes.java` | an M3 fixture: eight loops and recursions in those shapes as `javac` compiles them; `run.sh` runs javac, `achates extract --closure` (14 methods), `achates lean` (the default, `partial_fixpoint`) and `lake build Gen` against `lean/` under `-M 3500` | builds in 2 s. Against the stock runtime (`main`'s `lean/`): kernel failure on three methods (`hashSwitchLoop`, `mutualC`, `convLoop`) after 189 s |
| `tools/Library.lean` | the library's shape on the environment of `AchatesExec`: every `opaque` constant is `Java.f.holder : Java.Sealed @Java.f.real` with the value `⟨@Java.f.real, _⟩` and `Java.f` is its `val`; every theorem is `Java.f.csimp : @Java.f = @Java.f.real` or one Lean makes; no axiom; for **all 36** operations the compiler's table maps `Java.f` to `Java.f.real`, the kernel does not reduce a ground `Java.f args` (not to its normal form, not to `Java.f.real args`; its whnf stops on the holder) and does reduce `Java.f.real args`; `Java.f_def` exists. The sealed set must hold every `_root_.Java.<name>` of the goldens' `Funs` modules (36 names) and of the live package | ok: 36 sealed operations, 36 opaque constants, 222 theorems in the library (all Lean-made or `csimp`) |
| `tools/Compiled.lean` | a wrapper per operation with `trace.compiler.ir.result`: the IR calls `Java.<f>.real` (29) or inlines the body down to the core's primitives (`Nat.land` for `iand`, `Nat.decEq` for `icmpeq`; 7: the bitwise operations and `icmpeq`); never a holder, never `Java.<f>` bare; a closure (`xs.map (Java.iadd 1#32)`) and a loop in the emitter's form; `#guard`s through the compiled code on the JVMS's fixed points. `--deep`: the IR equals the plain runtime's IR with `.real` erased | ok |
| `tools/Dump.lean`, `expected/statements.txt`, `expected/axioms.txt` | the 105 statements of `AchatesProof` (the names Lean makes left out) and the assumption list of every theorem and every `Java.*` constant, as reviewed: every pinned line must be in the dump (new theorems and operations pass) | ok. The same dump on `main`: the statements are identical (also the author's `dump_statements.lean`: 205 lines, identical); the assumptions differ in `ofBool_true` and `ofBool_false` only (`[]` on `main`, `[propext]` here: `rfl` became `simp [ofBool_def]`), plus the new `Java.f_def` lines and `Java.Sealed` |

**The questions of the request.**

1. *Does sealing change what an operation means?* No. The 36 definitions are `main`'s word for word (the request's `diff` loop: the import and a docstring paragraph only). The IR of the wrappers calls `.real` or the core primitive the body is; `#eval` and `#guard` go through the same compiled code; a closure over `Java.iadd` is rewritten too (`csimp` replaces the constant wherever it occurs, applied or not). "A module compiled before the `csimp` theorem" cannot occur: the theorem is declared in the same module as `Java.f`, before any use.
2. *Is anything assumed?* No. `collectAxioms` traverses an opaque constant's value, so the pins see through the holders; every `Java.f`, `Java.f_def` and `Java.f.csimp` has the assumptions of `Java.f.real` and `main`'s `Java.f` has the same (178 lines pinned). A false equation cannot be built: both theorems are the kernel's (`Sealed.eq holder` is the only elimination), and the holder's type fixes `v` to `@Java.f.real` definitionally (a holder of another `v` fails the `csimp` theorem's check). I found no proof of a false statement through `Java.Sealed`.
3. *Does the check bite?* On what it scans, yes; **it scans `defnInfo` only.** An `opaque Java.spare (a : JInt) : JInt` with no value (it computes `default`, the kernel knows nothing of it, `#print axioms` shows nothing, `scripts/exec-keywords.sh` does not name `opaque`) passes `lake build AchatesExec AchatesProof.Sealed` on a copy of the branch; `tools/Library.lean` fails on it ("an opaque constant that is not a holder"). This is a hole in the check, not in the diff; the fixture covers it in the gate, and a one-line change to the check (scan `opaqueInfo` too) is in `STATUS.md`, "Needs a human", for the builder if the branch is kept. An operation in another namespace: neither check sees it, but the emitter writes `_root_.Java.<name>` only (`docs/naming.md`), and the fixture compares that set, from the goldens and the live package, with the sealed set: a new operation that the emitter writes and that is not sealed fails there. A `real` changed after the holder is built is not a Lean program (a constant has one declaration).
4. *D7.* On `main`, `AchatesExec` already held 222 theorems: the ones Lean makes for an inductive type (`inj`, `injEq`, `sizeOf_spec`), the abstracted `_proof_<n>` of `deriving DecidableEq`, and the `Prop`-valued instances `JResult.instLawfulMonad` and `JResult.instMonoBind` (the `LawfulMonad` instance is a proof). "Definitions only" has therefore meant: no hand-written lemma module, nothing a proof about a model imports. The 36 `csimp` theorems are each the one term `Java.Sealed.eq Java.f.holder`, cost nothing, and are compiler directives that Lean reads where a model is compiled; they cannot live in `AchatesProof`. The alternative (no `csimp`; `Java.f` compiled as the holder's projection) reached `.real` in the author's prototype through the optimizer, which is not a promise. **My reading: inside D7's letter as the project has practiced it, and `tools/Library.lean` now pins the rule exactly (every theorem of the library is a `csimp` theorem of the exact form or one Lean makes). The person decides whether D7's sentence should say so; I propose no PLAN change.**
5. *Names.* A program with `package Java; class iadd { static int real(int); static int holder(int); }` goes through `extract` and `achates lean` (2 methods modeled) and the build of the package fails with "`Java.iadd.holder` has already been declared" and "`Java.iadd.real` has already been declared": an error of the build, as `docs/naming.md` says, never a wrong model. The emitter writes `_root_.Java.f` and never a new name; a program cannot shadow a `_root_` name. (Checked by hand this round; not a fixture, the M1 and M2 sets already pin the `_root_.` rule.)
6. *The claim of the note.* It holds on everything I built: the four shapes the request asked for (a callee that divides, a hash-sized constant inside a `switch`, a `long` shift of a negative constant by a variable, a mutual block of four) and ten more, as Lean files and as a Java program through the real pipeline; 8 of 14 Lean shapes and the package fail on the stock runtime and all build sealed, each in under 1 s of kernel time. What else the kernel opens: in these shapes nothing but operations and plain `def` callees. A callee that is itself a `partial_fixpoint` function (s12) builds on the stock runtime too: the kernel does not open `fix`. The long shifts of a negative constant *by a variable* (s01 to s03) build on the stock runtime as well: there the variable is the count and the recursion is on it, which is stuck at once; the request's phrase named them and they are kept as shapes. Not run: anything larger than the author's 52 methods, the deep tier.
7. *Proofs.* No statement weaker: the 105 statements (and the author's 204) are identical on both runtimes. Two proofs rest on a new fact: `ofBool_true` and `ofBool_false` now use `propext` (through `simp`); every other theorem has exactly `main`'s assumptions. Pinned.

**What I tried that did not break it.** `Kernel.isDefEq` and `Kernel.whnf` on ground applications of all 36 operations, with the sealed name and with `.real`; `decide`/`rfl` on `Java.iadd 3#32 4#32 = 7#32` (fail, as documented) and after `rw [Java.iadd_def]` (pass); `bv_decide` before and after `simp only [f_def]`; the four mutants of the note's kind read from the check's code (a plain `def`, a transparent holder, no `csimp`, a skipped equation: each named by a line of `AchatesProof/Sealed.lean` or of `tools/Library.lean`); the opaque-without-value mutant (above); the name clash through the pipeline (above); `achates extract`, `achates lean` and `lake build` of a 14-method program with the shapes; the interpreter (`#eval`, `#guard`) and a closure over an operation; the statements and assumptions of `AchatesProof` on both runtimes.

**The rejection rules.** No golden changed (`tests/fixtures/expected/` is not in the diff); `docs/promise/**` is not touched; no `assumes` word is new; every filed fixture passes against the branch. **Approved.** The decision the spike is for (D2's form) is the person's; this review says the change is what it claims to be.

## Review request, round 2 (triage, 2026-10-03): the goldens of `review/M3-D2spike/D2Shapes`

**Diff range:** `main...M3-D2spike`, the new commit only. **Trusted path changed:** `tests/fixtures/expected/{ir,lean}/{javac,ecj}/review/M3-D2spike/D2Shapes*` (new files only: 2 IR documents and 10 Lean modules). `git status` after `achates fixtures golden --update` showed nothing else; no existing golden changed. Round 1 approved the branch but filed `tests/fixtures/review/M3-D2spike/D2Shapes.java` without goldens, so the merge gate's step "review fixtures: M2-T6a" found 2 missing.

**Ask.** Judge the 12 new files as M3-S1 did for `EmitShapes` (`docs/reviews/M3-S1.md`), with M2-T6a's tools (`tests/fixtures/review/M2-T6a/tools/{M2Goldens,Reemit2}.java`): IR equal to the second reading, Lean equal to the second emitter, canonical, valid, the header's verdicts, section 4 against the JVM.

**What triage saw.** `tests/fixtures/review/M2-T6a/run.sh .` now reports `0 missing`, but fails twice: `D2Shapes.java (javac)` and `(ecj)`: "the header selects no judged method with code". The cause is in the judge, not in the goldens: `M2Goldens.Header.active()` keeps only parts of milestone `M1` or `M2`, and `D2Shapes.java` is `milestone: M3`, so no part is selected. `EmitShapes.java` is `M2`, which is why M3-S1 passed. Triage does not edit the judge (a reviewer's tool) and did not touch the fixture's header. The reviewer decides how the judge takes an M3 fixture (for instance `M3-S1`'s way of running it, or `active()` taking the milestone of the goldens' run), and whether the fixture's header is right.

## Review, round 2 (reviewer, 2026-10-03): approved

**The property.** Each of the 12 new goldens is exactly what the documents give for its compiler's class files of
`review/M3-D2spike/D2Shapes.java`: the IR under `tests/fixtures/expected/ir/{javac,ecj}/review/M3-D2spike/` is the document
`docs/ir-spec.md` prescribes for the header's eight judged methods and their closure (canonical, section 9; valid, section 10; the
14 records of 7.1's run set; the header's `ACCEPT` on every judged method), and its outcome under section 4 is the JVM's on those
class files; the Lean under `tests/fixtures/expected/lean/{javac,ecj}/review/M3-D2spike/D2Shapes/` is the text `docs/naming.md`
prescribes for that document, byte for byte, in the `partial_fixpoint` form. No other golden changes.

**The judge's gap (triage's report).** Confirmed: `M2Goldens.Header.active()` kept parts of milestone M1 or M2 only, and `entries()`
had the same test for a header without method parts, so an M3 fixture with goldens selected no method. The judge is a reviewer's
tool (`tests/fixtures/review/M2-T6a/tools/M2Goldens.java`), so this round changes it: it reads the current milestone from the root's
`STATUS.md` (the one line a review set reads of it: `scripts/gate.sh` `review_milestone`), `-Dmilestone=M<n>` overrides it, and the
parts of that milestone or earlier are judged (docs/fixture-format.md 3.1; nothing waits: a waiting fixture with goldens is a lint
error). The fixture's header is right as it stands: `milestone: M3`, judged now that the line is M3 and M3-S1 is done
(fixture-format 3.1: "one of the current milestone may lack them until that milestone's S1 step"). The M2-T6a set now judges
D2Shapes like any golden (532 judged, 0 missing, 0 failures, 9 plants reported); the M3-S1 set, which also calls the judge, passes
(its one failing run was the ecj Lake package of EmitShapes, "Some required targets logged failures: Main", not reproduced on the
rerun: two parallel `lake build`s that require `lean/`; the new check builds its packages one after the other).

**Fixtures filed** (`tests/fixtures/review/M3-D2spike/`, check 5 of `run.sh`, in the gate; the set is 39 CPU s and 38 s of wall
alone, 21 before this round, under the 60 CPU-s cap; the README describes each item):

| check | what it pins | result on the branch |
|---|---|---|
| (a) | every review fixture of a milestone at most STATUS.md's has its IR document and five Lean modules under each compiler it lists | ok, 77 pairs |
| (b) | the 12 goldens: IR = the second reading byte for byte (14 records, 8 judged), canonical, valid, the header's verdicts, section 4 = the JVM (60 inputs a method, 300 with `--deep`); Lean = the second emitter byte for byte; the judge read milestone M3 from `STATUS.md` | ok: 1,538 JVM runs in the gate part (7,162 at 300 inputs), 0 disagreements |
| (c) | under `-Dmilestone=M2` the M3 header selects no judged method and both goldens fail (triage's report); at M3 they are judged | ok |
| (d) | six plants in copies, aimed at the shapes the fixture exists for: the hash constant `1000000007#32` written `1000000008#32` (Funs, javac); the negative long constant `-1` written `-2` in the IR (javac: reported by the second reading and by the JVM); the `checkDivisor` of the hash multiplication dropped (Funs, ecj); the `partial_fixpoint` of `mutualA` dropped from the mutual block (Funs, ecj); `lshl` written `lshr` in the check and the division (IR, javac; the first attempt changed one of the two and Spec2 reported `V-DIV-1` instead, so the JVM check never ran: both are changed and the document stays valid); ECJ's document and modules replaced by javac's with the compiler renamed (reported by the document: `nonZero` differs) | all reported |
| (e) | ECJ's goldens are ECJ's own: `Types`, `Consts`, `Bridge`, `Main` identical; the IR and `Funs.lean` differ only in `nonZero` (`ifeq; iconst_1; ireturn; iconst_0; ireturn` under ECJ, two returns; `ifeq; iconst_1; goto; iconst_0; ireturn` under javac, a join `jp1 s0`), pinned as normalized diffs in `expected/ecj-vs-javac.{ir,funs}.diff` | ok |
| (f) | each compiler's five committed modules build as a Lake package against `lean/` under `-M 3500` with no warning; the fixpoint check counts their 14 `partial_fixpoint` functions; the registry lists the document's 14 methods (naming.md: one entry for each lifted method, the callees included) | ok, about 4 s a package |
| `--deep` | the committed javac goldens against a copy of `lean/` with `sealed def` read as `def` (the same build as the live package's when the live `Funs.lean` is the golden byte for byte) | by hand this round: kernel failures ("excessive memory consumption") at `Funs.lean` lines 108, 129, 173 and 191 (`convLoop`, `hashSwitchLoop`, `mutualC`, `mutualD`) after 6 min at load; built sealed in 4 s |

**Also run.** `bin/achates fixtures golden tests/fixtures/review/M3-D2spike/D2Shapes.java`: 2 documents equal, 10 modules equal,
milestone M3; `fixtures lint`: 1 valid. `git diff main...HEAD --stat -- tests/fixtures/expected`: the 12 added files and nothing
modified; `docs/promise/` untouched; no `assumes` word; round 1's checks 1 to 4 unchanged and passing.

**What I tried that did not break it.** The two derivations and the JVM on both goldens at 300 inputs; the seven plants above (one
reworked, as said); the milestone rule in both directions; ECJ's two-return shape of `nonZero` and its bottom-tested loops (the
structurer gives the same IR as javac's for all eight loops: the goldens of the loops are identical apart from the compiler field,
and the second reading agrees from ECJ's bytes); the committed goldens as packages, sealed and plain.

**The rejection rules.** No existing golden changed; `docs/promise/**` is not touched; no `assumes` word is new; every filed
fixture passes against the branch. **Approved** (round 2). Round 1's verdict on the sealed runtime stands; the decision on D2 is
the person's.

## M3-capfix (reviewer, 2026-10-03): the set under the gate's cap

Not a review round. The set read **71.1 CPU s in M3-T9a's loaded gate** (judged 67.8 against the cap of 60 with M3-T13c's load
factor; 51.3 in M3-T13c's gate, 21 alone before round 2, 48.6 alone here at load 2 to 5). As M2-R1 did for its sets
(`docs/reviews/M2-R1-report.md`): the gate part keeps each kind of check on fewer inputs, `run.sh --deep` (`make deep`) runs every
check at its former size and the power check. Nothing is dropped; no fixture, verdict or golden changed; no trusted path changed.
The README's table "What runs where" says which check runs where, with the measurements.

- **One tool change without a change of meaning.** `tools/Library.lean` folded over every constant of the environment (Lean's
  own included, about 200,000) to find those of the `AchatesExec` modules; it now reads each such module's own constant list
  (`env.header.moduleData[i].constNames`, the same set by definition of `getModuleIdxFor?`). 8.8 CPU s became 2.2; the same
  36 holders, 36 opaque constants and 222 theorems are found and probed.
- **Moved behind `--deep`:** 5 of the 14 shapes (s02, s03, s10, s11, s12; the gate keeps s01 and the 8 that fail with the plain
  runtime), the judge's inputs above 30 a method (300 with `--deep`), the neg-long plant's JVM above 10 inputs, and javac's
  goldens as a Lake package (check 4 builds the same `Funs.lean` live; ECJ's package stays in the gate with the fixpoint check
  and the registry).
- **Alone, the gate's call:** 48.6 CPU s before (43 s of wall), **28.9 after** (28 s of wall, load 6 to 8). At M3-T9a's
  inflation (71.1 over 48.6, about 1.45) the gate would read about 42.
- **A latent bug of the deep part, fixed.** Its first run here failed twice: "the loop of tools/Compiled.lean builds with the
  plain runtime" and "the IR of the wrappers differs". The line ran `lake env lean` on the plain copy without `-M 3500`; the
  runaway grew until the host killed `lean` (the log stopped at one 8 KiB buffer, no kernel message), and the check read no
  message as "builds". The line now carries the cap like the shapes and the packages, and an exit without the kernel's message is
  reported as a death, not as ok. Verified alone: under the cap the loop fails at line 52 ("(kernel) excessive memory
  consumption") after about 30 CPU s, and the 77 wrapper lines are traced. No fixture or verdict changed.
- **Runs.** The gate part alone: 0 failed, 28.9 CPU s, 28 s of wall at load 6 to 8. `run.sh --deep` alone: 0 failed, 496 CPU s
  (user 433 + system 63), 8 min 23 s of wall at load 9 to 11, every check at full size and the power check whole. The gate of
  this branch is below (the reviewer's paths do not include `docs/runs/`) and in STATUS.md's Done line.

### The gate of this branch (commit `ede82ed`)

`make gate`, once, in the background with its log in `build/capfix/gate.txt` (the tool's foreground limit is 10 min, the gate's
budget), host load 8 at the start and 20 to 23 at the end: every step that finished is `ok`, **FAILED only over budget**, 601.1 s of
600.0; only `diff --profile quick` was cut (at 536.7 s). Not rerun (decision "M2-over-budget"); the merge gate decides. **`review
fixtures: M3-D2spike`: 30.5 CPU s, factor 1.12, judged 27.1** (51.3 in M3-T13c's gate, 71.1 and judged 67.8 in M3-T9a's); the
largest set is M1-S1 at 37.0. 21 probe readings, factor 1.00 to 1.24, median 1.12.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.6    598.9      0.3
achates fixtures lint                        ok                  0.9    597.7      0.6
achates fixtures build                       ok                  2.4    596.7      1.8
achates fixtures list                        ok                  1.3    594.3      0.8
no forbidden keyword in AchatesExec          ok                  0.0    592.9      0.0
mutation runner self-test                    ok                  3.0    592.9      3.1
make check-promise                           ok                  0.0    589.8      0.0
lake build AchatesExec AchatesProof conformance ok                  6.1    599.1      3.8
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 36.8     99.8      5.8
make check-roles                             ok                  0.2     63.6      0.0
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok                 31.4    131.5     10.1     1.11      9.1
review fixtures: M0-T5                       ok                 83.7    475.1     23.7     1.07     22.0
review fixtures: M0-T6                       ok                 87.7    515.1     27.5     1.08     25.3
review fixtures: M1-S1                       ok                 66.6    582.1     37.0     1.12     32.8
review fixtures: M1-S2                       ok                 35.8    132.1     15.0     1.11     13.4
review fixtures: M1-T1a                      ok                 88.3    391.1     25.4     1.07     23.5
review fixtures: M1-T1d                      ok                 85.2    427.3     22.9     1.07     21.3
review fixtures: M1-T2                       ok                 45.8    142.8     19.4     1.11     17.4
review fixtures: M1-T3                       ok                 40.9    172.7     13.5     1.06     12.7
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 18.3     65.7     15.9     none     15.9
review fixtures: M2-T1a                      ok                 97.9    508.8     34.2     1.08     31.6
review fixtures: M2-T1c                      ok                 29.0    161.4     12.4     1.06     11.6
review fixtures: M2-T1d                      ok                104.4    341.9     33.7     1.13     29.7
review fixtures: M2-T1e                      ok                 89.3    302.6     27.2     1.13     24.0
review fixtures: M2-T2a                      ok                 75.3    237.0     21.6     1.10     19.6
review fixtures: M2-T2b                      ok                107.2    582.4     33.7     1.10     30.6
review fixtures: M2-T3a                      ok                 69.9    213.0     18.8     1.06     17.7
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 30.7     96.7     12.0     1.11     10.8
review fixtures: M3-D2spike                  ok                 73.4    582.6     30.5     1.12     27.1
review fixtures: M3-S1                       ok                 32.2     96.1     20.2     1.11     18.1
build of generated code                      ok                 45.9    582.7      9.7
conformance --profile quick                  ok                185.5    410.5     97.0
determinism check (extract, lean twice, cmp) ok                 50.8    224.5     25.9
diff --profile quick, fixtures + generated   OVER BUDGET       536.7    536.5    306.2
coverage rule (achates coverage)             ok                  1.9    592.9      1.1
evidence --all                               skipped (M3)          -        -        -
total                                        FAILED, over budget    601.1    600.0
```

Before it, alone from the root: the set's gate part 28.9 CPU s (28 s of wall, load 6 to 8; 48.6 before this branch), `run.sh --deep`
496 CPU s (8 min 23 s, load 9 to 11), both all ok; `make t0` 6.1 s. The README of the set says what runs where.

## M3-D2bounds (reviewer, 2026-10-04): the `#0` bounds of `D2Shapes.java`

Not a review round. M3-R2's deep run (STATUS.md "Failures under triage", first entry) timed out on two methods of the set's
fixture at the deep profile, where `#0` was unbounded and is the operand of every divisor: `mulConstDivisorLoop` with `[0,40]`
(2^31 steps on both sides) and `callsALoop` with `[-1048576,4]` (44,199 iterations with a 10-step callee: the JVM ends, the model
does not in 2 s). The fixture's `#0` is now bounded on the four methods whose loop does not end on every `int`
(`calleeDividesLoop`, `convLoop`, `mulConstDivisorLoop`, `callsALoop`), on the same header lines (no source line moves; the 12
goldens are byte for byte what they were); the README's section "The bounds of `D2Shapes.java`" has the windows and why each,
and the large inputs that show the divisor. No shape, check, judge, verdict, golden or trusted path changed; no bound, timeout or
cap was loosened. `achates diff --method` at `--profile deep` on the four methods: all pass (the README has the rows); `run.sh .`:
0 failed, 26.2 CPU s. `make t0` and the gate of the branch are below.

`make t0` (in the commit hook): ok, 20.2 s. `make gate`, once, detached with its log in `build/d2bounds/gate.txt` and waited on in the foreground, load 12.8 before and 18.8 after: **ok, 246.2 s**, every step ok, `review fixtures: M3-D2spike` 27.9 CPU s at factor 1.00.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.8        -        -
install the achates command                  ok                  0.7    597.3      0.3
achates fixtures lint                        ok                  1.3    595.0      0.7
achates fixtures build                       ok                  3.3    593.6      1.6
achates fixtures list                        ok                  1.2    590.3      0.8
no forbidden keyword in AchatesExec          ok                  0.1    588.8      0.0
mutation runner self-test                    ok                  4.9    588.7      2.7
make check-promise                           ok                  0.3    583.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.4    597.9      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 18.9    374.8      4.8
make check-roles                             ok                  0.3    368.9      0.0
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 64.9    424.3     30.6     1.00     30.6
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 33.8    435.7     14.7     1.00     14.7
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 32.5    401.8     11.8     1.00     11.8
review fixtures: M3-D2spike                  ok                 71.1    517.3     27.9     1.00     27.9
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 48.0    423.1     17.1     1.00     17.1
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 91.6    516.6     14.2     1.00     14.2
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 97.4    455.4     32.2     1.00     32.2
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
build of generated code                      ok                 41.7    517.4      8.2
conformance --profile quick                  ok                  9.9    446.0      4.8
determinism check (extract, lean twice, cmp) ok                 60.9    516.7     14.3
diff --profile quick, fixtures + generated   ok                 51.8    475.1     17.3
coverage rule (achates coverage)             ok                  6.8    588.8      1.1
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
evidence --all                               skipped (M3)          -        -        -
total                                        ok                246.2    600.0
```
