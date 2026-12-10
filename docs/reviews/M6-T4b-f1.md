status: approved
Range: `main...M6-T4b-f1`. Implements `docs/notes/m6-t4b-f1.md` section 4 (typed junctions TJ0 to TJ4 and the bound TB), decisions "M6-T4b-f1, the design", "M6-T4b-f1-r1" and "M6-T4b-f1-r2" (`docs/decisions.md`), `plan/M6-tasks.md` "M6-T4b-f1 · designed". Kept below: step 0's rounds 1 to 3 (round 3 approved) and the reviewer step on the review sets (done, no finding). Triage's runs: `docs/runs/M6.md`, 'M6-T4b-f1' (`--check-patches` 37/37, gate green).
Limited round requested: merge `f76607823` (main snapshot `325f3d9a2`, after M6-T1e), rule-5 record `4c6826846`, section-10/O17 commit `61636b4e5`. Scope: the three merge resolutions, held-slot handling/TB and Ref-only callBot; round 1 below is retained. Builder merge step (d) precedes reviewer step (e). No new gate in this S2 step.
Under review: step 0, round 3, the second redesign `docs/notes/m6-t4b-f1.md` (TJ0 with a step that reads only the reference types, a node's levels as its variants' whether or not it is a type; TJ4 (a) and (b), TB; sections 0 to 12), `plan/M6-tasks.md`, "M6-T4b-f1 · [trusted]" and "M6-T4b-f1 · designed", and decisions "M6-T4b-f1, the design", "M6-T4b-f1-r1" and "M6-T4b-f1-r2", at `7c1fa344` (base `main` at `fbc3c8e6`). Round 1 (below) was at `8b1fda13`, round 2 at `c3b05faa`.

# Review of M6-T4b-f1: a bound for paths with a field step

## Step 0, round 1 (reviewer, 2026-10-20): the design, rejected

**Under review.** The architect's design (the note; the plan's two sections; the decision), rule 1: the design, not an implementation.
Read with `docs/ownership.md` sections 1 to 5.1, 9 and 12, `docs/ir-spec.md` V-FIELD-1, V-TEST-1, V-NARROW-1, 2.6.1, 3.3 and 6.1's
must-analysis, `frontend/own` on `main` (`MethodAnalysis`, `OwnChecker`, `TypeClasses`, `Scan`, `State`, `Binding`, `Path`,
`CallAccess`, `Shape`), `frontend/emit`'s `Heap.access` and `ObjectTypes.hasPathView`, `docs/reviews/M6-T4b.md` (F5, F6, O17) and
`git show M6-G4:docs/notes/m6-g4.md` (1.7, DF8, section 11). For F3, branch M6-T1e's `MethodAnalysis` (`6af1dd4b`), read only.

**The property.** Under TJ0 to TJ4 and TB, the text's checker ends on every valid document, lifted or written, with the manifest that
the text alone decides: every path and shape is typed, so none is longer than L and TB is never met; an untyped junction is one that no
execution reaches, so the state `⊥` after it loses nothing an execution does; no method that `main` accepts is refused or loses a
reason it should keep; javac's `instanceof` forms on arms that executions reach are judged as today; and the text gives one reading,
so that the builder's code and a test writer's header agree.

**How.** Lane L1 (cores 8 and 10, `nproc` 2); the 1-minute load was 1 to 27 (other lanes busy). Everything is in `build/rv-t4bf1/`,
which is not committed (the brief rules out a review set as a record, so the shapes are given here):
- `proto/graft.py` grafts TJ0 to TJ4 and TB onto `main`'s `MethodAnalysis.java` (assert-count-1 replaces; `build.sh` makes
  `proto/tj.jar`, compiled against the install of `fbc3c8e6`, `-Xlint:all -Werror` clean). Switches by environment: `TB=off`,
  `TJ_WRITE=1` (F1's other reading), `TJ_RULE2=0` (F2's other reading), `TJ_PLANT=tj1off|tj2off|tj3off` (TQ10), `TJ_LOG=<file>`
  (a census: paths and shapes against L and their root's levels, untyped paths, each untyped junction). A root with no type has every
  class (the note, 3.1).
- `mkroot.sh` makes scratch roots (`root2`, `root3`): the worktree symlinked, `frontend/own/src` with the prototype's source, and the
  install's `own-0.1.0.jar` with the prototype's classes put in (`NOPROTO=1` gives a control root, `rootmain`).
- Drivers in `drv/`: `Gold.java` (every IR golden through `OwnChecker.check`, the manifest against its golden, a digest of manifest and
  resolutions per document), `JL.java` (the module tests outside Gradle, `deep` excluded), `Cmp8.java` (documents in one JVM with a
  watchdog). Documents in review/M6-T4b's DSL (`p1.py`, `p2.py`, `gen8.py`).

### Findings

**F1. The write rule and the typed-junction paragraph give two readings of an untyped move, and they differ in the `writes` of
accepted methods.**

- **The two sentences** (the note, section 4). The write rule as amended: "Every `store` whose base is usable and typed at its place …
  calls `write(q)` for its slot `q`, whatever its value and whatever it reports: scalar, move, copy, …". The new paragraph after
  *Paths*: a junction "that is not typed at the path of a usable operand (the base, the moved value, an argument) … forms no path (no
  read, write, slot, move, copy, call effect or result)". A move whose base is usable and typed and whose moved value is untyped (TJ2)
  falls under both: the first sentence calls `write(q)`, the second forbids it. The note's own parenthesis after the write rule
  ("a usable base that is not typed there ends the state") speaks of the base only, and section 5's new paragraph and the move's row do
  not decide it.
- **The document.** M6-T4b's `g01-dead-move` as `review/M6-T4b`'s `tools/docs4b.py` writes it: `dmv(HB h) { S s = mkA(); if (test(B, s))
  { B y = narrow s; h.b = y; } return 0; }` (and `dmvNew`, `dmvM`). javac's `S s = mkA(); if (s instanceof B b) h.b = b;`, which M6-T4c
  will lift. The arm is dead (TQ9).
- **Measured** (the prototype, `TJ_WRITE` unset and `=1`):
  | | `main` | TJ, no write (the paragraph) | TJ, `write(q)` (the write rule) |
  |---|---|---|---|
  | `dmv`, `dmvNew`, `dmvM` | ACCEPTED `writes=[h]` | ACCEPTED `writes=[]` | ACCEPTED `writes=[h]` |
  | `review/M6-T4b` lines that move | | 20 | 9 |
  | emit `ClosedTreesTest` | passes | 3 fail (`post`) | 2 fail |

  The 11 lines between the two columns are `g01`'s three and `h01`'s `pCopy`, `pFall`, `pOut`, `pOut2`, `pTwo`, `pWhen`, `oDead` and
  `oDeadNew`, and `deadSiblingMovesUseTheNarrowedValueAndLeaveTheDestinationUnchanged`. Both readings are sound (no execution writes
  `h` there), but they are two manifests of one accepted method. The note's section 6 expects the first column ("their dead arms'
  reads, writes and facts" move), and the text it gives the builder word for word says the second.
- **What would close it.** One sentence that decides it, in the write rule or in the paragraph. For example, the write rule: "Every
  `store` whose base is usable and typed at its place, and whose moved value, if it moves one, is typed at the slot …".

**F2. The reports of an untyped junction's statement are given three ways, and on a javac-compilable constructor of a value class the
verdict depends on which one is followed.**

- **The three statements.** Section 4's paragraph: "the statement makes the reports that its uses and its declared types give, as
  before". Section 5's new paragraph: "the statement makes its reports". The note's 3.3 lists them: "the classification of its uses,
  section 3's class flow, rules 4 and 5 of `field-nonnull`, `NULLABLE_FIELD`'s null value, `ALIAS_STORE` of the value, and 5.1's rules
  1 to 3". The list leaves out rule 2 of `field-nonnull`, which section 4 words as a use ("a use of the receiver itself, … as an
  argument of a call, … or … as the value of a `store` into a slot that has the type of a value class"). It also leaves out the
  call's reports for an argument rooted at `S(F)` (`STATIC_ARRAY_WRITE` for a callee that writes it, section 6's statics rule, and
  `ALIAS_ARGS` for a callee that reads statics), which are neither uses nor declared types. The builder is told to implement section 3
  and to copy section 4 word for word, and a test writer derives headers from section 4.
- **The documents** (`p2.py`, `rule2`). A value class `K {final int x; final W w}` (`W {final int v}` a value class), and a tree
  `S {V1 {int n}, V2 {K k}}`.
  ```
  K(V1 p, W ww) { S s = p; if (s instanceof V2 v) { v.k = this; }   // line 3: the store's base v is untyped (P(1) is a V1)
                  this.w = ww; this.x = 1; }                         // lines 5 and 6
  K(V1 p, W ww, int q) { S s = p; if (s instanceof V2 v) { keep(v, this); }   // line 3: the argument v is untyped
                  this.w = ww; this.x = 1; }
  ```
  javac compiles both. The arm is dead.
- **Measured.** `main`: both REJECTED, `NULLABLE_FIELD` at lines 3, 5 and 6 (rule 2 at line 3, so `L` holds after the join, so rule 5
  at 5 and 6). The prototype with rule 2 kept (section 4 and section 5 read as "every report"): REJECTED, `NULLABLE_FIELD` at line 3.
  With 3.3's list (`TJ_RULE2=0`): **ACCEPTED**, reads and writes empty.
- **What would close it.** The text names the reports at the junction's statement, once, by a rule (for example "every report of the
  statement's row in section 5, and of 5.1's rules 1 to 3 and section 4's rules 2, 4 and 5; none of a write, a move, a copy, a call's
  effects or its result"), and the note's 3.3 and section 5's paragraph say the same. Which reports to keep is the architect's choice;
  either is sound on a dead arm.

**F3. The typed junctions say nothing of an `M(p)` operand, which section 5.0 admits at a nullable parameter and 5.1, rule 4 gives
effects. On branch M6-T1e's checker, which the plan merges with this task's in either order, the note's TJ4 lets a valid kotlinc
recursion grow `Σ` until TB's limit refuses the document.**

- **The gap.** TJ4's `⊥` is for "a usable operand (the base `Ref(p)` of TJ1, the value `Ref((A(s)))` of TJ2, an argument `Ref(p)` of
  TJ3)". Its other clause is for "an unusable binding, whose use is reported", and covers a field read's target and a move. An
  `M(p)` argument for a `nullable` parameter is neither. It is not usable (section 4, *Uses*: "admitted … as a value at section 5.0's
  nullable boundaries only"), and its use is not reported there. Yet 5.0 says "summary effects (rule 4) treat `M(p)` as `Ref(p)`", and
  5.1, rule 4 reads "For each reference argument `Ref(pₖ)` or `M(pₖ)`". So the text composes the callee's shapes at an untyped `M`
  path. The note's 3.3 says "an unusable argument has no effect today (rule 4 reads `Ref` arguments only)". That is true of `main`'s
  code, which has no `M` yet. It is not true of the text, which has had KN4 since M6-T1a, and not of M6-T1e's code (`call`:
  `b.isRef() || b.isMaybe()` into `refs`). Section 10 names M6-T1e's groups and held slots, and not its `M` arguments. The same
  silence covers an `M((A(s)))` moved into a nullable field (5.0's row), where the rewrite makes no untyped path, so it is a gap of
  wording only.
- **The document** (`p2.py`, `nrec`; every method `kotlinc`, `p` flagged `nullable`, which V-FLAG-1 admits): the tree of the note's
  section 1 (`S {V1 {final int n}, V2 {final V1 x}}`) and
  ```
  rec(V2? p) { S s = null; if (p != null) { check.nonnull p; s = p.x; } if (test(V2, s) != 0) { V2 v = narrow s; return rec(v); } return 0; }
  ```
  This is kotlinc's form of `class V2(@JvmField val x: V1) : S()` and `fun rec(p: V2?): Int { val s: S? = p?.x; return if (s is V2)
  rec(s) else 0 }`. kotlinc 2.4.20 (the install's) writes `dup; ifnull; getfield V2.x; …; checkcast S; instanceof V2; ifeq;
  checkcast V2; invokestatic rec`, which M6-T4c lifts once the smart cast is a narrowing (`build/rv-t4bf1/src2/nrec2.kt`). Without
  `@JvmField`, `p?.x` calls the getter. Its result is a root of its own and composes no shape, so that form ends. `v` is
  `M((P(0), .x))`, a V1 path, for a nullable `V2` parameter: no class flow, and no report.
- **Measured** (M6-T1e's `frontend/ir` and `frontend/own` compiled from `git archive M6-T1e`; TJ0, TJ3 and TB put into its
  `MethodAnalysis` by `t1e/graft1e.py`; main's validator still refuses the flag, so `main` and the prototype cannot take the
  document):
  | Checker | Outcome |
  |---|---|
  | M6-T1e | still running at 20 s (the finding's own route, through an `M` argument) |
  | M6-T1e + TJ, `⊥` at a `Ref` argument only (TJ4 as written) | **no manifest**: "the shape `P0.x.x.x` has 3 steps, more than L = 2" (TB's limit) |
  | the same, TB off | still running at 20 s |
  | M6-T1e + TJ, `⊥` also at an admitted `M(p)` argument | ACCEPTED, `reads=[p]`, 0.14 s, TB on or off |

  So TB's paragraph ("The rules of sections 3 to 5 never make one") and 3.5's induction ("a shape is … a typed effect `p ++ w`")
  fail on the text for this operand. The repair is the architect's, by rule. Two forms end it. `⊥` at an admitted `M` argument is
  sound, because a narrowing is reached only when it is non-null, and the untyped `M` operands of an accepted method all come after
  one. Or an untyped `M` operand has no effect from that path. Either way TJ3's (and TJ2's) wording must name `M`, and section 10 must
  say that whichever of M6-T1e and M6-T4b-f1 merges second applies it at `isMaybe` arguments.

### What the probes measured (TQ1 to TQ10)

- **TQ1, the finding** (`p1.py`, written again from section 1's shapes; `timeout 25 bin/achates check`, `main`'s install): `sibling`
  ACCEPTED `reads=[p]`; `flowline3` REJECTED `UNSUPPORTED_TYPE:Lt/C;` at lines 2, 3 and 4; `siblingloop`, `siblingloop2`, `siblingrec`,
  `flowloop`, `flowrec` all exit 124 at 25 s. As the note says. Round 2's `SiblingLoop`/`genflow.py` are in M6-G4's worktree, which I
  do not open; the shapes are the same.
- **TQ2, the prototype**: all seven end in 0.5 to 0.7 s, each with section 5's manifest exactly: `siblingloop` ACCEPTED `reads=[]`,
  `siblingloop2` REJECTED `AMBIGUOUS_PATH`, `siblingrec` ACCEPTED `reads=[p]`, `sibling` ACCEPTED `reads=[]`, `flowline3` REJECTED at
  lines 2 and 3 (line 4's report goes), `flowloop` REJECTED `AMBIGUOUS_PATH`, `UNSUPPORTED_TYPE:Lt/C;`, `flowrec` REJECTED
  `UNSUPPORTED_TYPE:Lt/C;`.
- **TQ3, the goldens**: 1,922 IR goldens (the note's 5,766 counts every JSON file under `tests/fixtures/expected`): 1,922 manifests
  byte for byte under `main` and under the prototype, and the per-document digest of manifest and resolutions equal. Census: 186,366
  paths (14,894 with a field step) and 21,662 shapes; no untyped junction and no untyped path; the most steps less L is 0, and less the
  levels of the root's type (or the parameter's, for a shape) is 0. No IR golden holds a narrowing, a test or a sealed record (0).
- **TQ4, `review/M6-T4b`** on `root2`: 20 judge lines move, each a dead arm's: `b05` `t`, `c01` `dead`, `f01`'s four, `f02`'s
  `deadSame`, `g01`'s three, `h01`'s nine (reads and writes to `[]`; `pWhen` `h,hb` to `h`). Check 5: every `lean` and `lake build`
  passes; 17 model runs differ in `post` only (O3), every returned value as recorded. Check 4 unchanged.
- **TQ5, module tests** (`main`'s compiled test classes, the prototype first on the class path): `frontend/own` 427 of 428 pass. The
  one failure is `CatchCensusTest`, which sees my census instrument's `catch`; no expectation moves. `frontend/emit` 127 of 130. The
  three are `ClosedTreesTest`'s dead-arm runs of M6-T4b's F5 and F6 repairs (`deadSiblingMoves…`, `tagsConversions…`,
  `deadSiblingFieldPaths…`), `post` only. On `main` that class passes 5 of 5.
- **TQ6, the sets** (every set with a `run.sh`, alone, from `root2`; the four timed sets too): besides `review/M6-T4b`, two move, each
  by a reason section 4 gives:
  - `M4-T1d` `t08d_flow_store_of_fresh`'s facts lose `moves=A(0)` (a written class flow's move: TJ2 untyped);
  - `M4-T2b` `b19_class_flow_of_an_argument` goes from `W=[P0.x]` to `W=[]` (rejected; a flowed argument: TJ3).

  `M3-T18`, `M4-F4`, `M5-F3a` and `M5-F3b` are red because patches do not apply to my placement of TJ (TQ7 and O4). `M5-F3b-f3` is red
  because its census sees my instrument's `catch`. `M2-T6a`, `M3-T13a` and `M5-t0warm` are red on the control root as well: the scratch
  roots have no `build/fixtures`, and keys and Gradle read symlinked paths. TQ3 covers what `M2-T6a` reads: equal resolutions on every
  golden. `M3-T3b` first failed on a `-Werror` warning of my prototype; it passes after the fix. All the other sets are ok. I did not
  run `--deep`. The deep plants' texts were counted instead (O4).
- **TQ7, the patches** (`tq7.sh`, `tq7m.sh`): each of the 37 `own` and 6 `ir` patches applied to `main`'s sources, compiled, and the
  same with TJ grafted onto the patched source. On all 1,922 goldens, the per-document manifest and resolution digests are equal with
  TJ and without, for all 43. Eight patches change lines that my graft also changes. For those I merged by hand with `resolve7.py`,
  keeping the patch's change and TJ's lines around it: `own-alias-args-receiver-skipped`, `own-off-alias-args`,
  `own-jdk-copyof-result-shares-source`, `own-off-alias-return-fresh-moved`, `own-off-alias-return-params-borrowed`,
  `own-off-ambiguous-path-index-assign-stale`, `own-statics-store-into-owned-tree-allowed`, `own-summary-writes-store-readonly`.
  22 of the 43 apply to my placement as they are. 13 fail on context only, and these 8 fail because their changed lines are on, or next
  to, lines my graft changes (O4).
- **TQ8, random documents** (`gen8.py`). The documents have trees of two to four variants, maybe under a node, with sibling-typed
  fields to lower variants and fields named alike in two variants with different types, plus owned and value classes, holders and
  class-flow classes. Each has two to four methods that mix dead and live narrowing arms, walk loops, recursion through narrowed and
  flowed arguments, moves through narrowings, `mkS()` (a node result), copies, and class flows in lines and loops. 800 documents
  (seeds 1000 to 1399 and 2000 to 2399, about 30 methods each), all valid. Under the prototype, all 800 end, in 1.8 s and 2.3 s for each
  400. TB is never met. No path or shape is past L or past its root's levels. There is no untyped path. The untyped junctions
  in the judged pass: TJ1 1,469 reads and 66 stores at a usable base, 849 reads at an unusable one, TJ2 100, TJ3 1,516. With TB off the answers are
  the same. Under `main` (cut at 3 s, then 2 s): 316 of 400 and 147 of 200 do not end. Two of the second batch end in an internal error
  (O1). On the 135 documents that `main` ended: 2,541 methods accepted by both, 0 accepted by `main` and refused by TJ. TJ's `reads`
  and `writes` are a subset of `main`'s each time (34 fewer). 11 methods go from REJECTED to ACCEPTED, all through dead arms.
- **TQ9, the JVM** (`tq9/src/Probe9.java`, Temurin 21.0.12.1): javac's forms of `sibling`, `siblingloop`, `siblingrec` and `g01`'s
  `dmv`, with a counter at each untyped junction, 200,000 inputs each. The dead counters stay at 0. The live control `siblingloop2`
  runs exactly one pass on every input (200,000). `javap` shows `instanceof`, `checkcast` and then `getfield V2.x`. The class-flow
  documents have no javac form.
- **TQ10, planted checkers.**
  - TJ1's guard removed: `siblingloop`, `siblingloop2`, `flowloop` and even the straight `flowline3` end with TB's limit ("the path
    `P(0).x.x.x` of s has 3 steps, more than L = 2"), a decided failure.
  - TJ3's guard removed: `siblingrec` and `flowrec` end with TB's limit on a shape (`P0.x.x.x`, `P0.g.g.g`).
  - TB removed with TJ kept: all seven end with section 5's manifests, and so do TQ8's 800.
  - `own-statics-read-anchored-as-allocation` (2,549 paths rooted at no type on the goldens): no exception, and every golden's digest
    is the same with TB, without it, and under the patched `main`.
  - A planted cyclic class (`t.C {C next; int v}` made OWNED by reflection, `tq10/Plant10d.java`): its levels are finite (L = 1), and TB
    ends `y = y.next` in a loop at 2 steps in 68 ms. With TB off only the statement count could end it, and it was still running after
    minutes.

### What I tried that did not break it

- **Soundness of `⊥`, route by route** (the note's list in section 12):
  - *A leaf class*: field places name the base's own type (V-FIELD-1: its supertypes are `Object`, or a node with no field, since
    `ClassTrees.root` needs a sealed chain to `Object` and a node with a field makes its variants open), and a subclass outside the
    analysed classes is below the leaf only.
  - *A call's result*: typed by the callee's `ret` or the JDK row's. No JDK row takes a class parameter: `arraycopy`'s `Object`s are
    typed by the source (`callParams`).
  - *A constructor's receiver* and `this(…)`: `P(0)`'s type is the place's class.
  - *A value class copied*: a copy is no junction and forms no path.
  - *A field named alike in two variants*: TJ1 compares classes, not names.
  - *A move into a slot of another class*: TJ2.
  - *A node-returning callee*: its caller is rejected (`UNKNOWN_EXTERNAL`), and its multi-class paths only leave paths out.

  In an accepted method every local's declared type is its path's class or a node above it, except through a narrowing. So every
  junction on a live arm is typed (3.6), and TQ8's 2,541 accepted methods agree.
- **A method `main` accepts and TJ refuses, or a reason TJ adds to one**: none in TQ8 or TQ3, and 3.6's induction holds as I read it.
  V-USE-2 keeps an operand from being unassigned in a reachable TJ state.
- **TB met on a valid document of `main`'s code**: never (the goldens, the sets, 800 random documents). TB reads no root's type.
  `L` counts outlines' `new`s and calls in my prototype (O7).
- **A non-monotone step**: TJ1 at an unusable base leaves out more as the base grows; `⊥` is least. None found.
- **javac's `instanceof` forms on reachable arms**: judged as before. The one difference is downstream of a dead arm that joins
  (`deadjoin`, O5), where TJ is more precise.

### Observations

- **O1. `main` crashes on javac's dead-arm write through a value variant, and TJ removes it.** `p2.py`'s `vwrite`: `S {V0 {int n}, V1
  {final int k}}`, `m(V1 p) { S s = p; if (s instanceof V0 v) { v.n = 1; } return 0; }`. `achates check` on `main` exits 1 with
  `IllegalStateException: … the parameter p of a value class is written (docs/ownership.md section 8)` (`OwnChecker.entry`, line 295):
  the dead arm's write puts `(0, .n)` in `W` for a value-class parameter of a method that is otherwise accepted, so there is no
  manifest. The prototype gives ACCEPTED, reads and writes empty. TQ8 met it twice (`g2008`, `g2186`). It is `main`'s, and the design
  closes it. Step 2's reviewer step should pin it in `review/M6-T4b`.
- **O2. "Reached by no execution" is false where the parameter's class is an interface or has no record.** The verifier takes any
  object for an interface type (JVMS §4.10.1.2, A12). So TJ3 at a parameter of interface type is untyped on a call that every
  execution reaches. `p2.py`'s `iface`: `take(I)` and `f(K k, H h) { take(k); h.k = k; }`. `main` gives REJECTED
  `UNSUPPORTED_TYPE:Lr/I;@1`, `ALIAS_STORE@2`; TJ gives `UNSUPPORTED_TYPE:Lr/I;@1` only. Section 3's class flow reports the same
  argument, so the verdict cannot change. But section 4's sentence ("take there only an object of the place's class or of a class below
  it") and section 9's new source of `⊥` should be scoped to a place whose class is a type of section 3. M6-T4e's restatement should keep
  this in view.
- **O3. Check 5's model runs move.** The note says they "should not move". They differ in `post`, which follows the written
  parameters, wherever `writes` moves: 17 runs in `review/M6-T4b` and three emit `ClosedTreesTest` expectations. No returned value
  changes. Step 2 re-pins `models.txt` with the judge lines (how many depends on F1's answer).
- **O4. Patches and plant texts against a placement of TJ.** 21 of the 43 patches do not apply to my placement: 13 on context, and 8
  whose changed lines are on or next to lines my graft changes. My placement also changes three plant texts: `M4-T1d` `nullFieldOff`,
  and `M4-T2b` `callRule2Off` and `resultIsParam` (75 plant texts counted, `plantcount.py`). Each is avoidable, and the step's "same `+` and `-` lines" needs the builder to avoid them. Four rules cover it:
  - take `A(s)`'s type without changing the `allocate(…)` call lines (`own-jdk-copyof-…` and `resultIsParam` search them);
  - leave `independence(…)`, `killAfterAssign`'s `mapAll` line, the move's last `return new Binding(…)`, `storeField`'s scalar
    `if (bb.isRef())`, its move branch's condition and its null-value `return st` as they are (put the `⊥` guard and TJ2's check
    around them, for example in `move` and in the callers);
  - keep rule 2's condition line;
  - TQ7's merges show that each patch then keeps its outcome.
- **O5. Manifests of documents that end today move, and only toward precision.** Examples:
  - `sibling` loses `reads=[p]`;
  - `deadalias` (a dead arm's `ALIAS_STORE`) and `deadjoin` (`V1 t = q; if (s instanceof V2 v) t = v.x; return t.n;`: `main`
    REJECTED `AMBIGUOUS_PATH`, TJ ACCEPTED `reads=[q]`) go from REJECTED to ACCEPTED;
  - 22 lines of three sets move.

  The plan's sentence gives the architect "a form that keeps every manifest of a document that ends today", and the person a form that
  refuses what `main` accepts. TJ is neither: it refuses nothing, and coverage only grows. The note's reading (no question for the
  person) seems right to me. I record it so that the person sees it.
- **O6.** A dead-arm copy into a value-class field is no junction. The arm goes on past it and writes (`h01`'s `vDead` keeps
  `writes=[h]`). That is consistent with section 4. Step 2 should not take it for a miss.
- **O7.** L's "the classes of its `new`s and the result types of the calls whose results it assigns" must walk the outlines' bodies too
  (they are the method's statements, `docs/ir-spec.md` 3.5). Otherwise a class-flow document with its deep `new` in an outline meets TB.

### For the architect (rule 1 (e))

F1 to F3 are text, not soundness: every untyped junction that TQ9 and TQ8 reach is on a dead arm, and every reading is sound there.
But each gives two manifests, or a limit, for one valid document. The redesign states:
- whether an untyped move writes (F1);
- the reports of a junction's statement, once (F2);
- what an untyped `M(p)` operand does, with section 10's line for M6-T1e (F3).

Then step 0 round 2 reruns F1's to F3's documents (M6-T1e's checker for F3) and TQ2, TQ4 and TQ8 on the amended prototype. O2's
scoping and O7 can go in the same round.

## Step 0, round 2 (reviewer, 2026-10-20): the revised design, rejected

**Under review.** The architect's redesign after round 1 (the note revised in place at `c3b05faa`; its sections 0 and 12 map F1 to F3 and
O1 to O7; decision "M6-T4b-f1-r1"; the plan's section "M6-T4b-f1 · designed"), rule 1: the design, not an implementation. Read with
`docs/ownership.md` sections 1 to 5.1, 9 and 12, `docs/ir-spec.md` V-FIELD-1, V-ASG-1, V-STORE-1, V-CALL-1 and L36, `frontend/own` on
`main` (`MethodAnalysis`, `State`, `TypeClasses`, `OwnChecker`, `JdkSummaries`), `mutation/patches/` and `mutation/RunCatalog.java`'s
`checkPatches`, and branch M6-T1e's `MethodAnalysis` and `State` from `git archive M6-T1e` (`4a6149ad`), read only.

**The property.** Under TJ0, TJ4 (a) and (b) and TB, the text's checker ends on every valid document, lifted or written, with the
manifest that the text alone decides: every path and every shape is typed, so none is longer than L and TB is never met; (b) makes the
state `⊥` only where no execution reaches the junction; what (a) leaves out names no location that an execution reaches through that
operand, or the method is rejected; no method that `main` (or M6-T1e's checker) accepts is refused, and a rejected method's reasons move
only as the note's 3.6 says; the statement at an untyped junction keeps `main`'s reports, facts and typed reads and writes; the text gives
one reading; and section 7's patch rule can be kept with every patch's outcome unchanged.

**How.** Lane S1 (`nproc` 4); the 1-minute load was 1.7 to 14 (other lanes busy). Everything is in `build/rv-t4bf1/` (`proto2/`, `r2/`),
not committed; the shapes are given here.
- `proto2/graft2.py`: round 1's graft amended to round 2 (the junction's statement judged as its rows say, the write at a typed slot kept,
  facts kept, (b)'s scope, (a) for every operand, L over outlines). `proto2/graft4.py` + `build3.sh` (`tj3.jar`): the same behaviour
  **placed by section 7's rule** over `main`'s `MethodAnalysis.java` and `State.java` (BOT-safe `with`, `mapAll`, `assigned`), with a
  census that writes to stderr and has no `catch`. `r2/tq7/protect2.py` computes the rule by locating each hunk as `git apply` does
  (O10), `place_check.py` checks it: 0 of the 41 removed lines changed, no line added inside any of the 48 runs, all 75 review plant
  texts in `frontend/own` counted as on `main`. Both prototypes are `-Xlint:all -Werror` clean and give equal answers on TQ2, TQ11,
  TQ15 and `review/M6-T4b`. New switches: `TJ_PLANT=noscope`, `TJ_PLANT=mbot` (M6-T1e), `TJ0REF=1` (F4's repair, below).
- `r2/t1e/graft1e2.py`: round 2 at M6-T1e's sites (section 10): `call`'s `M` arguments ((a): no effect when untyped; (b) at `Ref` only),
  `State.read`'s held slot (formed by TJ1), `move`'s rewrite of held slots (an untyped rewritten slot is held no more), `maybeMove` (its
  slot only), TB over bindings and held slots; built with an unmodified M6-T1e control (`cls0`).
- Scratch roots (`mkroot3.sh`: `r4root`, `r5root`), drivers `drv/Res.java` (per-statement facts), `drv/Gold.java`, `drv/Cmp8.java`,
  `r2/cmp8r2.py` (adds the reasons comparison); documents `r2/p15.py` (TQ15), `r2/p16.py` (TQ14, TQ16, F4), `r2/gen8b.py` (TQ8's new
  batch), `r2/gen13.py` (TQ13), and round 1's `p1.py`, `p2.py`, `gen8.py`, `../t4bf1-r2/p3.py`.

### Finding

**F4. TJ0 takes a step's classes from every class of the path, an open class included, so on a valid written document the text's
checker makes a typed path longer than L. TB's limit then refuses the whole document, a method that `main` accepts included.**

- **The text.** TJ0 (section 4's paragraph and the note's 3.1): "a step `.f` gives the types of the fields named `f` that those classes
  declare", and a path is typed "when each of its steps is a step of a class of the path before it that is a reference type". The first
  form's one multi-class root is "the result of a call that returns a node". A node whose variant has an open field is itself open
  (3.1), but a method whose locals are types is still path-analysed when such a call's result flows into a local of a variant type (a
  reported class flow). Its root's classes then mix a reference variant with an open one, and the open one's fields bring classes whose
  levels nothing counts. The note's 3.5 says "A class of `p ++ s` is a field or element type of a class `c` of `p`, and its levels are at
  most levels(`c`) − 1" and "Along a typed path every class is a reference type": neither holds when `c` is open (levels 0).
- **The document** (`r2/p16.py`, `openvar`; valid, written). Records: `r.S` abstract, sealed, permitted `r.V1`, `r.V3`; `r.V1 {W g}`;
  `r.V3 {D g}` (open: `D` is); `r.W {W2 g}`; `r.W2 {}`; `r.D {R g; D self}` (open: a cycle); `r.R {R1 g}`; `r.R1 {R2 g}`; `r.R2 {int g}`.
  `mkS()Lr/S;` returns null.
  ```
  t() { V1 y = mkS();      // line 1: class flow, UNSUPPORTED_TYPE:Lr/V1;
        W y1 = y.g;  R y2 = y1.g;   // line 3: class flow W2 into R, UNSUPPORTED_TYPE:Lr/R;
        R1 y3 = y2.g;  R2 y4 = y3.g;  return 0; }
  ```
  The classes are `A(0)`: {V1, V3}; `A(0).g`: {W, D}; `A(0).g.g`: {W2, R}; `A(0).g.g.g`: {R1}; `A(0).g.g.g.g`: {R2}. Every junction is
  typed (V1, W, R, R1 are classes of their paths) and every step is a step of a reference class. L = 3 (`R`'s levels; `V1` 2, `W` 1, the
  open `S` and `V3` 0). `y4`'s path has 4 steps.
- **Measured** (the placed prototype; `bin/achates check`):

  | Document | `main` | Round 2 as written | Round 2 with `TJ0REF=1` |
  |---|---|---|---|
  | `openvar` | REJECTED `UNSUPPORTED_TYPE:Lr/V1;@1`, `UNSUPPORTED_TYPE:Lr/R;@3` | **no manifest**: "the path `A(0).g.g.g.g` of `y4` has 4 steps, more than L = 3" | as `main` |
  | `openvarOk` (the same and `ok(I)I { return x; }`) | `ok` ACCEPTED, the other two as above | **no manifest** for the document | as `main` |
  | `openvarB` (one read shorter) | as `openvar` | as `main` | as `main` |

  With TB off the round-2 checker ends with `main`'s manifest: the paths are bounded, by the number of a root's classes times their
  levels, but not by L. So TB's paragraph ("The rules of sections 3 to 5 never make one"), 3.5's induction, decision "M6-T4b-f1-r1"
  item 8 ("TB is never met on a valid document") and the coverage claim (3.6, section 5: "refuses nothing that `main` accepts") are false
  on this document. It is written only: lifted code reaches a local of a variant type from an open node's result only through a
  `checkcast` from a local of the open node's type, and that local makes the method one of the class-flow pass.
- **What would close it** (measured, the architect's choice). Take a step's classes from the classes of the prefix that are reference
  types: "a step `.f` gives the types of the fields named `f` that those of its classes that are reference types declare" (and so for
  `[e]`). Then a typed path's classes are reference types or a scalar at its end, as 3.5 says, and its length is bounded by a reference
  class of its root, which a local of the junction's class makes L count. With `TJ0REF=1` the three documents give `main`'s manifests, and
  TQ2, TQ11, `review/M6-T4b` and TQ8's 1,000 documents of `gen8.py` and `gen8b.py` give the same answers as without it. The levels of an
  open node ("0 for a class that is not a type of section 3" or "the most of its variants'") then decide nothing either way.

### What the probes measured (the note's section 8)

- **TQ2** (the placed prototype): the nine documents end in about 0.5 s each, with section 5's manifests exactly. `siblingloop` ACCEPTED
  `reads []`; `siblingloop2` REJECTED `AMBIGUOUS_PATH`; `siblingrec` ACCEPTED `reads [p]`; `sibling` ACCEPTED `reads []`; `flowline3`
  REJECTED at lines 2 and 3; `flowloop` REJECTED `AMBIGUOUS_PATH`, `UNSUPPORTED_TYPE:Lt/C;`; `flowrec` REJECTED; `openflow` REJECTED
  `UNSUPPORTED_TYPE:Lt/C;` at 1 and 3, `AMBIGUOUS_PATH` at 3 and with no line; `openline` the same at 1 to 4 with `AMBIGUOUS_PATH` at 3, 4
  and with no line.
- **TQ4, `review/M6-T4b`**: 9 judge lines move (round 1: 20), each a dead arm's: `b05` `t` and `c01` `dead` (`writes [a]` to `[]`),
  `f01`'s `deadK`, `deadR`, `deadEl`, `deadWb` and `f02`'s `deadSame` (`reads`/`writes [a]` to `[]`), `h01`'s `pAfter` and `pOwn` (`reads
  [h]` to `[]`, `writes [h]` kept). `g01`'s three are as on `main` (F1). Check 5: every `lean` and `lake build` passes; 4 model runs differ
  in `post` only (`deadK`, `deadEl`, `deadWb`, `deadSame`), every returned value as recorded (O3). Check 4 unchanged (65 documents).
- **TQ5**: `frontend/own` 428 of 428 (the placed prototype; round 1's one failure was my census's `catch`); `frontend/emit` 128 of 130,
  the two `ClosedTreesTest` dead-arm runs (`tagsConversions…`, `deadSiblingFieldPaths…`'s `deadparamOnly`), `post` only (round 1: 3).
- **TQ6**: the 104 sets with a `run.sh`, alone, from the placed root (1,612 s of wall): 96 ok. Red: `M2-T6a`, `M3-T13a`, `M5-t0warm` (red
  in any scratch root, as round 1's control); `M3-T18`, `M4-F4`, `M5-F3a` (only the 7 context-only patches of TQ7, which step 2b
  refreshes); `M4-T2b` (`b19_class_flow_of_an_argument` `W=[P0.x]` to `W=[]`, which section 6 names); `M6-T4b` (TQ4). `M4-T1d` now
  passes (the move fact is kept, as section 6 expects), and `M5-F3b` and `M5-F3b-f3` pass (round 1's reds were my placement and census).
- **TQ7, the patches** (`r2/tq7/tq7r2.sh`): the 43 (`own` 37, `ir` 6) against the placed prototype: 36 apply as they are, 7 fail on
  context only (`own-off-alias-return-fresh-moved`, `-params-borrowed`, `own-off-alias-store-fresh-allocations`, `-params-borrowed`,
  `own-summary-drop-callee-writes`, `-receiver-writes`, `own-summary-writes-move-readonly`), none whose `-` lines TJ changed. Each applied
  (as is, or `-C0`), compiled and run over the 1,922 IR goldens: 42 of 43 give per-document manifest and resolution digests equal to the
  patched `main`. The 43rd, `own-statics-store-into-owned-tree-allowed`, gives equal manifests and different resolutions on 3 goldens (O9).
- **TQ8, random documents**: round 1's 800 (`gen8.py`) and 300 new (`gen8b.py`: 200 with roots of open classes from calls and `new`s in
  lines, loops, recursion through an argument and moves into an owned slot, and interface parameters; 100 more with an open node's call
  result). All 1,100 end (about 3 s per 400), TB is never met (TB off gives the same answers), the census finds no untyped path, and no
  path or shape is longer than L or than its root's levels. Untyped junctions judged: round 1's batches TJ1 1,469 reads and 66 stores, TJ2
  104, TJ3 1,568; the new batch also 275 reads, 366 moves and 404 arguments outside (b)'s scope. Against `main` on the documents it ends
  (cut at 2 to 3 s: 135 of round 1's, 42 of the 200): 3,680 methods accepted by both, **none refused**; reads and writes a subset (42
  fewer, each a dead arm); 21 REJECTED to ACCEPTED (dead arms, O5). On methods both reject the prototype adds `AMBIGUOUS_PATH` 26 times,
  all at open-root moves (3.6's second way), and `UNKNOWN_EXTERNAL` 12 times (O8).
- **TQ9, the JVM** (Temurin 21.0.12.1, 200,000 inputs each): the dead counters of round 1's forms stay 0 and `siblingloop2` runs one pass
  each time. `asq`'s javac form (`W2 v = s instanceof W2 w ? w : null; rec(v); p.n = 5;`): `rec` is called 200,000 times, every time with
  null, and `p.n` is written every time. `iface`: `take(k)` is reached 200,000 times. kotlinc 2.4.20's `val v = s as? W2` compiles to
  `instanceof; ifeq; checkcast; goto; aconst_null`, then `invokestatic rec`, then `putfield W1.n`: `asq`'s shape.
- **TQ10, plants**: `tj1off` (TJ1's guard removed): `siblingloop`, `siblingloop2`, `flowline3`, `flowloop` and `openflow` end at TB's limit
  ("the path `P(0).x.x.x` of `s` has 3 steps, more than L = 2"). `tj3off` (the argument's and the effect's guards removed): `siblingrec`
  and `flowrec` end at TB's limit on a shape (`P0.x.x.x`, `P0.g.g.g`); with only the argument's guard removed they end with their
  manifests, since (a) still drops each untyped effect. `tj2off`: none of these documents has a move route. TB off with TJ: all nine end
  with section 5's manifests. `noscope`: `iface` loses `ALIAS_STORE@2` on a call that every execution reaches (TQ9), and `openflow` and
  `openline` lose their `AMBIGUOUS_PATH`. `mbot` (M6-T1e): `asq` loses `writes [p]`, which TQ9 shows the JVM makes. The planted cyclic class
  (`tq10/Plant10d.java`): TB ends the walk at 2 steps, L = 1, in 65 ms. `own-statics-read-anchored-as-allocation` (roots with no type): no
  exception (TQ7).
- **TQ11, round 1's documents**: `g01`'s `dmv`, `dmvNew`, `dmvM` ACCEPTED `writes [h]` (= `main`); `rule2`'s two constructors REJECTED
  `NULLABLE_FIELD@3` (`main`: 3, 5, 6); `vwrite` ACCEPTED, `reads []`, `writes []` (`main`: `IllegalStateException`); `iface` as on `main`;
  `deadalias` ACCEPTED (`main`: `ALIAS_STORE@4`); `deadjoin` ACCEPTED `reads [q]` (`main`: `AMBIGUOUS_PATH`). Section 5's table.
- **TQ12, F3 on M6-T1e** (`4a6149ad`): `nrec`: M6-T1e is still running at 20 s; round 2 ACCEPTED `reads [p]`, TB on or off. `asq`'s `f`
  ACCEPTED `writes [p]`, and `fw` (the same with a callee that writes through `q`) `writes [p]`. With `mbot` both give `writes []`.
- **TQ13, random documents on M6-T1e** (`r2/gen13.py`, 300, every method kotlinc: nullable consumers, `as?` joins with null, `as?` in loops
  that walk a field on the non-null arm, recursion through an `M` argument, `M` moves of a fresh object into a nullable field): all 300 end
  under round 2, TB is never met (TB off: the same answers), no untyped path, and 788 untyped `M` arguments are judged with no `⊥`. M6-T1e
  itself ends 43 (2 s each), times out on 253, and fails on 4 with O1's `IllegalStateException`, reached through an untyped `M` argument's
  composed write into a value-class parameter; round 2 gives those four a manifest. On the 43: 1,272 methods accepted by both, none
  refused; 62 with fewer reads or writes, each an `as?` whose join is null on every execution (the narrowed variant is not `p`'s) or a
  dead arm; 5 REJECTED to ACCEPTED; 3 `UNKNOWN_EXTERNAL` added (O8).
- **TQ14, open roots and interface places**: `openflow` and `openline` as in TQ2; `openrec` (a recursion through an argument from an open
  root) REJECTED `UNSUPPORTED_TYPE:Lt/C;@2`, as on `main`; `openmove2` (an open root's `new` moved into an owned slot): `main`'s two
  `UNSUPPORTED_TYPE` reasons and `AMBIGUOUS_PATH` with no line, at 4 and at 5 (the rewrite left out, the state goes on: no `⊥`); `iface`
  in TQ11. The new TQ8 batch has 366 such moves.
- **TQ15, the statement at an untyped junction** (`r2/p15.py`, 13 rows, each in two forms: A, the junction and then a tail that writes
  `h2` and reports `NULLABLE_FIELD@99`; B, the tail replaced by `z := null; check.nonnull z`, a certain `⊥` on `main`): the prototype on A
  gives `main`'s B at the junction's statement, less only `p`'s reads and writes at the untyped path, and nothing of the tail. The rows: a
  scalar read; a reference read with its class flow (`UNSUPPORTED_TYPE:Lr/H;@1`); a scalar store; `const null` and a `Null` local
  (`NULLABLE_FIELD@1`); a copy (its fact); a move (its fact); a borrowed value (`ALIAS_STORE@1`); a call with an untyped argument beside a
  typed one (`writes [h]` kept), beside an `S(F)` one (`STATIC_ARRAY_WRITE@1`; `ALIAS_ARGS@1` for a callee that reads a static array),
  and through rule 3 (b) (`ALIAS_ARGS@1`); a constructor's read through a class-flowed `this` (rule 1 `NULLABLE_FIELD@1`). Uses,
  allocations, moves and copies at the junction are `main`'s.
- **TQ16, O7**: the deep `new` in an outline's body (`outnew`) and the call there (`outcall`): TB not met (O11).
- **TQ3 stands**, and I ran it once on the placed prototype: 1,922 IR goldens byte for byte, digests equal to `main`'s, and the census
  of round 1 exactly (186,366 paths, no untyped junction, no untyped path).

### Round 1's findings and observations

- **F1 closed.** One rule: the write at a typed slot is made, the rewrite left out, `⊥` after (section 4's write rule and paragraph say the
  same). `g01` keeps `writes [h]`; 9 set lines move, not 20; 2 emit tests, not 3.
- **F2 closed.** Every report of the rows, no list. `rule2` gives `NULLABLE_FIELD@3`, and TQ15's 13 rows keep `main`'s reports and facts.
- **F3 closed.** (a) covers `M`, (b) never applies to it. `nrec` ends on M6-T1e's checker, `asq` keeps `writes [p]`, and the `mbot` plant
  shows that the first form I suggested in round 1 is unsound, as the note's section 9 says. I withdraw that suggestion.
- **O1** closed by construction (TQ11), also on M6-T1e (TQ13's four). **O2**: (b)'s scope holds (`iface`, `noscope`). **O3**: as the note
  says. **O4**: the rule can be kept (TQ7, O10). **O5**: as recorded. **O6**: `h01`'s `vDead` keeps `writes [h]`. **O7**: in the prototype
  (O11).

### What I tried that did not break it

- **(b) reached by an execution**, route by route: an `M` operand (never `⊥`; TQ9, TQ12, TQ13); an interface-typed place and an open
  root (outside the scope; TQ10 `noscope`, TQ14); a node-typed parameter (the class-flow pass only in the first form, `OwnChecker.run`); a
  leaf class outside `closed_world` (a class between it and the leaf has no record, the place's class has one); a call's result (the
  callee's `ret`, which the verifier enforces); a constructor's receiver (`P(0)` is the place's class); a value copied (no junction, and
  the field's declared type types the slot); a field named alike in two classes (classes are compared, not names); a multi-class root
  (its classes over-approximate, so (b) fires only when no class matches). TQ9's dead counters and TQ8's and TQ13's 3,680 + 1,272 methods
  accepted by both agree.
- **A path that (a) leaves out naming a reached location**: at a typed junction, only steps no class of the object has; at an untyped
  `M`, only the null execution; outside the scope or at an unusable binding, the method is rejected (TQ8's open-root methods all are).
- **A method accepted by `main` or M6-T1e and refused**: none but F4's (TQ3, TQ8, TQ13, every set).
- **A non-monotone step**: a larger operand leaves out more and never reaches `⊥` where a smaller did not; every TQ8 and TQ13 document
  ends and no loop head fails to settle.
- **Two readings of one document** among the write rule, section 4's paragraph, 5.1's rule 4 and 3.3: none beyond O12.
- **JDK rows**: every admitted row's parameters are arrays or scalars (`JdkModels`), `arraycopy`'s typed by its source (V-JDK-1).

### Observations

- **O8. A third way the reasons of a rejected method move.** When a dead tail held all of a method's own reasons, the method enters S, and
  section 8 then reports `UNKNOWN_EXTERNAL` for each callee outside S* (`gen8.py`'s `g1024`: `m0` goes from `UNSUPPORTED_TYPE:Lr/V1;` to
  `UNKNOWN_EXTERNAL:r.Use#m1(…)`; 12 times in TQ8, 3 in TQ13). The verdict stays REJECTED and section 8 decides it, but the note's 3.6
  ("in two ways") and section 0 should name it, so that step 3's re-pins read such lines as given. 3.6's "The verdict does not change"
  is also false of O5's REJECTED-to-ACCEPTED methods (21 in TQ8).
- **O9. One planted patch's resolutions move with my placement.** `own-statics-store-into-owned-tree-allowed` lets a static row
  `S(F)[i]` be "moved", outside TJ2's premise ("`t` bound to `Ref((A(s)))`"). My TJ2, in `move()`, compares the root's class (`[[I`) with
  the slot's (`[I`) and ends the state, so later statements lose their facts on `OwnStaticRowStored` (javac, ECJ, kotlinc). The manifests
  are equal and `--check-patches` counts the same changed parts (its unit is the fixture). Typing TJ2 by the moved value's own path, the
  same as `A(s)` on every unplanted move, keeps the digests equal. It is the builder's choice, but step 4's "changes the parts it changed"
  will not see it.
- **O10. The patch rule must locate each hunk as `git apply` does.** The headers are stale by up to 120 lines (`own-off-alias-args-write-
  read`: `@@ -519` lands at 639); my first computation from the headers named the wrong lines, and that placement changed a removed line
  (`move`'s `return new Binding(…)`), so two patches failed even with `-C0`. The note's list at `fbc3c8e6` is an illustration: it omits
  removed lines that TJ is likely to touch, among them `move`'s `write(q, line)` (a hunk inserts right after it), its `Binding killed`
  line and `call`'s effect lines (594 to 597), and two of its items are plant texts, not removed lines (`storeField`'s null-value
  `return st`, rule 2's condition). Step 2 computes them at its base, as the note says.
- **O11. L's `new` and call-result types never bind.** A path with a step from `A(s)` needs a junction whose place is a class of `A(s)`, so
  a local of that class, which L counts. O7's words are harmless; TQ16 met nothing.
- **O12. The note's 3.3 says that an untyped move "makes the state after it `⊥` (F1)" without (b)'s scope.** Section 4's text keeps the scope
  (an open root's move goes on: `openmove2`), so the builder has one reading; the note should match it.

### For the architect (rule 1 (e))

One finding, F4, and it is TJ0's wording: a step's classes must come from the prefix's reference classes, so that a typed path's classes
are reference types as 3.5 assumes. The measured repair moves nothing else (TQ2, TQ4, TQ8, TQ11). F1 to F3 and O1 to O7 are answered.
Round 3 can rerun `openvar`, `openvarOk` and `openvarB`, TQ8 with `gen8b.py`, and TQ13. O8 to O12 can go in the same round.

## Step 0, round 3 (reviewer, 2026-10-20): the second redesign, approved

**Under review.** The architect's second redesign after round 2 (the note revised in place at `7c1fa344`; its sections 0, 2.6 and 12 map
F4 and O8 to O12; decision "M6-T4b-f1-r2", committed; the plan's section "M6-T4b-f1 · designed"), rule 1: the design, not an implementation.
Read with `docs/ownership.md` sections 1 to 5.1, 8, 9 and 12, `docs/ir-spec.md` 2.6.1, V-FIELD-1, V-ASG-1, V-STORE-1, V-CALL-1 and L36,
`frontend/own` and `frontend/ir`'s `ClassTrees` on `main`, `mutation/patches/`, and branch M6-T1e's `MethodAnalysis` and `State` from
`git archive M6-T1e` (`4a6149ad`, unchanged), read only. `main` is at `afb69cb3`, with no change under `frontend/own`, `frontend/ir`,
`mutation/patches` or `tests/fixtures/review/M6-T4b` and none to `docs/ownership.md` since `fbc3c8e6`.

**The property.** Under round 3's two sentences, a step that reads only the classes before it that are reference types and a node's levels as
its variants' whether or not it is a type, the text's checker ends on every valid document, lifted or written, with the manifest that the
text alone decides. Every path and every shape is typed, so none is longer than L and TB is never met. (b) makes the state `⊥` only where no
execution reaches the junction. No method that `main` (or M6-T1e's checker) accepts is refused. A rejected method's reasons move only in the
note's 3.6's three ways, and a verdict only from REJECTED to ACCEPTED through a dead tail. TJ2 read at the moved value's path keeps every
patch's outcome, and section 7's patch rule locates each hunk where `git apply` applies it.

**How.** Lane S2 (`nproc` 4); the 1-minute load was 2 to 12. Everything is in `build/rv-t4bf1/`, not committed, and the shapes are given here.
- `proto3/amend5.py` turns round 2's placed graft into `proto3/graft5.py` and `helpers5.java.txt`, amended in the three places that the note's
  section 8 names, each with a plant switch: TJ0's step reads only the reference types (`TJ_PLANT=tj0all` is round 2's step); `levels` reads
  a node before openness (`openzero` is round 2's 0); TJ2 reads the moved value's path (`tj2root` is round 2's root). There are two more
  plants for TQ19: `Lnocall` (L without the call results' types) and `Lnonew` (L without the `new`s).
  - The value's path is recorded in `storeField` between `main`'s lines 1001 and 1002, and through the 4-argument `use` (line 295) for
    `storeElem`'s value. Both are outside every hunk.
  - `build5.sh` makes `tj5.jar`, `-Xlint:all -Werror` clean, and `mkroot5.sh` makes the root `r6root`.
  - The placement checks as round 2's did: 0 removed lines changed, no line inside any of the 48 runs, and 75 plant texts counted as on `main`.
- `r3/t1e/graft1e3.py` + `build1e3.sh` (`cls3`): the same three amendments in M6-T1e's checker.
- Documents:
  - `r3/p18.py`: hand documents;
  - `r3/gen18.py`: TQ18's generator;
  - round 2's `p16.py` and the architect's `build/t4bf1-r3/p17.py` for TQ17.
- Drivers:
  - `r3/run8r3.sh`, `r3/vdiff.py` (verdicts and reasons per method), `r3/drv/ValAll.java` (`IrValidator.validate` over a list, with a
    negative control);
  - `r3/tq7r3.sh` (TQ7/TQ20), `r3/protect3.py` (the patch rule, hunks read by their header counts), `r3/tq5r6.sh`, and round 1's `chk.sh`
    and `sweep.sh`.

### No finding

F4 is closed, and so are O8 to O12. Every probe of the note's section 8 gives what the note says it should, and the attacks below found no
valid document on which round 3 makes a path or shape longer than L, takes `⊥` where an execution reaches the junction, refuses what `main` or
M6-T1e accepts, or moves a reason outside 3.6.

### What the probes measured (the note's section 8)

- **TQ17** (`r6root`, `bin/achates check`). `openvar`, `openvarOk`, `openvarB`, `openvar2`, `openvar2ok` and `refvar2` each give `main`'s
  manifest exactly, with TB on and with TB off. `openvarOk`'s and `openvar2ok`'s `ok` are ACCEPTED.
- **TQ19, plants.**
  - `tj0all`: `openvar` and `openvarOk` give no manifest ("the path `A(0).g.g.g.g` of `y4` has 4 steps, more than L = 3"), and
    `openvarB` does not meet TB.
  - `openzero`: `openvar2` and `openvar2ok` give no manifest ("`A(0).g.g.g` of `y3` has 3 steps, more than L = 2"), and `refvar2` does
    not meet TB.
  - `Lnocall`: `openvar2`, `openvar2ok` and `refvar2` give no manifest.
  - `Lnonew`: nothing moves on TQ17, on TQ8's 1,100 documents, on TQ18's 2,400 or on the hand documents (O11's first-form claim).
- **TQ2 and TQ11 again**: the nine documents and round 1's six give round 2's answers with F4's repair, line for line, which are section 5's
  manifests (`g01` `writes [h]`, `rule2` `NULLABLE_FIELD@3`, `vwrite` ACCEPTED, `iface` as on `main`).
- **TQ8 again**:
  - Round 1's 800 documents and round 2's 300 all end (3 to 4 s for each 400).
  - The census finds no path or shape longer than L or than its root's levels (both maxima are 0), and no untyped path.
  - Every answer equals round 2's with F4's repair, and the open-node batch equals round 2 as written.
  - None of the four plants moves anything here: these batches hold no `openvar2`-shaped root.
- **TQ18, multi-class roots** (`gen18.py`, 2,400 documents in 8 batches of 300, all valid by `ValAll`). Each document has a node `r.S` of
  2 to 4 variants, maybe with a nested node `r.T` below it, and open in half of them (a variant with a float beside a reference-typed `g`).
  Its variants and chain classes declare fields named `g` and `h`. Its methods start from `mkS()`'s result, narrowed from a node local or
  carried by a class flow into a variant local, or from a variant parameter. They then walk, in lines, in loops, through a recursion by an
  argument, after a move into a holder's slot, through a callee and after a join. Their locals take the field's type, or, by a class flow,
  another class of the path's next step under TJ0, so typed paths wander between the variants' chains. Two batches build separate
  same-named chains of different depths, and choose the shallowest class that still has a field, which is `openvar2`'s pattern, randomised.
  - Every document ends. TB is never met, TB off gives the same answers, and the census maxima are 0.
  - The plants show that the batches reach round 3's two sentences:
    - `openzero` meets TB on 12 documents and `Lnocall` on 29, while round 3 meets it on none;
    - `tj0all` meets TB on none, but changes 42 documents' reasons. Against round 3 it adds 150 `AMBIGUOUS_PATH` and 8 `UNSUPPORTED_TYPE`
      at open roots, and drops none, with no verdict moved.
  - Against `main` (4 batches, cut at 2 s): `main` ends 730 of 1,200 documents.
    - 6,592 methods are accepted by both, with the same `reads` and `writes`; none is refused, and no verdict moves.
    - Round 3 drops 62 `UNSUPPORTED_TYPE` and 49 `AMBIGUOUS_PATH` reasons, each after a junction that ends the state: 3.6's first way.
    - It adds `AMBIGUOUS_PATH` twice, in one method (`g21088`'s `m3join`). That root is `mkS()`'s result, with an open variant (a float),
      carried into a `K0_2` local, so the junction is outside (b)'s scope, and the stale binding's later use is reported: 3.6's third way.
- **Hand documents** (`p18.py`; round 3 with TB on and off, `main`, the plants):
  - `openvar3`, `openvar3ok`: an open variant (a float) with a reference-typed `g` deeper than the reference variant's chain. They give
    `main`'s manifests; `tj0all` refuses both (O15).
  - `nestvar`, `nestvarok`, `nestvar2`: a nested node `T` below an open `S`, with `mkT()`'s and `mkS()`'s results. They give `main`'s
    manifests; `openzero` and `Lnocall` refuse all three.
  - `nestref`: the same trees with no open variant. It gives `main`'s manifest; `Lnocall` refuses it.
  - `loopalt` and `recalt`: `main` is still running at 25 s on each (O13). Under round 3 both end with TB on and off, `ok` ACCEPTED:
    - `loopalt`: REJECTED `AMBIGUOUS_PATH`, `UNSUPPORTED_TYPE:Lr/V1;@1`, `AMBIGUOUS_PATH@3`, `UNSUPPORTED_TYPE:Lr/X;@3`;
    - `recalt`: `ra` REJECTED `UNSUPPORTED_TYPE:Lr/V1;@1`, and `rec` REJECTED `UNSUPPORTED_TYPE:Lr/X;@1`.
- **TQ13 again, and TQ12** (M6-T1e with round 3, `cls3`).
  - All 300 of `gen13.py`'s documents end. TB is never met, TB off gives the same answers, and the census maxima are 0.
  - 788 untyped `M` arguments are judged with no `⊥`, and every answer equals round 2's.
  - Against M6-T1e: 1,272 methods are accepted by both and none is refused, as round 2 measured. 62 have fewer `reads` or `writes` (each
    an `as?` join that is null on every execution, or a dead arm), 5 go from REJECTED to ACCEPTED, and 3 gain `UNKNOWN_EXTERNAL` (O8).
  - `nrec`: ACCEPTED `reads [p]`, where M6-T1e is still running. `asq`'s `f` and `fw` keep `writes [p]`, and `mbot` drops them.
- **TQ20, O9.**
  - `own-statics-store-into-owned-tree-allowed` applies to round 3's placement as it is. Its per-document manifest and resolution digests
    on the 1,922 IR goldens equal the patched `main`'s (0 differ). With `tj2root`, 3 differ, as in round 2.
  - All 43 `own` and `ir` patches against round 3's placement:
    - 36 apply as they are, and 7 fail on context only, the same 7 as in round 2;
    - all 43 give digests equal to the patched `main`'s (round 2: 42).
    - The two pure insertions among the 7 (`own-off-alias-store-*`) land at their own sites under `-C0`. The missing context is my
      graft's renamed `return st.mapAll(` line, a context line that 2b refreshes.
- **TQ5 and TQ6** (not required; run because my placement differs from round 2's by two lines):
  - TQ5: `frontend/own` 428 of 428, and `frontend/emit` 128 of 130 (round 2's two `ClosedTreesTest` `post` expectations).
  - TQ6, only the sets that hold sealed trees (below): `M6-T4b` gives round 2's log line for line (`FAILED (6)`: TQ4's 9 lines), and
    `M6-T4a`, `M1-S1`, `M2-T1c`, `M3-R2` and `M5-T1b` are ok.
  - Why only those: a root of one open class never gets a step under either round. A junction there would need a place of that class, so
    a base local of an open type, and that method is in the class-flow pass. So round 3's sentences act only at an open node's call
    result, which only a written document with sealed records holds.

### Round 2's finding and observations

- **F4 closed.** On all six documents of F4 and of the architect's 2.6 the checker gives `main`'s manifests with TB on. Each sentence is needed:
  `tj0all` refuses `openvar`, `openvarOk` and `openvar3`, and `openzero` refuses `openvar2`, `openvar2ok`, `nestvar` and `nestvar2`. My
  reading of 3.5's induction:
  - Under the repaired TJ0 every class after a typed path's first step is a field type of a reference class of the prefix that declares
    the step's name.
  - So a typed path of n steps has, backward from its last step, a chain of reference classes back to one of its root's classes, and that
    class has at least n levels.
  - A node's levels are the most of its variants', so the root's type, which L counts, has at least n.
  - TQ17, TQ18 and the plants agree with it.
- **O8**: 3.6 names the three ways, and TQ8, TQ13 and TQ18 show only those: dead tails' reasons dropped, `UNKNOWN_EXTERNAL` once in S, and
  `AMBIGUOUS_PATH` at an open root's stale binding. A verdict moves only from REJECTED to ACCEPTED.
- **O9**: TJ2 is read at the moved value's path (TQ20).
- **O10**: the rule locates each hunk as `git apply` does (O14).
- **O11**: the call results bind through a node's variants (`Lnocall`), and the `new`s never do (`Lnonew`).
- **O12**: 3.3 gives (b)'s scope for the move, as section 4 does.

### What I tried that did not break it

- **A path longer than L.** Several kinds of root, all through TQ18's batches and the hand documents:
  - node results, open and closed, nested or not;
  - variants with same-named fields of chains of different depths;
  - an open variant with a reference-typed field;
  - class flows that follow either chain in lines, loops, recursion and after moves.

  None reaches L. One more angle: a sealed interface is not a node (2.6.1: a candidate record is `abstract`, without `ACC_INTERFACE`), and
  KS7 keeps a node out of every field, so no step's classes hold a node.
- **`⊥` where an execution reaches.** The repaired step reads fewer classes only at an open class among a root's classes.
  - In the judged pass, a lifted document has no such root: an open node's local or parameter puts the method in the class-flow pass,
    and a closed node's result has only reference variants.
  - So (b)'s soundness on lifted code is round 2's, which TQ9 measured on the JVM.
  - A leaf class outside `closed_world`, a value copied and an `M` operand are as in round 2: a leaf class is a reference type, a copy is
    no junction, and (b) never applies at an `M`.
- **A method that `main` or M6-T1e accepts and round 3 refuses**: none in 7,864 methods accepted by both (TQ18 and TQ13), or in TQ8's
  round-2 counts, which are unchanged.
- **The patch rule's "nearest to its header's line"**:
  - all 171 hunks of the 103 patches under `mutation/patches` have a unique preimage in `main`'s files, so the choice is never made;
  - my placement creates no second match of any `own` hunk's preimage, nor of its `-` lines alone.

### Observations

- **O13. Two more forms of the finding on `main`.**
  - `loopalt` is an open node's result carried by a class flow into a variant local, then `y := y.g` in a loop, with a class flow `Y` into
    `X`.
  - `recalt` is the same root read into an `X` local and passed to `rec(X q)`, which recurses on `q.g` through a class flow.
  - `main` is still running at 25 s on each, and round 3 ends both.
  - The builder could add one to section 7's module tests beside section 1's nine documents. Neither changes the design.
- **O14. The builder's hunk reader must read a hunk's body by its header's counts.**
  - Six `own` patches carry a truly empty line as a blank context line: `own-off-alias-return-fresh-moved`, `-params-borrowed`,
    `own-off-ambiguous-path-index-assign-stale`, `-slot-write-stale`, `own-statics-array-write-local-alias-missed` and
    `own-statics-read-anchored-as-allocation`. `git apply` reads such a line as blank context.
  - A reader that stops at it truncates the hunk. My round-2 `protect2.py` did that. On `MethodAnalysis.java` it lost nothing:
    `protect3.py`, which reads by the counts, gives the same 41 removed lines and 48 runs, so the note's citation stands.
  - The same truncation made `Binding.java`'s hunk look ambiguous (10 matches) until it was read by its counts.
- **O15. F4's route needs no open-class field.** In `openvar3` an open variant (open by its float) has a reference-typed `g` deeper than the
  reference variant's chain. Round 3's step covers it: it reads no open variant, whatever its fields are.
- **O16. 3.6's third way through an open node's result** (`g21088`). The root's type `S` is open, so "a root of an open class" covers a
  root whose classes include an open variant, and section 4's scope sentence agrees. I read it so; no change is needed.

### Next

Step 0 is approved (round 3). The steps are as the note's section 7 says, and the plan's section repeats them:
1. builder-trusted, after `main`'s merge;
2. the builder's 2b if needed;
3. the reviewer step on the review sets;
4. triage's `--check-patches`, the gate and the request;
5. the review at `ops/finish`, with the digests.

M6-T4c's activation waits for the merge.

## Reviewer step on the review sets (reviewer, 2026-10-20): not run, the builder's 2b first

On `c6c3002b` (lane S1). The plan orders the steps: step 1, then the builder's 2b when step 1 lists patches that fail on context, then
this step (`plan/M6-tasks.md`, "M6-T4b-f1 · designed", the steps, 1, 2b and 2).
- **Step 1 is committed**: `c6c3002b` (TJ0 to TJ4 and TB), `5e1fea49` (rule 5) and the merge of `main` `07f44a21`.
- **Its line says 2b comes first.** The line in `STATUS.md` reads "M6-T4b-f1 · trusted step done; the builder's 2b first", and
  `docs/notes/m6-t4b-f1-step1.md` lists eight `own` patches that fail on context only.
- **No 2b is on the branch.** No commit after step 1's touches `mutation/patches/`, and `git apply --check` gives the same eight:
  - on the branch, 95 of the 103 catalog patches apply; the eight that fail are `own-off-alias-return-fresh-moved`,
    `own-off-alias-return-params-borrowed`, `own-off-alias-store-fresh-allocations`, `own-off-alias-store-params-borrowed`,
    `own-statics-store-into-owned-tree-allowed`, `own-summary-drop-callee-writes`, `own-summary-drop-receiver-writes` and
    `own-summary-writes-move-readonly`;
  - on `main`'s tree (a scratch index), all 103 apply.

So this step did not run. No set was re-pinned or run, no fixture was filed, and nothing under `tests/fixtures/review/` changed. The status
line stays `status: step 0 approved (round 3)`.

**Next:** the builder's 2b (lane S), then this step.

## Reviewer step on the review sets (reviewer, 2026-10-20): done

On `ed4b62e1`, on lane S1 (cores 12 to 15; the plan names lane L, which is busy). This is the plan's step 2 ("M6-T4b-f1 · designed", the
steps, item 2), and the note's section 7, item 3.

**Checked first.**
- Step 1 is committed: `c6c3002b` (TJ0 to TJ4 and TB), after the merge of `main` (`07f44a21`) and rule 5 (`5e1fea49`).
- The builder's 2b is committed: `ed4b62e1` ("refresh typed-junction patch context"). It changes the eight patches that step 1 listed,
  besides its notes and `STATUS.md`, and nothing else.
- On the branch all 103 catalog patches pass `git apply --check`.
- Each of the eight keeps step 1's `-` and `+` lines (their sha256 equal at `c6c3002b` and at `ed4b62e1`) and its hunk count.
- Step 1 ran no review set (its note: "No gate, review-set run as a record"), so no set was red by step 1's run.

**The property.** A line of a review set may move only where `docs/ownership.md`, as amended by the note's section 4, gives the move.
That text is the typed junctions, the write rule's two sentences, and 5.1's rule 4. Every moved line is re-derived from that text, never
copied from the product. Nothing is loosened, and a line that moves for any other reason is a finding.

**The sets.** These are the note's TQ6 sets (section 6, and round 2's TQ6), run on the branch.
- `review/M6-T4b`: 9 judge lines moved. They are the 9 that section 6 names, each a dead arm's.
  - Moved: `b05` `t` and `c01` `dead` (`writes [a]` to `[]`). `f01`'s `deadK`, `deadR`, `deadEl` and `deadWb`, and `f02`'s `deadSame`
    (`reads`/`writes [a]` to `[]`). `h01`'s `pAfter` and `pOwn` (`reads [h]` to `[]`, `writes [h]` kept).
  - The readings are in the set's README, in a table under "Since M6-T4b-f1", and beside each document in `tools/docs4b.py`:
    - the first place of each arm is a `field(b, C, f)` at `P(0)` whose class `C` is not a class of `P(0)`. It forms no path and makes no
      read or write. The operand is `Ref` with reference types on both sides, so the state after it is `⊥`;
    - `f02` is typed by the class, never by the name that `r.A` also declares;
    - in `h01`, the store into `h.b` is typed at `P(0)`, so its write is made (F1, as on `main`). The move of a value of class `r.A`
      into a slot of class `r.B` is not typed: its rewrite is left out, and the state after it is `⊥`, so the reads after it are not made.
  - Five `post`s moved with them, and every returned value is as before. They are check 5's `deadK`, `deadEl`, `deadWb` and
    `deadSame`, and check 3's `dead` (`post` `[]`). `docs/value-format.md` says `post` "holds the updated arrays and objects of the
    written parameters", and `[]` when none is written (O3).
  - Section 6 counts 4. Check 3's `dead` is a fifth for the same reason, which round 2 did not see: check 3 runs only when checks 1
    and 2 pass, and round 2's run failed check 2.
  - What did not move: `g01`'s three, `h01`'s other methods, `deadH` (it reads `h` at `s := h.a` before its dead arm) and `whenCall`
    (a call's result). `vDead` and `vLive` store a value, which is a copy and no junction.
  - `expected/judge.txt` was re-pinned with `PIN=1`. `expected/findings.txt` and `expected/emit-findings.txt` are unchanged (the two
    `M6-T1e` lines still disagree, and no emitter line is recorded).
- **O1's `vwrite` was added** as part I, one model document `i01-vwrite` (tree `v.S {v.V0` owned, `v.V1` a value class`}`).
  - `vwrite` is O1's javac form, `S s = p; if (s instanceof V0 v) v.n = 1; return 0;` for `p : V1`. Beside it are the same dead arm's
    read (`vread`) and its call of a writer (`vcall` → `setN`), and the live controls `vlive` (V0's parameter written through the
    narrowing) and `vliveV1` (V1's field read).
  - The expectations come from the text: `v.V1` is a reference type (section 3: "an owned type or a value class"), so each dead
    junction at `P(0)` is in (b)'s scope. So `vwrite`, `vread` and `vcall` are ACCEPTED with no reads or writes and list `closed_world`.
    `setN` is `writes [x]`, `vlive` `writes [p]`, and `vliveV1` `reads [p]`. Check 5 builds and runs it: `ok` 0 for the three dead
    methods, `post` `[{"n":7}]` for `vlive`, and 5 for `vliveV1`.
  - First drafted as two documents, then folded into one so that check 5 builds one package (each costs about 3.4 CPU s).
- `review/M4-T2b`: one pinned line moved, `b19_class_flow_of_an_argument`'s `p.G#cellAsBox(Lp/Cell;)V`.
  - Its shape `W=[P0.x]` became `W=[]`. Its verdict, reason (`UNSUPPORTED_TYPE:Lp/Box;@571`) and `R=[]` are as before.
  - The reading: the `Ref(P(0))` argument, whose class is `p.Cell` only, for the parameter `b : p.Box` is not typed. So takeBox's
    effect `P0.x` is left out (5.1, rule 4: "an argument that is not typed at its parameter has none"), and the state after it is `⊥`
    (both classes owned).
  - Re-pinned by `judge2b.py --update`, and listed in its README under "Since M6-T4b-f1".
- `review/M4-T1d` passes unchanged, as section 6 expects ("keeps its move fact now").
- `review/M3-T18`, `M4-F4` and `M5-F3a` pass unchanged after 2b (round 2's reds were the context-only patches).
- Round 3's subset with sealed trees passes unchanged: `M6-T4a`, `M1-S1`, `M2-T1c`, `M3-R2` and `M5-T1b`.

No line moved for a reason that section 4 does not give: **no finding**.

**Power of the re-pins.**
- `main`'s `frontend/own` (`git archive main`, compiled into an own jar of a scratch root `build/rv-t4bf1-s2/mainroot`) in place of
  the branch's: the set is red.
  - `i01-vwrite` ends the driver with `IllegalStateException: v.Use#vcall(Lv/V1;)I: the parameter p of a value class is written`;
    `vwrite` alone ends it the same way.
  - Without part I, the judge fails each of the 9 moved lines (17 failures: the 9, and part I's 8 expectations missing).
- `review/M4-T2b --deep`: all 24 plants are still seen, `argFlowOff` among them (1 expectation fails, and the pin differs). The run took
  239 s of wall and 264 CPU s.

**Runs** (`ACHATES_NO_REBUILD=1`, `JAVA_OPTS` as the gate's `short_jvm`, each set's `run.sh` from the worktree, one after another;
`build/rv-t4bf1/sweep.sh`).
- The sets touched, alone:
  - `M6-T4b`: all ok, 39.5 s wall and 59.9 CPU s at load 1.3 (two part I documents), then 36.9 s and 56.2 CPU s in the sweep (one);
  - `M4-T2b`: all ok, 33.6 s and 39.1 CPU s at load 1.3.
- Every gate set's `run.sh` once alone: the 106 sets with a `run.sh`, in five chunks.
  - All 106 are ok: exit 0, and each last line is the set's pass line.
  - 1,580.5 s of wall and 2,118.6 CPU s, at a 1-minute load of 0.8 to 12.9 (other lanes).
  - `C1-S4-f1`, `M3-T4b` and `M5-mutdeep-f2` have no `run.sh`.
  - The gate runs its `cli loaded` sets through `reads_loaded_gate`; this sweep ran each `run.sh` plainly.
- The CPU above is the shell's count (user and sys of `run.sh` and its children). On the sets compared (`M6-T4b`, `M3-T13a`, `M5-T2c`,
  `M5-T1-f1`, `M2-T3b`, `M3-T4a`, `M6-T4a`) it is 1.6 to 1.9 times the gate's `cpu` column on lane T. `M6-T4b` read 30.5 and 32.6
  there before part I. So `M6-T4b`'s 56.2 is about 33 in the gate's terms, under the 60 s cap.
- The root Gradle command (decision "M4-S3", item 11) ran once in the foreground before the commit: exit 0, 4 s (everything up to
  date), 1-minute load 0.7.

**Filed.** `tests/fixtures/review/M6-T4b/`:
- `tools/docs4b.py`: the 9 expectations and the 5 runs re-derived, and part I;
- `expected/judge.txt`: re-pinned, 9 lines moved and part I's 12 added;
- `run.sh`: three messages and a comment name part I;
- `README.md`.

`tests/fixtures/review/M4-T2b/`: `expected/probes.txt` (1 line) and `README.md`. Probes and plant roots are in `build/rv-t4bf1-s2/`
(not committed).

**Next:** triage (lane T): `bin/achates mutate --targets own --check-patches`, once and alone, with the load sampled. Then one gate,
the Done line, and `status: requested` here (the plan's step 3). The first line stays `status: step 0 approved (round 3)` until then.

## Round 1 (reviewer, 2026-10-20): the trusted diff, approved

**Under review.** `main...M6-T4b-f1` at `d9bef1cd` (the request's commit; base `afb69cb3`). Checked first: the request is committed
(`status: requested` at `d9bef1cd`), and the branch's last lane-T gate is recorded green after it (`docs/runs/M6.md`, "M6-T4b-f1 — triage
step 3": `total ok wall=582.3 budget=600 … judged=1566.4`, every step ok, no set over its cap, nothing ended by the limit; it ran on
`b9f924d2`, and `d9bef1cd` touches `STATUS.md`, `docs/reviews` and `docs/runs` only). The trial merge with `main` at `73f28f54` is clean
(`git merge-tree --write-tree`, tree `15b85eed`), and the merged tree differs from the branch under `frontend/own` and `frontend/ir` only in
`Reasons.java` and `TypeClasses.java`, `main`'s changes since the base. Read: the note's sections 2.6, 3, 4, 7, 8 and 12, the plan's
"M6-T4b-f1 · designed" (the steps, item 4), decisions "M6-T4b-f1, the design", "-r1" and "-r2", `docs/ownership.md` sections 1, 3, 3.1,
4, 5, 5.1, 9 and 12 as amended, step 0's three rounds and the reviewer step above, `MethodAnalysis.java` whole on the branch, `State.java`,
`OwnChecker.run`, `TypeClasses`, `ClassTrees.variants`, `TypedJunctionsTest` and its 29 documents, the 8 refreshed patches, the re-pins of
`review/M6-T4b` and `review/M4-T2b`, and `ClosedTreesTest`'s two moved expectations.

**The property.** The code implements the text word for word: every path of the state and every shape is typed, so none is longer than
L and TB is never met on a valid document; (b)'s `⊥` is taken only at a `Ref` operand whose place and path have reference types, where
no execution reaches the statement; (a) leaves out only paths that name no location an execution reaches through that operand; the
statement at an untyped junction keeps every report and fact of its rows; nothing that `main` accepts is refused, and a rejected
method's reasons move only in the note's 3.6's three ways; every `own` and `ir` patch keeps its outcome, resolutions included; and no
golden, promise file or `assumes` word moves.

**Each earlier finding's repair, read in the code against its statement.**
- F1: `storeField` at a typed base goes through `move` (its `write(q)` and fact first), and `tj2` leaves the rewrite out afterwards;
  `g01` keeps `writes [h]` (the module test `f1…`, the re-pin of `h01`'s `pAfter`/`pOwn`).
- F2: `untypedRead` and `untypedStore` make the rows' reports and facts (rule 1, class flow, the null cases, rule 2 of the copy,
  `ALIAS_STORE`, the move and copy facts); `call` makes rule 2, rule 5, the `S(F)` reports and rule 3 before `callBot`. The module test
  `f2…` holds `rule2`, `callStaticW`, `callStaticR`, `storeAlias`.
- F3: this branch has no `M` binding yet (M6-T1e is not in `main`), so `refs` holds `Ref` paths only and `callBot` can never reach an
  `M`; section 10's rule for the second merge stands (O17 below).
- F4: `stepClasses` reads only `refType` classes (an open class contributes nothing), and `levels` reads a node before openness; the
  module test `f4…` holds `openvar`, `openvarOk`, `openvar2`, `openvar2ok`, `refvar2`, `openvar3` with `L = 4` on `openvar2`.
- O9: `movedValue` is set in `storeElem` and `storeField` right before `move`, and `tj2` reads it only when its root is the moved root;
  the patch `own-statics-store-into-owned-tree-allowed` gives equal digests (below).
- O7 and O11: `computeL` walks the body and every outline (`walkL`), the `new`s and the assigned calls' results.

**How.** Lane T (cores 0, 2, 4, 6; `nproc` 4; 1-minute load 3.5 to 10). Everything is in `build/rv1/` (not committed; the shapes are
given here), beside step 0's tools in `build/rv-t4bf1/` (round 3's prototype `proto3/tj5.jar`, `drv/Gold.java`, `drv/Cmp8.java`,
`r3/vdiff.py`, its 3,984 documents).
- Three compiled trees of `frontend/own` and `frontend/ir` (`git archive`, javac against the install's lib): `main` (`73f28f54`), the
  trial merge (`15b85eed`) and the branch; each put first on the class path of the install.
- `patch1.sh`: each of the 43 `own` and `ir` patches applied to a copy of `main`'s tree and of the merged tree (for the 8 that 2b
  refreshed, `main`'s copy of the patch on `main`'s tree and the branch's on the merged tree), compiled, `Gold` over the 1,922 IR goldens,
  the per-document digests (manifest + resolutions) compared.
- `run.sh`: `Cmp8` with a watchdog over a list; `Gold` for the digests; `vdiff.py` for verdicts and reasons.
- `attack.py`: 11 hand documents in review/M6-T4b's DSL, their expectations from the text, the judge of review/M6-T4b (`Judge4b`,
  `judge4b.py`), and check/lean/lake/run on four of them.
- A script comparing each blockquote of the note's section 4, whitespace folded, with `docs/ownership.md`.

### No finding

**What the probes measured.**
- **The text.** All 13 blockquotes of the note's section 4 are in `docs/ownership.md` word for word (the lattice sentence's "…" stands
  for the kept remainder). `docs/promise/**` is untouched; no `+` line of the diff under `frontend` or `docs/ownership.md` adds an
  `assumes` word; nothing under `tests/fixtures/expected` or `conformance` moves. `ClosedTreesTest`'s two expectations move to
  `post` `[]` with a stated reason (round 1's O3: `post` follows `writes`); they are test expectations, not goldens.
- **The patches (the plan's step 4).** All 103 catalog patches apply on the merged tree (`git apply --cached --check` on a scratch index
  of `15b85eed`). For each of the 37 `own` and 6 `ir` patches, the per-document digests on the 1,922 goldens are equal between the patched
  `main` and the patched merge: `digests-differ-on=0` for 43 of 43, and the count of goldens whose manifest the patch moves is equal on both
  sides (for example `own-summary-writes-store-readonly` 381, `own-summary-drop-callee-writes` 137, `own-statics-store-into-owned-tree-allowed`
  3, `ir-reader-field-final-from-nullable` 36, `ir-validator-nn1-adjacent-only` 652 errors). So a resolution that moves, which
  `--check-patches` does not see (O9), moves nowhere. The branch's install itself gives the 1,922 goldens byte for byte (`same 1922`).
- **The product against the prototype that approved the design.** The 3,984 documents of step 0 (round 1's 800 `gen8`, round 2's 300
  `gen8b`, round 3's 2,400 `gen18`, the hand documents of TQ1, TQ2, TQ11, TQ14 to TQ17, review/M6-T4b's 97; the 310 kotlinc nullable
  documents of TQ13 left aside, invalid under V-FLAG-1 on both) through `Cmp8` under the branch, under `proto3/tj5.jar` and under the merged
  tree: 3,844 valid, 140 invalid on each; every line equal (verdicts, reads, writes, reasons: 0 of 3,984 differ, `vdiff` none), and every
  `Gold` digest of manifest and resolutions equal (0 of 3,844 differ, for both comparisons). So the product is the prototype's reading of
  the text on every document step 0 measured, resolutions included, and `main`'s `TypeClasses` and `Reasons` changes move nothing.
- **Against `main` where step 0's runs of `main` ended** (`tq8` 84, `tq8x` 51, `tq8n` 42, `tq18c/h/i/j` 730 documents): no verdict goes
  from ACCEPTED to REJECTED; accepted methods have the same or fewer reads and writes (9 fewer in `tq8n`, each a dead arm); reasons move only
  in 3.6's three ways (dropped after a junction that ends the state, `AMBIGUOUS_PATH` added at open roots, 10 REJECTED to ACCEPTED through
  dead tails in `tq8n`), as rounds 2 and 3 measured on the prototype.
- **The hand documents** (the set below): 18 expectations hold, and the four control-flow shapes build with `lake` (no warning) and run with
  the text's outcomes. `main`'s checker (compiled from `git archive main`, first on the class path) is still running at 30 s on `a01` and
  answers 7 of the pinned lines otherwise, each with the dead arm's reads or writes kept.
- **The gate's cost.** Judged CPU 1566.4 is in the range of the last ten gates in `docs/runs/M6.md` (867 to 1963); a `Gold` run over the
  goldens takes 1.6 s of wall on the branch.

**What I tried that did not break it** (by construction, against the code).
- *(b) where an execution reaches.* A root's classes come from its type: a parameter's, a `new`'s class, a callee's `ret`, a constant's
  (`rootClasses`); a node's variants are flattened (`ClassTrees.variants`, depth first), so a nested node's result and a variant's
  constructor calling its node's constructor (`argTyped(S, THIS)`) are typed. A leaf class, a value copied, a field named alike (`f02`,
  classes compared), an interface place (`refType` false, outside the scope), an open root (`openmove2`, `openflow`): each as round 2
  read it. In an accepted method every local's path has its declared class unless narrowed, so every live junction is typed; the 11
  documents' live controls (a06 `m2`, a08 `get`, a09, a10, a07's read) keep their reads and writes.
- *A path longer than L.* `checkPathLimit` reads every binding's paths and the method's own `Σ` as its round began (`ownSummary`,
  `summaries.get` at construction); `levels` counts a scalar field as a level, so a read `p ++ .n` or `p ++ [e]` of a binding at L − 1 is
  at most L, and a shape of `Σ` is bounded by its parameter's levels. `computeL` counts parameters, locals, `new`s and assigned calls in
  the body and the outlines (`walkL` follows `if`, `switch`, `loop`, `block`); `callResult` is total on a valid document (V-CALL-2: a
  lifted method of the document or an admitted JDK row), so walking a call in code that `main` never judges throws nothing.
- *The sites of (a).* `loadField` (a typed base: `read`, the step added; a multi-path base: the paths whose prefix is not typed left out,
  stale), `tj2` (an untyped move: `killCovered` and `leaveOut`, or `⊥` in scope; a typed move: untyped suffixes left out), `formedAt` (an
  effect only where the argument is typed and the effect's path is typed; `Shape.STAR` read as an index step), `storeElem` (no junction:
  V-STORE-1; its move through `tj2`). A root with no type (`null` classes, a planted checker only) is typed everywhere and never in scope.
- *`movedValue`.* Set in `storeElem` before the fresh-root test and in `storeField` before the copy/move/alias branch, so every `move` reads
  the value's own path; a stale value from an `ALIAS_STORE` or a copy is overwritten before the next move, and `tj2` ignores one whose root is
  not the moved root.
- *`⊥` mid-statement.* `State.with`, `mapAll` and `assigned` return `⊥` unchanged, so `AssignCall`'s `allocate` and `killAfterAssign`, and
  `storeField`'s `assigned` after a `⊥` from `tj2`, keep it; the facts of the statement (uses, allocation, move, copy) are recorded before, as
  the text says ("its resolution facts"). A `break` or `continue` after a junction sends nothing (a04), a loop's head settles (a01), a switch
  and an outline join (a02, a03).
- *Monotone.* A larger operand leaves out more and only adds stale; `⊥` is least; every one of the 3,984 documents ends under the product.
- *The emitter.* The four new `⊥` positions (a01 to a04) emit, build and run; the review/M6-T4b set's checks 3 and 5 passed in the gate.

**Observations.**
- **O17. The second merge must carry section 10.** On this branch `call`'s `refs` holds `Ref` paths only. Once M6-T1e merges (its `call`
  puts `M` arguments into `refs`), `callBot` as written would take `⊥` at an untyped `M` argument, which round 1's F3 showed unsound (`asq`).
  The plan already says whichever of M6-T1e and this task merges second applies (a) at M6-T1e's sites and (b) at `Ref` only, with a limited
  round; `callBot` is the line that round reads first. No change here.
- **O18.** `computeL` and `allocTypes` run in the class-flow pass too (`classFlowsOnly`), where no path has a step; harmless, and TB reads
  `(P(0))` paths only there.
- **O19.** `TypedJunctionsTest`'s boundary tests reach `tj2`, `callBot`, `checkPathLimit` and `loadField` by reflection with injected states, as
  the text's "a planted checker" cases need; the documents of the test cover the finding's nine, F1 to F4, O1, O2, O7 and O13.

**Filed.** `tests/fixtures/review/M6-T4b-f1/` (`run.sh`, `reads`, `README.md`, `tools/docs4bf1.py`, `expected/judge.txt`,
`expected/findings.txt` empty): the 11 documents through review/M6-T4b's `Judge4b` and `judge4b.py` against `expect.txt` and the pin, and
check 2's four model documents (check, lean, lake build, run on `models.txt`). About 11 CPU s alone by the shell's count (7.5 s wall).
Nothing timed, so not in `TIMED_REVIEW_SETS`. The set ran alone, all ok; the root Gradle command (decision "M4-S3", item 11) ran once in
the foreground before the commit.

**Verdict: approved.** The affected deep follows on lane T (decision "M6-runs", item 1 (a)), then `ops/finish M6-T4b-f1`; M6-T4c's
activation after the merge.

**Round 1's gate** (`make gate` once on the set's commit `4b01d9e4`, lane T, foreground wait; 1-minute load 3.8 at the start, other lanes
busy): `total ok wall=261.0 budget=600 limit=1800.0 C=662.4 f=1.04 judged=632.7 Q=4/1 S=2400.0`, every step ok; the new set
`review fixtures: M6-T4b-f1 ok 16.5 s wall, 11.7 CPU s, judged 10.5` under its `reads` key. The status line stays `approved`.

## The limited round on the merge of `main` after M6-T1e (reviewer, 2026-10-20): waits for the merge

**Not run; no verdict.** The brief's first check: the request line 'M6-T4b-f1 · main merged after M6-T1e; the limited round next' is
not committed, on this branch or anywhere (`git log --all --grep`), and the merge it would name does not exist: `main`'s `Merge M6-T1e`
(`325f3d9a`) is not an ancestor of the branch's head `696069b4`, whose merge base with `main` is still `afb69cb3`. The branch's last commit
is builder-trusted's record (`docs/notes/m6-t4b-f1-merge.md`): the preflight `git merge-tree --write-tree --name-only HEAD main` stops
on twelve conflicts, three in that role's paths (`docs/ownership.md`, `MethodAnalysis.java`, `State.java`) and nine outside it (eight
`mutation/patches/own-*.patch`, builder; `tests/fixtures/review/M4-T2b/README.md`, reviewer), so no merge, no resolution and no
section 10 commit at `callBot` were made. There is nothing for this round to read: no resolutions against both sides' texts, no section 10
commit against O17, no merged tree to attack by construction.

**Kept.** Round 1 (`status: approved` on `d9bef1cd`, gate green on `4b01d9e4`) stands as the first line; the limited round and the affected
deep follow once the merge is committed with its request. Lane S2 (cores 16 to 19), on `696069b4`; the 1-minute load 6.5 at the start.

**For the merge.** Of the nine conflicts outside builder-trusted's paths, `tests/fixtures/review/M4-T2b/README.md` is in mine: the reviewer
step of 2026-10-20 (`b9f924d2`) re-pinned `b19`'s W there, and M6-T1e's reviewer step before round 1, part 2 (`d08a8233`), changed the same README on `main`; its
resolution is a port of one role's file, which the operator can route to a reviewer session on this branch before builder-trusted's merge
(plan R10 (a)). The eight patch conflicts are the builder's 2b against M6-T1e's refreshed context (`ed4b62e1` on this branch).

## Merge step (b) (reviewer, 2026-10-20): the M4-T2b README set to main's bytes

**Done at `fbca6c8b`.** The split merge by role (plan R10 (a)): step (a), the builder's eight patches at main's bytes, is committed
(`10ce03bc` and its record `91939440`), the branch's head at the start of this step; main `325f3d9a`. Before this step the preflight
named four conflicts, builder-trusted's three and `tests/fixtures/review/M4-T2b/README.md`. `git checkout main -- tests/fixtures/review/M4-T2b/README.md`
in one ordinary commit: blob `e861cf44` to `b70481a8` (main's `d08a8233`, M6-T1e's reviewer step part 2 paragraph, in place of this
branch's paragraph on the b19 re-pin). The re-pin itself, `b9f924d2` (b19's `W=[]` and `expected/probes.txt`), stays in history and is
an ancestor of the head; step (e) ports its README paragraph onto the merged branch. The required foreground root Gradle command
(`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, decision "M4-S3" item 11) exited 0 in W3.9 s, up to date after
step (a)'s run on this worktree; no M6-flake3 stop. The hook's `make t0` passed (total ok W12.9 s, judged 9.2/240 CPU s).

After the commit, `git merge-tree --write-tree --name-only HEAD main` names builder-trusted's three files only:

```text
3d47fee7caf84a36b3db9855bd69350838d9a51c
docs/ownership.md
frontend/own/src/main/java/achates/own/MethodAnalysis.java
frontend/own/src/main/java/achates/own/State.java

Auto-merging STATUS.md
Auto-merging docs/decisions.md
Auto-merging docs/ownership.md
CONFLICT (content): Merge conflict in docs/ownership.md
Auto-merging docs/runs/M6.md
Auto-merging frontend/own/src/main/java/achates/own/MethodAnalysis.java
CONFLICT (content): Merge conflict in frontend/own/src/main/java/achates/own/MethodAnalysis.java
Auto-merging frontend/own/src/main/java/achates/own/State.java
CONFLICT (content): Merge conflict in frontend/own/src/main/java/achates/own/State.java
Auto-merging plan/M6-tasks.md
Auto-merging tests/fixtures/review/M4-T2b/expected/probes.txt
Auto-merging tests/fixtures/review/M6-T4b/README.md
Auto-merging tests/fixtures/review/M6-T4b/expected/judge.txt
exit 1
```

No set run, no gate, no review request; round 1's `status: approved` stays the first line, and the limited round waits for steps (c)
to (e).

## Merge step (c): request for the limited round after M6-T1e

**status: requested.** Range: `main...M6-T4b-f1`.

- Merge commit: `f76607823`, parents `ae9acebe9` and main `325f3d9a2`
  (`Merge M6-T1e`). Its three conflicted files were `docs/ownership.md`,
  `MethodAnalysis.java` and `State.java`; every one of their 10 conflict
  hunks is recorded in `docs/notes/m6-t4b-f1-merge.md`, “Every conflicted hunk”.
  No other conflict occurred. Steps (a) and (b) were committed first.
- Rule 5: `4c6826846`, a separate commit. No line main had removed was
  restored; main's snapshot header/records and the M6 token were kept.
- Section 10 / round 1 **O17**: `61636b4e5`. call's refs still includes Ref
  and M for reports, independence and typed effects. Only incoming Ref
  arguments enter definiteRefs, the set read by callBot. The signature and
  reference-class scope of callBot stay unchanged.
- Held slots: the field-read path is filtered before State.read may hold it;
  TJ2 omits incompatible binding rewrites and slot rewrites together;
  conditional M moves form only their already-typed slot. TB checks binding
  paths and held slots, including groups without locals. KN4's universal
  writes, nullable reports, groups and accumulated loop heads are retained.

**Text implemented.** `docs/notes/m6-t4b-f1.md` sections 3.1–3.7, 4, 7 (the trusted step)
and 10; `docs/ownership.md` sections 1 (TB), 3 (class flow), 3.1 (narrowing),
4 (TJ0–TJ4, copy groups and universal writes), 5 (the specified accumulated
iteration), 5.0 (nullable boundaries), 5.1 (effects and SCCs), 9 and 12;
PLAN sections 6.1 and 7. Decisions “M6-T4b-f1, the design”, “M6-T4b-f1-r1”
and “M6-T4b-f1-r2”. Promise, same-behavior and assumes vocabulary unchanged.

**Acceptance on S2 (cores 16–19).** own/emit command passes, 469/128 tests,
zero failures. The two O17 regressions fail on the merged implementation
before the repair and pass afterwards: asq keeps writes [p] after the nullable
call; an untyped M call omits its effects and keeps its incoming state, while
the Ref control ends it. Held-slot filtering and TB at L/L+1 are covered by
two further module tests. Fixture build: 2,043 built, zero errors. All 1,956
IR documents, 1,956 manifests and 10,108 Lean modules equal main's goldens,
zero missing/failures; no golden edited. Protection audit: 64 own hunks,
37 removed lines, 73 exact plant texts, zero protected changes. Required root
commands and ordinary T0 checks pass; results and timings are in the merge
note. No known native-trace stop occurred. No gate in step (c), as instructed.

**Round 1 stays.** Its verdict, probes, findings/observations and gate are
retained above; they are not claimed as validation of the new merge. The
limited round reads the recorded resolutions and O17 first. Builder step (d)
ports/checks the eight patches; reviewer step (e) ports the M4-T2b README and
runs this limited round. No patch, review fixture or review pin was edited
in step (c).

**Main's later advance.** During validation main advanced to `da7f45ae4`
(Merge M6-T1d); it changes none of the three resolved files, eight patches,
ported README or goldens. This request names the snapshot actually merged,
`325f3d9a2`; it is the merge after M6-T1e required by the staged handoff.

## Merge step (e) (reviewer, 2026-10-20): the README port, and the limited round on the merge after M6-T1e, approved

**Checked first.** Step (d) is committed: `21410fa25` (the builder's eight ports, with the two further context-only refreshes), the
head at the start; steps (a) `10ce03bc1`, (b) `fbca6c8be`, (c) `f76607823` / `4c6826846` / `61636b4e5` and the request `414e5785b` are
its ancestors; main's merged snapshot `325f3d9a2` (`Merge M6-T1e`) is an ancestor of the head. Lane S2 (cores 16 to 19, `nproc` 4);
the 1-minute load 4.6 to 8.9. Everything is in `build/rv-e1/` (not committed; the shapes are given here).

**The README port.** `tests/fixtures/review/M4-T2b/README.md` is main's `b70481a8` since step (b); the step-2 re-pin `b9f924d2` had
added one paragraph to it ("Since M6-T4b-f1 …", the reading of `b19_class_flow_of_an_argument`'s `W=[P0.x]` to `W=[]` by section 4
and 5.1 rule 4). That paragraph is appended after main's "M6-T1e reviewer step" paragraph, as it was, with one sentence that it was
carried onto main's README at this step. The pin `expected/probes.txt` had merged without conflict and already carries `W=[]`; the set
runs ok (below), so the merged checker gives the re-pinned line.

**The property.** The merged code implements the merged text: KN4's copy groups, held slots, null refinements, nullable flags,
accumulated loop heads and universal writes as main has them, and TJ0 to TJ4 and TB as the branch has them, with (a) at M6-T1e's
sites and (b) at `Ref` operands only (the note's section 10; the plan's step 1); `callBot` reads only `Ref` arguments (O17); the
ten ported patches keep their defects and every other patch its outcome; no golden, promise file or `assumes` word moves.

**The three resolutions, read against both sides' texts** (`git diff 325f3d9a2 f76607823` and `git diff ae9acebe9 f76607823` on the
three files, hunk by hunk against the merge note's table).
- `docs/ownership.md`. *Limits*: main's paragraph (accumulated heads, "Neither limit is raised") with the branch's "Past any of the
  three limits" and TB's paragraph after it. *The iteration*: main's accumulated `hₙ` text with the branch's sentence on the junction
  (O20 below). *Strongly connected components*: main's "accumulated loop heads" sentence with the branch's typed-shape finiteness. A
  script compares each of the 14 blockquotes of the note's section 4, whitespace folded, with the merged file: all 14 present word for
  word (TB's paragraph, class flow, 3.1, the lattice sentence, "Typed junctions", the write rule's three sentences, section 5's
  junction paragraph, the iteration's clause, rule 4's sentences, the SCC clause, section 9's `⊥` clause, section 12's bullet).
- `MethodAnalysis.java`. The field read: main's nullable flag and `State.read` (the hold) kept; TJ1's `untypedRead` before the read
  (the slot's flag in its rule-1 report), the paths filtered (`leftOut`) *before* `st.read` holds the one path, so a left-out path is
  never a held slot (step 1's rule at `State.read`). The element store: main's row (`storeValue`, the universal `write`, `ALIAS_STORE`),
  `movedValue` set before `move` (O9). The field store: rules 4 and 5, then `untypedStore` at an untyped `Ref` base (every row report and
  fact, the maybe value's null case, `leaveOut` for a fresh root, DA, `⊥` in scope), else main's row: the universal write, the copy, the
  definite move through `move`, and `maybeMove` for `M((A(s)))` (the slot only, as section 4 says; it never reaches `tj2`). The move:
  `rewriteMove` is main's transfer byte for byte (bindings and held slots together), wrapped by `tj2`, whose second operator leaves an
  untyped rewritten slot out of the group's holds (step 1's rule at the move's held slots), and whose `⊥` is reached only from a definite
  `Ref` move in scope. TB: `checkPathLimit` reads `State.paths()`, every group's binding paths and held slots, groups without locals
  included. The call: `refs` holds `Ref` and `M` for the reports, rule 3 and the effects (`formedAt` for both: step 1's rule at the `M`
  arguments); `definiteRefs`, the `Ref` entries of the incoming state, is what `callBot` reads (section 10, O17).
- `State.java`. Main's group representation whole; the branch's `⊥` guards on every mutator (`with`, `copy`, `read`, `refine`,
  `transform`, `maybeMove`, `assigned`, `leaves`; `invalidate` through `transform`), so a junction's `⊥` is never revived inside a
  statement (`AssignCall`'s `allocate` and `killAfterAssign`, `storeField`'s `assigned`); `paths()` for TB. `stmt` returns on `⊥` before
  `checkPathLimit`, so `paths()` never sees `⊥`.

**Section 10 / O17, attacked by construction** (`tools/docs4bf1.py`, five documents b01 to b05 added to the set; a nullable parameter
needs kotlinc's flags, V-FLAG-1, so b01 to b03 are kotlinc documents with the callee's parameter flagged).
- b01 `asq`: `v = if (s is V2) s else null` on a `V1` parameter (`M((P(0)))`, class `V1`), passed to `rec(q: V2?)` and to `recw(q: V2?)`
  (which writes `q.m`), then `p.n = 5`. The text: the `M` argument is not typed at `V2`, so its effect is left out and the state goes on
  (only null reaches the call); `f` and `fw` ACCEPTED, `writes [p]`; `recw` `writes [q]`. Holds. The model: `f`, `fw` on `{n:4}` give
  `ok 0, post [{n:5}]` through `check`, `lean`, `lake build` and `run`. The pre-section-10 merge tree `f76607823` (compiled from `git
  archive`, first on the class path of review/M6-T4b's `Judge4b`) gives `f` and `fw` `writes []`: O17's defect, which the set now sees.
- b02, the `Ref` control: the narrowed local itself as `recw`'s argument on the arm (`Ref((P(0)))`, class `V1`, at `V2`: reference types
  on both sides), then a store to `h` on that arm. `⊥` after the call: `m` `writes [p]` (the write after the join), not `h`; `main`'s
  checker gives `[p, h]` (the dead arm's write, as section 6 says). `m2`, the typed call on a `V2` parameter: `writes [p, h]`.
- b03: the `M` argument typed at its parameter (`p` a `V2`): the effect is formed through `M(p)` as through `Ref(p)`, `writes [p]`.
- b04, a copy group's slot: `x = new V1; y = x` (the group holds `(A(0))`); `h.v = x` rewrites the binding and the held slot to
  `(P(0), .v)` together, and `y.n = 2` after it is a write at `h`: `writes [h]`.
- b05, the group's move whose value is not typed at the slot (a fresh `V2` narrowed to `V1` on a dead arm, into `h.v : V1`): the slot's
  write is made (the write rule), the rewrite is left out, `⊥` after it, and the write to `p` after the join is live: `writes [h, p]`.
- Also tried against the code: a `Ref` whose group was refined non-null on the arm (a `Ref` there, correctly in `definiteRefs`); `this`
  in a constructor chain; an argument invalidated by a sibling's write (still a `Ref` of the incoming state); a store whose base is `M`
  (no slot, the use reported); a maybe value at an untyped base (the base's `⊥`, the value's facts kept); a held slot of a group without
  locals under TB; `State.paths()` on `⊥` (unreachable from `stmt`). Nothing breaks.

**The ten patch ports of step (d), each against its entry's text.** `git diff 325f3d9a2 HEAD -- mutation/patches/`: every changed line
is a `@@` header or a context line (the four `off-alias-*` patches' `move` hunk now reads `rewriteMove`'s declaration and comment; the two
`summary-drop-*` and `statics-pass-writer-allowed` keep `formedAt` in context; the two `*-readonly` keep `movedValue`); no `-` or `+` line
moved. All 103 patches apply (`git apply --check`, nothing printed). Then, as round 1 did (its `patch1.sh`, written again as
`patch-e.sh`): for each of the 43 `own` and `ir` patches, main's copy applied to main's snapshot `325f3d9a2` and the branch's copy to
HEAD (own + ir sources from `git archive`, compiled against the install's lib, first on the class path), `Gold` over the 1,956 IR goldens,
the per-document digests of manifest and resolutions compared: `digests-differ-on=0` for 43 of 43, and the count of goldens each patch
moves is equal on both sides (the ten ports: 14, 47, 14, 17, 3, 137, 46, 79, 3, 381; the others as round 1's proportions, for example
`ir-validator-nn1-adjacent-only` 663 errors, `own-summary-writes-last-param-readonly` 60). Unpatched, both trees give the 1,956 goldens
byte for byte with equal digests. `git diff --stat 325f3d9a2 HEAD -- tests/fixtures/expected conformance docs/promise` is empty, and no `+`
line of the diff under `frontend/own` or `docs/ownership.md` adds an `assumes` word.

**The sets, each alone** (`run.sh .` on this worktree): `review/M6-T4b-f1` all ok (16 documents, 31 expectations hold, 0 recorded
disagreements, the pin re-pinned by `PIN=1` for the five new documents only, 6 model documents with 10 outcomes; about 45 CPU s by the
shell's count on this lane, where `review/M6-T4b` counts 79 against its recorded 40, so about twice round 1's 11; not timed);
`review/M6-T4b` all ok; `review/M4-T2b` all ok (1104 pinned lines byte for byte, 200 expectations, the JVM against the model on 183 + 1515
accepted methods, the four plants seen). No gate on S2.

**Observations.**
- **O20.** Section 1's *Limits* now says "Past any of the three limits" and, from main's tail, "Neither limit is raised to reach a
  fixpoint": a two-limit word beside three. The meaning stands (TB is a bound that is not raised either, and the note's section 4 asks
  only that "Past either limit" read "Past any of the three limits"), so it is no finding; the next text edit can write "No limit".
- **O21.** `main`'s checker (M6-T1e, no TJ) on the five documents agrees with the branch on every line but b02's `m`, where it keeps the
  dead arm's write (`[p, h]`); the branch's `[p]` is section 6's expected move.
- **O22.** The two O17 module tests and b01 reach the same line: `callBot` reads `definiteRefs`. A planted `callBot(params, refs)` is the
  pre-section-10 tree, which b01 sees.

**Filed.** `tests/fixtures/review/M6-T4b-f1/`: `tools/docs4bf1.py` (b01 to b05, their expectations, three model runs), `expected/judge.txt`
(re-pinned), `README.md`; `tests/fixtures/review/M4-T2b/README.md` (the port). The root Gradle command ran once in the foreground
before the first commit: exit 0, W4 s, up to date; no M6-flake3 stop. Committed at `b5755b532`; the hook's `make t0`: `total ok wall=11.4
budget=60 limit=180.0 C=14.2 f=1.77 judged=7.9 Q=4/1 S=240.0`, every step ok.

**Verdict: approved; round 1 kept.** The affected deep follows on lane T at 12 GB (decision "M6-runs", item 1 (a)), then
`ops/finish M6-T4b-f1`; M6-T4c's activation after the merge.

## review/M3-T18 at the merge (reviewer, 2026-10-21): the two ported patches plant their entries' defects; the set's check brought to TJ2's move; approved

**Checked first.** Head `69bf589e2` (builder-trusted's record of the red affected deep). The deep's log is
`docs/notes/m6-t4b-f1-deep/deep.log`; the merge gate's log is the operator's, and I did not read it. The deep has one red row,
`review fixtures: M3-T18`. In it, `tools/patches.py` check 5 prints "move() does not record its slot in movedSlots" for
`own-off-alias-store-params-borrowed` and for `own-off-alias-store-fresh-allocations`. Reproduced on the head: `run.sh .` gives the same
two FAIL lines and exit 1. Lane S2 (cores 16 to 19, `nproc` 4, 7 GiB); the 1-minute load was 3.7 to 12.3. The tools are in
`build/rv-t18m/` (not committed; their shapes are given here).

**The property.** Each patch plants its entry's bug and nothing else:
- `params-borrowed` accepts an element store whose value is rooted at a parameter and is no moved slot;
- `fresh-allocations` accepts an element store whose value is a part of a fresh array, or a slot that a fresh array was moved into.

Together they split the product's element `ALIAS_STORE` (a value rooted at `S(F)` is accepted by neither unless it is a moved slot).
`movedSlots` holds the slots that the product moves a fresh array into.

**The port, read against the entries and the merged code.**
- **The diff.** `git diff 325f3d9a2 HEAD` on the two patches equals `21410fa25`'s diff, and it changes only hunk headers and one hunk's
  context. The fourth hunk's context now names `rewriteMove`'s comment and declaration, where main's named `move`'s. The `+` lines are
  main's byte for byte, and check 4's changed-line pins hold.
- **The merged move.** It comes from the merge resolution `f76607823`; neither parent has `rewriteMove`. `move(slot, moved, a, st,
  indexOk)` is one statement, `return tj2(rewriteMove(slot, moved, a, st, indexOk), st, slot, moved);`. `rewriteMove` is main's `move()`
  body byte for byte ("Keep the move's mutation sites intact; TJ2 surrounds this transfer"), and nothing else calls it.
- **Same slots.** The ported `movedSlots.add(slot);` at the top of `rewriteMove` runs on every call of `move()`, once, with that call's
  slot, before `tj2`, which does not name the set. So the recorded slots are main's: those of every definite move, at `storeElem` and at
  `storeField`'s typed store, and those of `storeField`'s `maybeMove`, whose own hunk is unchanged.
- **Nothing around the move changes that meaning.**
  - TJ2's cancel (`moveTyped` false) gives `⊥`, or leaves the moved root out, after the slot is recorded. Main's position also recorded
    it before its rewrite. A later load of the slot gives the slot's path either way.
  - TJ1's `untypedStore` moves into no slot: in scope it gives `⊥`, outside scope it calls `leaveOut`, and the slot is not held. Its read,
    `untypedRead`, gives no path, so no element store's value can carry that slot's path through it. Main had no such store. Field stores
    are outside both entries in any case: `storeField` has no accepting line.
- **Behaviour.** Step (e)'s digests (`build/rv-e1/patch-e.sh`) applied main's copy of each patch to main's `325f3d9a2` own+ir sources and
  the branch's copy to the merge, then ran `Gold` over the 1,956 IR goldens: `digests-differ-on=0` for both patches. Each patch moves the
  same number of goldens on both sides, 17 and 14. Since then, own, ir and the two patches are unchanged on both sides: `git diff --stat`
  of `7a04a007c..HEAD` and of `325f3d9a2..main` over `frontend/own`, `frontend/ir` and `mutation/patches` is empty. Deep 3 below also
  gives `expected/attribution.tsv`'s ten rows, unchanged, through the merged mutants' checkers.

So the port plants the same defects as the entries say: **no finding.**

**The check brought to the merged form** (`tools/patches.py`, check 5: its docstring and `move_records`). `move()` must record its slot
in one of two forms:
- **The old form:** the line `movedSlots.add(slot);` stands on `move()`'s own lines, read as before.
- **TJ2's form**, which needs all of these:
  - `move()`'s body is exactly the one statement above;
  - `rewriteMove(Path slot, …)` is called once in the patched file, in `move()`;
  - `rewriteMove` records the slot at its top level (brace depth 1, so not in its lambda), before its `return`.

New in both forms: no line of the patched file names `movedSlots` but the patch's own added lines.

Nothing is loosened:
- The old form reads as it did. Main's tree and patches pass with the new tool, 0 failures.
- TJ2's form asks more than "the line somewhere in `move()`".
- The `movedSlots` rule is new.

**Plants.** `build/rv-t18m/plants.py` runs each plant on a `git archive HEAD` copy (`mkroot.sh`); each is caught:

| plant | what it changes | result |
|---|---|---|
| q1 | the patches record the slot inside `rewriteMove`'s lambda | caught by check 5 alone: "… at its top level before its return". The changed lines are equal, so no pin moves |
| q2b | the `rewriteMove` hunk dropped | caught by the same line, plus the pins, the counts and "the added lines do not … record the slot at the move" |
| q3 | the product calls `rewriteMove` a second time, in `untypedStore` | caught: "called 2 time(s) … not once, in move()" |
| q4 | a conditional `move()` (`indexOk ? tj2(…) : st`) | caught: "move() does not record its slot in movedSlots" |
| q5 | `tj2` removes the slot (`movedSlots.remove(q);`) | caught: "names movedSlots on other lines than the patch's added ones" |
| q6 | `move()` calls a helper of another name | caught: "move() does not record its slot in movedSlots" |

(q2, the added line dropped with a context-only hunk left, is a corrupt patch to `git apply`, so it is not a plant of this check; q2b
replaces it.) The set's README has a new section, "At M6-T4b-f1's merge".

**The sets, each alone.**
- **`review/M3-T18`, plain:** exit 0, all ok, W0.3 s, CPU 0.3 s. Check 5 reports 103 entries and 0 failures; `checkpatches --self-test`
  catches 23 of 23 plants.
- **`review/M6-T4b-f1`:** exit 0, all ok, W21.6 s, CPU 43.0 s (user 36.8, sys 6.2); the load went from 4.3 to 7.1.
- **`review/M3-T18 --deep`:** started detached by `build/rv-t18m/deep.sh` and waited on from the foreground. It is the set's own command,
  with a new empty store. **Exit 1, `M3-T18 review set: 2 FAIL`**, W2,568.5 s, CPU 7,053.5 s (user 6,479.7, sys 573.8); the 1-minute load
  was 3.7 to 12.3 over ten samples.
  - Deep 1: 103 of 103 entries printed, and the snapshot line once on standard error. `lift-cf2-name-only` gives its pinned harness error
    (1,473 of 1,846 error parts). One FAIL: `lift-jdk-link-interface-methodref` is pinned `not applicable` but printed `changed 1`.
  - Deep 2: the lift entries pass (677 parts changed, each with a `check.index`; 491 with an element store, 470 of them V-IDX-1 and 21
    valid). The own mutants flip 14 and 12 methods, every pinned one among them, over 9,870 control methods (64 with a field's
    `ALIAS_STORE` alone). Five FAIL: `OwnStaticRowStored#installTwice` (ecj, javac, kotlinc) and `#wrapTwice` (ecj, javac), "an
    element's ALIAS_STORE dropped by neither mutant; exactly one must".
  - Deep 3: `expected/attribution.tsv`'s ten rows, all ok.

**The two `--deep` reds are main's, not the branch's.** They are stale parts of the set's own pins and judge, not findings against the
port.
- **Deep 1.**
  - `tests/fixtures/java/spec/JdkItfMethodref.asm` is the fixture that M6-G5's test writer wrote to catch this entry (`97524545f`, on main
    since M6-G5's merge). M6-G5's record shows the entry caught. The `not applicable` pin is older: it was re-pinned at M5-T2-f1's reviewer
    step from a run of ten entries.
  - Run alone on the head, `bin/achates mutate --check-patches --with-waiting --keep --only lift-jdk-link-interface-methodref` exits 0
    (W201 s). Its one changed part is `assembler/java/spec/JdkItfMethodref`. `absItf`, `maxItf`, `bitCountItf` and `copyItf` are
    `REJECTED UNKNOWN_EXTERNAL` in the control and `ACCEPTED` in the mutant, and the `*Ref` methods are unchanged: exactly the entry's bug.
  - The branch changes no lift, ir, emit or cli source: `git diff main HEAD -- frontend` touches `frontend/own` and one emit test.
- **Deep 2.**
  - `OwnStaticRowStored` (C1-S4, `96e7b60f2`, on main since 2026-10-18; `covers: rule:statics`) stores a row of the constant `M` into two
    slots. The row is rooted at `S(F)` and is no moved slot, so this is the rule `statics`' `ALIAS_STORE`. Neither entry switches it off:
    both `bug` texts say so, and check 5's complement has `F ∧ ¬M` accepted by neither. Both mutants keep it, rightly.
  - `tools/dumps.py`'s "exactly one must" predates any element store rooted at `S(F)` in the fixture suite.
  - Main's mutants give the same: in step (e)'s digests, the three goldens of `OwnStaticRowStored` are `same` as the golden under both
    patches, on both trees, with equal digests.
- **History.** The last whole `--deep` that passed was M5-mutdeep-f2's, on `d8026c3b` (2026-10-16), before C1-S4 and M6-G5.
- **What they block.** The affected deep skips the sets' `--deep` (`skip "review fixtures, left-out paths and --deep" AFFECTED`), and the
  gate runs only the plain form. So neither red blocks this branch's affected deep or its merge gate.
- **What stays red.** The next whole deep tier is red at `review fixtures --deep: M3-T18`, on main as well, until the set is repaired:
  - (a) the `not applicable` pin of `lift-jdk-link-interface-methodref` is removed from `expected/check-patches.tsv`;
  - (b) `tools/dumps.py` reads an element's `ALIAS_STORE` whose value is rooted at `S(F)` as the rule `statics`' one, which both mutants
    must keep.

  That is a reviewer step on main's set, recorded in STATUS under "Failures under triage". It is not done here: this step's brief
  brings only the two patches' check to the merged code's form.

**Observations.**
- **O23.** Step (e) read the ports' context ("the four `off-alias-*` patches' `move` hunk now reads `rewriteMove`'s declaration"). It
  ran `review/M6-T4b-f1`, `M6-T4b` and `M4-T2b` alone, but not `review/M3-T18`'s plain form (0.3 s), which would have shown this red
  at that step. Whatever set judges a ported patch should be run alone at the step that reads the port.
- **O24.** The `--only` run's scratch, `/tmp/tmp.O526ANsxyY` (2.3 GB), is still there: this session is not allowed to `rm -rf` outside
  the worktree.

**Filed.** `tests/fixtures/review/M3-T18/tools/patches.py` (check 5: `move_records`, the `movedSlots` line rule, the docstring) and
`tests/fixtures/review/M3-T18/README.md` (the section "At M6-T4b-f1's merge"). No `expected/` file changed.

**Verdict: approved (the first line is unchanged); no finding.** Next: the affected deep on lane T again (the gate portion's
`review fixtures: M3-T18` row is now green on this head), then `ops/finish M6-T4b-f1`.
