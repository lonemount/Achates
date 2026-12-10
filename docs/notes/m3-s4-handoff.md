# M3-S4: the evidence of the hand-off (architect, 2026-10-05)

What decision "M3-S4" rests on. Everything ran in the agent container on branch `M3-S4` (`main` at `d0be560e`, `Merge M3-T15b`). The generator run's directory, `wt/M3-genrun/build/`, was only read: no file there was written, and its process is not visible from this container.

## 1. The generator step at 09:14 and 09:26 UTC

The step is `bin/achates diff --method all --profile quick --no-fixtures --generated 9999 --gen-seed 20261005 --gen-chunk 25`, session `M3-genrun`, on `eae57c87`.

- `build/deep-logs/m3-genrun.log` holds two lines: `gen seed 20261005` and `start 2026-10-05T06:48:51Z HEAD eae57c87`. The step prints its summary at its end, so there is no result yet.
- `build/gen/s20261005-n9999/lean/` has 400 packages per compiler. Every package's `Funs.lean` was already written. Under `javac`, 268 packages have `.lake/build/bin`. Under `ecj` and `kotlinc`, none has `.lake` yet, so the build runs the compilers one after the other.
- When the binaries were built (the newest file of `.lake/build/bin`):

  | package | built |
  |---|---|
  | `javac/c0000` | 07:23:06 |
  | `javac/c0050` | 07:45:18 |
  | `javac/c0100` | 08:08:20 |
  | `javac/c0150` | 08:28:06 |
  | `javac/c0200` | 08:48:17 |
  | `javac/c0250` | 09:08:00 |
  | `javac/c0265` | 09:13:24 |

  That is 2.4 packages a minute, steady from the first build to 09:14. At 09:26 UTC, 320 javac packages were built: 52 in 12 minutes, 4.3 a minute, so the rate follows the host's load. At 2.4 to 4.3 a minute, the other 880 packages take about 3.4 to 6.1 h, so the end falls between about 12:50 and 15:30 UTC. This is a projection from two rates, not a measurement. The `ecj` and `kotlinc` packages may build at another rate, since their `Funs.lean` sizes differ (section 2).

Command:
```
cd wt/M3-genrun/build/gen/s20261005-n9999
for c in javac ecj kotlinc; do ls -d lean/$c/c*/.lake/build/bin 2>/dev/null | wc -l; done
stat -c %Y lean/javac/c0265/.lake/build/bin/*
```

## 2. One build per distinct `Funs.lean`: what the run's own files say

I compared the 1,200 `Funs.lean` files of the run, chunk by chunk, across the three compilers:

| | result |
|---|---|
| `Funs.lean` byte-identical, javac/ecj, javac/kotlinc, ecj/kotlinc | 0, 0, 0 of 400 chunks |
| the same with every `--` comment removed (each method's header comment names its compiler, and each statement carries `-- line n`) | 0 of 400 (javac/ecj) |
| top-level blocks (`def` or `mutual`) of javac's file that appear verbatim, comments removed, in ecj's file of the same chunk | 128,025 of 237,092 (54 %), 25 % of the bytes |
| total size, javac / ecj / kotlinc | 253.5 / 237.6 / 273.4 MB, so 25.4 / 23.8 / 27.3 KB a program |

So sharing a build between compilers gains nothing at the unit of a chunk, as the step is built today. About a quarter of the bytes are definitions that javac and ecj write alike. Only a finer unit can reach them: a module per program or per definition, built once by content. That is the emitter's package layout, a trusted change, and decision "M2-S3" item 3 already names the same need ("one Lake workspace needs distinct module names"). The shared blocks are the small ones (54 % of the blocks, 25 % of the bytes). At about 45 CPU s per MB (`docs/notes/gen-step-heap.md`), the ceiling is about a quarter of the `ecj` build. The `ecj` files are 31 % of the bytes, so that is under a tenth of the step's builds (0.25 × 0.31 ≈ 8 %), before the cost of the finer layout. I did not compare blocks of `kotlinc` with the others.

Script (Python 3, run in `wt/M3-genrun/build/gen/s20261005-n9999/lean`):
```
import re
strip = lambda t: re.sub(r"\s*--[^\n]*", "", t)
blocks = lambda t: re.split(r"\n(?=def |mutual|theorem |instance )", t)
# for each chunk c0000..c0399: compare strip(javac/<c>/Funs.lean) with strip(ecj/<c>/Funs.lean);
# count the blocks of the first that are in set(blocks(second)), and their bytes
```

## 3. What changed on `main` since the run's base

`git diff --name-only eae57c87 d0be560e`. The merges are M3-T18, M3-T15a, M3-capjvm and M3-T15b:
- **No file under `frontend/{ir,lift,structure,own,emit,kotlin}` or `lean/`.** No trusted path changed.
- `frontend/conformance/.../BatchProcess.java` and `Harness.java` (M3-capjvm): `NO_ADDRESS_SPACE_LIMIT`, which only `Harness` passes, and only for the ground-truth JVM of conformance. The differential's model processes are started by `achates.diff.Sides` through the default `BatchProcess.run`, which still passes `ADDRESS_SPACE_KIB`, and `capped` builds the same command as before for a positive limit. So the step's processes run as they did on `eae57c87`.
- `frontend/cli/.../FixturesCommand.java` and its test (M3-T18): the fixtures command, which the step does not call (`--no-fixtures`).
- `mutation/`, `tests/fixtures/review/M3-T18/`, `tests/fixtures/CATALOG.md`, `docs/`, `STATUS.md`: not read by `achates diff`.

## 4. The `assumes` words of the 992 manifest goldens

Every `assumes` entry of `tests/fixtures/expected/manifest/**` (992 documents), with the parameter removed:

| word | entries |
|---|---|
| `clinit_ok` | 6,916 |
| `no_oom` | 6,916 |
| `no_stack_overflow` | 6,916 |
| `nonnull(p)` | 1,953 |
| `unshared(p)` | 1,953 |
| `in_range(p)` | 943 |
| `disjoint(p, q)` | 272 |

All seven are words of `docs/promise/assumptions.md` section 2. M3-T4b's round-2 review found the same on the 3,587 entries it derived again ("no new `assumes` word"). The generated programs' manifests come from the same checker. `assumptions.md` lacks no word that the checker needed.

## 5. The merge gates since M3-S2 (the reducer rule of decision "M3-plan" item 4)

The method is that of `docs/notes/m3-s2-checkpoint.md` section 3. When `ops/merge` merged `main` into the branch, the time from that commit to `Merge <task>` is the gate's wall time plus a few seconds. When the branch already held `main`, the time from the branch's last commit is an upper bound.

| merge into `main` (UTC) | gate wall time | how read |
|---|---|---|
| M3-T16b, 10-04 12:19 | ≈ 507 s | `86d75d6` (main merged) |
| M3-T6, 10-04 12:51 | ≈ 566 s | `7d80c6d` (main merged) |
| M3-T4b (with M3-T1c), 10-05 03:54 | ≤ 240 s | branch tip |
| M3-T8, 05:08 | ≤ 167 s | branch tip |
| M3-genunit, 06:47 | ≤ 216 s | branch tip |
| M3-T18, 07:14 | ≤ 160 s | branch tip |
| M3-T15a, 08:27 | ≤ 193 s | branch tip |
| M3-capjvm, 09:02 | ≤ 225 s | branch tip |
| M3-T15b, 09:12 | ≤ 232 s | branch tip |

Two gates were over 450 s, and their load is on record nowhere (`ops/gate` logs none). The seven since M3-T4b were under 250 s, because the memo held the heavy steps.
