# C2-T1zr — scalar translation-validation joins

C2-T1zr fast-forwarded the diagnosis at `afc110d4f`. This repair changes
`lean/AchatesProof/Tv/Walk.lean`. The release run C2-T1l is on cores 0–17.
The checks here use cores 18–19 and a 6 GiB cgroup. The gate runs later on lane T.

The join rule, callee diagnostics and checks below record the implementation
submitted for round 1. The round 2 repairs follow that record.

## Join rule

A join certificate quantifies over **all** IR local maps. Its premise `Sem.Sim`
constrains just the listed `(name, value)` pairs. Its conclusion uses the actual
IR continuation and actual Lean model term, including the helper application and
its result continuation. At each jump, `projectSim` proves the premise for the
real incoming map, checking each retained association exactly. The heap,
statics and continuation are checked as before. The same rule applies in both
convergence directions.

The walk's IR scan proposes which implicit bindings a certificate needs. It
now follows a loop's body and continuation. A break to that loop leads to its
exit, and normal completion and continue to that loop repeat it. The scan keeps
all the exit continuation's inputs. To find inputs read before a rebind in the
body it needs to scan only one iteration: if an earlier iteration changes an
input, the later iteration reads the new value, and if earlier iterations carry
the input through, the later path to its first read is already represented in
the body. Jumps to enclosing labels keep their own requirements. An opaque node
keeps all lexical names. At already-established loop induction edges the scan
still keeps the lexical names that can be required by the edge's premise.

The same scan now filters the implicit outer bindings of a forward mutual
helper before `helperContext` adds the helper's explicitly bound parameters.
This lets the second join in J2 omit an old outer value that had been generalized
independently at the first join.

This is a proof under a weaker premise, with the same semantic conclusion.
The scan provides no proof fact. Every IR load in the continuation must still
be proved from `Sim` (see `Sem.Tv.load_local`), or from a subsequent checked
assignment (`Sem.sim_assign`). A missing required binding fails that proof.
Model terms, including captured values, are still checked against the proved
values at reads, arguments and returns. Kernel checking the quantified
certificate and its applications establishes the rule without an emitter claim
about liveness. The relevant contracts are PLAN §§6.1, 6.3 and 8,
`docs/ir-spec.md` §§3.3 and 4, and `Sem.runLoop` in `AchatesExec/Sem/Run.lean`.
The JVMS describes each frame's local slots and their indexed values in
[§2.6.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.6.1).
The quantification uses Lean's ordinary dependent function types.
[Lean reference, Functions](https://lean-lang.org/doc/reference/latest/The-Type-System/Functions/)

## Callee error selection

A forward walk can consume method associations accumulated by the backward
walk. When backward discovery stops, a forward failure tagged as a missing
association reports the saved backward error, including its failing statement
and callee. The tag survives the node and callee diagnostic wrappers as Lean
`MessageData`; `hasTag` traverses composed and contextual messages (pinned
Lean v4.34.1, `Lean/Message.lean`). An independent forward error retains its
previous precedence.

## Checks


- The root Gradle warm-up used the exact `gradle_and_cli` command for `test`
  in `scripts/gate.sh`. It exited 0.
- `bash scripts/lake.sh build AchatesProof` exited 0 with
  `Build completed successfully (400 jobs).` Lake reused the diagnosis's
  cached library products and rebuilt the changed dependency chain.
  `Tv/Tests.lean` emitted four informational `index out of bounds` traces at
  line 4628, also present in the diagnosis's cached `Tests.trace`.
- `bash docs/runs/c2-t1zq/run-cases.sh "$PWD/build/c2-t1zr/cases"`
  built 18 of 18 cases. The runner labels the eight newly passing runs
  `UNEXPECTED` against its recorded failure expectations. All ten controls
  kept `as-expected / ok`.

| Case | ecj | javac |
|---|---|---|
| `j1-loop-block` | ok | ok |
| `j1-loop-block-backward` | ok | ok |
| `j1-control-live-after` | ok | ok |
| `j1-control-no-later-loop` | ok | ok |
| `j1-control-plain-loop` | ok | ok |
| `j2-recursive` | ok | ok |
| `j2-control-one-join` | ok | ok |
| `c-after-failing-callee` | ok | ok |
| `c-control-after-passing-callee` | ok | ok |

The diagnosis's identity control, `b = b;` in `j1-loop-block`, also exited 0
with ecj and javac using `repro.sh`.

The two larger Java reductions in the diagnosis were also built with its
`repro.sh` using ecj. Entries were `gen.G0468#m0(ZI)I` and
`gen.G0672#m2(J)I`.

```text
g0468-m0 exit 0
g0672-m2 exit 0
```

### Stock replay

Used `stock-replay.py` and `group-detail.tsv` from C2-T1zq with the release
run's `build/gen/s20261129-n9999/classes` and compiler `ecj`. The script built
each entry and its closure alone, one build at a time. All 16 package logs
contained a successful `Built Tv` line. The runner's `same stop: NO` means
that the corresponding pre-repair failure was absent.

```text
gen.G0468#m0(ZI)I	alone: 2 theorems, 0 errors
gen.G0596#pb(II)J	alone: 2 theorems, 0 errors
gen.G0313#r0(II)I	alone: 1 theorems, 0 errors
gen.G1619#m0(J)I	alone: 4 theorems, 0 errors
gen.G0061#m0(I)I	alone: 3 theorems, 0 errors
gen.G1542#h0(II)Z	alone: 1 theorems, 0 errors
gen.G1350#pa(II)J	alone: 2 theorems, 0 errors
gen.G1318#m0(JII)J	alone: 3 theorems, 0 errors
gen.G0400#m2(JI)J	alone: 3 theorems, 0 errors
gen.G0932#m1(IJI)I	alone: 2 theorems, 0 errors
gen.G0672#h0(IJ)J	alone: 1 theorems, 0 errors
gen.G0672#m1(J)J	alone: 5 theorems, 0 errors
gen.G0672#m2(J)I	alone: 5 theorems, 0 errors
gen.G0680#m2(I)Z	alone: 2 theorems, 0 errors
gen.G0684#m3(J)Z	alone: 4 theorems, 0 errors
gen.G1845#m2(IIZ)J	alone: 3 theorems, 0 errors
Stock replay: 16/16 without achates_tv errors
```

### Stale-value near-miss

In a scratch copy of the successful `j1-loop-block-ecj/pkg`, replace the
single `.ok (_root_.Java.iadd k0 k1)` in `Funs.lean` by `.ok b`. The local
join now captures the parameter `b` before the conditional rebind. With
input `b = 2`, the bytecode returns `16` and the changed model returns `2`.
This uses the same 12-statement, three-local input and changes one model
expression. Running the diagnosis's `tvbuild.py` on the scratch package
built Types, Consts, Funs and Ir and refused Tv.

```text
error: Tv.lean:97:2: achates_tv: t.X#m(I)I: stuck at statement /body/5 (return), forward
completion differs from the model result
```

### Callee diagnostic probe

In a scratch copy of the library, give `withJoin` its full lexical input set
only when `c.backward && path == "/body" && index == 4`, using
`Std.HashSet.ofArray (c.bindings.map (·.name))` in place of `joinInputs` for
that case. This recreates the diagnosed backward stop of `f` while leaving
the forward walk and the new error selection intact. Build
`AchatesProof.Tv.Tactic`, then run `tvbuild.py` on a copy of the successful
`c-after-failing-callee-ecj/pkg` with its dependency path set to the scratch
library. Tv exited 1 with two errors.

```text
error: Tv.lean:226:2: achates_tv: t.X#f(ZI)I: stuck at statement /body/4 (assign), backward
join local "b" differs from the simulated state
error: Tv.lean:238:2: achates_tv: t.X#m(I)I: stuck at statement /body/4 (assign), backward
join local "b" differs from the simulated state
in callee t.X#f(ZI)I
```

### Proof suite

The first `make proofs` invocation reached the `ProofRegression` build.
It exited 2 after the only failed target, `ProofRegression.PopTricks`, hit
`ProofRegression/PopTricks.lean:24:2: The SAT solver timed out while solving the problem.`
The unchanged command was retried with the other suite targets warm.

The retry exited 0. Both builds, the nine model checks, the kernel replay, the
axiom audit and the statement audit passed.

The log from `make proofs > build/c2-t1zr/proofs-retry.out 2>&1` is 1,093,812
bytes, SHA-256 `433124ff26476afa51435e485a5fa7765191eab0002ca89f5efbda2b8c50fe12`.

```text
proof-models: ok (9 model(s) match the emitter)
replay: ok: 85878 declarations of 455 modules replayed from the toolchain, 648 unsafe or partial not added, 263 duplicate theorems checked and dropped
tv-check: 6 accepted, 6 validated, 0 uncovered
tv-check: 4 accepted, 4 validated, 0 uncovered
tv-check: 7 accepted, 7 validated, 0 uncovered
tv-check: 5 accepted, 5 validated, 0 uncovered
tv-check: 5 accepted, 5 validated, 0 uncovered
tv-check: 6 accepted, 6 validated, 0 uncovered
tv-check: 9 accepted, 9 validated, 0 uncovered
tv-check: 8 accepted, 8 validated, 0 uncovered
tv-check: 4 accepted, 4 validated, 0 uncovered
audit-axioms: 82256 declarations audited, 50596 use standard axioms (propext, Classical.choice, Quot.sound)
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
```

### Review sets

Selected the sets by searching `achates_tv|Tv/Walk` in
`tests/fixtures/review/*/run.sh` and their `tools/` directories.
Each set ran with `run.sh .` and with `run.sh --deep .` when supported.

```text
C2-T1k normal exit 0 · C2-T1k review: ok
C2-T1n normal exit 0 · C2-T1n review: ok
C2-T2c normal exit 0 · C2-T2c review set: all ok
M12-S7 normal exit 0 · M12-S7: 0 failure(s)
M12-T4 normal exit 0 · M12-T4 review: 0 failure(s)
M12-T5a normal exit 0 · M12-T5a: 0 failure(s)
M12-T5b normal exit 0 · M12-T5b: 0 failure(s)
M12-T5c normal exit 0 · M12-T5c: 0 failure(s)
M12-T5d normal exit 0 · M12-T5d: 0 failure(s)
M12-T7a normal exit 0 · M12-T7a review: 0 failure(s)
M12-T7b normal exit 0 · M12-T7b review: ok
M12-T7c normal exit 0 · M12-T7c review: ok
M12-T7e normal exit 0 · M12-T7e review: ok
M12-T7h normal exit 0 · M12-T7h review: all checks passed
M2-T3b normal exit 0 · M2-T3b review fixtures: all ok
M8-T7-r9 normal exit 0 · PASS: both names preserve the missing-witness refusal
```

M12-T5b's deep run reached the cgroup's 6 GiB limit in the planted package's
`lake build Tv`. The cgroup incremented `oom_kill` from 0 to 1. The first
judge line was `FAIL the package does not build: error: Lean exited with code 137`.
Its later missing-axiom and unexpected-proof messages followed the interrupted
build. The deep theorem verdict remains unverified. The normal run passed.

Deep runs through the first verification checkpoint

```text
C2-T1k deep exit 0 · C2-T1k review: ok
C2-T1n deep exit 0 · C2-T1n review: ok
C2-T2c deep exit 0 · C2-T2c review set: all ok
M12-S7 deep exit 0 · M12-S7: 0 failure(s)
M12-T5a deep exit 0 · M12-T5a: 0 failure(s)
M12-T5b deep exit 1 · M12-T5b: 1 failure(s) · 6 GiB cgroup OOM kill
M12-T5c deep exit 0 · M12-T5c: 0 failure(s)
M12-T5d deep exit 0 · M12-T5d: 0 failure(s)
M12-T7a deep exit 0 · M12-T7a review: 0 failure(s)
M12-T7b deep exit 0 · M12-T7b review: ok
M12-T7c deep exit 0 · M12-T7c review: ok
```

Before the implementation checkpoint, `make t0` exited 0.

```text
total ok wall=20.6 budget=60 limit=180.0 C=24.4 f=1.99 judged=12.2 Q=2/1 S=120.0
```

The checkpoint `fdceea526` passed the commit hook. The next two deep runs
passed after the checkpoint.

```text
total ok wall=13.9 budget=60 limit=180.0 C=17.0 f=1.00 judged=17.0 Q=2/1 S=120.0
M2-T3b deep exit 0 · M2-T3b review fixtures: all ok
M12-T7h deep exit 0 · M12-T7h review: all checks passed
```

M12-T7e's final deep run passed its direct audit and worker cases. Its
`proofs-words` replay checked 85,758 declarations in 455 modules. The suite
then detected the lost word in the uncovered method's manifest at step 9.
`proofs-compiled` refused the changed document at step 3.

```text
PASS: proofs-words: make proofs validates the model with one method uncovered (step 6) and refuses its golden manifest's fewer words at step 9, by document and method
PASS: proofs-compiled: F1 on make proofs: fewer words in the golden manifest and the model's Ir.doc compiled as another document do not pass; it stops at '== 3. the source refusal (check-proof-statements.sh --scan --products-'
```

`M12-T7e deep` ended with runner exit 143 while `proofs-initialize` was in
`== 5a. the kernel replay of the suite and the library`. I stopped the
foreground runner at 16:33 UTC after nine minutes in that replay because the
eight-hour session lease was due to end at 16:37 UTC. The cgroup's sole
`oom_kill` was the earlier M12-T5b build. The final initializer verdict still
requires checking.

Of 16 normal review runs, 16 passed. Of 14 deep review runs, 12 passed, one
reached the memory limit and one was stopped before the session lease expired.
The final two verdicts remain open in STATUS.md. The gate is deferred to lane T.

The final `make t0` exited 0 before the record commit.

```text
total ok wall=17.4 budget=60 limit=180.0 C=17.2 f=1.00 judged=17.2 Q=2/1 S=120.0
```

## Round 2 repairs

- **F1.** The input scan for a loop passes the suffix's live names to the
  loop's break target. `Sem.runLoop` repeats on normal completion and its
  own continue. Its own break resumes the suffix, and other completions
  propagate. An entry value needed by the suffix therefore stays live
  along a path that reaches that break before rebinding the name. One
  iteration suffices to find an entry value's first use. Earlier iterations
  either carry the same value or rebind it. See `docs/ir-spec.md` §§3.3 and 4
  and `lean/AchatesExec/Sem/Run.lean` (`runLoop`).
- **F2.** A missing backward helper-scope record gets the same diagnostic
  tag as a missing method association. If the backward walk failed, the
  forward walk reports that saved failure when it depends on a missing
  record. A recorded scope must still equal the expected scope and pass
  `PreparedHelperOrder.checkScope`. A scope disagreement reports
  `tv.helper.scope.mismatch` as before. Pinned Lean v4.34.1's
  `Lean/Message.lean` shows that `MessageData.hasTag` descends through
  composed messages and context wrappers, including the walk's node and
  callee diagnostics.
- **F3.** The input scan expands an outlined statement from the same
  first-match outline table the scalar proof walk uses. The outline body
  uses the statement's normal continuation and inherits its break and
  continue targets. A nonliteral or missing id, or an id already on the
  expansion stack, keeps every lexical name live. IR §§3.3, 3.5 and 4
  specify the in-place execution and inherited labels.

`joinInputNames` supplies input names for a certificate quantified over all
IR local maps. The proof walk still checks the retained `Sim` associations
at each jump and proves each subsequent local read.

### Round 2 checks

The root Gradle warm-up used the `gradle_and_cli` test and install command
from `scripts/gate.sh` and exited 0. `bash scripts/lake.sh build AchatesProof`
exited 0 with `Build completed successfully (400 jobs).` The build emitted
the previously recorded informational `index out of bounds` trace in
`Tv/Tests.lean:4628`.

`bash tests/fixtures/review/C2-T1zr/run.sh .` exited 0.

```text
PASS: Q (ecj): 5 theorem(s) proved, 0 planted refused
PASS: ReturnInLoop: 1 theorem(s) proved, 0 planted refused
PASS: D-planted (ecj): 1 theorem(s) proved, 3 planted refused
C2-T1zr review: ok
```

The planted d1 and d4 reported the backward assignments at `/body/3`
and `/body/4/body/2`, respectively, with
`assignment expression differs from the model binding`. The first
also reported `in callee t.D#d1(II)I`.

`bash tests/fixtures/review/C2-T1zr/run.sh --deep .` exited 0. It passed
49 package builds, 41 validation checks and 4 backward-only checks. The
validation checks covered 193 accepted entries with zero uncovered. N
proved all 13 theorems per compiler, including the nested-loop case n12.
D-planted under javac reported the same three expected refusals as ecj.

```text
PASS: O (ecj), the validation check: 4 accepted, 4 validated, 0 uncovered
PASS: O (javac), the validation check: 4 accepted, 4 validated, 0 uncovered
PASS: O-planted (ecj): 3 theorem(s) proved, 1 planted refused
PASS: O-planted (javac): 3 theorem(s) proved, 1 planted refused
PASS: S-planted (ecj): 2 theorem(s) proved, 12 planted refused
PASS: S-planted (ecj): backward alone, 1 proved, 12 planted refused
PASS: S-planted (javac): 2 theorem(s) proved, 12 planted refused
PASS: S-planted (javac): backward alone, 1 proved, 12 planted refused
C2-T1zr review: ok
```

`bash docs/runs/c2-t1zq/run-cases.sh "$PWD/build/c2-t1zr/round2/cases"`
exited 0. The runner marks the eight repaired results `UNEXPECTED` because
its original expectations were refusals. The identity control and the two
larger reductions were also rebuilt with the diagnosis's `repro.sh`.

```text
Diagnosis: 18/18 ok (10 controls, 8 formerly refused)
identity-ecj exit 0 · Tv exit 0
identity-javac exit 0 · Tv exit 0
g0468-m0 exit 0 · Tv exit 0
g0672-m2 exit 0 · Tv exit 0
```

For the separate near-miss, the new ecj diagnosis package received the
same single substitution from `.ok (_root_.Java.iadd k0 k1)` to `.ok b`
in a scratch copy. The diagnosis's `tvbuild.py` returned 1 at Tv.

```text
Near-miss Tv exit 1
error: Tv.lean:97:2: achates_tv: t.X#m(I)I: stuck at statement /body/5 (return), forward
completion differs from the model result
```

`stock-replay.py` used the original `group-detail.tsv` and the 112 distinct
ecj class files cached by the previous stock replay in this worktree. Copies
of the same class had identical bytes. It rebuilt each of the 16 method
packages in sequence. Their closures produced 43 theorems in total.

```text
Stock replay: 16/16 built Tv with 0 errors
```

The first `make proofs` reached the `ProofRegression` build and exited 2.
`ProofRegression.PopTricks` was the only failed target, as in round 1. The
same command was retried with the other targets built.

```text
error: ProofRegression/PopTricks.lean:24:2: The SAT solver timed out while solving the problem.
proofs: FAIL: lake build ProofRegression
```

The retry exited 0. Its `make proofs` log in
`build/c2-t1zr/round2/proofs-retry.out` is 1,093,812 bytes with SHA-256
`17e9d22f405a2a2d57bd97024a68ad524d56e51e835c25a958cebd5a7e4e2143`.
The nine generated model packages validated all 54 accepted entries.

```text
proof-models: ok (9 model(s) match the emitter)
replay: ok: 85878 declarations of 455 modules replayed from the toolchain, 648 unsafe or partial not added, 263 duplicate theorems checked and dropped
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
```

`make t0` exited 0 after the Gradle warm-up.

```text
total ok wall=19.8 budget=60 limit=180.0 C=19.6 f=1.00 judged=19.6 Q=2/1 S=120.0
```

The checks ran serially on cores 18–19 in the 6 GiB cgroup. The cgroup
recorded pressure at its limit and zero OOM events or kills. Gate is
deferred to lane T.

## Lane T gate step

On 2026-11-30 UTC, host `achates`, lane T (cores 0, 2, 4 and 6, 16 GiB
cgroup). The initial worktree was clean at round 2 approval `33c330cca`.
Local `main` (`bd7e9262d`) was an ancestor of that head.

| Foreground command | Exit | Wall seconds | Result |
|---|---:|---:|---|
| Root Gradle test and CLI install warm-up, using `gradle_and_cli` with argument `test` | 0 | 4.512 | Tests and CLI install completed |
| `make t0` | 0 | 9.0 | 11.2 judged CPU seconds of a 240.0-second share |
| `bash tests/fixtures/review/M12-T5b/run.sh --deep .` | 0 | 215.398 | 132 closing rows, 44 expected refusals, all seven emitter plants pinned, zero failures |
| `bash tests/fixtures/review/M12-T7e/run.sh --deep .` | 0 | 1724.541 | 37 PASS rows, including all three proofs cases |
| `make gate` | 2 | 1800.4 | 220 rows passed (87 memoized). The wall-clock limit ended the generated-code build |

The warm-up ran this command from the repository root:

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

M12-T5b's planted package completed. The cgroup peaked at 8,753,418,240
bytes (8.15 GiB) during that deep check and recorded no OOM events in either
deep check. M12-T7e replayed 85,758 declarations for `proofs-words` and
85,759 declarations for `proofs-initialize`, both over 455 modules.
`proofs-words` refused the missing manifest words at step 9,
`proofs-compiled` refused the changed source at step 3, and
`proofs-initialize` refused the initializer plant at step 7, the statement
and axiom listing. These results close the two pending deep verdicts.

The gate's C2-T1zr review row, Gradle build and proof suite passed.
The generated-code build (`env JOBS=3 bash scripts/build-generated.sh`)
was still making progress near the limit. At 21:59 UTC, 369 Lean object
files under `build/fixtures-lean` had been written within the preceding
two minutes, and Lake and Lean workers were active. The sampled one-minute
host load ranged from 2.16 to 29.50 and was 12.43 at the stop. The cgroup
recorded zero OOM kills. The differential and evidence rows were recorded
as `not started`. The solo Gradle tests and the timed review sets, which
follow the parallel queue, were also unreached.

Owner of the incomplete verification is the operator (lane T gate run).
The generated-code build line and the tier total below are the failing
lines from `make gate`. This is a busy-host wall-clock stop under
`CLAUDE.md`. The task's condition for a merge-ready commit requires
completion of the gate checks.

Raw logs under `build/c2-t1zr-gate/`:

| File | Bytes | SHA-256 |
|---|---:|---|
| `m12-t5b-deep.log` | 15,218 | `78b788808cefd859a9d369f385f49c1bebb664a648641ae49a03a4b4985fcfd4` |
| `m12-t7e-deep.log` | 5,458 | `4a2e48bf5ec296b91f36946233f913177e97151318cf975b2313cc7893d4d145` |
| `gate.log` | 390,250 | `2529e58fc6d7add324c4d80943fc82b2653381bf5bf92ff3a4d0e632c0d6e88d` |

Gate table, probe readings and total:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.3      1.2
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.1   1796.8      0.2
achates fixtures lint                        ok                  0.3   1796.2      0.5
achates fixtures build                       ok                  1.2   1795.8      2.1
achates fixtures list                        ok                  0.5   1794.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.4   1794.0      0.8
semantics sentence citations                 ok                  0.4   1792.5      0.1
deep verdict judge self-test                 ok                  1.3   1792.0      1.1
make check-promise                           ok                  0.0   1790.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.1
mutation runner self-test                    ok                 51.2   1792.1     57.6
gradle build                                 ok                805.1   1796.2      3.7
coverage rule (achates coverage)             ok                  1.7   1794.0      1.0
licenses of the public fixtures (achates licenses check) ok                  5.0   1794.0      2.3
build of generated code                      OVER LIMIT       1568.2   1568.2     61.1
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  4.9    200.3      3.8
JDK/Kotlin model closure (49 roots)          ok                  4.5    199.0      2.3
make check-roles                             ok                  0.6    300.6      0.2
proofs                                       ok                175.0   1568.2    110.7
review fixtures: M8-T7-r9                    ok                 71.3   1485.6     44.4     1.17     37.9             -
review fixtures: M8-T7-r8                    ok                  1.8    162.6      0.0     none      0.0             -
review fixtures: M8-T7-r7                    ok                  1.5    159.0      0.1     none      0.1             -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r5                    ok                 81.3   1568.2     47.1     1.08     43.5             -
review fixtures: M8-T7-r12                   ok                  2.4    174.6      2.2     1.21      1.8             -
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok                 11.1    163.6      1.7     1.02      1.6             -
review fixtures: M8-T5u                      ok                 12.6    217.7      6.6     none      6.6             -
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok                  5.0    193.2      3.2     none      3.2             -
review fixtures: M8-T5n                      ok                 94.0   1327.0     42.2     1.10     38.4             -
review fixtures: M8-T5l                      ok                  2.2    173.5      2.0     none      2.0             -
review fixtures: M8-T5j                      ok                  7.6    196.6      4.3     1.17      3.7             -
review fixtures: M8-T5i                      ok                  3.1    169.1      2.6     none      2.6             -
review fixtures: M8-T5e                      ok                 12.3    212.9      6.8     none      6.8             -
review fixtures: M8-T3c                      ok                 32.6    361.3     12.7     1.10     11.5             -
review fixtures: M8-T3b                      ok                 15.2    238.2      9.5     none      9.5             -
review fixtures: M8-T3a                      ok                 21.6    300.0     11.9     1.15     10.3             -
review fixtures: M8-T1b                      ok                 21.1    267.9     11.3     1.16      9.7             -
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T4e                      ok                 85.7    502.4     39.4     1.14     34.3             -
review fixtures: M6-T4c                      ok                 52.2    445.4     25.6     1.14     22.4             -
review fixtures: M6-T4b                      ok                 44.2    842.3     32.4     1.12     28.9             -
review fixtures: M6-T4b-f1                   ok                 33.4    479.1     21.4     1.16     18.4             -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 26.2    326.5     16.9     1.14     14.7             -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 34.9    671.4     28.4     1.08     26.1             -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok                 34.0    539.6     22.4     1.14     19.6             -
review fixtures: M6-T2b                      ok                 16.6    356.9     12.3     1.10     11.1             -
review fixtures: M6-T2a                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok                 18.2    291.6     13.2     1.15     11.5             -
review fixtures: M6-T1d                      ok                 48.8    635.9     26.3     1.08     24.2             -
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
review fixtures: M5-T7b                      ok                  0.5    156.1      0.0     none      0.0             -
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  2.3    187.0      0.1
review fixtures: M5-T2c                      ok                 49.1    902.7     33.2     1.19     27.7             -
review fixtures: M5-T2b                      ok                 11.3    210.6      6.5     none      6.5             -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 17.6    285.6     10.3     1.15      8.9             -
review fixtures: M5-T1c                      ok                 26.6    312.6     15.6     1.14     13.6             -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 16.0    278.2      9.2     1.16      8.0             -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 26.9    392.7     15.4     1.13     13.5             -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok                  0.3    312.2      0.1
review fixtures: M4-T6                       ok                  2.2    977.6      0.1
review fixtures: M4-T4b                      ok                 48.5    731.1     26.8     1.13     23.6             -
review fixtures: M4-T4a                      ok                 35.1    537.8     23.9     1.14     20.9             -
review fixtures: M4-T3b                      ok                  5.4    195.2      3.5     none      3.5             -
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok                  0.2   1071.8      0.1
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok                  8.1    204.9      4.7     1.17      4.0             -
review fixtures: M4-T1d                      ok                  1.9    629.2      0.1
review fixtures: M4-T1c                      ok                  1.3    184.6      0.1
review fixtures: M4-T1a                      ok                  1.5    167.3      0.1
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok                  2.6    183.6      0.1
review fixtures: M4-T15b                     ok                  2.4    182.1      0.1
review fixtures: M4-T15a                     ok                  3.6    181.0      0.1
review fixtures: M4                          ok                  0.4    261.9      0.2
review fixtures: M4-F4                       ok                 16.2    261.3     10.3     none     10.3             -
review fixtures: M4-F2                       ok                  0.4    194.0      0.2
review fixtures: M3-T6                       ok                 52.8    626.4     25.0     1.08     23.0             -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      ok                 70.8   1070.7     42.7
review fixtures: M3-T18                      ok                  0.3    153.6      0.2     1.02      0.2             -
review fixtures: M3-T16b                     ok                 23.7    437.4     13.9     1.14     12.1             -
review fixtures: M3-T13a                     ok                 76.0   1137.8     38.2     1.16     32.9             -
review fixtures: M3-T11                      ok                 28.2    340.8     15.9     1.17     13.5             -
review fixtures: M3-S1                       ok                 16.3    255.9     13.1     1.21     10.8             -
review fixtures: M3-D2spike                  ok                 31.3    702.8     26.3     1.08     24.2             -
review fixtures: M2-T6a                      ok                 32.0    470.3     21.4     1.16     18.3             -
review fixtures: M2-T3b                      ok                 71.8   1232.9     27.6     1.06     25.9             -
review fixtures: M2-T3a                      ok                 19.8    825.5      8.7     1.12      7.8             -
review fixtures: M2-T1e                      ok                  0.3   1077.5      0.1
review fixtures: M2-T1d                      ok                  0.2   1071.2      0.1
review fixtures: M2-S1                       ok                 10.6    311.6     11.9     1.14     10.4             -
review fixtures: M1-T3                       ok                 14.2    797.5      6.5     1.09      6.0             -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 24.6    958.5     16.1     1.17     13.7             -
review fixtures: M12-T9                      ok                 86.3   1413.9     52.7     1.08     48.4             -
review fixtures: M12-T7m                     ok                 83.0   1160.8     25.0     1.13     22.1             -
review fixtures: M12-T7l                     ok                 50.7   1061.7     40.6     1.19     34.1             -
review fixtures: M12-T7k                     ok                 53.3   1191.5     35.7     1.06     33.5             -
review fixtures: M12-T7j                     ok                 25.5    391.5     15.8     1.13     13.9             -
review fixtures: M12-T7i                     ok                 48.8    586.8     26.5     1.17     22.6             -
review fixtures: M12-T7h                     ok                 17.0    273.3      9.7     1.16      8.3             -
review fixtures: M12-T7g                     ok                 48.2    891.0     25.8     1.17     21.9             -
review fixtures: M12-T7f                     ok                 33.5    573.4     20.2     1.19     17.0             -
review fixtures: M12-T7e                     ok                 24.9    337.8     15.8     1.17     13.5             -
review fixtures: M12-T7d                     ok                 40.7    520.1     20.5     1.15     17.7             -
review fixtures: M12-T7c                     ok                 64.3   1256.3     37.2     1.09     33.8             -
review fixtures: M12-T7b                     ok                 13.5    246.3      7.7     1.21      6.3             -
review fixtures: M12-T7a                     ok                 25.8    383.7     16.2     1.13     14.3             -
review fixtures: M12-T6a                     ok                 54.6    946.2     32.1     1.15     27.8             -
review fixtures: M12-T5d                     ok                 41.3    945.2     28.6     1.15     24.9             -
review fixtures: M12-T5c                     ok                 34.7    783.1     26.6     1.09     24.3             -
review fixtures: M12-T5b                     ok                 19.6    361.9     13.6     1.10     12.3             -
review fixtures: M12-T5a                     ok                 24.1    416.2     15.9     1.14     13.9             -
review fixtures: M12-T4                      ok                 69.3    933.3     35.6     1.15     30.9             -
review fixtures: M12-T4c                     ok                124.0    682.2     31.1     1.08     28.7             -
review fixtures: M12-T3                      ok                 13.7    224.7      9.2     1.14      8.0             -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T10b                    ok (memoized)       0.0        -        -
review fixtures: M12-S7                      ok                 29.1    413.2     16.9     1.14     14.8             -
review fixtures: M12-S4                      ok                  3.8    178.5      2.4     1.21      2.0             -
review fixtures: M12-S3a                     ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok                 21.2    999.7     12.5     1.19     10.4             -
review fixtures: M0-T5                       ok                 16.0    975.0      9.8     1.16      8.4             -
review fixtures: M0-T4                       ok                  7.9    299.7      4.9     none      4.9             -
review fixtures: M0-T3b                      ok                  4.0    244.9      2.0     1.21      1.6             -
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: C2-T1zr                     ok                 27.5    853.3     18.6     1.12     16.6             -
review fixtures: C2-T1zn                     ok                  9.5    222.7      8.2     1.14      7.2             -
review fixtures: C2-T1zc                     ok                 15.7    240.8     10.2     1.21      8.5             -
review fixtures: C2-T1x                      ok                 44.5    747.7     25.6     1.12     22.7             -
review fixtures: C2-T1w                      ok                 37.7    558.0     25.7     1.14     22.5             -
review fixtures: C2-T1s                      ok                 63.4   1010.7     42.1     1.16     36.0             -
review fixtures: C2-T1n                      ok                 14.4    232.4      8.4     1.14      7.3             -
review fixtures: C2-T1k                      ok                 34.9    505.4     18.4     1.15     15.8             -
review fixtures: C1-S5-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.1   1077.0      4.0
determinism check (extract, lean twice, cmp) ok                136.2   1392.8     25.5
near-miss quick (11 programs, all compilers) ok                 27.3    152.8      1.0
review fixtures: M6-S1-f4                    ok                131.9    863.8     33.7     1.09     30.9             -
review fixtures: M6-flake8                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok                 19.9    176.3      1.5     1.21      1.2             -
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok                  0.3    239.4      0.1
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.4    238.8      0.1
review fixtures: M3-T12                      ok                175.8    805.5     15.8     1.08     14.6             -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok                  0.4    990.9      0.1
review fixtures: M1-T6                       ok                 44.3    990.3     25.1     1.16     21.5             -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M12-T2d                     ok (memoized)       0.0        -        -
diff --profile quick, fixtures + generated   not started           -        -        -
evidence --all                               not started           -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    231.7  took   1.5  cpu   0.9  factor 1.11
  at    253.3  took   1.7  cpu   0.9  factor 1.14
  at    275.0  took   3.2  cpu   0.9  factor 1.08
  at    298.3  took   2.2  cpu   0.9  factor 1.14
  at    320.5  took   3.1  cpu   0.9  factor 1.17
  at    343.7  took   1.8  cpu   1.0  factor 1.19
  at    365.6  took   3.5  cpu   1.0  factor 1.21
  at    389.1  took   1.7  cpu   1.0  factor 1.21
  at    410.9  took   2.8  cpu   1.0  factor 1.23
  at    433.8  took   2.8  cpu   0.9  factor 1.08
  at    456.6  took   2.4  cpu   0.9  factor 1.17
  at    479.0  took   1.8  cpu   0.9  factor 1.10
  at    500.9  took   2.3  cpu   0.9  factor 1.11
  at    523.3  took   1.5  cpu   1.0  factor 1.18
  at    544.9  took   1.6  cpu   0.9  factor 1.16
  at    566.8  took   2.8  cpu   0.9  factor 1.15
  at    589.6  took   3.3  cpu   0.9  factor 1.09
  at    612.9  took   3.4  cpu   0.9  factor 1.06
  at    636.5  took   2.2  cpu   0.9  factor 1.13
  at    658.8  took   2.7  cpu   0.9  factor 1.13
  at    681.6  took   1.7  cpu   0.9  factor 1.16
  at    703.4  took   1.7  cpu   1.0  factor 1.18
  at    725.1  took   2.0  cpu   1.0  factor 1.23
  at    747.2  took   2.0  cpu   1.0  factor 1.20
  at    769.2  took   2.1  cpu   1.0  factor 1.19
  at    791.5  took   2.0  cpu   1.0  factor 1.20
  at    813.5  took   1.8  cpu   1.0  factor 1.19
  at    835.3  took   2.2  cpu   0.9  factor 1.16
  at    857.6  took   2.6  cpu   0.9  factor 1.17
  at    880.3  took   2.2  cpu   0.9  factor 1.15
  at    902.5  took   2.8  cpu   1.0  factor 1.19
  at    925.5  took   2.5  cpu   1.0  factor 1.21
  at    948.0  took   1.6  cpu   0.9  factor 1.17
  at    969.6  took   2.5  cpu   0.9  factor 1.12
  at    992.6  took   2.7  cpu   0.9  factor 1.12
  at   1015.4  took   2.1  cpu   0.9  factor 1.09
  at   1037.5  took   2.9  cpu   0.9  factor 1.09
  at   1060.6  took   2.0  cpu   0.9  factor 1.12
  at   1082.7  took   1.6  cpu   0.9  factor 1.16
  at   1104.5  took   2.3  cpu   0.9  factor 1.13
  at   1126.9  took   4.0  cpu   0.9  factor 1.08
  at   1150.9  took   2.8  cpu   0.9  factor 1.14
  at   1173.8  took   4.8  cpu   0.9  factor 1.08
  at   1198.6  took   2.5  cpu   0.9  factor 1.08
  at   1221.2  took   1.8  cpu   0.9  factor 1.17
  at   1243.0  took   1.8  cpu   1.0  factor 1.19
  at   1264.9  took   1.7  cpu   0.9  factor 1.14
  at   1286.7  took   1.9  cpu   0.9  factor 1.17
  at   1308.7  took   1.6  cpu   0.9  factor 1.15
  at   1330.3  took   2.0  cpu   0.9  factor 1.16
  at   1352.4  took   2.7  cpu   0.9  factor 1.16
  at   1375.2  took   3.1  cpu   0.9  factor 1.14
  at   1398.3  took   1.8  cpu   0.9  factor 1.14
  at   1420.1  took   5.7  cpu   0.9  factor 1.13
  at   1446.0  took   2.6  cpu   0.9  factor 1.10
  at   1468.7  took   2.5  cpu   0.9  factor 1.17
  at   1491.3  took   2.3  cpu   0.9  factor 1.14
  at   1513.6  took   1.9  cpu   0.9  factor 1.15
  at   1535.6  took   1.7  cpu   0.9  factor 1.16
  at   1557.4  took   1.9  cpu   1.0  factor 1.21
  at   1579.4  took   1.9  cpu   0.9  factor 1.14
  at   1601.3  took   2.0  cpu   0.9  factor 1.17
  at   1623.4  took   2.6  cpu   1.0  factor 1.21
  at   1646.0  took   1.2  cpu   0.8  factor 1.02
  at   1667.3  took   1.4  cpu   0.9  factor 1.11
  at   1688.7  took   1.3  cpu   0.8  factor 1.03
  at   1710.1  took   2.2  cpu   0.9  factor 1.12
  at   1732.3  took   1.2  cpu   0.9  factor 1.16
  at   1753.6  took   0.9  cpu   0.9  factor 1.15
  at   1774.6  took   1.1  cpu   0.9  factor 1.17
  at   1795.8  took   1.2  cpu   1.0  factor 1.18
total FAILED, wall-clock limit wall=1800.4 limit=1800 C=6482.0 f=1.00 judged=6482.0 Q=4/1 S=2400.0 tier=gate host-load=12.43
```

## Lane T gate step, second run

On 2026-11-30 at 23:48 UTC, the clean starting head `3de47951b` merged
`main` at `f4c509bfa` without conflicts, producing `8a92f94d2`. The
gate ran on that merge with the task claim in `STATUS.md`, on lane T
(cores 0, 2, 4 and 6, 16 GiB cgroup). `Walk.lean` and the round 2
review file matched approval `33c330cca`. The two green deep verdicts
from the first lane T session were carried forward.

| Foreground command | Exit | Wall seconds | Result |
|---|---:|---:|---|
| Root Gradle test and CLI install warm-up, using the same `gradle_and_cli` command as above | 0 | 2.618 | Tests and CLI install completed |
| `make t0` | 0 | 15.7 | 15.3 judged CPU seconds of a 240.0-second share |
| `make gate` | 2 | 1810.2 | 222 rows passed (152 memoized). The tier wall-clock limit ended `evidence --all` |
| Root Gradle warm-up before the verdict commit | 0 | 2.480 | Tests and CLI install completed |
| `make t0` before the verdict commit | 0 | 8.4 | 10.4 judged CPU seconds of a 240.0-second share |

The gate finished on 2026-12-01 at 00:18 UTC. The generated-code build
passed in 1505.8 s and the quick differential passed in 35.7 s. The
Gradle build passed in 699.4 s with 42 test tasks executed and 2
no-source. The proofs and C2-T1zr review rows read back memoized
passes. The `evidence --all` command had 25.0 s left in the tier when it
started. The limit ended it after 25.4 wall seconds and 45.8 CPU
seconds. Solo Gradle and timed review checks remain unverified.

The one-minute host load was 1.25 at the start and 8.37 at the stop.
Available disk space was 401 GiB at the start and 393 GiB at the end.
The cgroup reported zero OOM events and kills. The gate also used
5360.2 judged CPU seconds of its 2400.0-second share. The wall-clock
stop leaves the branch pending the operator's gate completion.

Raw logs under `build/c2-t1zr-gate-2/`

| File | Bytes | SHA-256 |
|---|---:|---|
| `gradle-warmup.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `t0-before-gate.log` | 2,539 | `79e298dc4563ee3a327675ede99edf17fb16422dc39feac41ea597fcfede8cfe` |
| `gate.log` | 3,487,649 | `07e0f57bf222b9bd0b8f6ea37edb7d086c129b8924aac9bec42a18403ab7137d` |

Gate table, probe readings and total

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.4      1.3
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.1   1796.9      0.2
achates fixtures lint                        ok                  0.3   1796.3      0.5
achates fixtures build                       ok                  1.6   1795.9      2.4
achates fixtures list                        ok                  0.9   1794.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.7   1793.3      0.8
semantics sentence citations                 ok                  0.3   1791.5      0.1
deep verdict judge self-test                 ok                  1.1   1791.1      1.2
make check-promise                           ok                  0.0   1789.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.1
mutation runner self-test                    ok                 50.9   1791.2     57.0
gradle build                                 ok                699.4   1796.3      3.5
golden IR and Lean of the fixtures           ok                  3.3   1180.8      3.6
JDK/Kotlin model closure (49 roots)          ok                  3.2   1173.1      2.3
make check-roles                             ok                  0.6   1181.7      0.2
proofs                                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok (memoized)       0.0        -        -
review fixtures: C2-T1k                      ok                 20.4   1221.5     16.6     1.10     15.0       18/16ms
review fixtures: C2-T1n                      ok (memoized)       0.0        -        -
review fixtures: C2-T1s                      ok (memoized)       0.0        -        -
review fixtures: C2-T1w                      ok (memoized)       0.0        -        -
review fixtures: C2-T1x                      ok (memoized)       0.0        -        -
review fixtures: C2-T1zc                     ok (memoized)       0.0        -        -
review fixtures: C2-T1zn                     ok (memoized)       0.0        -        -
review fixtures: C2-T1zr                     ok (memoized)       0.0        -        -
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-S3a                     ok (memoized)       0.0        -        -
review fixtures: M12-S4                      ok                  3.0   1171.5      2.3     none      2.3         1/0ms
review fixtures: M12-S7                      ok                 20.8   1192.5     15.8     1.04     15.2       17/15ms
review fixtures: M12-T10b                    ok (memoized)       0.0        -        -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T2d                     ok (memoized)       0.0        -        -
review fixtures: M12-T3                      ok (memoized)       0.0        -        -
review fixtures: M12-T4c                     ok (memoized)       0.0        -        -
review fixtures: M12-T4                      ok (memoized)       0.0        -        -
review fixtures: M12-T5a                     ok (memoized)       0.0        -        -
review fixtures: M12-T5b                     ok (memoized)       0.0        -        -
review fixtures: M12-T5c                     ok (memoized)       0.0        -        -
review fixtures: M12-T5d                     ok                 45.4   1361.5     27.5     1.09     25.3       60/52ms
review fixtures: M12-T6a                     ok (memoized)       0.0        -        -
review fixtures: M12-T7a                     ok                 16.8   1258.2     15.1     1.00     15.1        11/7ms
review fixtures: M12-T7b                     ok (memoized)       0.0        -        -
review fixtures: M12-T7c                     ok                 45.0   1528.0     31.4     1.06     29.6        10/8ms
review fixtures: M12-T7d                     ok (memoized)       0.0        -        -
review fixtures: M12-T7e                     ok                 16.5   1238.3     14.2     1.08     13.0       11/11ms
review fixtures: M12-T7f                     ok (memoized)       0.0        -        -
review fixtures: M12-T7g                     ok                 42.1   1315.8     25.1     1.08     23.2       80/79ms
review fixtures: M12-T7h                     ok (memoized)       0.0        -        -
review fixtures: M12-T7i                     ok (memoized)       0.0        -        -
review fixtures: M12-T7j                     ok                 14.9   1273.4     14.2     1.00     14.2         0/0ms
review fixtures: M12-T7k                     ok                 29.8   1482.6     31.6     1.01     31.3         0/0ms
review fixtures: M12-T7l                     ok (memoized)       0.0        -        -
review fixtures: M12-T7m                     ok (memoized)       0.0        -        -
review fixtures: M12-T9                      ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 68.2   1451.8     14.9     1.01     14.7         7/3ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                  7.5   1189.8     11.1     none     11.1         9/8ms
review fixtures: M2-T1a                      ok                  0.1   1096.8      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1566.5      0.1
review fixtures: M2-T1e                      ok                  0.2   1571.3      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 19.5   1241.2     20.0     1.08     18.4       18/17ms
review fixtures: M3-D2spike                  ok                 31.2   1297.9     25.9     1.10     23.4       54/54ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 10.7   1200.9     11.8     1.13     10.4        10/8ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 47.9   1096.7     15.2     1.08     14.0       23/16ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1166.3      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1096.4      0.1
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok                  0.1   1089.9      0.1
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      ok                 62.9   1361.0     41.8
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 43.1   1571.4     24.4     1.09     22.3       87/81ms
review fixtures: M4-F2                       ok                  0.2   1166.5      0.1
review fixtures: M4-F4                       ok                 11.1   1203.9      9.4     1.13      8.3        13/9ms
review fixtures: M4                          ok                  0.1   1166.5      0.1
coverage rule (achates coverage)             ok                  1.9   1793.3      1.0
licenses of the public fixtures (achates licenses check) ok                  4.7   1793.3      2.3
build of generated code                      ok               1505.8   1571.4   3153.3
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
review fixtures: M8-T7-r9                    ok                 63.7   1566.2     40.4     1.06     38.1             -
review fixtures: M8-T7-r8                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r7                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r5                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r12                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok (memoized)       0.0        -        -
review fixtures: M8-T5u                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5e                      ok (memoized)       0.0        -        -
review fixtures: M8-T3c                      ok (memoized)       0.0        -        -
review fixtures: M8-T3b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3a                      ok (memoized)       0.0        -        -
review fixtures: M8-T1b                      ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T4e                      ok                112.4   1502.3     16.9     1.01     16.7             -
review fixtures: M6-T4c                      ok                 22.2   1383.5     15.3     1.09     14.0             -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 15.1   1253.7     15.3     none     15.3             -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok (memoized)       0.0        -        -
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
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
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.2   1168.6      0.1
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 12.5   1266.5      9.0     1.00      9.0             -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 17.3   1221.5     14.6     1.10     13.2             -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok                  0.1   1168.3      0.1
review fixtures: M4-T6                       ok                  0.2   1168.3      0.1
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T3b                      ok                  4.0   1177.3      3.2     none      3.2             -
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok                  0.1   1168.0      0.1
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok                  0.3   1168.0      0.1
review fixtures: M4-T1c                      ok                  0.3   1167.7      0.1
review fixtures: M4-T1a                      ok                  0.3   1167.5      0.1
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok                  0.2   1167.3      0.1
review fixtures: M4-T15b                     ok                  0.2   1167.0      0.1
review fixtures: M4-T15a                     ok                  0.2   1166.8      0.1
conformance --profile quick                  ok                  4.2   1570.9      3.6
determinism check (extract, lean twice, cmp) ok                 28.2   1389.8     21.6
near-miss quick (11 programs, all compilers) ok                  1.0   1169.7      0.8
review fixtures: M6-S1-f4                    ok                 53.4   1096.8     32.1     1.08     29.6             -
review fixtures: M6-flake8                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok                  6.1   1096.2      1.4     none      1.4             -
diff --profile quick, fixtures + generated   ok                 35.7     65.3    100.4
evidence --all                               OVER LIMIT         25.4     25.0     45.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    228.6  took   1.6  cpu   0.9  factor 1.09
  at    250.2  took   1.5  cpu   0.9  factor 1.10
  at    271.8  took   1.8  cpu   0.9  factor 1.09
  at    293.7  took   5.4  cpu   0.8  factor 1.06
  at    319.1  took   3.4  cpu   0.8  factor 1.03
  at    342.5  took   1.5  cpu   0.8  factor 1.01
  at    364.0  took   3.0  cpu   0.8  factor 1.01
  at    387.1  took   2.6  cpu   0.8  factor 1.04
  at    409.7  took   1.1  cpu   0.9  factor 1.11
  at    430.9  took   1.1  cpu   0.9  factor 1.09
  at    452.0  took   1.4  cpu   0.9  factor 1.11
  at    473.5  took   1.4  cpu   0.9  factor 1.09
  at    495.0  took   1.4  cpu   0.9  factor 1.08
  at    516.5  took   1.4  cpu   0.9  factor 1.10
  at    541.4  took   0.8  cpu   0.8  factor 1.00
  at    562.3  took   1.6  cpu   0.9  factor 1.08
  at    584.0  took   1.2  cpu   0.9  factor 1.10
  at    605.2  took   1.8  cpu   0.9  factor 1.13
  at    627.0  took   1.1  cpu   0.8  factor 1.04
  at    648.2  took   1.4  cpu   0.8  factor 1.03
  at    669.7  took   0.9  cpu   0.8  factor 1.05
  at    690.7  took   1.2  cpu   0.8  factor 1.02
  at    712.0  took   0.8  cpu   0.9  factor 1.09
  at    732.8  took   1.0  cpu   0.9  factor 1.08
  at    753.8  took   0.9  cpu   0.9  factor 1.11
  at    774.8  took   0.7  cpu   0.9  factor 1.11
  at    795.6  took   0.6  cpu   0.8  factor 1.03
  at    816.2  took   0.7  cpu   0.8  factor 1.04
  at    837.0  took   0.7  cpu   0.9  factor 1.07
  at    857.8  took   1.1  cpu   0.9  factor 1.10
  at    879.0  took   1.0  cpu   0.9  factor 1.11
  at    900.0  took   1.0  cpu   0.9  factor 1.08
  at    921.1  took   0.8  cpu   0.9  factor 1.07
  at    942.0  took   0.9  cpu   0.9  factor 1.10
  at    962.9  took   1.0  cpu   0.9  factor 1.12
  at    984.0  took   0.8  cpu   0.9  factor 1.10
  at   1004.9  took   0.9  cpu   0.9  factor 1.09
  at   1025.9  took   3.3  cpu   0.8  factor 1.04
  at   1049.2  took   1.6  cpu   0.9  factor 1.14
  at   1070.8  took   3.1  cpu   0.9  factor 1.10
  at   1094.0  took   5.4  cpu   0.8  factor 1.04
  at   1119.4  took   2.6  cpu   0.9  factor 1.10
  at   1142.1  took   1.4  cpu   0.8  factor 1.04
  at   1163.6  took   0.9  cpu   0.9  factor 1.08
  at   1184.6  took   0.9  cpu   0.9  factor 1.07
  at   1205.6  took   0.9  cpu   0.9  factor 1.09
  at   1226.5  took   0.9  cpu   0.9  factor 1.08
  at   1247.4  took   1.0  cpu   0.9  factor 1.11
  at   1268.5  took   0.9  cpu   0.9  factor 1.09
  at   1289.5  took   1.4  cpu   1.0  factor 1.18
  at   1310.9  took   4.8  cpu   0.9  factor 1.12
  at   1336.7  took   3.2  cpu   0.9  factor 1.14
  at   1359.9  took   2.9  cpu   0.9  factor 1.07
  at   1382.9  took   4.3  cpu   0.8  factor 1.05
  at   1408.0  took   2.2  cpu   0.9  factor 1.10
  at   1430.2  took   0.9  cpu   0.9  factor 1.12
  at   1451.2  took   0.9  cpu   0.9  factor 1.11
  at   1472.1  took   0.9  cpu   0.9  factor 1.14
  at   1551.3  took  60.5  cpu   1.2  factor 1.52
  at   1631.9  took   1.0  cpu   0.9  factor 1.14
  at   1653.0  took   1.3  cpu   0.9  factor 1.17
  at   1674.3  took   0.9  cpu   0.9  factor 1.17
  at   1695.2  took   1.2  cpu   1.0  factor 1.21
  at   1716.5  took   1.0  cpu   0.9  factor 1.13
  at   1737.5  took   0.6  cpu   0.8  factor 1.03
  at   1758.1  took   3.2  cpu   0.9  factor 1.10
  at   1782.0  took   4.3  cpu   0.9  factor 1.13
  at   1806.8  took   1.2  cpu   0.9  factor 1.06
total FAILED, wall-clock limit wall=1810.2 limit=1800 C=5360.2 f=1.00 judged=5360.2 Q=4/1 S=2400.0 tier=gate host-load=8.37
```

## Lane T gate step, third run

On 2026-12-01 UTC, host `achates`, lane T (cores 0, 2, 4 and 6, 16 GiB
cgroup), the worktree started clean at `812c94a6d`. Local `main` at
`f4c509bfa` was already an ancestor. `Walk.lean` and the review file matched
round 2 approval `33c330cca`. The first lane T session supplied both deep
verdicts.

| Foreground command | Exit | Wall seconds | Result |
|---|---:|---:|---|
| Root Gradle test and CLI install warm-up, using `gradle_and_cli` with argument `test` as above | 0 | 2.531 | Tests and CLI install completed |
| `make t0` | 0 | 10.3 | 12.1 judged CPU seconds of a 240.0-second share |
| `make gate` | 0 | 657.2 | 230 rows passed (193 memoized) |

The gate ran from 00:44:27 to 00:55:24 UTC. It used 1,573.2 judged CPU
seconds of its 2,400.0-second share and finished within the 1,800-second
wall-clock limit. Host one-minute load was 0.57 at the start and 2.64 at
the end. Available disk space went from 389 GiB to 386 GiB. The cgroup
reported zero OOM events and kills.

The generated-code build, quick differential, proofs and C2-T1zr review
set read back passing verdicts. `evidence --all` finished in 52.8 s. All
2,320 records matched their goldens, and all 14,900 judged methods passed.
The Gradle build finished in 431.5 s (42 Test tasks executed and 2
no-source). The solo Gradle step finished in 90.5 s (14 Test tasks
executed), and all timed review checks passed. M1-T4b and M3-T2 ran in
20.8 s and 4.5 s respectively. The other four read back passes.

Raw logs under `build/c2-t1zr-gate-3/`

| File | Bytes | SHA-256 |
|---|---:|---|
| `gradle-warmup.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `t0-before-gate.log` | 2,578 | `8ae4e0b8e94cd758e3882531af9aabed54d3834528c35ac43b76e0a21772ef3c` |
| `gate.log` | 3,419,264 | `fd1d62efb4d9152a0348cd971277ad1130fea4539d5a8a0b639330a48ecbd5a4` |

Gate table, probe readings and total

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.4      1.3
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1796.9      0.2
achates fixtures lint                        ok                  0.3   1796.3      0.5
achates fixtures build                       ok                  1.3   1795.9      2.2
achates fixtures list                        ok                  0.8   1794.5      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.3   1793.7      0.8
semantics sentence citations                 ok (memoized)       0.0        -        -
deep verdict judge self-test                 ok (memoized)       0.0        -        -
make check-promise                           ok                  0.0   1792.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.1
mutation runner self-test                    ok (memoized)       0.0        -        -
gradle build                                 ok                431.5   1796.3      3.5
golden IR and Lean of the fixtures           ok (memoized)       0.0        -        -
JDK/Kotlin model closure (49 roots)          ok                  4.4   1612.4      2.3
make check-roles                             ok                  0.9   1613.5      0.2
proofs                                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok (memoized)       0.0        -        -
review fixtures: C2-T1k                      ok (memoized)       0.0        -        -
review fixtures: C2-T1n                      ok (memoized)       0.0        -        -
review fixtures: C2-T1s                      ok (memoized)       0.0        -        -
review fixtures: C2-T1w                      ok (memoized)       0.0        -        -
review fixtures: C2-T1x                      ok (memoized)       0.0        -        -
review fixtures: C2-T1zc                     ok (memoized)       0.0        -        -
review fixtures: C2-T1zn                     ok (memoized)       0.0        -        -
review fixtures: C2-T1zr                     ok (memoized)       0.0        -        -
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-S3a                     ok (memoized)       0.0        -        -
review fixtures: M12-S4                      ok (memoized)       0.0        -        -
review fixtures: M12-S7                      ok (memoized)       0.0        -        -
review fixtures: M12-T10b                    ok (memoized)       0.0        -        -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T2d                     ok (memoized)       0.0        -        -
review fixtures: M12-T3                      ok (memoized)       0.0        -        -
review fixtures: M12-T4c                     ok (memoized)       0.0        -        -
review fixtures: M12-T4                      ok (memoized)       0.0        -        -
review fixtures: M12-T5a                     ok (memoized)       0.0        -        -
review fixtures: M12-T5b                     ok (memoized)       0.0        -        -
review fixtures: M12-T5c                     ok (memoized)       0.0        -        -
review fixtures: M12-T5d                     ok                 61.4   1613.6     28.0     1.10     25.4      189/64ms
review fixtures: M12-T6a                     ok (memoized)       0.0        -        -
review fixtures: M12-T7a                     ok (memoized)       0.0        -        -
review fixtures: M12-T7b                     ok (memoized)       0.0        -        -
review fixtures: M12-T7c                     ok (memoized)       0.0        -        -
review fixtures: M12-T7d                     ok (memoized)       0.0        -        -
review fixtures: M12-T7e                     ok (memoized)       0.0        -        -
review fixtures: M12-T7f                     ok (memoized)       0.0        -        -
review fixtures: M12-T7g                     ok (memoized)       0.0        -        -
review fixtures: M12-T7h                     ok (memoized)       0.0        -        -
review fixtures: M12-T7i                     ok (memoized)       0.0        -        -
review fixtures: M12-T7j                     ok (memoized)       0.0        -        -
review fixtures: M12-T7k                     ok (memoized)       0.0        -        -
review fixtures: M12-T7l                     ok (memoized)       0.0        -        -
review fixtures: M12-T7m                     ok (memoized)       0.0        -        -
review fixtures: M12-T9                      ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok                  0.1   1364.7      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1614.1      0.1
review fixtures: M2-T1e                      ok                  0.3   1614.1      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.1   1364.6      0.1
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok                  0.1   1364.6      0.1
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      ok                  5.0   1607.6      1.9
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.4   1596.7      0.1
review fixtures: M4-F4                       ok (memoized)       0.0        -        -
review fixtures: M4                          ok                  0.5   1597.4      0.1
review fixtures: M4-T15a                     ok                  0.3   1597.9      0.1
review fixtures: M4-T15b                     ok                  0.4   1598.4      0.1
review fixtures: M4-T16b                     ok                  0.3   1598.9      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.3   1599.4      0.1
review fixtures: M4-T1c                      ok                  0.3   1599.9      0.1
review fixtures: M4-T1d                      ok                  0.3   1600.4      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok                  0.2   1600.9      0.1
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.3   1601.4      0.1
review fixtures: M4-T8e                      ok                  0.2   1601.9      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.3   1602.4      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 32.9   1364.6     34.5     1.00     34.5         0/0ms
review fixtures: M6-T1a                      ok (memoized)       0.0        -        -
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok (memoized)       0.0        -        -
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok (memoized)       0.0        -        -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok (memoized)       0.0        -        -
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok (memoized)       0.0        -        -
review fixtures: M6-T4e                      ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M8-T1b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3a                      ok (memoized)       0.0        -        -
review fixtures: M8-T3b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3c                      ok (memoized)       0.0        -        -
review fixtures: M8-T5e                      ok (memoized)       0.0        -        -
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5u                      ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r12                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r5                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r7                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r8                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r9                    ok (memoized)       0.0        -        -
build of generated code                      ok (memoized)       0.0        -        -
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok (memoized)       0.0        -        -
determinism check (extract, lean twice, cmp) ok (memoized)       0.0        -        -
near-miss quick (11 programs, all compilers) ok (memoized)       0.0        -        -
diff --profile quick, fixtures + generated   ok (memoized)       0.0        -        -
evidence --all                               ok                 52.8   1614.1     87.4
coverage rule (achates coverage)             ok (memoized)       0.0        -        -
licenses of the public fixtures (achates licenses check) ok (memoized)       0.0        -        -
gradle child-JVM tests, alone (solo)         ok                 90.5   1330.1      0.9
review fixtures: M1-T4b                      ok                 20.8   1236.1     15.9     none     15.9         0/0ms
review fixtures: M3-T2                       ok                  4.5   1236.5      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      4.8
the gate's own shell                         accounting            -        -   1380.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    185.8  took   1.6  cpu   0.9  factor 1.10
  at    207.5  took   1.9  cpu   0.9  factor 1.12
  at    229.4  took   2.0  cpu   0.9  factor 1.10
  at    251.5  took   0.8  cpu   0.9  factor 1.07
  at    272.4  took   0.8  cpu   0.9  factor 1.07
  at    293.3  took   0.9  cpu   0.9  factor 1.09
  at    314.2  took   0.6  cpu   0.8  factor 1.01
  at    334.8  took   0.5  cpu   0.8  factor 1.00
  at    355.4  took   0.5  cpu   0.8  factor 1.00
  at    375.9  took   0.6  cpu   0.8  factor 1.01
  at    396.6  took   0.5  cpu   0.8  factor 1.00
  at    417.2  took   0.5  cpu   0.8  factor 1.00
  at    437.7  took   0.5  cpu   0.8  factor 1.00
  at    458.3  took   0.7  cpu   0.8  factor 1.04
total ok wall=657.2 budget=600 limit=1800.0 C=1573.2 f=1.00 judged=1573.2 Q=4/1 S=2400.0 (wall over the budget)
```
