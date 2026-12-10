# M6-T1c: F2's naming entries

Builder-trusted, 2026-10-22, lane L1, cores 8,10, nproc 2. Started clean at
`f2b9a2041`. Read STATUS, the M6 plan/tasks and branch history, the prior
lifter and post-activation notes, round 2, PLAN 3, 4, 6, 7 and 8, naming's
Names / Roots and snapshots, and ownership 5.0 and 9 (E1 to E3).

The scoped brief selects the operator's option (a), on this branch before
the merge under the person's standing instruction (2026-10-20 about
22:25 -0700). STATUS marks it answered and retains the entire question
and round-2 record. The requested text entries are the only change to
the specification; there is no new API or semantic rule.

## What was inspected

`frontend/emit/src/main/java/achates/emit/Translator.java` 509–527:
`array` collects the descent's path reads, takes `scope.fresh("maybe")`,
and calls `conditional` with the local snapshot, `NONE` and the path's
current reference. `NONE` is `_root_.Option.none` (line 469). The exact
line starts `let maybeK ← if _root_.Java.isnull x then .ok
_root_.Option.none else (do `, appends every present-arm path step and
`; `, then `.ok Vₙ)`. An empty path contributes no step or semicolon:
`(do .ok V₀)`. The absent branch never reads the root.

`LeanEmitter.Scope.fresh` 926–935 numbers each temporary from 1 and skips
all used spellings, including earlier temporaries. Naming's existing
convention for the smallest free number therefore applies to `maybe<n>`.

The two existing Funs goldens show the empty-path form exactly:

- `kotlinc/kotlin/ownership/OwnNullReturn/Funs.lean` 15–16 tests snapshot
  `r`, selects `_root_.Option.none` or `«#A0»`, binds `maybe1`, then returns it.
- `kotlinc/review/M4/KRejects/Funs.lean` 56–57 tests snapshot `«_set___»`,
  selects none or `«#P1»`, binds `maybe1`, then supplies it to `putfield`.

The two additions in `docs/naming.md` state that spelling in the file's
existing temporary paragraph and path-rule list. No implementation, test,
fixture, golden, assumption vocabulary or comparison is changed.

## Foreground verification

All commands run sequentially as waiting foreground subprocesses on L1.
Exact commands, UTC start/end, exit codes, wall times and host loads are
`m6-t1c-f2-data/{root,golden,emit}.{json,log}`. The root record also gives
the head and CPU affinity.

| Check | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | PASS, exit 0, quiet/up to date; no native-trace stop | 2.843 |
| `bin/achates fixtures golden tests/fixtures/kotlin/ownership/OwnNullReturn.kt tests/fixtures/review/M4/KRejects.kt` | PASS, exit 0; 2 IR, 2 manifests, 10 Lean modules equal; zero missing/failures | 0.689 |
| `./gradlew -q :frontend:emit:test` | PASS, exit 0, quiet/up to date | 1.847 |

The existing emit reports contain 130 tests in 24 suites, zero failures,
errors or skips (`emit-reports.json`). Their timestamps precede this
session; no newly executed module tests are claimed. The golden command
compares only, with no update option. `git diff --exit-code --
tests/fixtures/expected` passes.

No gate/deep runs on L1 by the task's lane rule. The existing once-only
post-activation lane-T gate on `86fe3a2c2` remains the gate record:
147 rows / 124 sets ok, W682.5/1800 s, C2176.9/f1.00/S2400 CPU s,
no set over cap or wall-limit end. Its full table is in
`m6-t1c-post-activation-step4-resume.md` and its data directory. This
role cannot edit `docs/runs/**`; this scoped verification is not T1/T2.

The review file requests the text repair on `main...M6-T1c` and retains
round 2's approval and implemented sections. The reviewer's Reemit4 step
is next, with the already routed O1. F2 remains open until that step;
the whole task's affected deep remains on lane T. No push.

Standalone foreground `make t0` PASS, exit 0, `total ok` (command
W7.514 s; tier W6.8/180 s, C8.0 CPU s, f1.01, judged8.0/S120 CPU s,
Q2/1). No failed step, cap or limit end; Gradle's row is memoized and
smoke reports nothing affected. Exact output/table and timing/load:
`m6-t1c-f2-data/t0.{log,json}`. `git diff --check` passes. The normal
pre-commit hook runs T0 again and decides this documentation commit.
