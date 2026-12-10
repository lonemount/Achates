# M6-T1c: lane-T checks before round 1, continuation 3

Builder-trusted, 2026-10-21. This session runs the person's scoped main merge,
rule-5 audit, R12 and one gate; it repairs no red result.

## Preconditions and main merge

Starting head `72f8b34117c3e1fe80aaa6b65dc93c06252a99fa`, clean worktree.
Triage's same commit adds the required handoff line and records
`evidence --all` green: 12,428/12,428 pass, 1,956 results equal, zero stale.
The prior red evidence row is now saved ACCEPT, as its header requires.

Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`,
memory.max `7516192768`; initial host load `2.12 4.82 5.56`.
No other test, gate or timed workload runs in this container.

Main advanced from the last merged `068797b70` to
`32b4734022b3338f2c9d385b4e23e1875107947c` (Merge M6-G7).
The prescribed `git merge-tree --write-tree --name-only HEAD main`
exits 0 and prints only `311ba2e52eed1ba9488697d7c118317c12918201`;
no conflicted file is named. `git merge --no-commit main` succeeds
automatically. No inherited source, fixture, golden or governance file
is hand-edited. Rule 5's STATUS reading follows in its own commit.

All long commands run alone in the foreground, with output and JSON
command/timing/load records under `docs/notes/m6-t1c-data/lane-t3-*`.
The normal pre-commit hook's `make t0` decides every commit. No budget,
cap, input count, quiet-CPU value or hook is changed.

## Merge commit checks

Required foreground item-11 command after the STATUS edit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **PASS,
exit 0**, 168.135 s wall, quiet; no MutationNativeTraceTest stop.
Full log and command record: `m6-t1c-data/lane-t3-merge-root.{log,json}`.
The ordinary pre-commit hook runs T0 and decides the merge commit.

Whole staged `git diff --check` reports two whitespace-only findings
inherited unchanged from main: `tests/fixtures/review/M6-G7/records/run.txt:4`
and `run-deep.txt:4`. This session leaves those reviewer-owned records as merged.

Merge committed as `e0f49227f0bf65103e1edea0c42b2c47da856b20`;
ordinary hook T0 **PASS**, total ok, W18.0/180 s, C14.3 CPU s,
f1.00, judged14.3/S240, Q4/1. No native-trace stop. Hook output/timing:
`lane-t3-merge-commit.{log,json}`.

## Rule 5: separate STATUS reading

After the merge commit, read `git diff main -- STATUS.md` in full.
Its 22 added lines and zero deletions consist only of this task's own
progress, reviewer, triage and closed companion records. Main removed
zero lines since the last merged main, `068797b70`; no removed line was
restored by the union driver. No cleanup is needed. Exact diff and audit:
`lane-t3-rule5-status.diff`, `lane-t3-rule5.json`. The audit and its own
STATUS record are committed separately before R12 and the gate.

After the audit's STATUS edit, required foreground root Gradle command:
**PASS, exit 0**, 159.741 s wall, quiet, no native-trace stop.
Record: `lane-t3-rule5-root.{log,json}`. The ordinary hook's T0 follows.

Rule-5 audit committed as `4c29b73eebe90bc2afb2c17b229d13152db72852`.
Ordinary hook T0 **PASS**, total ok, W6.3/180 s, C7.7, f1.00,
judged7.7/S240 CPU s, Q4/1; no native-trace stop. Output/timing:
`lane-t3-rule5-commit.{log,json}`.

## R12 and the once-only gate: stop at review/M5-F3b

Triage's required handoff is committed at `72f8b3411`: `evidence --all`
green, 12,428/12,428 pass, 1,956 results equal, zero stale. Main's advance
merges cleanly at `e0f49227f`, bringing `32b473402`. Rule 5's separate
audit commit is `4c29b73ee`: 22 task-owned STATUS additions, zero deletions,
zero restored obsolete lines. Required root Gradle commands and both hooks
pass; no native-trace stop.

Both checks run alone in the foreground on
**`4c29b73eebe90bc2afb2c17b229d13152db72852`**, lane T:
nproc 4, cpuset `0,2,4,6`, Q4/1, memory.max 7516192768.

| Command | Result | Wall seconds |
|---|---|---:|
| `scripts/gate.sh --prove-keys` (R12) | PASS, exit 0; all nine plants, every retained result equals fresh; baseline 80 methods / 125 operations / 4 packages | 398.224 |
| `make gate`, once | RED, exit 2; reviewer set `review/M5-F3b` | command 223.308; tier 222.8 |

Exact failed set row and tier total:

```text
review fixtures: M5-F3b                      FAILED (1)         21.0   1602.5     22.4
total FAILED wall=222.8 budget=600 limit=1800.0 C=615.5 f=1.00 judged=615.5 Q=4/1 S=2400.0
```

**Owner of the red set: reviewer of `review/M5-F3b`**, by this session's
routing rule. Its exact diagnostic (full gate log, line 2803):

```text
FAIL lift-const-d4-all-fields-not-fixed: the patch does not apply: error: patch failed: frontend/lift/src/main/java/achates/lift/Lifter.java:345
FAIL tools/Plant6.java
M5-F3b review set: 1 FAIL
```

This matches the previously recorded F3 in the step-before-round-1 section 8;
that section assigns rebasing the mutation patch to the untrusted builder,
then its pins to the reviewer. This session changes neither. No repair,
standalone set rerun, gate rerun or affected deep is attempted.

The gate stops early: 26 check rows, 22 ok, one failed and three cancelled
(`gradle build`, `review/M6-G3`, `review/M6-T4b`). Nine review-set rows:
six ok, one failed, two cancelled. No cap failure or wall-limit end; CPU
stays within its share. `evidence --all` was not reached in this gate;
its latest green is triage's committed handoff, not a new gate result.
Completed differential: 14,348 methods / 2,829,706 rows, zero mismatches,
timeouts or crashes (all memoized); conformance 125 operations passes.
Determinism, generated-code build, coverage and licenses pass.

**M6-T1c stays in progress; round 1 still waits for a green lane-T gate.**
The first line remains `status: requested`, range `main...M6-T1c`; the prior
reviewer records and F1–F3 remain. No waiting line or activation changes.
Affected deep remains after approval.

Implemented sections remain PLAN 3.3, D12, 6.1 and 7; `docs/ir-spec.md` 6a
(KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11; `docs/ownership.md` 5.0
and 6.2; `docs/naming.md` E1–E3; `plan/M6.md`, “Carried from M5-S3”.
Detailed record: `docs/notes/m6-t1c-lane-t3.md`; full outputs, table and
JSON timings/load: `docs/notes/m6-t1c-data/lane-t3-*`. Appendable run entry
for triage: `docs/notes/m6-t1c-lane-t3-run-entry.md` (`docs/runs/` is outside
this role's allowlist).


## Command intervals and host load

R12: 2026-10-21T12:40:39.769813+00:00 to 2026-10-21T12:47:17.994232+00:00;
load start `2.55 2.90 4.26 2/1294 43604`, end `5.38 5.10 4.84 2/1401 143138`.
Gate: 2026-10-21T12:47:22.896389+00:00 to 2026-10-21T12:51:06.204912+00:00;
load start `5.03 5.03 4.82 2/1404 143144`, end `11.83 7.66 5.85 2/1475 358088`.
The gate's authoritative CPU/factor readings and its complete table are
`lane-t3-gate-table.txt`; machine-readable row inventory:
`lane-t3-gate-summary.json`. Full logs are compressed as
`lane-t3-prove-keys.log.gz` and `lane-t3-gate.log.gz`. The JSON command
records name the exact tested commit and lane configuration.

After the final STATUS edit, the prescribed foreground root Gradle
command and the ordinary T0 hook precede the record commit. No file
outside this role's paths is hand-edited; nothing is pushed.

## Final record checks

After the final STATUS edit, the required foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
**PASS, exit 0**, 0.455 s wall, quiet; no native-trace stop.
Record: `lane-t3-final-root.{log,json}`. The edited records pass
`git diff --check`. The ordinary commit hook runs T0 and decides the
final documentation commit. No repair, gate rerun or affected deep follows
the red reviewer-set row.
