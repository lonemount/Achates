# n29 / F41: lines compared between two runs that carry host state (the sweep)

Head `cbad5808`. A read of every comparison under `mutation/` (and the self-test's in `RunCatalog.java`), the builder's retained
K (d) record `docs/notes/m5-mutdeep-f2-domain-data/K-d-m5-f2-n24-K-first.MbmtvKfb` (base `a8f36156`, head `02c717da`), and three
probes beside this note. Class: a field of a compared text decided by the host, the time or other processes rather than by the
compared command and its inputs.

Probes (each from the worktree's root, at `nice -n 10`, scratch a new `/var/tmp/n29-f41.*`, outputs masked):
- `run-domline2.sh <scratch>`: the reviewer's `tools/domline2.sh` word for word, its scratch moved beneath ours. Output `domline2.out`:
  `read=43` then `read=44`, `OUTCOME RED K2 output differs at line 1`, exit 1 (7.0 s).
- `probe.sh <scratch>` with `domain_count.py`: the head's `NativeDomain` on `/usr/bin/true` in six states of the denied path's parent,
  each beside an independent count by the helper's rule; and K (d)'s own configuration counted (read only). Output `probe.out` (2.9 s).
- `record-scan.sh`: every compared pair of the retained record. Output `record-scan.out` (0.1 s).

## 1. Every comparison site

| # | Site | Compared | Masks / projection | Fields that can carry host state | Differs within one run? By what | Record | Member |
|---|---|---|---|---|---|---|---|
| 1 | `KSteps.java`:159-163 (`compareRows`, no-result lines: `fixtures lint`, `exit`, `coverage`, `licenses check`, `jdk-closure --check`); called K2 :239, K4 :250, K4 A-again :255 | exit, then whole masked stdout and stderr, A's (K1) against B's (K2, K4) or A-again's | `mask` :173-181: tree, store, owner only; Ч strips the one code-cache block | stderr line 1, the domain line (`NativeDomain.java`:170): `read=N`, `withheld=W` (sect. 3); any JVM warning text (UL lines are uptime-stamped, on stdout) | Yes: an entry made or removed in `/` or in any proper ancestor of the denied store (`/cache` for the session store, shared with other sessions) between A's and B's runs (K1 to K2 about 14 min, K1 to K4 about 33 min in the record's `K-times.tsv`). JVM warnings only under host resource pressure (threads, memory) | 15 of 15 compared stderr files are exactly the domain line, `read=28` (`record-scan.out`) | **Yes (F41)**; latent second field: JVM warnings |
| 2 | `KSteps.java`:166 (result lines, K2/K4 against K1) | exit and `KRows.Report` (rows, totals, passed, limits, crashes) | `jvm ms`, `model ms` dropped (`KRows.java`:10, :91); memo marks stripped (:75, :62) | timeouts, crashes, not-run counts | Not as compared: a limit or crash on either side is inconclusive before the comparison (`KSteps.java`:115-118, unplanted lines) | 22 rows files equal by index | No |
| 3 | `K5.java`:149, :154 (K5b, K5b A-again `sameRows`) → `KSteps.java`:166 | `KRows.Report` of K5a against K5b (and A-again) | as 2 | the `timeouts=` column of every row, the detail totals (`N JVM timeout(s), N model timeout(s), N crash(es)…`), `limits`, `crashes` | Yes: K5's lines run `planted`, so `KSteps.java`:115 skips the limit/crash check; `K5.failingPlantLimit` (:80-93) reads only W's row, W's method and the throwing witness. A wall-clock limit or a crash on any other result of a K5 line (the diff: 4223 methods, 190630 rows) under load reaches the comparison: RED, not inconclusive | totals equal: `0 JVM timeout(s), 1 model timeout(s), 0 crash(es)` both sides (S's own limit) | **Yes** |
| 4 | `K5.java`:161 (`steps.equal("K5c",sa,sc)`), :163-165 (K5d upper empty, lower unchanged) | raw store walks; upper empty | none (raw bytes) | which results K5a stored | Yes, with 3: a result that reached its limit in K5a is not stored; K5c/K5d recompute it and, finishing this time, write it: `whole-store walks differ` / `upper is not empty` | K5c passes; K5d upper empty | **Yes (with 3)** |
| 5 | `MutationAcceptance.java`:29 (step 4, `--jobs 2` against `--jobs 1`) | per entry `status` and `attempts` (suite, profile, exit, rows_run, rows_to_first_mismatch, first, detection) | `seconds`, `detail`, `changed`, memo marks excluded (:14) | exit, rows_run, detection, status when a mutant's row reaches a JVM/model limit or its worker dies | Yes, only by a limit or a crash on one side (jobs 2 doubles the load); one suite worker each (`RunCatalog.suiteJobs`:1368) so the stop order is fixed otherwise. A STOP (exit 2), no inconclusive route | 2 entries equal; excluded `detail` differs 103 / 11 | **Yes (conditional on a limit), fail-safe** |
| 6 | `KSteps.java`:199-203 (`samePreparation`, :233, :254) | fixture file hashes, prepare-A against prepare-B | none | class and `kotlin_module` bytes | No (compiler output; tree paths differ and would already show) | 3591 files equal | No |
| 7 | `KSteps.java`:222-224 K2 (:244, `sa` against `sab`) | raw store walks | none | an entry B writes | No: `sab` is a byte copy of `sa`; K1's lines are limit-free (else inconclusive), so B can only hit | passes | No |
| 8 | `KSteps.java`:225, :247 (K3 upper empty, `sab` unchanged) | absence / identity of writes | none | none | No | passes | No |
| 9 | `KSteps.java`:251-257, `K5.java`:150-158 (`KStores.differences`, `sameNondeterminism`) | normalized store walks, then A-again's differing lines | `millis` lines and numeric-first-line clock files (`KStores.java`:21-27) | other volatile store bytes | Masked; residual line differences must repeat in A-again | `K4.differences` empty | No |
| 10 | `KSteps.java`:226-229 (`layout`) | one run against a rule | - | - | - | - | No (one run) |
| 11 | `K0.java`:209 → `GateListing.same` (:57-67) | A's against B's listing: lines (name, `JAVA_OPTS`, words), store-function bodies, row names | copy, store, control, every `owner/tmp` entry (suffix to `<temporary>`), install key (`K0.java`:153-155, `GateListing.java`:30); `date` stubbed (`gate-listing.sh`:36); rows to their first field (`GateListing.java`:68) | rows' time columns (projected away) | No: in 40 listings no word holds an unmasked host value (only the stubbed dates); every A/B rendered pair differs only in `content hash of the checkout ok 5.8 / 39.3 - -`, which the projection drops | `record-scan.out` | No |
| 12 | `K0.java`:214, :250 → `GateListing.freshNames` (:69-82) | the two dates' listings | as 11 | as 11 | No today; note: a difference here makes the line `Fr` (dropped from Λ-W), not red | fresh = only `near-miss suite (50 programs, fresh seed)` (date-seeded) | No |
| 13 | `K0.java`:230 | live gate suite word lists against `mutation/gate-suite-lines.tsv` | `--since` to `<r>` | none | No | equal | No |
| 14 | `K0Cases.java`:73-81 (P37) | listings, same store / separate stores | as 11 (:51-52) | as 11 | No | passes | No |
| 15 | `K0.java`:122-133 (`judgeTrace`) | one trace against a fixed table | - | kind counts, `handles N` (includes the helper's O_PATH opens of host entries) | records only, compared to nothing | records | No |
| 16 | `RouteComparison.java`:26-33, :40-44 | real gate rows' names against the retained listing's names; retained listing against its own digest | names only | rendered listings hold row times, so a listing's digest is no identity across runs | no code compares digests across runs | - | No |
| 17 | `CompareTestReads.java`:164-182 (T pairs) | base T's red set against the plant T's | key: kind, call, flags, refused, path (:12-14); store temporaries projected (Z2, :96-120); `T-count`, `T-unknown`, `T-fill` not compared | none in the key (no pid, no time) | No: base passes red-free; the plant's expected rows (with its pids) come from the same run's printout | series passes | No |
| 18 | `KPass.java`:172 | pass's snapshot digest against the acceptance's | content: path, exec bit, bytes (`RunCatalog.java`:4398-4409) | none | a change between the freezes is a stop by design | passes | No |
| 19 | `KPass` judge, seed, pass; `MutationAcceptance.caught` (:19-24) | one run against rules / the catalog's selection | - | limits: inconclusive (`KPass.java`:143-149) | - | - | No (one run) |
| 20 | `RunCatalog.java`:1843-1849 (Δ1), :2134 (MC2 `equalTrees`), :2254-2271 (`changedParts`) | jar entries; dump documents | none | none (record dumps: 0 errors) | No | - | No |
| 21 | `RunCatalog.java`:2161-2166 (`compareStandin`) | control's and stand-in's `mutation-close/result/judged`, `evidence:` lines | both must PASS first | counts only in passing output | No (a limit fails PASS first: a stop) | - | No |
| 22 | self-test (`mutate --self-test`, K1/K2/K4 line 7) | in K: the exit only (`KSteps.java`:133, :166) | - | its checks compare in-process values, or a fresh JVM's whole stdout/stderr with constants (`RunCatalog.java`:4895, :5059-5060); stalls planted, not waited for (:4523-4524) | only via JVM resource warnings (as 1's latent field) | exit 0 | No (latent as 1) |
| 23 | `ControlCheck`, `KLines.selection` (:82-85), `FixtureSelection.cover` | static listings, install models | - | - | No | - | No |
| 24 | K (a)-(c): `KeyCode.java`:50-73, `KeepCode`, `ShapeCode`, `ChangedPaths` | jar entries / instructions / files, A against B | `META-INF/` excluded | none | No | - | No |
| 25 | `K0.java`:83-93 (install copy); `TraceRecord.verifyDelegations` | copy against source; rows within one trace | - | - | No | - | No |
| 26 | `CodeCacheReading`, `CodeCacheCases`, `KRuleCases`, `K5Cases` | one reading / stand-ins | - | - | - | - | No |
| 27 | `overlay-pass.sh`, `key-check.sh`, `test-reads.sh` | nothing (empty-scratch checks of one run) | - | - | - | - | No |

Records that carry host values and are compared to nothing: `commands.tsv`, `K-times.tsv`, `K5 … result … wall= CPU=`, the
`.judgment` files (`end <pid> 0`, handle counts), `fill` records, the rendered listings' row times.

## 2. The members

1. **F41, `KSteps.java`:162-163.** The domain line on every no-result line's stderr, compared whole. `read=` and `withheld=` count
   host directory entries (sect. 3). Measured: `domline2.out` 43 → 44, RED; `probe.out` (c) a directory beside the denied path
   `read+1`, (d) a link into it `withheld+1`. K (d)'s own count today: `read=28` = 22 grants in `/` (23 entries, `cache` entered) +
   6 in `/cache` (`achates-lean achates-tier c1-logs elan entry-test.EFR3HA gradle`; `achates` withheld), equal to the record's 28.
   Same sites, latent: HotSpot warnings that only host pressure produces (UL lines on stdout with `[N.NNNs]`, VM warnings on
   stderr), other than Ч's exact block. Not seen in the record; not planted here.
2. **K5's planted lines, `K5.java`:149 and :154 → `KSteps.java`:166; with `K5.java`:161-165.** A limit or crash on an unplanted
   result of a K5 line is compared (RED), since `planted` skips `KSteps.java`:115 and `failingPlantLimit` reads only W and the
   throwing witness. The plan's inconclusive sources (`plan/M5-tasks.md`:3241) name "a line outside K5's plants" and "K5's planted
   failing results", not this. K5c's store equality and K5d's empty upper follow (a limited result is not stored, so it is computed
   again). Code reading; record equal (S's one model limit only).
3. **The acceptance's jobs comparison, `MutationAcceptance.java`:29.** Attempt fields change when a mutant's row reaches its
   JVM/model limit or its worker dies on one side; STOP. Code reading; record's two entries equal.

Same host source, not a comparison: a dangling or looping link in `/` or in an ancestor of the denied path stops the helper
(`NativeDomain.real` → `toRealPath`, :46): `probe.out` (e) `STOP: domain helper failed: java.nio.file.NoSuchFileException`,
(f) `… Too many levels of symbolic links`, exit 2. That stops any confined command of K0 to K5, the pass and T's domains.

## 3. The domain line's fields (`NativeDomain.java`:160-170)

| Field | Decided by | Code | Can change between A's and B's runs on one host |
|---|---|---|---|
| `abi N` | the kernel (`landlock_create_ruleset(NULL,0,VERSION)`) | :160 | No (a boot); differs across kernels |
| `read=N` | the host: entries of `/` and of every directory on the way to each `--deny-read` path, less the entries entered, the withheld, and any whose O_PATH open fails at that moment | :76-86 (`reads`), :67-74 (`grant` counts only an opened fd) | **Yes**: any entry made, removed or renamed there (K (d): `/` and `/cache`; the review's case: `/var/tmp` and below) |
| `withheld=W` | the host: entries there whose real path lies beneath a denied path (the store itself, and any link into it) | :82 | **Yes**: a link into the store made there; absent key when 0 |
| `write=K` | K's form: the scratch (`--scratch`) and `/tmp` when `--tmp` | :167-168 | No (K1-K5: 2; K0's listings: 1, `probe.out` (b)) |
| `write-file=1` | constant: `/dev/null` | :169 | No |
| `; no TCP; abstract UNIX/signal scopes` | constant | :170 | No |
| key order, line position | `TreeMap` (:66); printed before `execve`, so always stderr line 1 | :170, :174 | No |

## 4. Other consumers of the domain line

- `frontend/cli/src/test/java/achates/cli/MutationDomainTest.java`:61: `domain: abi ([0-9]+)` must be found in `DomainProbe driver`'s
  output and be ≥ 6; the driver prints the helper's stderr file (`DomainProbe.java`:130). :73, :75 use `endsWith("refused\n")` /
  `("made\n")` on merged output (the line precedes the command's).
- `tests/fixtures/review/M5-mutdeep-f2/tools/DomLine2.java`: prints `Files.readAllLines(o.stderr()).getFirst()` for each run before
  `compareRows`; with an empty stderr this throws (`NoSuchElementException`), so `domline2.sh` would say "not PASS" for another
  reason. `step2.sh` (`domain`, :315-352) prints the line (`grep -v`) and reads results with `tail -n 1`; no assertion on its text.
- `K0Cases.java`:64 reads `listing.err` for `process runners differ` only.
- Not readers: `KReads` (only `mutation-*` lines, :41), `KRows` (stdout), `CodeCacheReading` (exact VM-warning patterns), `K5.has`
  (named texts), T (`TestReads`, no helper line), the trace judges (the helper's O_PATH opens are `directories`/handles).
- Readers of `compareRows`/`mask` a repair must keep: `KRuleCases.java`:68-107 (ш0 equal; `stderr` and `extra-line` changes red;
  `mask(file,tree,store,owner)`), `CodeCacheCases.java`:37; run by `MutationKDriverTest` (`sha`, `ch`).
- Records: retained `stderr.masked`, `listing.err`; `tests/fixtures/review/M5-mutdeep-f2/expected/step2-r1*.txt`; older notes' probes
  (e.g. `docs/notes/m5-mutdeep-f2-j7/probe.sh`:104 greps it).
