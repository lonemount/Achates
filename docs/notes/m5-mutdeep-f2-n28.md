# M5-mutdeep-f2, the twenty-eighth note's evidence: every review set alone, and review/M5-F3b-f2 under f2's launch

Architect, 2026-10-16, on `21c2909b`. Its product tree is `f28b26c6`'s: only `docs/notes/`, `docs/runs/` and `STATUS.md` differ
(`head.txt`). The note is `plan/M5-tasks.md`, the twenty-eighth note of 2026-10-16 to the fourth amendment; the decision is
"M5-mutdeep-f2, step 5, a review whose stand-in launches the runner in main's form". The files are in `docs/notes/m5-mutdeep-f2-n28/`.

## 1. Every review set the gate runs, each alone, in the gate's form

`sweep.sh`, `sweep.out`, `red-lines.txt`, `check-roles.out`.

- **How.** For each set, a subshell sources `scripts/gate.sh` (functions only). It takes the gate's `short_jvm` options and
  `ACHATES_NO_REBUILD=1`, and narrows `review_runs` to the one set. It runs the gate's own `review_begin`, `q_run` and `review_end`
  for the set's kind inside `run_tier`:
  - a declared set runs under its declared tree;
  - a loaded set runs through `review-loaded-run.sh` (whole, then cut);
  - each set's cap is the gate's 60 CPU s, judged by the probe's factor.
- **Its store.** Each set has a store of its own, empty at its start. `ACHATES_CACHE_BELOW` is unset, and nothing is written to
  `/cache/achates`.
- **The Gradle step.** The gate's "gradle build" step, which the gradle sets wait for, is a stand-in that runs `true`. The checkout's
  Gradle outputs are the builder's gate's, on the same product tree.
- **No cancelling.** One set's failure cancels nothing of another's.
- **The host.** Cores 0,2,4,6; `cpu.max` 400000 100000. Load 0.70 at the start and 1.88 at the end.
- **The sets.** `review_runs` lists 87 sets: 70 plain, 13 gradle and 4 timed. Of the 89 directories, two hold no `run.sh`:
  - `M3-T4b` holds only its fixtures;
  - `M5-mutdeep-f2` holds this branch's own review files, which f2's reviewer step runs.
- **The cost.** Run in four foreground parts, 24.9 min of wall in all and 1,381 CPU s.

| result | sets |
|---|---|
| exit 0, all ok | 84 |
| exit 1, FAILED (1): 7 FAIL lines, the gate's own seven; checks 1 and 2 pass | M5-F3b-f2 |
| exit 1, OVER CAP (113.4 CPU s, factor 1.01, so 112.2 against 60); every check passes (`0 failed`, `all ok`) | M3-T6 |
| exit 1, OVER CAP (98.6 CPU s, so 97.1 against 60); every check passes (`all pass`) | M5-T1d-d3 |

- **The two OVER CAP sets.** Each ran again in the store its first run left, the gate's second run on a store of its own
  (`N28_WARM=1`; `sweep.out`'s two "warm" lines):
  - M3-T6: ok at 14.3 CPU s;
  - M5-T1d-d3: ok at 6.7 CPU s.

  This branch's gates, which use the shared store, show M3-T6 at 13.9 to 27.9 CPU s and M5-T1d-d3 at 6.8 to 14.3
  (`docs/runs/M5.md`). On `f28b26c6`, M3-T6 was at 14.9; M5-T1d-d3 was a memo hit.
- **`make check-roles`:** exit 0, 52.9 s.
- **K (b):** `0 differences` on the head's 13,216 paths. With the set's 17 files and two new names beneath it added (13,233 paths),
  also `0 differences` (`kb.out`).

## 2. The classes

- **review/M5-F3b-f2: the reviewer's path.** The set was written for a launch and runner forms that this branch's approved form
  changes.
  - *Its check 3* source-launches the runner in M5-mutdeep-f6's form: the stand-in root as working directory, a sibling empty
    class-path directory, the set's short JVM flags, and the inherited environment with the stand-in's `PATH` and `ACHATES_CACHE`.
    It passes no digest, no store and no toolchains.
  - *What f2's runner stops on.* It checks its own launch first, as table L says (MC5 (a)). It stops with
    `RunCatalog: mutation launch must use its private directory and the source launcher's arguments only`, exit 2, before any
    planting line. This is the line that the set's trap deleted in the gate; `launch-probe.out`, form `f6`, recovers it. That form
    gives the gate's seven FAIL lines exactly (2, 3 and 2).
  - *Not a defect of the branch.* Launched by table L, on a stand-in root that phase A can read, the runner reaches every entry
    (section 3). "A launch by a MutateCommand older than f2 stops the run" is the plan's own sentence.
  - *Where it came from.* The set came to this branch with `main`'s merge: M5-F3b-f2 merged before the merge base, at `a994ec69`.
    MC5 (g) says that the second of f2 and M5-F3b-f2 to merge brings P1 into MC5's roots. f2's runner does that, but no step named
    the set's stand-in. The twenty-seventh note's sweep ran only the sets that run the CLI on a root of their own.
- **M3-T6 and M5-T1d-d3: environmental, the sweep's empty stores.**
  - The brief required those stores: never `/cache/achates`.
  - Each set's checks all pass cold, and each is under its cap on a store its work has filled: measured above, and on every gate of
    this branch.
  - The gate judges the cap on the gate's own store.
  - Not measured: what either set costs cold on `main`. No claim is made about it.
- **No other member.**

## 3. review/M5-F3b-f2 under f2's launch: `launch-probe.sh`, `launch-probe.out`

The set's own `tools/standin.py` makes the stand-in, and the set's own `tools/judge7.py` reads each run against
`expected/standin.tsv`. Each form adds to the one before it. 15 s in all.

| form | what it adds | first stop, or result |
|---|---|---|
| `f6` | the set's launch as on `f28b26c6` | `mutation launch must use its private directory and the source launcher's arguments only`; the gate's 7 FAIL lines |
| `asis` | table L's launch (D 0700, `D/RunCatalog.java`, `D/cp` empty, working directory D, `env -i` with table L's `PATH` and the locale, the JDK's `java` with no option, `--source-digest`, `--result-store` (absent), `--toolchains`) | `snapshot must list the catalog and splice record` (the root is no git work tree) |
| `git` | the root as phase A reads it: one commit of everything, `mutation/RunCatalog.java` the launched runner's bytes, `lean/`'s pin and a manifest with no packages written by the stand-in, the stand-in build tool in `<toolchains>/<pin>/bin` | `snapshot install check failed: achates stand-in 0.1.0` |
| `cli` | `--version` as `achates 0.1.0`; `fixtures dump` ends with its `mutation-close` record | `unpatched rebuild lift: 1 differing or duplicate entries` (Δ1) |
| `jars` | the stand-in's module jars compiled with `plant`'s javac list (Δ2) | every entry runs: 48 lines, 31 of judge7's 51 ok; the 13 java-patch lines, `rd-no-definition` and `rd-other-name` as written, but `jp-class-missing` |

- **What is left in the `jars` form:** the stand-in CLI's answers.
  - The hidden `mutation-tool` (build and check) has no answer. f2 builds and checks only through it (docs/mutation.md: "RunCatalog
    invokes the CLI's hidden `mutation-tool` for builds and equivalence checks").
  - `diff` and `conformance` end without the `mutation-close` record that docs/mutation.md requires of every judged command.
- **`jp-class-missing`.** It is the one line whose words change by an approved reading. A dump that ends with no closing record is a
  harness error whose evidence shows exit 2 (MC7), where the line expects exit 1.
- **No trace.** No scratch is left, no store is made, no report is written. The stand-in root, `.git` included, is unchanged by a
  run (measured once by hand on the `jars` root).
- **Cost.** Each launch takes about 1 to 2 s of wall. A whole form with the stand-in's making takes 6 to 7 CPU s.

## 4. What stands and what reruns

The repair changes only files beneath `tests/fixtures/review/M5-F3b-f2/`, and none of them a `.java`, `.kt` or `.asm`
(`FixtureSet` reads those beneath `tests/fixtures/review/`).

- **What reads those files.** The gate's key for the set, the gate's and K0's listings by the set's command line (unchanged), and
  K (b)'s list (measured, allowed).
- **What does not.** No T row lies beneath `tests/fixtures/review/`, no jar holds them, and no product command reads them.
- **So everything the twenty-seventh note left standing stands,** with `4f95bbfd` (Я1) and its record added.
- **Reruns:** the gate, once, whole, after the reviewer's commit; then steps 6 and 7.
