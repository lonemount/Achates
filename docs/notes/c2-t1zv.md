# C2-T1zv — repeated scalar division in translation validation

The repair starts at `b5c247f96`, the merged C2-T1zu diagnosis. Verification
runs on cores 18 and 19 in the 6 GiB lane beside C2-T1l.

## Rule and proof

The scalar walk now tries to reuse a successful model division or remainder
when an earlier model bind used the same Java primitive and Lean finds the
whole operation definitionally equal. It checks for an exact match first.
For example, with `let copy := a`, `Java.idiv a 3#32` and
`Java.idiv copy 3#32` are convertible by substitution of the local definition.
Lean conversion lets the earlier proof `prior = .ok q` inhabit the required
premise `op = .ok q`. Both directions of `bind_repeat` use that premise
to rewrite the bind and prove its continuation at `q`. The convergence variants
use the same equation.
[Lean Language Reference §4](https://lean-lang.org/doc/reference/latest/The-Type-System/)

The IR expression reconstructs the primitive application from the values
proved for its own operands. Its `expr_idiv`, `expr_irem`, `expr_ldiv` or
`expr_lrem` lemma requires the equality of that application to `.ok q` before
`expr_binop` proves the IR expression's result. The kernel checks both uses of
the equality. The earlier bind obtained its result equation under a proved
successful divisor check. The walk visits the explicit checks and
compares the condition, assignment or return against the model. Thus the
result can be reused exactly where Lean has established that the operation
returns it. The shared result also appears in each occurrence in the model
continuation, which is why the later expression comparison can succeed.
See `Boundary.lean`, `Convergence.lean` and `Step.lean` in `AchatesProof/Tv`.
The corresponding specifications are PLAN §§4 (D2, D3), 6.1 and 8, and the
IR specification §§3.2.1, 3.3 and 5.

## Near-miss

`AchatesProof/Tv/Tests.lean` exercises `achates_tv` with one parameter, one
copy, two divisor checks and a return of two divisions' difference. The
class D example uses two divisors of 3. Its near-miss changes the second
divisor to 2 and keeps the genuine division calls and checks. The honest
model returns the difference. The planted model uses the second result
twice. At `a = 2`, the two quotients are 0 and 1, so the IR and honest
model return −1 and the plant returns 0. The test checks for the refusal at
the return, `completion differs from the model result`.
[JVMS SE 21 §6.5, `idiv`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.idiv)

## Checks

The root warm-up used the `gradle_and_cli` test and install command from
`scripts/gate.sh`. It exited 0 (`real 485.31`). The Lean library build used
existing dependency products copied from the release worktree by reading its
Lake build directory. Lake rebuilt the changed walk and its dependents in
this worktree. Verification ran one Lean build at a time.

`bash scripts/lake.sh build AchatesProof AchatesProof.Tv.Tests` exited 0 in
1,520 s. The focused check also ran the two positive tests and the
`#guard_msgs` case in isolation through `scripts/lake.sh env lean`, exiting 0.
The full test module replayed the four informational `index out of bounds`
traces recorded by C2-T1zr at the corresponding source line.

```text
✔ [330/400] Built AchatesProof.Tv.Walk (11s)
ℹ [398/400] Built AchatesProof.Tv.Tests (1331s)
Build completed successfully (400 jobs).
focused-near-miss exit 0
error: achates_tv: test.C#copiedDivision(I)I: stuck at statement /body/3 (return), forward
completion differs from the model result
```

The last two lines are the diagnostic asserted by `#guard_msgs`.

### C2-T1zu diagnosis cases

`bash docs/runs/c2-t1zu/run-cases.sh "$PWD/build/c2-t1zv/class-d"` ran in
179 s. All 24 Tv builds succeeded. The runner recorded `unexpected: 12` and
exited 1 because its archived expectations require the twelve class D
builds to fail. The twelve control result lines matched the diagnosis.

```text
d-if                         ecj=ok javac=ok
d-if-int                     ecj=ok javac=ok
d-if-constant-dividend       ecj=ok javac=ok
d-assign                     ecj=ok javac=ok
d-return                     ecj=ok javac=ok
d-caller                     ecj=ok javac=ok
control-same-local           ecj=ok javac=ok
control-not-a-copy           ecj=ok javac=ok
control-separate-statements  ecj=ok javac=ok
control-locals-only          ecj=ok javac=ok
control-conversion-only      ecj=ok javac=ok
control-caller-after-repair  ecj=ok javac=ok
```

### Stock replay

The diagnosis's `stock-replay.py` read release run
`run-14082072840659827256` and its generator output for seed
`s20261129-n9999`. The command exited 0 in 72 s. All six builds printed
`no achates_tv error`. Every closure method reported `IR same, model same`
against both stock unit `c1824` and covering document `d0430`.

| Compiler | `gen.G9122#h0(I)J` | `gen.G9122#m1(IIJ)J` |
| --- | --- | --- |
| ecj | `Tv:0,3.0 s` | `Tv:0,9.4 s` |
| javac | `Tv:0,3.5 s` | `Tv:0,9.3 s` |
| kotlinc | `Tv:0,3.9 s` | `Tv:0,11.6 s` |

### C2-T1zq diagnosis cases

`bash docs/runs/c2-t1zq/run-cases.sh "$PWD/build/c2-t1zv/earlier"` exited 0
in 165 s. All 18 builds produced `ok`, matching the C2-T1zr repair record.
The runner marked eight historical failures `UNEXPECTED` and ten controls
`as-expected`.

```text
j1-loop-block                   ecj=ok javac=ok
j1-loop-block-backward          ecj=ok javac=ok
j1-control-live-after           ecj=ok javac=ok
j1-control-no-later-loop         ecj=ok javac=ok
j1-control-plain-loop           ecj=ok javac=ok
j2-recursive                    ecj=ok javac=ok
j2-control-one-join             ecj=ok javac=ok
c-after-failing-callee          ecj=ok javac=ok
c-control-after-passing-callee  ecj=ok javac=ok
```

### Review sets

A search for `achates_tv|Tv/Walk` in the review sets’ `run.sh` and `tools/`
files selected 17 sets including C2-T1zr. Each ran as `bash run.sh .`,
with `JOBS=1` and `LEAN_NUM_THREADS=1` for the verification series.

```text
C2-T1k · exit 0 · 37 s · C2-T1k review: ok
C2-T1n · exit 0 · 16 s · C2-T1n review: ok
C2-T1zr · exit 0 · 33 s · C2-T1zr review: ok
C2-T2c · exit 0 · 0 s · C2-T2c review set: all ok
M12-S7 · exit 0 · 32 s · M12-S7: 0 failure(s)
M12-T4 · exit 0 · 61 s · M12-T4 review: 0 failure(s)
M12-T5a · exit 0 · 31 s · M12-T5a: 0 failure(s)
M12-T5b · exit 0 · 24 s · M12-T5b: 0 failure(s)
M12-T5c · exit 0 · 46 s · M12-T5c: 0 failure(s)
M12-T5d · exit 0 · 51 s · M12-T5d: 0 failure(s)
M12-T7a · exit 0 · 51 s · M12-T7a review: 0 failure(s)
M12-T7b · exit 0 · 14 s · M12-T7b review: ok
M12-T7c · exit 0 · 71 s · M12-T7c review: ok
M12-T7e · exit 0 · 29 s · M12-T7e review: ok
M12-T7h · exit 0 · 22 s · M12-T7h review: all checks passed
M2-T3b · exit 0 · 48 s · M2-T3b review fixtures: all ok
M8-T7-r9 · exit 0 · 85 s · PASS: both names preserve the missing-witness refusal
```

`bash tests/fixtures/review/C2-T1zr/run.sh --deep .` exited 0 in 1,631 s.
It passed 57 package builds, 47 validation checks and four backward-only
checks. The validation checks reported 227 accepted, 227 validated and
0 uncovered in total.

```text
PASS: N (ecj), the validation check: 13 accepted, 13 validated, 0 uncovered
PASS: N (javac), the validation check: 13 accepted, 13 validated, 0 uncovered
PASS: X-planted (ecj): 1 theorem(s) proved, 1 planted refused
PASS: X-planted (javac): 1 theorem(s) proved, 1 planted refused
C2-T1zr review: ok
```

### Proof suite

`make proofs` exited 0 in 1,693 s. Its raw log `build/c2-t1zv/proofs.log`
is 1,095,024 bytes with SHA-256
`758ef3317c55853e35884173898ec80b008689d5367afbc53fedfd04c1efa629`.

```text
proof-models: ok (9 model(s) match the emitter)
replay: ok: 85934 declarations of 455 modules replayed from the toolchain, 648 unsafe or partial not added, 263 duplicate theorems checked and dropped
tv-check: 6 accepted, 6 validated, 0 uncovered
tv-check: 4 accepted, 4 validated, 0 uncovered
tv-check: 7 accepted, 7 validated, 0 uncovered
tv-check: 5 accepted, 5 validated, 0 uncovered
tv-check: 5 accepted, 5 validated, 0 uncovered
tv-check: 6 accepted, 6 validated, 0 uncovered
tv-check: 9 accepted, 9 validated, 0 uncovered
tv-check: 8 accepted, 8 validated, 0 uncovered
tv-check: 4 accepted, 4 validated, 0 uncovered
audit-axioms: 82312 declarations audited, 50638 use standard axioms (propext, Classical.choice, Quot.sound)
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
```

### Commit checks and gate

`make t0` exited 0.

```text
total ok wall=23.0 budget=60 limit=180.0 C=25.2 f=2.05 judged=12.2 Q=2/1 S=120.0
```

The cgroup recorded zero OOM events or kills during the checks. `make gate`
is deferred to lane T while the release run occupies the host.

## Round 2

### Bytecode, IR and model

Round 2 starts at `362287563`, the round 1 approval. Copy the reviewer's
`probes/F.java` to `build/c2-t1zv/round2/src/t/F.java` and run the one-method
reproduction from `docs/runs/c2-t1zu.md` with entry `t.F#f2([II)I` and
compiler `ecj` or `javac`. Both baseline builds report
`stuck at statement /body/2/body/4 (assign), forward` and
`no checked model binding for idiv`.

```bash
ACHATES_NO_REBUILD=1 bash docs/runs/c2-t1zq/repro.sh \
  build/c2-t1zv/round2/src/t/F.java 't.F#f2([II)I' \
  build/c2-t1zv/round2/base-ecj ecj
javap -c -p -classpath build/c2-t1zv/round2/base-ecj/classes t.F
```

| Compiler | First division | Second division | Addition and assignment |
| --- | --- | --- | --- |
| ecj | `8: iload_3; 9: iconst_3; 10: idiv` | `11: iload_3; 12: iconst_5; 13: idiv` | `14: iadd; 15: iadd; 16: istore_2` |
| javac | `11: iload_3; 12: iconst_3; 13: idiv` | `14: iload_3; 15: iconst_5; 16: idiv` | `17: iadd; 18: iadd; 19: istore_2` |

In both bytecode files, slots 2 and 3 hold `s` and `i`. Both IR loop bodies have
`check.divisor(3)` and `check.divisor(5)` at indices 2 and 3, then
`assign s (iadd s (iadd (idiv i 3) (idiv i 5)))` at index 4.
The emitted `Funs.lean` lines 17–21 check 3, check 5, bind
`Java.idiv i 3#32` to `q1`, bind `Java.idiv i 5#32` to `q2`, and
compute `Java.iadd s (Java.iadd q1 q2)`. The JVM's constant divisors cannot
throw, and the two additions use the same 32-bit results in all three forms.
[JVMS SE 21 §6.5, `idiv`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.idiv) · [IR order of effects](../ir-spec.md#5-order-of-effects)

### Why the second lookup failed

`ReferenceWalk.walk` normalizes the current model head in `advanceReads`
before calling `bindDivisions`. After binding the first `idiv`,
`bindDivisions` applies the continuation to its proved quotient `q` and
recurses. At that point the loop body's remaining binds are inside the
operation of the outer bind that returns the loop result. A trace of that
model after the first quotient shows the shape in both directions.

```lean
do
  let s ← do
    let q2 ← Java.idiv i 5#32
    let s := Java.iadd s (Java.iadd q q2)
    let i := Java.iadd i 1#32
    t.F.f2.loop0 (some w) s i
  JResult.ok s
```

The backward trace has `approx s i` at the recursive call. The outer
bind's operation has head `Bind.bind`. `bindDivisions` previously returned
there because that head was outside the four checked primitives. The
`ReferenceEval.expression` traversal of the assignment could retrieve
the equation for `Java.idiv i 3#32` and had no equation for
`Java.idiv i 5#32`. Lean elaborates monadic `let … ← …` into a bind with
the rest of the block as its continuation. The pinned elaborator's
`DoOps.default.mkBindApp` in `Lean/Elab/Do/Basic.lean` constructs this
application explicitly. [Lean Language Reference §19.3.2.1](https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/#sequential-computations)

### Rule and proof

When `bindDivisions` sees a bind as the operation of the current bind,
it applies `ReferenceEval.normalizeBind` and continues at the resulting
head. Its `Sem.Tv.model_bind_assoc` step proves
`((op >>= f) >>= k) = (op >>= fun q => f q >>= k)` by cases on `op`.
For a success, each side runs `f` on the same value and passes its result
through `k`. A throw or divergence propagates unchanged. `changeModel`
transports the simulation goal by the equality of the actual model
terms, so this step preserves both simulation directions, including
failure and divergence. It also preserves the ordering of the explicit
checks. The normalizer follows the current bind head and stops at the
next primitive or other operation. [Lean monad laws](https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Laws/)

The exposed division still needs `Java.checkDivisor d = .ok ()` for its
own divisor. The existing `*_checked` lemma and `Reference.bind_known`
introduce `op = .ok q` from that successful check. `ReferenceEval.expression`
reconstructs each operation from its IR operands. Its `expr_idiv`,
`expr_irem`, `expr_ldiv` or `expr_lrem` lemma requires the successful
equation for that operation before its value can enter the IR assignment.
Lean checks that premise and the existing simulation proof for the next
loop state. Reassociation contributes only a model equality, so it
cannot supply a quotient for a different operation or validate a wrong
loop state. This implements PLAN §§6.1 and 8 and IR §§3.2.1, 3.3 and 5.

### Near-miss

`ReferenceDivisionTests.lean` uses a method with one array parameter,
two locals and two divisions. Both models bind `i / 3` and `i / 5`.
The plant substitutes the first quotient for the second in the sum.
On a length-four array the IR returns 1 and the plant returns 2, from
the iteration at `i = 3`. The honest model has an `achates_tv` theorem.
The `#guard_msgs` case asserts that the planted model reaches the loop
repeat and fails the state comparison.

```text
stuck at statement /body/2/body/5 (assign), forward
loop local "s" differs from the walk's state
```

### Checks

The root Gradle warm-up ran the t0 test and CLI install command from
`scripts/gate.sh` and exited 0 in 5.2 s. `bash scripts/lake.sh build
+AchatesProof` completed successfully (286 jobs, 51.9 s).
`bash scripts/lake.sh build +AchatesProof.Tv.ReferenceDivisionTests`
completed successfully (279 jobs, 4.1 s), with the positive theorem and
the guarded refusal.

The one-method reproduction built each of `f1` through `f10` from the
copied `F.java` under ecj and javac. Each manifest had one accepted method
and each package built `Types`, `Consts`, `Funs`, `Ir` and `Tv` with exit 0.
All 20 builds took 153.6 s in sequence. The `f2` `Tv` build exited 0 in
2.6 s under ecj and 2.5 s under javac.

| Review set | Mode | Exit | Wall | Result |
| --- | --- | ---: | ---: | --- |
| C2-T1zv | normal | 0 | 14.9 s | `C2-T1zv review: ok` (2 theorems proved, 12 plants refused) |
| C2-T1zv | deep | 0 | 2,435.8 s | `C2-T1zv review: ok` (36 packages, 184 of 184 validated in 34 honest checks, 0 uncovered, 24 plants refused) |
| C2-T1zr | normal | 0 | 32.2 s | `C2-T1zr review: ok` (7 theorems proved, 3 plants refused) |
| C2-T1zr | deep | 0 | 1,652.3 s | `C2-T1zr review: ok` (57 package builds, 4 backward-only checks, 227 of 227 validated in 47 checks, 0 uncovered) |

The first deep validation check rebuilt the full proof library, including
`AchatesProof.Tv.Tests` (`Built … (1378s)` and `Build completed
successfully (401 jobs)`).

| Diagnosis replay | Exit | Wall | Result |
| --- | ---: | ---: | --- |
| `bash docs/runs/c2-t1zu/run-cases.sh` | 1 | 173.1 s | All 24 builds `ok`. `unexpected: 12` comes from the archived failures under ecj and javac, as in O2. |
| `bash docs/runs/c2-t1zq/run-cases.sh` | 0 | 166.7 s | All 18 builds `ok`, including 8 marked `UNEXPECTED` against the archived failures. |

The scan for `achates_tv|Tv/(Walk|Reference)` in tracked review `run.sh`
and `tools/` files selected 18 sets, including C2-T1zv and C2-T1zr above.
Each other selected runner ran as `bash run.sh .` and exited 0.

```text
C2-T1k   · 36.3 s · C2-T1k review: ok
C2-T1n   · 16.2 s · C2-T1n review: ok
C2-T2c   ·  0.1 s · C2-T2c review set: all ok
M12-S7   · 32.0 s · M12-S7: 0 failure(s)
M12-T4   · 58.5 s · M12-T4 review: 0 failure(s)
M12-T5a  · 27.4 s · M12-T5a: 0 failure(s)
M12-T5b  · 22.9 s · M12-T5b: 0 failure(s)
M12-T5c  · 45.8 s · M12-T5c: 0 failure(s)
M12-T5d  · 49.6 s · M12-T5d: 0 failure(s)
M12-T7a  · 24.9 s · M12-T7a review: 0 failure(s)
M12-T7b  · 13.7 s · M12-T7b review: ok
M12-T7c  · 71.1 s · M12-T7c review: ok
M12-T7e  · 28.8 s · M12-T7e review: ok
M12-T7h  · 17.2 s · M12-T7h review: all checks passed
M2-T3b   · 43.6 s · M2-T3b review fixtures: all ok
M8-T7-r9 · 94.2 s · PASS: both names preserve the missing-witness refusal
```

### Proof suite

`make proofs` exited 0 in 1,703.1 s. The raw log
`build/c2-t1zv/round2/proofs.log` is 1,095,019 bytes. Its SHA-256 is
`282e2400d93abcb818f0c1487e71a10b9d8e62fecef6682296361b20f9b46a10`.
The nine validation checks accepted and validated 54 methods, with zero
uncovered.

```text
proof-models: ok (9 model(s) match the emitter)
replay: ok: 86007 declarations of 456 modules replayed from the toolchain, 650 unsafe or partial not added, 263 duplicate theorems checked and dropped
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
```

### Commit checks and gate

`make t0` exited 0 after the root Gradle warm-up and the proof suite.

```text
total ok wall=14.8 budget=60 limit=180.0 C=18.6 f=2.11 judged=8.7 Q=2/1 S=120.0
```

The checks ran in the foreground, one Lean build at a time, on cores 18
and 19. The 6 GiB cgroup recorded zero OOM events or kills. `make gate`
runs on lane T.

## Round 3

### F1 and F2

Round 2 reassociated a nested bind only when the next operation was itself
a bind. After the last division, a loop body's `if` could still be under the
bind for the loop's result (F1). An intervening array-length read could also
leave the second division out of reach (F2).

Both paths in `bindDivisions` now call `advanceReads` after substituting the
quotient, whether the quotient was already proved or just obtained from
the successful divisor check. This applies the reviewer's proposed
sequence in `repair/ReferenceWalk.patch`, using the same operation as at
both callers before the first division.

- **F1.** `pushBind` uses `model_bind_assoc` for nested binds and
  `model_bind_if` to put the result continuation in each arm of the same
  conditional. The kernel checks the equality when `changeModel` replaces
  the goal. The conditional rule still has to match the IR condition and
  the walk still proves each branch. Lean's bind law preserves the order of
  the computations. [Lean Reference, monad laws](https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Laws/)
- **F2.** At this point `advanceReads` takes an `arraylength` bind only when
  `ReferenceEval.modelEquation` proves that exact operation returns
  `.ok len`. The kernel checks the substitution under the bind by
  congruence. The JVM length instruction can throw on null, and a division
  or remainder can throw on a zero divisor. The length equation supplies
  only a successful read. The next division still needs its own successful
  check or a proof for the identical operation, and the IR expression
  still has to use the proved quotient for its operands. [JVMS 21 §6.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html)

### O4

For each compiler, `bash docs/runs/c2-t1zq/repro.sh
build/c2-t1zv/round3/src/t/N.java 't.N#n1([I)I' <out> <compiler>`
built the copied probe with only `n1` as the entry. At `ff01ac675`, Types,
Consts, Funs and Ir built. Tv exited 1 at `/body/2 (loop)` with
`no IR local for loop parameter t_`.

The decisive `javap -c -l -p -classpath <out>/classes t.N` lines name slot
1 `t` and slot 2 `i` under both compilers. The loop test uses
`arraylength` and compares it to slot 2 (ecj 16–19, javac 4–7). The body
loads slot 1, loads `xs[i]` with `iaload`, adds it with `iadd`, writes slot
1 and increments slot 2 (ecj 7–13, javac 10–16). Both return slot 1 at
22–23. The array operations use the same reference and index, and the
addition wraps to 32 bits. [JVMS 21 §6.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html)

The two extracted bodies agree. They initialize `t` and `i` to zero,
exit on `icmpge i (alen xs)`, check the reference and index, bind the
element to `t1`, assign `t = iadd t t1` and `i = iadd i 1`, and return
`t`. In `Funs.lean` lines 11–22 and 26–31, the model's helper takes
`t_`, exits with `.ok t_`, and repeats with `Java.iadd t_ t1` and the
incremented index. The caller passes the zero initial accumulator and
returns the helper result. Everything agrees at the deciding operations.

The emitter reserves the first component of recursive names so the
local cannot shadow an unqualified recursive call. It appends an
underscore in this case. The reference walk used the parameter's literal
name at `pointSchema`. `loopParameterNames` now resolves the spelling of
a namespace-root scalar at loop entry and at the loop's recursive join
points. It recognizes one appended underscore when the original scalar
is live, the suffixed name has no live IR binding, and the helper has no
separate parameter with the original name. [Naming rules](../naming.md#control-flow-m2)

This rule selects a binding for the existing induction schema. The actual
helper arguments and their positions still build the `Sem.Sim` premise.
`applyPoint` and `projectLocals` check the projected values against the
actual IR state at entry and on repeat or join edges. Both directions
still have to prove their step and completion goals, so a matching
spelling alone cannot certify a different value or a wrong update.

### Independent near-misses

`lean/AchatesProof/Tv/ReferenceDivisionTests.lean` proves the two honest
models and guards all three refusals. Each loop has two live scalar
locals and one division. The length case has no loop and two divisions.

| Finding | Model change and distinguishing input | Refusal |
| --- | --- | --- |
| F1 | Test `i / 2 > 1` instead of `> 0`. An array of length three reaches `i = 2`, which the IR counts. | `/body/2/body/3 (if)`, `node rule does not match the current model` |
| F2 | Keep the quotient and length-dependent remainder but add them. For `d = 2` and length one the model returns 5 and the IR returns 3. | `/body/3 (return)`, `entry preservation is not reflexive` |
| O4 | Take the correct branch and add 2 to `t_` where the IR adds 1. An array of length three distinguishes the first accumulator update. | `/body/2/body/4 (assign)`, `loop local "t" differs from the walk's state` |

### Checks

The root Gradle test and CLI install command from `scripts/gate.sh` exited
0 in 5.15 s. The targeted build of `AchatesProof.Tv.ReferenceDivisionTests`
exited 0 in 9.6 s. `bash scripts/lake.sh build +AchatesProof.Tv.Tests` ran
alone under a 60-minute limit and exited 0 in 1,375.5 s
(`Built AchatesProof.Tv.Tests (1336s)`, 327 jobs). The build reported four
informational `index out of bounds` backtraces from
`Tests.lean:4666`, also present in the round 2 proof log.

`make proofs` exited 0 in 1,756.0 s. The log
`build/c2-t1zv/round3/proofs.log` is 1,095,114 bytes with SHA-256
`e3fe7ffc7007c4a834f3f7606b9683c2f61c25d35616e9c888fb86603e02987f`.
Nine generated packages validated 54 out of 54 accepted methods, with
zero uncovered.

```text
proof-models: ok (9 model(s) match the emitter)
replay: ok: 86095 declarations of 456 modules replayed from the toolchain, 651 unsafe or partial not added, 263 duplicate theorems checked and dropped
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
```

The review runners used `bash tests/fixtures/review/<set>/run.sh .` and
`bash tests/fixtures/review/<set>/run.sh --deep .`, with one Lean job at a time.

| Review set | Mode | Exit | Wall | Result |
| --- | --- | ---: | ---: | --- |
| C2-T1zv | normal | 0 | 15.5 s | `C2-T1zv review: ok`, 2 theorems proved and 12 plants refused |
| C2-T1zv | deep | 0 | 1,555.3 s | `C2-T1zv review: ok`, 90 PASS lines, 320 of 320 methods validated in 42 checks, 0 uncovered, 62 plants refused |
| C2-T1zr | normal | 0 | 27.5 s | `C2-T1zr review: ok`, 7 theorems proved and 3 plants refused |
| C2-T1zr | deep | 0 | 1,658.6 s | `C2-T1zr review: ok`, 108 PASS lines, 227 of 227 methods validated in 47 checks, 0 uncovered, 4 backward-only checks |

```text
PASS: R (ecj): 15 theorem(s) proved, 0 planted refused
PASS: R (ecj), the validation check: 15 accepted, 15 validated, 0 uncovered
PASS: R (javac): 15 theorem(s) proved, 0 planted refused
PASS: R (javac), the validation check: 15 accepted, 15 validated, 0 uncovered
PASS: R-planted (ecj): 10 theorem(s) proved, 5 planted refused
PASS: R-planted (javac): 10 theorem(s) proved, 5 planted refused
```

The same one-entry reproduction used for the initial O4 diagnosis built
each of `f1`–`f10` and `n1`–`n3` under ecj and javac. All 26 manifests
reported `1 method(s), 1 accepted, 0 rejected`, and all 26 Tv builds exited
0 in 199.7 s total. The `n1` Tv build exited 0 in 2.2 s under ecj and
2.4 s under javac.

| Diagnosis replay | Exit | Wall | Result |
| --- | ---: | ---: | --- |
| `bash docs/runs/c2-t1zu/run-cases.sh` | 1 | 176.1 s | All 24 builds `ok`. The archived failure expectations give `unexpected: 12` (O2). |
| `bash docs/runs/c2-t1zq/run-cases.sh` | 0 | 196.7 s | All 18 builds `ok`, with 8 marked `UNEXPECTED` against the archived failures as before. |

`make t0` exited 0 (`total ok wall=18.0 budget=60 limit=180.0 C=19.0 f=1.93 judged=9.8 Q=2/1 S=120.0`).
The 6 GiB cgroup reported zero limit events, OOM events or OOM kills.
Its peak reading was 5,933,469,696 bytes. The gate runs on lane T.

## Round 4

The person decided to split the change on 2026-12-02. After three rounds
without agreement on O4, the branch drops its repair under PLAN §11.5
and tracks O4, F3, F4 and O6 together under §11.8. The scalar division
walk and the reference walk's division repairs stay in this review.

This round removes `isScalarLocal`, `loopParameterNames`, their uses,
and the renamed-accumulator model and tests in
`ReferenceDivisionTests.lean`. Helper parameters are again read by
`parameterNames`, and `pointSchema` uses its original inline scalar
test. If a helper carries a renamed local as a varying parameter and its
spelling has no matching IR local, the walk again stops with
`no IR local for loop parameter`, as on main.

The F1 and F2 rule still holds. After substituting a reused or newly
proved quotient, `bindDivisions` runs the same proved `advanceReads`
step with `false`. It exposes a following conditional or bind and
consumes an array-length bind only with a proof of that exact successful
read. A subsequent division still needs a proved successful check of its
divisor or a proof of the identical operation. These steps use the model
head and division facts independently of helper parameter names. The F2
length and remainder test and its wrong-result guard remain.

## Lane T gate

On 2026-12-04 UTC the worktree started clean at round 4 approval
`0633a2f84`. `git merge main` brought in `7d245e680` at `bb65c216c`.
The merge brought in guidance changes only. The gate ran on cores 0, 2,
4 and 6 with a 16 GiB cgroup. The round 4 builder had already completed
both `bash scripts/lake.sh build +AchatesProof.Tv.Tests` and `make proofs`.

The warm-up used t0's root Gradle command.

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

| Foreground command | Exit | Wall seconds | Result |
| --- | ---: | ---: | --- |
| Root Gradle warm-up above | 0 | 3.280 | Tests and CLI install completed |
| `make t0` | 0 | 13.7 | 7.6 judged CPU seconds of a 240.0-second share |
| `make gate` | 2 | 385.0 | `review fixtures: M8-T5n FAILED (1)` |

**Owner: builder-trusted for the library census, then reviewer.**
The gate ran `bash tests/fixtures/review/M8-T5n/run.sh .` from the
repository root (using its absolute path as the root argument). The
deciding lines from its diagnostic are below, with the file paths
shortened.

```text
M8-T5n review: FAIL Census.lean:
Census.lean:37:0: error: 1 of 1048 modules a suite file may import are outside the import closure of AchatesProof.ScanTest, so the library's census does not measure them: [AchatesProof.Tv.ReferenceDivisionTests]
Census.lean:36:0: error: ❌️ Docstring on `#guard_msgs` does not match generated message:
M8-T5n review: FAILED
```

`87c8df9ad` added `lean/AchatesProof/Tv/ReferenceDivisionTests.lean`.
The build produces its olean, and the proof scan admits imports of it.
`lean/AchatesProof/ScanTest.lean` measures native-reduction references
over its imports. The new test module is missing from that closure.
The M8-T5n set checks that every importable module is covered and that
the measured names still match. Its `Leaf.lean`, collision, and build
configuration checks passed.

The failure cancelled the Gradle build, proofs and generated-code build.
The tier finished before the 1,800-second limit using 1,321.7 judged CPU
seconds of its 2,400.0-second share. The gate ran from 22:24:28 to 22:30:53
UTC. Host one-minute load was 3.11 at the start and 11.23 at the end.
The cgroup recorded zero memory limit events, OOM events or OOM kills.

Logs under `build/c2-t1zv/lane-t/`

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `warm-up.log` | 42 | `1967ee00ebc902885817b93e5c47dabfe0e50d7e7bae02182a83133496a0f1d3` |
| `t0.log` | 2,577 | `cf4e89d1cc32319a2949ac907483334ef302b3e44be2762f18b992c8dae66a40` |
| `gate-1.log` | 376,770 | `6365154beb54a0da61c9f2491fc03d4548f7ecdebff9448c36bdd24720b7d982` |

Gate table and probe readings

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.2      1.3
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.1   1796.7      0.2
achates fixtures lint                        ok                  0.4   1796.0      0.5
achates fixtures build                       ok                  1.7   1795.6      2.4
achates fixtures list                        ok                  0.7   1793.8      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.3   1793.0      0.8
semantics sentence citations                 ok                  0.6   1791.7      0.1
deep verdict judge self-test                 ok                  1.4   1791.0      1.2
make check-promise                           ok                  0.0   1789.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2   1797.3      0.2
mutation runner self-test                    ok                 48.6   1791.0     58.0
review fixtures: M8-T5n                      FAILED (1)         92.7   1513.6     42.4
gradle build                                 cancelled             -        -        -
proofs                                       cancelled             -        -        -
build of generated code                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) ok                 46.6   1560.4     23.2
coverage rule (achates coverage)             ok                  1.9   1793.1      1.0
licenses of the public fixtures (achates licenses check) ok                  5.0   1793.0      2.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1366.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.14
  at    286.4  took   2.0  cpu   1.0  factor 1.18
  at    308.4  took   2.0  cpu   0.9  factor 1.13
  at    330.4  took   2.4  cpu   1.0  factor 1.18
  at    352.9  took   1.5  cpu   0.9  factor 1.17
  at    374.5  took   1.4  cpu   0.9  factor 1.15
total FAILED wall=385.0 budget=600 limit=1800.0 C=1501.5 f=1.13 judged=1321.7 Q=4/1 S=2400.0
```

## Round 5 census repair

Lean resolves `import` names from the source path and loads the transitive
imports for a file like `ScanTest.lean`. The M8-T5n coverage assertion compares
the importable built modules with the closure rooted at `AchatesProof.ScanTest`.
The new static import puts `AchatesProof.Tv.ReferenceDivisionTests` in that
closure and makes it a Lake dependency of the native-reduction census.
[Lean Language Reference, source files and modules](https://lean-lang.org/doc/reference/latest/Source-Files-and-Modules/)

`make gate` began at 23:28:15 UTC on 2026-12-04. It reported 181 `ok` rows,
four `OVER LIMIT` rows and 39 `not started` rows. The generated-code build
was running a package fixpoint check for `ExSymExe21True` at 23:55:33 and
had written the check file for `ecj/review/M4/Accepts` at 23:58:14.47,
under two seconds before its limit diagnostic. The M5-T1a and M12-T7h
diagnostics show cleanup activity. M0-T3b had 3.1 seconds left at dispatch.
The 1-minute load reached 10.97 at the gate's end.
[Round 5 result lines and gate table](../reviews/C2-T1zv.md#builder-request-round-5)

The root Gradle warm-up used the command in the preceding lane T section.
The local logs below are in `build/C2-T1zv-round5/`.

| Log | Command or source | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| `proofs.log` | `timeout --kill-after=30s 60m make proofs` | 1,093,848 | `ca90fdd55f291fb79e8c189a66e8a0025678abce55a02f647ea296e03d86f0ab` |
| `gate.log` | `make gate` | 399,289 | `0a0babea9b2a1593e9be1eebda97b1b746ae01aa46d76b80f8efc5c0da1fecc1` |
| `gate-activity.log` | Process and output timestamps sampled during the gate | 2,953 | `0c9cc33eeb10e66c614fbda70c4ede178b02b5f924c0da653829c51d588ccd4b` |
