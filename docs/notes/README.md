# `docs/notes/`: what is here, what left `main`, and how a citation resolves

Notes record what a session learned by inspecting an API, a spec or a measurement (CLAUDE.md, "Start and end of every session"). The prose (`.md`), the scripts, programs and patches that show how a measurement was made, and every data file that a script, a test, a review set's `reads` file or a current plan entry reads as an input stay in `main`. The raw output of a closed task (a log, a trace, a dump, a listing, compressed output) does not: CLAUDE.md, "Always" (`f4e6d2bce`): a log, trace or dump over 1 MB is not committed; what it shows (the lines that decide), the command that made it, and its size and checksum are; a reviewer who needs all of it runs the command again. The person extended the rule to the obsolete measurement files already in the tree (to the operator, 2026-10-24 about 14:55 -0700: "obsolete measurement files will be removed from the repo too right?").

## Two removals, each in a commit of its own

| Removal | Last commit that holds the files | What left | Record |
|---|---|---|---|
| M7-S1 (architect, 2026-10-24; commit `22bba2dd4`) | `0211b27d4` (`Merge M7-rerun`) | `docs/notes/m5-mutdeep-f2-domain-data/`, 13,969 files, 1,370,092,381 bytes | `docs/notes/m5-mutdeep-f2-domain-data.md`; decision "M7-S1" |
| M8-plan (architect, 2026-10-24; commit `cfc3b156d`, "the raw output of closed tasks leaves main") | `74133540c` (`Merge M7-S1`, `main`'s head at M8-plan) | 3,117 files under `docs/notes/`, 68,947,947 bytes: `.log` 915, `.txt` 645, `.json` 431, `.gz` 335, `.time` 141, `.out` 131, `.err` 94, `.tsv` 80, `.xml` 72, `.exit` 56, extension-less command outputs 34, and the rest of the probe outputs (`.cpu-start`, `.cpu-end`, `.stderr`, `.stdout`, `.table`, `.load-*`, `.argv`, `.kinds`, `.sha256`, `.jsonl`, `.pyc`, `.command`, `.environment`, `.samples`, `.tgz` and the like); 13 files over 1 MB | this file; decision "M8-plan"; the list: `git diff --name-only --diff-filter=D 74133540c cfc3b156d -- docs/notes` |

**What stayed at M8-plan** (the classifier that decided, clause by clause: `docs/notes/m8-plan/classify.py`, run on `74133540c`; its summary is in decision "M8-plan"):
- every `.md`, `.sh`, `.py`, `.java`, `.kt`, `.kts`, `.lean`, `.patch`, `.diff`, `.toml`, `.gradle` and the one template (`naming-objects-m4/lakefile.toml.in`): 1,360 files;
- 251 data files that something live names, found by `git grep` of each path outside `docs/notes/**/*.md`, `docs/decisions.md`, `plan/archive/**`, `docs/reviews/**`, `docs/runs/**`, `STATUS.md` and `docs/m7_corpus.md`: the review sets' inputs (`tests/fixtures/review/M6-T5/reads` names `kotlin-intrinsics/*.tsv`, `census.txt`, `Intrinsics.javap.txt` and `m7/`; `review/M5-T2a/reads` names `m5-t2a-redesign/`; `review/M5-mutdeep-f2`'s probes run the programs and compare with the `.out` files of `m5-mutdeep-f2-r7` to `r18` and `n24` to `n31`; `review/M3-T18`, `M3-T6`, `M4-F4`, `M5-F3a`, `M5-F3b-f2`, `M5-T8-f1` name files of their rounds), the license texts of `m7-t1/` (`realworld/libs.toml`, `frontend/license`), `arrays-m3/out.txt` (`lean/AchatesProof/JvmArrays.lean` is generated from it), the two files `docs/ownership.md` cites (`m6-t1a-r2/wcensus.txt`, `m6-t1a-text-round3-parts.tsv`), `m4-t2a-step5-retry-failures.json` (`tests/fixtures/CATALOG.md`), `m5-f3b-f2-data/repair-cf2.log`, `m5-t2-f1-gap/` (`frontend/lift`'s tests), and the inputs of scripts beside them (`m5-t10-data/m5-t3-merge-gate.table`, `installs.tsv`, `r7/runs.tsv`; `c1-codecache-f1-data/sources.txt`; `m4-s2-checkpoint/gate-loads.txt`, `merges.txt`).
- `docs/runs/` is untouched (the acceptance records; C2 compares with M7's).

## How a citation resolves

A path under `docs/notes/` cited in `docs/decisions.md`, `plan/archive/decisions-M0-M7.md`, a note, a review, a run record or `STATUS.md` that is no longer in the tree reads from the last commit that holds it, in the table above:

```
git show 74133540c:docs/notes/<path>                                   # a file M8-plan removed
git ls-tree -r --name-only 74133540c -- docs/notes | grep <name>       # find its exact path
git show 0211b27d4:docs/notes/m5-mutdeep-f2-domain-data/<path>         # a file M7-S1 removed
```

The citations stay as they were written. A later removal adds a row to the table and changes nothing else.
