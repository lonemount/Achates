# C1-S5-f1 — reviewer's set (step 2, 2026-10-18) and the step 0 probes

`run.sh` is the gate's set for the task's step 2 (the diff `main...C1-S5-f1`: the before-any-run closing line by table S, the harness error's
detail, the manifest as an oracle, K (b) at a base that already holds R2, the descriptor race). `step0/` holds the step 0 probes of item 9's
form (no `run.sh` of its own; its README says what each is). The verdicts are in `docs/reviews/C1-S5-f1.md`. Nothing here carries the
`// achates-fixture` marker.

**The property** (`run.sh`'s header has it whole). Under `--mutation-rows`, `diff` and `evidence` close a run that stops before any run with one
unit record per failed part, counted by the part's code and recorded type alone; a part with an `IOException` in its cause chain ends the
command with no closing line; without the flag every byte is today's; the runner moves no status but a `survived` one and a harness error's
detail names only units the run recorded; K (b) keeps today's rule on an R0 base, accepts an R2 base only with B byte-equal and stops on any
other base; no probe of the four predicts a number and every check of Ξ1 stays.

| File | What |
|---|---|
| `run.sh [--deep] [<root>]` | the four checks below; `--deep` adds the measurements and the slower plants (not under the cap) |
| `tools/Parts5.java` | package `achates.cli`, against the install's jars: the classifier on codes, types and frames (46 statuses, 15 unit names); `MutationRows.parts` (records in order, escaped: each part's unit record and, right after a `fail` unit, its one `mutation-check` record `golden`, nothing else; the closing's counts on stdout alone); real runs on a scratch root: not-built parts with and without the flag, a helper class file made unreadable (an `IOException` in the cause chain: "pipeline aborted", no closing line, no record, the same bytes without the flag; skipped as root), and in a JVM started with `-Duser.home=…` (refused by the lifter's guard, L38.4) a real `ir-extract-failed` before any run closing `fail` with its `part\|0\|` record and then that unit's check record, the flag's only records; without the flag the same bytes less those two. Writes each real run for Judge5 |
| `tools/Judge5.java` | compiled with `mutation/RunCatalog.java`: the runner's readings of the real runs and of constructed records (F1 by each code and F2 by each trusted component caught by `error` with the part's line; F3 and seven F4 forms harness errors; a mixed run naming exactly the recorded error units, the first whole, evidence's judged record only for a method unit that has one; no unit from another suite, from stdout, from a 4- or 6-field line, or invented; changed 0; a fail closing with an error count no judgement; no closing a harness error as before; ir- and lean-rewrite refusals FAILED planting checks), and item 9 on planted trees, B0 to B32 (CRLF and trailing-newline bytes both ways, one dump only, goldens missing or a directory, the control unequal by a byte, goldens in the dumps, a command root and a scratch root, a generated chunk with and without planted goldens, prefix stems, two compilers, the count and name order, a Lean module, a loose manifest, an `.error` file, every other status and kind, the memo round trip, the JSON and Markdown) |
| `tools/Paths5.java`, `tools/base/ChangedPaths.java`, `tools/base/build.gradle.kts` | item 10: the branch's `ChangedPaths` beside main's (pinned 2026-10-18) and the merge base `defaa593`'s CLI build file: 360 outcomes on R0-once bases equal main's; the R2 base with B byte-equal (0 differences; outside paths named); 15 forms of a byte of difference in B (`not the declared change`, or the unlisted stop); R2 twice, neither anchor, R0 twice, R2 beside R0 twice (stops naming both anchors, "to the architect"); R0 once beside R2 once keeps today's rule; the literals are not substrings of each other; no property or variable read; no helper restates an anchor |
| `tools/Psi5.java`, `tools/plant5.py`, `tools/old/{descriptorRace,heldDescriptor}.txt` | item 11: the probe under the tracer as `MutationNativeTraceTest` launches it, judged by the test's rules (row i against open i, the taker's number moved, one held row with its call, flags, path, real path, type, whole record, nested delegation); plants spliced into private copies: main's methods (pinned) with a forced taker give exactly `race open got N+1, expected N`; the fix's observer acting on the located number plus one is red; a changed count (199) is red; under `--deep`: main's hit rate, the fix's again, the observer acting only after the return (count 0, every check passes), movers, a racing opener, a lower descriptor closed in the window, one more taker in both forms, main's held form with a taker (no completion), the plus plant in the dup2 modes (count 0, passes; red since M6-G7, below) |
| `records/run.txt`, `records/run-deep.txt` | the set's output on the branch at `e99248ba`, gate form (16.7 CPU s alone, 9.9 s wall) and `--deep` |
| `records/hit-rate.txt` | the exceptional-row counts, main's methods against the fix and the plants (O1 of the verdict); M6-G7's section at the end |
| `records/m6-g7-port.txt` | the port to M6-G7's observer: the gate's red before it, the plus plant's stops per mode, both forms' output after it |
| `step0/` | the step 0 probes and records of item 9's form (rounds 1 and 2); see `step0/README.md` |

Cost in the gate: about 17 CPU s alone (five `javac` runs: the CLI driver, RunCatalog with Judge5, ChangedPaths twice and Paths5, the probe's
units once and four probe variants; eleven probe runs of about 0.8 CPU s). The probe runs have a completion limit of 300 s (60 s for a red
plant), two orders above their run; the set judges no time.

**Since M6-flake3-f1's review (2026-10-20).** M6-flake3-f1 moved the held form's go read out of `heldDescriptor` into a helper,
`heldGo`, which `heldDescriptor` calls once; with `old-held` the pinned method brings the inline read back, so the whole-source edit of
`taker-held` matched twice and the old-taker variant did not build (the builder's lane-T gate on `e2dc1679`). `taker-held` now edits
`heldDescriptor` alone: exactly one go wait there (the inline read of main's methods, or the fix's `heldGo(deadline,input);`), the
taker opened right before it, as before. Verdict assertions and every other plant unchanged. Alone on the branch at `2afbd5ff`: all
ok (19.5 s wall, 27.8 CPU s at load 10), `--deep` all ok (52.1 s, 48.1 CPU s); on a root of `main`'s files: all ok (16.7 s, 23.7 CPU s).

**Since M6-G7 (reviewer, 2026-10-21).** M6-G7's free observer opens `/proc/self/fd` right after the warmed `/dev/null` and keeps it
to the end, and reads it with one `getdents64` per spin; the 64 prepared names went. The builder's lane-T gate on `7e31b20ce` was red
here: `plus-free`'s act on the located number plus one now hits that table descriptor (open 0 at 7, the table at 8), so in gone mode
the next spin's rewind stops with `race table rewind: errno 9` instead of the act's own `race action: errno 9`. The port keeps every
planted fault and every required rejection; it moves only the edits' anchors and the plus plant's expected stop to the new layout:
- `after-free`, `lower-free`, `racer-free` and `order-free` named the 64-name scan or the old cleanup line; they edit the new loop
  (before its `raceTable` read) and the `observer.join();` line, each within `descriptorRace`, exactly once there.
- `plus-free`'s edit is unchanged. Its red, gate form (gone): `race table rewind: errno 9`, or `race getdents64: errno 20` if the next
  open took the closed number before the rewind. Under `--deep`, the dup2 modes, which passed unseen while the number above was free,
  are now red too: file `race getdents64: errno 20` (the table is the other file), pipe `race table rewind: errno 29` (ESPIPE).
  Each grep is anchored at the line's end (no `errno 9x`).
Alone on the branch with the port: all ok (18.6 s wall, 30.8 CPU s at load 1.5), `--deep` all ok (58.2 s, 62.6 CPU s at load 4.4);
`records/m6-g7-port.txt`. The fix's changed count is 0 in every mode under this set's launch (`records/hit-rate.txt`, its end).

**Since C2-T1t (reviewer, 2026-11-19).** Two repairs, both in `run.sh` and `tools/Parts5.java`.
- **No hidden failure.** Checks 1 to 3 ran each driver as `java ... | grep -v '^ok ' || rc=1`. With no `pipefail` that status is grep's,
  0 whenever a line that is not `ok ` is printed, and every driver prints its closing line: a driver's exit 1 never reached the set's
  exit. On `main` from `e96c7de39` (`Merge C2-T2a`) `Parts5` printed six `FAIL` lines and exited 1 twice while the set printed `all ok`
  and the gate's row read `ok`. `run.sh`'s `drive` now reads the driver's own exit from the pipe's first place (grep's status stays a
  failure, as it was). Under `--deep`, six `if variant ...; then ...; fi` skipped a plant that did not build without a word; each has
  the `else fail` arm of the gate part now. Witnesses: this `run.sh` with the `Parts5.java` of before: exit 1, the six lines and
  `FAIL Parts5 plain: the driver exits 1`, `FAIL Parts5 guard: the driver exits 1`; a plant name `plant5.py` does not know under
  `--deep`: `FAIL the lower plant does not build`, exit 1.
- **The six lines: the set's expectation was stale, not the CLI wrong.** C2-T2a (`245e22d81`, on `main` at `e96c7de39`; the set alone
  on the tree of `6e17a9c1a`, `Merge C2-T1c`, the merge before it: no `FAIL` line, both `Parts5` runs `all ok`) added, under
  `--mutation-rows` only, one record `mutation-check<TAB>suite<TAB>unit<TAB>golden` after a `fail` part's unit record
  (`docs/mutation.md`: "Failing suites also emit a `mutation-check` record ... This is report metadata only and does not change a suite
  result, detection, verdict or exit"; `plan/C2-tasks.md`, C2-T2a, (e); `frontend/cli`'s `PartFailuresTest` pins the form). `Parts5`
  counted the unit records as the stream's only lines (`parts 1` to `parts 4`) and took the flag's run less its `mutation-unit` lines
  for the run without the flag (the guard's two). It now expects the stream whole: each unit record in order, after a `fail` unit its
  one check record with the same escaped unit and `golden`, no check record after an `error` unit, none in the `IOException` run, no
  other line; in the guard's run the flag's records are exactly those two, last, and the run without the flag is the same bytes less
  them and holds no `mutation-` line. Nothing is skipped and no comparison is wider: on the tree of `6e17a9c1a`, which writes no check
  record, the repaired set is red in six checks.
