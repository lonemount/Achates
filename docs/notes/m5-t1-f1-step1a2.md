# M5-T1-f1 step 1a2 — recorder channel and D4 patch rebases

Builder, 2026-10-11, starting HEAD `0e5f94b0`, main snapshot `36309747`.
This is the untrusted step of `plan/M5-tasks.md`, decision
"M5-T1-f1, the tool JVM’s arguments", item 5. The operator reserves the
host for M5-T6a: two cores (cpuset 2–3, cpu.max 200000/100000), cpu.weight
21, `nice -n 19`, foreground commands. No gate, deep tier or catalog mutant
suite; only the two specified patch checks.

`JavaModulePlugin` passes the absolute record directory with
`Test.environment("ACHATES_DEEP_RECORD", ...)`; `Recorder` reads it with
`System.getenv`. No JVM property fallback is kept. The absent-variable
branch returns without opening a file, so the unchanged judge rejects a
missing record. Selection, output directory declaration, event format,
judge rules and verdict wrapper are unchanged.

API inspection: the pinned Gradle 8.10 `gradle-testing-jvm-8.10.jar`,
`javap -v org.gradle.api.tasks.testing.Test`, annotates `getEnvironment()`
with `org.gradle.api.tasks.Internal`. Thus the environment value is not a
test input, and a checkout path does not become part of the cache key.
The record directory remains the `deepRecord` output. The review set that
checks path independence is run below; its old property pins are handed
to the reviewer rather than edited by the builder.

The version-50 patch removes only the current separate D4
`VERIFIER_CHOICE` guard in `ExtractedConstants`, retaining the grammar
guard. The requested-fields patch collects GETSTATIC field names and
descriptors over the fixed run before the D4 scans, then restricts the
batch to those fields. Its rebase preserves the new verifier and class
reason checks: class reasons are retained in the early scan and added to
the recomputed reasons after fixing the run. This preserves the catalog
bug (sharing with an unrequested field is missed) without dropping the
new class refusal. No catalog entry or `caught_by` changes, trusted source
or fixture edits. Both patches pass `git apply --check` on branch sources.

Raw command output and timings are under `m5-t1-f1-step1a2/`. Bash timing
user/sys numbers count the client and its waited-for children; an existing
Gradle daemon is not included. T0’s own cgroup table is authoritative for
the commit budget. Results and reviewer handoffs follow after acceptance.

| Acceptance | Result | Wall s | CPU s |
| --- | --- | ---: | ---: |
| `./gradlew :frontend:deepverdict:test --console=plain` | success; compile checked, test/gateTest NO-SOURCE | 47.262 | client 1.738 |
| `bash scripts/deep-verdict.sh --self-test` | 23 checks pass | 3.606 | 2.080 |
| `bash scripts/deep-verdict.sh :frontend:lift` (once) | green: 4 selected tests, 1 complete record, 4 pass | 416.042 | client 3.624 |
| `JAVA_TOOL_OPTIONS=-Xmx1g bin/achates mutate --targets all --check-patches --only lift-const-d4-version50-allowed,lift-const-d4-all-fields-not-fixed` | both apply/compile; changed 0/0; exit 0 | 226.440 | cgroup 177.685 |
| `bash tests/fixtures/review/M3-T12/run.sh` (alone) | exit 1, 3 failed groups, channel alone | 81.600 | cgroup 54.202 |
| `bash tests/fixtures/review/M5-T8-f1/run.sh` (alone) | exit 1, 5/22 fail, channel alone | 7.965 | cgroup 3.622 |

The lift XMLs (RandomBranchTest, RandomProgramTest) each contain two tests,
zero failures/errors/skips; the saved worker record ends each selected test
SUCCESSFUL and ends the plan. The wrapper deletes old selection/records,
so this is a fresh run, not a cache reuse. No suite size was changed.

Patch check raw output:

```
lift-const-d4-version50-allowed          applies, compiles, changed 0 (no fixture part is changed; the fixtures that wait are not counted without --with-waiting) (133 s)
lift-const-d4-all-fields-not-fixed       applies, compiles, changed 0 (no fixture part is changed; the fixtures that wait are not counted without --with-waiting) (75 s)
```

This is the operator-authorized applicability/compilation check, not a
mutation verdict or a catch claim. Neither the catalog’s mutants nor a
with-waiting variant was run.

Reviewer handoff to 1a4 (STATUS, "Failures under triage"):

- M3-T12: the recorder literal pin expects `achates.deep.record`; the
  checkout and copy expect the removed PathProperties provider and its
  `-Dachates.deep.record`. These are the only failed checks (three failed
  groups; eight detailed key errors). All seven task keys are identical
  across checkout paths; all twelve roots invalidate precisely their
  tasks. Raw CPU is below the 60 s cap without a load discount.
- M5-T8-f1: all twelve pinned judgments and five selections pass. The five
  live harness cases (green, plat2, plat4, plat5-filter, plat5-whole) have
  no worker record because Drive4 line 104 still sets the property.
  The absent environment variable writes nothing, and the unchanged judge
  correctly returns RED (c). Raw CPU is below the cap.
- The two rebased patches require the already prescribed changed-line
  pins in M5-F3b, also read by M3-T18. No review fixture or pin was edited.

No activation, waiting-line change or overall Done entry: steps 1a3 and
1a4 precede builder-trusted’s 1b acceptance and review request.

Initial T0: exit 2 at the wall limit on the busy host (load 9.71).
No test failure was reported; Gradle test workers were still progressing.
Raw table (`t0.txt`): W 180.5/180 s, C/f 209.4/120 CPU s, Q 2, f 1.00;
content hash and lake passed, Gradle was ended at 174.5 s, no later step
started. This is not acceptance. Per the operator, wait for low one-minute
host load and retry without changing any limit, budget or test.

Low-load T0 retry started at load 3.49, but ended at the wall limit
(load 4.82): W 180.2/180 s, C/f 249.9/120 CPU s, Q 2, f 1.00, exit 2.
Every Gradle test completed and passed (153.4 s); install, lint, fixture
build/list, lake and all goldens passed (1,869 IR/manifests, 9,657 Lean
modules equal). The remaining 10.4 s ended smoke before completion;
no test, golden or comparison failure. Table: `t0-retry.txt`.
Again not accepted; wait for low load, then rerun unchanged T0, with the
completed Gradle work now cached.

Final foreground T0 **PASS**, exit 0, starting load 3.76:
W **76.4/180 s**, C/f **106.8/120 CPU s**, Q 2, f 1.00. Every step ok,
Gradle memoized after the completed retry, lake passes. Goldens:
**1,869 IR/manifests and 9,657 Lean modules equal**. Smoke:
**14,122/14,122 methods, 676,380 rows, zero fail/mismatch/error**, memoized.
The wall time is over the 60 s budget but CPU is within the prescribed
share, so T0 passes normally. Raw table: `t0-final.txt`. No limit, share,
probe, fixture, comparison or input count changed; the normal commit hook
remains enabled. This completes step 1a2 only.
