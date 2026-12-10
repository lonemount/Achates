# M12-T7g review set: `scripts/tv-check.sh` builds the check before it starts it

Review: `docs/reviews/M12-T7g.md`. Run: `tests/fixtures/review/M12-T7g/run.sh [--deep] [<repo root>]`;
`CASES="stale f17 missing forms concurrent" run.sh --deep` runs some groups of the deep part. No file here is an
achates-fixture: the set is a driver. The set fails on any `FAIL` line. No timed assertion, no `reads` file (the gate
runs the set on every change).

**The property.** Every verdict route of `scripts/tv-check.sh` (`--package`, `--manifest`, `--ir`, in any order) builds
`AchatesProof` and `AchatesProof.TvCheck.Main` through `scripts/lake.sh --root <checkout> -C <checkout>/lean build` before
it starts the program, as `main` starts it. The build's output goes to stderr, so stdout and, after a build that
succeeds, the exit status are the program's. A build that fails ends the script with a nonzero status that no verdict of
the program has, no verdict line on stdout and the build's error on stderr. No option or variable skips the build. The
script's header and the row of `docs/proof-regression.md` say so.

**How it runs.** Everything runs in a copy of the checkout under `build/` (`lean/` with its build, `scripts/`, `bin/`,
the CLI's install; about 820 MB, removed when the set ends, the evidence directory stays), every command the copy's own,
`ACHATES_NO_REBUILD=1`: the frame of the reviewer's F17 runs (`docs/reviews/promise-m12.md`, round 3, the appendix,
`stale.sh` and `stale3.sh`). The package is `assembler/java/spec/AllStaticField`, written by `achates lean` from the
goldens and built by Lake; its `Types.lean` holds one command, which F17's plant needs. A **plant** is a source of the
check changed after its build with nothing built by hand, so only the script's own build can meet it; each has its
**honest form**, the source as it was over the plant's compiled check. The program's verdicts are exit 0 (validated)
and exit 1 (refused); exit 2 is a malformed call, the script's and the program's. A failed build must end with none of
the three and with nothing on stdout (`no_verdict`).

**The stderr of a start.** `build_only` compares a start's stderr with the output of the script's build command run by the
driver on the same state (Lake replays the same lines when it has nothing to do; its job counter taken out, the lines
sorted). An empty stderr is no build and fails. `tests/fixtures/review/M12-T7c` and `M12-T7h` read the script's stderr the
same way since this task.

## The gate's part

| case | state of the copy | the start | wanted | on the branch (round 1) |
|---|---|---|---|---|
| `honest` | as built | the documented call | exit 0, both methods `ok`, the summary; stderr the build's output and nothing else | passes |
| `options` | as built | seven calls with a word more (`--no-build`, `--skip-build`, `--old`, `--build=false`, `--self-test` after the paths, `--no-build` first and between) | exit 2, nothing on stdout (the program, whose usage line would be there, is not started) | passes |
| `missing-one` | the compiled `Stages` module moved away (the task's plant (iii), one module) | the options in another order | the script's build compiles it, then the honest verdict (`main`: exit 1 and Lean's error line) | passes |
| `broken` | `Stages.lean` ends in a line that is no Lean command (the task's plant (iv)) | the documented call; since round 2 also `--self-test`, the script's other start | a status that is not 0, 1 or 2; nothing on stdout; the build's error on stderr; `--self-test` the same, with the same status | **F1**: exit 1, the status of the program's refusal |
| `config` | a `lean/lakefile.lean` in the copy: `scripts/lake.sh` refuses the build | the documented call; since round 2 also `--self-test` | the same three; `lake: REFUSED` on stderr; `--self-test` the same, with the same status | **F1**: exit 1 |
| `words` | the checkout's `scripts/tv-check.sh` (its header) and the row of `docs/proof-regression.md` | read | each names `AchatesProof.TvCheck.Main`, `scripts/lake.sh`, stderr, says that no option or variable skips the build, and gives the failed build's status that `broken` saw | **F2**: the header names neither target nor `scripts/lake.sh` and has no such sentence; neither text gives a status |

**The cap's rule** (`scripts/gate.sh` above `REVIEW_CPU_CAP_MS`: "A set that needs more keeps the rest behind
`run.sh --deep`"). `AchatesProof.ScanTest` imports the check, so a changed source of the check makes the script's build
compile `ScanTest` as well (31 s of the build's lines): one start on a changed source is about 40 CPU seconds, and the
part with the plant and its honest form in it measured 111 CPU seconds (97.8 + 13.5; 104 s wall). Those two starts are
the `stale` group of the deep part, their commands and comparisons as first written; the gate's part keeps the starts
that compile at most one module. **Measured, 2026-11-14, lane S1 (cores 12 to 15), load 5.1 to 5.5, bash's `time`, user
+ sys:** `run.sh .` 36.5 CPU seconds (26.1 + 10.4; 31.4 s wall). Round 2, the two `--self-test` starts added (each ends
in about a second, at the script's first build): 33.6 CPU seconds (26.2 + 7.4; 28.8 s wall), same lane.

**Round 2 (the branch at `74eb36646`: F1 and F2 repaired, a failed build is exit 3).** All six cases pass. The
`--self-test` starts hold the builder's same-kind repair: with round 1's patch alone (the self-test's own first build
still `return 1`) `broken` and `config` fail, each naming `--self-test on the same state: exit 1`.

## The deep part (`run.sh --deep`)

| group | case | state of the copy | wanted |
|---|---|---|---|
| `stale` | `stale-plant` | the check compiled from the honest sources, then `Stages.lean` compares stage 1's summary with another text (the source refuses every package by `stage1.result`), nothing built by hand; the options in a third order; ten variables set that read as "do not build" (`ACHATES_NO_REBUILD`, `LAKE_NO_BUILD`, `LAKE_NO_CACHE`, `NO_BUILD`, `SKIP_BUILD`, `TV_NO_BUILD`, `TV_CHECK_NO_BUILD`, `TV_VALIDATION`, `TV_LAKE`, `LAKE`) | the script builds; exit 1, `refused <package> stage1.result`, no `ok` line and no summary (`main`: exit 0, the summary) |
| | `stale-honest` | the honest source over the plant's compiled check, nothing built by hand | the script builds; the honest verdict |
| `f17` | `f17-plant` | `stale3.sh`: `Source.lean`'s `if typesOnly && !admittedTypeCommand classes stx then` made `if typesOnly then`, its build older | exit 1, `refused <package> types.command` (the task's plant (i)) |
| | `f17-honest` | the honest `Source.lean` over that compiled check (the task's plant (ii) without a commit of the history: a check compiled from other sources than the tree's) | the honest verdict |
| `missing` | `missing` | the directories of the check's compiled modules moved away (`lib` and `ir`; the task's plant (iii)) | the script builds them; the honest verdict |
| `forms` | `form-closed`, `form-full`, `form-pipe` | the `stages` plant over the honest compiled check; stderr closed, a full device, a pipe whose reader has gone with SIGPIPE ignored | no start reaches the old check's verdict: a status other than 0, no `ok` line, no summary |
| | `form-honest` | the honest source over the plant's compiled check, stderr a full device | the honest verdict |
| `concurrent` | `concurrent-current` | the build current, four starts at once (the task's plant (v)) | four honest verdicts, each stderr the build's alone, the inputs of `scripts/tv-build.sh`'s `checkout_replay_digest` equal before and after |
| | `concurrent-plant` | the `stages` plant over the honest compiled check, four starts at once | no start validates: each refuses by `stage1.result` or is a failed build (not 0, 1 or 2; nothing on stdout: since round 2, below); at least one refuses |
| | `concurrent-honest` | the honest source over the plant's compiled check, four at once | no start refuses: each gives the honest verdict or is a failed build (since round 2, below); at least one validates |
| | `concurrent-broken` | a check that does not compile, four at once | each ends as a failed build (not 0, 1 or 2; nothing on stdout): **F1** |

**Starts at once on a build that is not current (round 2).** Four starts that each compile the same modules can
disturb one another: in one run of round 2 one start's build failed in Lake (`failed to load header from
…/SelfTest.setup.json: offset 0: unexpected end of input`, another start writing that file), and the script ended it
as a failed build, exit 3 with nothing on stdout, while the other three refused by the plant's rule. That is the
property's failed build, so `concurrent-plant` and `concurrent-honest` take it as one (round 1 asked four honest
verdicts of `concurrent-honest`, more than the property says, and took any nonzero status with an empty stdout in
`concurrent-plant`, less than F1 says). What neither takes: a verdict of the old compiled check, or a status of 0, 1
or 2 with no verdict line.

The reviewer's `stale.sh` itself (the check's modules compiled from `987fd9586`'s sources, then set back) needs that
commit of the history and is in the review file as a run, not here; `f17-honest` holds its class.
