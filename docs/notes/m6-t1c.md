# M6-T1c: builder-trusted merge step (2)

2026-10-21, lane S1: nproc 4, cpuset `12-15`, cpu.max
`400000 100000`, memory.max `7516192768` (7 GiB).

## Preconditions and merge

Reviewer step (1) is committed at `2d2e3710a`; its completion record is
`2f7479229`, this session’s starting head. Main is
`a7e4893f58f68de8ac84e108c142855e03b475ae` (Merge M6-T4b-f1).
The working tree was clean. The reviewer-owned M4-T2b README is already
main’s bytes; the owner-update paragraph stays in `23a0252b3` for step (3).

`git merge-tree --write-tree --name-only HEAD main` exits 0 and prints only
tree `ad26f40ed42fae43b569612ae4acb42e8874e833` (no conflicted file).
`git merge --no-commit main` succeeds automatically, with STATUS.md
union-merged. There are no conflicted hunks and no hand resolution; every
inherited source, fixture, golden and governance file comes from Git’s
merge. Rule 5’s STATUS reading is recorded in a separate commit after this
merge commit.

This session performs only the person’s merge step (2): the foreground root
Gradle command before commits, scoped lift/kotlin tests, fixtures build and
golden comparison. R12, the gate and round 1 remain on lane T after the
reviewer’s step (3). Waiting lines and activation stay as they were.

## Merge commit preparation

The required root command, run once in the foreground after the STATUS edit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, **exit 0**,
307.040 s wall. No MutationNativeTraceTest / M6-flake3 stop. Its full log and
command record are `m6-t1c-data/merge2-root.log` and `merge2-root.json`.
An initial timing wrapper could not start because `/usr/bin/time` is absent;
it ran no Gradle command (`merge2-root-wrapper.log`). The actual command above
was measured with a waiting Python subprocess.

Standalone foreground `make t0`: **exit 0, total ok**, W50.7/180 s,
C86.4 CPU s, f1.74, judged49.4/S240 CPU s, Q4/1. All rows pass; smoke has
4,221/4,221 methods, 190,569 rows, zero mismatches, timeouts or crashes.
The inherited merged source passes the affected golden checks too (1,956 IR,
1,956 manifests, 10,108 Lean modules equal). This does not replace the scoped
checks after the separate rule-5 commit. Full output/table and command record:
`m6-t1c-data/merge2-t0.log` and `merge2-t0.json`. The ordinary commit hook
runs T0 and decides the merge commit.


## Rule 5: separate STATUS reading

Merge commit `cf0594a2c` has parents `2f7479229` and `a7e4893f5`.
Its ordinary hook T0 passes: total ok, W22.9/180 s, C41.7 CPU s,
f1.71, judged24.3/S240 CPU s, Q4/1. No M6-flake3 stop.

Read `git diff main -- STATUS.md` after that commit: **13 added lines,
zero deleted lines**. Every nonblank addition is this task’s own progress,
reviewer or closed key-companion record. Main removed zero lines since
merge base `65ea3a18b`, so the union driver restored none; no cleanup is
needed. The exact diff is `m6-t1c-data/merge2-rule5-status.diff`, and the
line-set audit is `merge2-rule5.json`. This reading and its own STATUS
record are committed separately before scoped acceptance. No source,
fixture, golden, waiting line or another task’s STATUS record is edited.

For this separate audit commit, after its STATUS edit, the required root
Gradle command passes once in the foreground: **exit 0, 285.862 s wall**,
no M6-flake3 stop (`m6-t1c-data/merge2-rule5-root.{json,log}`).
Standalone foreground T0 passes too: **total ok**, W11.3/180 s,
C14.0 CPU s, f1.78, judged7.8/S240 CPU s, Q4/1; all rows ok
(`merge2-rule5-t0.{json,log}`). The ordinary hook decides this commit.


## Scoped checks after the rule-5 commit

Rule-5 commit `0dd2fbbab` is an ordinary documentation-only commit; its hook
passes T0: total ok, W10.9/180 s, C13.6 CPU s, f1.73,
judged7.8/S240 CPU s, Q4/1. The following commands run only after it.
All commands are foreground runs on lane S1; these are scoped checks,
not a gate or a tier-T record.

| Command | Result | Wall seconds | Command record / full output under `m6-t1c-data/` |
|---|---|---:|---|
| `./gradlew -q :frontend:lift:test :frontend:kotlin:test` | exit 0; existing reports: 624 lift + 10 kotlin, no failures, errors or skips | 2.470 | `merge2-modules.{json,log}`, `merge2-module-counts.json` |
| `ACHATES_NO_REBUILD=1 bin/achates fixtures build --out build/fixtures` | exit 0; 2,043 units, zero errors/deferred parts; 89 waiting parts unchanged; 1,863 compile memo hits, zero compiles | 2.276 | `merge2-fixtures-build.{json,log}` |
| `ACHATES_NO_REBUILD=1 bin/achates fixtures golden` | exit 0; 1,956 IR, 1,956 manifests, 10,108 Lean modules equal, none missing/failing | 2.931 | `merge2-goldens.{json,log}` |

The installed CLI is the merged build installed by the required root command.
The golden command compares only: no `--update`, and no golden was changed
by this session. `git diff --exit-code HEAD -- tests/fixtures/expected`
passes after it. `git diff --exit-code main --
tests/fixtures/review/M4-T2b/README.md` also passes: the reviewer’s step (3)
still owns its paragraph and the set’s standalone run.

## Every retained golden delta

There are **15,976 tracked paths** under `tests/fixtures/expected/` on both
sides. **15,925 are byte-identical to main**. The remaining **51** (19 IR,
19 manifests, 13 Lean files) are each byte-identical to starting head
`2f7479229`, with exactly the same path set as
`docs/notes/m6-t1c-golden-paths.txt`; no path was added or removed.

Every one of the 51 is named with its main, merged and pre-merge blob hashes
and spec authority in `m6-t1c-data/merge2-golden-deltas.tsv`; aggregate audit:
`merge2-golden-inventory.json`. The semantic reading remains
`docs/notes/m6-t1c-goldens.md`: KN5’s 47 nullable bits (`docs/ir-spec.md` 6a),
the resulting canonical IR digests and KN4 (d) / ownership 5.0’s nine changed
manifest entries, and E1–E3’s emitted forms (`docs/naming.md`). Main’s merge
requires no additional golden change and no fixture/header edit.

## Handoff

**Merge step (2) is complete; the whole task remains in progress.** No gate,
R12 proof, affected deep, dry run or activation is run in this session, by
the person’s explicit step-(2) brief. The review request keeps its first
line `status: requested`, diff range `main...M6-T1c`, implemented spec
sections, prior rounds and F1–F3. No new review verdict is claimed.

Next is reviewer step (3): restore the `M6-T1c owner update` paragraph from
`23a0252b3` onto the merged M4-T2b README, and run that set alone with main’s
`expected/probes.txt` beside this branch’s `tools/own6.py`. Then lane T owns
R12, the once-only gate and round 1. Waiting fixtures and Done state stay
as they were; nothing is pushed.


The complete named inventory of all 15,976 golden paths (including every
main-identical path), with both blob hashes and each path’s reading, is
`m6-t1c-data/merge2-all-goldens.tsv.gz`. Its 51 branch rows are expanded with
spec authorities in `merge2-golden-deltas.tsv`.

After the final STATUS edit the required foreground root command passes
once more: **exit 0, 0.800 s wall**, up to date, no M6-flake3 stop
(`merge2-final-root.{json,log}`). This completes all root warm-ups required
by decision M4-S3 item 11 for this session’s commits.

Final standalone foreground `make t0` passes: **exit 0, total ok**,
W11.0/180 s, C14.5 CPU s, f1.00, judged14.5/S240 CPU s, Q4/1;
all rows ok, no M6-flake3 stop (`merge2-final-t0.{json,log}`). The ordinary
hook runs T0 again and decides the final scoped-check/handoff commit.
Role-path checks pass; the edited STATUS, note and review text pass
`git diff --check`. No budget, cap, count, probe or hook was changed.
