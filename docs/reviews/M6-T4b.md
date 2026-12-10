status: approved
diff range: `main...M6-T4b`; round 4 requested after F6 repair `951c77ca` and the lane-T gate on that commit (the step read `b65170bc`; round 1 read `2740c247`; round 2 read `12371e95`; round 3 read `8648d932`; round 4 read `ae693b5d`)

## Builder affected-deep continuation (2026-10-20, lane T at 12 GiB)

Round 4 remains approved at `57de79c8`; range `main...M6-T4b`.
Main remains `6c5698e0`, already merged at `7e2fc13e`. No other eligible
member was approved, so the person directed this task's own affected deep.
One foreground `DEEP_GENERATOR=later AFFECTED=1 make deep` **PASS**, exit0,
W1636.7 s, C4805.8/f1.04, judged4590.0 CPU s, Q4/1. Every check row:
128 ok (59 memoized), 5 skipped; gate portion's 124 checks and 101 review
sets all ok. Gradle deep: 6 modules, 45 entries, 83 passing tests, judge ok;
affected conformance: 0/125 operations; affected differential:
4,221/4,221 methods, 17,801,130 rows, 0 mismatches/errors/timeouts/crashes;
near-miss: 50 programs, all compilers, 150 exact-code rejections,
5,376 accepted controls, 0 failures. Generator **skipped (LATER)**;
review deep paths/mutation **skipped (AFFECTED)**; corpora **skipped (M7)**;
proof regression **skipped (M8)**. No red row, cap failure or rerun.

Load sampled every600 s with start/end: 5.84, 8.62, 16.99, 14.95.
Full table, output, load, timings and byte-checked archives:
`docs/notes/m6-t4b-deep.md`, artifact directory `docs/notes/m6-t4b-deep/`;
requested live paths `docs/runs/M6-T4b-deep.log` and
`docs/runs/M6-T4b-deep-load.txt`; run-record publication patch for triage
under `docs/notes/` because the unchanged role hook owns docs/runs there.
This continuation changes records only and preserves every earlier round.
Implemented: PLAN 3, 6–8 and 10.4; ir-spec 2.6.1, 3.2.4, 3.3, 4.1,
6.1, 10f; ownership 3.1, section4 Paths/Join/Uses and section8 item7;
naming, Closed class trees (The test, Projection). No producer or
activation; the operator's merge is next.

## Round 4 (reviewer, 2026-10-20, on `ae693b5d`, range `main...M6-T4b`): approved

The person allowed this fourth round after round 3's `rejected (three rounds)` (to the operator, 2026-10-19 about 18:08 -0700; R10 (c)).
Read on lane T (nproc 4, cpuset `0,2,4,6`), against M6-T4a's text as `main` has it (`6c5698e0`, still the merge base). The branch changes
no line of `docs/ir-spec.md`, `docs/ownership.md`, `docs/naming.md` or `docs/promise/`, and no golden, corpus or conformance case.
`bf000772..ae693b5d` changes one line of `Flow.java`, one line of `Translator.java`, `ClosedTreesTest` (the emit module test) and the
records. It changes nothing under `tests/`, `scripts/`, `lean/` or another trusted path. The builder's gate on `951c77ca` is green
(124 rows, 101 sets: `docs/notes/m6-t4b-round4-lane-t.md`). This round ran the set `review/M6-T4b` alone, as the request asked.

**The property** (round 3's, for what the repair touches). Every method that the checker accepts gets a model that builds and gives every
test, injection, projection and write-back 4.1's meaning. That includes an arm that no execution reaches: by naming's "Projection", such an
arm's narrowing is none, which "is never used on an execution", and "Injection and projection preserve the checker's root/path and variant
identity". What a move stores is the narrowed local's value, never the root at its own type.

**F6: closed.** `951c77ca` is round 3's two lines, exactly:
- `Translator.store` (line 702) keeps `heap.moved(st)` only when `heap.access(st, p.name())` is a `Heap.Via`. Otherwise the stored value is
  `array(st, p.name(), ...)`, the local's own typed value: the projection's none in a dead arm.
- `Flow` (line 300) uses the same filter for liveness, so the local's value is live where a loop or an outline needs it.
- No other code reads `moved` (only these two call `Heap.moved`).

*Why this is exact.* The checker makes a move only of a local bound to `Ref((A(s)))` with no step (`MethodAnalysis`, the store of a
reference: `pt.root().allocation() && pt.parts().isEmpty()`). So the stored local's access is `Via` exactly when `hasPathView(<the root's
class>, [], <the local's type>)` holds: the local's type is the root's class, or the root's class lies below the local's node.
- *A live move* has that view. By KS7 the root's type is its object's class (F3's repair types a call's result by the callee's return, a
  `new` by its class), and a proved narrowing names that class or a node above it. So it still stores the root.
- *A dead sibling arm* has no view, so it stores the narrowed local's value: what naming's "Projection" gives the arm.

`g01-dead-move` builds, and its three methods run as derived (0, post unchanged). It printed `STALE`, and its line is removed. With the
two lines undone in a scratch root (`frontend/emit` compiled against the install), the set is red at `g01` and at the new `h01` (`lake
build`, "Application type mismatch").

**Fixtures filed this round** (all in `tests/fixtures/review/M6-T4b/`, run by its `run.sh`).
- `expected/emit-findings.txt`: F6's `g01-dead-move` removed (repaired by `951c77ca`). No disagreement is recorded there now.
- `tools/docs4b.py` part H: `h01-dead-moves`, 22 methods with 13 model runs, each outcome derived by hand. No finding: these are F6's
  repair in other forms. With the repair undone, ten of them fail `lake build`; on the branch, all build and run as derived. The forms:
  - `pCopy`: a copy of the dead narrowing, moved.
  - `pOut` and `pOut2`: the move in an outline, with the narrowing inside the outline and outside it.
  - `pAfter`: a write and a read through the slot's path after the move.
  - `pWhen`: kotlinc's `when`, whose live arm moves the root into `h.a` and whose dead arm moves it into `hb.b`. The outcome is 1, with
    `h.a` the fresh A and `hb` unchanged.
  - `pFall`: a dead arm that falls through to a test after the join.
  - `pOwn`: the root's own local, read after the move. It is rebound to `h.b`, a B, so A has no view there.
  - `pTwo`: two narrowings of one binding, the second moved.
  - On the mixed tree `x`, `oDead` and `oDeadNew`: the value variant moved through a dead narrowing to the owned variant, from a call
    and from a `new`.
  - The controls: `pLive` (a live move: `h.b` becomes the fresh B), and `vDead` and `vLive`, copies into a value field. The copy row is
    not the repair's, and those methods build both ways.
- `expected/judge.txt` re-pinned. The 38 lines added are `h01`'s, and no earlier line changed. The repair moved no checker answer. The
  assumption words are the ones already pinned.
- `run.sh` and `README.md`: part H in the wording, and the CPU note. No check changed.
- `expected/findings.txt` unchanged. `b03` and `b03c` stay recorded as waiting on M6-T1e's KN4, as round 2 left them. They are no
  finding against M6-T4b.
- **The set alone on `ae693b5d`: all ok.** 41.4 CPU s (user 34.9, sys 6.5), wall 21.9 s, 1-minute load 11 to 13. 97 documents, 279
  expectations, 12 + 57 model runs, and 65 valid documents byte for byte under check 4. Its only notes are `M6-T1e` `b03` and `b03c`.

**What I tried that did not break the repair:** `h01`'s forms above. Before filing them, a probe document of the same 22 methods was
checked (all accepted), built and run on the branch, and built on the scratch root. Object arrays are no owned type (ownership section 3:
the owned mutable types are the primitive array types and the owned classes), so no move reaches an element of a variant array.

**No new finding.** O17 stays an observation for M6-T4e. The repair's filter is one more consumer of the same `hasPathView` test, so the
replacement of that test that O17 asks for covers this filter too. Once a result can have a node type, a fresh root typed S that is moved
through a live narrowing to A has no view by that test, and its move would store the local's own value instead of the root. Nothing on
this branch reaches it: by KS7, roots are concrete.

**Next.** The operator's merge (`ops/finish`). The affected deep is a stack's (M6-W<n>).

**After the approval (reviewer, 2026-10-20, on `e0b3591c`): still approved; the task's own affected deep is green.** `git diff 57de79c8 e0b3591c` outside `docs/notes`, `docs/runs`, `docs/reviews` and `STATUS.md` is empty (`caa22827`, builder, and `e0b3591c`, triage, change records only; this file only gains the builder's section above, every round kept; `main` still `6c5698e0`, the merge base). The deep (`DEEP_GENERATOR=later AFFECTED=1 make deep`, alone, on `57de79c8`, by the person's direction): `total ok`, exit 0, W1636.7 s, judged 4590.0 CPU s, f1.04; 133 rows, 128 ok (59 memoized), 5 skipped (generator LATER; review deep paths and mutation AFFECTED; corpora M7; proofs M8), none red, cancelled, over a cap or ended by a limit; gate portion 124 checks / 101 review sets ok (`review/M6-T4b` 41.7 judged CPU s); gradle deepTest 6 modules / 45 entries / 83 tests ok; deep differential 4,221/4,221 methods, 17,801,130 rows, 0 mismatches; near-miss 50 programs, 0 failures. Read from `docs/runs/M6-T4b-deep.log` (its sha256 equals `sha256.json`'s and `deep.log.gz`'s, and `table.txt` equals its table byte for byte). Next: the operator's merge.

## Builder request for round 4 (2026-10-20, lane T)

**round 4, allowed by the person, 2026-10-19 about 18:08 -0700**
(the operator's continuation instruction, RUNBOOK section 6 / R10 (c)).
The third-round rejection `bf000772`, every earlier round and every
reviewer-step record are retained below. Review requested over
`main...M6-T4b`, after F6 repair **`951c77ca`**. Main is still `6c5698e0`,
already merged at `7e2fc13e`; no new merge was needed.

**F6 repair.** `Translator.store` filters the stored value's move by
`heap.access(st, p.name()) instanceof Heap.Via`. Otherwise it stores the
narrowed local's typed snapshot. `Flow` applies the same filter for
liveness, including loops and outlines. These are exactly the two product
lines round 3 proposed. Six generated-package module cases cover each of
g01's three dead move shapes directly and inside a loop. Live moves retain
their concrete root. No checker, path, validator, boundary or promise rule
changes. Contract, spec reading and module/planting results:
`docs/notes/m6-t4b-repair-round4.md`.

The unchanged `review/M6-T4b` alone **PASS, exit 0**, W22.353 s,
CPU29.643 s: all three g01 methods build and run correctly, **STALE F6**,
no FAIL. 96 documents, 256 expectations; all 12 + 44 model outcomes
correct; 64 valid documents canonicalize byte for byte. b03/b03c remain
the separate nullable-refinement notes assigned by round 2. The builder
has left g01's finding line for the reviewer to remove.

One foreground `make gate` on `951c77ca`: **PASS, exit 0, total ok**,
all **124 check rows / 101 review sets ok** (22 memoized), W486.2/600 s,
limit1800 s, raw C1434.8, f1.00, judged1422.0/2400 CPU s, Q4/1.
No cap or wall-limit failure, cancellation or rerun. This task's row:
W49.6 s, C32.6, f1.15, judged28.3 CPU s; g01 is STALE there too.
The repair's module checks (1,622 regular + 24 gate-tagged) and all seven
selected planting passes are retained from the committed repair record.
Full table, output, resources and required item 11 root/T0 commit checks:
`docs/notes/m6-t4b-round4-lane-t.md` and its artifact directory.

Implemented sections: PLAN 3 and 6–8; docs/ir-spec.md 2.6.1, 3.2.4,
3.3, 4.1, 6.1, 10f; docs/ownership.md 3.1, section 4 (Paths, Join,
Uses), section 8 item 7; docs/naming.md, Closed class trees (The test,
Projection). No producer or activation. **Its affected deep is a stack's
(M6-W<n>)**; no affected deep ran here. The round-4 verdict and the
operator's merge remain pending.

## Round 3 (reviewer, 2026-10-20, on `8648d932`, range `main...M6-T4b`): rejected (three rounds), F6

Read on lane T (nproc 4, cpuset `0,2,4,6`), against M6-T4a's text as `main` has it (`6c5698e0`, the merge base; the branch changes no
line of `docs/ir-spec.md`, `docs/ownership.md`, `docs/naming.md` or `docs/promise/`). The repair is `bc336339` (`Heap`, `ObjectTypes`,
`LeanEmitter` and `ClosedTreesTest`); `7e2fc13e` merges `main`; `675641f0` and `8648d932` are records. The builder's gate on `675641f0`
is green (125 rows, 101 sets); round 3 ran the set `review/M6-T4b` alone. This is the third round, so a rejection is the rule's
`rejected (three rounds)`, and the current version stays. A fourth round is the person's to allow (R10 (c): `plan/C1.md`, "Carried from
M5-S3", item 7 (c)); the operator asks.

**The property** (round 2's, for what the repair touches). Every method that the checker accepts gets a model that builds and gives every
test, injection, projection and write-back 4.1's meaning. That includes an arm that no execution reaches. By naming's "Projection", such an
arm's narrowing is none, which "is never used on an execution", and "Injection and projection preserve the checker's root/path and variant
identity".

**F5: closed.** The builder took round 2's (b). `ObjectTypes.hasPathView` walks the binding's path from the root's concrete type. An index
step needs an array and a field step needs a class that declares the field; at the end, the type must be the local's own type, or a variant
below the local's node. `Heap.access` gives `Own(local)`, the form of an unreachable statement, when the path has no such view. `Flow` and
`Translator` ask the same `access`, so liveness, the descent, a store's base and a call's write-back agree.
- *Why this is sound on live code.* A root's type is its object's class: by KS7 no root or reference field has a node type, F3's repair
  types a call's result by the callee's return, and a `new`'s root by its class. Every field type is concrete. So on an execution each type
  along the path is the class of the object there, and a path with no view (a missing field, a field of another type, or an end that is
  neither the local's type nor below its node) denotes no object on any execution, and the access never runs. Live paths keep the concrete
  descent: `b20`'s join, `c07`'s `join` and every part E and F document still build and run right.
- `f01-dead-arms` and `f02-dead-same-name` build, and every outcome is the one derived in round 2. Both printed `STALE`, and their lines are
  removed. With F5's repair undone in a scratch root (the condition in `Heap.access` taken out), the set is now red at both: `f01` stops
  `achates lean` ("internal: no field r.A.bw") and `f02` fails `lake build` ("`#x` is not a field of structure `Subtype`").

**The merge of `main` changes nothing in the branch's diff.** The tree of `7e2fc13e` is git's own merge of `bc336339` and `6c5698e0`,
byte for byte (`git merge-tree --write-tree` gives `48c6ef39`, the merge's tree). `bc336339..7e2fc13e` changes no path of
`frontend/{ir,own,emit,lift,structure,kotlin}`, `lean/AchatesExec*` or the three texts. `7e2fc13e..8648d932` changes only `STATUS.md`,
`docs/notes/` and this file. No other set reads this set's files.

**F6. F3's move in a dead sibling arm: a store moves the root's variable at the root's own type, not the narrowed local's value, so the
package does not build.** `Translator.store` (line 702) takes the value of a move as the root's variable (`heap.moved(st)`), not through
`Heap.access`. `Flow` (line 300) does the same for liveness. Since F3's repair, the fresh root has its concrete type: the callee's return
for a call's result, the class for a `new`.

The shape:
- the fresh root is an A, then `s : S := <root>`;
- `if (test(B, s) != 0) { y : B := s (narrowed); store h.b := load y }`, where `h.b` is a field of type B. A second form goes through the
  intermediate node: from a fresh B, `m : M := s` (narrowed), then `x : A := m` (narrowed), then `store h.a := load x`.

The test is false on every execution, so the arm's narrowing is none and every outcome is the live arm's: 0, with `h` unchanged. The
checker accepts the move (`writes=[h]`, `unshared(h)`, `closed_world`), as ownership 3.1 says: "A narrowing copies the same reference and
uses the earlier copy/reborrow/move rules". The validator holds. But the emitted store is
`putfield «#P0» (fun c v => { c with «#b» := v }) «#A0»`, with `«#A0» : Option A.«#T»` in a field of type `Option B.«#T»`. So `lake build`
fails: "Application type mismatch: The argument `#A0` has type `Option A.«#T»`", where `Option B.«#T»` is expected. By naming's
"Projection", what the move stores is the narrowed local's value (none here), never the root at its own type.

Sources that compile to this: javac's `S s = mkA(); if (s instanceof B b) h.b = b;` and kotlinc's `val s: S = mkA(); if (s is B) h.b = s`.
The lifter writes both from M6-T4c on.

History: round 1's code (the scratch root from `2740c247`) fails the same way, with `Option S.«#T»`, F3's root typing. F3's repair
(`d515b955`) changed the root's type, not the store, and round 1's `c03-move` and round 2's `c07` moves were all live. So F6 is F3's form
in a dead arm. It is older than F5's repair and no regression of it. Neither of my earlier rounds tried it.

*Fixture:* `g01-dead-move` (part G of `tools/docs4b.py`), with three methods:
- `dmv`: the call's fresh A into a B field;
- `dmvNew`: a `new A`, copied into `s`;
- `dmvM`: a fresh B through M and A into an A field.

It is recorded in `expected/emit-findings.txt` as `F6 g01-dead-move Application type mismatch`. Each outcome was derived by hand: 0, post
unchanged.

*Repair:* a store moves the root only where the stored local's access is `Via`, the decision of F5's repair. In `Translator.store`, filter
`heap.moved(st)` by `heap.access(st, p.name()) instanceof Heap.Via`; otherwise the value is the local's own (`array(st, p.name(), ...)`, the
projection's none). Do the same for liveness at `Flow` line 300, or have `Heap.moved` itself return nothing when `access` is `Own`. A live
move keeps the root: its stored local's path is the root with no step, at the root's type.

A scratch root with exactly that plant (two lines, `frontend/emit` compiled against the install) builds and runs `g01`'s three methods as
`models.txt` says, so the set prints `STALE`, and every other document of the set is unchanged (all ok), `c03-move` included.

**What did not break the repair** (built and run, each as derived; the dead arms from a variant parameter or a call's result):
- the narrowed fresh result returned from a dead arm (`dret`, the method's result type B: the live arm's fresh B);
- the narrowed variant itself passed to a writing callee (`bumpB(y)`);
- a K snapshot of a dead arm written three times in a loop, and read after it;
- a dead arm in an outline;
- the JDK row `Arrays.fill` on B's array in a dead arm;
- a dead arm injected back into S and narrowed to A, then the fresh root moved into an A field. The path has its view there, and the
  types agree.

The outcomes: 0 with the post-state unchanged, and `{"bk":{"x":0},"bw":[0]}` for `dret`. Before the repair, the set held F5's six forms
and the same-name field (round 2).

**Fixtures filed this round** (all in `tests/fixtures/review/M6-T4b/`, run by its `run.sh`).
- `expected/emit-findings.txt`: F5's `f01-dead-arms` and `f02-dead-same-name` removed (repaired by `bc336339`); F6's line added.
- `tools/docs4b.py` part G: `g01-dead-move` (`r.HB { b : B }`, B's constructor, `mkB`, the three methods), with three model runs.
- `expected/judge.txt` re-pinned. The 18 lines added are `g01`'s, and no earlier line changed. The repair moved no line: the checker's
  answers were the pin byte for byte before part G.
- `run.sh` and `README.md`: part G in the wording; no check changed.
- `expected/findings.txt` unchanged: `b03` and `b03c` stay recorded as waiting on M6-T1e's KN4, as round 2 left them.
- **The set alone on `8648d932`: all ok**, 37.1 CPU s (user 31.4, sys 5.7), wall 19.7 s, 1-minute load 7.9. Its notes are `M6-T1e`
  `b03` and `b03c`, and F6 `g01` (lake).

**Observations.**
- O16. The repair note's "stores discard their unreachable result" holds for a store's base, not for its value when that value is a move:
  that is F6.
- O17. The repair's soundness rests on KS7's first form, as its comment says: no root and no reference field has a node type. M6-T4e
  makes a node a parameter, result or field type. Then a live narrowing of a node-typed root (`x : A := p` with `p : S`, proved) has no
  view by this test, because S is not A and A is no node. So `access` would give `Own` on a live path, and a write through `x` would not
  reach the root. That task has to replace the test (for example, by the variant the proved narrowing names), not only widen the types.
  Nothing on this branch reaches it.

**For the person.** Round 3 rejects on one finding, F6. It is no soundness gap, no wrong model and no regression of F5's repair: an
accepted method whose package does not build, in a shape no execution runs, that the lifter writes once M6-T4c activates trees. Its repair
is two lines, which a plant shows correct against the whole set. The rule gives `rejected (three rounds)`, and a fourth round is yours to
allow.

**Next** (if a fourth round is allowed). The builder repairs F6, edits nothing under `tests/fixtures/review/`, and runs the module tests and
the set alone: `g01` prints `STALE`. Then the gate on lane T and a request for round 4, which removes F6's line.

## Builder request for round 3 (2026-10-20, lane T)

Review requested over `main...M6-T4b`, after F5 repair **`bc336339`**.
Main `6c5698e0` merged cleanly at `7e2fc13e`; separate rule-5 reading
`675641f0` found no restored deletion. F1 to F4 remain closed by
round 2. Both earlier rounds and every reviewer step are retained below.

**F5 repair.** `ObjectTypes.hasPathView` checks the whole path from its
concrete root. `Heap.access` uses the existing unreachable snapshot form
when the sibling path cannot exist at that root's type. Liveness and
emission use the same access decision, so dead reads, stores and call
write-backs neither descend through a sibling field nor reconstruct the
concrete root at a sibling type. No checker rule, path equality or
boundary changes. Invariant, spec reading, module regressions and
planting: `docs/notes/m6-t4b-repair-round3.md`.

The unchanged `review/M6-T4b` alone **PASS, exit 0**, W16.721 s,
CPU25.290 s: `f01-dead-arms` and `f02-dead-same-name` both print
**STALE**, no FAIL, every package builds and every outcome agrees.
95 documents, 247 expectations; 63 valid documents canonicalize byte
for byte; all 12 + 41 model outcomes correct. b03/b03c remain the two
independent nullable-refinement notes assigned by round 2. The builder
has not removed the two F5 expectation lines; that remains the reviewer's.

One foreground `make gate` on `675641f0`: **PASS, exit 0, total ok**,
all **125 check rows / 101 review sets ok** (22 memoized), W514.6/600 s,
limit1800 s, raw C1584.7, f1.00, judged1581.5/2400 CPU s, Q4/1.
No cap or wall-limit failure, cancellation or rerun. This task's row:
W28.2 s, C27.3, f1.13, judged24.1 CPU s; both F5 lines STALE there too.
The earlier unrelated review-set blocker is green. The passing F5 module
and planting records from S1 are retained, not repeated. Required item
11 root command and T0/hook passed for the separate rule-5 commit;
after the final STATUS edit, the root command passed once (W0.611 s),
and ordinary T0 passed (W6.2 s, judged7.3/240 CPU s). The unchanged
normal hook still decides the commit.
Full table, output, resources and commit checks:
`docs/notes/m6-t4b-round3-lane-t.md` and its artifact directory.

Implemented sections: PLAN 3 and 6–8; docs/ir-spec.md 2.6.1, 3.2.4,
3.3, 4.1, 6.1, 10f; docs/ownership.md 3.1, section 4 (Paths, Join,
Uses), section 8 item 7; docs/naming.md, Closed class trees (The test,
Projection). No producer or activation. **Its affected deep is a stack's
(M6-W<n>)**; no affected deep ran here. The round-3 verdict and the
operator's merge remain pending.

## Round 2 (reviewer, 2026-10-19, on `12371e95`, range `main...M6-T4b`): rejected, F5

Read on lane L1 (nproc 2, cpuset `8,10`), against M6-T4a's text as `main` has it (`53511791`, the merge base; the branch changes no
line of `docs/ir-spec.md`, `docs/ownership.md` or `docs/naming.md`). The repair is `d515b955` (`Exprs`, `MethodAnalysis`, `PathStep`,
`Heap`, `Translator` and their module tests); `12371e95` records it. The builder's gate on `12371e95` failed at one row outside this
task, `review/M6-P1-f1-p7` (in triage as M6-flake4); by the person's instruction it is not part of this round, and round 2 ran the set
`review/M6-T4b` alone.

**The property** (round 1's, for what the repair touches). A test reads a tag and nothing else, so its operand is no use (ownership 3.1;
section 4, "Uses"); a field step is the field's name (section 4, "Paths"); and every method that the checker accepts gets a model that
builds and gives every test, injection, projection and write-back 4.1's meaning. That includes an arm that no execution reaches:
naming's "Projection" gives such an arm's narrowing a final none that "is never used on an execution".

**The repairs, read against round 1.**
- **F1: closed.** `Exprs.forEachTag` and its `use` are gone (`MethodAnalysis.alens`). `b01` and `b02` are accepted with `reads=[]`.
  So is `a44`'s helper `n` (a test in a loop over a two-path local, then a narrowing that copies the unusable binding, which nothing
  uses): that is the text's answer, and the pin is where it showed. Built and run now (`c07-repairs`: `tm`, `t2`, `loopTwo`): the
  outcomes are the text's.
- **F2: closed in the checker.** `PathStep.Field` is its name. `b20` is accepted with `reads=[a]`. `c07`'s `join` (b20 with a write
  before the read) builds and runs right. The same repair took the declaring class out of the emitter's descent too, and that is F5.
- **F3 and F4: closed.** `Heap` types an assign-call root by the callee's return (or by the JDK row's return), and `Translator` keeps the
  unconverted result in the root. `c03` to `c06` build and run as `models.txt` says. Further shapes in `c07`, all right: a value variant
  of the mixed tree returned into a node local; a result into the intermediate node M, injected into S and narrowed from both; a writing
  callee's fresh result moved into `h.a` and read back.
- **b03: waits for M6-T1e; no finding against M6-T4b.** With F1 repaired, `b03`'s reasons are `NULL_ELEMENTS` at line 6 (`check.nonnull
  x`) and line 7 (the field read through `x`), and none at the test (line 4) or the narrowing (line 5). The control `b03c` has no tree
  construct (`x` is `a` or `null`, then the check and the read) and gives the same two reasons. The text that accepts `b03` is ownership
  section 4: "Uses" ("A preceding `check.nonnull` refines it first") and "The two null refinements" (KN4 (b)). The same section's
  "Handoff of the existing NULL_ELEMENTS rows" gives that code to M6-T1e ("It implements `M(p)`, groups, both refinements, ..."), and so
  does `plan/M6-tasks.md`, M6-T1e ("`frontend/own`: KN4 (a) to (d): ... the refinement at `nullcmp` and `check.nonnull`"). M6-T4b's work
  list names no refinement. What M6-T4b owes `b03` holds: the test is no use (F1) and the narrowing copies the binding (3.1), and the pin
  shows the reasons at lines 6 and 7 only. Both lines are recorded as `M6-T1e` in `expected/findings.txt`. They stay recorded and are
  never repinned to pass. When M6-T1e's refinement makes them agree, they print `STALE` (the set stays green, below), and M6-T1e's
  reviewer step removes them.

**F5. A dead sibling arm, two steps down: the emitter descends a path by the root's concrete class, so a field that only the sibling
variant declares stops `achates lean` with an internal error (no package for the whole document), or fails `lake build`.** The repair of F2
took `PathStep.Field.declaringClass` out of `Translator.descent` too (lines 536 to 553: `viewTypes.add(type)`, then
`type = objects.fieldType(((Ir.ClassType) type).name(), f.name())`). Round 1's O10 said that only a node-typed root needed the class. That
was wrong: the class also gave a dead arm its view.

The shape:
- the root's class is A: a variant parameter, a field `h.a` of a parameter, or a call's result, which F3's repair types by the callee's return;
- `s : S := <root>`, then `if (test(B, s) != 0) { y : B := s (narrowed); kk := y.bk; ... kk.x ... }`, where B declares `bk` and A does not.

The test is false on every execution (`s` is an A). So by naming's "Projection" the arm's narrowing is none and never used, and every
outcome is the live arm's. The checker accepts: section 5 judges the arm, which is not `⊥` (`reads=[a]`, and `writes=[a]` where the arm
writes). The JVM never runs the arm.

On the branch, `achates lean` exits 1 with `java.lang.IllegalStateException: internal: no field r.A.bk` (`ObjectTypes.fieldType`, line 93)
for each of:
- a read (`y.bk.x`);
- a write (`y.bk.x := 7`);
- an element store (`y.bw[0] := 9`);
- a call's write-back (`bumpK(y.bk)`);
- the same from a parameter, a field and a call-result root.

With an equally named field that A declares with another type (`A.k : [I`, `B.k : K`), `lake build` fails: "`#x` is not a field of
structure `Subtype`".

Sources that compile to this: kotlinc's `val s: S = mkA(); when (s) { is A -> ...; is B -> s.bk.x }`, and javac's
`S s = a; if (s instanceof B b) b.bk.x = 7;`. The lifter writes both from M6-T4c on.

Round 1's code was `frontend/own` and `frontend/emit` compiled from `2740c247` against the branch's install, in a scratch root. It built
and ran every one of these shapes except the write-back, which failed there too: "`#bk` is not a field of structure `A.«#T»`", F4's class
in a dead arm over a variant parameter, a shape round 1 did not try. So F5 is a regression of the repair, though one of its forms is older.

*Fixtures:* `f01-dead-arms` (six methods: `deadK`, `deadR`, `deadEl`, `deadWb`, `deadH`, `whenCall`) and `f02-dead-same-name`, in part F
of `tools/docs4b.py`. They are recorded in `expected/emit-findings.txt`: F5 `f01` with "internal: no field r.A.", F5 `f02` with "is not a
field of structure". Check 5 now also takes a recorded message at the `achates lean` step. The outcomes were derived by hand; each is
the live arm's:
- 0, with the post-state unchanged, for `deadK`, `deadEl` and `deadWb`;
- 0 for `deadR`;
- 2 (`h.a.n`) for `deadH`;
- 5 for `whenCall`.

A repair that fixes only the internal error leaves `f01` failing `lake build` (at `deadWb`) with another message, so the set stays red
until every form is repaired.

*Repair:* give each field step a view in which its field exists. Either:
- (a) convert to the class that declares the field, as the IR's field place names it at the statement (round 1's conversion; the
  checker's path equality stays names alone). The dead arm then reads none, and the model's arm throws where the JVM's arm never runs; or
- (b) treat a statement whose path names a field that the concrete class lacks, or declares with another type, as unreachable (the test
  that proves its narrowing is false on every execution), and emit it as the earlier unreachable statements are.

Either way, the live arm, `b20`'s join and `c07`'s `join` keep the concrete descent.

**Fixtures filed this round** (all in `tests/fixtures/review/M6-T4b/`, run by its `run.sh`).
- `expected/findings.txt`:
  - F1's `b01` and `b02` and F2's `b20` removed (repaired);
  - `b03` re-tagged `M6-T1e`;
  - `b03c` added (`M6-T1e`).
- `expected/emit-findings.txt`: F3's `c03` and F4's `c04` to `c06` removed (repaired); F5's two lines added.
- `tools/docs4b.py`:
  - `b03`'s statements carry lines 1 to 9, so the pin says where its reasons are;
  - `b03c` added;
  - part F: `c07-repairs` (14 methods, 10 runs, all passing), `f01` and `f02`.
- `expected/judge.txt` re-pinned. Five lines changed, all of them the repairs': `b01`, `b02`, `b20` and `a44`'s `n` are now `ACCEPT`,
  and `b03`'s reasons carry their lines. The rest of the change is the added documents (`b03c`, `c07`, `f01`, `f02`). No other line changed.
- `tools/Runs4b.java` runs the `achates run` calls of checks 3 and 5 in one JVM (`achates.cli.Main.commandLine()`, with `run.sh`'s
  limits). With part F the set cost 52.6 CPU s alone; with the driver it costs 41.4.
- **The pin's STALE rule.** `tools/judge4b.py` writes the STALE recorded methods to a list, and `run.sh` leaves their lines out of the
  byte-for-byte comparison on both sides. Every other line is compared, and so is a recorded method's own line while it still disagrees.
  Round 1's record promised that a correct repair would not turn the set red, and the raw pin comparison broke that promise: it is the
  blocker the builder recorded. The rule keeps it from recurring, and it also lets M6-T1e's repair of `b03` and `b03c` leave the set green.
- **Power.**
  - The set against round 1's `own` and `emit` (the scratch root) is red where each repair should be guarded:
    - `b01`, `b02`, `b20`, and `c07`'s `tm`, `t2`, `loopTwo` and `join` (the judge and the pin);
    - `b03`'s pin (`NULL_ELEMENTS@4` at the test);
    - `c03` to `c06` (lake);
    - `c07` (check);
    - `f01` (lake, at `deadWb`).
    `f02` prints `STALE` there (round 1's code built it).
  - Scratch copies of the set: a STALE recorded line whose pin line was altered is green with the note; `b03`'s pin line altered while it
    still disagrees is red.
- **The set alone on `12371e95`:** all ok, twice: 41.4 CPU s (user 33.1, sys 8.4), wall 26.9 s, 1-minute load 5.3; then the final form, 28.4 CPU s (24.1, 4.3), wall 18.1 s, load 9.5. Its notes are `M6-T1e`
  `b03` and `b03c`, F5 `f01` (lean) and F5 `f02` (lake). The reviewer plant texts on the changed sources still apply exactly once
  (M4-T1d, M4-T2b and M4-T16d, 64 edits), and no other set reads this set's files. The required root Gradle command passed in the
  foreground (exit 0).

**What did not break it** (in `c07`, all built and run):
- tests of an `M(p)` and of a two-path node local (outcomes 3 and 0, 1 and 2);
- `a44`'s loop test and its narrowing (1);
- a test after the variant was moved into a field (1);
- `b20`'s join, written and then read (3, post `w = [6, 2, 3]`);
- the mixed tree's value variant returned into a node local, with an owned dead arm that writes (-3);
- the result into M, injected and narrowed from S and from M (11);
- the writing callee's result moved and read back (8, post `k.x = 5`).

The dead arm through an equally named field of the *same* type (`A.k` and `B.k` both K) builds and runs (4): the descent goes through A's
`k` in an arm that never runs. `Heap`'s root typing moves no byte outside trees: an accepted method there has no unequal class flow (the
emitter's `convert` threw on one before the repair too).

**Observations.**
- O13. F4's repair note ("ordinary class fields and array fields use the existing path write-back at their proper types") holds for live
  paths. F5's `deadWb` is the same write-back in a dead arm, and it was red before the repair too.
- O14. `a44`'s `n` had no expectation of its own and moved with F1. The pin caught it, and the text agrees with the new answer.
- O15. Round 3 is the last round before the rule's `rejected (three rounds)`. A round beyond it is the person's to allow (R10 (c)).

**Next.** The builder repairs F5, edits nothing under `tests/fixtures/review/`, and runs the module tests and the set alone: `f01` and
`f02` print `STALE`, and `b03` and `b03c` stay notes. Then the gate on lane T and a request for round 3, which removes F5's lines.

## Builder repair continuation (2026-10-19, lane T): acceptance blocked

Diff range: `main...M6-T4b`. Repair commit: `d515b955`.
This records the continuation and preserves round 1's verdict; a round-2
request cannot yet be made.

- **F1 — `d515b955`:** dropped `Exprs.forEachTag` and its ownership `use`.
  b01/b02 print `STALE`. b03 still reports `NULL_ELEMENTS` at its later
  nonnull/field uses: the earlier checker does not yet implement the KN4
  maybe-null refinement planned in M6-T1e. Narrowing still copies its binding
  as the text requires. The requested tag-use removal is implemented; b03's
  independent dependency remains recorded.
- **F2 — `d515b955`:** field steps are names alone, and b20's join is the
  exact `Ref((P(0), .w))` (module regression). The emitter follows field types
  from concrete roots rather than attaching a class to ownership-path steps.
  The reviewer's b20 line prints `STALE`.
- **F3 — `d515b955`:** assign-call roots have the callee's concrete return
  type, and retain that unconverted result before injection into a node
  local, including calls that also write an argument. c03 builds, runs with
  the specified post-state, and prints `STALE`.
- **F4 — `d515b955`:** the same concrete-root repair makes ordinary class
  fields and array fields use the existing path write-back at their proper
  types. All three recorded packages build and run, and print `STALE`.

The implemented sections remain PLAN 3 and 6–8; ir-spec 2.6.1, 3.2.4, 3.3,
4.1, 6.1 and 10f; ownership 3.1 and section 4 (Paths, Join, Uses); naming,
Closed class trees (The test, Projection). No normative text, assumption,
fixture, review set or comparison changed.

Validation on lane T (4 CPUs, `0,2,4,6`, Q4/1, 7 GiB, sequential commands):

- Five-module tests pass: 1,620 tests, zero failures/errors/skips, including
  generated-package regressions for fresh moves, ordinary class/array field
  writes by callees, the JDK fill row, and a writing callee's fresh result.
- `review/M6-T4b` alone: exit 1, W15.338 s, CPU23.696 s. Its expectation
  judge has 214 holding, one recorded disagreement and three stale lines,
  zero unrecorded failures; part E builds/runs the F3/F4 packages. The sole
  FAIL is run.sh's unconditional comparison with the old raw judge pin:
  the intended F1/F2 repairs change four rejected-method lines to accepted.
  The STALE logic does not cover this comparison. A reviewer compatibility
  step must address the pin; it was not repinned by the builder.
- Selected planting (all 37 java-patches touching changed sources): exit 0,
  W440.080 s, CPU1375.043 s. All apply/compile, 34 change the dump; three
  retain the earlier committed not-applicable result. No new broken plant
  and no patch port.
- Once-only foreground gate: **exit 2**, W270.2/600 s,
  C854.6/f1.02 = judged834.6/2400 CPU s, limit1800 s. The sole failed row is
  the unrelated `review/M6-P1-f1-p7`: `batch sigquit` gives all five correct
  rows, no crashes/timeouts, but diagnostics lack `java.lang.Thread.State`.
  Gradle build and two review rows cancelled; later sets, this one's
  included, did not run. This is not a budget-only failure; no gate rerun.
- Required foreground root Gradle command passed (W154.290 s, then an
  incremental W0.453 s after final STATUS wording); foreground make t0 and
  the repair commit's unchanged normal hook passed. No affected deep ran;
  the task's affected deep remains in a stack as already directed.

Current state: Tasks in progress, with the exact blockers. The old Done
line moved to Earlier branch validation. Full table, logs, resource/load
samples, patch selection, source fingerprint and triage run-record patch:
`docs/notes/m6-t4b-repair-round2.md` and its artifact directory.
Earlier rounds and every reviewer-step record follow unchanged.

## Round 1 (reviewer, 2026-10-19, on `2740c247`, range `main...M6-T4b`): rejected, F1 to F4

Read on lane L1 (nproc 2, cpuset `8,10`), against M6-T4a's text as `main` has it (`53511791`, the merge base; the branch changes no
line of `docs/ir-spec.md`, `docs/ownership.md` or `docs/naming.md`). The request's acceptance gate (`0699761a`, all 122 rows ok) is the
builder's; round 1 ran the set `review/M6-T4b` alone, all ok with the four recorded disagreements (36.1 CPU s, 1-minute load 4.3).

**The property.** A document's marked records are exactly the nodes of its closed trees (2.6.1, V1 to V6); `test` and `narrow: true` are
3.2.4's and 3.3's forms with 6.1's must-analysis proved; the checker types a variant by the final-class rule and a node as a type of locals
only, a test reads a tag and nothing else, a narrowing copies the same reference under the earlier rules (ownership 3.1, section 4); and every
method the checker accepts gets a model that builds and gives every test, injection, projection and write-back 4.1's meaning: the same JVM
object through a more precise type, no allocation, the variant preserved (naming, "Closed class trees").

**F1 and F2 (the step's, read first): unchanged, still findings.** The branch has not changed since the step (`2740c247` adds records
only); `expected/findings.txt` still disagrees on all four lines (`b01`, `b02`, `b03`: `NULL_ELEMENTS`/`AMBIGUOUS_PATH` at a test's operand,
`frontend/own/.../MethodAnalysis.java:326`, `Exprs.forEachTag` → `use`; `b20`: `AMBIGUOUS_PATH` at the join of `x.w` and `y.w`,
`MethodAnalysis.fieldStep` at 838 and `PathStep.Field`'s equality). The text is as the step read it, so both stand.
*Repair of F1:* a test's operand is no use (drop `Exprs.forEachTag`'s `use`; the emitter already reads the local's own value, naming
"The test"), so `b01` to `b03` are accepted with the step's reads; or the text's owner adds the test to section 4's "Uses" and says where `M(p)`
is admitted at it. *Repair of F2:* a field step is its name (section 4, "Paths"), so `b20`'s join is `Ref((P(0), .w))`; the view the
declaring class gives the emitter is needed only for a node-typed root, which O10 removes; or the text's owner writes the class into the step.

**F3. A node-typed fresh root moved into a field: the stored value is the node's inductive, not the variant; the package does not
build.** `frontend/emit/.../Heap.java:136` types the allocation root of an assign-call by its target local, so `s : S := call mkA()` makes a
root of the node type S. A narrowing `x : A := s` (proved) and `store h.a := load x` (h a parameter of a final class `H { A a }`) is a move of
that fresh root (ownership 4, the move), which the checker accepts (`writes=[h]`). `Translator.java:708` writes the moved value as the root's
variable, `Option r.S.«#T»`, into `putfield` of a field of type `Option r.A.«#T»`: `lake build` fails, "Application type mismatch ... `#A0`
has type `Option S.«#T»` but is expected to have type `Option A.«#T»`". By 3.3 and naming's "Projection" the narrowed local is the same object
as an A, and the move stores that object; the outcome is `ok 1` with `h.a` the fresh A (`{"n":0,"k":{"x":0},"w":[0]}`). The shape is lifted
code once the lifter types a slot by L30's join, e.g. `S s = b; s = mkA(); if (s instanceof A a) h.a = a;`.
*Fixture:* `c03-move` (part E of `tools/docs4b.py`), recorded in `expected/emit-findings.txt`; check 5 requires its package to fail with
that message until the repair. *Repair:* the moved value is the local's view, converted from the root's type to the slot's (the projection
`array()` already writes for a value that is not moved), or the root of an assign-call is typed by the callee's return (the variant), so that
no root has a node type (see O10).

**F4. A call that writes through a local of another type under a node-typed root: the write-back applies `putfield` to the node's
inductive; the package does not build.** Same root as F3; `x : A := s` (proved), then `kk : K := x.k` (an owned final class) or `w : [I := x.w`,
then a call that writes it: a lifted `bumpK(Lr/K;)V`, a lifted `fill([II)V`, or the JDK row `java.util.Arrays#fill([II)V`. The checker accepts
each (`reads=[]`, `writes=[]`: the root is fresh). `Translator.writeBack` (730) takes the reconstruction (`ascendReference`) only when the
written local's own type is in a tree; for K or `[I` it falls to the ordinary branch, whose `parents` descent (742) of a one-step path keeps the
root's node type, so `putfield` of `k` (or `w`) meets `Option r.S.«#T»`: "`S.«#T»` is not a structure". By naming's "Projection" ("uses the
existing field/path write-back with a further reconstruction of that root's same variant case") the write-back goes into the A and the A back
into its case; the outcomes are `ok 1`, `ok 6`, `ok -6`. A store through the same locals (`stK`, `stW` in `c02-roots`) and a call writing the
narrowed variant itself (`wbA`) build and run right: only the call write-back of a local whose type is not a tree's misses the view.
*Fixtures:* `c04-wb-field`, `c05-wb-array`, `c06-wb-jdk`, recorded in `expected/emit-findings.txt`. *Repair:* decide the reconstruction by
the descent (the path's views), whatever the written local's type, or type assign-call roots by the callee's return (O10).

**Fixtures filed (all in `tests/fixtures/review/M6-T4b/`, run by its `run.sh`).**
- `tools/docs4b.py` part D (five documents, judged by check 2 as before): `d01-node-ctor-call` (a variant constructor calling its node's
  constructor: `UNKNOWN_EXTERNAL:r.M#<init>()V` at the call, 6.1; the node constructor `UNSUPPORTED_TYPE:Lr/M;`), `d02-alias-store` (a
  narrowed borrowed parameter stored: `ALIAS_STORE`), `d03-move-twice` (the node-typed fresh root moved twice through one narrowing:
  `ALIAS_STORE`), `d04-cw-outline` and `d05-cw-unreachable` (the only test in an outline, and after a `Null` local's check: `closed_world`,
  section 8's "anywhere in the activation (including unreachable statements ...)"). All hold on the branch.
- Part E and check 5: `c02-roots` (28 methods, 18 runs of 24 outcomes, all as the text gives them) and F3's and F4's four documents.
  `models.txt` holds document, method, input and outcome, each derived by hand from 3.3, 4.1 and naming's section.
- `expected/judge.txt` re-pinned: 148 lines added for the ten documents, no earlier line changed. `expected/emit-findings.txt` new.
- A recorded line that now agrees is `STALE`: printed, not a failure, in both judges (`tools/judge4b.py` for `expected/findings.txt`, check 5
  for `expected/emit-findings.txt`), where the step had it fail. A builder may not edit `expected/` (CLAUDE.md), so a correct repair must not
  turn the builder's gate red, as the step's four helper blockers did; the reviewer's next round removes each stale line before any approval.
- Power, on scratch copies of the set: F3's line removed, `c03-move` fails ("lake build"); a line naming `c02-roots` added, check 5 prints it
  `STALE`; a line naming `b15-flows-ok` (which holds) added, the judge prints it `STALE` and counts 216 holding, 4 recorded, 1 stale.

**What did not break it** (in `c02-roots`, all built and run): a node-typed call-result root written through one narrowing and read
through another (both ends of the `int` range); a store through its K part and through an element of its array part, with `alen`; a fresh K
moved into it; the narrowing returned and its array part returned; the narrowed variant passed to a writing callee; a callee that writes its
argument and returns the fresh A; the call in a loop (a new object each pass); tests as an index, a stored value, a call argument, a switch
selector and a shifted operand; a node local's `check.nonnull`, a test in a loop's exit, a `nullcmp`, and a narrowing with a write in an
outline; a variant field of a variant two levels under the node-typed root (`i.A.b.c`); `b08`'s mixed tree (an owned node narrowed to a
value node, injected back, narrowed again); two empty variants told apart; kotlinc's exhaustive chain with its default
`throw kotlin.NoWhenBranchMatchedException` (`JExn.sub` with the exact name, thrown for the null subject). No Lean warning in any package.
The validator held on every new document (ten valid, as written); the must-analysis read as in the step (O6).

**Observations (no fixture, no finding).**
- O1 to O7 of the step stand as written. O3: `c02-roots`'s mixed tree runs right through the value node `x.M` inside the owned `x.S`.
- O8. Cost: `TypeClasses.classify`'s node pass (`TypeClasses.java:125`) walks, for each marked record, every record's root, so it is cubic in a
  chain tree's depth: `achates check` takes 0.4 s at 100 levels, 1.1 s at 400, 5.2 s at 800, 40.5 s at 1,600 (the validator 0.4 to 0.7 s).
  No hierarchy on record is near that deep; computing each record's root once would make it linear.
- O9. Cost: once one narrowing passes the structural check, `NarrowingValidation` analyses every lifted method of the document
  (`IrValidator.java:61`), not only those with a narrowing; correct, and the cost grows with the document at the activation.
- O10. For the repairs: the assign-call root of F3 and F4 is the only root of a node type (a parameter cannot be a node, a `new` root has the
  allocated class, statics of object types are refused, a frozen root is an array), and it is also the only reason for `PathStep.Field`'s
  declaring class (the view of a node-typed root, `Translator.descent`). Typing that root by the callee's return removes both F3 and F4 at
  once and leaves field steps their names alone, as section 4 says (F2).
- O11. A nullable parameter is `V-FLAG-1` on this branch, so kotlinc's `s != null && s is A` on a nullable variant parameter has no document
  here yet; with F1 repaired it is the null test's refinement, then the test.
- O12. A statement after one that cannot complete normally is `V-BODY-1`, so section 8's "unreachable statements" are statements after a
  `Null` check or in a branch no execution takes (`d05`), never dead code in an array.

**Next.** The builder repairs F1 to F4 (or the text's owner amends ownership section 4 for F1 or F2), edits nothing under
`tests/fixtures/review/`, runs the gate on lane T (the set stays green; each repaired line prints `STALE`) and requests round 2, which
removes the stale lines and judges the repair.

## Builder request for round 1 (2026-10-19, lane T)

Review requested over `main...M6-T4b`, with the final acceptance gate on
`0699761a` and main at `53511791`. Implementation commits: `73c191bd`
(the class records and validator) and `b2b41f18` (test/narrow validation,
ownership and Lean emission). This continuation changes records only.

The change implements PLAN 3 and 6–8; `docs/ir-spec.md` 2.6.1, 3.2.4,
3.3, 4.1, 6.1 and 10f; `docs/ownership.md` 3.1 and section 8 item 7's
closed-tree trigger; and `docs/naming.md`, “Closed class trees”. There
is no producer or activation yet, and no golden moves.

Acceptance: the five-module tests PASS (1,618 regular tests, zero
failures/errors/skips) and all eight R6 planting paths PASS, retained
from `docs/notes/m6-t4b-lane-t.md`. The once-only foreground final
`make gate` PASS, exit 0: all 122 check rows / 99 review sets ok
(40 memoized rows), W350.3/600 s, judged CPU952.1/2400 s, f1.00,
Q4/1; no cap or wall-limit failure. The four earlier blocked review
rows all pass. Full table, output and resources:
`docs/notes/m6-t4b-gate-final.md`. No affected deep ran here:
its affected deep is a stack's (M6-W<n>), as the person directed.

All reviewer-step records below are retained verbatim as history.
**F1 and F2 and their pins remain unchanged for round 1; read them first.**
This request claims completion of the builder's validation and handoff,
not reviewer approval. The earlier red-gate records below are superseded
by the final passing gate, with their evidence preserved.

## Reviewer step before round 1 (reviewer, 2026-10-19): the sets brought to the change; two findings for round 1

Not a round and no verdict on the code (`plan/M6-tasks.md`, "Every task", "A reviewer step before round 1"; M6-T4b's section:
`review/M4-T16c` and `review/M4`'s kotlinc parts). The change is `73c191bd` (the IR's records, validator and schema), `b2b41f18` (the
checker and the emitter) and `b65170bc` (the lane-S record), read against M6-T4a's text as `main` has it at `926fb3e0`
(`docs/ir-spec.md` 2.6.1, 3.2.4, 3.3, 4.1, 6.1, 10f; `docs/ownership.md` 3.1; `docs/naming.md` "Closed class trees"); the branch changes
no line of those files. Lane T (nproc 4, cpuset 0,2,4,6), every set run alone.

**The property the sets must hold.** A document's marked records are exactly the nodes of its closed trees (2.6.1's rule as V1 to V6),
`test` and `narrow: true` are 3.2.4's and 3.3's forms with 6.1's must-analysis proved, the checker types a variant by the final-class rule
and a node as a type of locals only (3.1), a test reads a tag and nothing else, a narrowing copies the same reference under the earlier
rules, and the model gives every test, injection, projection and write-back 4.1's meaning. Until the lifter writes the mark (M6-T4c),
no compiled program carries a `sealed` record, a `test` or a `narrow`, so no golden and no pin of a product answer moves on this branch;
the sets' own readings are read against the text where the text now says more.

**1. `review/M4-T16c`** (the leaf rule; `KShapes.kt` and `Shapes.java` hold a `sealed class`). Alone: 0 failed, 7.4 CPU s. Its pins:
`kinds-kotlinc.txt` has `kshapes/KSealed kind=abstract` (flags 0x0421) with `KSealed$A kind=final super=kshapes/KSealed`;
`kinds-javac.txt`/`kinds-ecj.txt` have `shapes/Sealed kind=class` (0x0020, not abstract) with `SealedA final`. 2.6.1 adds no `kind`
(the mark and the list are two further members), so every kind line stays as it is; the javac/ECJ `Sealed` is no candidate (not
abstract), the kotlinc one is a candidate the activation will mark. `tools/leaf16.py`'s type-class reading (a final class whose
`super` is not `java.lang.Object` is open) is right on every input of the set (unmarked documents and the prototype, which reads no
mark) and is not extended: 3.1's variant rule needs the mark, which no document of the set carries. Nothing to change.

**2. `review/M4`, the kotlinc parts** (`KRejects.kt`, `KAccepts.kt`, `KShare.kt`). Alone: 0 failed, 5.6 CPU s. The one sealed pin is
`KRejects.kotlinc.txt`: `review.KRejectsKt#useSealed(Lreview/KRSeal;)I REJECT UNSUPPORTED_TYPE:Lreview/KRSeal;`. The class file
(javap of the fixture store's `KRSeal.class`): `ACC_PUBLIC|ACC_SUPER|ACC_ABSTRACT`, `super_class java/lang/Object`,
`PermittedSubclasses [review/KRSeal$A]`, one instance field `n`; `KRSeal$A` is `ACC_FINAL`, super `KRSeal`, public. So at the
activation `KRSeal` is a candidate whose tree is closed and it becomes a node; the pin stays all the same, twice over: a node as a
parameter is `UNSUPPORTED_TYPE:<descriptor>` (3.1, the first boundary rule, KS7), and a node that declares an instance field makes
every node of its tree open (3.1, "Nodes"). `KAccepts` and `KShare` hold `open class` leaf cases and data classes, no sealed class:
unchanged. The two `instanceof` pins (`KRPair#equals`, `KAPt#equals`) are M6-T4a's F1 and do not move (their classes are in no tree).

**3. Other sets.** `git grep` of `tests/fixtures/review` for `sealed`, `PermittedSubclasses`, `instanceof` and `checkcast`: the
hits are Java tools using the keyword, Lean `sealed def`s, M5's class-file probes (CF4 pins of the attribute below 61, image-sealed
platform classes), M5-T2c's `R1#inst` (an `instanceof` refusal of step 1 beside a step-4 reason: no tree, unchanged), M5-T1b's reading
of the schema resource (the `store` places only) and `review/M6-T4a`. That set is the one the change could move: its `run.sh` runs
`bin/achates validate-ir` on `ir/cycle.json`, two unmarked records each other's `super`, and its round-3 note said the step of M6-T4b
moves the document to the patch tables once the validator rejects it. The approved text keeps it valid ("An unmarked `super` cycle
remains the earlier document's"; V6 reads the chain "through marked records"), the branch does (alone: ok, 15.3 CPU s), and the
marked form of that cycle is 10f's V6 patch and this set's `a12-v6-two-cycle` (both nodes listed by their super, so V5 holds of both
and only V6 refuses). Nothing moves.

**4. The new set, `tests/fixtures/review/M6-T4b/`** (`reads`: `cli`, `path lean/`; 12.1 CPU s alone). `tools/docs4b.py` writes 81
hand-written documents over the spec's `m6-tree` with the reviewer's expectation for each from the text; `tools/Judge4b.java` runs
the product's validator, reader, writer and checker over them in one JVM; `tools/judge4b.py` reads the 152 expectations, with the
recorded disagreements of `expected/findings.txt` and the pin `expected/judge.txt`; check 3 runs one accepted document of ten
methods through `check`, `lean`, `lake build` and `run` on twelve inputs against outcomes derived by hand from 4.1 and naming's
section (`README.md`). The result: 148 expectations hold, 4 are the two findings below, and all twelve model outcomes are the
text's (the write through one narrowed alias read through the other, the dead sibling arm, the tags, null through two injections,
the S→M→A chain, the intermediate node, the variant preserved after a write, an array field through two narrowings, a loop, the
other variant). M6-T4a's N5 is `a02-reach-list` (r.B reached only through r.S's list: valid) beside `a03`/`a04`; its N7 is
`b04-aliases`, `b05-dead-sibling`, `b06` to `b12` (the kinds of seven trees), and the model's `aliases`, `dead`, `rewrap`, `arr`.

**F1. A test's operand is judged as a use; the text lists no such use.** `frontend/own/Exprs.forEachTag` feeds every local under a
`test` to `MethodAnalysis.use`, so a test on a maybe-null local reports `NULL_ELEMENTS` and one on a two-path local
`AMBIGUOUS_PATH`. `docs/ownership.md` 4, "Uses", names the occurrences the checker judges (the array of a check, a base, a store's
value, a `return`, a call's reference arguments, the argument of a `nullcmp`) and `test` is not among them; 3.1 says "A test reads the
tag, not fields; it introduces no root, borrowed path or summary write"; 3.2.4 and 4.1 give 0 on null without reading the object. The
emitter reads the local's own value for a test (naming, "The test"), so no path is needed. By the text these are accepted:
`b01-test-maybe-null` (`s` is `a` or `null` by a branch, `return test(B, s)`: the JVM's `instanceof` on a possibly-null reference),
`b02-test-two-paths` (`s` is `a` or `b`), `b03-narrow-maybe-null` (the narrowing copies `M(p)`; `check.nonnull x` refines it before
the field read; reads `[a]`). The branch rejects all three. The shape is kotlinc's `if (s is A)` on a `S?` local, javac's
`s instanceof A` after `S s = c ? a : null`. If the text's owner means a test to be a use, 3.1 or section 4 must say so and say where
`M(p)` is admitted at it; as written, the pin is the text's and the change refuses what it accepts (a coverage cut, not a soundness
one). Recorded in `expected/findings.txt`.

**F2. A variant's field step carries its declaring class, so two equally named fields are two paths; section 4 says the name is
enough.** `PathStep.Field` gains `declaringClass` for a field of a class in a tree (`MethodAnalysis.fieldStep`), and `Field`'s
equality includes it: `b20-same-name-join` (`w = x.w` under `test(A, s)`, `w = y.w` under `test(B, s)`, both narrowings of one `s`
copied from `a`, then `alen(w)` after the join) is `AMBIGUOUS_PATH` on the branch. Section 4, "Paths": "A step `.f` is the name of a
field: the child of an object node has one declaring class, so the name is enough"; "Join": a path is the same as another when the
root and the steps are the same, "field names". By the text both reads are `Ref((P(0), .w))`, the join is usable and the method is
accepted with reads `[a]`. In this first form every root is a variant (no node parameter, result or field), so the premise holds for
every live path and the extra class distinguishes only a dead arm's view from the live one; the branch's answer is the conservative
one, and the text's owner may prefer to write the class into the step (the sentence's premise fails once a node can be a root,
M6-T4e). As written, pin and change disagree. Recorded in `expected/findings.txt`.

**For round 1 (observations, no fixture).**
- O1. A static method declared on a node (`r.M#h()I`) is refused `UNSUPPORTED_TYPE:Lr/M;` by an owner check; 3.1's sentence gives the
  `this` reason, which a static method lacks. The refusal is the text's ("No method declared on a node is accepted"); the detail is
  the implementation's choice.
- O2. The dead sibling write lists `writes=[a]` (`b05`; the model's `dead` returns `post:[a]` unchanged): W holds what the method may
  write, and the checker does not know the arm is dead. Consistent with section 5.1; worth a sentence in the round if the activation's
  differential compares `post` by the manifest's `writes` on both sides (it does).
- O3. A node's kind is decided by the variants below that node: in `b08` (`r.B` owned directly under the root, `r.A` a value under
  `r.M`) `r.M` is `VALUE` and `r.S` `OWNED`. 3.1 says "If all variants are value classes" without saying of the node or of the tree;
  the question is for the text's owner, and in the first form only locals carry a node's type.
- O4. `new` of a node (`b24`) is refused by the existing `V-NEW-2` (an abstract class), so no hand-written document reaches the
  emitter's missing zero object. `V-CLS-2`'s reach through `permitted` holds (`a02`); an unlisted final subclass of the root that no
  method names is unreached and refused (`a04`), named by a parameter it is valid and open (`a05`).
- O5. The writer's canonical form holds on every valid document (49): `sealed` then `permitted` after `fields`, `narrow` after `value`
  and before `line`, re-validates and reads back equal; a reader accepts the members in any order (`a54`, `a55`, section 9).
- O6. The proving edges: every constant and operand order of `a26` to `a35` is read as 6.1's two-value rule says (`1 == test` and
  `0 < test` prove on T, `1 > test` and `test == 2` prove nothing); the early return and throw (`a36`, `a37`), the meet of two proving
  edges (`a38`), a fact of M against a narrowing to A (`a39`), the S→M→A chain (`a41`), loops with one and two breaks (`a44`, `a45`),
  the copying back edge (`a46`), the outline after a meet (`a47`) and the tested copy (`a48`, `a49`) all agree with the text.
- O7. `closed_world`: the test's method and its caller list it, a method with only a node local does not (`b18`); a node's method
  selected through a variant is `UNKNOWN_EXTERNAL:<id>` (`b19`); a narrowed owned value returned is `ALIAS_RETURN` (`b21`); a value
  variant written outside its constructor is `NULLABLE_FIELD` (`b22`).

**What did not break it.** The 55 validator documents of part A (V1 to V6 in shapes the 10f table does not use, the SYN pair, the
test forms, the narrowing forms and edges), parts B's kinds of seven trees and the first boundary, and the twelve model runs:
every answer but F1's and F2's four is the text's. The `lake build` of the emitted package prints no warning.

**Next.** The builder's R6 planting check, gate and affected deep on lane T, then its request here (`status: requested`); round 1 reads
F1 and F2 first. A repair that makes the product agree removes the finding's line from `expected/findings.txt` (the judge then fails on
a stale line). Record of the step's runs: M4-T16c 7.4, M4 5.6, M6-T4a 15.3, M6-T4b 12.1 CPU s, each alone, 1-minute load 1.5 to 3.0.

## Builder lane-T continuation, 2026-10-19: acceptance blocked before the round-1 request

Diff range remains `main...M6-T4b`; implementation sections are PLAN 3, 6–8,
`docs/ir-spec.md` 2.6.1, 3.2.4, 3.3, 4.1, 6.1, 10f, `docs/ownership.md` 3.1,
and `docs/naming.md`, "Closed class trees". Main `53511791` merged without conflicts;
rule 5's reading is committed at `d174735c`. Foreground root command, five-module
tests and all eight R6 planting paths passed. The one gate on `d174735c` failed
at `review/M2-T1e`: the shared `review/M2-T1d/tools/Blocks.java:419` exhaustive
`Ir.Expr` switch lacks `Ir.Test`. The gate cancelled Gradle build, generated-code
build and `review/M2-T3b`; later checks did not start. This is a reviewer-helper
compatibility blocker; no fixture was edited. The reviewer step above and its
F1/F2 pins are retained unchanged for round 1. The helper needs a reviewer step
before acceptance can finish; there is no round-1 request yet. Full table and
logs: `docs/notes/m6-t4b-lane-t.md` and `docs/notes/m6-t4b-lane-t/`.
No affected deep ran here: its affected deep is a stack's (M6-W<n>), per the
person's brief and decision M6-runs item 1(a).

## Reviewer step on the sets (reviewer, 2026-10-19, lane T): the IR's new node and members in the sets' exhaustive matches

Not a round and no verdict; F1 and F2 and their pins stay as recorded above for round 1. The builder's lane-T gate on `d174735c`
(`docs/notes/m6-t4b-lane-t.md`) went red in `review/M2-T1e`: `review/M2-T1d/tools/Blocks.java`'s exhaustive `switch` over `Ir.Expr`
has no arm for `Ir.Test`, so the shared helper no longer compiles against the branch's IR. The first step above ran only the sets the
task's section names; this one reads the IR diff of the branch for what a second reading can miss, and brings every such match to the
text. Lane T (nproc 4, cpuset 0,2,4,6, checked first), every set run alone.

**What the branch adds to the IR** (`git diff main...M6-T4b -- frontend/ir`, read against the text as `main` has it): one expression
kind, `Ir.Test(className, arg)` for 3.2.4's `test` (members `k`, `class`, `arg` in that order; type `I`; depth 1 plus the operand's);
one statement member, `Ir.Assign.narrow` for 3.3's `narrow: true` (after `value`, before `line`; `false` is not a spelling); two record
members, `Ir.ClassRecord.isSealed`/`permitted` for 2.6.1's mark (`sealed` then `permitted` after `fields`, both or neither). The old
constructors remain, so a tool that builds records is unchanged; a tool that matches, prints, orders or scopes by kind is not.

**The property the sets must hold.** Every exhaustive match of a reviewer tool over the IR's statement or expression kinds (a `switch`
over the sealed `Ir` families, an `instanceof` chain, a printer, a reading of section 9's member orders, a word list that decides which
milestone's reading a record belongs to) answers for the new node and members what the text says, and never answers for them as if they
were an older construct.

**The grep.** `git grep` of `tests/fixtures/review` for `case Ir.`, `instanceof Ir.`, every enumeration naming `multianewarray` or
`alen` as a kind (Java, Python, Lean, shell), the messages `unknown kind`/`no member order`, and readers of class records. Exhaustive
matches, and what each one now does:

| Tool | The match | Brought to the text |
|---|---|---|
| `review/M2-T1d/tools/Blocks.java` (shared by M2-T1e, M2-T2a, M2-T2b, M2-T3b, M2-T6a, M3-S1, M3-D2spike) | `expr` (no default: the compile failure), `depth`, `eval`, `stmt`, `m3Form` | `expr` prints `(test <class> <arg>)` in 3.2.4's member order; `depth` is 1 plus the operand's (3.2.4); `stmt` prints a narrowing as `assign y := (load x) narrow line n` (3.3's member where section 9 orders it); `m3Form` puts a block form with a test or a narrowing outside the M2 readings; `eval` names a test as M6's (its state holds no object, so by `m3Form` none reaches it) |
| `review/M3-R2/tools/Canon2.java` (section 9 read a second time; also compiled by M4-T1a, M4-T16b, M5-T1b) | the member-order table, `classRecord`'s member check | `test` → `k`, `class`, `arg`; `assign` → `k`, `local`, `value`, `narrow`, `line`; a class record admits `sealed` and `permitted` after `fields`, written as the mark and the compact list (2.6.1) |
| `review/M1-T1a/tools/Canon.java`, `review/M2-T1a/tools/Spec2.java` (the M1 and M2 validators) | `RESERVED_K`, the kinds of later milestones that are `V-KIND-1` "reserved" in an M1/M2 document | `test` added (an M6 kind, as `new` and `static` are M4's and M5's) |
| `review/M2-T1a/tools/M4Scope.java` (`content`: the words that put a record outside the M2 readings; used by Linked, Blocks, Structure, M2Goldens) | the word list | `"k":"test"` and `"narrow":true` added (a test's operand has a class type, so `"type":"L` found it already; the boundary is now the text's) |
| `review/M2-T1e/tools/Linked.java` (`m3Ids`), `review/M3-T1c/tools/Judge.java` (the M3 record by content) | the word lists of M3's nodes | the same two words |
| `review/M1-S1/tools/Reemit.java` (the M1 second emitter; `notEmitted` is Reemit3's and M1-S1's scope) | `m3Body` → `m4Record`, `m5Record` | a new `m6Record` (`k=test`, `narrow=true`): the record is outside this reader, as M3's and M4's are. This closes a hole the types did not: a `test` over a `const` null of a class type in a method whose locals are all `I`/`J` has no class-typed local or parameter, so `m4Record`'s type scan passed it. `typeClasses` (Types and the formats) refuses a marked record by name: its form is naming's "Closed class trees" (an inductive over the variants, a variant typed with a node as its superclass), which no M1-to-M5 structure gives; a loud refusal rather than a structure where the text has an inductive |
| `review/M4-T4a/tools/Reemit4.java` (the M4 second emitter, also M2-T3b's, M2-T6a's, M3-T4a's, M3-D2spike's) | `reads`, `allocExpr`, `renderInto`, the assign of `emitSimple` | `reads` of a test reads its operand and nothing else (naming, "The test": evaluated once); `allocExpr` names nothing for it; `renderInto` names a test, and the assign a `narrow: true`, as M6's (the match and the projection of naming's section), outside this reading |

The Lean form of a tree (Types' inductive, the injection, the test's match, the projection) is the activation's step to read a second time
on compiled programs (M6-T4c, "the sets the change moves"); this step makes every older reader say so instead of writing an older form.

**Matches that needed nothing**, with the reason: `review/M1-T2` and `review/M2-T1c` `Drive.java` and `review/M3-T3b` `Judge.java` have
a `default` arm naming the construct as a later milestone's, and their inputs are M1/M2 documents; `review/M2-T6a` `Reemit2` and
`review/M3-T4a` `Reemit3` throw on an unknown expression but read only the records `Linked.m3Ids`/`M4Scope` and `Reemit.notEmitted`
leave them, which now exclude a test and a narrowing; `review/M4-T3b` `constructs.py`, `review/M5-F3a` `dumps5.py` and `review/M5-T1c`
`gen5c.py` are predicates or a DSL (no exhaustive dispatch); the Python record readers (`leaf16.py`, `judge16d.py`, `probes1d.py`,
`docs2b.py`, `classsets.py`) read members by name and refuse nothing; `review/M4-T4b` `objlines.py` evaluates with the M4-T3a prototype's
`HeapVM` (`docs/notes/ownership-m4/heap.py`, not a set's tool, and read only on M4 documents); `review/M3-T2` and `review/M3-D2spike`'s
Lean files enumerate bytecode operations, not IR kinds; `review/M5-T1b` `Review5` reads the schema's `store` places only; `Blocks.jexpr`
prints Relift2's own JSON form, which never holds a test. `Canon`'s and `Spec2`'s member check gives an M1/M2 `assign` with a
`narrow` member `V-SYN-2` "unknown member", the older reading; no M1/M2 document has one, and the product's answer there is 10f's.

**Pins, so that it stays caught.**
- `review/M2-T1d`, check 6, `tools/M6Forms.java` (11 checks on hand-built nodes, since no lifter writes them before the activation): the
  printed test and its depth, the printed narrowing beside the ordinary assign, a test or a narrowing putting a block form outside the
  M2 readings, the plain copy staying inside, and the interpreter's refusal naming M6.
- `review/M6-T4b`, check 4, `tools/Canon4b.java` (`reads` declares the two M3-R2 files): on every valid document of `docs4b.py` (49: 38
  with a test, 27 with a narrowing, all 49 with a marked record) `IrWriter.write(IrReader.read(bytes))` equals
  `Canon2.write(Json2.parse(bytes))` byte for byte, and the bytes read back to the same records. Power: with Canon2's three orders put
  back as they were (a scratch copy), the check fails at the first document ("no member order for a node of kind test").

**Runs, each alone on lane T** (bash `time`, user+sys CPU s; 1-minute load 4 to 12 from the other lanes): M2-T1d 18.6 (then 17.0 with
check 6), M2-T1e 15.5, M2-T2a 11.7, M2-T2b 22.6, M3-T1c 13.7, M1-S1 10.4, M2-T1a 18.3, M1-T1a 11.3, M3-R2 10.7, M4-T4a 18.1, M2-T6a 11.3,
M3-T4a 22.5, M4-T1a 2.1, M4-T16b 3.2, M5-T1b 4.4, M2-T3b 20.2, M6-T4b 13.2 (with check 4): all ok, no pin, golden or verdict moved.
`review/M2-T1e`, the gate's red row, is green. M3-S1 and M3-D2spike compile the same shared files and were not run here; the builder's
gate runs them.

**Next.** The builder's gate on lane T, then the request (`status: requested`); round 1 reads F1 and F2 first.

## Builder lane-T continuation after the reviewer compatibility step, 2026-10-19: new plant-context blocker

Diff range remains `main...M6-T4b`; implementing PLAN 3, 6–8,
`docs/ir-spec.md` 2.6.1, 3.2.4, 3.3, 4.1, 6.1 and 10f,
`docs/ownership.md` 3.1, and `docs/naming.md`, “Closed class trees”.
Both reviewer-step records above and F1/F2 and their pins are retained
unchanged for round 1.

First resource check PASS: nproc 4, cpuset 0,2,4,6. The one foreground
`make gate` on `4fc94e29` returned exit 2: W290.4/600 s, C907.5/f1.02,
judged882.7/2400 CPU s, Q4/1. The previously red shared-helper row passed,
as did this task's set, Gradle build, generated-code build, quick conformance
and differential. The new sole failed row is `review/M5-F3b`: the
`own-statics-array-write-local-alias-missed` patch no longer applies to
`MethodAnalysis.java:784`. Its local-copy hunk's context expects the
unconditional `flow` line that checked narrowing guards with `!narrow`.
The patch and reviewer fixtures are outside builder-trusted's allowlist;
none was edited. The gate cancelled three checks and did not finish;
there was no rerun. Prior module-test and R6 passes remain recorded.

The task stays in progress with this compatibility blocker; there is no
round-1 request yet. The plant's and set's owners must port the plant
without changing its fault or weakening the assertions before acceptance
can finish. Full table, load samples and output:
`docs/notes/m6-t4b-gate-after-review.md` and
`docs/notes/m6-t4b-lane-t/gate-after-review.log.gz`.
No affected deep ran here: its affected deep is a stack's (M6-W<n>).
The required foreground root Gradle command passed before the STATUS
record commit, exit 0, W2.542 s; the normal hook runs `make t0`.


## Builder lane-T continuation after the static-array plant port, 2026-10-19: field-reader plant-context blocker

Diff range remains `main...M6-T4b`; implementing PLAN 3, 6–8,
`docs/ir-spec.md` 2.6.1, 3.2.4, 3.3, 4.1, 6.1 and 10f,
`docs/ownership.md` 3.1, and `docs/naming.md`, “Closed class trees”.
Both reviewer-step records and F1/F2 and their pins remain unchanged
for round 1. This is not a round-1 request.

The first resource checks passed: nproc 4, cpuset 0,2,4,6. The one
foreground `make gate` on `bc0c68e7` returned exit 2: W480.7/600 s,
C1659.2/f1.00, judged1659.2/2400 CPU s, Q4/1. Both earlier blocked rows
passed (`review/M2-T1e`, `review/M5-F3b`). The new sole failed row is
`review/M5-F3a`: `ir-reader-field-final-from-nullable.patch` cannot apply
to `IrReader.java:58`. Its trailing context expects the old ClassRecord
return just after the field loop, where the hierarchy consumer now reads
the marked members and passes them to the extended constructor. The
field-bit defect's source line remains. No patch or reviewer fixture
was edited. The generated-code build was cancelled, and later checks
did not finish or did not start; no rerun. Prior module-test and R6
passes remain recorded.

The task stays in progress until the patch's owner ports this context
without changing its fault or weakening assertions and checks the
affected set, followed by the builder-trusted acceptance continuation.
Full table, diagnosis, resources and logs:
`docs/notes/m6-t4b-gate-reader-patch.md` and
`docs/notes/m6-t4b-lane-t/gate-reader-patch.log.gz`.
No affected deep ran here: its affected deep is a stack's (M6-W<n>).
The required foreground root Gradle command passed before this STATUS
record commit, exit 0, W2.626 s; the normal hook runs `make t0`.


## Builder lane-T continuation after the catalog compatibility sweep, 2026-10-19: embedded reviewer-plant blocker

Diff range remains `main...M6-T4b`; implementing PLAN 3, 6–8,
`docs/ir-spec.md` 2.6.1, 3.2.4, 3.3, 4.1, 6.1 and 10f,
`docs/ownership.md` 3.1, and `docs/naming.md`, “Closed class trees”.
Both reviewer-step records and F1/F2 and their pins remain unchanged
for round 1. This is not a round-1 request.

The first resource checks passed: nproc 4, cpuset 0,2,4,6. The one
foreground `make gate` on `b6656b3d` returned exit 2: W332.0/600 s,
C1056.0/f1.00, judged1056.0/2400 CPU s, Q4/1, limit1800 s.
All three earlier blocked rows passed (`review/M2-T1e`, `review/M5-F3b`,
`review/M5-F3a`). The new sole failed row is `review/M4-T16d`:
`tools/plants16d.py` cannot locate the old `cha || namesLeaf` condition
for either `leafNotPropagated` or `noLeafTrigger`, because
`CallGraph.closedWorld` now also seeds `closedTree`. These embedded
reviewer plants are outside the catalog patch sweep. Their reviewer
compatibility step must preserve the original leaf defects and the
closed-tree trigger, then check the affected set alone before the next
builder-trusted acceptance continuation. No fixture was edited here.

Of 36 reported review rows, 34 passed, one failed and `review/M2-S1`
was cancelled; later queued checks did not run. Gradle, generated-code
and runtime/proof/conformance builds, quick conformance/differential,
determinism and evidence passed. Prior module-test and R6 passes remain
recorded. The task stays in progress; no gate rerun or affected deep here:
its affected deep is a stack's (M6-W<n>). Full table, diagnosis, resources
and output: `docs/notes/m6-t4b-gate-leaf-plants.md` and
`docs/notes/m6-t4b-lane-t/gate-leaf-plants.log.gz`.

## Reviewer step on every set (reviewer, 2026-10-19, lane T): the whole sweep; one set brought to the change, nothing else moves

Not a round and no verdict; F1 and F2 and their pins stay as recorded above for round 1. Each of the builder's lane-T gates stopped at
the first red set that M6-T4b's change moves, so a later one stayed hidden behind it (`review/M2-T1e`, the patches of `review/M5-F3b`
and `review/M5-F3a`, and on `b6656b3d` `review/M4-T16d`). This step runs every set under `tests/fixtures/review/` alone, one after
another, on the branch, so that the next gate meets none. Lane T: nproc 4, cpuset `0,2,4,6`, `cpu.max` `400000 100000`, checked first;
no other timed work beside it. The branch is up to date with `main` (`53511791`, the merge base), so `main`'s head is the text read.

**The property the sets must hold.** A set moves only where the change is what M6-T4a's text on `main` says (`docs/ir-spec.md`,
`docs/ownership.md`); a plant moved to the new code still breaks the rule it broke before, and is still seen.

**How each set ran: as the gate gives it.** One driver (scratch, not committed) with the gate's `JAVA_OPTS` (`short_jvm`) and
`ACHATES_NO_REBUILD=1`: `bash tests/fixtures/review/<set>/run.sh .` from the checkout, or, for the 26 sets whose `reads` say
`cli loaded`, the gate's `reads_loaded_gate` (the two loaded worlds, the whole and the cut, each capped), with the memo state in a scratch
store so that no pass enters the shared one. CPU is user+sys of the set's processes (bash `time`); `nr_throttled` did not grow by more
than 11 in any set. The first 60 sets ran 19:34 to 19:46 UTC (the previous session, which the usage limit ended during `M4-T6`), the
other 39 at 20:37 to 20:44 UTC, on the same tree (`6a1326d1` plus the port below); 1-minute load 1.2 to 5.4, then 0.3 to 1.7.

**Result: 99 sets, 99 ok** (1,410.7 CPU s together; the most, `M4-T2b`, 38.9 for both of its loaded worlds; `L` = `cli loaded`):

```text
C1-codecache-f1 22.5; C1-S2-f2 4.0; C1-S4 6.9; C1-S5-f1 17.7; M0-T3b 1.7; M0-T4 4.2; M0-T5 9.2; M0-T6 10.6; M1-S1 10.6; M1-S2 7.1;
M1-T1a 11.5; M1-T1d 27.1 L; M1-T2 9.4; M1-T3 6.0; M1-T4b 15.0; M1-T6 17.6; M2-S1 25.4 L; M2-T1a 37.1 L; M2-T1c 6.2; M2-T1d 35.5 L;
M2-T1e 31.8 L; M2-T2a 10.9; M2-T2b 21.9; M2-T3a 8.1; M2-T3b 20.0; M2-T6a 11.2; M3-D2spike 19.4; M3-R2 10.8; M3-S1 10.2; M3-T11 10.0;
M3-T12 11.5; M3-T13a 27.1; M3-T16b 18.3; M3-T18 0.2; M3-T1a 37.4 L; M3-T1c 13.6; M3-T2 4.2; M3-T3a 22.9 L; M3-T3b 19.3; M3-T3c 37.3 L;
M3-T4a 22.4; M3-T6 20.8; M4-F2 10.6 L; M4-F4 15.0 L; M4 7.6 L; M4-T15a 6.3 L; M4-T15b 8.2 L; M4-T16b 6.7 L; M4-T16c 7.3; M4-T16d 11.8;
M4-T1a 4.7 L; M4-T1c 7.3 L; M4-T1d 20.1 L; M4-T1e 4.2; M4-T2a 19.3 L; M4-T2b 38.9 L; M4-T3a 11.8; M4-T3b 2.9; M4-T4a 17.0; M4-T4b 19.3;
M4-T6 22.3 L; M4-T8e 28.1 L; M5-cpubudget 27.4; M5-deeprow-f1 9.1; M5-diffmemo 11.0; M5-F3a 11.1; M5-F3b-f1 2.6; M5-F3b-f2 15.7;
M5-F3b-f3 20.1; M5-F3b 20.0; M5-F4 20.4 L; M5-t0warm 1.4; M5-T10a 17.3; M5-T10b-port 11.8; M5-T10b 22.3; M5-T1a 8.2; M5-T1b 2.9;
M5-T1c 11.9; M5-T1d-d3 7.4; M5-T1d 9.7; M5-T1-f1 24.9; M5-T1-f2 12.9 L; M5-T2a 33.9 L; M5-T2b 5.5; M5-T2c 23.7; M5-T2d 7.6 L;
M5-T2-f1 8.9; M5-T7b 0.0; M5-T8-f1 1.9; M6-F1 11.6; M6-flake-f1 1.2; M6-P1-f1-mw 0.5; M6-P1-f1-p7 15.4; M6-P1-f1 19.1; M6-T1a 37.4 L;
M6-T3a 7.3; M6-T4a 14.1; M6-T4b 8.2; M6-T5 2.3
```

- **Brought to the change: `review/M4-T16d`**, the builder's red row on `b6656b3d`. `CallGraph.closedWorld` seeds a third trigger,
  `cha || closedTree || namesLeaf()`, where `Scan.closedTree` is set by a `test` or a `narrow: true` assignment. That is the text's:
  `docs/ownership.md` section 8, `assumes` item 7, lists `closed_world` when the activation "has a match over a closed hierarchy (M6)",
  beside the two M4 triggers, over the same closure. The two plants of `tools/plants16d.py` that searched the old condition now keep
  `closedTree` as the branch has it and break the leaf trigger alone, as before: `noLeafTrigger` drops `namesLeaf()` from the seed
  (`cha || closedTree`); `leafNotPropagated` keeps the `cha || closedTree` seed propagated and adds a leaf-naming method to the needs of
  that method only, not of its callers. Neither is weakened: on the branch `leafNotPropagated` (a gate plant) fails 12 probe and 5 case
  expectations and both pins; `noLeafTrigger` fails 59 probe and 38 case expectations and both pins, and check 4 (the heap check's power)
  still sees it: 218 runs with outside objects and no word, 61 forced places without it. The set: all ok, 11.8 CPU s.
- **Ok as is: the other 98.** No pin, golden, verdict or expectation of any set moves, and no set and the change disagree with the text,
  so there is no new finding. `M6-T5`'s history check skips as it does on `main` (no jars under its scratch history, offline);
  `M3-T18`'s gate form is its patches-against-entries check alone (0.2 CPU s).
- **Red on `main` too:** none.
- **No `run.sh`, so the gate runs none of them:** `C1-S4-f1` and `M5-mutdeep-f2` hold the probes and records of earlier steps;
  `M3-T4b`'s marked fixtures are judged by the gate's `fixtures build` and `evidence --all`, which passed in the builder's gate on
  `6a1326d1` (12,312 methods, all pass).

**Beyond the gate forms: the deep plant lists on the sources the branch changes.** A plant that only `--deep` runs would stop the stack's
affected deep (M6-W<n>) the same way. Every reviewer tool that edits a product source by exact text was read for the files the branch
changes (`git diff main...M6-T4b`: `Ir`, `IrReader`, `IrValidator`, `IrWriter`, `M4Nodes`, `ClassSet`, `CallGraph`, `Exprs`,
`MethodAnalysis`, `PathStep`, `Scan`, `TypeClasses`, `Flow`, `LeanEmitter`, `ObjectTypes`, `Translator` and the lifter's and
structurer's test helpers): every old text of the five tables below occurs exactly once on the branch (and on `main`, but for the two
ported texts), and with every plant run, alone, each is caught:

| Set and form | Plants | Caught | CPU s |
|---|---|---|---|
| `review/M4-T16d`, check 3 with `--all` | 14 (two equivalent by the IR) | 12 seen, the 2 equivalent change nothing | 26.3 |
| `review/M4-T1d`, check 2 with `--all` | 24 | 24 | 32.9 |
| `review/M4-T2b`, check 2 with `--all` | 24 | 24 | 83.1 |
| `review/M5-T1b --deep` (`tools/Plants5.java`) | 21 | 21 | 14.8 |
| `review/M4-T15b --plants` | 12 | 12 | 20.4 |

The catalog patches that `review/M3-T18`, `review/M4-F4` and `review/M5-F3a` run under `--deep` are the builder's full planting run
(`b6656b3d`, `docs/notes/m6-t4b-patch-compatibility.md`: all 242 entries completed, no new context failure; its 11 not-applicable patches
and one harness error are the ones recorded before this branch), not rerun here; their gate forms are among the 99 above.

**Next.** The builder's gate on lane T, then the request (`status: requested`); round 1 reads F1 and F2 first.
