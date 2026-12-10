# M5-mutdeep-f2: two traced runs whose rows depend on state the first run leaves (architect, 2026-10-14)

The evidence for the ninth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`;
decision "M5-mutdeep-f2, step 1, two traced runs and the state the first leaves"), after the
builder's stop at J2's comparison of base T and T1 on `856e89fd` (recorded at `e7babacd`).

## The stop, read from the builder's records

`docs/notes/m5-mutdeep-f2-domain-data/j10-Y/final-base/` and `T1-stopped/`.

- Base T started with `ACHATES_CACHE` a new empty directory, and T1 at the same path, holding
  what base T had computed. Nothing was restored between them.
- The builder's reader (`docs/notes/m5-mutdeep-f2-domain-data/j10-O/CompareT.java`) compares the
  red rows of the two results as a set of (class, call, flags, refused or opened, real path):
  1,648 and 1,378, 500 removed and 230 added. One added row is the plant's, `docs/testing.md`.
- Read again here, by the shape of each store row's path (keyed names are 64 hexadecimal
  digits beneath a 2-digit shard; anything else is printed):
  - base T's 3,706 store rows: 3,232 beneath keyed names (`compile/`, `extract/`, top level),
    and 474 beneath names of the form `.tmp-<n>` (422 beneath `compile/<shard>/.tmp-<n>/`, 34
    `extract/<shard>/.tmp-<n>.part`, 18 `<shard>/.tmp-<n>.part`). The 474 are exactly the
    builder's removed writes, 448 with flags 193 and 26 with flags 577;
  - T1's 5,040 store rows: keyed names only. T1 wrote no temporary;
  - the red rows outside the store are the same paths in both: the checkout's `bin/` probes (164)
    and the Kotlin compiler's working-directory probe (2); and T1's `docs/testing.md`.
- `MemoCache.put` (`frontend/verify`, `main`'s, unchanged) writes each value to
  `Files.createTempFile(<shard>, ".tmp-", ".part")`, links the entry to it and deletes it.
  `CompileCache` (`frontend/fixture`, `main`'s, unchanged, line 73) compiles into
  `Files.createTempDirectory(<shard>, ".tmp-")` beside its entry and moves it into place. Both
  names are drawn at random in each run. The tracer does not trace `mkdir`, `link`, `rename` or
  `unlink`.
- So the difference has two causes. Base T left a store that T1 read (misses became hits), and
  the cold run drew names that no other run draws.

## The probe

`docs/notes/m5-mutdeep-f2-state/probe.py`, output `probe.out` (the scratch masked), 5.9 s, its
scratch beneath `/var/tmp`. It runs the worktree's install (`fixtures build` of a stand-in root:
`FixturesCommandTest`'s fixture and one more) under the built tracer (mutation/'s classes,
compiled as `mutation/test-reads.sh` compiles them), with `ACHATES_CACHE` one fixed path in the
scratch and `ACHATES_CACHE_BELOW` unset. Store rows are (call, flags, refused or opened, path
beneath the store). Rule F is applied to each run alone, with that run's listing of the store
after it: in a store that was empty at the run's start, the outermost component of a path that a
successful row of the run names (or lies beneath) and that the end listing does not hold is
replaced by `<temporary>`.

1. **Two cold runs, the same path, the same empty state.** Raw, they differ in exactly the rows
   beneath the temporaries: 2 removed and 2 added, all `openat` with flags 193 beneath
   `compile/<shard>/.tmp-<n>/`.
2. **The same pair under rule F:** equal (0 removed, 0 added).
3. **Cold, then warm** (the builder's pair, in small): the temporary writes removed; 6 reads and
   4 listings of the keyed entries added.
4. **What rule F projects:** exactly the `.tmp-<n>` components (a check against `MemoCache`'s and `CompileCache`'s
   names, not the rule). No name that is only refused is projected; no keyed name is.
5. **A plant run from the same empty state** (after the build, a refused read of
   `<store>/plant-T3`, a name never made, and a read of one keyed entry the run made and the base
   run never opened read-only): under rule F, nothing removed and exactly those two rows added.
   Raw, the same pair also shows the temporaries (2 removed, 2 more added).
6. **Two runs from the same seeded copy** (the first cold run's end state copied into place):
   equal, raw; neither draws a temporary.
7. **A literal holding the kernel's numbers** (`/proc/<pid>/fd/<n>` for an open of
   `/proc/self/ns/net`): two runs differ in it. The process's own printout of its pid and of the
   descriptor the open returned names its row exactly, and it is the only row beneath `/proc`.

## Read with the builder's records

- From an empty start, every store read in a run reads only bytes that the same run wrote. So
  no store row of a run depends on any earlier run: what the store holds at a read depends only
  on what the run did before it. Base T and each plant then differ in the store only by the
  plant itself and by the names each run draws.
- On base T's record, the store's drawn names are the 474 rows above and nothing else. Its other
  red rows name fixed paths. So under the ninth note's Z1 and Z2, base T and T1 differ by the
  plant's row alone, unless the run does something else that the record has not shown. That is
  the builder's comparison to make, and any other difference is a stop.
- The builder's base T cannot be reused for the pair. Its store's end listing was never
  recorded, and the container's `/var/tmp` no longer holds it. The tree has also moved since
  `856e89fd` (J2: base T on the same tree as the plant).

## The sweep's list

Every comparison the section makes between two runs, or between a run and a record or an
expectation written before it, with its lines in `plan/M5-tasks.md` at `e7babacd` (one
read-only pass over lines 2337 to 4974 and the section's lines in "Commands"). The ninth note
gives each one's disposition.

| comparison | lines | runs compared | state or drawn value | disposition |
|---|---|---|---|---|
| J2: base T and each plant | 3639-3647; 3803-3816; 4230; 4870 | base T, T1 to T8, V2, O1, Y, W1, D1 | T's store; `.tmp-<n>`; plants' pids, descriptors, T's scratch, `git`'s repository | member: Z1 to Z4 |
| the first note's T3 | 3804-3809 | base T, T3 | `/cache/achates`, shared | member: Z1's path |
| N0's planted runs, I5's step 3 | 3552-3558; 3771-3795; 3865-3880 | the baseline, the planted run, on one tree | the worktree's build cache | member: Z5 |
| K0's listings | 3222-3224; 4034 | date 1 and date 2; `T_A` and `T_B` | the copy, `HOME`, `TMPDIR` | member: Z6 |
| J1's modes | 3626; 3630 | alone, under an owner | numbers in paths; each mode's scratch | member, a reading: Z3 |
| R2 and W | 3662; 3713-3721; 4011-4021 | each execution | the private store, the working directory | checked: closed by construction |
| T's Gradle run | 3524 | every T run | other tasks' up-to-date state | checked: worker 0, not judged |
| item 14, the self-test alone and under T | 3634; 3219 | alone, under T | the install, the given store | checked: verdicts by kind; S2; the second note |
| cases alone and under T (X, U, H, Y, V1, O2) | 4415-4418; 4551-4558; 4849 | alone, under T | numbers, scratch, timing | checked: each run against its own expected rows |
| MC2 (a) and (b) | 2487-2491 | stand-in, control | S2 read or computed | checked: no time and no mark compared |
| MC1, C3, quick lines, deep line | 2478; 3165; 3244; 3346; 3156 | the pass, earlier tiers | S2 | checked: read on purpose, named |
| `mutate` at two jobs and at one | 3163-3164 | mj2, mj1 | S2 | checked: empty memo; new mutant stores; no time compared |
| K (a), K (c) | 2867-2871; 3213-3214 | A's install, B's | Gradle state | checked: entries by bytes; instructions |
| K (d), K1 to K5d | 3233-3242 | A and B, A and A | stores; trees reused | checked: stores named; K4's A-against-A rule |
| the route comparison | 3224; 3258; 4149-4157 | real runs, K0 | the gate's memo | checked: one direction; a stop, never a pass |
| N0's steps 2 and 4 | 3776-3782 | the baseline, the restored run | Gradle state | checked: read on purpose |
| MC3, S6's passwd home, C5 | 2941; 2470; 3354-3356 | before, after | one state | checked: not this class |
| C10, K0's F | 3381; 3229 | | | checked: named by their own sentences |
