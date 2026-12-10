status: approved

# M5-t0cost-f2: review sets whose gate portion grows with the corpus (reviewer, 2026-10-11)

**Task.** `plan/M5-tasks.md`, "Follow-ups", M5-t0cost-f2; decision "M5-t0cost", item 4; `docs/notes/m5-t0cost.md`, section 5. A reviewer
task on the reviewer's own sets (`tests/fixtures/review/**`): no trusted path changes, so this record is the task's result, not a verdict on
a builder's diff (the first line is what `ops/finish` and `ops/merge` read; as for M4-R2, the reviewer's own record). Branch
`M5-t0cost-f2` from `main` at `9720ae93`; diff `main...M5-t0cost-f2`.

**The property kept.** A set's gate portion reads a list whose size does not grow with the corpus, fixed in the set by a rule that picks a
fixed count; `--deep` (`make deep`, no cap) reads the whole list as before; every check, comparison and verdict runs in both modes; no
`reads` line is removed, so no key shrinks (decision "M2-S2" item 6; M3-T13c; `plan/M5-tasks.md`, "Every task": "Slower checks go behind
`run.sh --deep`").

**Result.** Six sets bounded: **M3-R2** (gate portion 56.2 → 22.7 CPU s alone), **M3-T4a** (50.8 → 44.1), **M1-S1** (33.2 → 20.4),
**M2-T6a** (30.4 → 22.6), **M3-T3c** (33.9 → 25.6), **M5-F4** (12.9 → 11.5); each passes alone, with `--deep` and with `--prove-reads`. The
other eight sets of the class are listed below for a second session, each with what its bound needs. Two declarations found stale on the
way are repaired (M3-T3c's `reads`, M5-F4's deep pin); a third, in a set this task does not change, is noted (N4).

## The rule

Each changed set states it in its `run.sh` header and its README ("What the gate reads, and what `--deep` reads"):
- of the items the walk lists (names only: a directory listing, or a fixture's header lines), the gate reads the K whose SHA-256 of
  `<set>:[<check>:]<path under the walked directory>` (UTF-8, `/` between names) is the smallest in unsigned byte order, in the order of their
  paths; all of them when there are no more than K;
- K is a constant of the set (`GATE_GOLDENS`, `GATE_FIXTURES`, `GATE_PAIRS`, `GATE_DOCS`, `GATE_PACKAGES`), passed to the set's own tool as a
  constant, as `-Dpick=K` on the gate's JVM, or as `--pick K`; `--deep` passes none;
- the set's name (and the check, where one set walks the tree twice) is in the hash, so two sets, or two checks, that sample the same tree
  read different documents, and the gate as a whole reads more of the corpus than any one set;
- the counts that the whole walk asserted stay over the listing (names only): M3-R2's "at least 500 goldens", M3-T4a's "as many IR goldens
  as Lean packages, at least 532, none without its package", M2-T6a's "at least 528 pairs", M3-T3c's "at least 532 manifests, every pair by
  name", M5-F4's "at least 8,000 modules and 1,600 blocks". A new line names the listed and the picked counts, and `run.sh` (or the tool)
  requires the picked count to be the bound. A guard that counts what was read (M3-T3c's 4,150 entries) is the whole walk's and stays under
  `--deep`.

The listing grows with the corpus, but it reads no document: on this tree it costs milliseconds (1,869 goldens; 593 fixtures and 1,661
pairs, whose header lines the judges read before too).

## Sets changed

Every reading below is the set alone, in the foreground, in this worktree's agent container (two cores, `cpu.max` 200000/100000, low CPU
weight; other sessions and a gate on the host), user + sys of the set's process tree (bash `time`), with the host's 1-minute load before and
after (`/proc/loadavg`). `cpu.stat`'s `nr_throttled` did not move (one period in one run). "Before" is `main`'s set (`9720ae93`) and "after"
this branch's, run back to back unless a load is given for each.

| Set | Gate portion before → after (CPU s) | Host load | `--deep` after | `--prove-reads` |
|---|---|---|---|---|
| **M3-R2** | 56.2 → 22.7; back to back 55.3 → 22.3 | 17.5 → 16.4, then 7.4 → 19.7; back to back 6.1 → 8.3 → 9.9 | all ok (13 checks), 284.4 CPU s, 1,053 s wall, load 23.1 → 15.4 | passes (30.6 CPU s, load 15.7 → 18.9) |
| **M3-T4a** | 50.8 → 44.1; back to back 53.6 → 46.0 | 10.6 → 7.6, then 5.9 → 6.8; back to back 9.9 → 12.0 → 11.1 | all pass, 336.1 CPU s, 386 s, load 5.8 → 10.7 | passes (54.9, load 10.3 → 9.3) |
| **M1-S1** | 33.2 → 20.4 | 6.5 → 8.0 → 7.3 | all ok, 56.9 CPU s, 54 s, load 6.9 → 9.0 | passes (28.5, load 8.6 → 7.9) |
| **M2-T6a** | 30.4 → 22.6 | 11.9 → 16.7 → 18.2 | all ok, 181.0 CPU s, 419 s, load 17.9 → 16.7 | passes (36.4, load 16.5 → 14.4) |
| **M3-T3c** | 33.9 → 25.6 | 12.7 → 13.4 → 14.7 | all ok, 3,848.9 CPU s, 7,173 s, load 14.1 → 6.4 | passes with `tests/fixtures/public` declared (33.4, load 4.0 → 4.9; N3) |
| **M5-F4** | 12.9 → 11.5 | 4.4 → 4.2 → 3.9 | all ok with the pin repaired (N3), 168.2 CPU s, 217 s, load 4.4 → 12.7 | passes (21.4, load 8.4 → 7.4) |

The last counted gate's judged CPU (`docs/runs/M5.md`, M5-F3b-f1, factor 1.00): M3-R2 56.9, M3-T4a 55.2, M1-S1 33.3, M2-T6a 29.7, M3-T3c
35.8, M5-F4 13.2. The sets that compile a changed tool with their own each pass alone on this branch (N2).

### M3-R2 (`tools/Review.java`, `run.sh`, README)

- *Before:* checks 2 and 3 read every valid document: 1,869 IR goldens, the spec's 31 valid examples and the 57 expected documents of M1-T1a,
  M2-T1a and M3-T1a (1,957), and fuzz each 4 times (7,828 texts).
- *After, gate:* `GATE_GOLDENS = 400` goldens by `Review.gatePick` (`M3-R2:` + path), the other four directories and the 199 invalid
  documents whole (they grow with the spec and those sets, not with the fixtures): 488 valid documents, 1,952 fuzz texts. Check 2's guard
  "fewer than 500 valid documents" is kept as is under `--deep` and reads the listing in the gate ("fewer than 500 IR goldens listed"); a
  document read that is not valid fails as before. A new `ok` line: `the gate's rule picked 400 of the 1869 IR goldens`.
- *`--deep`:* 1,957 documents, 78,280 fuzz texts (40 a seed), the chain at 65,536 outlines, as before.

### M3-T4a (`tools/Flow.java`, `run.sh`, README)

- *Before:* check 1 (`Flow goldens`, Reemit3) and check 7 (`Flow goldens4`, Reemit4 over the checker's facts) read all 1,869 goldens.
- *After, gate:* `GATE_GOLDENS=500` each, by `Flow.pick` (`-Dpick=500`; `M3-T4a:goldens:` and `M3-T4a:goldens4:` + path: the two checks read
  different documents). `skipped` (an IR golden without its Lean package) is counted over the whole listing; `run.sh` requires `goldens
  listed <packages>, picked 500` and `goldens same 500, different 0, skipped 0, partial <n>` (298 of the 500 judged block by block), and
  `goldens in full listed <packages>, picked 500` with `goldens in full same 500, different 0`. The planted golden (one document) is read
  whole.
- *`--deep`:* every golden in both checks (`goldens same 1869, ..., partial 1098`; `goldens in full same 1869`), 12,000 random documents.
- *Where its CPU goes* (a copy of `run.sh` with `times` between the checks, 300 a check, load 9 to 11): compile 3.5, check 1 1.4, **check 2
  20.8** (720 seeded random documents, a fixed count), check 3 7.6, check 4 6.9, check 5 2.6, checks 7 to 9 3.0. The walks grew at about 3 ms
  a golden for both checks, so the bound buys about 7 CPU s; the rest is fixed. Check 2 on C2 instead of C1 costs 35.4 against 20.5 (the
  three JVMs by hand), so the JIT mode stays. See N1.

### M1-S1 (`tools/Goldens.java`, `run.sh`, README)

- *Before:* the judge walks `tests/fixtures/{java,review}` and judges 593 active javac fixtures (Relift, Canon against the JVM, Reemit).
- *After, gate:* `GATE_FIXTURES=200` by `Goldens.pick` (`-Dpick=200`; `M1-S1:javac:` + path under `tests/fixtures`), only when the judge
  walks (no fixture named). The judge prints `fixtures listed 593, picked 200 by the gate's rule`, and `run.sh` requires the picked count to be
  the smaller of the listing and 200. The plants name their fixtures, so the rule does not touch them; the object forms read fixed documents.
- *`--deep`:* 593 fixtures, Canon's 120,000 tuples, the JVM's defaults, as before.

### M2-T6a (`tools/M2Goldens.java`, `run.sh`, README)

- *Before:* checks 1 and 2 judge every (fixture, compiler) pair of `tests/fixtures/{java,kotlin,review}`: 1,661 pairs, 12.4 CPU s of the
  judge alone (load 6.8).
- *After, gate:* `GATE_PAIRS=500` by `M2Goldens.pick` (`-Dpick=500` on the gate's judge only; `M2-T6a:<compiler>:<path>`). The judge prints
  `pairs listed 1661, picked 500 by the gate's rule`; `run.sh` requires at least 528 listed (the guard the whole walk had), the bound picked,
  and the judged count to be the bound less the pairs listed missing. The templates of the judged goldens must still be some.
- *Whole in the gate, as before:* check 7 (`Reads6a`, 1.6 CPU s). It requires reads of each outcome, and the tree has a single unlinked read
  (`1661 goldens, 103 with reads, 370 reads (1 unlinked, 95 refused by a stage, 274 extracted)`): a sample would lose it.
- *`--deep`:* every pair, with section 4 against the JVM on each (559,509 runs), as before.

### M3-T3c (`tools/Manifests3c.java`, new `tools/pick.py`, `run.sh`, `reads`, README)

- *Before* (a copy of `run.sh` with `times` between the checks, load 10): check 1's digests 6.6 CPU s (`sha256sum` and `grep` per manifest),
  check 2's `Manifests3c` 2.6, check 3 1.5; the rest is fixed (check 5's six goldens through the CLI, 16.3).
- *After, gate:* check 1 keeps the pairs by name over the whole tree (every manifest has its IR document and Lean golden, every IR golden its
  manifest, at least 532) and checks the digests of `GATE_DOCS=500` manifests (`tools/pick.py`, `M3-T3c:digest:` + stem) in one `python3`
  process (`hashlib` over the file's bytes, and the substring `"ir_sha256": "<digest>"`, as `sha256sum` and `grep -qF` did); it prints
  `digests 500 checked, 0 failed`. Check 2's `Manifests3c` judges 500 (`-Dpick=500`, `M3-T3c:manifests:` + path) and prints `manifests listed
  1869, picked 500`; "an IR document with no manifest" is still read over the whole tree. The guard of at least 4,150 entries counts what
  was read, so it stays under `--deep`; in the gate the listing's 532 stands for it (500 manifests held 3,389 entries). Check 3
  (`headers.py`, about 0.5 CPU s and the CLI's list) reads the whole tree in both modes: review/M3-T6 and M4-T2a run it too.
- *`--deep`:* every digest, every manifest (1,869 documents, 12,721 entries), check 5's CLI on every golden, as before.
- *`reads`* gains `path tests/fixtures/public` (N3).

### M5-F4 (`tools/leancomments.py`, `run.sh`, README)

- *Before:* check 4 reads every Lean golden package with its IR and manifest goldens (1,869; 5.1 CPU s at load 11, about 1.5 at load 4).
- *After, gate:* `GATE_PACKAGES=400` by `leancomments.pick` (`--pick 400`; `M5-F4:` + path). The guard of at least 8,000 modules and 1,600
  comment blocks counts every package by its names (the module files and the two goldens' existence), so it holds the whole tree in both
  modes; the tool prints `packages listed 1869, picked 400 by the gate's rule`. The plants and controls name `NamesDetailControl`.
- *`--deep`:* every package (9,345 modules, 40,033 comment lines, 1,869 blocks), as before; check 6's pin repaired (N3).

## The census

Every set with a `run.sh` (79; `M3-T4b` has none), read for what its gate portion walks (four read-only surveys of every `run.sh` and the
tools it runs, then the walks below checked by hand and timed). The judged CPU is the last counted gate's (`docs/runs/M5.md`, M5-F3b-f1,
factor 1.00). "Growing part" is what this session measured of the walk alone (user + sys; a copy of `run.sh` with `times` between its
sections, or the tool run by hand), at the load given.

**(A) Each item of a growing list is read and judged: the class.**

| Set | Judged CPU | Growing part (load) | What grows | State |
|---|---|---|---|---|
| M3-R2 | 56.9 | about 34 (17) | checks 2, 3: every IR golden, two readers and two writers, and the fuzz | **bounded** |
| M3-T4a | 55.2 | about 7 (10) | checks 1, 7: every golden through two second emitters | **bounded** |
| M5-T2c | 39.6 | 1.5 (9.5) | `Review2c templates` and its two plants: every IR golden, manifest and template, three times | second session |
| M3-T3c | 35.8 | about 9 (13) | checks 1, 2: every manifest's digest and its re-derivation; check 3: every header | **bounded** (1, 2); 3 whole |
| M1-S1 | 33.3 | about 13 (7) | every active javac fixture compiled, lifted, run against the JVM, emitted | **bounded** |
| M2-T6a | 29.7 | 12.4 + 1.6 (7) | checks 1, 2: every (fixture, compiler) pair; check 7: every golden's static reads | **bounded** (1, 2); 7 whole |
| M3-T6 | 24.9 | 2.1 (11) | `results.py`: every stored evidence result, manifest and header | second session (N4) |
| M3-T12 | 19.2 | not separable | a tar of the checkout and Gradle's fingerprint of `tests/fixtures/{java,kotlin}` in each key probe | second session |
| M4-T2a | 17.4 | 6.1 + `goldensInRange` (7.7) | `goldens4.py` and `Review2a.goldensInRange`: every IR golden and manifest | second session |
| M5-T1d-d3 | 15.1 | 6.4 (9.6) | step 2: `fixtures build` and `list` of every fixture into a scratch directory, `ReadForm sweep` of every build (15,438 methods) | second session |
| M5-F4 | 13.2 | about 1.5 to 5 (4 to 11) | check 4: every Lean package's comments, IR and manifest | **bounded** |
| M4-T3b | 6.9 | about 1 (14) | `fixtures list --json` on the whole tree (1,215 headers, and the classes of every built fixture) | second session |
| M4-F2 | 6.4 | 4.2 (12) | `Refusals2`: every public golden with 1,600 plants, then three other readings | second session |
| M5-F3b-f1 | 5.2 alone (12.8) | most of it | `Derive`: every IR golden read; those with constants rewritten six ways | second session |

**(B) The walk grows, but reads names or greps: about a second at today's corpus.** The walk is a whole-tree property of the set (every
review fixture has its goldens; every name a golden writes is sealed; every patch pinned), so a bound would drop it for under a second.
Measured here at load 10.5 (user + sys): M3-D2spike's two greps over every `Funs.lean` 0.3 CPU s, its loop over every review fixture's header
0.8 (M3-S1 has the same loop and two `find`s over the review goldens); M2-S1's `grep` per ecj golden 1.8 (its judge is pinned at 51
fixtures); M3-T13a's hash of the checkout (`tree_files`) 0.5; M3-T18's `patches.py` 0.3 in the gate (every java-patch entry, one to one with
its pins). M5-t0warm (2.7 in all) globs `expected/ir/**` for two rows of `reads.tsv`; M5-F3a parses the catalog's text for 21 fixed ids;
M2-T3b and M4-T1e run `fixtures lint`/`build` on their own files, which list the fixture tree's paths inside the CLI; M1-T4b reads every
line of two named vector files. Not changed.

**(C) Fixed lists.** The other 55 sets: their own fixtures, probes and plants, seeded random inputs, named files of other sets, docs. M4-T6,
M4-F4 and M5-F3a walk the corpus under `--deep` only.

## For a second session (the rule above, and what each set needs first)

- **M5-T2c** (1.5 CPU s). The plant `hex-lower` is seen on 4 goldens of the 312 with a template, so a sample of the walk loses its power:
  the plants need their goldens named, beside a sample for the check.
- **M3-T6** (2.1). `results.py` reads every stored result; first N4.
- **M3-T12** (19.2). The walk is the input of the Gradle keys it probes (the task's real inputs); a bound needs a scratch root with a fixed
  tree, which is a redesign of the probes.
- **M4-T2a** (6.1 and `goldensInRange`). Its plants take the first entry anywhere that matches a predicate (`entries_where` over every
  document), and its floors count what was read (1,400 documents, 8,000 accepted methods, 7,800 prototype lines): the plants' entries named,
  the floors on the listing or under `--deep`.
- **M5-T1d-d3** (6.4). The sweep must see the 20 named readers of `tools/readers.txt`, and it builds every fixture first: the readers'
  fixtures named, K more by the rule, and the build of those alone.
- **M4-T3b** (about 1). `fixtures list --json` on the whole tree: the cited files of `docs/ownership.md` 6.1 named to the CLI.
- **M4-F2** (4.2). Floors (208 documents, 464 refused, 212 lifted records, 1,600 plants), and three other readings that must each differ on
  some document: the documents that tell each reading apart named, beside a sample.
- **M5-F3b-f1** (5.2). `Derive`'s six rewrites need the 45 documents with constants: those named (or found by name), the rest sampled.

## Notes

- **N1 (M3-T4a's headroom).** After the bound M3-T4a reads 44 to 46 CPU s alone at a load of 6 to 12, about 50 in a quiet gate (its gate
  reading was 1.09 times its alone reading in M5-F3b-f1's gate). It no longer grows, but it stays near the cap on a busy host, because of
  check 2's 720 random documents. Moving part of check 2's gate sizes behind `--deep` is the route of decision "M2-S2" item 6 if the architect
  wants more room; it is not this task's (the documents are not the corpus).
- **N2 (other sets compile these tools).** The keys of the sets that compile a changed tool, or whose files name a changed set, move, so the
  merge gate runs them. Each was run alone on this branch and passes: review/M4-T1a (4.2 CPU s), M4-T16b (6.3) and M5-T1b (7.0) compile
  `Review.java` (`Review.probe` only); M4-T4b (38.3) and M5-T1c (24.3) compile `Flow.java` and M1-S1's tools; M1-S2 (13.4) and M2-S1 (18.4)
  run `Goldens` on named fixtures; M3-S1 (19.9; 73.7 on its first run here, which built `AchatesProof` in this fresh worktree) and M3-D2spike
  (38.8) run `M2Goldens` on their own fixtures. No other set runs `Manifests3c`, `pick.py` or `leancomments.py`.
- **N3 (two stale declarations, repaired; both red on `main`).**
  - `scripts/gate.sh --prove-reads M3-T3c` failed on `main`'s set as on this one: 12 lines `FAIL ecj/public/jpf-regression/Ex…/….manifest.json:
    0 fixture sources for the golden`, because check 3's `headers.py` reads the source of every manifest golden, the public ones too, and
    `reads` did not declare `tests/fixtures/public`. The line is added (a key grows, none shrinks), and the proof passes.
  - review/M5-F4's `--deep` check 6 pinned `golden Lean: 130 module(s) in 26 package(s), 130 equal`. `fixtures golden --no-cache` has counted 139
    since M5-T2c (`8617a7ff`) wrote a `JdkExternal_Template.lean` into nine of the 26 packages, every file equal. `make deep` failed the set on
    that line alone. The pin is 139, counted by hand from the tree (130 modules and the nine templates, named in `run.sh`).
- **N4 (M3-T6's declaration; not changed here).** `scripts/gate.sh --prove-reads M3-T6` fails on this tree (the set is `main`'s): six lines
  `FAIL assembler/java/spec/<…>.evidence.json: the harness has not built the fixture under assembler, but it has a result there` (ArrStoreNarrow,
  CallNarrowArgRange, CallNarrowConstRange, CallNarrowExnCtorRaw, FieldNarrowRaw65535, FieldSameNameTypes) and the summary's, in the proof's
  copy, which holds the build outputs of declared fixtures only. M4-T2a, the other `headers.py` user, passes. For the second session, before M3-T6's
  bound.
- **N5 (the sample changes with the tree).** A new golden can take the place of an old one in a set's sample. Each run reads a fixed count,
  and the documents are deterministic for a tree; the memo keys already hold the walked trees, so a change of the sample reruns the set.
- **N6 (the walks were not all the cost).** M3-T4a's and M5-F4's walks were a small part of their gate portions; M3-R2's was most of it.
  In the gate the bounds take about 70 CPU s off these six sets at today's corpus (alone), and their cost no longer grows with it.

## Runs

No gate (the task: the merge gate decides). `make t0` ran in each commit's hook: ok each time, 11 to 22 judged CPU s; the claim commit's
first try ended at t0's wall limit on a cold Gradle build at host load 22.6 and passed at load 3.9 once the CLI was built. `bin/achates
fixtures build --out build/fixtures` (6.4 CPU s) ran once, as the gate's build does, for the sets that read `build/fixtures`. The
acceptance's last line on the final tree, `scripts/gate.sh --prove-reads M3-R2 M3-T4a M1-S1 M2-T6a M3-T3c M5-F4`: each of the six "passes
with only what it declares", exit 0, 199.8 CPU s, load 11.4 → 21.3.
