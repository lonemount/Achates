status: approved (round 5)

Range `b5c247f96..C2-T1zv`

| File | Added | Removed |
| --- | ---: | ---: |
| `STATUS.md` | 6 | 0 |
| `docs/notes/c2-t1zv.md` | 197 | 0 |
| `docs/reviews/C2-T1zv.md` | 67 | 0 |
| `lean/AchatesProof/Tv/Tests.lean` | 38 | 0 |
| `lean/AchatesProof/Tv/Walk.lean` | 11 | 6 |

## Builder request, round 1

`Walk.lean` now tries a checked earlier bind of the same Java division or
remainder primitive after its exact lookup. The application of `bind_repeat`
requires the earlier result proof to have type `op = .ok q` for the new
operation by Lean conversion. The IR expression independently requires that
exact equality for the primitive applied to its proved operand values. Both
sides therefore use the same checked quotient when the operands differ by a
local copy. The rule implements PLAN §§4 (D2, D3), 6.1 and 8 and the IR
specification §§3.2.1, 3.3 and 5.

`Tests.lean` proves a return with equal quotients and an honest return with
distinct quotients. The planted return uses the second of the distinct
quotients twice and triggers the exact diagnostic below.

### Checks

```text
Root Gradle test and CLI install warm-up · exit 0 · real 485.31
Lean library and test module · exit 0 · Build completed successfully (400 jobs).
Focused near-miss · exit 0 · expected refusal below
error: achates_tv: test.C#copiedDivision(I)I: stuck at statement /body/3 (return), forward
completion differs from the model result
C2-T1zu · 12/12 class D builds ok, 12/12 controls as-expected and ok
C2-T1zu runner · exit 1 · unexpected: 12 (its archived class D failure expectations)
Stock replay · exit 0 · six Tv:0 builds, no achates_tv error
C2-T1zq · exit 0 · 18/18 builds ok (8 historical failures and 10 controls)
C2-T1k normal · exit 0 · C2-T1k review: ok
C2-T1n normal · exit 0 · C2-T1n review: ok
C2-T1zr normal · exit 0 · C2-T1zr review: ok
C2-T2c normal · exit 0 · C2-T2c review set: all ok
M12-S7 normal · exit 0 · M12-S7: 0 failure(s)
M12-T4 normal · exit 0 · M12-T4 review: 0 failure(s)
M12-T5a normal · exit 0 · M12-T5a: 0 failure(s)
M12-T5b normal · exit 0 · M12-T5b: 0 failure(s)
M12-T5c normal · exit 0 · M12-T5c: 0 failure(s)
M12-T5d normal · exit 0 · M12-T5d: 0 failure(s)
M12-T7a normal · exit 0 · M12-T7a review: 0 failure(s)
M12-T7b normal · exit 0 · M12-T7b review: ok
M12-T7c normal · exit 0 · M12-T7c review: ok
M12-T7e normal · exit 0 · M12-T7e review: ok
M12-T7h normal · exit 0 · M12-T7h review: all checks passed
M2-T3b normal · exit 0 · M2-T3b review fixtures: all ok
M8-T7-r9 normal · exit 0 · PASS: both names preserve the missing-witness refusal
C2-T1zr deep · exit 0 · C2-T1zr review: ok
C2-T1zr deep · 57 package builds, 47 validation checks, 4 backward-only checks
C2-T1zr deep · 227 accepted, 227 validated, 0 uncovered
make proofs · exit 0 · proofs: ok (54 Sem.tv theorems)
make t0 · exit 0 · total ok wall=23.0 budget=60 limit=180.0 C=25.2 f=2.05 judged=12.2 Q=2/1 S=120.0
```

The stock replay covers `gen.G9122#h0(I)J` and `gen.G9122#m1(IIJ)J` under
ecj, javac and kotlinc. The IR and model match the archived stock and covering
packages. `make gate` is deferred to lane T while the release run occupies
the host. [Rule and detailed check results](../notes/c2-t1zv.md)

## Review — Round 1 (2026-12-02)

**Verdict: approved (round 1).** No finding. Three observations; O1 needs its own task.

Reviewed: `b5c247f96..4aff7603b`, `lean/AchatesProof/Tv/Walk.lean` (11 lines added, 6 removed) and
`lean/AchatesProof/Tv/Tests.lean` (38 added). No golden, no file of `docs/promise/`, no `assumes` word and no rule
changed. Read: the request's range and checks, `docs/runs/c2-t1zu.md` ("Verdict", "Class D"), `docs/achates-design.md`
("Translation validation"), `docs/promise/proof-templates.md` ("The generated theorem"). The tree was clean at the
start. Cores 18 and 19, one Lean process at a time.

### The property

`achates_tv` closes `<fn>.tv` of a covered scalar method exactly when its model agrees with the IR's semantics. Each IR
division takes the quotient of a model operation that the walk has proved equal to it. A model that divides another
value, divides another way or reads a stale copy is refused at the statement that holds the division.

### What the change is, and why it cannot accept a wrong model

- Before, the walk reused an earlier quotient only for a syntactically equal model operation. Now, when there is no
  such entry, it takes the first earlier entry with the same primitive whose operation `isDefEq` equates with the new
  one, and applies `bind_repeat` with that entry's proof `prior = .ok q`.
- `bind_repeat_forward` and `bind_repeat_backward` are unchanged. They need `op = .ok q`. The kernel checks that the
  entry's proof has that type, and the validation check replays the theorem and its axioms. A wrong choice by
  `isDefEq`, or by the order of the search, can only stop a proof.
- The search compares only entries of the same primitive (the head test), so a quotient is never shared with a
  remainder or between `int` and `long`. The four primitives are `sealed def`s (`AchatesExec/Java/Sealed.lean`: a
  projection of an opaque holder), which `isDefEq` cannot unfold, so two operations are equal only when their operands
  are: through a let-bound copy or equal literals.
- Every check that ran before still runs where it ran. The exact lookup is first and unchanged. The search for a
  preceding successful `checkDivisor` is skipped only when an entry is reused, as it was for an exact entry; the
  entry's own proof already says the operation returns. `expression` (the IR side's lookup) is unchanged: with one
  entry for each class of equal operations, its "newest definitionally equal entry" is now the only one.

### The set: `tests/fixtures/review/C2-T1zv/` (README.md, run.sh)

Gate, one package, about 20 CPU seconds; also run once in the gate's scratch copy (`review_scratch`, exit 0):

```text
PASS: P-planted (ecj): 2 theorem(s) proved, 12 planted refused
C2-T1zv review: ok
```

`--deep`, in four parts on two cores (4 min 5 s, 4 min 27 s, 3 min 15 s, 3 min 9 s), each `C2-T1zv review: ok`,
70 result lines:

```text
PASS: P-planted (javac): 2 theorem(s) proved, 12 planted refused
PASS: A (ecj|javac): 28 theorem(s) proved            the validation check: 28 accepted, 28 validated, 0 uncovered
PASS: P (ecj|javac): 14 theorem(s) proved            the validation check: 14 accepted, 14 validated, 0 uncovered
PASS: C (ecj|javac): 15 theorem(s) proved            the validation check: 15 accepted, 15 validated, 0 uncovered
PASS: D (ecj|javac): 7 theorem(s) proved             the validation check: 7 accepted, 7 validated, 0 uncovered
PASS: B (ecj|javac): 14 theorem(s) proved            the validation check: 14 accepted, 14 validated, 0 uncovered
PASS: diag-* (12 cases, ecj|javac): 28 theorems      the validation check: 28 accepted, 28 validated, 0 uncovered
```

In all: 184 honest theorems proved and validated, 0 uncovered; 24 planted models refused.

| Part | What it holds | On the base walk (`b5c247f96`, ecj) |
|---|---|---|
| `P` planted | twelve wrong models: the model divides the copy where the method divides another local (a return, an if's condition, a loop's condition, an assignment, a call's argument, a remainder turned into a quotient, a quotient of an earlier statement past a join, a nested division, a divisor, a loop body); the copy read after the original was assigned again; two quotients in the other order. Each is refused at the statement that holds the division (`expected/verdicts.tsv`). `p13`, unplanted, closes. | `p13` refused |
| `A` | 27 honest scalar methods: the copy on either side; int and long; quotient and remainder; a constant or a local as either operand; a literal zero divisor; the original assigned again, and copied back; nested divisions; an if's and a loop's condition; an assignment; a return; a call's arguments; a quotient of an earlier statement past a join; a division before, inside and after a loop; a conditional expression; compound assignments; a recursive method | 16 refused |
| `C` | 14 honest scalar methods: a recorded quotient of a local bound mid-method before a loop, between two loops, in nested loops, after a loop; a join before a loop; do-while, break, labeled continue; a call in a loop; a long loop; more than eight local steps before the copy; a copy that is a join's parameter; a switch; sixty divisions in one method (`c14`; the most in real code is 64) | 10 refused |
| `D` | mutually recursive methods with quotients around the calls; a constant table; narrowing and widening conversions of the copy; a boolean result; a quotient of the copy as divisor | 4 refused |
| `B` | 14 honest methods with an array (the reference walk), the same shapes | none refused |
| `diag-*` | the diagnosis's six cases and six controls | the six cases refused (the record) |

So 31 of the honest theorems of `A`, `C`, `D` and `P` close only with the change, and none that the base walk closed
is refused.

### Other runs

```text
bash docs/runs/c2-t1zu/run-cases.sh          24 of 24 builds ok; exit 1, `unexpected: 12` (O2)
tests/fixtures/review/C2-T1zr/run.sh .       C2-T1zr review: ok (3 lines)
tests/fixtures/review/C2-T1zr/run.sh --deep  C2-T1zr review: ok in each of six parts by CASES (every package of its
                                             cases.tsv; 108 result lines: 16, 18, 44, 16, 8, 6)
```

### What I tried that did not break it

- **A quotient shared where the values differ.** Every plant that makes two model operations equal through a copy
  while the method divides something else is refused, in every statement kind and in a loop helper. A copy read after
  its original was assigned again is not shared (`a5`, `p6`).
- **A quotient and a remainder, int and long, a literal zero.** `a2`, `a7`, `a21`, `a26`, `a27`: no sharing across
  primitives or widths; two divisions by a literal zero of one value share, and close.
- **Entries recorded before a loop, a join or a call, searched inside it.** The new search runs `isDefEq` on every
  earlier entry of the same primitive, where the old one compared syntax only. `C` and `D` put entries whose operands
  are locals bound mid-method before loops, joins, nested loops, a switch and mutually recursive calls. All close; no
  search fails on an entry from an outer context.
- **The search at real size.** `c14` (sixty divisions, thirty through a copy, a chain of thirty additions as
  dividends) closes; `C`, `D` and `B` under both compilers with their checks took 4 min 27 s together. I measured no
  cost beyond that.
- **A true correspondence that the change newly refuses.** None: every control of the diagnosis, every method of the
  C2-T1zr set and all of `B` close as before.
- **The same kind elsewhere.** The reference walk (`ReferenceWalk.lean` `bindDivisions`, `ReferenceEval.lean`
  `expression`) has the same two lookups and is not changed. `B`'s fourteen methods, with class D's shapes, close on
  the base walk and on the branch, so class D does not show there. What I found beside it is O1.

### Observations

- **O1, open, not this task's (owner: builder-trusted).** The reference walk stops at a loop body's statement that
  holds two different divisions, in a method with an array parameter. The model is honest, and no copy is involved.
  Shrunk case, `tests/fixtures/review/C2-T1zv/probes/F.java`, `f2`:

  ```java
  static int f2(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 + i / 5; } return s; }
  ```

  ```text
  error: achates_tv: t.F#f2([II)I: stuck at statement /body/2/body/4 (assign), forward
  no checked model binding for idiv
  ```

  It stops the same way under ecj and javac, on the base walk and on the branch, so the change neither causes nor
  touches it. Seven variants stop (quotient and remainder, two remainders, long, operands the loop does not change, a
  loop that reads no array); three close (no loop, one division a statement, no array). `F` is no case of the set. No
  record of this message exists in `docs/`, `plan/` or `STATUS.md`. It is a common shape in real code and needs its
  own task; when it is repaired, `F` can join `expected/cases.tsv` as an honest package.
- **O2.** `docs/runs/c2-t1zu/run-cases.sh` exits 1 on the repaired tree: its table holds the six archived failures as
  the expectation. All 24 builds are ok. The set's `diag-*` rows hold the new expectation, so nothing depends on the
  runner's exit.
- **O3.** `Tests.lean`'s near-miss (the second quotient taken twice, divisors 3 and 2) is refused by the comparison
  of the return value, which the base walk also makes. The refusals that stand on the new rule's guard are the set's
  plants.

## Builder request, round 2

Range `362287563..C2-T1zv`

O1 is a completeness gap in the reference walk. For `f2`, ecj and javac
both emit the same pair of divisions and additions represented by the IR
and the Lean model. After the first quotient is bound, the outer bind
that consumes the loop result still encloses another bind. The walk now
reassociates that head using its existing proof-producing normalizer,
then reads the next operation. The lookup still requires a checked
equation for the exact operation, and the loop repeat still compares the
model's next state against the proved IR values. This implements PLAN
§§6.1 and 8 and IR §§3.2.1, 3.3 and 5. The trace, proof rule and test
results are in the round 2 note. [Round 2 evidence](../notes/c2-t1zv.md#round-2)

`ReferenceDivisionTests.lean` proves the honest model and checks a
near-miss whose second quotient use takes the first binding. Validation
refuses the near-miss with `loop local "s" differs from the walk's state`.

### Checks

```text
Root Gradle test and CLI install warm-up · exit 0
Lean regression module · exit 0 · honest theorem proved, wrong binding refused
Probe F, ecj and javac · 20 of 20 honest packages · Tv exit 0
C2-T1zv normal · exit 0 · C2-T1zv review: ok
C2-T1zv deep · exit 0 · 184 accepted, 184 validated, 0 uncovered, 24 plants refused
C2-T1zr normal · exit 0 · C2-T1zr review: ok
C2-T1zr deep · exit 0 · 227 accepted, 227 validated, 0 uncovered, 4 backward-only checks passed
C2-T1zu run-cases.sh · exit 1 · 24 of 24 builds ok · unexpected: 12 (O2's archived failures)
C2-T1zq run-cases.sh · exit 0 · 18 of 18 builds ok
C2-T1k normal · exit 0 · C2-T1k review: ok
C2-T1n normal · exit 0 · C2-T1n review: ok
C2-T2c normal · exit 0 · C2-T2c review set: all ok
M12-S7 normal · exit 0 · M12-S7: 0 failure(s)
M12-T4 normal · exit 0 · M12-T4 review: 0 failure(s)
M12-T5a normal · exit 0 · M12-T5a: 0 failure(s)
M12-T5b normal · exit 0 · M12-T5b: 0 failure(s)
M12-T5c normal · exit 0 · M12-T5c: 0 failure(s)
M12-T5d normal · exit 0 · M12-T5d: 0 failure(s)
M12-T7a normal · exit 0 · M12-T7a review: 0 failure(s)
M12-T7b normal · exit 0 · M12-T7b review: ok
M12-T7c normal · exit 0 · M12-T7c review: ok
M12-T7e normal · exit 0 · M12-T7e review: ok
M12-T7h normal · exit 0 · M12-T7h review: all checks passed
M2-T3b normal · exit 0 · M2-T3b review fixtures: all ok
M8-T7-r9 normal · exit 0 · PASS: both names preserve the missing-witness refusal
make proofs · exit 0 · proofs: ok (54 Sem.tv theorems)
make t0 · exit 0 · total ok wall=14.8 budget=60 limit=180.0 C=18.6 f=2.11 judged=8.7 Q=2/1 S=120.0
```

The checks ran on cores 18 and 19 within the 6 GiB cgroup. Its OOM
counters stayed at zero. `make gate` runs on lane T.

## Review — Round 2 (2026-12-02)

**Verdict: rejected (round 2).** Two findings, F1 and F2. Both are honest models of O1's class that the walk still
stops. No model whose meaning differs from the bytecode's is accepted. One repair, checked in scratch, resolves
both. One new observation (O4).

Reviewed: `362287563..87c8df9ad`, `lean/AchatesProof/Tv/ReferenceWalk.lean` (5 lines added, in `bindDivisions`) and
`lean/AchatesProof/Tv/ReferenceDivisionTests.lean` (75 lines, new; the library's glob builds it). No golden, no file of
`docs/promise/`, no `assumes` word and no rule changed. Read: this file's first lines, round 1, the round 2 request's
range and checks; in `ReferenceWalk.lean` `bindDivisions`, its two callers, `advanceReads`, `pushBind`,
`advancePathReads` and `changeModel`; in `ReferenceEval.lean` `normalizeBind`, `exposeOp` and the division case of
`expression`. The tree was clean at the start. Cores 18 and 19, one Lean process at a time.

### The property

`achates_tv` closes `<fn>.tv` of a covered method with a reference exactly when its model agrees with the IR's
semantics. The walk binds each of the model's divisions at the head of the statement that holds it: by the successful
check of its divisor, or by the proof of the same operation bound before. Each IR division then takes the quotient of
the model operation proved equal to it. A statement holds any number of divisions, in any statement kind.

### What the change is, and why it cannot accept a wrong model

- When the operation of the model's head bind is itself a bind, `bindDivisions` now rewrites the model by
  `ReferenceEval.normalizeBind` (the monad's associativity, `model_bind_assoc`) and looks again. The rewrite enters
  the goal with its equation (`changeModel`, `replaceTargetEq`). The kernel checks it and the validation check replays
  the theorem. A wrong rewrite can only stop a proof.
- The lookup and the bind are unchanged: the same operation bound before, or a new bind by `bind_known` with
  `<op>_checked` of a recorded successful `checkDivisor` of the same divisor.
- Both callers advance the head before the call (`advanceReads` at the walk's entry, `advancePathReads` at a store),
  and that leaves no bind as the head's operation. So the new lines run only after `bindDivisions` has bound a
  division. Before round 2 the walk went on from there with the head not reassociated; each later step that reads
  the model reassociates it the same way (`pushBind`). Every check that ran before still runs where it ran: `Q`
  planted is refused with `division has no preceding successful check` (`q8`) and `model checks a different divisor`
  (`q9`).
- The recursion ends: `normalizeBind` returns a model whose head operation is no bind, read by the same `exposeOp`
  as the new test.

### Findings

Both are completeness findings on the five new lines. After its last bound division `bindDivisions` returns the
model's head as it found it. The walk's entry had advanced the head (`advanceReads`: reassociated, a pending length
read taken) before the first division only. Round 2 reassociates after a division only when the next operation is a
bind. Cases: `tests/fixtures/review/C2-T1zv/probes/R.java`, packages `R` and `R-planted`, both compilers alike.

**F1. An `if` of a loop's body whose condition holds two divisions still stops.** After the last division the head
is `bind (if … then … else …) k`, with `k` the bind that takes the loop's result. Its operation is a branch, not a
bind, so the new lines leave it, and the `if` rule finds no branch at the head.

```java
static int r2(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 > i % 5) { s++; } } return s; }
```

```text
error: achates_tv: t.R#r2([I)I: stuck at statement /body/2/body/4 (if), forward
expected the model's branch at this if
```

Every instance, each stopped with this message at its `if`:

| Method | Shape | On the base walk (`362287563`) |
|---|---|---|
| `r1` | a condition with three divisions | `no checked model binding for irem` at the `if` (O1's message) |
| `r2` | a condition with two | the same |
| `r3` | the loop's exit test, the length in a local | the same |
| `r4` | a break | `… idiv` at the `if` |
| `r5` | a nested loop's exit test | `… irem` at the `if` |
| `r6` | long, of an element | `… lrem` at the `if` |
| `r7` | a store under the `if` | `… irem` at the `if` |
| `r8` | a do-while's condition | `… idiv` at the assignment before it; the branch closes that one and stops at the `if` |
| `r9` | one division | `expected the model's branch at this if` |
| `r10` | one division in each of two conditions (`&&`) | the same |

`r1` to `r8` are O1's class, "a loop body's statement that holds two different divisions"; round 2 moves them from
O1's message to this one. `r9` and `r10` have one division a condition and stop on the base walk too. That stop is
older than this task (`docs/notes/m12-t5c.md` counts three `if` nodes with this message). They are listed because the
cause and the repair are the same.

**F2. A length read between two divisions of one statement still stops, with O1's message.** The emitter puts each
`arraylength` just before the division that takes it. After the first division the head's operation is that read,
which only the walk's entry advances. The second division is never bound.

```java
static int r11(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += xs.length / (i + 1) - xs.length % 3; } return s; }
```

```text
error: achates_tv: t.R#r11([I)I: stuck at statement /body/2/body/6 (assign), forward
no checked model binding for irem
```

Every instance, the same on the base walk and on the branch:

| Method | Shape |
|---|---|
| `r11` | the length as dividend, twice, in a loop |
| `r12` | the second dividend is the length |
| `r13` | the length as divisor of both |
| `r14` | no loop: `return xs.length / a - xs.length % 3;` |
| `r15` | no loop: an `if` on a length's quotient, then a return with two |

`r11` to `r13` are O1's class with O1's message. `r14` and `r15` need no loop.

**Why round 1 did not have them.** The five lines are new. The stops of `r9`, `r10` and `r11` to `r15` are on the base
walk too. Round 1's subject was the scalar walk; its probes of the reference walk (`B`, `F`) had no `if` with a
division in a loop's body and no length as a division's operand. O1 named assignments only.

**The repair, one for both** (`tests/fixtures/review/C2-T1zv/repair/ReferenceWalk.patch`, `git apply` at the root):
drop the five lines and advance the head after each bound division as the walk's entry does.

```diff
-  -- After discharging one division, the loop body's next bind can still
-  -- be nested under the model's continuation. Reassociate before inspecting it.
-  if op.isAppOfArity ``Bind.bind 6 then
-    let (next,eq) ← ReferenceEval.normalizeBind model
-    return ← bindDivisions (← changeModel goal model next eq) c next
 …
         (← mkEq model next)
-      return ← bindDivisions (← changeModel goal model next eq) c next
+      let (goal,next) ← advanceReads (← changeModel goal model next eq) (evalFacts c) next false
+      return ← bindDivisions goal c next
 …
     let model := (mkApp a[5]! q).headBeta
+    let (next,model) ← advanceReads next (evalFacts c) model false
     bindDivisions next c model
```

`advanceReads` starts with `pushBind`, which calls `normalizeBind`: it covers what the five lines did, the branch
(F1) and the length read (F2). Checked with the patch applied word for word, in a scratch copy of the built library
(`ReferenceWalk.olean` compiled from the patched file; the checkout untouched):

```text
R (ecj|javac)                 ok R: 15 theorem(s) proved, 0 planted refused
R-planted (ecj|javac)         ok R-planted: 10 theorem(s) proved, 5 planted refused
B, F, G, Q (ecj|javac)        every theorem closes (14, 10, 28, 15 a compiler)
Q-planted (ecj|javac)         1 proved, 14 planted refused; under ecj the same 14 messages as on the branch
tests/fixtures/java/spec/TvEffectOrder.java (ecj)   15 of 15 close, as on the branch
a probe with fields (ecj, nine methods)             all close; two of them stop on the branch (F1, F2 shapes)
AchatesProof/Tv/ReferenceDivisionTests.lean         exit 0
AchatesProof/Tv/Tests.lean                          exit 0, no error line (22 min; 5.2 GB resident at the last reading)
```

Not run with the repair: `make proofs` as a whole, the validation check on the repaired packages, and the other
review sets. They need the library built in place, which is the builder's. Extending the new test to a branch
(`|| op.isAppOfArity ``ite 5`) closes F1 and leaves F2 (checked: `r1` to `r10` close, `r11` to `r15` stop).

### The set: `tests/fixtures/review/C2-T1zv/` (README.md, run.sh)

New in round 2: `probes/F.java` is a case, as round 1 said it could be; `probes/G.java`, `Q.java`, `R.java`,
`expected/plants-Q.tsv`, `plants-R.tsv`, twenty rows of `expected/verdicts.tsv`, `repair/ReferenceWalk.patch`;
`probes/N.java` (O4, no case). `tools/judge.py` now reads the reference walk's two direction commands, whose stop is an
error line of its own beside the theorem's; it counts only where the method's theorem has its error too (three
planted logs fail it as they should). The gate part is unchanged.

Gate (`run.sh .`): exit 0.

```text
PASS: P-planted (ecj): 2 theorem(s) proved, 12 planted refused
C2-T1zv review: ok
```

`--deep .` in seven parts by `CASES`, each under five minutes on two cores. Six parts `C2-T1zv review: ok`
(84 `PASS` lines), the seventh fails as filed:

```text
P-planted|A|P        ok   P-planted (javac) 12 refused; A 28, P 14 a compiler, validated
C|D|B                ok   C 15, D 7, B 14 a compiler, validated
diag-d-.*            ok   24 lines
diag-control-.*      ok   24 lines
F|G                  ok   PASS: F (ecj|javac): 10 theorem(s) proved        10 accepted, 10 validated, 0 uncovered
                          PASS: G (ecj|javac): 28 theorem(s) proved        28 accepted, 28 validated, 0 uncovered
Q|Q-planted          ok   PASS: Q (ecj|javac): 15 theorem(s) proved        15 accepted, 15 validated, 0 uncovered
                          PASS: Q-planted (ecj|javac): 1 theorem(s) proved, 14 planted refused
R|R-planted          C2-T1zv review: 4 FAIL
                          FAIL R (ecj|javac): r1 to r10 `expected the model's branch at this if`; r11 to r15
                            `no checked model binding for irem`
                          FAIL R-planted (ecj|javac): the ten unplanted methods, the same way
```

In all on the branch: 290 honest theorems proved and validated, 0 uncovered; 52 planted models refused; 30 honest
theorems of `R` refused (F1, F2).

| Part | What it holds | On the base walk (`362287563`, ecj) |
|---|---|---|
| `F` | O1's ten methods | 7 refused (round 1) |
| `G` | 28 honest methods with an array and two or more divisions in one statement: three in one; long; an element as dividend and as divisor; stores of two divisions, of the element they replace, with a division as index; nested loops; a quotient of an earlier statement taken again; one division twice; constants as dividends; nested divisions; a loop's condition; a divisor that may be zero; both branches of an `if`; two statements of a body; a call's arguments; int and long together; a join between; a return in the body; a conditional expression; a compound assignment; one iteration's result as the next one's dividend; a switch | 21 refused |
| `Q` | fifteen methods, unplanted | 14 refused |
| `Q` planted | fourteen wrong models (README's table): the second quotient's use takes the first's binding; the two in the other order; a remainder made a quotient; the first divisor again; a local the loop leaves alone for the loop's variable; a quotient bound before the loop; long quotient and remainder exchanged; a remainder's operands exchanged in a stored value; the divisor's check made on the dividend; the outer variable in a nested loop; the index for the element; the other quotient as a store's index; the first iteration's dividend in every iteration; the other constant | all refused, 11 of them with O1's message; `q14`, not planted, refused too |
| `R`, `R` planted | F1 and F2, and five wrong models for the repaired walk | 15 refused |

### Other runs

```text
tests/fixtures/review/C2-T1zr/run.sh .       C2-T1zr review: ok (3 lines)
tests/fixtures/review/C2-T1zr/run.sh --deep  C2-T1zr review: ok in each of six parts by CASES (all 29 package names;
                                             108 PASS lines: 18, 18, 28, 16, 14, 14; 227 accepted, 227 validated,
                                             0 uncovered)
bash docs/runs/c2-t1zu/run-cases.sh          24 of 24 builds ok; exit 1, `unexpected: 12` (O2, as in round 1)
make t0                                      total ok wall=25.2 budget=60 limit=180.0 C=24.3 f=2.23 judged=10.8
```

### What I tried that did not break it

- **A wrong model accepted through the new path.** Fourteen plants in statements with two divisions, every one
  behind the bind that takes the loop's result: all refused, under both compilers. Where the wrong operation is one
  already bound (`q4`, `q6`), the model's bind reuses that quotient and the IR's division finds no binding.
- **Either order, int and long, constant or local operands, operands the loop changes or leaves.** `F`, `G` and `Q`
  close and validate; the plants `q2`, `q5`, `q7`, `q13`, `q15` are refused.
- **A division that throws.** A local divisor under two dividends, an element as divisor, `a / b - b / a` (`g3`, `g5`,
  `g12`, `g23`) close. A check moved to the dividend (`q9`) and a divisor without its check (`q8`) are refused.
- **Nested loops; a quotient across iterations or from an earlier statement.** `g6`, `g7`, `g14`, `g21` close; `q6`,
  `q10`, `q13` are refused.
- **Array reads and writes in the statement.** Element reads and stores close (`g2` to `g5`, `g15`, `g20`, `g24`,
  `g25`); `q11` and `q12` are refused. Length reads are F2.
- **A model that closed before and stops now.** None: `B`, the C2-T1zr set and the diagnosis's controls close as in
  round 1.
- **The generator.** `achates gen` (m3, m4, m5; 12 programs each) has no method with a reference that divides, so it
  gives this walk's division binds no input. The corpus has one such fixture (`TvEffectOrder.java`); it closes.

### Observations

- **O1: repaired for assignments, returns, stores, calls and a switch** (`F`, `G`, `Q`). F1 and F2 are what is left
  of its class.
- **O4, open, not this task's (owner: builder-trusted).** `probes/N.java`, `n1`: the reference walk stops at a loop
  whose helper takes a local that the emitter renamed. A local named `t` in package `t` becomes `t_`:
  `stuck at statement /body/2 (loop), forward` / `no IR local for loop parameter t_`. Base walk and branch alike, both
  compilers, no division. Another name (`n2`) and the scalar walk (`n3`) close. I found no record of this message.
- **O5.** `Tests.lean` takes 22 minutes to elaborate here and reached 5.2 GB resident of this container's 6 GB (no
  out-of-memory event). A first run, in a command limited to 20 minutes, was stopped before its end and gave no
  result; the second ran to the end.
- **O2** stands: `run-cases.sh` exits 1 on the repaired tree, all 24 builds ok.

### What round 3 owes

The builder's text against `repair/ReferenceWalk.patch`; `run.sh --deep .` exit 0 in all seven parts, with `R` and
`R-planted` under both compilers and the validation check on `R`; `make proofs`; the C2-T1zr set again.

## Builder request, round 3

Range `ff01ac675..C2-T1zv`. The change implements PLAN §4 (D2 and D3),
§6.1 (explicit checks), §6.3 (loop helpers), and §8 (division and array
semantics). The loop binder spelling follows the M2 control-flow rules.
[Proof rules, bytecode diagnosis and independent near-misses](../notes/c2-t1zv.md#round-3)

- F1 and F2 share the reviewer's proposed repair. After a newly checked
  or reused quotient, `bindDivisions` advances the head by its existing
  equations. The next branch becomes visible to the `if` rule (F1), and a
  proved successful length bind can expose the next division (F2).
- O4's bytecode, IR and emitted model agree under both compilers. The
  reference walk resolves a recursive helper's single-underscore
  namespace spelling to its live scalar binding. The induction still
  checks the actual value at entry and on each repeat or join edge.

### Checks

```text
root Gradle warm-up                                exit 0
AchatesProof.Tv.ReferenceDivisionTests             exit 0, 2 new honest theorems and 3 guarded refusals
AchatesProof.Tv.Tests                              exit 0, 1375.5 s alone
make proofs                                        proofs: ok, 54 Sem.tv theorems
C2-T1zv run.sh .                                   C2-T1zv review: ok
C2-T1zv run.sh --deep .                            C2-T1zv review: ok, 90 PASS, 320 validated, 0 uncovered
R under ecj and javac                              15 theorems proved and 15 validated per compiler
R-planted under ecj and javac                      10 theorems proved and 5 planted refused per compiler
C2-T1zr run.sh .                                   C2-T1zr review: ok
C2-T1zr run.sh --deep .                            C2-T1zr review: ok, 108 PASS, 227 validated, 0 uncovered
F and N under ecj and javac                        all 26 one-entry packages built, including both n1 builds
bash docs/runs/c2-t1zu/run-cases.sh                 all 24 builds ok, unexpected: 12 (O2, exit 1)
bash docs/runs/c2-t1zq/run-cases.sh                 all 18 builds ok, exit 0
make t0                                            total ok wall=18.0 budget=60 limit=180.0 C=19.0 f=1.93 judged=9.8
```

The cgroup recorded zero OOM events or kills. The gate runs on lane T.

## Review — Round 3 (2026-12-02)

**Verdict: rejected (round 3).** Round 2's findings F1 and F2 are repaired, by the filed patch line for line. Two
findings, F3 and F4, both on round 3's repair of observation O4: honest models of O4's class that the walk still
stops with O4's message. No model whose meaning differs from the bytecode's is accepted. One repair, checked in
scratch, resolves both. Two new observations (O6, O7).

This is the task's third round. My role's rule after three rounds without agreement is the operator's to apply; the
status line is the one the brief gives. What is open is the O4 repair alone: the task's subject (class D, rounds 1
and 2) is sound and complete as far as I could break it.

Reviewed: `ff01ac675..0f514ad68`, `lean/AchatesProof/Tv/ReferenceWalk.lean` (35 lines added, 13 removed: `bindDivisions`,
the new `isScalarLocal` and `loopParameterNames`, their two uses) and `lean/AchatesProof/Tv/ReferenceDivisionTests.lean`
(92 lines added). No golden, no file of `docs/promise/`, no `assumes` word and no rule changed. Read: this file's
first lines, rounds 1 and 2, the round 3 request's range and checks, the builder's line in `STATUS.md`; in
`ReferenceWalk.lean` the diff, `advanceReads`, `parameterNames` and every use of it, `pointSchema` (its lookups by
name), `recursionJoinPoint`, `scalarJoinSchema?`, `repeatingLoop`'s start; in `frontend/emit` (read only) the naming
rules that give a local another spelling (`LeanEmitter.program`, `Scope`, `LeanNames`). The tree was clean at the
start. Cores 18 and 19, one Lean process at a time.

### The property

`achates_tv` closes `<fn>.tv` of a covered method with a reference exactly when its model agrees with the IR's
semantics. A helper of the model (a loop's function, a join's) takes the method's locals as parameters under the
emitter's spelling; the walk states the point of the induction over the IR locals those parameters stand for. The
spelling changes nothing of what is proved: a local that the emitter renames is carried as any other, and a model that
passes, binds or returns another local in its place is refused.

### F1 and F2: repaired

`bindDivisions` is `repair/ReferenceWalk.patch`'s code line for line (the five lines dropped, `advanceReads … false`
after a reused quotient and after a newly bound one); only the comment's words differ. `R` closes, fifteen of fifteen
under each compiler, with the validation check; `R` planted refuses its five wrong models with the messages filed in
round 2 and closes the other ten. `F`, `G`, `Q`, `Q` planted and `B` are judged as in round 2.

### What round 3 adds, and why it cannot accept a wrong model

- `loopParameterNames` changes one thing: which IR local's name a helper's parameter is given when the walk builds
  the point of a loop's induction (`pointSchema`: the varying and the fixed names). The theorem's statement is the
  emitter's and is not touched; the point enters the proof as the induction's motive, the kernel checks each
  application of it, and the validation check replays the theorem. A wrong name can only stop a proof.
- It gives another name only where the walk of round 2 could not go on: the helper has a parameter `<c>_` and none
  `<c>` (`<c>` the first component of the helper's name), and the method has a local `<c>` and none `<c>_`. As a
  varying parameter that spelling matched no local and the walk stopped (`no IR local for loop parameter`). As a
  fixed one the name is read only where an array's or an object's value is looked for (`ownViews`, `usedValues`,
  `lacking`, `pathLive`), and the new name is given to a scalar only. So no model that closed before meets a changed
  step: on the walk of round 2 every stop of the branch is a stop too (`S`, `X`, `V`, `W`, `Y` replayed on a scratch
  library of `ff01ac675`).
- The emitter gives the spelling `<c>_` to the IR local `<c>` or to the IR local `<c>_` and to no other
  (`Scope.unique` appends `_` to the name, `LeanNames.component` adds none at the end but for `_hyg` and `_root_`);
  the second is excluded by the test on the method's locals.

### Findings

Both are completeness findings on round 3's O4 repair, with O4's message. The emitter reserves the first component of
a recursive function's name in every method that has a function of a cycle: a method with a loop (its loop function)
and a recursive method alike. Cases: `tests/fixtures/review/C2-T1zv/probes/X.java`, packages `X` and `X-planted`, both
compilers alike. With the local named `w` every one closes (scratch copies of the probes).

**F3. A recursive method's join helper that takes the renamed local still stops.** The repair gives the IR name at
two of the three places that hand a helper's names to `pointSchema`: `repeatingLoop` and a loop's join. The third,
`recursionJoinPoint` (the join helper of a recursive block), still reads `parameterNames`.

```java
static int x1(int[] xs, int i) { if (i >= xs.length) { return 0; } int t = xs[i]; if (t < 0) { t = -t; } return t + x1(xs, i + 1); }
```

```text
error: achates_tv: t.X#x1([II)I: stuck at statement /body/6/then/0 (assign), backward
no IR local for loop parameter t_
```

Every instance, each with this message at the first call of the join, on the walks of rounds 2 and 3 alike:

| Method | Shape |
|---|---|
| `x1` | a join after an `if` |
| `x2` | the join takes two locals, one renamed |
| `x3` | long, two joins |
| `x4` | two divisions in the statement before the join |
| `x5` | two divisions in the join's condition |

**F4. A renamed array local that the loop assigns still stops.** `loopParameterNames` gives the IR name to a scalar
only (`isScalarLocal`). An array local that the loop keeps is a fixed parameter, which is not looked up by name, and
closes (`Y`); one that the loop assigns is a varying parameter and stops as O4 did. The checker accepts such a local
where the loop sets it to null.

```java
static int x6(int[] xs) { int[] t = xs; int s = 0; while (t != null) { s += t.length; t = null; } return s; }
```

```text
error: achates_tv: t.X#x6([I)I: stuck at statement /body/2 (loop), forward
no IR local for loop parameter t_
```

| Method | Shape |
|---|---|
| `x6` | a while on the array |
| `x7` | a for loop, the array tested in the body |
| `x8` | a fresh array |
| `x9` | an array read before the loop |

**Why round 2 did not have them.** `loopParameterNames` is new. Round 2 recorded O4 with one instance (`n1`, a
scalar that a loop changes) as not the task's, and I did not search its other instances then; round 3's repair covers
the instance shown.

**The repair, one for both** (`tests/fixtures/review/C2-T1zv/repair/ReferenceWalk-round3.patch`, `git apply` at the
root): `recursionJoinPoint` reads the names by `loopParameterNames`, and `loopParameterNames` asks only that the
method has the local.

```diff
-emitter. Recognize its single-underscore spelling for a live scalar when
+emitter. Recognize its single-underscore spelling for a live local when
 …
   if locals.index.contains spelling then return names
-  let some i := locals.index[root]? | return names
-  unless ← isScalarLocal locals.bindings[i]!.2 do return names
+  unless locals.index.contains root do return names
   return names.map fun name => if name == renamed then original else name
 …
   let perm := rec.perms[j]!
-  let paramNames ← parameterNames fn
+  let paramNames ← loopParameterNames c fn
   let varyingNames := perm.pickVarying paramNames
```

Checked with the patch applied word for word, in a scratch copy of the built library (`ReferenceWalk.olean` compiled
from the patched file; the checkout untouched):

```text
X (ecj|javac)                 14 of 14 close
X-planted (ecj|javac)         7 proved, 7 planted refused, with the messages of expected/verdicts.tsv
S (ecj|javac), Y, N, W (ecj)  every theorem closes (24, 7, 3, 3), as on the branch
S-planted (ecj)               9 proved, 15 planted refused, the same 15 messages as on the branch
R, G, B (ecj)                 every theorem closes (15, 28, 14)
R-planted, Q-planted (ecj)    5 and 14 planted refused, as on the branch
AchatesProof/Tv/ReferenceDivisionTests.lean   exit 0, no error line
```

Without the scalar test an array local named like the package is given its IR name as a fixed parameter too; the
walk then reads it as it reads the same method with another name, and `Y`'s seven methods close either way. The first
hunk alone (`recursionJoinPoint`) closes `x1` to `x5` and leaves `x6` to `x9`. A third use of `parameterNames`
(`repeatingLoop`, the locals the body sets to null) needs no change: `x6` to `x9` close without it. Not run with the
repair: `Tests.lean` and `make proofs`. The patch gives another name only to a parameter `<c>_` of a function whose
name starts with `<c>`, and the library's test modules have one such function (`t.referenceCountLoop`, in
`ReferenceDivisionTests.lean`, run above).

### The set: `tests/fixtures/review/C2-T1zv/` (README.md, run.sh)

New in round 3: `probes/S.java`, `Y.java`, `W.java`, `X.java`, `V.java` (O6, no case); `probes/N.java` is a case;
`expected/plants-S.tsv`, `plants-X.tsv`, 22 rows of `expected/verdicts.tsv`, seven of `expected/cases.tsv`;
`repair/ReferenceWalk-round3.patch`. The gate part and the tools are unchanged.

Gate (`run.sh .`): exit 0.

```text
PASS: P-planted (ecj): 2 theorem(s) proved, 12 planted refused
C2-T1zv review: ok
```

`--deep .` in nine parts by `CASES`, the longest about eight minutes on two cores. Eight parts `C2-T1zv review: ok`
(106 `PASS` lines; 391 accepted, 391 validated, 0 uncovered), the ninth fails as filed:

```text
P-planted|A|P        ok   10 lines
C|D|B                ok   12 lines
diag-d-.*            ok   24 lines
diag-control-.*      ok   24 lines
F|G                  ok   F 10, G 28 a compiler, validated
Q|Q-planted          ok   Q 15 a compiler, validated; Q-planted 1 proved, 14 planted refused
R|R-planted          ok   PASS: R (ecj|javac): 15 theorem(s) proved         15 accepted, 15 validated, 0 uncovered
                          PASS: R-planted (ecj|javac): 10 theorem(s) proved, 5 planted refused
S|S-planted|N|W|Y    ok   PASS: S (ecj|javac): 24 theorem(s) proved         24 accepted, 24 validated, 0 uncovered
                          PASS: S-planted (ecj|javac): 9 theorem(s) proved, 15 planted refused
                          PASS: Y (ecj|javac): 7, N (ecj|javac): 3, W (ecj): 3 theorem(s) proved, validated
X|X-planted          C2-T1zv review: 4 FAIL
                          FAIL X (ecj|javac): x1 to x9 `no IR local for loop parameter t_`
                          FAIL X-planted (ecj|javac): the same nine
```

| Part | What it holds | On the walk of round 2 (`ff01ac675`, ecj) |
|---|---|---|
| `N` | O4's three methods | `n1` refused |
| `S` | 24 honest methods with a scalar local `t` in package `t`: two locals the loop changes; long, boolean, char; the loop's variable; a parameter the loop leaves; nested loops, the inner one's only and through both; a join, a store, a return in the body; with F1's and F2's shapes; two loops; a local `t_` of its own; read after the loop only; a local of the body; a recursive method with a loop; joins before and after the loop, eight in a row | 19 refused |
| `S` planted | fifteen wrong models (README's table): the two locals passed in the other order, at the call, at the repeat and at a join's repeat; the loop's variable passed for `t`, to the loop, to an inner loop and to a second loop; another local returned, stored, added or passed to a join after the loop; a wrong operation on it, int, long and boolean; in a recursive method | not run |
| `Y` | seven honest methods with an array named `t` that the loop keeps: read, stored into, fresh, its rows, a row, a copy's destination | all close |
| `W` | package `io.acme`: locals `io`, `acme`, `W` | `w1` refused |
| `X`, `X` planted | F3 and F4, five neighbours that close, and seven wrong models for the repaired walk | 10 refused |

### Other runs

```text
tests/fixtures/review/C2-T1zr/run.sh .       C2-T1zr review: ok (3 lines)
tests/fixtures/review/C2-T1zr/run.sh --deep  C2-T1zr review: ok in each of six parts by CASES (108 PASS lines: 18, 18,
                                             28, 16, 14, 14; 227 accepted, 227 validated, 0 uncovered)
bash docs/runs/c2-t1zu/run-cases.sh          24 of 24 builds ok; exit 1, `unexpected: 12` (O2, as in rounds 1 and 2)
make proofs                                  proofs: ok (54 Sem.tv theorems); AchatesProof current, `Tests.lean`
                                             as the builder built it on this walk, not elaborated again
```

### What I tried that did not break it

- **A wrong model accepted through the renamed local.** Fifteen plants in `S`, under both compilers: the renamed
  local and another passed in the other order, the wrong local passed, returned, stored or added, in a loop, a
  nested loop, a second loop, a join in and after the loop, a recursive method. All refused; the nine others close.
- **A renamed local and an unrenamed one of the same name.** A local whose own name is `t_` closes and is not
  renamed (`s14`). `t` and `t_` in one method stop at the loop (`v5` to `v7`, O6): an honest refusal, on the walk of
  round 2 too.
- **A helper that takes several locals; nested loops; two loops.** `s1`, `s6`, `s7`, `s12`, `s19`, `s24` close.
- **A local renamed in one helper and not another.** The emitter spells a method's locals once for all its
  functions (`Scope`, one a method), so its text cannot differ between two helpers of a method; a method without a
  function of a cycle keeps the name (`n3`, and `s17`'s neighbours in `Y`). A parameter the loop leaves (`s5`), a local
  outside the loop (`s16`), a local of the body (`s17`) close.
- **Another first component.** `io` in `io.acme` closes; `acme` and the class's name are not renamed (`W`).
- **F1 and F2 with the renamed local.** `s10`, `s11` close.
- **A model that closed before and stops now.** None: both sets' older parts, the diagnosis's controls and the
  replays on the walk of round 2 are as before.
- **Words of Lean and temporaries' names as locals** (`at`, `from`, `end`, `in`; `q1`, `len1`) keep their names and
  close (`v8` to `v11`).

### Observations

- **O4: repaired for a scalar local of a loop** (`N`, `S`, `W`). F3 and F4 are what is left of it under the same
  spelling; O6 is what is left under the others.
- **O6, open, not this task's (owner: builder-trusted).** `probes/V.java`, no case. The walk looks a helper's
  parameter up by the model's name, and every other spelling of the emitter that differs from the IR name stops at
  the loop, `no IR local for loop parameter <spelling>`, on the walks of rounds 2 and 3 alike: a constructor's name
  (`none`: `j_none_`, `some`: `j_some_`), one of D7's four words in the name (`unsafe`: `un_safe`), a captured global
  (`Bool`: `Bool_`), and `t` together with `t_` (`t__`). Each is an honest refusal. The round 3 repair's own text
  leaves the last one out. One rule for all of them needs the emitter's spelling in the walk or in the package, which
  is a design question and not a repair of this task.
- **O7.** `scalarJoinSchema?` looks a join's parameter up by the model's name too (`env.index[name]?`). For `t_` it
  finds none, the join is not shared and the older relational walk takes it; `s20` and `s23` (eight joins after the
  loop) close that way. No stop found.
- **O2** stands: `run-cases.sh` exits 1 on the repaired tree, all 24 builds ok.
- **O5** stands. I did not elaborate `Tests.lean` this round: the library in place holds it built after this walk
  (`make proofs` found it current), and the repair above cannot reach it.

### What round 4 owes

The builder's text against `repair/ReferenceWalk-round3.patch`; `CASES='X|X-planted' run.sh --deep .` exit 0 under
both compilers with the validation check on `X`; the part `S|S-planted|N|W|Y` and `R|R-planted` again; `make proofs`.

## Builder request, round 4

Range `399f529c0..C2-T1zv`. Review the removal only. The person's
2026-12-02 decision splits off O4 after round 3 under PLAN §11.5 and §11.8.
`ReferenceWalk.lean` restores lookup by the helper's declared parameter
names and the inline scalar test. `ReferenceDivisionTests.lean` drops
the renamed-accumulator tests. The resulting refusal is
`no IR local for loop parameter` as on main. The division changes agreed
in rounds 1 through 3, including both F1 and F2 head advances and the
length/remainder test and guard, remain. The relevant contracts are
PLAN §6.3 and §8. The naming design is tracked under Failures under
triage in `STATUS.md`. [Proof notes](../notes/c2-t1zv.md#round-4)

### Checks

The checks ran in the foreground on cores 18 and 19, one Lean build at
a time. Logs are under `build/c2-t1zv/round4/`. The standalone
`bash scripts/lake.sh build +AchatesProof.Tv.Tests` ran alone with a
60-minute limit and exited 0 in 1,421.4 s. Its result was
`Built AchatesProof.Tv.Tests (1334s)` and
`Build completed successfully (327 jobs).` The log again has the
informational `index out of bounds` backtraces at `Tests.lean:4666`.

`bash tests/fixtures/review/C2-T1zv/run.sh .` exited 0 in 18.0 s,
`C2-T1zv review: ok` (2 theorems proved, 12 plants refused).
For `bash tests/fixtures/review/C2-T1zv/run.sh --deep .`, each row is its
own invocation with the indicated `CASES`.

| `CASES` | Exit | Wall (s) | Result line | Validated |
| --- | ---: | ---: | --- | ---: |
| `P-planted\|A\|P` | 0 | 310.0 | `C2-T1zv review: ok` | 84 |
| `C\|D\|B` | 0 | 274.8 | `C2-T1zv review: ok` | 72 |
| `diag-d-.*` | 0 | 202.8 | `C2-T1zv review: ok` | 14 |
| `diag-control-.*` | 0 | 202.2 | `C2-T1zv review: ok` | 14 |
| `F\|G` | 0 | 278.3 | `C2-T1zv review: ok` | 76 |
| `Q\|Q-planted` | 0 | 167.8 | `C2-T1zv review: ok` | 30 |
| `R\|R-planted` | 0 | 168.9 | `C2-T1zv review: ok` | 30 |
| `S\|S-planted\|N\|W\|Y` | 1 | 257.9 | `C2-T1zv review: 7 FAIL` | 14 |
| `X\|X-planted` | 1 | 107.5 | `C2-T1zv review: 4 FAIL` | 0 |

The seven agreed parts validated 320 of 320 accepted methods, with 0
uncovered. The F1 and F2 result lines were:

```text
PASS: R (ecj): 15 theorem(s) proved, 0 planted refused
PASS: R (ecj), the validation check: 15 accepted, 15 validated, 0 uncovered
PASS: R (javac): 15 theorem(s) proved, 0 planted refused
PASS: R (javac), the validation check: 15 accepted, 15 validated, 0 uncovered
PASS: R-planted (ecj): 10 theorem(s) proved, 5 planted refused
PASS: R-planted (javac): 10 theorem(s) proved, 5 planted refused
```

The O4 parts reproduced the expected refusals. The case lines below
abbreviate repeated `no IR local for loop parameter` messages. The
unchanged reviewer set judges a plant against its filed refusal, so an
earlier lookup stop also appears as a harness failure.

| Case result | Detail per compiler |
| --- | --- |
| `FAIL S (ecj)`, `FAIL S (javac)` | 19 methods stop at `t_`. |
| `FAIL S-planted (ecj)`, `FAIL S-planted (javac)` | 19 stop at `t_`, including 13 plants with an earlier refusal. |
| `PASS: Y (ecj)`, `PASS: Y (javac)` | 7 theorems proved and all 7 validated, with 0 uncovered. |
| `FAIL N (ecj)`, `FAIL N (javac)` | `n1` stops at `t_`. |
| `FAIL W (ecj)` | `w1` stops at `io_`. |
| `FAIL X (ecj)`, `FAIL X (javac)` | `x1` through `x10` stop at `t_`. |
| `FAIL X-planted (ecj)`, `FAIL X-planted (javac)` | 9 stop at `t_`, including 6 plants with an earlier refusal. |

`V` is the review's O6 probe and has no runner case.

| Command | Exit | Wall (s) | Result |
| --- | ---: | ---: | --- |
| `bash tests/fixtures/review/C2-T1zr/run.sh .` | 0 | 32.1 | `C2-T1zr review: ok` (7 theorems proved, 3 plants refused). |
| `bash tests/fixtures/review/C2-T1zr/run.sh --deep .` | 0 | 1,613.0 | `C2-T1zr review: ok` (108 PASS lines, 227 accepted, 227 validated, 0 uncovered). |
| `bash docs/runs/c2-t1zu/run-cases.sh` | 1 | 213.8 | All 24 builds `ok`. `unexpected: 12` against the archived failures (O2). |
| `bash docs/runs/c2-t1zq/run-cases.sh` | 0 | 161.3 | All 18 builds `ok`. Eight archived failures marked `UNEXPECTED` and ten controls `as-expected`, as before. |

`make proofs` exited 0 in 1,692.6 s. All 54 accepted methods across its
nine generated packages validated, with 0 uncovered. Its log
`build/c2-t1zv/round4/proofs.log` is 1,095,025 bytes, SHA-256
`a5d1fe1082d5eaef530ad8a9daf3bbdffd9ca8d25c5000b48c9a40c54733303b`.

```text
proof-models: ok (9 model(s) match the emitter)
replay: ok: 86045 declarations of 456 modules replayed from the toolchain, 650 unsafe or partial not added, 263 duplicate theorems checked and dropped
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
```

The root Gradle test and CLI install warm-up from `scripts/gate.sh`
exited 0 in 5.9 s. `make t0` exited 0:

```text
total ok wall=17.5 budget=60 limit=180.0 C=18.5 f=1.00 judged=18.5 Q=2/1 S=120.0
```

The cgroup reached its 6 GiB limit during the completed `make proofs`
run (`max 550`, `oom 0`, `oom_kill 0`). The gate runs later on lane T.

## Review — Round 4 (2026-12-03)

**Verdict: approved (round 4).** No finding. The round 4 change removes round 3's reading of a renamed loop local
(observation O4) and nothing else: `ReferenceWalk.lean` now differs from main's in `bindDivisions` only, a renamed loop
local is refused exactly as on main, the division changes of rounds 1 and 2 and round 3's repair of F1 and F2 are
unchanged, and no model with a renamed local is accepted that main refuses.

This round is the review of the removal after the person's split (2026-12-02), not a fourth round of the O4
dispute. O4, findings F3 and F4 and observation O6 are routed to a task of their own (`STATUS.md`, Failures under
triage) and are not judged here.

Reviewed: `399f529c0..af693d302`, `lean/AchatesProof/Tv/ReferenceWalk.lean` (6 lines added, 29 removed) and
`lean/AchatesProof/Tv/ReferenceDivisionTests.lean` (59 removed). No other trusted path, no golden, no file of
`docs/promise/`, no `assumes` word and no rule changed in the range. Read: this file's first lines, the round 4
request's range and checks, the builder's line in `STATUS.md` and the routed entry; the diff; main's and round 2's
texts of the same places. The tree was clean at the start. Cores 18 and 19, one Lean process at a time.

### The property

A loop's or a join's helper that takes an IR local under another spelling of the emitter is refused by the reference
walk as on main (`no IR local for loop parameter <spelling>`), honest or not: the narrowed change accepts no model
that main refuses for the name, and refuses none that main accepts. Outside that lookup the property of rounds 1 to 3
holds unchanged: each IR division takes the quotient of a model operation that the walk has proved equal to it, and
a spelling changes nothing of what is proved.

### The removal, by its text

```text
git diff 399f529c0..HEAD -- lean/      every hunk removes O4's text: `isScalarLocal`, `loopParameterNames`, their two
                                       uses (`repeatingLoop`, `joinEdge`), the scalar test back inline in
                                       `pointSchema`; the three renamed-accumulator tests and their model
git diff main...HEAD -- ReferenceWalk  one hunk group, `bindDivisions` (6 added, 2 removed): every lookup by name is
                                       main's text, byte for byte
git diff ff01ac675..HEAD -- lean/      `bindDivisions` as in repair/ReferenceWalk.patch (code lines equal, the doc
                                       comment worded otherwise) and the length/remainder test with its guard (33
                                       lines): round 3's repair of F1 and F2, whole
git diff 399f529c0..HEAD --stat        Walk.lean and Tests.lean untouched; outside lean/ only STATUS.md,
                                       docs/notes/c2-t1zv.md and this file
```

The inline scalar test in `pointSchema` is the removed function's body word for word, and main's. No use of
`loopParameterNames` or `isScalarLocal` is left in `lean/`.

### The removal, by replay against main's walk

A scratch library holds main's `ReferenceWalk.lean` (`git show main:…`, compiled against the library in place, 40 s);
a second one is the branch's library unchanged. Each package's `Tv.lean` was elaborated against both and the two
outputs compared whole (`cmp`):

```text
N (ecj, javac)          SAME   1 achates_tv error    n1: no IR local for loop parameter t_
W (ecj)                 SAME   1                     w1: … io_
S (ecj, javac)          SAME   19                    all at the loop, … t_ (s5, s14, s16, s17, s21 close)
S-planted (ecj, javac)  SAME   21                    the 19, and the plants of s5 and s16 by their own messages
X (ecj, javac)          SAME   10                    x1 to x10, … t_ (x11 to x14 close)
X-planted (ecj, javac)  SAME   10                    x4's plant by its own message, the others … t_
Y (ecj, javac)          SAME   0                     all seven close on both
V (ecj; O6, no case)    SAME   7                     j_none_, j_some_, un_safe, Bool_, t__ (three)
Z (ecj)                 differs by design            main stops z1 to z4 at the divisions (`no checked model binding
                                                     for irem`: O1, F1, F2); the branch closes all seven
```

Every one of the 22 wrong models of `plants-S.tsv` and `plants-X.tsv` is refused on both. Nothing with a renamed
loop local closes on the branch that main refuses, and nothing the other way.

### The set: `tests/fixtures/review/C2-T1zv/` (README.md, run.sh)

Changed in round 4, for the narrowed change:

- `expected/verdicts.tsv`: the O4 parts expect main's refusal. An honest model that main's walk refuses has a row
  marked `open` (a fourth cell; `tools/judge.py` reads it and reports it apart from the plants): `N` 1, `W` 1, `S` 19,
  `X` 10, and the honest neighbours inside `S` planted (6) and `X` planted (3). A wrong model of `S` planted or `X`
  planted keeps an unmarked row: 13 of 15 and 6 of 7 are now refused by the lookup's stop, which comes before the
  plant's own; `s5`, `s16` and `x4` by their own. `Y` is unchanged (all close, as on main).
- `expected/verdicts-o4.tsv` (not read by `run.sh`): round 3's 22 rows for those plants, for the task that repairs O4.
- `run.sh`: on an unplanted package with `open` rows the validation check must refuse the package whole (exit 1,
  `refused <package> package.build`, no `tv-check:` line), so nothing of it counts as validated.
- New: `probes/Z.java`, `expected/plants-Z.tsv`, cases `Z` and `Z-planted` under both compilers. Seven honest methods
  where the divisions that stay meet a local spelled `t_` that no lookup by name reads (F2's shape before a loop with
  the result in `t_`; F1's and F2's shapes in a body with `t_` a parameter the loop leaves alone, as dividend and as
  divisor; a body's local that takes two divisions and is divided twice in a condition; an if on two divisions after
  the loop; round 1's copy in the scalar walk on and by `t_`), and five wrong models through `t_`. No finding: all
  seven close and are validated, each plant is refused for its own reason.
- The probes' header comments (`N`, `S`, `W`, `X`, `Y`, `V`) and `README.md` say what holds since round 4; no probe's
  code or line count moved. Every other part (`P`, `A`, `C`, `D`, `B`, the diagnosis's cases, `F`, `G`, `Q`, `R` and
  their plants, the gate part) is unchanged.

The judge's new rows are not vacuous: an `open` row on a method that closes fails (`is proved, and main refuses it`),
a refused method without a row fails, another mark than `open` fails, another message fails (checked on `N`).

Gate (`run.sh .`): exit 0, `PASS: P-planted (ecj): 2 theorem(s) proved, 12 planted refused`, `C2-T1zv review: ok`.

`run.sh --deep .`, one command a part (`CASES`), all on the final files:

```text
P-planted|A|P        exit 0   C2-T1zv review: ok   84 validated
C|D|B                exit 0   C2-T1zv review: ok   72 validated
diag-d-.*            exit 0   C2-T1zv review: ok   14 validated
diag-control-.*      exit 0   C2-T1zv review: ok   14 validated
F|G                  exit 0   C2-T1zv review: ok   76 validated
Q|Q-planted          exit 0   C2-T1zv review: ok   30 validated, 14 planted refused under each compiler
R|R-planted          exit 0   C2-T1zv review: ok   30 validated, 5 planted refused under each compiler
S|S-planted|N|W|Y    exit 0   C2-T1zv review: ok   Y 14 validated; S, N, W refused by the validation check
X|X-planted          exit 0   C2-T1zv review: ok   X refused by the validation check
Z|Z-planted          exit 0   C2-T1zv review: ok   14 validated, 5 planted refused under each compiler
```

The seven agreed parts: 320 accepted, 320 validated, 0 uncovered, as the request says. The lines of F1 and F2 and of
the O4 parts:

```text
PASS: R (ecj): 15 theorem(s) proved, 0 planted refused
PASS: R (ecj), the validation check: 15 accepted, 15 validated, 0 uncovered
PASS: R (javac): 15 theorem(s) proved, 0 planted refused
PASS: R (javac), the validation check: 15 accepted, 15 validated, 0 uncovered
PASS: R-planted (ecj): 10 theorem(s) proved, 5 planted refused
PASS: R-planted (javac): 10 theorem(s) proved, 5 planted refused
PASS: S (ecj): 5 theorem(s) proved, 0 planted refused, 19 honest refused as on main (O4)
PASS: S (ecj), the validation check: the package is refused (package.build), nothing validated
PASS: S-planted (ecj): 3 theorem(s) proved, 15 planted refused, 6 honest refused as on main (O4)
PASS: N (ecj): 2 theorem(s) proved, 0 planted refused, 1 honest refused as on main (O4)
PASS: W (ecj): 2 theorem(s) proved, 0 planted refused, 1 honest refused as on main (O4)
PASS: X (ecj): 4 theorem(s) proved, 0 planted refused, 10 honest refused as on main (O4)
PASS: X-planted (ecj): 4 theorem(s) proved, 7 planted refused, 3 honest refused as on main (O4)
PASS: Y (ecj), the validation check: 7 accepted, 7 validated, 0 uncovered
PASS: Z (ecj): 7 theorem(s) proved, 0 planted refused
PASS: Z (ecj), the validation check: 7 accepted, 7 validated, 0 uncovered
PASS: Z-planted (ecj): 2 theorem(s) proved, 5 planted refused
```

The javac lines of `S`, `S-planted`, `N`, `X`, `X-planted`, `Y`, `Z` and `Z-planted` are the same. No timed assertion:
the set needs no entry in `TIMED_REVIEW_SETS`.

### Other runs

```text
tests/fixtures/review/C2-T1zr/run.sh .       exit 0, C2-T1zr review: ok
tests/fixtures/review/C2-T1zr/run.sh --deep  exit 0, C2-T1zr review: ok in each of six parts by CASES, which cover its
                                             28 packages (108 PASS lines: 18, 18, 28, 16, 14, 14; 227 accepted, 227
                                             validated, 0 uncovered)
bash docs/runs/c2-t1zu/run-cases.sh          24 of 24 builds ok; the twelve controls as-expected; exit 1,
                                             `unexpected: 12` (O2, as in rounds 1 to 3)
scripts/lake.sh build --no-build             exit 0, `All targets up-to-date (401 jobs)`: every module of the library,
  AchatesProof +AchatesProof.Tv.Tests        `Tests.lean` and `ReferenceDivisionTests.lean` among them, is built from
  +AchatesProof.Tv.ReferenceDivisionTests    this commit's sources, and its replayed log has no error line
```

Not run by me: `make proofs` and a fresh elaboration of `Tests.lean` (28 and 24 minutes in the request's record, at
this container's 6 GiB limit). The request records both as passed on this tree; Lake's check above shows that the
library those two build is the one in place for these sources; and the walk's text is round 2's with the filed
patch, on which round 2 elaborated `Tests.lean`. The gate runs the proofs again before the merge.

### What I tried that did not break it

- **Another path for a renamed local.** `Z`: the spelling `t_` on every route of the kept division changes that does
  not look a helper's parameter up by name (a `let` before, in and after a loop; a helper's parameter the loop leaves
  alone, as dividend and divisor; the scalar walk's copy). The honest models close, the wrong ones are refused for
  their own reason: the kept changes neither stop at the spelling nor accept through it.
- **A wrong model behind the lookup.** All 22 plants of `S` and `X` and the honest neighbours: refused on the branch
  with main's output byte for byte; the three whose plant is reached before the lookup (`s5`, `s16`, `x4`) by the
  plant's own message.
- **The other spellings** (`V`, O6): main's seven refusals, the same output.
- **A kept array named like the package** (`Y`): closes on main and on the branch alike; the removal takes nothing
  from it.
- **F1 and F2 without O4's text.** `R`, `R` planted, `F`, `G`, `Q`, `Q` planted and `B` on the final tree: as in
  round 3; the length/remainder test and its guard are in the library in place.
- **A leftover of the removed text.** None in `lean/` (`loopParameterNames`, `isScalarLocal`, the test's model).

### Observations

- **O4, F3, F4, O6: routed, not judged here** (`STATUS.md`, Failures under triage; owner: architect, then
  builder-trusted). The set now pins main's refusal for them (the rows marked `open`), so the two commands that
  entry gives to reproduce them exit 0 and show the refusals as `honest refused as on main (O4)` lines; the entry's
  words "reproduce with" should be read so. The task that repairs O4 turns the `open` rows, restores
  `expected/verdicts-o4.tsv`'s rows for the plants, and takes `repair/ReferenceWalk-round3.patch`, which was cut
  against round 3's walk (`0f514ad68`) and does not apply to this tree.
- **O7** (round 3) stands as on main: `scalarJoinSchema?` looks a join's parameter up by name; no stop found.
- **O2** stands: `run-cases.sh` exits 1 on the repaired tree, all 24 builds ok.
- **O5** stands: `Tests.lean` near this container's memory limit; not elaborated by me this round (above).

## Builder request, round 5

Range `67017bbe1..C2-T1zv`. Review the addition of
`import AchatesProof.Tv.ReferenceDivisionTests` to `AchatesProof.ScanTest`.
The import brings that module into the library's native-reduction census,
as required by the M8-T5n import-closure check and the trusted-component
gate in PLAN §10.1. [Census repair note](../notes/c2-t1zv.md#round-5-census-repair)

The worktree started clean at `2ea7a402f`. The merge of `main` at
`3ce45e242` produced `67017bbe1`. The checks ran in the foreground on
lane T, cores 0, 2, 4 and 6, with 16 GiB. The census and proof commands
each had a 60-minute outer limit.

| Foreground check | Exit | Wall seconds | Result lines |
| --- | ---: | ---: | --- |
| `bash tests/fixtures/review/M8-T5n/run.sh .` | 0 | 60.003 | `Leaf.lean ok`, `Census.lean ok`, `collide ok`, `BuildConfig ok`, `M8-T5n review: ok` |
| `make proofs` | 0 | 682.199 | `audit-axioms: ok`, `check-proof-statements: ok` (54 `Sem.tv` theorems), `proofs: ok` |
| Root Gradle warm-up using the command in the lane T note | 0 | 176.331 | Tests and CLI install completed |
| `make gate` | 2 | 1803.3 | `M8-T5n ok` (43.1 s), `C2-T1zv ok` (17.7 s), `total FAILED, wall-clock limit` |
| `make t0` | 0 | 13.4 | `total ok`, 12.7 judged CPU seconds of a 240.0-second share |

The single gate counts under CLAUDE.md's busy-host rule. The one-minute
load was 1.30 at startup, 10.65 near the cutoff and 10.97 at the end.
The wall limit ended the generated-code build and review sets M5-T1a,
M12-T7h and M0-T3b. The generated-code build was still reaching new
packages in the final seconds. M5-T1a still had an active Java child at
23:57:48 UTC, and M12-T7h was removing its scratch tree at the cutoff.
M0-T3b was dispatched with 3.1 seconds left. Its process had exited by the
time the supervisor took its diagnostic, so the record for this set is
limited to dispatch and timeout. Other unfinished rows are marked
`not started` in the table. [Timing evidence](../notes/c2-t1zv.md#round-5-census-repair)

### Lane T gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.4      1.3
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  1.5   1796.9      1.7
achates fixtures lint                        ok                  0.3   1794.9      0.5
achates fixtures build                       ok                  1.7   1794.5      2.4
achates fixtures list                        ok                  1.0   1792.7      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.8   1791.6      0.8
semantics sentence citations                 ok                  0.3   1789.8      0.1
deep verdict judge self-test                 ok                  1.2   1789.4      1.2
make check-promise                           ok                  0.0   1788.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.1
mutation runner self-test                    ok                 50.3   1789.4     56.2
gradle build                                 ok                953.0   1794.9      3.7
coverage rule (achates coverage)             ok                  1.6   1791.6      1.0
licenses of the public fixtures (achates licenses check) ok                  4.9   1791.6      2.3
build of generated code                      OVER LIMIT       1549.4   1548.0     59.3
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           not started           -        -        -
JDK/Kotlin model closure (49 roots)          not started           -        -        -
make check-roles                             ok                  1.1     90.6      0.3
proofs                                       ok                127.6   1548.0    100.2
review fixtures: M8-T7-r9                    ok                 85.8   1187.9     39.7     1.01     39.3             -
review fixtures: M8-T7-r8                    not started           -        -        -
review fixtures: M8-T7-r7                    not started           -        -        -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r5                    ok                101.8   1214.9     46.6     1.01     46.1             -
review fixtures: M8-T7-r12                   not started           -        -        -
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   not started           -        -        -
review fixtures: M8-T5u                      ok                 11.3     89.4      5.9     1.14      5.1             -
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      not started           -        -        -
review fixtures: M8-T5n                      ok                 43.1   1503.4     40.5     1.08     37.4             -
review fixtures: M8-T5l                      not started           -        -        -
review fixtures: M8-T5j                      not started           -        -        -
review fixtures: M8-T5i                      not started           -        -        -
review fixtures: M8-T5e                      ok                 12.2     79.2      6.2     none      6.2             -
review fixtures: M8-T3c                      ok                 21.0     77.8     12.3     1.09     11.2             -
review fixtures: M8-T3b                      ok                 14.6    136.2      9.2     1.09      8.5             -
review fixtures: M8-T3a                      ok                 20.9     73.7     11.0     1.09     10.1             -
review fixtures: M8-T1b                      ok                 18.2    177.1     10.2     1.10      9.2             -
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T4e                      ok                157.4    317.8     36.4     1.00     36.4             -
review fixtures: M6-T4c                      ok                 81.3    249.2     24.1     1.00     24.1             -
review fixtures: M6-T4b                      ok                 58.3    543.9     32.3     1.07     30.1             -
review fixtures: M6-T4b-f1                   ok                 30.2    493.2     20.3     1.13     17.9             -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 19.3    303.3     15.1     1.11     13.5             -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 56.9    375.2     28.0     1.07     26.0             -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok                 47.6    397.1     21.0     1.04     20.1             -
review fixtures: M6-T2b                      ok                 22.3    129.8     12.1     1.09     11.1             -
review fixtures: M6-T2a                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok                 17.5     58.6     12.5     1.11     11.3             -
review fixtures: M6-T1d                      ok                 80.8    626.7     24.6     1.01     24.4             -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      not started           -        -        -
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      not started           -        -        -
review fixtures: M5-T2c                      ok                 62.0    753.3     30.5     1.01     30.0             -
review fixtures: M5-T2b                      ok                 13.0     56.5      6.1     none      6.1             -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 25.0     52.4      9.8     1.11      8.8             -
review fixtures: M5-T1c                      ok                 23.0    128.4     14.7     1.09     13.5             -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      OVER LIMIT         42.2     40.7      8.5     1.08      7.9             -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 23.7    160.2     15.0     1.10     13.6             -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      not started           -        -        -
review fixtures: M4-T6                       not started           -        -        -
review fixtures: M4-T4b                      ok                 72.3    618.2     24.5     1.01     24.3             -
review fixtures: M4-T4a                      ok                 56.3    397.1     22.4     1.04     21.4             -
review fixtures: M4-T3b                      not started           -        -        -
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      not started           -        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      not started           -        -        -
review fixtures: M4-T1d                      not started           -        -        -
review fixtures: M4-T1c                      not started           -        -        -
review fixtures: M4-T1a                      not started           -        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     not started           -        -        -
review fixtures: M4-T15b                     not started           -        -        -
review fixtures: M4-T15a                     not started           -        -        -
review fixtures: M4                          not started           -        -        -
review fixtures: M4-F4                       ok                 21.1     27.1      9.4     1.08      8.7             -
review fixtures: M4-F2                       not started           -        -        -
review fixtures: M3-T6                       ok                 61.8    543.8     24.4     1.07     22.7             -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      not started           -        -        -
review fixtures: M3-T18                      not started           -        -        -
review fixtures: M3-T16b                     ok                 25.3    303.0     13.3     1.08     12.3             -
review fixtures: M3-T13a                     ok                118.8   1038.6     36.9     1.00     36.9             -
review fixtures: M3-T11                      ok                 20.3    348.9     15.2     1.07     14.2             -
review fixtures: M3-S1                       ok                 25.7     43.2     11.9     1.08     11.0             -
review fixtures: M3-D2spike                  ok                 37.1    485.2     26.1     1.12     23.3             -
review fixtures: M2-T6a                      ok                 34.1    527.7     20.2     1.07     18.8             -
review fixtures: M2-T3b                      ok                134.0   1419.2     25.2     1.02     24.7             -
review fixtures: M2-T3a                      ok                 24.2    427.5      8.4     1.11      7.5             -
review fixtures: M2-T1e                      ok                  6.5   1112.9      0.1
review fixtures: M2-T1d                      ok                  0.6   1097.1      0.1
review fixtures: M2-S1                       ok                  9.8    107.2     11.5     1.12     10.3             -
review fixtures: M1-T3                       ok                 15.1    390.8      6.6     1.04      6.3             -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 14.5    644.1     14.6     1.10     13.1             -
review fixtures: M12-T9                      ok                 89.1   1456.2     46.6     1.02     45.3             -
review fixtures: M12-T7m                     ok                115.7   1366.8     24.8     1.02     24.2             -
review fixtures: M12-T7l                     ok                106.0    956.5     37.4     1.03     36.2             -
review fixtures: M12-T7k                     ok                 34.9    691.1     32.5     1.04     31.0             -
review fixtures: M12-T7j                     ok                 30.3    121.2     15.4     1.12     13.7             -
review fixtures: M12-T7i                     ok                 83.5    918.9     23.3     1.03     22.4             -
review fixtures: M12-T7h                     OVER LIMIT         18.8     17.3      7.0
review fixtures: M12-T7g                     ok                 76.6    604.4     22.3     1.01     22.1             -
review fixtures: M12-T7f                     ok                 30.1    462.7     17.9     1.08     16.5             -
review fixtures: M12-T7e                     ok                 25.7    105.1     14.7     1.12     13.1             -
review fixtures: M12-T7d                     ok                 37.0    167.0     19.1     1.10     17.3             -
review fixtures: M12-T7c                     ok                 62.9   1251.0     34.1     1.09     31.1             -
review fixtures: M12-T7b                     not started           -        -        -
review fixtures: M12-T7a                     ok                 29.3    281.9     15.3     1.08     14.1             -
review fixtures: M12-T6a                     ok                 55.2   1097.1     28.6     1.06     26.9             -
review fixtures: M12-T5d                     ok                 36.8    339.9     26.3     1.07     24.5             -
review fixtures: M12-T5c                     ok                 26.5    780.9     24.5     1.12     21.8             -
review fixtures: M12-T5b                     ok                 23.1     97.2     13.5     1.14     11.7             -
review fixtures: M12-T5a                     ok                 21.0    328.4     15.2     1.07     14.2             -
review fixtures: M12-T4                      ok                138.5   1095.1     32.3     1.00     32.3             -
review fixtures: M12-T4c                     ok                 54.5    481.8     29.6     1.08     27.4             -
review fixtures: M12-T3                      not started           -        -        -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T10b                    ok (memoized)       0.0        -        -
review fixtures: M12-S7                      ok                 30.2    158.7     17.0     1.10     15.4             -
review fixtures: M12-S4                      not started           -        -        -
review fixtures: M12-S3a                     ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok                 25.3    848.2     11.4     1.07     10.6             -
review fixtures: M0-T5                       ok                 10.2    654.5      9.2     1.10      8.3             -
review fixtures: M0-T4                       ok                  7.7     66.5      4.6     1.09      4.2             -
review fixtures: M0-T3b                      OVER LIMIT          4.6      3.1      0.0     none      0.0             -
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: C2-T1zv                     ok                 17.7    446.1      9.1     1.08      8.4             -
review fixtures: C2-T1zr                     ok                 31.5    424.3     17.4     1.11     15.6             -
review fixtures: C2-T1zn                     not started           -        -        -
review fixtures: C2-T1zc                     not started           -        -        -
review fixtures: C2-T1x                      ok                 29.9    432.4     23.8     1.08     22.1             -
review fixtures: C2-T1w                      ok                 70.2    249.1     23.3     1.00     23.3             -
review fixtures: C2-T1s                      ok                 69.8   1284.8     39.8     1.09     36.4             -
review fixtures: C2-T1n                      not started           -        -        -
review fixtures: C2-T1k                      ok                 24.0    277.6     16.3     1.08     15.0             -
review fixtures: C1-S5-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.1   1104.4      3.8
determinism check (extract, lean twice, cmp) ok                 43.3   1547.9     22.7
near-miss quick (11 programs, all compilers) not started           -        -        -
review fixtures: M6-S1-f4                    ok                202.8    822.8     32.6     1.00     32.3             -
review fixtures: M6-flake8                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   not started           -        -        -
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      not started           -        -        -
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      not started           -        -        -
review fixtures: M3-T12                      ok                228.9    841.5     15.6     1.00     15.5             -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok                  0.2    835.0      0.1
review fixtures: M1-T6                       ok                 50.8    834.5     23.2     1.00     23.0             -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M12-T2d                     ok (memoized)       0.0        -        -
diff --profile quick, fixtures + generated   not started           -        -        -
evidence --all                               not started           -        -        -

total FAILED, wall-clock limit wall=1803.3 limit=1800 C=5025.9 f=1.00 judged=5025.9 Q=4/1 S=2400.0 tier=gate host-load=10.97
```

## Review — Round 5 (2026-12-05)

**Verdict: approved (round 5).** No finding. The round 5 change is one line, `import
AchatesProof.Tv.ReferenceDivisionTests` in `lean/AchatesProof/ScanTest.lean`. It brings the test module this task added
under the library's native-reduction census and changes nothing else: no text of the walk, no rule, no test, no other
import. The M8-T5n set, which stopped the lane T gate after round 4, passes.

Reviewed: `67017bbe1..9b1baadd0` (the branch's head). Read: this file's first lines, the round 5 request's range and
its table of checks, the diff, `ScanTest.lean` whole, `ReferenceDivisionTests.lean` whole, the M8-T5n set's
`Census.lean` and `run.sh`, PLAN §10.1. The tree was clean at the start and `main` (`3ce45e242`) holds nothing the
branch lacks. Cores 18 and 19, 6 GiB, one Lean process at a time.

### The property

Every module of the build that a suite file may import is in the import closure of `AchatesProof.ScanTest`, so a
library change that adds a constant referring to `Lean.reduceBool` or `Lean.reduceNat` fails the build of the test
module (the M8-T5n set, checks 1 and 2). The change that restores it must leave what the walk proves and accepts as
round 4 left it, drop no module from the closure and stop no check.

### The range, by its text

```text
git diff --stat 67017bbe1..HEAD            four files: ScanTest.lean (1 added), STATUS.md (2 added), docs/notes/c2-t1zv.md
                                           (27 added), this file (264 added, the status line changed)
git diff -U0 67017bbe1..HEAD -- docs STATUS.md
                                           the notes' hunk starts after the old last line (636) and this file's after
                                           its old last line (1042): both append; no earlier review text is touched;
                                           STATUS.md gains one entry at line 74
git diff 67017bbe1..HEAD -- lean/          one added line, between `Tv.Method` and `Tv.Tests`; no line removed
git diff 0633a2f84..HEAD -- lean frontend scripts tests Makefile agents ops .claude conformance corpora
                                           the same one line: since round 4's approval nothing else of the product,
                                           the scripts, the fixtures or the review sets changed, the merge of main
                                           included (it brought docs/runs, STATUS.md and verified/ only)
git show --cc 67017bbe1                    the merge's only combined hunk is STATUS.md, both sides' lines kept
```

So `Walk.lean`, `ReferenceWalk.lean`, `Tests.lean` and `ReferenceDivisionTests.lean` are byte for byte what round 4
approved, and the walk's text cannot prove or accept anything it did not then.

### What the import can reach

- **Nothing imports `ScanTest`** (no `import AchatesProof.ScanTest` under `lean/`, `scripts/` or the review sets), so
  the added import changes the environment of that one module only.
- **The module's own imports were already in the closure.** With the base's `ScanTest` the census names
  `AchatesProof.Tv.ReferenceDivisionTests` as the only module outside (probe 6 below), so `Tv.Tactic` and
  `Tv.TestWords` were inside. The environment of `ScanTest` grows by that module's declarations and nothing else.
- **Those declarations change no check of `ScanTest`.** The module declares no syntax, macro, attribute, instance,
  option or initializer: two IR methods, their documents and models, the equations `achates_tv_test_equations`
  derives, two theorems and two guarded refusals, all under its own namespace (two private helpers too).
  `ScanTest.lean` compiled fresh against the package ends with exit 0 and no message (32 s; the base's text takes 31
  to 32 s, so the import adds no cost a set would see), so each of its guarded messages is what it was.
- **No module leaves the scan and no check stops.** The diff removes no import. The census counts 1,048 importable
  modules, all in the closure. `ReferenceDivisionTests.lean` compiled fresh ends with exit 0 and no message (4 s):
  its two theorems are proved and its two wrong models are still refused with the guarded lines. The library's glob
  (`AchatesProof.*`) built the module before the change and builds it now; the scripts' module lists come from walks
  of the tree (`scripts/proof-suite.sh`), none from `ScanTest`'s imports.

### Probes (scratch under `build/r5/`, not filed)

A referrer planted in the module (`def reviewC2T1zvR5Native (b : Bool) : Bool := Lean.reduceBool b`, appended to a
copy of `ReferenceDivisionTests.lean` and compiled alone beside links to every other olean), and the base's
`ScanTest.lean` (`git show 67017bbe1:…`, one line less) compiled the same way:

| # | Probe | Wanted | Got |
| --- | --- | --- | --- |
| 2 | the branch's `ScanTest.lean` against the planted library | fails, names the plant | exit 1, `ScanTest.lean:89:0: error: native reduction census changed: constants [Lean.reduceNat, Lean.reduceBool, reviewC2T1zvR5Native, …`; no other error |
| 3 | the base's `ScanTest.lean` against the planted library | passes: the gap the round repairs | exit 0, no message |
| 4 | M8-T5n's `Census.lean` against the planted library | fails, names the plant | exit 1, `census over 1048 importable modules: constants [… reviewC2T1zvR5Native …` |
| 6 | M8-T5n's `Census.lean` with the base's `ScanTest.olean` first | fails, names the one module | exit 1, `1 of 1048 modules a suite file may import are outside the import closure of AchatesProof.ScanTest, so the library's census does not measure them: [AchatesProof.Tv.ReferenceDivisionTests]` |

Probe 3 against probe 2 is the repair at work: before the import the library's own test did not measure the module,
now it does. Probe 6 shows the gate's failure was this module alone and that the passing census below is not vacuous.

### Sets run

| Command | Exit | Wall | Result lines |
| --- | ---: | ---: | --- |
| `bash tests/fixtures/review/M8-T5n/run.sh .` | 0 | 67 s | `Leaf.lean ok`, `Census.lean ok`, `collide ok`, `BuildConfig ok`, `M8-T5n review: ok` |
| `bash tests/fixtures/review/C2-T1zv/run.sh .` | 0 | 13 s | `PASS: P-planted (ecj): 2 theorem(s) proved, 12 planted refused`, `C2-T1zv review: ok` |
| `bash tests/fixtures/review/M8-T5q/run.sh .` | 0 | 5 s | `Line.lean ok`, `scan ok`, `M8-T5q review: ok` |
| `scripts/lake.sh --root .. build --no-build AchatesProof` (from `lean/`) | 0 | under 1 s | `All targets up-to-date (401 jobs).` |

The 1-minute load was under 1 at each start.

### Fixtures

None filed: no finding. The property is kept caught by the M8-T5n set's `Census.lean` (check 1, every module of the
build), which the gate runs; a copy of it in this set would test the same line twice. This set is unchanged.

### Observations

- **O1 (the gate).** The request's gate ended at its wall-clock limit on a busy host with 39 rows not started and four
  ended by the limit; whether it counts is the operator's reading of CLAUDE.md, not this review's. Of the sets that
  name `ScanTest` (M8-T5n, M8-T5q, M12-T7g, by search), M8-T5n and M12-T7g passed in that gate and M8-T5q, which did
  not start there, passes here. No other set compiles `ScanTest` or reads its imports, so the rows that did not run
  are not reached by this line; they are still owed by the merge gate for the merge of main.
- **O2 (not run).** `make proofs` (the request records exit 0 on lane T) was not repeated in this container. In its
  place: the up-to-date check above on the commit's sources, and the fresh compiles of `ScanTest.lean` and
  `ReferenceDivisionTests.lean`. `Tests.lean` is unchanged since round 4 and was not elaborated again.
- **O3 (unchanged).** O4, F3, F4 and O6 stay with their own task (`STATUS.md`, Failures under triage); the `open`
  rows of this set's `expected/verdicts.tsv` are as round 4 left them.
