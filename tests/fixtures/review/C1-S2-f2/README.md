# Review set C1-S2-f2: the keys proof's reading of the reports

Reviewer checks for C1-S2-f2 (`scripts/gate.sh`, builder, untrusted; decision "C1-S2-f2"; `docs/notes/c1-s2-f2.md`, section 6,
K1 to K6). The verdict is `docs/reviews/C1-S2-f2.md`.

**The property.** The keys proof fails whenever a result that a selection run kept differs from the fresh run's in any column but
the two wall times; every row of a report it reads is read, by `method (unit)` or by operation, or the report is refused, naming it;
on the reports that M3's reading read right (conformance's throughout, the differential's before 804a84dc) it is not looser than
M3's; and the gate step that checks the reading (K6) runs again whenever anything it runs changes.

**Run.** `tests/fixtures/review/C1-S2-f2/run.sh [<repo root>] [--power]`. No CLI runs: the checks read captured texts. About 10 CPU s
(round 2's sweeps; 122 checks); `--power` about 270 more (25 plants, each a whole run of the checks). Not a timed set (no wall-clock
limit).

| file | what it is |
|---|---|
| `run.sh` | runs `tools/attacks.sh`; with `--power` also `tools/plants.sh` and `tools/at804.sh` |
| `reads` | what the set reads: `scripts/gate.sh` and the five scripts it sources |
| `captured/{base,sel,fresh}.diff.txt` | stdout of `bin/achates diff --method all --profile smoke --generated 0 --jobs 2 tests/fixtures/java/spec/Arith.java` (main `78ed871e`'s CLI, 2026-10-12): into an empty store, again over it (every row `(memoized)`), into a second empty store. Stderr was empty |
| `captured/{base,sel,fresh}.conf.txt` | the same three runs of `bin/achates conformance --ops iadd,isub,lxor --profile smoke` |
| `tools/render.sh` | renders, from the captured texts, the forms of 804a84dc^ (`frontend/diff` `Report.print`, `ConformanceCommand.report`: no `not run`, no `stop fail`, no second totals line) and today's per-unit table (401 methods) |
| `tools/m3-reading.sh` | M3's `keys_rows`, `keys_stale`, `keys_changed`, verbatim from main `78ed871e`, renamed `*_m3`; `keys_build_m3`, M3's build comparison (the lines of `keys_plant`, its expectations left out) |
| `tools/attacks.sh` | the checks, groups 1 to 8 below |
| `tools/plants.sh` | `--power`: 25 weakened readings or keys in copies of `scripts/` (16 of round 1, 9 of round 2); each must fail a check that the branch passes |
| `tools/at804.sh` | `--power`: the branch's `keys_rows` with only its two column lists and its count of numbers set to the columns before 804a84dc: it reads that form, K6's comparisons pass on it, and it refuses 804a84dc's form at the header |

**Checks** (`tools/attacks.sh`).
1. Today's reports read: eight differential rows named `<method> (<unit>)`, the result six columns without the wall times, sel
   all kept, base and fresh none; kept equals fresh in both reports. Power: M3's reading of the same pair names rows by the times.
2. Refusals, each with a message naming the report: a column inserted (three places, two kinds), moved, renamed, removed (the
   804a84dc^ form); a conformance name with a blank; a differential name with blanks read whole and compared (two checks); a row
   the totals line does not count (inside the table); **F1**: a row of the table's own form before the header or after the totals
   line (five reports), and the pair on which M3's reading refuses and the new one passes; the per-unit table; a `(memoized)` row in
   a fresh run (the proof, and `keys_expect all`); 13 differential and 9 conformance stderr or stray lines inside the table; 13 build
   lines of another verb or form; the frame (header or totals twice, missing, out of order, empty report, the "compared nothing"
   run); an unknown status, capitals, a negative count, a name twice (two kinds), kept rows unlike `M memoized`, text after the
   marker, a second marker.
3. What is compared: each of status, rows, mismatch, timeouts, not run, stop fail in a kept row (both kinds) is caught; the two
   wall times alone are not; names both ways (kept absent from fresh, fresh absent from sel, run absent from fresh); `keys_changed`
   counts and checks names both ways; `keys_affected` (kept rows, a kept and a run row, no row, a name with a blank); the build
   (hit then failed, hit then built, a package absent).
4. Not looser than M3's on conformance: 80 alterations of today's sel/fresh pair (every column of every row on either side,
   rows dropped, run, doubled, rows outside the table, text after the columns, an error status); a violation is one where M3's
   proof fails and the new one passes. **F1** gave 15 in round 1 (all rows outside the table), 0 since the repair. On the
   804a84dc^ differential form the new reading refuses all three reports.
5. **F2**: the K6 step's `BG_TREE` (the line before its `q_add` in `tier_gate`), evaluated on copies of `scripts/` with the install
   key held fixed, must move when any function that `keys_reading` runs (transitively, among the scripts' functions, in a clean
   shell) changes by one no-op command at its last definition in `gate.sh`; the plant must reach the definition bash runs. The rule
   is the property's, not the key's: a function the step runs that is defined outside the text the key holds, or defined twice, fails.
6. **F1, round 2: the whole stdout.** 42 probe lines (every stdout and stderr form of both printers, the per-unit table, the forms
   before 804a84dc, conformance's other modes, near forms of the title and of the second totals line, a build line), each put at
   every place of sel and fresh of both kinds (1,764 reports): every one refused, and outside the table the message quotes the line.
   The same probes at every place of a build report of the proof's eight packages (378). One line removed: only the title or the
   second totals line may go (the rows read are then the same). The title and the second totals line moved (8). M3 read stdout and
   stderr together: no stderr form of the printers is a row to M3's reading (16 forms).
7. **Not looser than M3's, round 2: the differential and the build.** `oldform` prints a report of today's form as `Report.print`
   printed it before 804a84dc (it equals `render.sh`'s forms on the captured texts); 90 alterations of today's pair (every column of
   three rows on either side, rows dropped, run, doubled, rows outside the table, text after the name, an error), M3's reading on the
   old form against the new reading on today's: none where M3 fails and the new passes (M3 fails 54). The build: 36 alterations of a
   pair of eight packages (verbs, rows dropped or doubled, blanks, tabs, carriage returns, text after, another directory, stray lines),
   `keys_build_m3` against the branch's reading: none (M3 fails 25).
8. **F2, round 2: a function added later.** `reading_note`, defined in the proof's block and run first by `keys_reading`: adding the
   call moves the key, group 5's closure finds it, and a change to it moves the key.

**Findings filed** (details in the verdict): round 1, F1 (checks marked F1 in groups 2 and 4) and F2 (group 5). Round 2: none; groups
6 to 8 and plants 17 to 25 hold the repair.

**Plants of round 2** (`tools/plants.sh`, 17 to 25): round 1's open reader (`if (!table) next`); round 1's stand-in (refuse row forms
only outside the table: 392 near forms read); a title anywhere; a second totals line anywhere; a build `failed` read as a pass; the
status not compared; a helper outside the proof's block run by `keys_reading`; `keys_count` defined again after the block; the
block's first line renamed (the key then holds no function).

**Notes.** A conformance row indented by blanks is read (M3 ignored it, so M3's proof failed for a missing row): that is a right
reading, not a looser comparison, and it is not among group 4's variants. The checks hold a refusal by `keys_rows` as "caught" where
an alteration could also break a stricter totals check (group 3's columns), so a later reading that checks the totals' sums still
passes them.
