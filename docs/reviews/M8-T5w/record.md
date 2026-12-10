# M8-T5w: the configuration check first in every reviewers' set that starts Lake or Lean

Reviewer, 2026-10-28, lane T (cores 0,2,4,6). Branch `M8-T5w` from `8110adfb8` (`Merge M8-T5s`, `main`'s head). The entry is
`plan/M8-tasks.md`, "## M8-T5w", on branch `M8-T5`; the decision is "M8-T5b", round 10, item 106, on branch `M8-T5`. It follows
the person's answer to round 9's F24: "(c) Check line per set (Recommended)" (to the operator, 2026-10-27 about 22:55 -0700).
Commits: `e2c5aaf52` (claim), `990b47908` (the lines and the declarations), then this note.

This is the record that the entry calls `docs/notes/m8-t5w.md`. It is here, as `docs/reviews/<task>/` holds reviewer records
(`docs/reviews/M6-T2b/`, `docs/reviews/M6-F7/`), because `agents/paths.toml` gives the reviewer only `tests/fixtures/review/**`,
`docs/reviews/**` and `STATUS.md`. A directory, not `docs/reviews/M8-T5w.md`: this task changes no reviewed path and requests no
review round.

What changed: one line, `bash "$root/scripts/lake.sh" --root "$root" --check || exit 1`, goes right after the root is set:

- in 40 `run.sh`;
- in 16 tools that start by themselves, each with its own root variable (`$top` in M0-T4's `check.sh`, `$repo` or `$CO` in
  M5-mutdeep-f2's probes);
- and the sets' `reads` name what the check reads (section 2).

Nothing else of a set changed: no reading, no output line, no exit code, no stand-in, no `PATH`. No `docs/notes/` program, no
`scripts/lake.sh` and no census changed.

Line numbers below are `main`'s (`8110adfb8`). On the branch, a line after the inserted one is one higher.

## 1. The listing, by reading

The rule (the entry's item 1). A tracked file of `tests/fixtures/review/` (not `*.md`) is listed when it starts Lake or Lean in
either of two ways:
- a shell line has `lake` or `lean` in command position: past `exec`, `env …`, `sh -c '…'`, and the sets' own wrappers
  (`cpu_of`, `ph`, `ED`, `fixed … bash -c`, `lkline '<line>'`);
- a Python, Java or Lean program passes `lake` or `lean` as the program of a process.

Not listed: an `achates lean` subcommand, a word in a string or a comment, and a start through the route (`scripts/lake.sh`,
`make proofs`, the product's `LeanScratch`/`LakeRoute`/`RunCatalog.lakeRoute`, `bin/achates`).

The reading covered:
- every line of both greps below (all hits, not the first per file);
- a whole-word sweep of every shell file for `lake` or `lean` as a word (546 lines);
- the `docs/notes/` programs the sets name.

"Where" is where Lake or Lean runs:
- *root*: the checkout's `lean/`;
- *packages*: packages the set or `achates` writes under its scratch, with their own `lakefile.toml` requiring the root's `lean/`
  (or a copy of it) by path;
- *copy*: a tar/cp copy of the root's `lean/` made after the check, whose plant edits Lean modules only.

"By itself": the file has its own root argument and its header gives a command for it. "From run.sh": the file is run only by its
set's `run.sh`, after that file's first line, so the line there covers it.

| set | file: lines (main) | form | where | runs | line at (branch) |
|---|---|---|---|---|---|
| M0-T3b | run.sh: 11, 13 | `( cd "$root/lean" && lake build … )`, `lake env lean` | root | run.sh | 9 |
| M0-T4 | run.sh: through check.sh | `bash "$check"` | root | run.sh | 9 |
| M0-T4 | check.sh: 24, 32, 42 | `( cd "$top/lean" && lake env lean … )` | root (`$top`: `git rev-parse --show-toplevel` of its own directory) | by itself (`bash tests/fixtures/review/M0-T4/check.sh`) and from run.sh | 14 |
| M0-T5 | run.sh: 19, 22, 25 | `lake env lean`, `lake env printenv` after `cd "$root/lean"` | root | run.sh | 10 |
| M0-T6 | run.sh: 28, 32, 35, 51, 72 | `lake env lean`; `lake build` in the attribute package | root; packages | run.sh | 18 |
| M1-T3 | run.sh: 26, 33 | `( cd "$root/lean" && lake … )` | root | run.sh | 22 |
| M1-T4b | run.sh: 30, 37 | same | root | run.sh (timed set) | 25 |
| M1-T6 | run.sh: 59; tools/Driver.java: 175 | `lake build`; `run(List.of("lake", "build"), work, …)` | root; packages | run.sh; Driver from run.sh (compiled by it; arguments: a case, a lean dir, a package dir) | 40 |
| M2-T3a | run.sh: 36, 38, 39, 47 | `lake env lean`, `lake build` | root | run.sh | 31 |
| M2-T3b | run.sh: 62; tools/Emit.java: 226, 250, 500, 523 | `lake build`; `List.of("lake", "build" …)`, `List.of("lake", "env", "lean", …)` | root; packages | run.sh; Emit from run.sh (compiled by it) | 43 |
| M3-D2spike | run.sh: 132, 135, 251, 443, 449, 493, 497, 507, 542, 543 | `lake build`, `lake env lean` | root; packages; copies `$tmp/plain/lean`, `$tmp/stray/lean` (deep) | run.sh | 104 |
| M3-S1 | run.sh: 216, 224, 230 | same | root; golden packages | run.sh | 41 |
| M3-T11 | run.sh: 155 | `( cd "$plain" && lake build AchatesExec )` | copy `$tmp/plain/lean` | run.sh | 44 |
| M3-T13a | run.sh: 73, 83 | `lake build`, `lake env lean` | root | run.sh | 46 |
| M3-T13a | tools/deep-package.sh: 40, 43, 74, 90, 94 | `( cd "$t/lean" && lake build … )`, `lake build` in packages | copy `$t/lean`; packages | by itself (`<repo root> <scratch dir> <probes dir>`) and from run.sh `--deep` | 14 |
| M3-T13a | tools/perimeter.sh: 15, 22 | `lake env lean --print-prefix`, `--deps` | root | by itself (`<repo root>`) and from run.sh | 12 |
| M3-T16b | run.sh: 32, 42 | `lake env lean`, `lake build` | root | run.sh | 26 |
| M3-T2 | run.sh: 51, 90, 105, 126, 130, 146, 147 | `lake build`, `lake env lean`, `bash -c "cd … && lake env lean …"` under `run_bounded` | root; copies `$tmp/plant-*` (deep) | run.sh (timed set) | 34 |
| M4-T1e | run.sh: 63, 84, 116, 117 | `lake build`, `lake env lean` | root; copies `$tmp/plant-*` (deep) | run.sh | 42 |
| M4-T4a | run.sh: 120, 170, 174 | same | root; packages | run.sh | 43 |
| M4-T4b | run.sh: 165 | `lake env lean` | root | run.sh | 41 |
| M4-F4 | run.sh: through tools/emitrun.py (`--deep`); emitrun.py: 79, 92 | `subprocess.run(['lake', 'build', 'Gen'], cwd=pkg)`, `['lake', 'env', 'lean', …]` | packages against the root's `lean/` | emitrun.py from run.sh (its inputs are run.sh's plants; a lean dir argument, no root) | 41 |
| M5-F3b | run.sh: 82 | `lake env lean -R … -o …` | root | run.sh | 29 |
| M5-T1a | run.sh: 342, 344 | `lake build`, `lake env lean` | root | run.sh | 46 |
| M5-T1c | run.sh: 169, 170 | `lake build Gen`, `lake env lean` | planted packages `$c` | run.sh | 41 |
| M5-T2a | run.sh: 497 | `( cd "$root/lean" && timeout 300 lean … )` (`--deep`) | root | run.sh | 53 |
| M5-T2b | run.sh: 41, 76, 87, 93, 108, 113 | `lake build`, `lake env lean` | root; copy `$tmp/plant/lean` (deep) | run.sh | 34 |
| M5-t0warm | run.sh: 59, 60, 61 | `( cd "$root/lean" && lake --version )` | root | run.sh | 23 |
| M6-T1c | run.sh: 335, 368, 444, 461, 478 | `(cd "$tmp/…pkg" && lake build)` | packages | run.sh | 58 |
| M6-T1d | run.sh: 110 | same | packages | run.sh | 41 |
| M6-T1e | run.sh: 117 | same | packages | run.sh | 36 |
| M6-T2b | run.sh: 47 | `lake build` | root | run.sh | 37 |
| M6-T2c | run.sh: 383, 389, 409, 430, 438, 448 | `lake env lean`, `lake build` | root; packages | run.sh | 54 |
| M6-T2f | run.sh: 366, 401 | `lake build` | packages | run.sh | 62 |
| M6-T4b-f1 | run.sh: 54 | same | packages | run.sh | 19 |
| M6-T4b | run.sh: 61, 112 | same | packages | run.sh | 21 |
| M8-T1b | run.sh: 32, 33, 39, 50 | `lake env lean`, `lake build` | root | run.sh | 25 |
| M8-T5e | run.sh: 40, 41, 43, 51 | `lake env printenv`, `lean -R`, `lake build` | root | run.sh | 30 |
| M8-T5e | tools/survey4.sh: 75, 77 | `lake env lean` after `cd "$root/lean"` | root | by itself (`<repo root> <golden dir> <idx>`; not run by run.sh) | 12 (its root line was one line with `rm -rf "$w"; mkdir -p …`: cut after the root) |
| M8-T5i | run.sh: 36, 39, 43, 66 | `lake build`, `lake env printenv`, `lean --run`, `lean -R` | root | run.sh | 27 |
| M8-T5j | run.sh: 39, 42, 48; tools/plants.sh: 14, 26 | same | root | run.sh; plants.sh by itself (`<repo root> <fresh scratch dir>`) | 30; 11 |
| M8-T5l | run.sh: 33, 36, 40; tools/plants.sh: 14, 15, 30 | same | root | run.sh; plants.sh by itself | 30; 11 |
| M8-T5n | run.sh: 37, 40, 46, 73, 76; tools/plants.sh: 32, 33, 54, 123, 135 | same | root | run.sh; plants.sh by itself | 34; 29 |
| M8-T5q | run.sh: 29, 32, 35; tools/plants.sh: 16, 17, 36; tools/differential.sh: 16, 17, 63, 65, 67 | same | root | run.sh; both tools by themselves (`<repo root> <fresh dir>`; `<root> <base rev> <fresh dir>`) | 26; 13; 13 |
| M5-cpubudget | probes.sh: 118 | `cpu_of env $v env -C lean lean ../scripts/probe/Probe.lean` (mode `env`) | root | by itself (`<mode> [repo root]`); run.sh starts neither | 12 |
| M5-cpubudget | probes2.sh: 179, 182, 187 | `"${E[@]}" … sh -c 'cd lean && lean …'` (mode `elan`) | root | by itself (`<mode> [repo root] [rounds]`) | 13 |
| M5-cpubudget | tools/probe-b7.sh: 12 | `"${E[@]}" sh -c 'cd "$1" && exec lean "$2"'` | root | from probes2.sh only (its helper; no root argument) | none |
| M5-mutdeep-f2 | probes2.sh: 52, 149, 150 | `"$E/bin/lake" --version` (a copy of elan's proxy), `lake build` in `lk`/`lkx` | the probe's packages | by itself (`[repo root] [--no-cli]`; the set has no run.sh) | 35, after the root's `cd`/`pwd` |
| M5-mutdeep-f2 | probes3.sh: 141, 166, 167, 168 | `fixed … bash -c 'cd "$1" && lake build'`, `lake env env` | the probe's packages | by itself (`[repo root] [--no-run]`) | 33, after the root's `cd`/`pwd` |
| M5-mutdeep-f2 | probes4.sh: 100 to 115, 118 | `lkline '<label>' 'exec lake build P.…'` (run by `lk` under `fixed`), `exec lean --json P/Mem.lean` | the probe's package P | by itself (`[repo root]`) | 27 |
| M5-mutdeep-f2 | probes6.sh: 69 | `ph "<label>" "$repo/lean" "$TC/bin/lake" --version` | root | by itself (`[repo root] [section …]`) | 34 |
| M5-mutdeep-f2 | probes7r.sh: 72 | `(cd "$E/lean" && ED "$C" "$C/store" lake build AchatesExec)` | a copy of the probe's shared tree | by itself (`<scratch>` outside the checkout; root from its own path, `$CO`) | 23 |

**Not listed.** These files hold a grep hit but start nothing:

- `M8-T5t`: run.sh's hits are its own census forms, the text of an awk program and `printf`'d Java lines (32 to 49). Its Lake runs
  are a stand-in `lake` on `PATH`. `tools/real-lake.sh` starts the real Lake only through the product's `LeanScratch`, on plants
  that each hold a copy of `scripts/lake.sh`, and on the root through the route. `tools/Probe.java` passes `"env", "lean"` as
  arguments to that helper.
- `M6-T3a/run.sh` 89: a Python heredoc line, `lean = ('  lean=' + …)`.
- `M5-t0warm/run.sh` 52: `lake=$(command -v lake)`, a lookup, and the text "(lean rows)".
- `M5-mutdeep-f2/probes5.sh` 193, 212: grep patterns. Its runs, and those of `probes0.sh`, `probes8r.sh` to `probes18r.sh`,
  `step2.sh` and `tools/*.sh`, are Java (the mutation runner, whose Lake goes through `RunCatalog.lakeRoute`). `probes15r.sh` to
  `probes17r.sh` read `command -v lean` for a `PATH` only.
- The 35 census-only files of the cross-check below.

**`docs/notes/` programs.** The sets name 24 of them. Two start Lake: `m6-t4a-text-check.py` 121 and `m8-t5j/snapshot.py` 70 to
107. No set runs either:
- `M6-T4a/tools/merge/renumber.py` lists the first as one of its renumbering places (a file and a phrase it matches in a diff's
  lines), and `M6-T4a/tools/text4a.py` names it in its docstring. No line of `M6-T4a/run.sh` or of its tools runs it. Item 106 says
  that set's `run.sh` runs it after its first line; by reading, it does not.
- `M8-T5j/tools/audit-internal-name.sh` names `snapshot.py` as how a reader makes its input tree. The tool itself runs `make proofs`,
  the route.

The `docs/notes/m5-mutdeep-f2-r*` programs that the r-probes run hold no Lake start by the census rule.
`m5-mutdeep-f2-gitclass/run.sh` 14 starts Lean (`cd lean && lean --print-prefix`), but no set names it.

### The two greps (cross-check)

**(A) The census's own rule, file by file.** `main`'s `census_awk` is cut out of `scripts/lake.sh` (the lines between
`read -r -d '' census_awk <<'AWK'` and `AWK`). It runs as `awk -f census.awk <file>` on each file of
`git ls-files tests/fixtures/review | grep -v '\.md$'` that is a regular file (2,881 files; first hit per file).

- On `main`'s tree (154 sets): **88 files in 59 sets, 40 of them a `run.sh`**.
- On branch `M8-T5`'s eight `M8-T7-r*` sets (`git archive M8-T5`, 35 files): 4 more files in 4 sets, 2 of them a `run.sh`
  (`r2/reproduce.py` 35, `r3/reproduce.py` 25, `r6/run.sh` 30, `r8/run.sh` 26).
- Together that is item 100's **92 files in 63 sets, 42 `run.sh`**, exactly.
- On the branch after the change, the same 88 files (each hit one line lower): the check line holds no Lake command.

**(B) Item 106's command-position grep, made again.** Item 106's `build/f24-measure2.py` was not committed, so I rewrote it from
the item's description. The rewrite is `build/rvt5w/cmdpos.py`, not committed. Its rules:

- *Shell* (`.sh`, `.bash`, or a `#!` naming sh, bash or dash):
  - the comment is dropped and a `case` pattern list is masked, as the census does;
  - the line is cut at `;`, `&`, `|`, `(`, `)`, a backquote and `$(`;
  - the first word of each piece is read past `env` and its options, `exec`, `nice`, `nohup`, `time`, `setsid`, `sudo`, `xargs`,
    `cpu_of`, `timeout N`, `flock F`, a `NAME=value` prefix and the shell keywords, and past `sh -c`/`bash -c` into their script;
  - a hit is a word whose base name is `lake` or `lean`.
- *Programs* (`.py`, `.java`, `.lean`, `.kt`, …, or a `#!` naming another interpreter): a quoted `lake` or `lean` that opens an
  argument vector is a hit. That is one after a `[` that is not a subscript, after the `(` of `List.of`, `Arrays.asList`,
  `ProcessBuilder`, `command`, `commandLine`, `run`, `Popen`, `call`, `check_call`, `check_output`, `spawn` or `exec`, after an
  `"env"` element and its options, or held by an assignment.

Results:
- On `main`'s tree: **60 files in 44 sets, 40 of them a `run.sh`**.
- On the `M8-T7-r*` sets: the same 4 files.
- Together: 64 files in 48 sets, 42 `run.sh`. Item 106 counted 79 files in 55 sets, 41 `run.sh`. I could not reproduce that count
  without its script; the file-by-file differences below are against my reading.

**Where they agree:** 53 files in 43 sets.

**Census only (35 files).** In each, the census's quoted rule meets `'lean'` or `"lean"` as a dictionary key, a path element, a
mode name or text, and nothing is started:
- `C1-S4/tools/headers4.py`
- `M0-T3b/RootImportsAllModules.lean` (`p.extension == some "lean"`)
- `M2-T3b/tools/objpack.py`
- `M3-T18/tools/dumps.py`
- `M3-T3c/tools/headers.py`
- `M3-T4b/round2/cmp3b.py`
- `M4-F4/tools/dumps4.py`
- `M5-F3a/tools/probes5.py` and `sawplants5.py`
- `M5-F3b-f2/probe/farm.py` and `tools/standin.py`
- `M5-F3b/tools/probes6.py`
- `M5-F4/tools/headers5.py` and `leancomments.py`
- `M5-t0warm/tools/check.py`
- `M5-T10b/tools/r7battery.sh` (`"lean"`, a CLI subcommand in a list)
- `M6-F1/tools/headers6.py` and `scan6.py`
- `M6-F1b/tools/headers1b.py` and `scan1b.py`
- `M6-F2/tools/headers8.py` and `lean8.py`
- `M6-F4/tools/catalog7.py` and `headers7.py`
- `M6-F5/tools/catalog9.py`, `headers9.py`, `lean9.py` and `names9.py`
- `M6-F7/tools/reading7.py`
- `M6-G4/tools/probes.py` and `M6-G4-r/tools/probes.py` (`os.path.join(root, "lean")`)
- `M6-T1c/tools/dry.py` (`[A, "lean", …]`: `achates lean`)
- `M6-T2f/tools/judge2f.py`
- `M6-T3a/tools/text10e.py`
- `M8-T5n/lean/ReviewM8T5n/Census.lean` (`… / "lib" / "lean"`, a path)

None is listed.

**(B) only (7 files):**
- Two real starts that the census misses. The census stops reading `env` at its operand `"${E[@]}"`, and does not know `cpu_of` or
  `fixed`:
  - `M5-cpubudget/probes2.sh` 179 to 187 (listed);
  - `M5-cpubudget/tools/probe-b7.sh` 12 (listed, from probes2.sh).
- Three more real starts behind the probes' own wrappers: `M5-mutdeep-f2/probes3.sh` 141 and 166 to 168, `probes4.sh` 115 and 118,
  and `probes7r.sh`. For `probes7r.sh`, (B)'s hit at 69 is a parenthesis in an `echo`; the start is line 72, `ED … lake build`.
- Two false hits:
  - `M5-mutdeep-f2/probes5.sh` 193 and 212: grep patterns.
  - `M8-T5t/tools/Probe.java` 81, 85 and 213: `"env", "lean"` given to the product's helper, the route.

**Hit by both, starting nothing:**
- `M6-T3a/run.sh` 89 (Python text);
- `M8-T5t/run.sh` (awk and Java text);
- `M5-t0warm/run.sh` 52, a (B)-only line of a listed file.

**Found by neither, by reading** (the whole-word sweep):
- `M5-cpubudget/probes.sh` 118: `cpu_of env $v env -C lean lean …`; the census stops at `$v`, and (B) also stops at `$v`;
- `M5-mutdeep-f2/probes6.sh` 69: `ph` and the path `"$TC/bin/lake"` as its argument;
- `M5-mutdeep-f2/probes4.sh` 100 to 112: `lkline` lines, `exec lake build` inside a quoted argument;
- `M5-mutdeep-f2/probes7r.sh` 72: `ED`.

All of them are listed. Neither grep is the listing: the listing above is the reading.

## 2. The line, and what the sets need to keep passing

**Placement.** In each `run.sh` the line follows `root="$(cd "${1:-.}" && pwd)"`. In `M0-T5` and `M0-T6` the default is
`${1:-$here/../../../..}`. Before that line come only `here=`, `set`, and the `--deep`/`--update` option loops: no copy, no plant,
no Gradle, no Java, no Lean, no `mktemp`, no `trap`. Each tool's line follows its root variable's final value:

- in `M5-mutdeep-f2/probes2.sh` and `probes3.sh`, after the argument loop and `repo="$(cd "$repo" && pwd)"`;
- in `M8-T5e/tools/survey4.sh`, the line `root=…; g=…; i=…; w=…; rm -rf "$w"; mkdir -p …` was cut after the root, so the check
  comes before the `rm` and the `mkdir`.

**Declarations (`reads`), what the sets need to keep passing in the gate.** A set with a `reads` file runs in a world of only what
it declares:

- the gate's `cli loaded` sets (`M4-F4`, `M5-T2a`): `reads_scratch_make`, a `git init`ed `mktemp` world;
- every declared set in the deep tier's proof (`reads_prove`, `scripts/gate.sh --prove-reads`).

In such a world the check needs the script and lean's configuration (`scripts/review-reads.sh`, header; `docs/testing.md` section
7). `M8-T5q/README.md` said so in advance: "If that route comes to run Lake through another script (M8-T5p's `scripts/lake.sh`),
the declaration must name that script too."

37 of the 40 sets have a `reads`, and each now names what the check reads. One comment line opens each addition.

| sets | added |
|---|---|
| `M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-T3`, `M1-T4b`, `M1-T6`, `M2-T3a`, `M2-T3b`, `M3-D2spike`, `M3-S1`, `M3-T11`, `M3-T16b`, `M3-T2`, `M4-T1e`, `M4-T4a`, `M4-T4b`, `M5-T1a`, `M5-T1c`, `M5-T2b`, `M6-T1d`, `M6-T1e`, `M6-T2b`, `M6-T2c`, `M6-T2f`, `M6-T4b-f1`, `M6-T4b`, `M8-T5i`, `M8-T5j`, `M8-T5l`, `M8-T5n`, `M8-T5q` (each already declares `path lean`) | `path scripts/lake.sh` |
| `M4-F4`, `M5-F3b` (each declares `path lean/lean-toolchain` only) | `path scripts/lake.sh`, `path lean/lakefile.toml`, `path lean/lake-manifest.json`, `path lean/AchatesProof/BuildConfig` |
| `M5-T2a`, `M6-T1c` (no part of `lean/`) | the same and `path lean/lean-toolchain` |
| `M3-T13a` (declares `path scripts` and `path lean`) | nothing |

`M5-t0warm`, `M8-T1b` and `M8-T5e` have no `reads`. They keep `review_tree`'s key, every file outside docs and the other sets,
which holds the script.

**Proved.** `bash scripts/gate.sh --prove-reads M6-T1c M5-F3b M0-T3b M8-T5q` (76 s): each "passes with only what it declares". As a
contrast, `M0-T3b` without its added line (restored after) fails: `bash: /tmp/achates-reads.…/scripts/lake.sh: No such file or
directory`, "FAILED with only what it declares". In the gate (section 5), the two `cli loaded` sets ran in their declared worlds:
- `reads run: M4-F4 whole: exit=0`, then `trace: exit=0`;
- `reads run: M5-T2a whole: exit=0`, then `trace: exit=0`.

**The sets with a plant or a copy (the entry's three kinds).**

All of them are of the first kind, **the check on the root first**:
- M3-D2spike: `$tmp/plain/lean`, `$tmp/stray/lean`;
- M3-T11: `$tmp/plain/lean`;
- M3-T2: `$tmp/plant-*`, copied by `tar --exclude=.lake`;
- M4-T1e: `$tmp/plant-*`;
- M5-T2b: `$tmp/plant/lean`;
- M3-T13a's `deep-package.sh`: `$t/lean`, by `cp -a`;
- M5-T1c's planted packages;
- M5-mutdeep-f2's `probes7r.sh`: copies of its shared tree's `lean/`;
- every set that builds packages (M0-T6, M1-T6, M2-T3b, M3-D2spike, M3-S1, M4-T4a, M4-F4, M6-T1c, M6-T1d, M6-T1e, M6-T2c, M6-T2f,
  M6-T4b-f1, M6-T4b).

Why the root's check covers them:
- Each copy is a copy of the root's `lean/`, made after the check, so its `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`
  and `AchatesProof/BuildConfig/` are the checked root's.
- Each plant edits a Lean module (a runtime definition, an added module, a package's `Funs`). None writes a file the check reads,
  and none writes a `lakefile.lean` (no listed file names `lakefile.lean`).
- Each package's `lakefile.toml` is written by the set or by `achates` and requires the root's `lean/` (or the copy) by path.

The M5-mutdeep-f2 probes' own small packages (`P`, `$E/pkg`, the seed packages) are plants by design: the probes study how Lake
behaves. They keep their `lakefile.toml`s and get the check on their root first.

The second kind, **through the script on the copy**, exists on `main` only in sets this branch does not list: `M8-T5t`'s plants
each hold a copy of `scripts/lake.sh`. On branch `M8-T5`, `M8-T7-r9` is of this kind (section 6).

The third kind, **the check on the copy before the plant**, is needed by none: no listed set plants configuration.

## 3. Every listed set and tool alone, before and after

**Commands.** Every set ran as `bash tests/fixtures/review/<set>/run.sh .` in the checkout, one at a time, in the foreground. The
timed sets `M1-T4b` and `M3-T2` ran alone, as the gate runs them. Each tool ran as its header says:

- `M0-T4/check.sh`: no argument.
- `M3-T13a/tools/perimeter.sh .`
- `M3-T13a/tools/deep-package.sh "$PWD" <fresh dir> "$PWD/tests/fixtures/review/M3-T13a/probes"`: absolute paths and an existing
  scratch, as run.sh passes them; with `.` and an absent dir it fails in both phases.
- `M8-T5e/tools/survey4.sh . <golden> 0`, the header's usage, on the loop's first golden
  (`tests/fixtures/expected/lean/assembler/review/M2-T1a/EcjLoop`), in the table. The header's sweep over every golden ran too, see
  below the table.
- The four `plants.sh`: `. <fresh dir>`.
- `M8-T5q/tools/differential.sh . 36586939d <fresh dir>`: the base its review names.
- M5-cpubudget: `probes.sh env .` and `probes2.sh elan .`, the modes that start Lean.
- M5-mutdeep-f2: `probes2.sh .`, `probes3.sh .`, `probes4.sh .`, `probes6.sh .`, and `probes7r.sh <a fresh mktemp dir>/s`.

**Phases.** *Before*: `e2c5aaf52`, `main`'s sets. *After*: `990b47908`. The driver is `build/rvt5w/pairs.sh`, not committed.
`before.tsv` has sha256 prefix `13e7f1104f8d087a`; `after.tsv` has `4c835869695b8c94`.

In the "before" phase, two entries were run again before the change:
- `M6-T1c` first gave exit 1, `FAIL M6-F1b's Kotlin fixtures: 30 of them have no class files under build/fixtures/kotlinc`. A new
  worktree has no `build/fixtures/kotlinc`; the gate builds it before the review steps. After
  `bin/achates fixtures build --out build/fixtures` (1.3 s, from the compile memo) it gave exit 0, and both phases ran with it.
- `deep-package.sh` first ran with a relative root and an absent scratch, which the tool does not take.

**Result: 56 pairs, the same exit and the same last line in every one.** Three last lines differ only in the host's load average,
which these probes print: `M5-cpubudget/probes.sh`, `probes2.sh` and `M5-mutdeep-f2/probes7r.sh`. For `probes2.sh elan`, the whole
output is the same with numbers masked.

`M5-mutdeep-f2/probes3.sh` exits 1 in both phases, with `1 error` from javac on `tools/Key3.java:18` (`cannot find symbol`). That is
a record of an older design, not of this change.

| set or tool | exit before / after | wall s before / after | last line before | last line after |
|---|---|---|---|---|
| `M0-T3b` | 0 / 0 | 1.8 / 2.0 | M0-T3b review fixtures: all ok | same |
| `M0-T4` | 0 / 0 | 3.3 / 3.4 | M0-T4 review fixtures: all ok | same |
| `M0-T5` | 0 / 0 | 8.4 / 8.5 | ok   oracle (28 lines) | same |
| `M0-T6` | 0 / 0 | 8.8 / 9.4 | ok   attr/Review.lean (d3attr package, the module and its import closure) | same |
| `M1-T3` | 0 / 0 | 31.7 / 4.7 | M1-T3 review fixtures: all ok | same |
| `M1-T6` | 0 / 0 | 12.5 / 12.2 | M1-T6 review fixtures: all ok | same |
| `M2-T3a` | 0 / 0 | 6.5 / 6.7 | M2-T3a review fixtures: all ok | same |
| `M2-T3b` | 0 / 0 | 11.6 / 12.0 | M2-T3b review fixtures: all ok | same |
| `M3-D2spike` | 0 / 0 | 16.2 / 16.3 | M3-D2spike review fixtures: all ok | same |
| `M3-S1` | 0 / 0 | 7.2 / 7.3 | M3-S1 review fixtures: all ok | same |
| `M3-T11` | 0 / 0 | 6.8 / 6.7 | M3-T11 review: 0 failed | same |
| `M3-T13a` | 0 / 0 | 34.9 / 34.4 | M3-T13a review: all ok | same |
| `M3-T16b` | 0 / 0 | 11.4 / 11.2 | M3-T16b review fixtures: all ok | same |
| `M4-T1e` | 0 / 0 | 3.9 / 3.8 | M4-T1e review fixtures: all ok | same |
| `M4-T4a` | 0 / 0 | 11.2 / 11.6 | M4-T4a review: all checks pass | same |
| `M4-T4b` | 0 / 0 | 18.0 / 18.5 | M4-T4b review: all checks pass | same |
| `M4-F4` | 0 / 0 | 4.7 / 4.8 | M4-F4 review set: all ok | same |
| `M5-F3b` | 0 / 0 | 18.8 / 18.8 | M5-F3b review set: all ok | same |
| `M5-T1a` | 0 / 0 | 6.9 / 6.8 | M5-T1a review: ok (165 checks) | same |
| `M5-T1c` | 0 / 0 | 9.9 / 10.4 | M5-T1c review fixtures: all ok | same |
| `M5-T2a` | 0 / 0 | 14.3 / 14.3 | M5-T2a review: ok (82 checks) | same |
| `M5-T2b` | 0 / 0 | 5.5 / 5.7 | M5-T2b review fixtures: all ok | same |
| `M5-t0warm` | 0 / 0 | 3.2 / 2.9 | M5-t0warm review: ok | same |
| `M6-T1c` | 0 / 0 | 13.4 / 13.5 | M6-T1c review: all 72 checks pass | same |
| `M6-T1d` | 0 / 0 | 10.2 / 10.2 | M6-T1d review: 6 ok, 0 failed | same |
| `M6-T1e` | 0 / 0 | 5.9 / 5.6 | M6-T1e review: 24 ok, 0 failed | same |
| `M6-T2b` | 0 / 0 | 11.1 / 11.4 | M6-T2b review fixtures: all ok | same |
| `M6-T2c` | 0 / 0 | 10.5 / 10.4 | M6-T2c review: 84 ok, 0 failed | same |
| `M6-T2f` | 0 / 0 | 12.6 / 12.6 | M6-T2f review: 85 ok, 0 failed | same |
| `M6-T4b-f1` | 0 / 0 | 12.4 / 12.7 | M6-T4b-f1 review: all ok | same |
| `M6-T4b` | 0 / 0 | 24.3 / 25.1 | M6-T4b review fixtures: all ok | same |
| `M8-T1b` | 0 / 0 | 6.3 / 6.7 | M8-T1b review: ok | same |
| `M8-T5e` | 0 / 0 | 5.6 / 6.1 | M8-T5e review: ok | same |
| `M8-T5i` | 0 / 0 | 2.6 / 2.8 | M8-T5i review: ok | same |
| `M8-T5j` | 0 / 0 | 3.6 / 4.0 | M8-T5j review: ok | same |
| `M8-T5l` | 0 / 0 | 1.8 / 1.9 | M8-T5l review: ok | same |
| `M8-T5n` | 0 / 0 | 31.0 / 30.9 | M8-T5n review: ok | same |
| `M8-T5q` | 0 / 0 | 2.9 / 3.2 | M8-T5q review: ok | same |
| `M1-T4b` | 0 / 0 | 13.4 / 14.1 | M1-T4b review fixtures: all ok | same |
| `M3-T2` | 0 / 0 | 4.0 / 4.1 | M3-T2 review fixtures: all ok | same |
| `M0-T4/check.sh` | 0 / 0 | 3.4 / 3.5 | M0-T4 review fixture: oracle-encoding guards pass | same |
| `M3-T13a/tools/perimeter.sh` | 0 / 0 | 1.1 / 1.1 | ok   the fixpoint check and what it reaches in AchatesProof (1 module(s)): 1 module(s), 4 import(s), all in Lean core or in {AchatesExec AchatesProof} | same |
| `M3-T13a/tools/deep-package.sh` | 0 / 0 | 9.5 / 9.8 | ok   the runtime key moves with the change to the module under the linked directory (f990e78010b6 / 429cb274ce78) | same |
| `M8-T5e/tools/survey4.sh` | 0 / 0 | 1.1 / 1.2 | SUMMARY tests/fixtures/expected/lean/assembler/review/M2-T1a/EcjLoop models 5 defs 10 pairs 45 refused-legit 5 matcher-skips 0 | same |
| `M8-T5j/tools/plants.sh` | 0 / 0 | 74.8 / 81.4 | plants: ok | same |
| `M8-T5l/tools/plants.sh` | 0 / 0 | 46.1 / 49.2 | plants: ok | same |
| `M8-T5n/tools/plants.sh` | 0 / 0 | 169.5 / 173.8 | plants: ok | same |
| `M8-T5q/tools/plants.sh` | 0 / 0 | 19.3 / 19.0 | plants: ok | same |
| `M8-T5q/tools/differential.sh` | 0 / 0 | 2.2 / 2.3 | differential: ok against 36586939d: 745 sources, 697 deny-list lines (each the base's line in the new form), 30 other lines byte-equal | same |
| `M5-cpubudget/probes.sh` | 0 / 0 | 6.1 / 6.1 | probes: done, host load 1.18 1.56 1.96 | probes: done, host load 1.62 1.98 2.02 |
| `M5-cpubudget/probes2.sh` | 0 / 0 | 5.0 / 1.6 | probes2: done, host load 1.17 1.55 1.95 | probes2: done, host load 1.62 1.98 2.02 |
| `M5-mutdeep-f2/probes2.sh` | 0 / 0 | 11.7 / 11.4 | probes2: record in <work>/record.txt | same |
| `M5-mutdeep-f2/probes3.sh` | 1 / 1 | 1.2 / 1.2 | 1 error | same |
| `M5-mutdeep-f2/probes4.sh` | 0 / 0 | 13.6 / 16.6 | probes4: record in <work>/record.txt | same |
| `M5-mutdeep-f2/probes6.sh` | 0 / 0 | 6.5 / 6.2 | probes6: record in <work>/record.txt | same |
| `M5-mutdeep-f2/probes7r.sh` | 0 / 0 | 39.2 / 38.4 | == probes7r done: load 4.66 2.56 2.27 | == probes7r done: load 2.09 2.05 2.04 |

**The header's sweep of `M8-T5e/tools/survey4.sh`.** The command is
`find tests/fixtures/expected/lean -name Funs.lean | … | nl -v0 | xargs -P 2 -L 1 sh -c '<survey4.sh> . "$1" "$0"'` over 573
packages:

- *Before*, with `main`'s copy of the tool (`git show 8110adfb8:…/survey4.sh`): exit 0, 420 s of wall.
- *After*, with the branch's: exit 0, 420 s.
- Both give 966 lines (573 `SUMMARY`, 393 `MISSED`, no `FALSE`), and the same last line:
  `SUMMARY …/kotlinc/review/M6-T4e/Round4e models 53 defs 106 pairs 5565 refused-legit 26 matcher-skips 95`.
- The lines sorted are the same (sha256 prefix `075bcba614d3bf47`). Unsorted they differ only in order: two workers interleave.

## 4. The round-9 probe, refused by hand before Lake starts

**The plant** (`build/rvt5w/probe9/plant`, as round 8's probe made its copy):
- `git archive HEAD | tar -x`, so no `lean/.lake`;
- `git init`, so that `--root` reads it as a work tree, with nothing tracked;
- `lean/lakefile.lean` = `#check M8_T5_R9_LAKEFILE_READ`.

**The stand-ins.** `build/rvt5w/probe9/bin/{lake,lean}` go first on `PATH`; each appends `<name> <arguments>` to a marker file
and exits 0.

**The control** (`build/rvt5w/probe9/control`) is the same copy without the plant.

`bash scripts/lake.sh --root <plant> --check` gives exit 1; on the control, exit 0, silent. The driver is `build/rvt5w/probe9.sh`,
not committed. Run from the checkout:

| case | command | exit | stderr | "both present" | "package configuration has errors" | stand-in starts |
|---|---|---|---|---|---|---|
| M8-T5e, the entry's form | `PATH=<stand-ins>:$PATH bash tests/fixtures/review/M8-T5e/run.sh <plant>` | 1 | one line: `lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml` | 0 | 0 | 0 |
| M8-T5e, round 9's form | `env -C <plant> PATH=<stand-ins>:$PATH bash tests/fixtures/review/M8-T5e/run.sh .` (the plant's own copy of the set) | 1 | the same one line | 0 | 0 | 0 |
| M1-T3 (a run.sh) | `PATH=<stand-ins>:$PATH bash tests/fixtures/review/M1-T3/run.sh <plant>` | 1 | the same one line | 0 | 0 | 0 |
| M8-T5q/tools/plants.sh (a tool that starts by itself) | `PATH=<stand-ins>:$PATH bash tests/fixtures/review/M8-T5q/tools/plants.sh <plant> <fresh dir>` | 1 | the same one line (its scratch was never made) | 0 | 0 | 0 |

**References, with `main`'s `M8-T5e/run.sh`** (`git show 8110adfb8:…`, placed as `run-main.sh` in the plant's set directory so its
`$here` is the set's):
- With the stand-ins: exit 1 and 16 starts. The first three are `lake build AchatesProof` and two `lake env lean -R …`.
- With the real Lake: exit 1, and on stderr round 9's lines, now on a refused tree:

```
M8-T5e review: FAIL lake build AchatesProof
info: [root]: lakefile.lean and lakefile.toml are both present; using lakefile.lean
error: build/rvt5w/probe9/plant/lean/lakefile.lean:1:7: Unknown identifier `M8_T5_R9_LAKEFILE_READ`
error: build/rvt5w/probe9/plant/lean/lakefile.lean: package configuration has errors
```

**The controls.** The same three ran on the unplanted copy with the real Lake, as item 3 ran them:

| control | exit | wall s | last line |
|---|---|---|---|
| `bash tests/fixtures/review/M8-T5e/run.sh <control>` | 0 | 37.9 (the copy's cold build of AchatesProof) | `M8-T5e review: ok` |
| `bash tests/fixtures/review/M1-T3/run.sh <control>` | 0 | 4.8 | `M1-T3 review fixtures: all ok` |
| `bash tests/fixtures/review/M8-T5q/tools/plants.sh <control> <fresh dir>` | 0 | 20.5 | `plants: ok` |

Each is item 3's exit and last line.

## 5. The deep tier's copy, by reading, and the gate

**`scripts/gate.sh`.** `review_scratch <run.sh>` runs a set in `scratch_make "$(review_left_out "$run")"`. `scratch_make` copies
the tracked and the untracked-but-not-ignored files (`git ls-files -co --exclude-standard`, `cp -a --parents`). It hard-links the
ignored directories (so `lean/.lake`), copying only Gradle's `*/build/`. It then removes the paths `review_left_out` prints, and
`git init`s the copy.

`review_left_out` prints only `REVIEW_LEFT_OUT`'s entries that the set does not mention (`docs/runs`, `docs/reviews`, `docs/notes`,
`docs/decisions.md`, `plan/`, `PLAN.md`, `RUNBOOK.md`, `agents/`) and the directories of the other review sets. None of them is
`scripts/lake.sh`, `lean/lakefile.toml`, `lean/lake-manifest.json`, `lean/lean-toolchain` or `lean/AchatesProof/BuildConfig/`. So
the copy holds what the check reads. In the fresh repository nothing is tracked, so test (c) prints nothing, and the check holds
there as in the checkout.

The declared worlds (`reads_scratch_make`, for `cli loaded` sets in the gate and for every declared set under `--prove-reads`)
hold only what a set declares. That is why section 2's `reads` lines are part of this change. I did not run the deep tier.

**`make gate`** (lane T, at the end). The command was `make gate > build/rvt5w/gate.log`, started detached and waited on in the
foreground. It ran twice.

- **First run: failed, outside the task.** The step `gradle build` had a stall diagnostic ("under 1 CPU second in 120 seconds").
  Then `:frontend:jvmrun:gateTest` failed `achates.jvmrun.ImmutableRoutesTest.s11TwoStarts()` (33.9 s, `expected: <true> but was:
  <false>` with an empty message). The gate ended there: `gradle build FAILED (1)`, 14 review sets ok, 3 cancelled, the rest not
  started; `total FAILED wall=363.1`. The class alone (`./gradlew -q :frontend:jvmrun:gateTest --tests
  'achates.jvmrun.ImmutableRoutesTest'`) passes, `s11TwoStarts` in 3.2 s. It is recorded in `STATUS.md` under "Failures under
  triage" as a load-dependent flake. This branch changes no file of `frontend/`.
- **Second run: green.** Exit 0: `total ok wall=688.1 budget=600 limit=1800.0 C=2381.4 f=1.08 judged=2186.8 Q=4/1 S=2400.0 (wall
  over the budget)`. Every step is ok:
  - the preflight `lake preflight (scripts/lake.sh --check)` and the census `lake callers (scripts/lake.sh --census)`, unchanged;
  - `gradle build` (589.1 s);
  - 152 of 152 review steps, the 40 listed sets among them. The timed sets ran alone: `M1-T4b` 14.6 s, `M3-T2` 4.6 s.
  - The log is 1,640,234 bytes, sha256 prefix `76b6242173d9cf6d`, not committed.

## 6. Outside this branch: the `M8-T7-r*` sets on branch `M8-T5`

Branch `M8-T5` holds eight sets that `main` lacks: `M8-T7-r2` to `r9`. They come to `main` with `M8-T5`'s merge, and the operator's
merge of `main` into `M8-T5` (step 10d) brings this change to them. By reading (`git archive M8-T5`, both greps, then the lines):

- **`M8-T7-r6/run.sh` 30** runs Lake directly: `env -C "$work/lean" lake build ProofRegression`. `$work` is under
  `$root/build/review-M8-T7-r6.*` and holds a copy of `lean/` with a linked module. This is a gate step with no check line.
- **`M8-T7-r2/reproduce.py` 47, 75, 98, 99 and `M8-T7-r3/reproduce.py` 53, 57** run Lake directly:
  `require("build", ["lake", "build", …], work / "lean")` and `run('probe-model-build', ['lake', 'build', …], lean)`, on a work tree
  of `main`'s `lean/`. These sets have no `run.sh`; their `reproduce.py` start by themselves.
- `M8-T7-r9` goes through the script: `bash "$root/scripts/lake.sh" --root "$root" build …` and `--root "$work"`.
- `M8-T7-r7` runs the gate's own functions on its copy (item 106).
- `M8-T7-r8`'s spellings (`lake`, `l\ake`, `l''ake`) all reach its shell function `lake()`, a stand-in.
- `r4` and `r5` start nothing.

So after step 10d, `r6/run.sh`, `r2/reproduce.py` and `r3/reproduce.py` lack the line this task gives the sets on `main`. That is
for the owner of branch `M8-T5`'s sets (the reviewer's paths, on that branch) before both round-10 reviews read the sets. This
branch cannot edit them: it starts from `main`.

## Commands (to reproduce; the scratch is under `build/rvt5w/`, not committed)

- Census rule, per file:
  `awk '/^read -r -d .. census_awk <<.AWK.$/{f=1;next} f&&/^AWK$/{exit} f' scripts/lake.sh > census.awk`, then for each
  `f` in `git ls-files tests/fixtures/review | grep -v '\.md$'`: `awk -f census.awk "$f" | sed -n 1p`.
- Whole-word sweep: every shell file of the list, each non-comment line where `lake` or `lean` is a word (the base name of a path
  included), read one by one.
- Pairs: for each set, `bash tests/fixtures/review/<set>/run.sh .`, and each tool as section 3 gives it. Record the exit and the
  last non-blank line of stdout and stderr together.
- Probe: as section 4 gives it.
