# M12-T7c review set: the validation check's wiring

Round 1 (`docs/reviews/M12-T7c.md`). **The property:** the script and the routes add no verdict. `scripts/tv-check.sh`
starts the validation program by the command line of the program's review request, hands it paths only, prints on stdout
nothing but the program's lines and exits with its status; `make proofs` (`scripts/proofs.sh`, step 6), the worker of
`scripts/tv-build.sh` and a user's line run it, and each stops on its refusal; the words audit compares the words of each
accepted entry with `Sem.expectedWords`; a `Sem.tv` statement outside a model's `Tv` module is refused.

`run.sh [--deep] [<repo root>]`; `CASES="phase plants worker proofs" run.sh --deep` runs some groups of the deep part. The set
fails on any `FAIL` line. No timed assertion, no `reads` file (the gate runs the set on every change).

Every package is real: `bin/achates lean` writes it, `scripts/lake.sh` builds it, the program is the checkout's. A plant
package is what a wrong emitter would write: `tools/emitter.sh` stands in for `bin/achates`, runs the real command and then
`tools/plants.py edit` on the package (`TVC_PLANT`), so the worker and `make proofs` meet the plant by their own steps and
nothing of a route is replaced. `inputs/plant.ir.json` is one method, `rv.Plant#value(I)I`, which returns 0.
The repairs of round 1 are one patch of `scripts/` in the review file (checked: the gate's part passes on a copy of the
checkout with it applied, and the scripts' self-tests with it). Round 2 (approved, `6d9ee19cd`): the repairs are in, every case
of both parts passes, and the last column of the gate part's table is what round 1 saw (`phase`, now in the deep part: F2). None of these files is a judged fixture.

## M12-T7g: the script's stderr is the build's

Since M12-T7g `scripts/tv-check.sh` builds the check (`AchatesProof` and `AchatesProof.TvCheck.Main`, through
`scripts/lake.sh`) before each start and sends that build's output to its stderr; stdout and, after a build that succeeds,
the exit status stay the program's. Two comparisons of this set were filed as "nothing on stderr": `honest`, and
`passed_through` (the gate's `swap` and the deep part's plants). Each now wants **the script's stderr to be that build's
output and nothing else**: the driver first runs the build by the script's own command line (so the checkout's build is
current), runs it once more for the reference (`build.ref` in the evidence directory: what the build prints when it has
nothing to do, 90,332 bytes and the same bytes on three runs here), and `build_only` compares a start's stderr with the
reference line for line, Lake's job counter taken out and the lines sorted. A line of the program, of the script or of
anything else on stderr fails the case, as a byte on stderr did before. The program's own stderr is not read there: the
script sends it to its stdout (`2>&1`, as before), and `same_lines` compares the script's stdout with the direct start's
stdout and stderr, as before. No case is dropped and no other comparison changed. A build that fails is not this set's:
`tests/fixtures/review/M12-T7g` has it.

## The gate's part (six cases, 43 to 45 CPU seconds on branch `M12-T9`; seven and about 35 before it)

**M12-T9, the library replay's stand-in.** On branch `M12-T9` the worker of `scripts/tv-build.sh` replays the library once for a
run (`--replay-modules AchatesProof`), and each of this set's worker runs paid it: the gate of 2026-11-12 measured the set at
517.9 CPU seconds against its 60-second cap, about 150 of them in each of the three worker runs of this part. No case here
tests that replay (`make proofs`, step 5a, and `tests/fixtures/review/M12-T9` do), so in every worker run of both parts
`tools/lake.sh` stands on the worker's `TV_LAKE` seam: it answers that one call, matched by its whole argument list, with a line
of the form of the replay's ok line (all counts 0), as the stand-in of `scripts/tv-build.sh --self-test` does, and passes every
other call to the real `scripts/lake.sh` unchanged. The driver counts the calls the stand-in answered: any number but one for a
run is a `FAIL`. Nothing else is stubbed, no case was dropped, no comparison changed (step 2, below, moved one case to the deep part). `row` now reads the summary's row
as the line under the summary's header and not as line 3 of the worker's stdout (the worker prints the replay's line first).

**Measured, 2026-11-12, lane L (cores 8 to 11), load 4.6 to 6, alone, bash's `time`, user + sys:** `run.sh .` seven `PASS`,
**64.2 CPU seconds** (44.7 + 19.5; 50.0 s wall); a second run with a mark after each case, 62.2; a third on the final files, 64.5 (44.6 + 19.9). **This is not under the
60-second cap**, and what is left is the cases' own work, none of it the library replay: the two packages formed 7.9;
`honest` 5.4; `swap` 10.6 (two calls of the program); `relative` 5.5; `usage` and `records` 0.0; `seam` 11.1; `phase` 19.9
(its two worker runs, 10.0 and 9.9); start 1.8. One call of the validation program on the one-method package costs 5.6 CPU
seconds here (3.5 + 2.1; its start alone, a usage error, 0.56), and the part made five.

**M12-T9 step 2, the cap's rule applied.** `scripts/gate.sh`, the comment above `REVIEW_CPU_CAP_MS` (decision "M2-S2" item 6):
"A set that needs more keeps the rest behind `run.sh --deep` (`make deep`, not under the cap)." One case moved, the fewest
that leave the part at about 50 CPU seconds or less: **`phase`** (19.9 of the 62 to 64) is now the `phase` group of the deep
part, its commands and comparisons unchanged (`run.sh --deep`, or `CASES=phase run.sh --deep`). No case dropped, no
comparison loosened, no cap changed, the stand-in as it was. Other steps of the gate that check `phase`'s property:
`tests/fixtures/review/M12-T6a`, P7 (the worker with the real listing and the real `scripts/audit-axioms.sh` stops a real
package at the phase whose name holds `axiom audit`), and the gate's self-check `scripts/audit-axioms.sh --self-test` (the
audit lists `bv_decide`'s certificate axioms apart, by name and by type: what the phase admits). What only this case checks,
now in `make deep`: that the name's words say the certificates, against a real package that holds one. The other single
moves: `seam` (11.1; `scripts/tv-build.sh --self-test` checks the same stop, with a stand-in for the program) leaves 51 to
53, not enough; `swap` with its package (14.5) leaves 48 to 50, no room for the gate's factor; anything else is two cases.

**Measured after the move, 2026-11-12, lane L, load 5.2 to 5.9, alone, bash's `time`, user + sys:** `run.sh .` exit 0, six
`PASS`, **45.3 CPU seconds** (29.4 + 15.9; 35.4 s wall); again on the final files, **42.9** (29.1 + 13.8; 34.4 s wall). By the
marks above: the two packages formed 7.9; `honest` 5.4; `swap` 10.6; `relative` 5.5; `seam` 11.1; `usage` and `records` 0.0;
start 1.8.

| case | what | expected | round 1 |
|---|---|---|---|
| `honest` | the script on the package as written, from another directory, absolute paths | exit 0, the summary, on stderr the build's output and nothing else (M12-T7g; nothing at all before it) | passes |
| `swap` | P1 of round 1 (the function swapped), through the script and by the request's line | exit 1, `statement.term` on stdout, the same lines and status as the program's | passes |
| `relative` | the user's line from the checkout's root, paths relative to it | the honest package accepted (or the script itself refusing relative paths, exit 2) | **F1** |
| `usage` | six malformed calls | exit 2, nothing on stdout | passes |
| `seam` | the worker, a wrong emitter's P1, `TV_CHECK_PROOF` (the decision's seam) a stand-in that passes | still stops at `validation check` | **F3** |
| `records` | a listing with six-field `entry` and `tv` records, to both readers | unreadable (exit 2); the current records read (exit 0) | **F3** |

## The deep part (about 35 minutes on branch `M12-T9`; about 8 before it)

Measured 2026-11-12 after step 2's move, lane L, load 5.5 falling to 0.9, alone, bash's `time`: `run.sh --deep .` exit 0,
36 `PASS`, no `FAIL`, nothing on stderr (the six of the gate's part, `phase`, nine of `plants`, sixteen of `worker`, four of
`proofs`: the 36 of before the move), 2,007.8 s wall, 2,090 CPU seconds (1,951.8 + 138.4). Before the move the same 36 took
2,122.9 s wall and 2,219 CPU seconds; the gate's part, `phase`, `plants` and `worker` take about 5 minutes together (every
worker run with the stand-in above); `proofs` takes about 30 minutes: it runs the real
`make proofs` three times on a scratch checkout with no memo, each with the real replay of step 5a (the suite and the
library), which has no seam and is part of what the case tests.

| group | cases | expected |
|---|---|---|
| `phase` (the gate part's until M12-T9 step 2; round 1: **F2**) | the name of the worker's phase that runs `scripts/audit-axioms.sh`, and a real package whose `Tv` holds a definition on a `bv_decide` certificate | the name does not say the three standard axioms alone, or the phase refuses the package |
| `plants` | P2 (`instance`), P4 (`bvdecide`), `native`, `missing`, `empty`, the theorem proved in `Funs` (`misthm`); the manifest's `lean`, `assumes` and `writes` changed beside the honest package | each through the script: exit 1, the rule's line on stdout, line for line the program's |
| `worker` | the seven package plants by a wrong emitter, no seam set | `validation check`, the program's line in the unit's log, no pass stored |
| | the three manifest plants | `generation` (`achates lean` refuses a manifest that is not the checker's) |
| | `misthm`, `misdef`, `misforall`, `mismdata` with the validation check stubbed | the listing and the decision alone refuse each: `manifest words or statement audit` |
| | `row` (retired with the manifest words audit, which reads the manifest and no longer `Ir.entries`: the case `w-row` is gone from `run.sh`, the plant stays in `tools/plants.py` unused; the same plant on the manifest's row is the case `w-real` of that task's review set): the `Ir.entries` row of the uncovered method of `javac/java/tricky/ObjectMethodCalls` loses `no_oom` | no stop any more: the table is no input of the audit |
| | the honest package, twice | every phase passes, the pass is stored and read |
| `proofs` | a scratch checkout (the suite, the scripts, the CLI's install, `lean/` with its build): as it is | `proofs: ok`, nine models, 54 validated |
| | a hand-written `theorem … : Sem.tv …` in the suite | the source scan refuses it |
| | a hand-written `def … : Sem.tv …`, plain and under a parameter | the decision refuses each by name |
| | a wrong emitter (read by the model check too): `AlgoAdler`'s first theorem over a `bv_decide` certificate | `make proofs` stops at step 6, `axioms.standard` on stdout, step 7 not reached |

`tools/plants.py` and `tools/emitter.sh` are helpers (no fixture marker); they judge nothing.
