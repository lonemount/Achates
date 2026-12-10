# M6-T1c: step (4) after the activation, lane-T checks

Builder-trusted, 2026-10-22. The person's scope is the merge, a separate
rule-5 STATUS reading, R12 once and one foreground gate before round 2.
No finding is repaired in this session. No new API/spec assumption is made.

## Committed prerequisites and lane

Started clean at `3f90831a0784708c9d67de6f3fd1e833c252c547`.
Before other work, checked triage's activation commit `bed3dc3de` and
its line "M6-T1c triage, the activation done; the gate on lane T, then
round 2". Its committed `docs/runs/M6-T1c-act/evidence-all.txt` records
12,551/12,551 methods pass and 1,989 saved results equal, zero stale or
missing. Steps (1) to (3) are committed ancestors: reviewer's README
`629eda8c9` / record `cb5dd5cf2`, builder-trusted's merge `2ce93dcd1` /
record `22fd8b537`, and reviewer's class-path repair `3f90831a0`.
Read the STATUS handoffs, task acceptance, branch history, previous lifter,
merge and lane-T notes, review request and PLAN sections 3, 4, 6, 7 and 8.

Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`, memory.max
7516192768 (7 GiB). R12 and the gate run one at a time in the foreground, with nothing else
timed beside them. Preparatory commands also run in foreground shells; the
rule-5 standalone T0 inadvertently overlapped the root Gradle command for
7.130 s (03:15:30.359 to 03:15:37.489 UTC), passed, and ended. Its CPU
reading includes that overlap and is not used as an isolated timing. The
ordinary commit hook runs after the root command ends. Limits, counts, comparison and probe
constants are unchanged. Preflight: `m6-t1c-data/post-activation-step4/preflight.json`.

## Automatic main merge

Main advanced from previously merged `f6977ba1e` to
`b527281c62c9e019bbe988919e655baf076d5a7f` (Merge C1-S4-f1).
`git merge-tree --write-tree --name-only HEAD main` exits 0 and prints
only tree `01550e407cb80aeae1b77912f793c8dbbd21bda9`, no conflicting file.
`git merge --no-commit main` applies that automatic tree. Ordinary merge
commit `34330bfb7` has that tree byte for byte; no hand resolution or
session-owned change accompanies the merge. The normal hooks ran.

Foreground checks:

| Command | Result | Wall seconds |
|---|---|---:|
| Root item-11 command, before the merge | PASS, exit 0; quiet | 2.542 |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, after the merge | PASS, exit 0; quiet | 167.216 |
| `make t0`, before merge commit | PASS, total ok; tier W10.6/180, C/f15.4/S240 CPU s, Q4/1 | 11.072 |
| Merge commit's hook T0 | PASS, total ok; tier W7.2/180, C/f8.9/S240 CPU s, Q4/1 | commit 7.834 |

No MutationNativeTraceTest / M6-flake3 stop occurred. The new main fixtures
pass affected golden checks and all six affected differential methods pass
360 smoke rows, zero mismatches/timeouts/crashes. Full foreground command
outputs and timing/load metadata: `m6-t1c-data/post-activation-step4/`
(`merge-root`, `merged-root`, `merge-t0`, `merge-commit`).

## Rule 5: separate STATUS reading

Read `git diff main -- STATUS.md`: **75 additions / 22 deletions**. These
are this task's progress/review/Done records and answered/closed questions,
and the activation's header and 21 group-N waiting lines removed. Main
removed **four lines** since `f6977ba1e` (the superseded C1-S4-f1 owner
paragraphs and M6-G1/G6 task-list rows); none is union-restored. Every one
of main's **229 added lines** is retained. No cleanup is needed. The
reading and the step-(4) claim are committed separately before R12/the gate.

Exact byte-preserving STATUS diff, main's STATUS changes and audit:
`rule5-status-before.diff.gz`, `main-status-changes.diff.gz`,
`rule5-audit.json` in the data directory. Review remains `status: requested`,
range `main...M6-T1c`; round 1's approval and F2's open record stand.
The module acceptance, R12 and once-only gate follow this audit commit;
no affected deep is requested in this scoped step.

## Audit commit checks

Required foreground item-11 command: **PASS, exit 0**, W160.524 s, quiet;
no MutationNativeTraceTest / M6-flake3 stop. The preliminary standalone
T0 passes (W6.6/180 s, C/f16.6/S240 CPU s, Q4/1), with the seven-second
preparation overlap explicitly recorded above. This is not an isolated
timing; the ordinary commit hook runs T0 after Gradle has ended and
decides the audit commit. Full outputs/timing/load records: `rule5-root`
and `rule5-t0` in the data directory.

The separate audit commit is `d61c41db677d768c4f7e6bbd9838b70c122dfa76`.
Its ordinary hook **PASS**, total ok, W6.5/180 s, C/f8.0/S240 CPU s,
Q4/1, no native-trace stop. Log/metadata: `rule5-commit` in the data
directory. No other timed command ran beside that hook.

## Acceptance: modules pass, R12 RED; stop before gate

Tested commit: `d61c41db677d768c4f7e6bbd9838b70c122dfa76`.
Foreground `./gradlew -q :frontend:lift:test :frontend:kotlin:test`
**PASS, exit 0**, W1.460 s, quiet/up to date. The retained reports are not
claimed as newly executed tests. Log/metadata: `modules` in the data directory.

**`scripts/gate.sh --prove-keys` ran once in the foreground and exited 1**,
W91.065 s, 03:18:31.254 to 03:20:02.319 UTC. Load start/end:
`1.26 2.16 4.06` / `4.72 2.93 4.14`; lane T and Q4/1 unchanged,
nothing else timed beside it. Full stdout/stderr is byte-preserving
`prove-keys.log.gz`; command/head/timing/load/lane record: `prove-keys.json`.

Exact failure line:

```text
keys reading: /home/wenye/projects/codetrans/achates/wt/M6-T1c/.achates-cache/review-scratch.jw6jMh/keys/base.conf.txt: unexpected conformance row: [no case file yet (14): jdk_integer_compare_unsigned jdk_integer_divide_unsigned jdk_integer_remainder_unsigned jdk_integer_to_unsigned_long jdk_long_compare_unsigned jdk_long_divide_unsigned jdk_long_remainder_unsigned kotlin_intrinsics_compare_i kotlin_ubyte_constructor kotlin_uint_compare kotlin_uint_constructor kotlin_ulong_compare kotlin_ulong_constructor kotlin_ushort_constructor]
```

**Owner: untrusted builder, `scripts/gate.sh`'s `keys_rows` conformance
report reader**, line 1402 (blame: `f776d741fa`, agent-builder). Read-only
inspection after the failure shows the unchanged-tree baseline runs all
conformance operations (`keys_runs`, line 1499); its table reader accepts
only operation rows at this point. The CLI prints the missing-case notice
from `frontend/cli/.../ConformanceCommand.java` line 109. M6-T2e's existing
committed Done handoff already records exactly these fourteen missing
unsigned case files, expected before M6-F3 merges. This is a report-reader
refusal, **not a review-set failure or a proved stale result**. The command
stops while parsing the baseline, before it announces baseline totals or
starts the nine plants. No planted-key proof is claimed. The command's
normal failure cleanup removed its scratch copy; it was not restored or
rerun to recover the baseline report. The full diagnostic is retained.

**`make gate`: NOT RUN. No gate table.** Affected deep: NOT RUN in this
scoped session. Per the person's "any other red" stop instruction, no
repair or rerun is attempted; no fixture, comparison, count, budget,
probe setting or hook changes. The task remains in progress, with no new
Done or gate-green claim; the earlier activation and historical Done
records stand. Next: the untrusted builder's key-proof-reader handoff,
then the lane-T acceptance continuation and round 2. Review remains
`status: requested`, range `main...M6-T1c`; round 1's approval and F2's
record are retained.

Implemented sections retained for review: PLAN 3.3, D12, 6.1 and 7;
`docs/ir-spec.md` 6a (KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11;
`docs/ownership.md` 5.0, 6.1 and 6.2; `docs/naming.md` E1–E3;
`plan/M6.md`, "Carried from M5-S3" (the constants-carrying APIs).
Appendable T1 record for triage, since `docs/runs/**` is outside this
role's allowlist: `docs/notes/m6-t1c-post-activation-step4-run-entry.md`.

## Final stop-record checks

After the final STATUS edit, the required foreground item-11 command
**PASS, exit 0**, W0.431 s, up to date/quiet; no M6-flake3 stop.
Standalone foreground `make t0` then **PASS, exit 0**, command W7.135 s;
tier total ok, W6.6/180 s, C/f8.1/S240 CPU s, Q4/1. Every row passes,
no cap/limit failure, zero affected fixtures/results. These final commands
ran sequentially; full outputs/timing/load records: `final-root` and
`final-t0` in the data directory. No MutationNativeTraceTest stop occurred
in this session. `git diff --check` passes; the exact failure log's gzip
round-trip and the review request's first line/range/placement are checked.
The ordinary pre-commit hook runs T0 again and decides the stop-record
commit. Nothing is pushed.
