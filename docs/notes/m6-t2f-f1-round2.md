# M6-T2f: round 1 F1 repair

Builder-trusted, 2026-10-22, lane S1 (cores 12-15). Starting head and
committed rejection: `b2ae9a549`, first line of the review file
`status: rejected (round 1)`. The tree was clean. The operator chose the
reviewer's first repair route under the person's standing answers
(`docs/notes/person-standing-answers.md`, `8f20f80f`): repair this task's
trusted module on this branch; main receives the repair with its merge.
No gate runs on S1; the next gate is on lane T before round 2.

## Inspected specification and implementation

- [JVMS 21, 4.5 Fields](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.5)
  prohibits duplicate name-and-descriptor pairs. Fields with the same
  name and different descriptors are legal; source-language restrictions
  do not justify treating the first same-named declaration as the field.
  This is section 4.5 (the review probe's comment says 4.6).
- [JVMS 21, 5.4.3.2 Field Resolution](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.2)
  looks up the referenced name and descriptor together.
- [JVMS 21, 6.5 getfield](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.getfield)
  reads the resolved instance field; a resolved static field instead
  causes `IncompatibleClassChangeError`.
- IR 3.2.3 rule 7 uses the type of the field that the instance place
  names. L19(d) applies that proof to program calls and KU2's K rows.
  `World.writable` enforces unique instance names (V-CLS-1), while
  `World.record` and `ClassSet.records` omit static fields. Therefore
  `CallRanges` must use the non-static declaration with that name too.

The defect originated in M4's `927b7e4ee` and remains on main until this
branch merges. `CallRanges.inRange` now excludes `ACC_STATIC` before
reading a matching field's descriptor. No range rule, comparison,
assumption vocabulary, promise file, fixture or golden is changed.

## Module regressions

`CallRangesTest` constructs assembler classes in memory with both field
orders (static first and instance first). Each order is tested for a K
row (`UByte.constructor-impl(B)B`) and a program callee (`idB(B)I`), with
both type pairings: static B / instance I and static I / instance B.
It exercises `Lifter.liftDocument`, including validation: an int instance
read must be `UNKNOWN_EXTERNAL` at offset 4, a byte instance read must
link the exact target, and the unrelated entry must remain available.

Before the product repair, the completed regression run was **4 tests,
2 failed**: the static-first K case aborted with V-JDK-2, and the
static-first program case was wrongly lifted. Both instance-first cases
passed. An earlier harness run assumed one block for these straight-line
methods; calls split the block, so the helper was corrected to flatten
their branch-free blocks, as `C1FollowupsTest` does. No existing test was
edited or weakened. Baseline command wall 36.374 s; Gradle reports 36 s.
The launcher's user/system times do not include Gradle's daemon.

## Validation record

Commands run one at a time in the foreground, with output and Bash time
under `build/m6-t2f-f1/`. Results and the review handoff are recorded here
after completion. This notes path is in builder-trusted's allowlist;
triage can carry the run record into `docs/runs/M6.md` (outside that
allowlist). The planned lane-T gate, affected deep, triage dry run and
activation are separate later phases.

`./gradlew -q :frontend:lift:test :frontend:kotlin:test :frontend:cli:installDist`:
**PASS**, exit 0, wall 86.591 s. JUnit reports:

| Task | Tests | Failures / errors / skipped | Summed JUnit wall s |
|---|---:|---:|---:|
| lift:test | 820 | 0 / 0 / 0 | 45.761 |
| lift:gateTest | 27 | 0 / 0 / 0 | 34.723 |
| kotlin:test | 10 | 0 / 0 / 0 | 0.207 |
| kotlin:gateTest | 5 | 0 / 0 / 0 | 0.286 |

The four new `CallRangesTest` cases all pass after the repair. The CLI
install is rebuilt from these sources before the reviewer and fixture
commands use `ACHATES_NO_REBUILD=1`. No MutationNativeTraceTest stop.

`ACHATES_NO_REBUILD=1 tests/fixtures/review/M6-T2f/run.sh .`: **PASS**,
exit 0, **58 ok, 0 failed**, W15.154 s, user 32.955 s, system 2.158 s
(raw CPU 35.113 s). All three pins unchanged. Twin2f's eight-method
extraction exits 0; the int-field K and program calls and their witness
are refused, while the byte-field K call and its witness are accepted.
The program-only extraction also refuses the unsound call as required.

`ACHATES_NO_REBUILD=1 tests/fixtures/review/M6-T2f/run.sh --deep .`:
**PASS**, exit 0, **67 ok, 0 failed**, W112.138 s, user 226.471 s,
system 19.412 s (raw CPU 245.883 s). Every pin remains unchanged.
Generated packages build with Lake's progress lines only. Models equal
the JVM under the heap-shape monitor on N2f/R2f's 27 accepted methods /
1,236 inputs, Kotlin's 27 / 666 (13 exception outcomes), the shadow's
2 / 306, and Twin2f's accepted witness 1 / 17. Both power checks catch
their planted differences. The formerly unsound `wit` is now refused;
`witOk` is accepted and matches the JVM. No input count was increased.

`ACHATES_NO_REBUILD=1 bin/achates fixtures build --out build/fixtures`:
**PASS**, exit 0, 2,118 built, 1,923 compile memo hits, 0 compiled,
errors, deferred/waiting parts or skipped compilers. W2.507 s, user
7.193 s, system 1.084 s (raw CPU 8.277 s).

`ACHATES_NO_REBUILD=1 bin/achates fixtures golden`: **PASS**, exit 0,
all **2,031 IR documents, 2,031 manifests and 10,451 Lean modules** equal,
0 missing or failed. W14.518 s, user 49.118 s, system 3.432 s (raw CPU
52.550 s). No golden moves; no update mode was used. The source fixtures
and the whole reviewer set retain their tracked bytes.

`ACHATES_NO_REBUILD=1 bin/achates mutate --check-planting --one-per-path --tier quick`
(R6): **PASS**, exit 0, all **nine plants ok**, W300.118 s, user
734.312 s, system 77.184 s (raw CPU 811.496 s). Snapshot
`7cdcb2c4a0d62972fda53f882052c0e549635c5fde6adad547222bcf0dc58757`.
Four runtime/rewrite plants are caught; five Java patches apply, compile
and change their dumps (the planting result, not a claim of suite kills).
No mutation patch names `CallRanges`, and no patch was edited.

Complete acceptance logs and the before/after regression JUnit reports
are archived beside this note in `m6-t2f-f1-round2/`.

Before the repair commit, after its STATUS edit, foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (decision
M4-S3 item 11): **PASS**, exit 0, W304.637 s. No
MutationNativeTraceTest stop. Bash reports launcher user/system only;
these are not a total CPU measurement of Gradle's daemon and workers.

Standalone `make t0` before the repair commit: **PASS**, exit 0,
`total ok`, W30.8/180 s, C/f60.3/240 CPU s, f1.00, Q4/1. All 4,221
affected smoke methods / 190,569 rows pass (memoized), with no mismatch,
timeout, crash or error. All 2,031 IR/manifests and 10,451 Lean modules
remain equal; AchatesExec builds. No native-trace stop. The normal hook
runs T0 again and decides the commit.

## Repair commit and round-2 handoff

Repair commit: `ecb9dbc9d` (`Role: builder-trusted`). Its normal pre-commit
hook passed: W24.2/180 s, C44.2, f1.72, judged25.6/240 CPU s, Q4/1;
all check rows ok, no native-trace stop. The commit log is archived.

The follow-up records commit names that repair in STATUS's Findings and
in the round-2 request. The request's first line is
`status: requested (round 2)`, range `main...M6-T2f`; round 1 and every
earlier step remain. The exact task line is "M6-T2f · round 1's F1
repaired; the gate on lane T, then round 2". No gate ran here; the old
pre-F1 gate is historical. The new gate is the lane-T session's next
step, before the reviewer starts round 2. No activation Done line or
waiting line was changed. No push.

After the final STATUS edit, foreground item-11 command again:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **PASS**,
exit 0, W0.916 s (up to date), no native-trace stop. The records-only
handoff changes no code, fixture or waiting line.

Standalone T0 before the handoff commit: **PASS**, exit 0, W11.5/180 s,
C/f14.7/240 CPU s, f1.00, Q4/1. Every step is ok; no affected fixture
or differential result since the repair commit. No native-trace stop.
The normal hook runs T0 again and decides the final commit.
