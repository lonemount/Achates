# M4-T2a step-5 activation, fourth attempt

2026-10-08 UTC, builder-trusted, baseline `377c7f49` on branch M4-T2a.
Reviewer owner repairs `2fdb3057`/`377c7f49` close A9 and A10; the
reviewer's scratch activation passes all six M3-T3c checks. Trusted code
was approved in round 4 at `c327de5b`. The named nine-file evidence
refresh remains `b15dce5c`; the prior owner steps remain committed.

## Baseline and activation scope

Main had one new human commit, `d9594d82`, changing only the launcher's
model override. `git merge-tree --write-tree HEAD main` showed no
conflict. Merged it in `28e634ee`, after explicit foreground T0 passed
5.9/60 s; the normal merge-commit hook passed 5.8/60 s. No product edit or
authoring change to governance is made by this session.

Saved SHA-256 hashes of all 7,936 existing expected files and the
original STATUS under `build/m4-t2a-s5-fourth/`. The exact
lift/structure acceptance passes in 4.018 s wall. Claimed the fourth
attempt, then inserted provisional Done lines for M4-T1c and M4-T2a.
Removed exactly the 258 waiting lines whose task sets are the ten
pipeline tasks and their obsolete planning comment. The heading,
initial syntax comment and 23 other waiting lines remain: M4-R2's
one line and the 22 lines also naming M4-T16e.

The before/after fixture inventories select 1,274 newly active parts,
417 new fixture/compiler pairs and 2,201 method entries. Compilers:
144 javac, 144 ECJ, 122 kotlinc and seven assembler. No previously
active pair changes its selected methods. Generation adds exactly
2,919 golden files: 417 IR documents, 417 manifests and 2,085 Lean
modules. All 7,936 existing files keep their hashes. Every pair has
all seven files, every manifest digest matches its IR bytes, and
every selected method has a manifest entry.

Parsed every selected manifest and read the new modules in the output
audit, with representative bodies inspected below. Selected entries comprise 1,659 ACCEPTED and 542 REJECTED;
their reason counts match the third attempt. Representative reads
include FieldOps' constructor moving a fresh zero-length array into
fA, the field operations using their typed runtime calls and updated
receiver, and NamesOverloadArray's quoted array-descriptor overloads.
All 2,919 new golden files are also byte-for-byte equal to the
reviewer's A9/A10 scratch activation under `build/rv3t3c-a9/root/`.
That scratch did not write evidence results. No fixture, product
source, promise vocabulary, comparison, time budget or input count
changes.

## Foreground verification

Command logs and timings are in `build/m4-t2a-s5-fourth/`. Activation
acceptance, output audit, gate and stop results follow here.
T1/T2 results are recorded in this allowed notes path for triage to
transfer to `docs/runs/M4.md`, which builder-trusted cannot edit.

| Command | Result | Wall seconds |
|---|---|---:|
| gradlew :frontend:lift:test :frontend:structure:test | pass | 4.018 |
| fixtures build --out build/fixtures | 1,409 pairs, zero errors | 3.546 |
| fixtures golden --update | 2,919 new files, all old files unchanged | 8.943 |
| evidence --all --update | 9,866 pass, zero pending/fail; 417 new results | 122.238 |
| fixtures golden | 1,409 IR / 1,409 manifests / 7,045 Lean modules equal | 4.491 |
| fixtures lint | 965 valid, zero errors; 151 permitted waiting parts | 1.545 |
| evidence --all | 1,409 results equal; 9,866 pass, zero pending/fail | 159.391 |

Final output audit: exactly 3,336 additions, eight per new pair, and
all 7,936 existing files unchanged. New evidence files identify
exactly their selected methods. All 2,201 checks pass: 1,659
diff+monitor, 353 none, 132 monitor, 29 shared-vs-copied and 28
static-write. The add-only porcelain, pair inventory and complete
file inventory are retained in the ignored run directory.

## Single foreground gate

`make gate` exits 2 at 602.8/600 s (602.856 s command wall),
**only over budget**: every completed step is ok, no assertion
failure and no OVER CAP. M3-T3c passes all six checks on the
activation, including all 1,409 manifests and 9,866 header entries
and the new plants. M3-T12, full Gradle build, runtime/proofs/
conformance build, coverage (725/725) and licenses pass. Probe
factors range from 3.23 to 3.96. The gate is not rerun.

Four steps were cancelled: M2-T6a, M3-T4a, M4-T4b and the
generated-code build (`JOBS=3` as in the gate). Step 5.5 requires
each once alone unless a disallowed failure requires a stop. The
foreground results below stop at M2-T6a; M4-T4b remains unrun.

Review sets without a gate outcome (49 of 54):

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S1, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M1-T6, M2-S1, M2-T1a, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T3a, M2-T3b, M3-D2spike, M3-R2, M3-S1, M3-T11, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M3-T3b, M3-T6, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T3a, M4-T4a, M4-T6, M4-T8e.

Other checks without a gate outcome: full golden comparison,
check-roles, quick conformance, determinism, quick differential and
evidence --all. The full golden/evidence/lint acceptance has already
passed separately; unreported gate outcomes are not claimed green.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2    598.0      0.3
achates fixtures lint                        ok                  1.2    597.2      1.3
achates fixtures build                       ok                  6.5    595.9      7.2
achates fixtures list                        ok                  0.6    589.4      0.9
no forbidden keyword in AchatesExec          ok                  0.0    588.7      0.0
mutation runner self-test                    ok                  5.2    588.6      5.8
make check-promise                           ok                  0.0    583.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
build of generated code                      OVER BUDGET       507.8    507.8    103.1
gradle build                                 ok                  6.7    597.2      1.3
review fixtures: M2-T6a                      OVER BUDGET       178.6    178.3     32.9
review fixtures: M3-T12                      ok                416.9    506.5     63.7     3.23     19.6 4168/713532ms
review fixtures: M3-T3c                      ok                328.5    507.7    111.2     3.27     33.9 3284/556403ms
review fixtures: M3-T4a                      OVER BUDGET       507.9    507.5    141.7
review fixtures: M4-T4b                      OVER BUDGET        89.2     88.8     15.0
coverage rule (achates coverage)             ok                  4.7    588.7      2.9
licenses of the public fixtures (achates licenses check) ok                  1.5    588.7      0.8
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     92.3  took  18.7  cpu   7.3  factor 3.71
  at    131.0  took  17.7  cpu   7.8  factor 3.96
  at    168.7  took  16.2  cpu   6.7  factor 3.41
  at    205.0  took  15.6  cpu   7.1  factor 3.59
  at    240.6  took  17.6  cpu   7.0  factor 3.54
  at    278.3  took  15.5  cpu   6.4  factor 3.27
  at    313.8  took  16.8  cpu   7.2  factor 3.67
  at    350.6  took  23.8  cpu   7.1  factor 3.62
  at    394.5  took  26.3  cpu   7.2  factor 3.67
  at    440.9  took  20.7  cpu   6.4  factor 3.23
  at    481.7  took  27.8  cpu   7.3  factor 3.71
  at    529.6  took  27.5  cpu   7.0  factor 3.57
  at    577.1  took  22.9  cpu   7.1  factor 3.60
total                                        FAILED, over budget    602.8    600.0
```

## Cancelled checks alone and mandatory stop

Each command uses the gate's JVM options (`-XX:TieredStopAtLevel=1
-XX:+UseSerialGC -XX:-UsePerfData`) and the already installed CLI
(`ACHATES_NO_REBUILD=1`). They run sequentially and in the foreground.
No set, comparison, cap, budget or input count is changed.

| Cancelled step | Result | Wall seconds | User / system CPU seconds |
|---|---|---:|---:|
| bash tests/fixtures/review/M3-T4a/run.sh | pass, all 1,409 Lean packages equal; planted faults caught | 34.751 | 39.732 / 2.095 |
| JOBS=3 bash scripts/build-generated.sh | pass, 903 packages, 174 recorded passes, 729 built without warnings; each executable lists its registry; planted failures pass | 2,880.105 | 3,769.159 / 1,900.236 |
| bash tests/fixtures/review/M2-T6a/run.sh | **FAIL**, ten independent golden comparisons | 19.611 | 22.321 / 1.778 |
| bash tests/fixtures/review/M4-T4b/run.sh | **not run**, stop after M2-T6a | — | — |

M2-T6a check 1/2 reports `1409 goldens judged (assembler 53, ecj
467, javac 510, kotlinc 379), 34 missing, 0 JVM runs, 10 failures`.
The 34 missing pairs are listed, not failed, under the set's existing
current-milestone rule. Its two top-level FAIL lines are the summary
comparison and the nonzero judge exit. The set prints only the first
40 non-ok judge lines; those are notes about other methods and hide
the actual failure details. The other set checks pass: live EmitShapes
(two goldens, 2,170 JVM comparisons), missing-golden rules, all planted
faults and the unmodified control, and the M4 block-emitter check
(142 object judgments equal, two product refusals, 19 records,
136 formats). None of the ten failures pins waiting state.

At this red result, plan/M4-tasks.md step 5.5 and "A stop" require
restoring the activation and filing findings. M4-T4b's cancelled
follow-up, `AFFECTED=1 make deep`, the activation commit, final Done
lines and round-2 activation request remain unrun. The gate is not
repeated. Generated output building passed with the same `JOBS=3`,
and its long wall time is recorded without raising any budget.

## Scoped diagnostic and specification findings

To recover the details hidden by the set's report, compiled its
unchanged Java readers and ran `M2Goldens both` on only the 273
newly active source files, the 417 new compiler pairs. This is a
read-only diagnostic of the failed comparison, not a second full
review set or gate. It runs no JVM inputs: `417 goldens judged
(assembler 7, ecj 144, javac 144, kotlinc 122), 0 missing, 0 JVM runs,
10 failures`, 1.573 s wall (1.909 user / 0.164 system CPU s).
Saved the failed golden/second-read documents and Lean to the ignored
run directory before restoring. Exact failures and records are in
[m4-t2a-step5-fourth-findings.json](m4-t2a-step5-fourth-findings.json).

Read the IR and naming text, the golden records and the independent
readers. These three groups belong to a reviewer step on this branch:

| Finding | Fixture/compiler pairs | What the text requires and the reader misses |
|---|---|---|
| A11 | OwnIdentityHashCode.java javac/ECJ; OwnIdentityHashCode.kt kotlinc (3) | IR L37 and section 7 say System.identityHashCode is IDENTITY at the call, with no UNKNOWN_EXTERNAL. Linked.compareScoped retains the M2 second reading's UNKNOWN_EXTERNAL; M4Scope.secondReason does not route that obsolete M2 reason. The goldens have exactly the required IDENTITY reasons |
| A12 | OwnRecordEquals/HashCode/ToString.java javac/ECJ (6) | IR L34/L39/7.1 give a record to the resolved record method even when the caller and callee are refused. The golden includes Pair.equals/hashCode/toString with INVOKEDYNAMIC (and unsupported platform parameter/result types where required). Linked.compareScoped demands these extra instance callees be in its M4 scope, but M4Scope.trustedRow does not classify the refused record callees |
| A13 | KtWhenManyRanges.kt kotlinc (1) | Naming's "Recursion and the order of definitions" visits a local join body after all code following its definition in that block, the last defined first. In bucket40, the code following jp32 names outline0; jp32's body names outline1. Therefore outline0 comes first, as in the golden. Reemit2.calleeOrder walks the local let jp body immediately. The complete diff moves only the unchanged outline0 definition after outline1 |

The three identity-hash failures are pair-level comparisons reporting
the first differing method `hash`; they are not a claim that only
three methods are affected. The six record failures are id-set
comparisons. The emitted modules for A13 differ in definition order,
not definition content. Derive the reviewer routing and walk from the
text again, keeping byte-for-byte comparison and planted faults; no
product finding is established. No reviewer source or fixture is edited
by builder-trusted.

## Restoration and handoff

Deleted exactly the 3,336 files of the saved additions inventory.
Every one was absent from the saved baseline; all 7,936 existing
expected files have their original SHA-256 hashes. Restored the saved
STATUS, then added only this attempt's in-progress/gate/findings
records. All 258 removed waiting lines and both provisional Done edits
are restored; the expected-tree diff is empty. The already committed
main prerequisite merge `28e634ee` remains, as do all approved code,
prior owner fixes and the named nine-file refresh.

M4-T2a stays in Tasks in progress, stopped at step 5.5. Resume after
reviewer A11-A13, then perform step 5 again. The review file keeps first
line `status: requested` and records this prerequisite handoff and the
range `main...M4-T2a`; it makes no round-2 activation claim. This
session commits only the findings, notes, STATUS and review handoff
after normal T0/role checks. Restored acceptance and final checks
follow below.

| Restored-tree command | Result | Wall seconds |
|---|---|---:|
| bin/achates fixtures golden | 992 IR, 992 manifests and 4,960 Lean modules equal; zero failures | 19.224 |
| bin/achates fixtures lint | 965 valid, zero errors; 1,425 restored waiting parts | 9.075 |
| bin/achates evidence --all | 992 results equal; 7,665 methods pass, zero pending/fail | 26.852 |
| make t0 | pass, tier total 5.4/60 s | 5.509 |
| make check-roles | pass | 4.104 |

The three restored acceptance reads ran concurrently; their wall times
include that shared CPU use. All commands completed before committing.
`git diff --check` passes; the findings JSON parses and contains exactly
ten pair failures (A11 three, A12 six, A13 one). No new Done line or
waiting removal is staged. Only STATUS, this note, its findings JSON
and the review handoff are committed through the normal hooks. No push.
