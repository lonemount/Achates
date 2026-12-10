# C1-N1 mutation compatibility

Builder, 2026-10-20, branch `C1-N1`, lane S2, cores 16–19. This is the untrusted compatibility step before the branch's first lane-T gate. No gate or affected deep belongs to this step.

## Merge and rule 5

The starting tree was `72c7d596`. `git merge-tree --write-tree HEAD main` exited 0, with no conflict. Merged main's `6c5698e0` as `42cb6ba1`. `git diff main -- STATUS.md` then added only the branch's existing C1-N1 readiness line: no removed line was restored by the union driver, and the header was main's. The separate status-reading commit is `e8f8b3bd`.

Before that commit the required foreground command, `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, passed. No native-trace stop occurred. Standalone `make t0` passed (wall 18.8 s, C 17.3 s, factor 2.13, judged 8.1/240 CPU s); the hook passed again (wall 10.7 s, C 13.0 s, factor 1.86, judged 7.0/240 CPU s).

## Inventory and patch meanings

The catalog contains 242 entries: 131 `replace-def`, 103 `java-patch`, six `ir-rewrite`, and two `lean-rewrite`. The foreground inventory uses `bin/achates mutate --check-planting --tier quick`, with neither `--only` nor `--one-per-path`. Its frozen snapshot is `390ca084cf1842e2957a5f4fd09f82ee43956f6b89409c51a1b386c5db2f5c5b`, before either port below. A read-only `git apply --check` of all 103 patch files found exactly two stale patches.

- `lift-const-d4-all-fields-not-fixed`: the entry's bug restricts extraction to fields requested by the lifted methods, missing sharing with another declared static final field. The port preserves every added and removed source line. It adds the new, unchanged `Refusal.unreachable` call to the Lifter hunk's context and updates the hunk's counts. It still gathers requested fields across the fixed run, delays extraction's scan until that set is known, and filters extraction's batch to that set. The branch's reachability order remains intact.
- `lift-jdk-narrow-arg-range-unchecked`: the entry's bug links a narrow JDK `fill` argument without the range proof. C1-N1 moved that proof from `candidates` to `Stage.rangeLinks`, after the complete step-3 verdict. The port changes `link.linked() && ranges.linked(...)` there to `link.linked() && (link.external() || ranges.linked(...))`. It preserves the initial link decision and the range proof on lifted callees, bypassing only external JDK calls' range proof. The source line changes, so the reviewer's old changed-line hash needs its own review; the builder does not edit the pin.

Neither port edits the catalog or the trusted sources. Both refreshed patches pass `git apply --check`.

## Review-set search

`git grep -n -E -- '--check-patches|mutation/patches' tests/fixtures/review`, followed by inspection of the drivers and the referenced helpers, identifies the four named sets (`M5-F3a`, `M5-F3b`, `M3-T18` gate portion, `M4-F4`), plus `M5-F3b-f2` and `M5-mutdeep-f2`'s `tools/deeplaunch2.sh`. The latter checks the product launches of the three deep patch checks with one entry each; the complete deep portions of the catalog review sets are not this compatibility step.

Other matches are documentation or historical helpers: `C1-S5-f1`'s step-0 README describes a manual patch plant; its active Paths5 checks merely use the path in a build-input string. `M5-T1b`'s README describes patches previously supplied for a builder to install. `M5-F3b-f2/probe/farm.py` is explicitly a helper outside its gate driver. The old `M5-mutdeep-f2/probes3.sh` is a round-3 design probe, not the current patch-review driver.

## Validation

All commands ran in the foreground, one at a time. These are compatibility checks on lane S2, not a lane-T gate or a review-set cap record. No whole catalog was rerun to refresh the two ports.

| Command | Exit | Wall s | User + system CPU s | Result |
|---|---:|---:|---:|---|
| `bin/achates mutate --check-planting --tier quick` | 2 | 4496.592 | 11262.165 | Every one of the 242 entries checked: 228 ok, 11 not applicable, 3 failures below |
| Same command, `--only lift-const-d4-all-fields-not-fixed,lift-jdk-narrow-arg-range-unchecked` | 0 | 92.036 | 205.918 | Both apply and compile, changing 3 and 1 parts respectively |
| `bash tests/fixtures/review/M5-F3a/run.sh "$PWD"` | 0 | 15.826 | 20.567 | 22 variants, no failure; 185 expected probe rows equal |
| `bash tests/fixtures/review/M5-F3b/run.sh "$PWD"` | 0 | 30.636 | 38.829 | 66 variants including control, no failure; 420 expected probe rows equal |
| `bash tests/fixtures/review/M4-F4/run.sh "$PWD"` | 0 | 8.439 | 11.978 | Patch text, own, static and emit probes all pass |
| `bash tests/fixtures/review/M5-F3b-f2/run.sh "$PWD"` | 0 | 11.905 | 30.809 | All checks pass |
| `bash tests/fixtures/review/M5-mutdeep-f2/tools/deeplaunch2.sh "$PWD" <new outside scratch>` | 0 | 630.080 | 1221.494 | 0 BAD; all three product launches and the refusal of the old launch form pass |
| `bash tests/fixtures/review/M3-T18/run.sh "$PWD"` (gate portion only) | 1 | 0.280 | 0.283 | Exactly one changed-byte pin differs; every other check and the judge's self-test pass |

The targeted planting snapshot, with the two ports, is `32759da8fc1a1073f6bd5f1d9106a8af3cd9b4cc1af52ffa4d2f3febc8eb9591`.

The full pre-port check's three failures were:

1. `lift-const-d4-all-fields-not-fixed`: stale at Lifter's old line 290, fixed by the context port above.
2. `lift-jdk-narrow-arg-range-unchecked`: stale at Lifter's old line 363, fixed by the semantic port above.
3. `lift-cf2-name-only`: the already recorded harness error, `internal-failure: assembler: spec.ArrStoreNarrow#boolStore(I)I: the JVM's check class failed for another reason than the verifier: java.lang.IllegalStateException: the reader failed during a link`. Its form is exactly the one already pinned in `tests/fixtures/review/M3-T18/expected/check-patches.tsv`. This patch applies and compiles, but its dump fails; it is left unchanged. This is another occurrence, not a new stale patch and not a claimed successful planting.

The complete output, timings and load samples are in [the data directory](c1-n1-mutation-compatibility/): `planting-before.txt`, `planting-ports.txt`, the per-set files and `deeplaunch.txt`. `review-search.txt` records the search again after the merge; `stale-before.txt` records the two strict application failures. The root and t0 logs for the separate rule-5 commit are there too. `/usr/bin/time` was absent; that attempted launcher exited 127 before running Achates. All recorded timings above use Bash's `time` keyword.

## Reviewer-owned stop

`M3-T18`'s gate portion has exactly this failure:

```text
FAIL lift-jdk-narrow-arg-range-unchecked: the changed lines differ from the reviewed ones (4c660aa552a7 vs a42b94ffa7fe): the reviewer checks it against the entry again
```

The pin belongs to `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256`, read by `M3-T18`'s `tools/patches.py`. Old hash: `a42b94ffa7fe30ba60b01c681db66bbc3ae5bbc8cf9ae953534ee9ed6a469db7`; new hash: `4c660aa552a79aa090975b4d5763ef2960f612ba7adbff8cbb64caa8c5f97563`. The constants patch retains its old changed-line hash, `07b974cba0d9695286ebc1aef17274051a6791bb03ef6a37ed83e1c28202b062`. Both patches retain their reviewed source paths and added/deleted line counts.

The builder stops here as instructed. The reviewer must read the moved narrow-argument bypass against its entry and refresh the pin. No fixture or expected file is edited, and no gate or deep is run. The four green sets and the launch helper show that this is the byte pin alone, including the expected behavior of both refreshed patches on the reviewer's probes.

## Commit validation

After the result line was added to `STATUS.md`, the required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed again, with quiet output and no native-trace stop. Standalone `make t0` then passed: wall 14.8/180 s, budget 60 s, C 15.6 s, factor 1.00, judged 15.6/240 CPU s, Q4/1. Logs: `root-final.txt` and `final-t0.txt` in the data directory. The commit also runs the unchanged hook's `make t0`; it must pass. The reviewer-owned pin stop remains in place before lane T.
