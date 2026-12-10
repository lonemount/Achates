# M5-mutdeep-f2, the twenty-ninth note: the implementation review's round 1, F40 to F43, by class

Architect, 2026-10-16, on `cbad5808` (the reviewer's round 1 at `89b1959e` and its addendum at `cbad5808`, on the builder's `63a05725`).
The plan's text is the twenty-ninth note to the fourth amendment in `plan/M5-tasks.md`, and the decision "M5-mutdeep-f2, step 2, round 1's
F40 to F43 by class" in `docs/decisions.md`. This file holds what was run and found; the scripts and their outputs are in
`docs/notes/m5-mutdeep-f2-n29/`. Nothing here wrote `/cache/achates`; no K (d), acceptance line, gate or Gradle build ran; every scratch was a
new directory beneath `/var/tmp`. The container: four cores, a quiet host (load about 1 to 3 while these ran).

## 1. F40: a pipe into a reader that can stop before its input ends, under pipefail

**The class.** A pipeline whose reader can exit before its input ends (`grep` with `-q`, `-m`, `-l` or `-L`; `head`; `sed` with `q`;
`awk` with `exit`; a loop that breaks; `cmp`; a command that reads nothing), where the writer's status decides something (pipefail, a
`PIPESTATUS` read, errexit), and the writer can write after the reader's exit. The writer then dies of SIGPIPE (141), and under pipefail the
pipeline fails although the reader found what it looked for. Whether it happens depends on the kernel's scheduling, unless the writer's
output exceeds what the pipe holds after the reader's exit, which makes it certain.

**What decides whether a member can fire** (measured; `f40-readers.sh`, `f40-jvm.sh`, `f40-sizes.sh` and their `.out`/`.tsv`):
- *The reader.* `seq 1 3000000` into GNU grep under pipefail, the first line matching, 20 runs each: `grep -q` and `grep -m1` kill the
  writer 20 of 20; `grep > /dev/null` and `grep -c > /dev/null` 0 of 20 (GNU grep drains its input when its output is `/dev/null`: an
  implementation choice, not a documented rule); `n=$(… | grep -c …)` 0 of 20 (`-c` must read to the end to print its count).
- *The writer.* A JVM ignores SIGPIPE: two million lines into `grep -q`, statuses `0 0` in 3 of 3 runs. bash's `printf` and `declare -f`
  write a body of up to 4,096 bytes in one write, so a reader cannot exit before it.
- *The sizes.* Of the sourced gate's 172 functions, five bodies exceed 4,096 bytes (`_reads_parse` 5,497, `keys_plant` 4,286, `keys_rows`
  4,569, `prove_keys` 5,861, `self_test` 74,481); only `self_test` matches either of the listing's two rules (the store rule, first at byte
  45,225). The runners `bg_begin` (2,351) and `step` (2,188) are taken by `:17`'s `/usr/bin/timeout ` test before its `grep` runs.

**The sweep** (`f40-scan.py` → `f40-scan.tsv`; `f40-classes.tsv`). Every pipe into such a reader in f2's shell (`mutation/*.sh`, and the
shell strings that `mutation/*.java` starts) and in `main`'s shell that the gate, K's listings or the acceptance run (`scripts/*.sh`,
`bin/achates`, `Makefile`, every `tests/fixtures/review/*/**.sh` but f2's own set, which the gate does not run): 221. The pipefail state of
each is read from its file: set there, sourcing `scripts/gate.sh`, or sourced by it (`gate-budget.sh`, `gradle-env.sh`, `memo.sh`,
`review-reads.sh`, `review-loaded.sh`, `gate-budget-test.sh`, `gate-table-test.sh`), with `set +o pipefail` read (C1-S2-f2's `attacks.sh`).
40 rows run under pipefail; each was read by hand:
- **Members, f2's: two.** `mutation/gate-listing.sh`:20 (F40: `self_test`) and :17 (the same form; no body fires it today).
- **A member, `main`'s, that can fire: one.** `scripts/review-loaded.sh`:87, `find | sort -rn | head -1 | cut`: `sort` dies when the hints
  listing exceeds one write (about 40 hint files), and the status decides (`|| hint=""` at `review-reads.sh`:262 and
  `review-loaded.sh`:150, :188; then `hint=whole`). The effect is the conservative cut (the whole set). Not f2's; not in K (d), whose
  listings run on new empty stores (no hints). Recorded for `main` under "Findings"; no change here.
- **The rest:** 17 diagnostics on a red path or a status not read, 9 that cannot fire (one write, a JVM writer, or a negated test that
  reads to the end), 6 loops with no `break` (they read to the end), 4 not run by the gate, K or the acceptance.

**The repair's form, measured** (`f40-proto.sh` → `f40-proto.out`): the rule's lines as `race2.sh` copies them, in two forms: as built, and
with :17's and :20's tests reading each body to its end (`task_count=$(printf … | grep -cE '<same pattern>')`, the function taken at
status 0, left at 1, any other status a STOP naming the function). On HEAD's gate: as built, 16 of 40 quiet runs stop (`STOP: store
functions differ`); the counting form 0 of 40. On a planted gate whose `self_test` body is 1 MiB with its first match in its first line:
as built 3 of 3 stop (certain, no race); the counting form 0 of 3. The change is six lines.

## 2. F41: a compared line that carries host state

**The class.** A text compared between A and B, or between two runs, in which a field is decided by the host, the time or other processes
rather than by the compared command and its inputs: counts of a directory's entries outside the tree, store and owner; wall or CPU time;
a limit reached or a worker lost under load; pids, dates, temporary names; the JVM's own lines about its resources.

**The sweep** (a helper session of mine, every finding re-read by me; `f41/sweep.md`, its table of 27 comparison sites; `f41/probe.sh`,
`f41/domain_count.py`, `f41/record-scan.sh`, `f41/run-domline2.sh` and their outputs). Every comparison under `mutation/` and the
self-test's in `RunCatalog.java`, read against the builder's retained K (d) record (`K-d-m5-f2-n24-K-first.MbmtvKfb`). Members:
1. **F41, `KSteps.java`:159-163** (`compareRows`, the lines that judge no result; from K2 :239, K4 :250, K4's A-again :255). Each stderr's
   first line is the domain helper's (`NativeDomain.java`:170). Its fields (`f41/sweep.md`, section 3):
   - `abi N`: the kernel's Landlock version (:160). Fixed for a boot.
   - `read=N`: the entries of `/` and of each proper ancestor of each denied path that the walk grants (:75-86, :67-74). **Host state.**
     K (d)'s count today, 28: 22 of `/`'s entries (the 23rd, `cache`, entered) and 6 of `/cache`'s, `achates` withheld; the record's 28.
   - `withheld=W`: the entries there whose real path lies beneath a denied path (:82); the key is absent when W is 0. **Host state.**
   - `write=K`: K's form, the scratch and `/tmp` under `--tmp` (:167-168): 2 in K1 to K5, 1 in K0's listings.
   - `write-file=1`, the key order, the constant suffix, the line's place (first): constants.

   Measured: the reviewer's `domline2.sh` word for word, `read=43` then `read=44`, `RED K2 output differs at line 1` (`f41/domline2.out`);
   a directory made beside the denied path adds 1 to `read`, a link into it 1 to `withheld` (`f41/probe.out`). In the record, all 15
   compared stderr files are exactly the domain line, `read=28`. *At the same sites, latent:* a HotSpot line that only the host's
   pressure produces (a VM warning, a unified-logging warning or error such as a thread or memory request refused), other than Ч's
   code-cache block: compared whole, so red on one side. None in the record; not planted.
2. **K5's planted lines, `K5.java`:149 and :154 → `KSteps.java`:166, with `K5.java`:161-165.** K5's lines run `planted`, so the limit and
   crash check of `KSteps.java`:115 is skipped, and `failingPlantLimit` (:80-93) reads only W's row, W's method and the throwing
   witness. A limit or a crash on any other result of a K5 line (the differential's line: 4,223 methods) reaches the comparison of
   K5a's report with K5b's (the `timeouts=` column, the totals): red, not inconclusive; and such a result, not kept by K5a, is computed
   and kept by K5c or K5d (`whole-store walks differ`, `upper is not empty`). Read in the code; the record's totals equal on both sides
   (`0 JVM timeout(s), 1 model timeout(s), 0 crash(es)`: S's own planted limit).
3. **`MutationAcceptance.java`:29** (step 4: the lift line at `--jobs 2` against `--jobs 1`). Each entry's status and attempt lines are
   compared; a limit reached or a worker lost on one side (`--jobs 2` doubles the load) changes the exit, the rows run or the
   detection: a STOP, with no inconclusive route. Read in the code; the record's two entries are equal.

*A neighbour, not a comparison (the same reader, the same host directories):* an entry of `/`, or of a proper ancestor of a denied path,
that is a dangling or looping symbolic link stops the domain helper (`NativeDomain.real` → `toRealPath`, :46; measured both,
`f41/probe.out`), and with it every confined command of K0 to K5, the pass and T. A stop made by another session's link in `/cache`.

*Not members* (each with its reason in `f41/sweep.md`): the result rows (time columns dropped, a limit or crash inconclusive before the
comparison); `samePreparation`; K2's and K3's store checks; `KStores` (time lines masked; a residual difference must repeat in A's
second run); `GateListing.same` (every word masked; rows cut to their names); `freshNames` (it reads only listings that `same` already
found equal across A and B for that route and date, `K0.java`:209 before :214, so a host value is a stop there first); K0's trace
judgments, `RouteComparison`, `CompareTestReads`, KPass's snapshot digests, Δ1, MC2's equalities, `compareStandin`, the self-test (K
reads its exit), K (a) to (c), and the three shell scripts.

## 3. F42: the tracee's own literal reached through `/proc`

**The class.** Y2: "X3 covers the tracee's own `/proc` entries up to and including the literal's link. Beneath it, a refused component is
X4's (`unknown`), never a stop." The head decides "beneath" by the path's names (`ownProc`, `NativeTrace.java`:175-180: `cwd` or `root` as
the third name, `fd` with two more names), so every way that puts other names before the link (`/proc/<pid>/task/<tid>/…`) reads as the
tracee's own state, and a refusal beneath the literal stops the trace.

**Every way, measured** (`f42/stand.py`, `f42/probe.sh` → `f42/probe.out`; the built tracer compiled from the checkout as `step2.sh literal`
compiles it; a working directory deeper than `PATH_MAX`, so its link is a literal by Y1, a mode-000 directory in it, one refused open
beneath it per way; `T-` ways from a second thread):

| way (the open's path) | from the leader | from another thread |
|---|---|---|
| `/proc/self/cwd/…`, `/proc/self/fd/<n>/…` | exit 0, `-13 unnamed` | exit 0 (cwd) |
| `/proc/<pid>/cwd/…` (the group's id) | exit 0 | — |
| `/proc/<tid>/cwd/…` (the thread's own id) | — | exit 0 |
| a relative name (the cwd base), a `dirfd` base | exit 0 | exit 0 |
| `/proc/thread-self/cwd/…`, `/proc/thread-self/fd/<n>/…` | **STOP** | **STOP** |
| `/proc/<pid>/task/<tid>/cwd/…`, `…/task/<tid>/fd/<n>/…` | **STOP** | **STOP** |
| `/proc/<pid>/task/<leader>/cwd/…` from another thread | — | **STOP** |
| `/proc/<tid>/task/<tid>/cwd/…` | **STOP** | **STOP** |
| `/proc/thread-self/exe/x` | exit 0, `-20 absent` (ENOTDIR: a link to a file, never a refusal) | — |
| not dumpable (`prctl(PR_SET_DUMPABLE, 0)`), a relative name and `/proc/thread-self/cwd/…` | STOP at `/proc/<pid>/root`, `fd-owner=0` (X3 (d)) | — |

Members: every way through `task/<tid>/`, 11 of 21, from the leader or another thread, by `thread-self` or by ids; each stop reads
`read=stat /proc/<pid>/task/<tid>/{cwd,fd/6}/denied/x errno=13 (EACCES) fd-owner=1000` (dumpable, so not X3's (d)). Read, not run:
`map_files/<range>` and `ns/<x>` are links to non-directories (ENOTDIR beneath, as `exe`); `root` is a literal only for a foreign root
(Y5 (b)), which this container cannot make without privilege; another thread's or another process's entries by their own ids are not the
tracee's own (`ownProc` false: X4's or Π's, never a stop by `ownProc`).

**The repair's form, measured** (`f42/proto.sh` → `f42/proto.out`): a copy of `NativeTrace.java` in which the walk (`canonical`) holds
whether the component it reads lies beneath a literal it took (Y1's `literal`), and `ownProc` answers "not the tracee's own" for every
read the walk makes there (six lines). All 21 ways give exit 0 and the refused open's row `openat -13 unnamed` (`exe` beneath: `-20
absent`); both non-dumpable stand-ins still stop at `/proc/<pid>/root` with `fd-owner=0`. By construction no row changes where the head
did not stop: `ownProc` is read only in branches that then throw.

## 4. F43: a review set that launches RunCatalog, or answers for the CLI, in a form f2's runner refuses or does not read

**The class** is the twenty-eighth note's. Its sweep ran every set in the gate's form only; F43's three sets launch the runner only in
their `--deep` parts, which the deep tier runs (`scripts/gate.sh`:1136-1139: every `run.sh` that holds `--deep`, run as
`bash "$run" --deep .`).

**The sweep** (a helper session of mine; the three members re-read by me; `f43/sweep.md`, `f43/deep-sets.tsv`). The 63 sets with
`--deep` parts, each read (what its `--deep` part runs, and each tool it runs), by five classes:
- (a) launches `mutation/RunCatalog.java`, and (d) reads the runner's lines or layout: M3-T18, M4-F4 and M5-F3a, the same three, and no
  other;
- (b) runs `achates mutate`: none; (c) a stand-in CLI, root or toolchain that a runner drives: none (M3-T13a's stand-in drives
  `scripts/determinism.sh`; M5-T10b-port's repository and M5-cpubudget's stand-in gate drive the gate's own functions);
- (e) none of these: 60.

Six `--deep` parts run a CLI command whose exit or form f2 changes (M4, M4-T3b, M4-T6, M5-F4, M5-T2c, M3-T6); none can turn a pass into
a fail: an L2 failure is red under either exit, and their patterns cannot match the build tool's lines that f2 forwards to stderr.
M5-T1d-d3 accepts 0 or 1 on a root with no runtime, but its probes are all REJECT with static-read evidence: no pack is built.
M5-deeprow-f1 plants `DiffUnits.java`, which f2 changes: measured, each of its five substitutions still changes one line and compiles.

**The rest of `make deep` and C1's step 3:** `mutate --self-test` (`gate.sh`:1178) and `mutation analysis` (:1299) go through
MutateCommand. In the gate's form, only M5-F3b-f2's check 3 launches the runner (Ц); in `reads_prove`'s form, measured, all ok (151 ok,
46.5 s). C1's step 3's three lines go through MutateCommand. Measured on its first line, from a private clone: the runner ran in its
private directory (mode 700), `--class-path D/cp D/RunCatalog.java`, no JVM option, `LANG LC_ALL PATH` only, with `--source-digest`,
`--result-store` and `--toolchains`: table L's; phase A passed; at about 190 s, `planting rt-ishl-mask6 ok: … status=caught`.

**The members, measured** (`f43/launch-probe.sh` → `f43/launch-probe.out`, on a private clone of the head with the worktree's install):
- *As written* (part i): each launch exits 2 with the refusal line and makes no scratch. M3-T18's reader then gives 105 FAIL lines;
  M4-F4's and M5-F3a's runs FAIL on a missing `jp/`.
- *By table L* (part ii, each stopped at its first entry line or 300 s): M4-F4 `own-off-alias-args applies, compiles, changed 39 (41 s)`
  at 180 s; M5-F3a `ir-reader-long-const-wraps-32 applies, compiles, changed 141 (10 s)` at 278 s; M3-T18 no entry within 300 s (it
  builds four controls first). Each printed one stderr line first, `mutation-snapshot<TAB><64 hex>`, which M3-T18's reader FAILs (part
  rd); its entry lines it reads. The kept scratch: `shared/{tree,cli,fixtures,dump,plants/<component>/{tree,install,dump}}`,
  `m/<id>/{root,tree,install,dump,store,env}`, `control/`; no `jp/`. The kept snapshot is read-only (16,557 directories of mode 555), so
  a plain `rm -rf` leaves it. 2.2 GB shared, about 195 MB per kept entry.
- *The sets' judges on f2's dumps* (part rj, through a `jp/` view of links): dumps5's rule on `ir-reader-long-const-wraps-32`, 0 FAIL
  (141 changed parts, 15 of them the seed set's generated parts that f2's dump adds); dumps4's on `own-off-alias-args`, 0 FAIL (39, none
  generated). M3-T18's 21 not-applicable pins are not measured: one whose entry changes a generated part would now print `changed n>0`.
- *`achates mutate`* takes `--check-patches`, `--with-waiting`, `--keep`, `--scratch`, `--only` and `--root`
  (`MutateCommand.java`:31-48), builds table L itself (:148-168), passes `ACHATES_CACHE` as the result store, and forwards the runner's
  two streams on two threads with its exit (:170-176). Ц could not launch through it (its root was a stand-in with a script install);
  these three sets' root is the checkout.

## 5. What reads the repairs, and what reruns

**What the repairs change:** `mutation/gate-listing.sh` (Б1); `mutation/KSteps.java`, `K5.java`, `MutationAcceptance.java`,
`NativeDomain.java` and `GateListing.java` (Б2); `mutation/NativeTrace.java` (Б3); cases in `frontend/cli/src/test`; three review sets'
files (Б4). No main source of the CLI, so no jar of either install; no build file; nothing of `scripts/`.

**What reads them:**
- K (d): K0's listing script (Б1), its comparisons (Б2), K0's traced listings and the domain of every confined command (Б2 (e), Б3).
- The self-test: its checks run under item 14's trace (Б3).
- T: its tracer (Б3) and its domain helper's walk (Б2 (e)); the CLI's tests, which gain cases and compile the changed classes.
- The overlay pass (`KPass`): the domain helper (Б2 (e)) and `KSteps`' readings. Б2 (e) changes the helper only where it stopped, and
  (a) to (c) only where a line held the helper's line in a no-result comparison, a HotSpot line, or a K5 plant: none in the pass.
- The gate: the CLI's tests, `mutation/`'s self-test step and the three sets' keys.
- Not read by: `mutate`'s runs (they compile `RunCatalog.java`, unchanged, and run the install's product commands, unchanged), except as
  bytes of the snapshot and of the verdict memo key; S's bindings (the build file is unchanged); `FixtureSet` (no `.java`, `.kt` or `.asm`
  file of a review set changes).

**Stands,** each as a record of its commit: step 4's five lines (runtime on `02c717da`, the other four on `b633dea5`; each ran on its own
new empty memo); step 1b's T1 to T8, W1 and every N0 S binding on `02c717da` (Б3 changes a row only where the head stopped, and no plant
made such a row; the judge and the build file do not change); the gates on `b633dea5`, `aa22a1cd`, `f28b26c6` and `9a4bea28`, the T0 and
the route comparison on `9a4bea28`, and the full K (d) on `02c717da`.

**Reruns,** once each on the builder's last commit, in the acceptance's order: the self-test and the forced I6; base T alone in a new
series; traced K (a) to (c); the reviewer's reproducers (`step2.sh race literal`, `race` with `RACE_TRACED=1`, `tools/domline2.sh`); the
repaired `MutationAcceptance` on the two retained lift reports; the full K (d); G1 and the gate; one `make t0` and the route comparison;
the review request.

**Not this round:** a `run.sh` for the reviewer's own set (its round 1 asked for one). K0 requires the gate listings of `T_A` and `T_B`
to be equal (`GateListing.same`, `K0.java`:209: `gate listings differ by name and word vector`), and the record's gate listing names all
87 sets by a line each: a set listed in `T_B` only stops K (d). For the same reason Б4 keeps each of its three sets' listing lines (the
`--deep` word, no `gradlew`, its `reads` file as it is).

## 6. What ran

All from the worktree's root, each in seconds to minutes, scratch beneath `/var/tmp`, removed after:
- `python3 docs/notes/m5-mutdeep-f2-n29/f40-scan.py > …/f40-scan.tsv` (about 1 s); `f40-classes.tsv` written by hand from it;
- `bash …/f40-sizes.sh` (about 5 s), `bash …/f40-readers.sh` (about 30 s), `bash …/f40-jvm.sh` (about 10 s), `bash …/f40-proto.sh 40`
  (53 s);
- `bash …/f42/probe.sh` and `bash …/f42/proto.sh` (about 8 s each);
- the F41 helper's: `f41/run-domline2.sh` (7.0 s), `f41/probe.sh` (2.9 s), `f41/record-scan.sh` (0.1 s), and reads of the code and the
  retained record;
- the F43 helper's, each part of `f43/launch-probe.sh` alone under `timeout 360` at `nice -n 10` on a private clone of the head: i 27.2 s,
  ii M3-T18 308.1 s (its own 300 s limit), ii M4-F4 221.0 s, ii M5-F3a 288.4 s, iii 195.7 s, rp 46.6 s, rj 0.8 s, du 2.5 s, rd 0.1 s; none
  cut by the timeout; the runner's kept scratch of part iii (2.3 GB in `/tmp`) removed after it.

No K (d), acceptance line, overlay pass, gate, `make deep` or Gradle build. Nothing written to `/cache/achates`. The hook's `make t0`.
