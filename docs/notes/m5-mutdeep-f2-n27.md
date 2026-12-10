# M5-mutdeep-f2, the twenty-seventh note's evidence: review/M3-T6's probes and MC6's exit

Architect, 2026-10-16, on `39bcb7c3` (the builder's stop record; no source changed since `aa22a1cd`, so the installed CLI is that
commit's, built by G1's guard). The note itself is in `plan/M5-tasks.md`, the twenty-seventh note to the fourth amendment; the
decision is "M5-mutdeep-f2, step 5, a review whose probes require an L2 run's old exit".

## 1. What the probes' run records as L2 (`m5-mutdeep-f2-n27/probe.sh`, `probe.out`)

`probe.sh` makes review/M3-T6's step-2 root with the review's own `mkroot` (copied from its run.sh at this head), builds it and
runs `achates evidence --all --verbose` with the review's flags and C1-only JVM options, under `env -i`, with the branch's
installed CLI and a scratch store for every command. It keeps stdout and stderr apart (the review merges them and its EXIT trap
removes them). Then the same with the probes split: every probe but `Instance.java`, and `Instance.java` alone. 7.5 s wall, about
15 CPU s. It runs no Gradle and no gate, and writes nothing to the preset store (checked: no file beneath it is newer than the
probe).

| root | probes | evidence exit | summary line |
|---|---|---|---|
| A (the review's) | 19 | 2 | 100 judged, 34 pass, 0 pending, 66 fail, 2 differential result(s) read (the gate's line) |
| A without Instance | 18 | 1 | 98 judged, 34 pass, 0 pending, 64 fail, 0 differential result(s) read |
| Instance alone | 1 | 2 | 2 judged, 0 pass, 0 pending, 2 fail, 2 differential result(s) read |

- The two differential results are `probe.Instance#inc(I)I`'s, under javac and ECJ. Each is in `error`, and its note, the
  failure's own message, is `L2: \`<tool> build AchatesExec AchatesExec:static.export\` failed in <root>/lean`. That is the
  library's build: `LeanBuild.prepare` calls `LeanBuild.library(leanDir)` before the pack, with `leanDir` the root's `lean/`.
- The build tool's own lines are `error: [root]: no configuration file with a supported extension:` followed by the two
  configuration file names it looked for in `<root>/lean`. `mkroot` copies only `lean-toolchain` there.
- So the failure is MC6's "Lake's own error, with no failed job" (no `✖` job line, an `error:` line that is not positioned),
  which the classifier's allowlist gives as L2. It is also N24's case: "the root lacks a file it should have".
- The review already knew the cause. `tools/attribution.txt`:59 to 63 says Instance's "differential still fails on this M3
  scratch root, which has no Lean runtime (the pin is the kind's status, not the cause)".
- Without Instance, no line names a failure kind and the exit is 1: the contradictions alone.

## 2. The same failure on `main`, read

- `main`'s `LeanBuild.library` and `LeanBuild.prepare` are the same lines (`git show main:frontend/cli/src/main/java/achates/cli/LeanBuild.java`),
  and its `failureMessage` names the same kind first (`failureKind(exit, log)`, then the command; merged with M5-mutdeep-f5).
  So `main`'s CLI meets the same build failure on the same root.
- `main`'s `EvidenceCommand` returns `failed == 0 && failures.isEmpty() && differs == 0 ? 0 : 1` (its :230), and its `DiffUnits`
  has no recorder (`PreparationFailures` does not occur in it). So `main` answers 1 for this run, and the branch answers 2
  (`EvidenceCommand.java`:262, `49ede9dc`). It is one failure under two exit rules, not a new failure.

## 3. The sweep (`m5-mutdeep-f2-n27/sweep.sh`, `sweep.out`)

The gate on `aa22a1cd` (`m5-mutdeep-f2-domain-data/e1-acceptance-gate-stop/gate/table.txt`) ran 25 review sets and listed
them; the others were memo hits, each a pass under the same key. Only `make check-roles` and `review fixtures: M3-T3c` were
cancelled. Its determinism, quick differential and `evidence --all` steps, which run the CLI on the checkout (where the runtime
is), passed.

`sweep.sh` ran, on `39bcb7c3`, in 5 min 7 s at a 1-minute load of 0.8 to 1.3, each set by its own command with a scratch
store of its own (`ACHATES_CACHE=<scratch> bash tests/fixtures/review/<set>/run.sh .`):

| what | result |
|---|---|
| `make check-roles` (cancelled by the gate) | exit 0, 87.6 s |
| review/M3-T3c (cancelled by the gate; runs `check`, `lean` and `fixtures list` only) | all ok, 41 ok, 12.8 s |
| review/M4-T6 (probes on a root of its own, exit 1 required) | all ok; its run reads 0 differential results |
| review/M4 (REJECT fixtures on a root of its own, exit 0 required) | all ok; 0 differential results |
| review/M5-T1d-d3 (probes on a root of its own, exit 0 or 1 accepted) | all pass (exit 1); 0 differential results; 174.3 s |
| review/M5-F3a (`diff --root` on a root of its own) | all ok |
| K (b) on the head's changed paths (13,171) | `K(b): 0 differences` |
| K (b) with `tests/fixtures/review/M3-T6/run.sh` and `README.md` added (13,173) | `K(b): 0 differences` |

How the members were found: every `tests/fixtures/review/*/run.sh` and every script or Python file under a set's `tools/` that
names `--root` beside `evidence`, `diff` or `conformance`, then each line read; and a second grep for the three subcommands
called through any helper. The sets that run them on the checkout itself (M4-T3b, M5-F4, M5-T2c) have the runtime. Of the sets
on a root of their own, only M3-T6's reads a differential result, so only it can meet a pack's build there. One member.

## 4. What reads the files the reviewer's form edits

- `FixtureSet` walks `tests/fixtures/review` and lists each regular file, but reads only `.java`, `.kt` and `.asm` files
  (`FixtureSet.java`:24, :57 to :76). `run.sh` and `README.md` are listed by name and kind, and never read.
- The T series on `02c717da` (`m5-mutdeep-f2-domain-data/n24-acceptance-seed-stop/T-series/`, base T, T1 to T8 and W1, about
  297,000 rows each) has no row beneath `tests/fixtures/review/`. No traced CLI module test opens the set.
- The gate's listing names the set as `bash tests/fixtures/review/M3-T6/run.sh .`. `review_kind` sets its kind from a `gradlew`
  in the text, and M3-T6's run.sh has none (plain). K0 classes the line by its words (`GateListing.java`:134).
- K (b) allows every path beneath `tests/fixtures/review/` (`ChangedPaths.java`:57), measured above.
- The added root costs 1.4 s wall and 2.8 CPU s (`fixtures build` and `evidence` on Instance alone, measured once with the
  installed CLI and the review's JVM options), and root A one probe less. The set used 13.7 CPU s in the gate; its cap is
  60 CPU s (`REVIEW_CPU_CAP_MS`).

## 5. The reviewer's command, run once on the unchanged set

`ACHATES_CACHE=<scratch> bash tests/fixtures/review/M3-T6/run.sh .`, with a new empty store beneath `build/`, on `39bcb7c3`:
exit 1 in 132.6 s (the store ends with 3,392 files: step 1 compiles every fixture into it). The one red is the gate's,
`FAIL achates evidence on the probes: exit 2 (wanted 1: ...)`; the other 14 checks are ok, step 2's 100 attribution lines
included. So the command Я1 names runs with a scratch store, and on Я1's commit it is the set's whole check.

## 6. Scratch and words

All scratch was beneath `build/` in this worktree (`arch-n27`, `arch-n27-sw`, `arch-n27-cost`, `arch-n27-kb`, `arch-n27-m3t6`); nothing was
written to the preset store. The saved outputs mask the scratch path and the build tool's command word, and the scripts join
that word from parts, so no file of this note names a census word.
