# C1 — tasks

C1's steps and their order are in `plan/C1.md`. The command lines up to step 3 are in `plan/M5-tasks.md`, "Commands": the milestone token stays M5 until C1's hand-off.

This file holds the tasks that C1's runs find, from C1-S2-f1 on. Each task has its tag, its roles, what it depends on, what may run beside it, its acceptance and its command lines.

## C1-S2-f1 · [untrusted] · architect (done), then builder — t0's Gradle key and what the build reads

**Why.** C1's step 2 stopped at its gate portion's deep self-check, "gradle tests without the paths t0's key leaves out".
- `GRADLE_LEFT_OUT` (`scripts/gate.sh:862`) leaves out `docs/promise` as a whole.
- `:frontend:license:test` reads `docs/promise/licenses.md`, which has been its declared input since 2026-10-06.
- So the key of t0's Gradle step, and of the gate's, did not hold a file that a test reads.

Decision "C1-S2-f1"; evidence `docs/notes/c1-s2-f1.md`.

**Depends on:** nothing to merge first. The branch `C1-S2-f1` is off `main` `a994ec69`.

**Beside it:** triage's `C1-S2` (records only), and any session that only edits and commits. Not beside a long run or a merge gate.

**Paths:**
- `scripts/gate.sh`;
- one init script under `scripts/`;
- `docs/notes/c1-s2-f1-build.md`;
- `docs/runs/M5.md`;
- `STATUS.md`.

No trusted path changes (the freeze at `c1-trusted-b` stands), and no fixture, golden, build file, `build-logic/` source or file under `docs/promise`.

### Step 1 (builder)

1. **The change in `scripts/gate.sh`** (the note, section 4):
   - **G1.** In `GRADLE_LEFT_OUT`, replace `docs/promise` with `docs/promise/APPROVED.lock`, `docs/promise/assumptions.md`, `docs/promise/proof-templates.md`, `docs/promise/same-behavior.md` and `docs/promise/soundness.md`. The comment above the array says why `licenses.md` is not among them.
   - **G2.** The check of what the build reads against `gradle_left_out`:
     - the listing by an init script, in one Gradle invocation that runs no task: `--dry-run --no-configuration-cache`, over the graph of `build :frontend:cli:installDist`;
     - the comparison, with no exception;
     - its place inside the gate's "gradle build" step, after `./gradlew -q build` passes. The step's key also holds the init script's bytes;
     - the alone form `--check-gradle-reads`, in the `case` and the usage line.
   - **G3.** `gradle_tree` hashes the text of `GRADLE_LEFT_OUT` beside the files.
2. **Self-test cases**, in the block "the keys of t0's Gradle steps":
   - a change to `docs/promise/licenses.md` changes the Gradle steps' key;
   - a change to each of the five named texts leaves the key as it was;
   - a new file under `docs/promise` changes the key;
   - an entry added to `GRADLE_LEFT_OUT` that names no file changes the key (G3);
   - the comparison, fed a listing and with no Gradle run, fails in three cases. Each failure line names the task, the kind, the path and the entry. The three cases:
     - a path equal to a left-out file;
     - a path below a left-out directory;
     - a path that holds a left-out path (`docs`).
   - The comparison passes for a path in the key.
3. Commit through the hook's `make t0`.
4. **The acceptance**, each command once, in the foreground, in this order, after that commit:
   ```
   bash scripts/gate.sh --self-test              # "self-test: all ok"
   bash scripts/gate.sh --check-gradle-reads     # exit 0; the listing holds :frontend:license:test's input and its achates.license.allowlist at docs/promise/licenses.md; its CPU s recorded
   # the plant, in the working tree only: docs/promise back into GRADLE_LEFT_OUT, for the line G1 replaced
   bash scripts/gate.sh --check-gradle-reads     # fails, with exactly two lines: :frontend:license:test, input and achates.license.allowlist, docs/promise/licenses.md, entry docs/promise
   git checkout -- scripts/gate.sh               # the plant goes; nothing of it is committed
   bash scripts/gate.sh --prove-t0-key           # the deep self-check alone (install_scratch && gradle_scratch): exit 0
   make gate                                     # once
   ```
   - **`--prove-t0-key`** runs every module's tests without the build cache, in a copy without the left-out paths. Its first run stopped after 224.7 s, and its full length is not on record. It may run past ten minutes: wait for it as `agents/builder.md` says for a long command (R10 (b)).
   - **If it fails on another left-out path that a test reads,** that is the same class:
     - the path leaves the list by name, as in G1, with its own self-test case;
     - the record says whether G2's listing named the path, or whether the read is one that Gradle cannot see;
     - `--prove-t0-key` runs again.
   - **Any other failure** of the scratch run: stop, and write it under "Blockers" in `STATUS.md` for the architect.
   - **G2's cost** goes in the record. Above 30 CPU s (judged): stop and report. There is no budget raise.
5. **The record.**
   - `docs/notes/c1-s2-f1-build.md` gets:
     - the listing's lines (paths relative to the checkout);
     - G2's CPU;
     - the plant's output;
     - `--prove-t0-key`'s rows;
     - the reading of the gate's table: which steps ran again besides "gradle build".
   - The gate's table goes in `docs/runs/M5.md`.
   - The task moves to "Done this milestone" in `STATUS.md`, as a line that starts with `C1-S2-f1`. Commit.

6. **Amended at G2's cost stop** (architect, 2026-10-12; decision "C1-S2-f1, G2's cost"; `docs/notes/c1-s2-f1.md`, section 6). The builder's run cost 61.1 judged CPU s. 49.5 of them were the bash comparison: 7,901 rows times 159 left-out lines. The dry run was about 9.
   - **The change:** in `scripts/gate.sh`, `gradle_reads_compare` becomes one awk pass with the same rule: equality, containment in either direction, the checkout itself (`.`); no exception; one line on stderr per failure (task, kind, path, entry); exit non-zero on any. Nothing else changes: not G2's place, its lock, its key, the listing or the self-test cases, which already bind the comparison and must pass as they are.
   - Commit through the hook's `make t0`.
   - **Then the acceptance of item 4, from its first command,** once each, in the foreground, in its order:
     ```
     bash scripts/gate.sh --self-test              # "self-test: all ok"
     bash scripts/gate.sh --check-gradle-reads     # exit 0; the two license rows; its CPU s measured as before (expected about 12; above 30 judged: stop and report)
     # the plant, in the working tree only, as in item 4
     bash scripts/gate.sh --check-gradle-reads     # fails, with exactly the two license lines, entry docs/promise
     git checkout -- scripts/gate.sh               # the plant goes
     bash scripts/gate.sh --prove-t0-key           # exit 0
     make gate                                     # once
     ```
   - Then the record (item 5), with the new measurement beside the first one, and the Done line.
   - No budget, cap, share or limit changes.

**No reviewer step** (decision "C1-S2-f1", item 5).
- G1 and G3 only make the key larger, and G2 can only fail a step.
- The branch changes none of the paths that ask for `docs/reviews/C1-S2-f1.md`.

### Step 2 (operator)

`ops/finish C1-S2-f1`: its merge gate, on a quiet host, with nothing beside it.

### Step 3: C1's step 2, from its start

This runs after `main` has been merged into `C1-S2` (triage's branch), which brings the fix.
- It uses the command line of `plan/C1.md`, "Amended at M5-F3b-f3", (iii), under the same rules ("Amended at C1-S2-f1").
- The first run's log is triage's record. The new run logs to a file of its own.

### Commands

```
ops/agent -d builder C1-S2-f1 continue "C1-S2-f1, step 1 (plan/C1-tasks.md; decision 'C1-S2-f1'; docs/notes/c1-s2-f1.md, section 4): in scripts/gate.sh, G1 (docs/promise out of GRADLE_LEFT_OUT, the five promise texts no test reads in its place, by name), G2 (every task in the graph of build :frontend:cli:installDist: its declared inputs, -D values and set environment, from Gradle's own model, by an init script under scripts/ in a dry run, against gradle_left_out, no exception; inside the gate's gradle build step; --check-gradle-reads alone) and G3 (the list's text in gradle_tree); the self-test cases; the acceptance once in the foreground in its order (--self-test, --check-gradle-reads, the plant and its restore, --prove-t0-key, make gate); the record; the Done line. No trusted path, fixture, build file or promise file. Commit."
ops/agent -d builder C1-S2-f1 continue "C1-S2-f1, step 1.6 (plan/C1-tasks.md; decision C1-S2-f1 (G2's cost)): in scripts/gate.sh, gradle_reads_compare as one awk pass with the same rule and the same failure lines (equality, containment either way, '.', no exception; task, kind, path, entry on stderr), nothing else; the self-test cases unchanged; commit through the hook's make t0; then the acceptance once each in the foreground in its order: --self-test, --check-gradle-reads measured as before (CPU s recorded; above 30 judged, stop), the plant and its restore, --prove-t0-key alone, make gate once; the record; the Done line. No trusted path, fixture, build file or promise file. Commit."   # after G2's cost stop
ops/finish C1-S2-f1                               # its merge gate on a quiet host, nothing beside it
ops/agent -d triage C1-S2 continue "C1-S2: merge main, which brings C1-S2-f1, onto the record of step 2's first run; no run. Commit."
ops/sh -t C1-S2 -d C1-S2 bash -c 'printenv ACHATES_CACHE && DEEP_MUTATION=later make deep 2>&1 | tee docs/runs/C1-deep-2.log'   # step 2 from its start; nothing heavy beside it
```

## C1-S2-f2 · [untrusted] · architect (done), then builder, then reviewer — the keys proof's reading of the reports

**Why.** C1's step 2, second run (head `d312cb8d`), stopped at the deep-only self-check "keys: kept results against fresh runs, per planted change" (`prove_keys`). Under the two plants that keep differential results, 27 and 32 kept results "differed".
- The cause is the proof's own reading.
  - `keys_rows` names a differential row by its fields 7 and 8.
  - Since `804a84dc` (M5-deeprow-f2, 2026-10-10) added `not run` and `stop fail`, those fields are the two wall times. A kept result carries its stored times, and a fresh run measures its own.
- Read by `method (unit)`, every kept result equals the fresh run under both plants. No input is missing from the key, and no run varies.
- Class (c). No kept result is wrong, and nothing is recomputed.

Decision "C1-S2-f2"; evidence `docs/notes/c1-s2-f2.md`.

**Depends on:** nothing to merge first. The branch `C1-S2-f2` is off `main` `78ed871e`.

**Beside it:**
- triage's `C1-S2` (records only);
- sessions that only edit and commit;
- the builder's code and self-test may run beside the operator's sweep of the other deep-only checks.

The acceptance's `--prove-keys` and `make gate` run beside none of these: the operator's sweep, a merge gate, step 2.

**Paths:**
- builder: `scripts/gate.sh`, `docs/notes/c1-s2-f2-build.md`, `docs/runs/M5.md`, `docs/reviews/C1-S2-f2.md` (the request), `STATUS.md`;
- reviewer: `docs/reviews/C1-S2-f2.md`, `STATUS.md`, and a set under `tests/fixtures/review/C1-S2-f2/` only if it reads captured texts alone (no CLI run) and costs under 10 CPU s.

No trusted path changes (the freeze at `c1-trusted-b` stands), and no fixture, golden, build file, product source or file under `docs/promise`. No key of a result moves.

### Step 1 (builder)

1. **The change, in `scripts/gate.sh`** (the note, section 6). The plants, their expectations and `KEYS_FIXTURES` stay as they are.
   - **K1. The reading is the report's, and closed.**
     - `keys_runs` writes each command's stdout and stderr to two files. A failure shows the stderr file's tail.
     - `keys_rows` reads stdout. For the differential's per-method table and conformance's table, the reading holds the header's column names in one list per report.
     - The report must hold that header exactly once, compared with runs of blanks as one.
     - Every line from the header to the totals line is a row of exactly that form, anchored at both ends:
       - differential: the status, seven numbers, then the name to the end of the line less one trailing ` (memoized)`;
       - conformance: the name, the status, seven numbers, then `(memoized)` or nothing.
     - Any other header, or any other line between the header and the totals line, fails the proof. One line names the report and quotes the line.
     - A line of a build report that is not `hit <path>`, `built <path>` or `failed <path>` fails the proof.
   - **K2. Complete and distinct.**
     - The rows read equal the totals line's count (`N method(s) in`, `N operation(s) run`).
     - The differential's kept rows equal its `M memoized`.
     - No name appears twice in one run.
   - **K3. Both directions.**
     - The selection and the fresh run hold the same names; a name on one side only fails.
     - The same holds for base and fresh wherever `<alters>` names the run.
     - The build's selection and fresh reports name the same packages.
   - **K4. Every column but the two wall times.**
     - The result compared is every column of the row except `jvm ms` and `model ms`, which are named in one list beside the header's.
     - Today that is status, rows, mismatch, timeouts, not run and stop fail.
   - **K5. The affected check closed.**
     - Each method that `achates affected` lists must name at least one row of the selection's differential (the name less its ` (unit)`). One that names none fails.
     - The line prints how many listed methods named rows, and how many of those rows were kept.
   - **K6. The reading at the gate.**
     - A function `keys_reading`; the alone form `--check-keys-reading`, in the `case` and the usage line.
     - A step of `tier_gate`, "keys: the proof's reading of the reports":
       - it is queued after "build of generated code" and after the end of the Lean build;
       - it runs in the deep tier's gate portion as the gate's steps do, and not in t0;
       - `BG_TREE` hashes `install_key` and the text of the reading's functions (`keys_rows`, `keys_stale`, `keys_reading`).
     - What it runs:
       - in a directory of its own under `.achates-cache/`, never `$ACHATES_CACHE`'s store, removed after;
       - `bin/achates diff --method all --profile smoke --generated 0 --jobs 2 tests/fixtures/java/spec/Arith.java` and `bin/achates conformance --ops iadd --profile smoke`;
       - each command into an empty store, again over that store, then into a second empty store.
     - What it checks:
       - each output is read by K1 and K2;
       - the second run keeps every result and the others keep none;
       - `keys_stale` (K3, K4) of the second run against the third finds no difference.
2. **Self-test cases**, in a block "the keys proof reads the reports". They are fed captured texts; no CLI runs.
   - Today's differential report (two rows, one `(memoized)`) reads as two rows by `method (unit)`, the kept one marked.
   - These differential reports each fail:
     - a column inserted in the header and the rows;
     - M3's form (six columns);
     - a row missing against the totals line;
     - a name twice;
     - a stray line between the header and the totals line;
     - kept rows that do not match `M memoized`.
   - Kept and fresh rows that differ only in `jvm ms` and `model ms` give no difference. Rows that differ in `not run` give one, and so do rows that differ in `stop fail`.
   - A fresh name absent from the selection fails, and so does a kept name absent from the fresh run.
   - A listed method that names no row of the selection fails.
   - A build report line of another form fails.
   - Conformance's report: today's reads. A column inserted fails, and so does a row missing.
3. Commit through the hook's `make t0`.
4. **The acceptance**, each command once, in the foreground, in this order, after that commit:
   ```
   bash scripts/gate.sh --self-test              # "self-test: all ok", the new cases among them
   bash scripts/gate.sh --check-keys-reading     # exit 0; its lines; its CPU s, judged, recorded (expected about 20)
   # the plant, in the working tree only: in keys_rows, the differential's name read from the two columns before it
   # (the wall times, as fields 7 and 8 did), nothing else
   bash scripts/gate.sh --check-keys-reading     # fails; its lines recorded
   git checkout -- scripts/gate.sh               # the plant goes; nothing of it is committed
   bash scripts/gate.sh --prove-keys             # exit 0, about ten minutes (568.9 s, 1,380.6 CPU s on the log)
   make gate                                     # once
   ```
   - **`--check-keys-reading` above 40 judged CPU s:** stop and report. There is no budget raise.
   - **`--prove-keys` must pass.**
     - Every plant reads 0 differ, by name.
     - The counts are as on the log: 80 methods, 125 operations, 4 packages; 80 kept under isub, 72 kept and 8 run under Arith.add.
     - Each affected line names its matched rows.
   - **If `--prove-keys` finds a kept result that differs by name, under any plant:** stop. That would be (a) or (b). Write the plant and the rows under "Blockers" in `STATUS.md` for the architect. Do not change the comparison.
   - **If the reading refuses a line of a real report** that the self-test did not foresee: stop, and write the line under "Blockers". Do not skip the line, and do not drop a column from the comparison.
   - **Any other failure:** stop, and write it under "Blockers" in `STATUS.md`.
5. **The record.**
   - `docs/notes/c1-s2-f2-build.md` gets:
     - the self-test's new lines;
     - `--check-keys-reading`'s lines and CPU;
     - the plant's output;
     - `--prove-keys`'s lines;
     - which steps of the gate's table ran again.
   - The gate's table goes in `docs/runs/M5.md`.
   - `docs/reviews/C1-S2-f2.md`:
     - first line `status: requested`;
     - the range `main...C1-S2-f2`;
     - decision "C1-S2-f2" and the note's section 6 as what the change implements.
   - The task moves to "Done this milestone" in `STATUS.md`, as a line that starts with `C1-S2-f2`, with "review requested". Commit.

### Step 2 (reviewer)

One round on the diff (PLAN §11.8 bounds it at three), because the proof's comparison changes.
- **The question:** can a report get through the new reading while a kept result differs from a fresh one, or while a row goes unread? Build reports that should be refused and check that they are:
  - a column inserted or moved;
  - a name with a blank in it;
  - a row the totals line does not count;
  - the per-unit table (more than 400 methods);
  - a `(memoized)` row in a fresh run;
  - a stderr line inside the table;
  - a build line of another verb.
- **Not looser than M3's:** on every report that M3's reading read right, the new reading compares at least what M3's compared, and both ways.
- **Runs:** `--self-test` and `--check-keys-reading` alone. No `--prove-keys` and no gate, unless a finding needs one.
- **The verdict** goes in `docs/reviews/C1-S2-f2.md` (`approved`, or `rejected` with findings by class), and the review's line in `STATUS.md`.

### Step 3 (operator)

`ops/finish C1-S2-f2`: its merge gate, on a quiet host, with nothing beside it.

### Step 4: C1's step 2, from its start

- It runs after `main` (which brings C1-S2-f2) has been merged into `C1-S2`.
- It also waits until the operator's sweep of the other deep-only checks (`--prove-reads`, the review sets' `--deep`) has been read, and anything it found is fixed.
- The command line and the rules are those of `plan/C1.md`, "Amended at M5-F3b-f3", (iii). The run logs to a new file.

### Commands

```
ops/agent -d builder C1-S2-f2 continue "C1-S2-f2, step 1 (plan/C1-tasks.md; decision 'C1-S2-f2'; docs/notes/c1-s2-f2.md, section 6): in scripts/gate.sh, the keys proof's reading closed by construction: K1 (stdout apart; each report's header by its column names, exactly once; every line to the totals line an anchored row, else a red naming the report; build lines hit|built|failed only), K2 (rows equal the totals' count, kept equal 'memoized', names distinct), K3 (names both ways: selection and fresh, base and fresh where altered, the build's packages), K4 (every column but jvm ms and model ms), K5 (each listed method names a row of the selection), K6 (keys_reading: Arith's differential and iadd's conformance into an empty store, again, and into a second empty store, read and compared; a tier_gate step keyed on install_key and the reading's text; --check-keys-reading alone); the self-test cases on captured texts; commit through the hook's make t0; then the acceptance once each in the foreground in its order (--self-test, --check-keys-reading measured (above 40 judged CPU s: stop), the plant and its restore, --prove-keys alone, make gate once); a kept result that differs by name, or a real line the reading refuses: stop, Blockers; the record; docs/reviews/C1-S2-f2.md status: requested; the Done line. No trusted path, fixture, golden, build file, product source or promise file. Commit."
ops/agent -d reviewer C1-S2-f2 continue "C1-S2-f2, step 2 (plan/C1-tasks.md; decision 'C1-S2-f2'): one round on main...C1-S2-f2: reports that the new reading of the keys proof must refuse (a column inserted or moved, a name with a blank, a row the totals do not count, the per-unit table, a memoized row in a fresh run, a stderr line in the table, a build line of another verb), and that it is not looser than M3's reading on any report M3's read right; --self-test and --check-keys-reading alone, no --prove-keys or gate unless a finding needs one; the verdict in docs/reviews/C1-S2-f2.md and STATUS.md. Commit."
ops/finish C1-S2-f2                               # its merge gate on a quiet host, nothing beside it
ops/agent -d triage C1-S2 continue "C1-S2: merge main, which brings C1-S2-f2, onto the record of step 2's second run; no run. Commit."
ops/sh -t C1-S2 -d C1-S2 bash -c 'printenv ACHATES_CACHE && DEEP_MUTATION=later make deep 2>&1 | tee docs/runs/C1-deep-3.log'   # step 2 from its start, after the operator's sweep is read; nothing heavy beside it
```

## C1-S2-f4 · [trusted] (the IR's text; no trusted path) · architect (done, five passes), then builder-trusted (L21's text, round 5), then reviewer (round 5, the person's fifth: F10's repair and what it touches, review/M2-T2b and the probes) — L21's strip claim against 13.1, on a cycle of trivial blocks; after round 1, narrowed to a class proven by construction; after round 2, to the smallest class that holds every shape review/M2-T2b builds, on a transform with its domain; after round 3, by one clause for each finding and for each further channel that two walks found; after round 4, the domain's clause on the tool's links replaced by a condition on the method's code that closes every link at once

**Why.** The operator's sweep of the review sets' deep modes found C1-S2-f3's F1 (`git show C1-S2-f3:docs/reviews/C1-S2-f3.md`, "F1").
- `review/M2-T2b --deep` fails on graph 346 of 600: with its nops the method is `IRREDUCIBLE_CFG`, and without them it is lifted with an empty `loop`.
- L21's sentence says that taking the nops out gives the same body. 13.1's threading stops an arm at "the first one reached twice" in a cycle of trivial blocks, so two blocks that only nops separate stay two entries of the cycle.
- No code satisfies both texts. The product and the set's second reading follow 13.1.
- C1's step 2 stops at this set until the texts agree.

Decision "C1-S2-f4"; evidence `docs/notes/c1-s2-f4.md`.
- **13.1 is right and stays.** L21's sentence states its exception by class, and names the exceptions that other texts already state.
- No product code, output, golden or key changes.
- `docs/ir-spec.md` is not a trusted path of `verified/trusted.toml`, so the freeze at `c1-trusted-b` stands.
- No promise file or PLAN text is touched, and nothing waits for the person.

Amended by decision "C1-S2-f4, round 1" (the second pass, below): L21's claim holds on a class proven by construction, with six exact cases inside it, and can differ outside it, both forms sound. Evidence: the note's sections 8 to 13.

Amended by decision "C1-S2-f4, round 2" (the third pass, below): the class is the smallest that holds every shape review/M2-T2b builds, (i) no handler, (ii) no LocalVariableTable entry right after a nop, (iii) only `int`s and `long`s where a path reaches; the transform is defined exactly, on the classes that the pinned JVM loads and links with and without their nops. Evidence: the note's sections 14 to 20.

Amended by decision "C1-S2-f4, round 3, the person's fourth round" (the fourth pass, below): round 3 rejected the text on F7 to F9 and went to the person, who allowed a fourth round (2026-10-12, about 09:49). The class narrows by (i) not a class initializer (F8), (ii) no LocalVariableTable name `t<k>` (F7) and (iv) no call that reaches the method or names a narrow parameter (F9, and W1, L19 (d)). The domain asks that every link of the class that the tool can ask for keep its outcome (W2). All 827 methods that review/M2-T2b builds stay inside. Evidence: the note's sections 21 to 26.

Amended by decision "C1-S2-f4, round 4, the person's fifth round" (the fifth pass, below): round 4 rejected the text on F10 and went to the person, who allowed a fifth round on F10 alone (2026-10-12, about 11:38), against the operator's recommendation of the fallback. The domain's clause on the tool's links becomes a condition read from the method's code: no StackMapTable frame that taking the `nop`s out drops, and no type state at a `nop` in an exception-table range, names a class (version 51 and above); no path reaches a `nop`, or none reaches a reference (below 50). Under it the verifier loads the same classes both ways, so every link that verifies the class's code, whichever class it is asked of, keeps its outcome and its work, and no list of links is needed. All 827 methods and 757 classes stay in the domain. Evidence: the note's sections 27 to 31.

**Depends on:** nothing to merge first. The branch `C1-S2-f4` is off `main` `667c6c69`.

**Beside it:**
- triage's `C1-S2` (records only), C1-S2-f3's sessions, and any session that only edits and commits;
- the reviewer's set runs, but not beside a merge gate.

The builder-trusted's `make gate` runs beside none of these: the operator's sweep, a merge gate, step 2.

**Paths:**
- builder-trusted: `docs/ir-spec.md` (L21's first bullet; in rounds 2 and 3 also one clause and the last sentence of its second, and in rounds 4 and 5 the first bullet alone), `docs/notes/c1-s2-f4-build.md`, `docs/reviews/C1-S2-f4.md` (the request), `STATUS.md`;
- reviewer: `tests/fixtures/review/M2-T2b/`, `docs/reviews/C1-S2-f4.md` and a probe directory `docs/reviews/C1-S2-f4/`, `STATUS.md`.

No path of `frontend/` or `lean/`, no fixture of the test writer, no golden and no file under `docs/promise`.

### Round 1 and the second design pass (architect, 2026-10-12)

The reviewer's round 1 (`64ccd2bc`, `docs/reviews/C1-S2-f4.md`) rejected round 1's text, `315733dd`, which was step 1 below as it stood at `939563b1`. There were three findings, all on the text, by class, and none unsound:
- **F1:** a block of nops alone that flushes a null entry has a statement.
- **F2:** the type rows that name a block's first or last instruction name a nop that a path reaches.
- **F3:** the class's wording.

The cycle class itself held, and review/M2-T2b reads it.

The second pass redid the derivation as an enumeration over everything a nop can be to the rules (`docs/notes/c1-s2-f4.md`, sections 8 to 13). It found three more places, each probed:
- L22's store of `null` reads a nop's frame;
- 2.5 names a local, or a parameter, from a LocalVariableTable entry that starts after a nop.

A list offered as complete has now been wrong twice. So L21 takes a narrower form (decision "C1-S2-f4, round 1"):
- **the claim on a class proven by construction:** no exception handler; no such LocalVariableTable entry; no reference in the frame of a nop that starts or ends a block;
- **six exact cases inside the class,** the cycle class among them, with F3's wording;
- **"can differ, both sound" outside it,** with the differences found so far named;
- **what other methods' nops do.**

N1 is the lifter against L30 and L33, inside the class, so L21 does not name it. It is a finding for the person after step 7.

Nothing but the text, the reviewer's set and the probes changes: no product code, output, golden, key, promise file or PLAN text.

### Round 2 and the third design pass (architect, 2026-10-12)

The reviewer's round 2 (`4b5d1c1a`, `docs/reviews/C1-S2-f4.md`) rejected round 2's text, `6172f1a6`. There were three findings, each inside the class (i) to (iii) as written, and none unsound:
- **F4:** a `float` or `double` at a nop that starts a block fires L15's entry row.
- **F5:** a flush's temporaries take the nop's line too.
- **F6:** taking the nops out is undefined for a table entry at a trailing nop, and through L31's link it reaches another method.

Everything else held. The six cases were exact on what was tried, but for case 2's wording. Round 1's F1 to F3 were answered, and review/M2-T2b followed the round-2 class.

Two passes had each left three gaps, every one at a boundary that the derivation named but did not walk. So the third pass closes by construction, not by clauses (decision "C1-S2-f4, round 2"; `docs/notes/c1-s2-f4.md`, sections 14 to 20):
- **The smallest class that holds every shape review/M2-T2b builds** (measured on its 827 methods, with the `--deep` counts): (i) no exception handler; (ii) no LocalVariableTable entry starts right after a nop; (iii) at every instruction that a path reaches, only `int`s and `long`s, on the stack and in the locals (or no value).
  - Every rule that reads a frame at a block's edge is walked by type, in a table. Only `int` and `long` are the same at every row.
  - Every rule of a reference has nothing to read where a path reaches.
  - Each condition is shown not to be simpler.
- **The transform, defined exactly:**
  - each offset maps to its instruction's, or a nop's to the next instruction's;
  - three orders are fixed: line entries by old offset (`H5`), the local-variable table as it is, the last frame;
  - its domain is the classes that the pinned JVM loads and links with and without their nops. That leaves out F6's three and `T13` (measured: the JVM refuses each without its nops).
- **Every case's wording** checked against every statement the rules can place at its position, in a table. Case 2 names the flush's temporaries (F5), case 3's numbering is exact, and case 5 says what happens without the nops.
- **The reviewer's 58 probes** placed and judged under the new text:
  - 31 inside, all hold;
  - 23 outside;
  - 4 outside the domain;
  - none stands.

  No outcome differs from the reviewer's record; 13 probes change place.
- **9.1 and 9.6 read again.** The entry row needs another value than `int` and `long`, not a reference. Within the domain every link is kept, so *Other methods* stays as it was.

The set loses no comparison. The claim's reach narrows: an instance method, or one that reaches a reference, a `float` or a `double`, is now outside, where the text says "can differ, both sound". N1 is outside the class too, and it stays the lifter against L30 and L33.

Nothing but the text, the reviewer's set and probes and these records changes: no product code, output, golden, key, promise file or PLAN text.

### Round 3 and the fourth design pass (architect, 2026-10-12)

The reviewer's round 3 (`3418f1ca`, `docs/reviews/C1-S2-f4.md`) rejected round 3's text, `1fbbb940`, on three findings. Each is a claim false on a member, none is unsound, and the rest of the text held:
- **F7:** case 3's `t`, against 2.5's *Unique* step, renames a local or a later temporary that a LocalVariableTable names `t<k>`.
- **F8:** a requested class initializer that reads its own class's constant is `CLINIT_SIDE_EFFECT` by its own nop (L38.3).
- **F9:** a case that changes the method's verdict reaches its own record through 7.1, when its calls reach it.

By PLAN §11.8 the branch went to the person, who answered "a", a fourth round on the three clauses (2026-10-12, about 09:49). If the claim could not be closed on a class that holds the set's 827 methods, the fallback was (c), no equality claim.

The fourth pass (decision "C1-S2-f4, round 3, the person's fourth round"; `docs/notes/c1-s2-f4.md`, sections 21 to 26) narrows by one clause each, where the narrowing is exact and costs the set nothing:
- **F8:** (i) becomes "not a class initializer (a method named `<clinit>`, which L38.3 reads whatever its descriptor and flags) and has no exception handler".
- **F7:** (ii) gains "or names a slot `t<k>`, the form of name that 2.5 gives a temporary (`k` a number from 1)".
- **F9:** a new (iv), "no call reaches the method itself". The reviewer's clause in *Other methods* is not taken: step 4 reads membership of `M*`, which another call can fix both ways, and the clause misses W1.

Then two walks close each by its class (sections 23 and 24):
- **Names:** under (ii) only temporaries are named `t<k>`, so *Unique* never sets a temporary against another variable, and case 3's numbering is exact.
- **The rules that read code beyond the instruction at hand,** row by row through section 7's table, 7.1, 7.2 and L29 to L39. The walk found two more channels, closed the same way:
  - **W1**, L19 (d), which is decided only when steps 1 to 3 do not refuse the method, so cases 4 and 6 move it: (iv) gains "or names a method that has a parameter of type `Z`, `B`, `S` or `C`".
  - **W2**, the tool's own links: L38.4 links a class alone, with the platform's classes, and L12's Link counts its work, and the frames at nops can load classes there. The domain gains "each link of the class that the tool can ask for gives the new class the same outcome".

  Both channels are measured on the product.

All 827 methods stay inside, and in the domain (measured). The reviewer's probes under the round-4 text: `Probes4`'s 58 as section 19 places them; `Probes5`'s 17 with the six findings outside, 9 holding and 2 outside the domain. None stands.

On the way, the walk found **N7**, which needs no nop: the product decides L19 (d) for a caller that only the structurer refuses, where L19 says it does not. It is an extra `UNKNOWN_EXTERNAL` on a refused method, so sound. It is for the person, recommended with N1's task after step 7 (C1-N1, below).

Nothing but the text, the reviewer's set and probes, and these records changes: no product code, output, golden, key, promise file or PLAN text. The freeze stands.

### Round 4 and the fifth design pass (architect, 2026-10-12)

The reviewer's round 4 (`0d517ba5`, `docs/reviews/C1-S2-f4.md`) rejected round 4's text, `81fdf06b`, on one finding. The rest of what round 4 touched held: (i), (ii), (iv), walk 1, the walk's probes as placed, *Elsewhere*, and walk 2 but one row.
- **F10:** the domain asked only the links whose subject is the method's class C. A link of a class T below C (L31's `new T`, L32's field of T, in any method) links C first and so verifies C's code. The frames at C's `nop`s make that verification load more classes, which L12's work W counts: Link(T260) is 66,340 with the `nop` (not linked) and 34,715 without (linked), while Link(C) links both ways (`Probes6` F10, F10b through another method's `nop`, F10e through a callee's verdict). The *Why*'s "a link ..., whose outcome the domain keeps" and "by (iv) no callee's verdict depends on this method's code", and walk 2's row on another class's links, fall with it.

By PLAN §11.8 the branch went to the person, with (a) a fifth round on F10 alone and (b) the fallback, no equality claim. The operator recommended (b). The person answered "a" (2026-10-12, about 11:38), keeping the equality claim.

The fifth pass (decision "C1-S2-f4, round 4, the person's fifth round"; `docs/notes/c1-s2-f4.md`, sections 27 to 31) closes F10's class, not its probes, with the repair that needs no list of links. Walk 3 (section 28) asks by what channels a method's `nop`s can change what the verifier loads, for any link:
- A link reads the method's code only when it links the method's class, which it does when it is asked of the class or of any class below it; then it verifies every method of the class, all at once. L12's W counts the classes that the link's loader defines, the verifier's loads among them, and its outcome does not depend on their order.
- The type checker (version 51 and above) makes checks at a `nop` in two ways only: the checks into and out of a StackMapTable frame at the `nop` that the transform drops (a frame that it moves is checked at the next instruction as before), and the handler checks of the type state at a `nop` in an exception-table range. Each loads a class only when the frame or the state names one.
- Type inference (below 50) merges the states at each `nop` that a path reaches, and merges of reference types load classes in an order that the `nop` changes.
- Version 50 is the JVM's choice at every link, whatever the code.

So the domain's clause becomes a condition on the method's code (section 29): no StackMapTable frame that taking the `nop`s out does not keep, and no type state at a `nop` in an exception-table range, names a class (51 and above); no path reaches a `nop`, or the code that a path reaches holds no reference (below 50). Under it, verifying the class loads the same classes both ways, so every link that verifies its code keeps its outcome and work, whichever class it is asked of. For a method inside (i) to (iv), (i) and (iii) already close all but the frames in code that no path reaches. The reviewer's two repairs are not taken: the links of the class and of the classes below it are an open set and a list, and "no frame at a `nop` names a class" misses a frameless `nop` in a handler's range and every class below version 50 (section 29).

Measured (section 30):
- The set's 757 classes and 827 methods: 3,498 frames at `nop`s (327 dropped), holding only `int`, `long` and `top`; no handler; 12 methods below version 50, with no reference where a path reaches. All stay in the domain, and so does `NopOutside.asm`.
- Every link of every one of the 758 files, in L12's form and alone, defines the same classes in the same order both ways.
- The probes: `Probes4` and `Probes5` are placed as in round 4, probe for probe. In `Probes6`, F10, F10b, F10e, F10c, F10d and A9 move outside the domain, W2a and W2b stay outside it, and the rest are as in round 4. None stands. Only the probes that the condition, or the JVM, leaves out have links that differ.
- This pass's three probes show each clause closes a real channel (R1: a frameless `nop` ending a handler's range after an `astore`; V1: a reached `nop` in version-49 code with references), and that a moved frame naming a class changes nothing (M1).

Nothing but the text's first bullet, the reviewer's set and probes, and these records changes: no product code, output, golden, key, promise file or PLAN text. The freeze stands.

### Step 1 (builder-trusted): L21's text, round 5

1. **In `docs/ir-spec.md`, L21's first bullet** ("*The cut (L14).*", round 4's text on the branch: one line and its four sub-bullets) becomes this text, verbatim. A change of wording is allowed only if every condition, every case and every outcome stays as it is; the reviewer judges.

   ```
   - *The cut (L14).* A `nop` is a leader when a jump or a switch targets it, or when it follows a jump, a switch or a return, and for no other reason. It never ends a block. The blocks are cut from the method's instructions with the `nop`s in them. A block whose instructions are `nop`s, or `nop`s and a last `goto`, writes no statement unless L15's exit writes a flush in it (a null entry to which a successor's frame gives an array or class type); a block that writes none is *trivial* (13.1), and threading takes it out of the form unless it is block 0 or a block of a cycle of trivial blocks.
     - *Taking the `nop`s out* of a method's code removes its `nop`s and keeps every other instruction, with its opcode and its operands, in the same order; only offsets change. Every offset into the code that the class file holds (a jump's or a switch's target; the bounds of an exception-table entry; the start and the end of an entry of the LineNumberTable, the LocalVariableTable, the LocalVariableTypeTable and a type annotation; the offset of a StackMapTable frame, and of the `new` that an `uninitialized` type names) becomes the offset of the same instruction in the new code, and the offset of a `nop` that of the next instruction that is not a `nop`, or the end of the code when none follows. LineNumberTable entries that fall on one instruction are listed in the order of their old offsets (those of one old offset in their old order), so that L10 gives every other instruction the line it had; the LocalVariableTable keeps its order; of the StackMapTable frames that fall on one instruction the last is kept; a switch takes the padding of its new offset (JVMS §6.5). This is defined for a class that the pinned JVM loads and links (JVMS §5.3, §5.4) when the JVM loads and links the new class too, and when the method's code meets this condition on what the verifier checks at its `nop`s: in a class of version 51 or above, which the type checker verifies (JVMS §4.10.1), no StackMapTable frame that taking the `nop`s out does not keep names a class, and no type state at a `nop` in the range of an exception-table entry (the frame at the `nop`, or the state that the instruction before it leaves) names one; in a class of version below 50, which type inference verifies (JVMS §4.10.2), no path reaches a `nop`, or the code that a path reaches holds no reference. A frame or a type state names a class when it gives a local or a stack entry a class or interface type (`java/lang/Object` among them) or an array type whose element type is one; `top`, a primitive type, `null`, an uninitialized type and an array of a primitive type name none. Then the checks at the `nop`s load no class that the other checks do not, and verifying the new class loads the same classes as verifying the class, so each link that verifies the class's code gives the new class the same outcome with the same work, whichever class the tool asks it of (L12's Link, which L31, L32 and L35 share, of the class or of a class below it, whose Link links the class first; L38.4's, of the class alone, with the platform's classes); and a link that would verify a class of version 50 is the JVM's choice whatever its code (L12; L38.4 refuses it). Nothing below is said of any other class, nor of a method for which the tool stops (a failure of the tool is no record, A6). The JVM does not, for one, when an entry of the LineNumberTable or the LocalVariableTable would start at the end of the code (at a `nop` that no other instruction follows, which no path reaches), when an exception-table range of `nop`s alone would be left empty, or when two LocalVariableTable entries would become one (JVMS §4.7.3, §4.7.12, §4.7.13); and outside the condition a link of the tool's can differ, when a check at a `nop` loads a class that no other check loads: a frame that the transform drops is checked against the next frame, the type state at a `nop` in a range against the handler's frame, and type inference merges the states at a `nop` that a path reaches (L38.4's loader has none of the class path, and L12's counts the work of each class it defines). Leaders that only `nop`s separate fall on one instruction. With the `nop`s, each of them but the last starts a block of `nop`s alone that goes on into the next, and threading sends an arm to any of them where it sends an arm to the last, unless the chain from the last comes back to one of them: then they are blocks of one cycle of trivial blocks, threading stops each arm at the first block reached twice (13.1), and they stay distinct.
     - *Where the record stays the same.* Take a method for which taking the `nop`s out is defined, (i) that is not a class initializer (a method named `<clinit>`, which L38.3 reads whatever its descriptor and flags) and has no exception handler, (ii) in which no LocalVariableTable entry starts right after a `nop` or names a slot `t<k>`, the form of name that 2.5 gives a temporary (`k` a number from 1), (iii) in which, at every instruction that a path reaches, the analysis (L1) gives each stack entry the type `int` or `long` and each local `int`, `long` or no value (the verifier's `top`: a slot not yet set, the second slot of a `long`, or one that paths set to different types), so that the code that a path reaches holds no reference of any kind, no `float`, no `double` and no return address, and (iv) in which no call reaches the method itself (the call's callee, 7.1, is the method, or a method one of whose calls reaches it) or names a method that has a parameter of type `Z`, `B`, `S` or `C` (L19, *Linking*, (d)). Taking its `nop`s out gives the same record of the method (lifted: the same body after structuring, the same locals with the same names and the same lines of the statements; refused: the same reasons in the same order, with the same `code`, `detail` and `line`), but in these cases, each exact:
       1. *Offsets.* A reason's `at` can differ, and so can the `line` of an `IRREDUCIBLE_CFG` at a block that starts with a `nop` (the next bullet).
       2. *A flush's line.* The flush of a block that ends with a `nop`, and the temporaries it needs (L15), take the line that L10 gives the `nop` with the `nop`s, and without them the line of the block's last instruction that is not a `nop` (the next bullet).
       3. *A call, `nop`s, and then, in the same block, the `pop` or `pop2` that L19 drops without them* (the bullet *A call*). With the `nop`s the call writes `assign(t, call)` and the `pop` drops `load t`. So a lifted record has `assign(t, call)` in place of the statement `call`, `t` among its locals, and every temporary that 2.5 numbers after `t` one number higher.
       4. *A `nop` that is the lowest-offset instruction that no path reaches* (the bullet *A `nop` that no path reaches*). When step 2 runs (step 1 found nothing), it gives `UNSUPPORTED_INSN:nop` with the `nop`; without it, step 2 names the lowest other such instruction, and, when there is none, step 3 runs too.
       5. *An `ldc` of a `String`, `nop`s, and then, in the same block (L14), the call of L29 or L35.* With the `nop`s the `ldc` is refused, `UNSUPPORTED_INSN:ldc` (step 1). Without them it is a text entry, which no reason names. Inside the class such an `ldc` is in code that no path reaches (a `String` is a reference), so when step 1 then finds nothing, step 2 names the lowest-offset instruction that no path reaches.
       6. *A cycle of trivial blocks entered at blocks that only `nop`s separate* (decision "C1-S2-f4"). After threading, arms from outside the cycle reach two or more of its blocks, and every instruction from the first instruction of the lowest of them up to the first instruction of the highest, that one left out, is a `nop`. With the `nop`s the cycle has two or more entries, and the graph is irreducible (13.2). Without them those blocks are one, the cycle has one entry, and it is an empty `loop` (3.3). So when section 7 reaches `IRREDUCIBLE_CFG` (step 3, after steps 1 and 2 and the type rows found nothing), the method is refused `IRREDUCIBLE_CFG` with the `nop`s, and without them the structurer refuses it only for another part of its graph. When the blocks that the arms reach are not all so separated, the graph is irreducible either way, and only the reason's `at` and `line` differ.

       Why: a `nop` changes no frame, so with no handler every instruction but a `nop` has the same frame with the `nop`s and without them, and by (iii) every frame that a path reaches holds only `int`s and `long`s. So no type row of section 7 fires (each needs a value of another type), L15 reads the same entry stacks and writes no statement in a block of `nop`s alone, and the rules of references (L22, L29 to L37, and L38's writes through statics) have nothing to read where a path reaches. Wherever an instruction is, the rows of step 1 read it and the declarations of classes, which the transform keeps, but for case 5's text entry and for what some of them read of a class's code: a link (L12, L31, L32, L35, L38.4), which verifies the code of the class that it links and of the classes above it, and whose outcome the domain keeps whichever class it is asked of; the opcodes and operands that L38.2 and L39 look for, which the transform keeps; and the constructors and class initializers that L35, L38.3 and L38.4 read or run, which by (iii) and (i) are other methods (the last bullet). Threading gives the same graph up to the blocks' numbers, but for a trivial block 0 that structures to nothing and for case 6. Step 4 gives the same reasons: by (iv) and the domain no callee's verdict depends on this method's code (7.1: no call reaches the method, and no link verifies its code otherwise), and L19's (d) has no argument to judge. L10 gives every instruction but a `nop` the line it had; by (ii) 2.5 reads the same LocalVariableTable entries and gives no variable but a temporary a name `t<k>`, so its *Unique* step never sets a temporary against another variable, and case 3's `t` changes no name but those of the later temporaries (`docs/notes/c1-s2-f4.md`, sections 15 to 18, 22 to 24 and 27 to 30).
     - *Elsewhere the record can differ, and both forms are sound.* Each form is the rules' reading of its own code, and the two codes run alike (a `nop` does nothing, JVMS §6.5): a lifted record means what either code means, and a refusal is never unsound. Among the differences outside (i) to (iv): a block of `nop`s alone entered with a null entry to which the next block's frame gives an array or class type writes L15's flush, which without the `nop`s moves into the blocks that reach it, or makes one of them refused for two types; a type row of section 7 that names a block's first or last instruction (L15, L35) can name a `nop`, and can fire at more than one of the blocks that only `nop`s separate; L22's store of `null` reads a local's types at every instruction, a `nop` that ends a block among them; 2.5 can name a local or a parameter from another LocalVariableTable entry, or from none, and, with case 3's `t`, its *Unique* step can give a temporary, or a local or a parameter that a LocalVariableTable names `t<k>`, another name; a class initializer's own `nop`s make its reads of its own class's constants `CLINIT_SIDE_EFFECT` (L38.3); a call whose callee's verdict follows the method's own (7.1), and a call with an argument for a narrow parameter, which L19's (d) judges only when steps 1 to 3 do not refuse the method, can be `UNKNOWN_EXTERNAL` one way and not the other; and a method with an exception handler is refused `EXCEPTION_HANDLER` either way, its other reasons not claimed.
     - *Other methods.* Taking the `nop`s out of another method's code changes this method's record only through that method's verdict as a callee (7.1), a constructor of an exception class (L35: the code of a trivial constructor has no `nop`) and a class initializer (L38.3: its grammar has no `nop`, so with one the reads of the class's constants are `CLINIT_SIDE_EFFECT`).
   ```

   Against round 4's text it changes only:
   - in *Taking the `nop`s out*, the domain's clause on the tool's links and its parenthesis, which become the condition on the method's code, the definition of "names a class" and the sentence on what the condition gives, version 50 included; and the last clause of the JVM's sentence, on the tool's links;
   - in the *Why*, the sentence on what step 1's rows read of a class's code (its link), the sentence on step 4, and the note's sections in its reference.

   The rest of the first bullet is round 4's, byte for byte: the transform's definition, (i) to (iv), the six cases, the rest of the *Why*, *Elsewhere* and *Other methods*.
2. **L21's second bullet stays round 3's,** byte for byte (`git show 1fbbb940:docs/ir-spec.md`).
3. **Nothing else in the file.** No example, no table, no other bullet of L21, no other rule. 13.1 is untouched.
4. **The check, before the commit:**
   - `git diff -U0 main...HEAD -- docs/ir-spec.md`: every hunk lies inside L21's first two bullets;
   - the first bullet's text equals item 1's, and the second bullet equals round 3's;
   - `git diff --stat main...HEAD` names no path of `frontend/` or `lean/`.
5. **Commit through the hook's `make t0`.** The IR's and the emitter's tests declare `docs/ir-spec.md`, so they run again and must pass unchanged. A test that fails here reads L21's text: stop, and write it under "Blockers" for the architect. A `make t0` that ends at its limit while the host is busy is run again; the hook is never bypassed.
6. **`make gate` once,** in the foreground, not beside a merge gate or the operator's runs.
   - The table goes in `docs/notes/c1-s2-f4-build.md`, under a new heading for round 5. The earlier tables stay.
   - The judgement is CLAUDE.md's: a budget-only result counts, and there is no rerun.
7. **`docs/reviews/C1-S2-f4.md`:**
   - first line `status: requested`;
   - the range `main...C1-S2-f4`;
   - decision "C1-S2-f4, round 4, the person's fifth round" and the note's sections 27 to 31 as what the text implements.

   The earlier reviews below it stay.
8. **The task's line** moves to "Done this milestone" in `STATUS.md`, as a line that starts with `C1-S2-f4` and says "review requested (round 5)". Commit.

### Step 2 (reviewer): round 5, the person's fifth

One round, limited to F10's repair and what it touches. A round beyond the third is the person's to allow (PLAN §11.8; `plan/C1.md`, R10 (c)), so a rejection goes to the person again, with its findings.

1. **The text, on what round 5 touches.** Everything else held at round 4: (i), (ii), (iv), walk 1, the six cases, *Elsewhere*, *Other methods* and the second bullet.
   - **The condition:** does it close F10's class, every link that verifies the class's code, whichever class it is asked of? Is walk 3 (the note's section 28) complete: does the verifier, either one, make a check at a `nop`, or read the method's code anywhere, that it does not name? Is the lemma and the proof of section 29 right, version 50 and the order of loads included?
   - **"Names a class":** is it exact for what a check loads (`null`, `top`, primitives, uninitialized types and arrays of a primitive type naming none; `java/lang/Object` naming one)?
   - **The sentence on what the condition gives,** and the JVM's sentence's last clause: are they right?
   - **The *Why*'s two sentences:** are they now true?
   - **Walk 2's row** as section 29 rewrites it.
   - Findings go by class.
2. **review/M2-T2b to round 5, by class.**
   - **The domain** (`Klass.domain`) reads the condition from the class file, by the set's own reading, for every method with `nop`s of every class of a file. L12's form, both ways, stays as the JVM's condition. L38.4's form may stay as a check of the text's consequence: in the domain, it gives the same outcome both ways.
   - **A plant** reading round 4's domain (`KLASS_PLANT=round4`) must fail, on a class that only the new condition leaves out (the reviewer chooses it: for instance A9's or R1's shape, built and declared outside the domain).
   - `widen`, `narrow`, `round2` and `round3` stay.
   - **The summary line** counts all 827 methods inside, and no undeclared file outside the domain.
3. **Probes** (`docs/reviews/C1-S2-f4/`, the reviewer's):
   - `Probes6`, with F10, F10b, F10e, F10c, F10d and A9 claimed `domain` (the note's section 30), exits 0;
   - `Probes4` and `Probes5` exit 0, as now;
   - this pass's R1, M1 and V1 may join, placed as section 30 says;
   - N1, N7 and N8 stay apart.
4. **Runs,** each once, alone, in the foreground:
   ```
   bash tests/fixtures/review/M2-T2b/run.sh .            # all ok; the gate portion's CPU recorded, within the set's 60 CPU-s cap
   bash tests/fixtures/review/M2-T2b/run.sh --deep .     # all ok: 600 graphs, all inside the class and in the domain, 2 in case 6
   bash scripts/gate.sh --prove-reads M2-T2b             # exit 0 (R12 (a): the set changed)
   ```
   - No gate.
   - The gate portion must stay within its cap. Above it: stop and report. There is no cap raise.
5. **The verdict** goes in `docs/reviews/C1-S2-f4.md` (`approved`, or `rejected` with findings by class, for the person), with the review's line in `STATUS.md`. Commit.

### Step 3 (operator)

`ops/finish C1-S2-f4`: its merge gate, on a quiet host, with nothing beside it.
- C1-S2-f3 merged first (`8f5b82ea`), so this branch merges `main` first (`plan/C1.md`, "Carried from M5-S3", R10 (a)).
- Only `STATUS.md` is in both (checked at the fourth pass).

### Step 4: C1's step 2, from its start

It runs after all of these:
- `ops/finish C1-S2-f4`;
- `ops/finish C1-S2-f3`, its four sets and the second session's (the rest of the sweep: M4-F4, M4-T1d, M4-T2b, M4-T3b, M5-F3a, M5-T1d `--deep`, and anything after them in `/cache/c1-logs/c1-sweep.log`);
- the sweep read whole, and everything it found fixed;
- `main` merged into `C1-S2`.

The command line and the rules are those of `plan/C1.md`, "Amended at M5-F3b-f3", (iii). The run logs to a new file.

### What C1's report says of it

`plan/C1.md`, "Amended at C1-S2-f4": a contradiction between two texts of the spec, open since M2, found by a deep-only check. There was no unsound outcome and no output changes. Step 7 counts it as text only, the code right: not a real bug. The findings of rounds 1 and 2, and the second and third passes, are text only too. The third pass narrows the reach of L21's claim (an instance method, or one that reaches a reference, a `float` or a `double`, is outside), and review/M2-T2b loses no comparison: the report names the narrowing as text, not as a loss of a check.

N1 is separate: the lifter against L30 and L33, an over-refusal, which is sound. Step 7 counts it as one structural real bug, still open, found by a reviewer's probe, not an escape (decision "C1-S2-f4, round 1", item 5). The person's answer: the lifter follows L30 and L33, after step 7 (C1-N1, below).

The fourth pass narrows the claim's reach again: a class initializer, a method whose LocalVariableTable names a slot `t<k>`, and one whose calls reach it or name a narrow parameter are now outside, and so is a class whose links by the tool differ without its nops. review/M2-T2b loses no comparison. N7 is separate too, with N1's count if the person agrees: the product's L19 (d) on a caller that only the structurer refuses, an extra reason on a refused method, which is sound, found by the architect's probe, not an escape. The person's answer (2026-10-12, about 10:30): as recommended, the lifter follows L19 (d) after step 7 (C1-N7, below).

The fifth pass narrows the domain, not the class: a class whose `nop`s sit where the verifier's checks could load a class (a frame that the transform drops, or the type state at a `nop` in a handler's range, naming a class; below version 50, a reached `nop` in code with references) is now outside, and nothing is said of it. review/M2-T2b loses no comparison. N8 is separate, like N7, and for the person: the product runs section 7's step 2 beside a link row of step 1, an extra true reason on a refused method, which is sound, found by the reviewer's probe, not an escape.

### Commands

```
ops/agent -d builder-trusted C1-S2-f4 continue "C1-S2-f4, step 1, round 5 (plan/C1-tasks.md; decision 'C1-S2-f4, round 4, the person's fifth round'; docs/notes/c1-s2-f4.md, sections 27 to 31): in docs/ir-spec.md, L21's first bullet ('The cut (L14)', round 4's text on the branch) becomes the text of step 1, item 1, verbatim (a wording change only if every condition, case and outcome stays); the second bullet stays round 3's byte for byte; nothing else in the file (no example, table, other bullet or rule; 13.1 untouched); every hunk of git diff -U0 main...HEAD -- docs/ir-spec.md inside L21's first two bullets; commit through the hook's make t0 (the IR's and the emitter's tests run again and pass unchanged; a failure that reads L21: stop, Blockers; a t0 that ends at its limit on a busy host: run it again; never bypass the hook); make gate once in the foreground, not beside a merge gate or the operator's runs; the table in docs/notes/c1-s2-f4-build.md under a round-5 heading; docs/reviews/C1-S2-f4.md status: requested (main...C1-S2-f4; decision 'C1-S2-f4, round 4, the person's fifth round'; the note's sections 27 to 31), the earlier reviews kept below; the Done line, review requested (round 5). No path of frontend/ or lean/, fixture, golden or promise file. Commit."
ops/agent -d reviewer C1-S2-f4 continue "C1-S2-f4, step 2, round 5, the person's fifth (plan/C1-tasks.md; decision 'C1-S2-f4, round 4, the person's fifth round'; docs/notes/c1-s2-f4.md, sections 27 to 31), limited to F10's repair and what it touches (round 4's text otherwise held): the domain's condition on the method's code (51 and above: no frame that the transform drops, and no type state at a nop in an exception-table range, names a class; below 50: no reached nop, or no reached reference), the definition of names a class, the sentence on what it gives (every link that verifies the class's code, whichever class it is asked of; version 50), the JVM sentence's last clause, the Why's two sentences and walk 2's row; walk 3 (section 28) complete? the lemma and proof (section 29) right?; review/M2-T2b to round 5 by class (Klass.domain reads the condition from the class file by the set's own reading, L12's form both ways stays, L38.4's form may stay as a check of the consequence; KLASS_PLANT=round4 fails on a class only the new condition leaves out; widen, narrow, round2 and round3 stay; the summary counts all 827 inside and no undeclared file outside the domain); Probes6 with F10, F10b, F10e, F10c, F10d and A9 claimed domain exits 0, Probes4 and Probes5 exit 0 as now, R1, M1 and V1 as section 30 places them if you add them, N1, N7 and N8 apart; run.sh ., run.sh --deep . and gate.sh --prove-reads M2-T2b once each, alone, in the foreground, no gate; the gate portion within its cap (above: stop and report); the verdict in docs/reviews/C1-S2-f4.md and STATUS.md (a rejection goes to the person, PLAN 11.8). Commit."
ops/finish C1-S2-f4                               # its merge gate on a quiet host, nothing beside it; C1-S2-f3 merged first (8f5b82ea), so this branch merges main first
ops/agent -d triage C1-S2 continue "C1-S2: merge main, which brings C1-S2-f2, C1-S2-f3 and C1-S2-f4, onto the record of step 2's second run; copy C1-S2-f4's gate table from docs/notes/c1-s2-f4-build.md into docs/runs/M5.md; no run. Commit."
ops/sh -t C1-S2 -d C1-S2 bash -c 'printenv ACHATES_CACHE && DEEP_MUTATION=later make deep 2>&1 | tee docs/runs/C1-deep-3.log'   # step 2 from its start, after the sweep is read and fixed; nothing heavy beside it
```

## C1-host · architect (done, 2026-10-13) — the decision "host move": the project moves from OLD to NEW between step 2 and everything after it

**Why.** The person's choice (2026-10-12, about 18:40 -0700): "switch tonight". No plan entry existed; the architect wrote the decision from the operator's brief. Decision "C1-host"; evidence `docs/notes/host-move.md`; the plan's changes `plan/C1.md`, "Amended at C1-host".

**What it decided** (the decision's items 1 to 10): the shape of every timed tier on NEW (`--cpus=4 --cpuset-cpus=0,2,4,6`; Q and the share unchanged at 4; the siblings idle; what runs beside a timed tier and where); the probe's committed value stays OLD's until C1-host-probe merges, and every tier may run meanwhile; budgets and caps unchanged; a verified byte-identical copy of the store is step 2's store; how C1's record names the machines and what it compares; what is measured again on NEW; the disk and the wall-clock limits; what RUNBOOK should gain ("Needs a human"); OLD untouched as the fallback.

**Beside it:** nothing ran. Plans, decisions and notes only, beside C1's deep run at the lowest CPU priority; no probe, no gate (a gate never runs beside step 2).

**Acceptance:** the hook's `make t0` on each commit; `ops/finish C1-host` merges the texts (plans only, it moves no key; its merge gate on OLD after step 2 ends, or on NEW on the shape).

## C1-host-probe · [untrusted] · builder — the probe's quiet CPU measured on NEW, on the shape

**Why.** `scripts/gate-costs.tsv`'s line `probe quiet cpu` is 1906 ms, measured on OLD (`docs/notes/probe.md`). On NEW's fast cores the trial read 878 ms at most, so every factor stays 1 until a reading passes 1906: stricter than the exact factor, never looser (decision "C1-host", item 2), but not NEW's quiet CPU. The note's rule: a new host's value is measured on a quiet host, 15 readings, the highest, with its hash, and committed with the readings and their loads. The value is the only change; the probe's programs, constants and flags, and every budget, share, cap and limit, stay.

**Depends on:** the move (the note, section 8: `make bootstrap` exit 0 on NEW's real checkout). Branch `C1-host-probe` off `main`.

*Amended at C1-host-note* (2026-10-13; the note, section 10):
- It also depends on the fix of C1-host-sup's finding, merged. review/M5-cpubudget reads `scripts/gate-costs.tsv`, so this task's gate and its merge gate run the set fresh, and the set's check 12 fails on NEW.
- It is no longer first on NEW. M5-mutdeep-f2's builder went first, under OLD's value (decision "C1-host", item 2).
- It runs on a quiet machine, so in a gap of the builder's work, never beside it.
- Branch it off `main` after the fix's merge.

**Beside it:** nothing of the project on NEW during the readings (a quiet machine: 1-minute load 2 or less in `/proc/loadavg`, nothing of the project on any core, the siblings 1,3,5,7 idle); nothing timed beside its self-test, t0 and gate.

**The shape:** the operator starts the session with `ACHATES_DOCKER_ARGS="--memory=7g --cpus=4 --cpuset-cpus=0,2,4,6"` (the memory as today's sessions have it). Inside, the first lines check it: `nproc` prints 4, `cpu.max` `400000 100000`, `cpuset.cpus.effective` `0,2,4,6`. Any other reading: stop, write it under Blockers, and do not measure.

**Paths:** `scripts/gate-costs.tsv` (the one line); `docs/notes/probe.md` (a new section, the old text kept as OLD's record); `docs/notes/host-move.md` (section 9, the builder's record); `STATUS.md`. Nothing else: no probe file, no `scripts/gate.sh`, no `scripts/gate-budget.sh`, no other line of the tsv.

### Step 1 (builder)

1. The shape, then the readings, exactly as `docs/notes/probe.md` gives them:
   ```
   nproc; cat /sys/fs/cgroup/cpu.max /sys/fs/cgroup/cpuset.cpus.effective; cat /proc/loadavg
   bash -c '. scripts/gate-budget.sh; CG_DIR=$(cg_dir)
     for ((i=1;i<=15;i++)); do
       read -r load _ < /proc/loadavg
       ms=$(probe_cpu_ms) || exit 1
       printf "%d\t%s\t%s\n" "$i" "$load" "$ms"
     done'
   bash scripts/gate-probe.sh --hash
   ```
   Every reading exits 0 and every load printed is 2.0 or less; otherwise the 15 are made again later, and the first set is kept in the note as a discarded set with why. The value is the **highest** of the 15.
2. The line: `probe quiet cpu<TAB><highest ms><TAB><hash>` in `scripts/gate-costs.tsv`, the hash the output of `--hash` (expected `b70e669c16374321`, since the probe's files do not change; another output: stop, Blockers). The comment line above it stays.
3. `docs/notes/probe.md`: a section "Measured on NEW (`wy-home-dual`), 2026-10-13" with the shape, the 15 readings and loads in order, the highest, the hash, the host's state (nothing of the project running), and one sentence that the previous value, 1906, was OLD's. `docs/notes/host-move.md`, section 9: the same table and the steps below with their numbers.
4. `bash scripts/gate.sh --self-test`: exit 0 (it includes `scripts/gate-budget-test.sh`, whose `taskset -c 0` needs CPU 0 in the cpuset, which the shape gives).
5. Commit through the hook's `make t0` (`probe_check` refuses a line whose hash is not the probe's files', so a wrong line fails t0 itself). A t0 that ends at its limit while the host is busy: run it again; never bypass the hook.
6. `make gate` once, in the foreground, on the shape, with nothing of the project beside it. Its table (every step, the probe readings' line with their factors under the new value, C, f, judged, S) goes in the note's section 9. Judged by the budget rule; a budget-only failure counts and is not rerun; a cap failure: stop, Blockers (the architect reads it as a finding, never a raised cap).
7. The Done line in `STATUS.md` (a line starting with `C1-host-probe`, then the value, the hash, the gate's totals). Commit. No review request (no trusted path).

### Step 2 (operator)

`ops/finish C1-host-probe`: its merge gate on the shape, nothing beside it. After it, every tier on NEW is judged with NEW's value.

**Acceptance:** the tsv's value equals the highest of 15 readings printed by step 1, each exit 0 at load 2.0 or less on the shape; `gate.sh --self-test` exit 0; the hook's t0 ok; one `make gate` ok or budget-only by the rule, no cap failure; the two notes hold the readings, loads and tables.

### Commands

```
ACHATES_DOCKER_ARGS="--memory=7g --cpus=4 --cpuset-cpus=0,2,4,6" ops/agent -d builder C1-host-probe start "C1-host-probe (plan/C1-tasks.md; decision 'C1-host', item 2; docs/notes/probe.md, 'The quiet CPU'): check the shape (nproc 4; cpu.max 400000 100000; cpuset 0,2,4,6; load 2 or less), else stop; the 15 readings with the note's loop, every exit 0, loads 2.0 or less, the highest; gate-probe.sh --hash; the one line probe quiet cpu in scripts/gate-costs.tsv (value, hash as printed); the section in docs/notes/probe.md and section 9 of docs/notes/host-move.md; scripts/gate.sh --self-test exit 0; commit through the hook's make t0; make gate once in the foreground, nothing beside it, its table in the note; the Done line. No other file, no probe file, no budget, share, cap or limit. Commit."   # after C1-host-sup's fix merges (C1-host-note); a quiet machine, in a gap of M5-mutdeep-f2's builder
ops/finish C1-host-probe                              # its merge gate on the shape, nothing beside it; then M5-mutdeep-f2's reviewer line (plan/M5-tasks.md on its branch, "Commands")
```

## C1-host-note · architect (done, 2026-10-13) — the record of the host move after it happened

**Why.** The move was done on 2026-10-13 by the person with the operator. The decision asked for its record, and for the next architect session to read the operator's three reports. Decision "C1-host-note"; the note `docs/notes/host-move.md`, sections 5, 6, 8 and 10; `plan/C1.md`, "Amended at C1-host-note".

**What it recorded and decided:**
- the store's check as made, equal on both machines, so the copy is step 2's store;
- the repository's copy by `rsync` with two worktrees' uncommitted work, which amends "by git, nothing uncommitted crosses";
- reports (a) to (c):
  - (a) the caps hold on the fast cores;
  - (b) how a record made by mistake under `--cpus=4` alone is read;
  - (c) the slow cores stay untimed (C1-host-slow);
- the supervisor finding (C1-host-sup) and what it blocks;
- the person's answers to K5a (M5-mutdeep-f2) and N8 (C1-N8);
- the models;
- the order on NEW.

**Beside it:** M5-mutdeep-f2's builder on 0,2,4,6 and triage's C1-host-sup on 8,10. This session ran on 9,11: reading and editing, and the hook's `make t0` on each commit. There was no `make gate`, for two reasons. Beside a running builder, a session on these cores only edits and commits (decision "C1-host", item 1), as C1-host's did. And a tree that changes only plans and notes changes no step that a gate computes. The merge gate on the shape is the gate.

**Acceptance:** the hook's `make t0` on each commit; `ops/finish C1-host-note` merges the texts (plans only; it moves no key; its merge gate on the shape, with nothing beside it).

**The store's record in `docs/runs/C1.md`** (decision "C1-host", item 4) is triage's path. The architect wrote it in `STATUS.md` ("Done this milestone") and in the note, section 6. The first triage session that commits `docs/runs/C1.md` after this merges copies it into step 2's entry, verbatim from the note: C1-host-sup's, if it writes there, or else step 3's first session, before step 3's first line.

## C1-host-sup · [untrusted] · triage, then the fix's task (to be named by triage's classification) — review/M5-cpubudget's check 12 fails on NEW

**Why.** The note, section 10. Check 12 ("the daemon row holds each daemon's final CPU (three daemons, one whose main thread left first)") fails on NEW every time:
- in report (a)'s empty-store gate;
- alone five times on 0,2,4,6 on an idle machine (the person): the daemon row read 590,000 to 600,000 µs against the daemons' own 89 ticks;
- on OLD the row read 900,000 to 920,000 µs against 90 to 91 ticks.

The row is display only by decision "M5-cpubudget-f2"; the set's red is what blocks.

**Step 1 (triage; started by the operator on 2026-10-13, on 8,10):**
- Reproduce the failure and classify it. Name the cores of every reading and the siblings' state: this architect session's hook t0 ran on 9,11, the siblings of 8,10, during C1-host-note.
- Write the class with its evidence, under "Failures under triage", then "Findings" in `STATUS.md`, and in the run log.
- If the class names a fix, name the fix's task: its role, its paths and its acceptance as triage reads them. The architect enters it in this file at the next session.
- Never re-pin the check's numbers, loosen it or raise a cap to make it pass. If the class is "the check's expectation depends on the machine", that is a finding for the reviewer's set and the architect, routed as such.

**What waits on it** (the note, section 10):
- every gate that runs review/M5-cpubudget fresh, C1-host-probe's first;
- a gate whose only red is this check is recorded and held: no Done line and no merge rests on it. After the fix merges, the task merges `main` and runs its gate on that new tree.

**Beside it:** the builder on 0,2,4,6 runs M5-mutdeep-f2. When that builder reaches K (d), nothing runs beside it.

**Acceptance:** the classification, with its evidence, in `STATUS.md` and the run log. The fix's own acceptance is set when it is named. Then the set passes on the shape on NEW, fresh, within its cap.

## C1-host-slow · stub · after C1, or when a decision proposes the slow cores for timed work — the self-test's fixed mask, and a conformance test that failed on the slow cores

**Stub** (architect, 2026-10-13, at C1-host-note). Nothing of C1 waits on it while the slow cores stay untimed (the note, section 5, "What the reports settle", (c)).

**Step 1 (triage, when a triage slot is free; reading only):**
- In report (c), `--prove-t0-key` exited 1: 1 of 102 tests of `:frontend:conformance:test` failed in its scratch build on 12 to 15, and it passed in (a), on 0,2,4,6, and in (b).
- The operator gives the test's lines from the report's log, which is on the host under `~/achates-operator/newhost/reports/`.
- Triage names the test and classifies the failure. A rerun of that one test on the slow cores is an untimed scratch probe, allowed there and recorded with its cores.
- If its outcome depends on the core's speed, it can fail on a busy fast host too: that is a finding for the architect, routed before step 3 if it touches a tier step 3 runs.

**Step 2 (builder, later):**
- `scripts/gate-budget-test.sh` runs two checks under `taskset -c 0` (lines 44 to 49): "the probe JVM flags stay equal under a one-CPU mask" and "the caller CPU mask cannot raise Q". Both fail in a cpuset without CPU 0. That is a defect of the test, not of the machine.
- The checks take one CPU of the caller's own cpuset. What they assert stays.
- Not before the slow cores are proposed for timed work, or M6.

**Acceptance:** set when it is planned.

## C1-codecache · architect (done, 2026-10-14) — a tool JVM whose fixed code cache a cold run can fill: the class, measured, its follow-up and the interim

**Why.** Triage's finding on branch `M6-P1-f1` (`37c8f1c0`; `git show M6-P1-f1:docs/runs/m6-p1-f1-codecache.md`).
- `achates diff`'s JVM compiles kotlinc in process (`Compilers.compileKotlin`, `Compilers.java:242`) under the gate's `short_jvm` flags (`scripts/gate.sh:2446`), so its code cache is the fixed 48 MiB.
- A cold full smoke diff on `main` (`4927fbcd`) peaked at 47,988 KiB (97.6 %).
- A cold hook t0 on `M6-P1-f1` filled it, and kotlinc stopped with `VirtualMachineError: Out of space in CodeCache for adapters` on two generated programs.
- `JAVA_OPTS` cannot give the size: the lifter's guard (`JvmVerifier.java:392`, `ConstantExtraction.permitted`) refuses the argument.

Decision "C1-codecache"; evidence `docs/notes/c1-codecache.md`, with the probes in `docs/notes/c1-codecache/`.

**What it decided:**
- **The class** (the note, section 3): a JVM of the tool or of a tier whose code cache is the fixed 48 MiB (C1 alone, no size given), and which runs an in-process compiler or long work. Members:
  - the CLI's `fixtures build`, `diff` and `near-miss` in t0, the gate and the merge gate;
  - the CLI in review sets that run it with short flags;
  - the Gradle test JVMs that compile Kotlin (`test`, `gateTest`);
  - the Gradle daemon.
  
  Outside the class: the deep tier's own CLI JVMs, step 3's lines (`JAVA_OPTS` unset) and the `jvmrun` workers.
- **Measured cold** on scratch stores (the note, section 4):
  - `fixtures build` 90.1 %, `near-miss` 80.6 %, the smoke diff 90.1 %; kotlinc is 83 to 91 % of the live code at each peak;
  - without kotlinc: 40.2 % and 49.9 %;
  - kotlinc alone: 91.4 % at 48 MiB, 44.8 % at 128 MiB (C1 alone);
  - the daemon 60.5 % after one compile of every module, and a lift test JVM at least 63.3 %.
- **The follow-up, C1-codecache-f1** (below): kotlinc in a JVM of its own, from its one site, with its own sized flags.
  - It is untrusted (`frontend/fixture`): no change to the guard, `short_jvm` or the convention plugin.
  - It merges after step 3's runs and before the first M6 merge that brings a Kotlin source or changes the generator.
- **The interim:** CLAUDE.md as written. A rerun rule is the person's, under "Needs a human", recommended there.
- **Step 3:** one check line ahead of its `mutate` lines (`plan/C1.md`, "Amended at C1-codecache").

**Beside it:** nothing timed. The probes were untimed scratch work on the slow cores 16 to 19 (decision "C1-host", item 1), with scratch stores under `build/cc/`. Each commit ran the hook's `make t0`; there was no gate.

**Acceptance:** the hook's `make t0` on each commit. `ops/finish C1-codecache` merges the texts: plans and notes only, moving no key. Its merge gate runs on the shape with nothing beside it, never beside step 3's lines.

## C1-codecache-f1 · [untrusted] · builder, then a reviewer step — kotlinc in a JVM of its own, with a code cache sized for it

**Why.** Decision "C1-codecache"; the note `docs/notes/c1-codecache.md`, sections 3 to 6.
- In every member of the class that compiles Kotlin, the peak is 80 to 98 % of the fixed 48 MiB, and kotlinc is 83 to 91 % of it.
- Kotlinc alone fills a 48 MiB cache, and uses 58.8 MiB with room.
- A fill in a Gradle test JVM can read `ok`: decision "M5-followups", item 2. So the fix removes kotlinc from those JVMs by construction, rather than reading failures.

**Depends on:** `ops/finish C1-codecache` (the texts). The branch `C1-codecache-f1` is off `main` after that.

**When:**
- **The build** starts in any free builder slot.
  - Its probes are untimed scratch work (the slow cores allow them).
  - Its gate runs on the shape, never beside step 3's two `mutate` lines, K (d), a merge gate or a deep tier (decision "C1-host", item 1).
- **The merge** (`ops/finish C1-codecache-f1`) comes after step 3's runs end (both tables printed).
  - It comes before the first M6 merge that brings a Kotlin source or changes the generator: the F branches after the switch (M6-F1, M6-F2, M6-F4, M6-F5), M6-T6 and the activations. It also comes before M6-T8-f1, whose reading of each set's cost must see kotlinc out of the tool's JVM (decision "M6-T8", item 5). M6-T8 itself measured nothing on an empty store.
  - Every M6 code merge comes after C1's close (decision "M6-plan", B1). So this is C1's window after step 3, as early as a merge slot allows.
  - If it has not merged at C1's hand-off, M6-S1 lists it first, and none of those M6 merges comes before it.
  - Not before step 3's runs: they are outside the class, and the order on NEW to step 3 stays (decision "C1-host-note", item 7).
- **Until it merges,** decision "C1-codecache", item 4 (the interim).
- **Amended 2026-10-16** (decision "M5-mutdeep-f2, C1-codecache's second occurrence: the person's answer, C1-codecache-f1 before f2 and step 3"; `plan/C1.md`, "Amended at M5-mutdeep-f2, C1-codecache's second occurrence"). After Ч3's red in M5-mutdeep-f2's K (d), the person chose option 1 (2026-10-15, about 17:45 -0700): f1 merged first, at `a8f36156`, before f2 and before step 3. The bullets above on the merge's timing stand as written for their date.
  - Step 3 runs after f2 and M5-F3b-f2, on a `main` that has f1. Its check line reads as written.
  - Triage measured the cost the order guarded against: f1 moves no result key that step 3 reads from step 2's store.
  - M6-P1-f1 now merges second of the two, so it carries reviewer O1: `KotlinServer`'s `java` launch through `EvidenceJvm`, or `frontend/fixture` in `LaunchConstructionTest`'s census.
  - The interim ended at the merge, by its own text.

**Paths:**
- `frontend/fixture/src/main/java/achates/fixture/Compilers.java` and the server's class beside it; `frontend/fixture/src/test/**`;
- `frontend/fixture/build.gradle.kts` and `frontend/cli/build.gradle.kts`, only if the server's class path needs them;
- `gradle.properties`: one flag of the daemon, only if (b)'s reading is over the bound;
- `docs/notes/c1-codecache-f1.md` with its data directory; `docs/runs/M5.md`; `STATUS.md`.

Not: any trusted path (`frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/AchatesExec*`), so the freeze at `c1-trusted-b` stands and no affected deep follows. Nor `scripts/gate.sh` (`short_jvm` stays), `build-logic/` (the test JVMs' flags stay), `scripts/review-*.sh`, `mutation/`, a fixture, a golden or a promise file.

### Step 1 (builder): the design, D1 of the note's section 5

1. **One site.**
   - `Compilers.compileKotlin` sends each compile to a compile server: a JVM of its own, started at the tool JVM's first Kotlin compile.
   - It compiles one file at a time, in `KOTLIN_LOCK`'s order, and ends with the tool JVM. Its input closes when the tool JVM ends, a `SIGKILL` included; it also has a shutdown hook.
   - No other path of the product compiles Kotlin in a tool JVM. `org.jetbrains.kotlin.cli.jvm.K2JVMCompiler` loads in no JVM but the server's.
2. **Its command, from constants.**
   - The java: `<java.home of the tool JVM>/bin/java`, never found through `PATH`.
   - Its flags: `-XX:TieredStopAtLevel=1`, `-XX:ReservedCodeCacheSize=<sized>`, `-XX:+UseSerialGC`, `-XX:-UsePerfData`, `-Xmx<sized>`, and the compile thread's stack (`COMPILE_STACK_BYTES`).
   - Its environment is built from constants: not inherited and not empty. It has no `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, `JAVA_OPTS` or `ACHATES_OPTS`.
   - Its class path: the jars kotlinc needs, from the tool's own install.
   - The one argument it takes from the tool JVM is that JVM's own `-Xlog:class+load=info:file=…%p…:uptime,level,tags:filecount=0`, when it has one, so its loads join a `cli loaded` set's trace (the note, section 6).
3. **The same output.** Each reply carries kotlinc's exit code and its messages as `K2JVMCompiler.exec` printed them, and `Compilers` reads them as today.
4. **A failure is the tool's.** These are an exception from `Compilers.compile` (the command's exit 2), never a compile problem, and nothing is kept:
   - the server exits or cannot start;
   - a reply is out of form;
   - kotlinc exits `INTERNAL_ERROR`, its own catch of a `Throwable`, as in M6-P1-f1's `G0015.kt`.

   A test or fixture that reads an `INTERNAL_ERROR` otherwise today: stop, and write it under "Blockers".
5. **Sizes from measurement.**
   - The server's cache: its cold peak over every Kotlin source the tiers compile (every `tests/fixtures/**.kt`, and the gate's 50 generated programs at seed 1) is at most 60 % of it. R5c read 44.8 % at 128 MiB.
   - Its heap: from its measured peak, with the margin written in the note (rule 4: memory bounded per unit of work).
6. **The catch sites.** List every catch of `Throwable`, `Error` or `VirtualMachineError` on the compile path in the note, each with what it does: `Compilers`, `SourceSet`, `FixtureBuild`, `CompileCache`, and their callers in the CLI's `fixtures build`, `diff` and `near-miss`. None may keep a value made from a `VirtualMachineError`.

**Acceptance.** Each line goes in the note with its numbers.
- **(a) The same bytes.**
  - For each of the 509 Kotlin sources of (5), the class files the server writes equal `main`'s in-process ones, byte for byte. For example, run `docs/notes/c1-codecache/KotlincAlone.java` against `main`'s install and against the branch's, then `cmp` each file.
  - On a store warmed by `main`'s CLI, the branch's `fixtures build` and `diff` read every Kotlin compile from it ("compile memo: N from the store", nothing compiled again).
- **(b) Headroom, cold.** An empty scratch store, `build/gen` moved aside, the gate's `JAVA_OPTS`, and `docs/notes/c1-codecache/sample.sh`. Each run goes whole, never cut. C1-codecache's R3 was cut after its compile phase, which holds kotlinc's peak; without kotlinc the peak can come later. A run longer than ten minutes is waited for in bounded loops of under ten minutes (R10 (b)).
  - `fixtures build` (all), `diff --method all --profile quick` (the gate's) and `near-miss --seed 1 --count 11`: each tool JVM's `max_used` is at most 60 % of its size (29,491 of 49,152 KiB), and the server's is at most 60 % of its own.
  - The Gradle test JVMs of `:frontend:lift:test` and `:frontend:structure:test`, one run each with `--rerun-tasks --no-build-cache`, sampled: at most 60 %.
  - The Gradle daemon after a cold `./gradlew build` in a fresh daemon: if it reads over 60 %, `gradle.properties` gains `-XX:ReservedCodeCacheSize=<sized>`, and the reading is made again.
  - If a tool JVM reads over 60 % without kotlinc, take the note's fallback: the server also takes javac and ECJ (`Compilers.compileHere`), and (a) and (b) are made again for them.
- **(c) By construction.** Class-load logs (the guard's form above, an absolute file) of (b)'s CLI runs and of one Gradle test run of `frontend/fixture`: `K2JVMCompiler` appears in the server's logs only.
- **(d) Failure plants,** as tests in `frontend/fixture`: the server killed mid-compile; its start refused (an unusable java); a reply out of form; kotlinc's `INTERNAL_ERROR`.
  - Each is an exception from `Compilers.compile`, and no compile is kept.
  - When the tool JVM is ended by `SIGKILL`, the server ends within a second.
- **(e) The environment.** With each of `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS` and `JAVA_OPTS` set to an option that would change a JVM (`-Xint`, `-XX:ReservedCodeCacheSize=4m`):
  - the server's arguments are its own, read by `jcmd <server> VM.command_line`;
  - the compile gives the same bytes.
- **(f) The reads (R12 (a)).** The server changes where kotlinc's classes are traced.
  - Run `bash scripts/gate.sh --prove-reads <sets>` alone, once, for every declared set whose trace on `main` loads `K2JVMCompiler`. The list is computed from those traces, not typed. It must PASS.
  - Their `review cut/whole equality` rows pass in the gate.
- **(g) CPU, recorded and not judged:**
  - kotlinc's CPU over the 509 sources, in process (R5a's command) and through the server;
  - the gate's C/f against `main`'s last gates on the shape.
- **(h) The tiers.** The hook's `make t0`, then `make gate` once on the shape with nothing beside it, judged by CLAUDE.md's rule.

Then the Done line in `STATUS.md`: a line starting with `C1-codecache-f1`, then the result. Request the reviewer's step in `docs/reviews/C1-codecache-f1.md` (`status: requested`, the range `main...C1-codecache-f1`, decision "C1-codecache"). Commit.

### Step 2 (reviewer)

One round on the diff (PLAN §11.8 bounds it at three). Build what should break it, and check that it does:
- a Kotlin source whose bytes differ between the server and in process;
- a tool JVM or a Gradle test JVM that still loads `K2JVMCompiler`;
- a server failure that reads as a compile problem, or a compile that is kept;
- a server left running after its tool JVM;
- an injected option that reaches the server;
- a `cli loaded` world that loses a class the server loads.

Runs: the module's tests, (b)'s probes on one member, and `--prove-reads` on one set; no gate unless a finding needs one. The verdict goes in `docs/reviews/C1-codecache-f1.md` and the review's line in `STATUS.md`.

### Step 3 (operator)

`ops/finish C1-codecache-f1`: its merge gate on the shape, with nothing beside it, after step 3's runs end. *(Done 2026-10-15, before f2 and step 3, by the person's option 1: `a8f36156`, merge gate green; "When", amended 2026-10-16.)* After it, a CodeCache-full in a tier is a finding, and the interim ends (decision "C1-codecache", item 4).

### Commands

```
ops/finish C1-codecache                                       # the texts; its merge gate on the shape, nothing beside it, never beside step 3's lines
ops/agent -d builder C1-codecache-f1 start "C1-codecache-f1, step 1 (plan/C1-tasks.md; decision 'C1-codecache'; docs/notes/c1-codecache.md, sections 3 to 6): kotlinc in a compile server, a JVM of its own, from Compilers.compileKotlin alone: started at the first Kotlin compile, one file at a time, ended with the tool JVM (its input closes, SIGKILL too; a shutdown hook); its command from constants (java.home's java, -XX:TieredStopAtLevel=1, -XX:ReservedCodeCacheSize and -Xmx sized by measurement, serial GC, no perf data, the compile stack; an environment built from constants without the JVM injection variables, JAVA_OPTS or ACHATES_OPTS; the tool JVM's own -Xlog:class+load argument when it has one); kotlinc's replies read as today; a server failure or kotlinc's INTERNAL_ERROR is the tool's failure, never a compile problem, nothing kept; the catch sites of the compile path listed. Acceptance (a) to (h) in order, each in docs/notes/c1-codecache-f1.md with its numbers: bytes equal to main's for the 509 Kotlin sources and a warmed store read whole; cold peaks at most 60 % (fixtures build, diff quick, near-miss 11; lift and structure test JVMs; the daemon after a cold build, its flag in gradle.properties if over); K2JVMCompiler in the server's class-load logs only; the failure plants and the SIGKILL; the injected options; --prove-reads alone for the declared sets whose trace loads K2JVMCompiler (the list computed from main's traces); CPU recorded; make t0, make gate once on the shape, nothing beside it. Probes with scratch stores under build/, never the shared one. No trusted path, gate.sh, build-logic, review script, fixture, golden or promise file. The Done line; docs/reviews/C1-codecache-f1.md status: requested. Commit."
ops/agent -d reviewer C1-codecache-f1 continue "C1-codecache-f1, step 2 (plan/C1-tasks.md; decision 'C1-codecache'): one round on main...C1-codecache-f1: a Kotlin source whose bytes differ, a tool or Gradle test JVM that still loads K2JVMCompiler, a server failure read as a compile problem or kept, a server left running, an injected option that reaches the server, a cli loaded world that loses a class; the module's tests, one member's cold peak, --prove-reads on one set; no gate unless a finding needs one; the verdict in docs/reviews/C1-codecache-f1.md and STATUS.md. Commit."
ops/finish C1-codecache-f1                                    # after step 3's runs end; before the first M6 merge with a Kotlin source or a generator change   # done 2026-10-15 at a8f36156, before f2 and step 3 (the person's option 1; "When", amended 2026-10-16)
```

## C1-S5 · architect (done, 2026-10-17) — step 5: step 3's harness errors by kind, the fix, the rerun and the joined report

**Why.** Step 3's record (`docs/runs/C1.md`, "Step 3 — the runs and their record", sections 3 and 4; `STATUS.md`, "Failures under triage", C1-S3) left kinds (b) to (e) with the architect: 19 harness errors at quick and 20 at deep. M5-T6a's record caught 18 and 19 of them.

**What it decided** (decision "C1-S5"; `plan/C1.md`, "Amended at C1-S5"):
- (b), (d) and (e) are one class, which the texts count caught and the built CLI does not, so it goes to C1-S5-f1;
- (c)'s cause is not in the record, and its reading is the person's ("Needs a human");
- the rerun, C1-S5-r;
- the join by entry;
- the stand-in for the deep control's computed count;
- `--jobs 2` from here on, and C1-jobs after C1's close;
- the order against steps 4 and 6;
- C1-S3's dates.

**Beside it:** nothing ran. Plans, a decision and `STATUS.md`; reads of the code and the records; the hook's `make t0`.

**Second pass** (architect, 2026-10-17; decision "C1-S5, second pass"; `plan/C1.md`, "Amended at C1-S5, second pass"). It folds in the test writer's step 4 (C1-S4, `29952890` on its branch), before C1-S5 merges and before C1-S5-f1's builder starts:
- the manifest as an oracle of the harness: C1-S5-f1's item 9, after the step 0 below. The two survivors join C1-S5-r's lists;
- no review set as a suite in C1. Six constructs go to the test writer (C1-S4), and the rest stay open with the architect at step 7's hand-off;
- step 4's entries enter by a second rerun, C1-S4-r, with the quick tier whole;
- check 5 at a JDK call is C1-S4-f1's;
- `lift-cf2-off`'s owner;
- the targets' arithmetic and the order.

**Third pass** (architect, 2026-10-18; decisions "C1-S5, the person's answer (A), 2026-10-17" and "C1-S5, step 0's round 1"; `plan/C1.md`, "Amended at C1-S5, third pass"). After the step 0's round 1 (`3d0a7e89`):
- kind (c): the person's answer is (A), not caught, as today. C1-S5-f2 keeps only its (c1) branch. C1-S4-f1 stays in C1: the person did not take the shortcut of leaving it open for M6;
- item 9's form, rejected on F1, is redesigned by one sentence: a part is read only when the run's snapshot holds its IR and manifest goldens and the control's two files equal them. Round 2 of the step 0 reads it alone, below;
- check 5's form stands as approved, and O1 to O4 go to C1-S4-f1's steps 1, 2 and 4;
- the commands are brought up to date.

### Step 0 (reviewer, on branch `C1-S5`): the two designs, one session

*(Ran: round 1, `3d0a7e89`. Item 9's form was rejected on F1 (`docs/reviews/C1-S5-f1.md`); check 5's form was approved, with O1 to O4 (`docs/reviews/C1-S4-f1.md`). Item 9 has its round 2 below.)*

One round on each design (PLAN §11.8 bounds each at three), before `ops/finish C1-S5` and before either builder starts (rule 1; "Carried from M5-S3", item 5). Read the decision's item 1 (a) and item 2, C1-S5-f1's item 9 and C1-S4-f1's form below. Build what should break each form, and check whether it does.
- **The manifest as an oracle** (C1-S5-f1, item 9):
  - a plant whose manifest differs from the control's on a byte-equal document while it is the manifest that the text gives;
  - a dump that differs by something other than the plant: a path, a time, an order, a waiting or deferred part, a compiler not wired;
  - a manifest golden that `review/M3-T3c --deep` has not derived on the run's tree (the premise);
  - any row other than `survived` that the form moves: a harness error, a `not applicable`, a suite's catch, a rewrite or a `replace-def` entry.
- **Check 5 at a JDK call** (C1-S4-f1):
  - a finding at a JDK call where no two arguments share an object that the call writes: a value-class object, the JDK's own lazily filled fields (a cached hash), state that only the receiver reaches;
  - a callback from the JDK call into a fixture method, and a throw;
  - the forest condition at the activation's entry;
  - a named owner that is a fixture class whose method is inherited from a JDK class;
  - a reject `ALIAS_ARGS` whose evidence the new findings pass while no sharing is shown;
  - the cost on every evidence run, and which keys move.

Runs: probes on the built fixtures at smoke, a single entry's `mutate --only` at quick if a finding needs one, under `tests/fixtures/review/C1-S5-f1/step0/` and `tests/fixtures/review/C1-S4-f1/step0/` with no `run.sh` (the gate runs a set's `run.sh`). No gate.

Verdicts: `docs/reviews/C1-S5-f1.md` and `docs/reviews/C1-S4-f1.md`, a step 0 section each. Each file's first line is `status: step 0 approved (round <n>)` or `status: step 0 rejected (round <n>)`, never a bare `approved`, so that `ops/finish` cannot take a step 0 for the task's review: it stops on that line until the task's own last step writes `status: requested`. One line in `STATUS.md` that begins with `C1-S5` (`ops/lib.sh`'s `status_claim`): under "Done this milestone" when the manifest's form is approved, and under "Tasks in progress" when it is rejected. A rejection of check 5's form does not hold C1-S5: C1-S4-f1 goes back to the architect on its own branch. Commit.

**Acceptance:** the hook's `make t0`. Then the reviewer's step 0, and `ops/finish C1-S5` once it approves the manifest's form, or once the architect has split the form off. The merge carries texts only and moves no key, with nothing beside its merge gate. *(Since round 1: once round 2, below, approves item 9's form.)*

### Step 0, round 2 (reviewer, on branch `C1-S5`): item 9 alone

Decision "C1-S5, step 0's round 1", items 1, 2 and 5. One round (PLAN §11.8 bounds it at three) on C1-S5-f1's item 9 as round 2 states it (step 1, item 9, below), before `ops/finish C1-S5`. C1-S4-f1's approval is not read again. Build what should break the form, and check whether it does:
1. Which parts it reads on round 1's dumps (the install's control and each survivor's plant): no `gen/` chunk; every fixture part whose two goldens exist and equal the control's files; both survivors caught, each with its first part and count.
2. The golden's path from a part's name:
   - a name that maps to another part's goldens: two compilers, `assembler/`, a nested directory, a stem that is a prefix of another, a name with a dot;
   - a part with one of its two goldens;
   - a golden with no part in the dump.
3. The tree the goldens are read from: the run's snapshot, not the live checkout, a scratch root, a command root or a plant's work directory. Can a `java-patch` reach a file that the reading reads (`patchProblems`)?
4. The premise on the bytes: a part whose control `.ir.json` or `.manifest.json` differs from its golden is not read. Is there any path where a part is read with its premise unchecked, or a document compared by anything but its whole bytes?
5. Round 1's "What held", read again against the sentence: no row other than `survived` moves; the dumps differ by nothing but the plant; waiting parts and compilers not wired.

Runs: round 1's `dump.sh` and `oracle.py`, extended under `tests/fixtures/review/C1-S5-f1/step0/`, with no `run.sh`. No gate. A `mutate --only` of one entry at quick only if a finding needs it.

The verdict goes in a section "Step 0, round 2" above round 1's in `docs/reviews/C1-S5-f1.md`. Its first line becomes `status: step 0 approved (round 2)` or `status: step 0 rejected (round 2)`, never a bare `approved`. `docs/reviews/C1-S4-f1.md` is not touched. One line in `STATUS.md` that begins with `C1-S5`: under "Done this milestone" when approved, under "Tasks in progress" when rejected. Commit.
- *Approved:* `ops/finish C1-S5`.
- *Rejected:* the architect, on this branch, gives a round 3 form or the split (decision "C1-S5, second pass", item 1 (a): item 9 leaves C1-S5-f1 for a task of its own, C1-S5-f1 starts without it, and the two survivors leave C1-S5-r's lists).
- *Rejected at round 3:* the change is rejected (PLAN §11.8). That is the split, and the disagreement goes to the person under "Needs a human".

**Acceptance:** the hook's `make t0`.

## C1-S5-f1 · [untrusted] · step 0 (reviewer, on branch `C1-S5`, item 9 only), builder, then a reviewer step — a part that fails before any run: the closing line by table S, and a harness error that names its units; and the manifest as an oracle; K (b) at a base that already holds R2, and the descriptor race (items 10 and 11, amended 2026-10-18); acceptance (b)'s four checks, and the flake a stop (amended again 2026-10-18)

**Why.** Decision "C1-S5", "What each kind is", items 1 and 2, and decision "C1-S5, second pass", item 1 (a).
- Under a java-patch plant, a fixture part that the IR's validator refuses (F1), or that another trusted component's check stops (F2), before any run is a catch by `error` (decision "M5-F3b-guards"; f2's F11 rule and table S, row "`diff`, before any run").
- `diff` writes no closing line on that path (`DiffCommand.java`:186–190), and `evidence` writes `error` for every part (`EvidenceCommand.java`:146–150). So the runner reads 15 entries at each tier as harness errors (kinds (b), (d), (e)).
- Kind (c)'s report shows the run's last line, not the unit that the harness failed.
- The two survivors change a manifest and nothing that a suite of the harness reads. `review/M3-T3c` derives every manifest from its IR document alone, so a manifest that differs on a byte-equal document is the code's failure (item 9).

**Tier.** Untrusted: `frontend/cli` and `mutation/`. The trusted trees stay `c1-trusted-b`'s, and no affected deep follows. The reviewer's step is there because the change decides what counts as caught, and the risk is a rate read high. Item 9 adds a reading, so a step 0 reviews its form first (rule 1), in C1-S5's step 0.

**Depends on:** `ops/finish C1-S5`, after its step 0 approved item 9's form (round 2's, since round 1 rejected the first form on F1). The branch is off `main` after it. If item 9's form was split off, the builder leaves item 9 out.

**When:** its build after `ops/finish C1-S5`. Beside C1-S4's test-writer session and C1-S4-f1's builder it reads, edits, runs module tests and the self-test, and commits through the hook's `make t0`. Its acceptance line and its gate run on the shape with nothing heavy beside them (decision "C1-host", item 1). Its merge comes before C1-S5-r, C1-S4 and C1-S4-f1.

**Paths:**
- `frontend/cli/src/main/java/achates/cli/`: `DiffCommand.java`, `DiffUnits.java`, `EvidenceCommand.java`, `MutationRows.java`, and one new class for the classifier (the builder names it); `frontend/cli/src/test/**`;
- `mutation/RunCatalog.java`: the verdict's detail, item 9's reading in `judgePatch` (or beside it), and the self-test cases;
- *(amended 2026-10-18, decision "C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)")* `mutation/ChangedPaths.java`, its anchor alone (item 10); `mutation/NativeTraceProbe.java`, `descriptorRace` and `heldDescriptor` with their print lines alone (item 11); their cases in `frontend/cli/src/test/**` (`MutationChangedPathsTest`, `MutationNativeTraceTest`);
- `docs/mutation.md` ("Reports for C1": a sentence for the parts before any run, and one for item 9); `docs/notes/c1-s5-f1.md` with its data directory; `docs/runs/M5.md` (the gate's table); `STATUS.md`.

Not:
- the seven hashed nests of `mutation/nests.txt` (`DocumentDerivation`, `ExtractionMemo`, `GoldenIr`, `Lifting`, `NearMissCommand`, `NodeFailures`, `PackagePlan`). A part's type is read from its own line, as RunCatalog's `internalComponent` reads it, not carried by a new field that `GoldenIr` would write;
- `EvidenceJudge`: `mutationKind` is (c)'s question, and `run`, `read` and `write` are keep code;
- any other module or jar;
- any trusted path, `scripts/`, a fixture, a golden, a catalog entry, a patch, a review set or a promise file;
- any other file under `mutation/`, or any other part of the two files item 10 and item 11 name.

### Step 1 (builder)

1. **One classifier, table S's row "`diff`, before any run", for both commands.** Each part error of `GoldenIr.extract` is counted by its code and its recorded type, never by a message's words:
   - *the code's (`fail`):*
     - `ir-extract-failed`, `lean-emit-failed`, `manifest-failed`;
     - an `internal-error` whose line names a root type that is a `RuntimeException` but not an `UncheckedIOException`, with an innermost frame in `achates.{ir,lift,structure,own,emit,kotlin}.`. That is F2, or F3, which the runner reads apart, as today;
   - *the harness's (`error`):* every other code (`not-built`, `internal-failure`, a code not listed), and an `internal-error` whose type or frame is not such (F4).

   An `IOException` in a part's cause chain still ends the command with no closing line (round 6, item 4 (c)).
2. **`diff`**, with `--mutation-rows`, on the fixtures' and the generated programs' returns before any run:
   - one unit record per failed part (`mutation-unit`, suite `diff`, the part's name, `fail` or `error`, no results; the table of unit records, "E": "a part that failed before any run");
   - then the closing line: units = the failed parts, pass 0, fail = the code's, error = the harness's; judgement `fail` when error is 0, else `error`; the exit as today.
3. **`evidence`**, with `--mutation-rows`, on its return before any run: the same classifier and the same records under suite `evidence`.
   - A part's unit is not named `selector|…`, which item 3 keeps for resolver failures. The builder names its form.
   - Resolver failures and artifacts stay as item 3 has them.
4. **Without `--mutation-rows`,** every command's output is byte for byte today's.
5. **RunCatalog's detail.** A harness error that the runner reads from a closing `error` names the units in error from the run's own `mutation-unit` records: "N of M units in error; first: <its record>". For `evidence`, the first such unit's `mutation-judged` record follows, when it has one. Only the detail's text changes. No status changes, and the report's schema stays `achates-mutation/1`.
6. **Rewrites keep their reading.** For `ir-rewrite` and `lean-rewrite` entries, a run that stops before any run is a harness error whatever its closing says. It is their planting path's failure (M5-T6a's first run; the preflight's rule, `plan/M5-tasks.md`, the planting check).
7. **The sweep.** List in the note every return of `diff`, `evidence` and `conformance` under `--mutation-rows` (header errors, `generated`, resolver failures, artifacts, L2, the before-any-run paths), each with what it writes, against table S.
   - A return for which table S gives counts and which writes otherwise is fixed here.
   - A return that table S does not name stops the task: write it in `STATUS.md` for the architect.
8. **Cases.**
   - *The CLI's module tests,* under `--mutation-rows`, in `diff` and in `evidence`:
     - a part of each code before any run, alone and mixed, with the records and the closing each gives: a refusal is `fail`; F2 is `fail`; an F4 `internal-error` (frame `achates.cli`) is `error`; `not-built` is `error`; a refusal beside a `not-built` part is `error`;
     - without the flag, the output equals today's.
   - *RunCatalog's self-test, in the captured form (MC7):*
     - a java-patch whose `diff` or `evidence` closes `fail` before any run, with a refusal line: `caught`, detection `error`, the part's line as its detail;
     - with an F2 `internal-error`: `caught`;
     - with the patched component's own frame (F3): harness error;
     - with an F4 line: harness error;
     - a closing `error`: harness error, its detail naming the units in error;
     - an `ir-rewrite` whose diff closes `fail` before any run: harness error, and the planting check's `FAILED` line;
     - the cases at today's lines 3166 and 3586 kept;
     - item 9's, below.
9. **The manifest, as an oracle** (decision "C1-S5, second pass", item 1 (a); round 2's form, decision "C1-S5, step 0's round 1", item 1, as the step 0 approved it).
   - For a `java-patch` entry whose suites all pass with `changed` above 0, read the two dumps that `onePatch` already made: the control's (`patchControlDump`) and the mutant's.
   - **A part (`partOf`) is read only when** both hold:
     - the run's snapshot holds both of its goldens, `tests/fixtures/expected/ir/<part>.ir.json` and `tests/fixtures/expected/manifest/<part>.manifest.json`. The snapshot is `root` after `freezeInputs`, the tree whose digest the run prints as `mutation-snapshot`;
     - the control's `<part>.ir.json` and `<part>.manifest.json` are byte-equal to those goldens.
     
     No other part is read: no generated program's chunk (`gen/…`), no part with a golden missing, no part whose control file differs from its golden. The goldens are read from the snapshot alone, not from the live checkout, a scratch root, a command root or a plant's work directory.
   - A read part whose `.ir.json` is byte-equal in both dumps, and whose `.manifest.json` is in both and not byte-equal, makes the entry `caught`, detection `manifest`. The detail names the first such part in the order of the parts' names, and the count of such parts. Otherwise the entry is `survived`, as today.
   - Byte-equal is the stored bytes, whole: no parse, no normalization.
   - Nothing else changes: `not applicable` (`changed` 0), a suite's catch, a harness error, every other kind and every command's output stay as they are. Nothing new is run, and no dump is kept beyond today's.
   - Cases, in RunCatalog's self-test:
     - a read part whose document is equal and whose manifest differs: `caught`, detection `manifest`, the part in the detail;
     - the same part with its document also changed: `survived`;
     - a manifest in one dump only: `survived`;
     - a generated chunk (no golden) whose manifest differs on an equal document, alone: `survived`; the same beside a read fixture part that differs: `caught`, with the fixture part named;
     - a part with one of its two goldens missing: not read;
     - a part whose control manifest, or control document, differs from its golden: not read;
     - two parts of one stem under two compilers, one of them moved: the detail names that one;
     - goldens in a scratch or command root that differ from the snapshot's: the verdict unchanged;
     - `changed` 0: `not applicable`;
     - a suite's harness error beside such a part: the harness error, unchanged;
     - a suite's catch beside such a part: the suite's catch, unchanged;
     - a `replace-def` and a rewrite entry: not read.
   - The report's schema stays `achates-mutation/1`; `manifest` is a value of `detection`. Name in the note every reader of `detection` (the report's tables, `KPass`, the triage program of C1-S5-r) and what each does with the new value.
10. **K (b) at a base that already holds R2** (amended 2026-10-18; decision "C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)", item 1). `ChangedPaths.check` reads the same three files and picks its rule from the base's bytes:
    - *R0 exactly once in the base:* today's rule, unchanged in every line and every outcome;
    - *no R0 and R2 exactly once:* B's expected build file is the base itself. If B's file is not byte-equal to it, the result is `frontend/cli/build.gradle.kts: not the declared change`, red, exit 1. Files that differ while the listing does not name the build file are today's stop. The path rule is unchanged;
    - *any other base:* a stop, exit 2. Its message names both anchors and ends "to the architect".
    
    No flag or argument selects the rule. No second statement of R0, R2 or the path rule goes in a helper (`KChecks.java`, `run-k.sh`).

    Cases, in `MutationChangedPathsTest`; every existing case stays as it is:
    - an R2 base with B byte-equal, every approved prefix in the listing: 0 differences;
    - the same base with outside paths: each named, red;
    - an R2 base, the build file in the listing, and B with a byte appended, a line inside R2's block, `mutation` narrowed, or R0 beside R2: each `not the declared change`;
    - an R2 base with B differing and the build file not listed: a stop;
    - a base with R2 twice, and a base with neither anchor: a stop.
11. **The descriptor race** (amended 2026-10-18; the same decision, items 2 and 3; triage's C1-psirace, `efa04b03` on its branch). Built first, before item 10.
    - *The class:* a probe that predicts the number its own open will get (the lowest free one), while another thread of its JVM may open or close a descriptor first.
    - *The members:* `descriptorRace`, for (ψ1) and (ψ2) (`NativeTraceProbe.java`:350), and `heldDescriptor`, for (ψ1h) and (ψ2h) (`:712`, `:717`).
    - *The property.* No case of the four predicts a number.
      - Each observer finds the descriptor that holds the marker or the FIFO by its link in the process's own table. It reads only names prepared before the window, as `killedOpen` (X1 (b)) does, and acts on that descriptor.
      - The opening thread checks that its open returned the descriptor the observer acted on. If not, it stops and names both numbers.
      - Each open's number is printed after the open. The test checks each row's result against the number of its own open: in (ψ1) and (ψ2), row i against open i.
    - *Kept unchanged:*
      - the 200 opens in each mode;
      - every check of Ξ1, item 2 (decision "M5-mutdeep-f2, step 1, a pass that requires a race to happen");
      - the held rows: exactly one row, with its call, flags, path and real path; `unknown` or `unnamed`, never the other file's path, never `endpoint`; the record whole, exit 0; the nested delegation;
      - the count printed with no assertion ("at least one" stays removed);
      - the T rules.
    - *Not allowed:*
      - the observer opening a descriptor, or making a call the tracer traces, between the stand-in's line and its act;
      - a retry, a skipped or uncounted iteration, a timer, or a changed count;
      - an observer that acts only after the open has returned.
    - *The range of names* is the builder's to name. If the marker lands on no prepared name, the case fails, never passes.
    - *A kept case for each form in which the number moves by construction:* the opening thread opens a descriptor of its own after its close and before its open, and keeps it to the run's end. For the free form this is at one fixed iteration; for the held form, before the go line. The builder names where, at the least added cost: one fixed iteration of an existing run, or a parameter of its own. The approved parameters stay.
    - *Plants*, in private copies, each run once and recorded in the note:
      - the taker on today's probe. The free form gives exactly `race open got N+1, expected N`. Record whatever the held form gives;
      - a descriptor below the predicted number closed inside the window, on today's probe and on the fix;
      - the observer acting on the located number plus one: red.
    - Only these two methods and their print lines change in the probe. Every other mode stays: `MutationExitStopTest` and `LiteralRefusalProbe` read the file too.

**Acceptance**, in order, each in `docs/notes/c1-s5-f1.md` with its numbers:
- **(a)** `bin/achates mutate --self-test` (the gate's form) and the CLI's module tests pass.
- **(b) K (a) to (c) with the keep code** (`mutation/KeyCode.java`, `mutation/KeepCode.java`, `mutation/nests.txt`, as M5-mutdeep-f2's step 2 ran them). *(Amended 2026-10-18, second; decision "C1-S5-f1, acceptance (b)'s four checks, and the flake a stop", item 1: these are four checks, `KeyCode`, `ChangedPaths`, `ShapeCode` and `KeepCode`, each under its own row of `RunCatalog.traceAllowed`, as that step's driver ran them. References is item 7's listing, which (a)'s self-test runs on one install with that install's own CLI jar as its nest input; it is not part of K.)* A is `main`'s install at the branch's merge base, B the branch's. The result is no difference. A difference stops the task for the architect ("Needs a human"). No K (d) (decision "C1-S5", item 1).
- **(c) One line on real plants,** after `make t0`, on the shape, nothing heavy beside it:
  ```
  bin/achates mutate --targets lift,own,ir --tier quick --jobs 2 --only lift-drop-check-index,lift-const-d1-descriptor-ignored,lift-const-d3-multianew-sum-of-counts,ir-validator-nn1-adjacent-only,own-statics-pass-writer-allowed,own-alias-args-read-only-rejected,own-jdk-arraycopy-equal-path-rejected,own-jdk-copyof-result-shares-source,ir-reader-field-final-from-nullable,own-extracted-constants-word-not-listed,own-jdk-externals-list-direct-only --report build/c1-s5-f1-quick.md
  ```
  - Each entry is read by type, not by expectation. A part that the texts call the code's gives `caught`, detection `error`, with the part's line as its detail. A part that is the harness's stays a harness error that names it. The four of kind (c) give what they give, with their units named: that is (c)'s first reading. The two survivors give what item 9 reads of their dumps, with the part named, or stay `survived`.
  - No entry is made to pass. A verdict the builder did not expect is recorded, not fixed.
  - The report and its JSON go in the note's data directory.
- **(d)** `make gate` once on the shape, nothing beside it, judged by CLAUDE.md's rule.

Then the Done line in `STATUS.md` (a line starting with `C1-S5-f1`), and `docs/reviews/C1-S5-f1.md` with `status: requested` as its first line (the step 0 section stays below it), the range `main...C1-S5-f1` and decision "C1-S5". Commit.

### Step 1, continued (builder; after the stop in acceptance (b), 2026-10-18)

The first session stopped in (b) at `592afbf5` (`docs/notes/c1-s5-f1.md`). K (a) passed. K (b) stopped because the merge base `defaa593` already holds R2 (R0 0 times, R2 once, the two build files byte-equal; measured in decision "C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)"). Its records stay.
- **First** item 11, **then** item 10, each with its cases and committed through the hook's `make t0`. Until item 11 is committed, the rule below holds for this session. *(That rule's one-more-run reading is withdrawn: the person's instruction of 2026-10-17 evening, decision "C1-S5-f1, acceptance (b)'s four checks, and the flake a stop", item 4; the section below states it.)*
- **Then acceptance on the final implementation commit,** in order, in the note, (a) to (d) as above:
  - (a) again: both changed files are read there (the self-test compiles `ChangedPaths`, and the module tests hold both changed test classes);
  - (b) `run-k.sh` once, whole: K (a), K (b) by item 10, K (c).
    - A is `main`'s install at the merge base. Its jar digests must equal `b-install-digests`' A lines; if the store no longer holds it, a rebuild is A only when its digests are those, else stop.
    - B is the branch's install.
    - The changed-path listing is also read against this task's paths, as amended.
    - A difference stops for the architect. No K (d);
  - (c) the eleven-entry line;
  - (d) `make gate` once.
- **Where it runs:** the shape, with 12 GB (`--memory=12g`; (c) runs `--jobs 2`), and nothing heavy beside it.
- **Then** the Done line and `docs/reviews/C1-S5-f1.md`, `status: requested`, as above. The decisions named are "C1-S5", "C1-S5, second pass", "C1-S5, step 0's round 1" and this one.

### Step 1, continued again (builder; after the stop at References' trace, 2026-10-18)

The second session stopped in (b) at `789b828c` (`docs/notes/c1-s5-f1.md`, "Continuation acceptance (b)"). Items 11 and 10 are committed (`3473c6ae`, `552fbd9d`), and (a) passed on `552fbd9d`. A's 38 jar digests equal the record. K (a) and K (b) passed with zero red. The helper's References line, with A's CLI jar as its nest input, made two red rows under References' own row. Its records stay. The answer is decision "C1-S5-f1, acceptance (b)'s four checks, and the flake a stop".
- **(a) stands,** on `552fbd9d`, the final implementation commit.
- **(b):**
  - In `docs/notes/c1-s5-f1-data/KChecks.java`, the two References lines go (lines 50 to 57). Nothing else changes in it, or in `run-k.sh` except its record directory. The new directory is a new one; `continuation/b-*` stay as they are.
  - Then `run-k.sh` runs once, whole:
    - A's digests against `b-install-digests`' A lines (else stop);
    - K (a) (`KeyCode`), K (b) (`ChangedPaths`, by item 10), then K (c)'s shape half (`ShapeCode`) and keep half (`KeepCode`), in that order.
  - Each check exits 0 with a zero-red trace under its own row. A difference or a stop goes to the architect. No K (d).
  - The changed-path listing is read against the task's paths, as amended. The paths of the architect's commits (`plan/`, `docs/decisions.md`, `STATUS.md`) are this branch's.
- **(c):** the eleven-entry line, after `make t0`. The runner exits 2 when any entry is a harness error, after it has written the report and its JSON (`RunCatalog.java:526`). With both files written, exit 2 is the line's result, and each entry is read by type. Either file missing is a stop.
- **(d):** `make gate` once.
- **A line longer than one tool call** ((c) or (d)) is started once, detached, with its output and its exit written to files in the data directory, and waited for in the foreground. The session never ends its turn while the line runs. The line is not split, and it is not run again to fit.
- **Failures:**
  - Any failure outside the task in a `make t0` or the gate stops the session. So does any failure of `MutationNativeTraceTest`, whatever its form. See the next section.
  - A failure of the task's own other code is fixed within the task's paths and committed through the hook. Acceptance then starts again at (a) on that commit.
- **Where it runs:** on the shape, with 12 GB, and nothing heavy beside it (C1-S4-f1's sessions included).
- **Then** the Done line and `docs/reviews/C1-S5-f1.md`, `status: requested`, as above. The decisions named are the four of "Step 1, continued" and this one.

### The descriptor-race flake, until item 11 is on a branch (decision "C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)", item 5; that reading withdrawn, 2026-10-18)

**Withdrawn** (2026-10-18; the person's instruction of 2026-10-17 evening; decision "C1-S5-f1, acceptance (b)'s four checks, and the flake a stop", item 4). The one-more-run reading that stood here is gone, for every session and for the operator, on every branch. In its place:
- **A failure outside the task stops the session, as `CLAUDE.md` says.** This covers a `make t0` (the hook's or a session's), a `make gate` and a merge gate. The descriptor-race flake is included: `MutationNativeTraceTest.psi1AndPsi2ClosedOrReusedDescriptorsKeepTheCallsOwnRow` with `race open got <M>, expected <N>`, and every other form of it.
  - The record goes in a sub-bullet under the session's own line in "Tasks in progress", beginning with its own task id. For the flake it names C1-psirace, the tier, the parameter, the numbers, the cores and `/proc/loadavg`.
  - The run's log goes in the session's note's data directory. For a merge gate, the operator records it with the merge's log.
  - It is not a new entry at the top of "Failures under triage", where C1-psirace's entry merges.
  - Uncommitted work stays in the worktree. The tier is not run again.
- **`CLAUDE.md`'s own readings stand:** a tier over its budget only, or ended at its limit while still making progress on a busy host. A `make t0` that fails only so is run again once the 1-minute load is low.
- **On a branch that holds item 11** (this one, since `3473c6ae`), any failure of `MutationNativeTraceTest` is a stop, whatever its form.
- Never `--no-verify`. No edit of the test or the probe outside item 11.

*The withdrawn text, for the record:* a tier that failed only on that test with M = N + 1 was recorded under the session's line and run once more, a pass counting; a second such failure, or any other form, was a stop.

### Step 2 (reviewer)

One round on the diff (PLAN §11.8 bounds it at three). Build what should break it, and check that it does:
- a part that the harness failed (`not-built`; an F4 `internal-error` whose frame is `achates.cli`; an `internal-failure`) counted as the code's;
- a mixed run (one refusal, one `not-built`) that closes `fail`;
- an F3 part caught;
- a part line made from an `IOException` in its cause chain (round 6, item 4 (c): the command must end with no closing line);
- a rewrite's refusal before any run caught;
- any output that changes without `--mutation-rows`, or on a path that did not end in a harness error at T3 (`a300a798`). This is the join's condition (decision "C1-S5", item 4), read on the diff: the path of every changed line;
- a harness error's detail that names a unit the run did not record;
- item 9: a row other than `survived` that it moves; two documents read as equal that differ (a normalized read, the wrong file, a part's Lean module taken for its document); a manifest in one dump only counted; a detail naming a part that is not in both dumps; a part read without its two goldens, or with the control's files unequal to them; goldens read from a tree other than the run's snapshot. The join's condition, with item 9, is: no output changes on a path that did not end in a harness error at T3, and no status moves but a `survived` one.
- item 10:
  - the R0 rule's code or any of its outcomes changed (every existing case stays as it is);
  - an R2 base that accepts a B differing from A in any byte;
  - a base in neither state that does not stop;
  - a flag, an argument or a second statement that selects or restates the rule.
- item 11 (M5-mutdeep-f2's tracer probes, Ξ1's rows):
  - a case of the four that still predicts a number: the forced taker, on today's probe and on the fix;
  - a check of Ξ1, item 2, or of the held rows dropped or weakened, such as a row's result matched against a printed set instead of its own open's number;
  - the observer opening a descriptor or making a traced call in the window, so that a held case deadlocks or races itself;
  - a retry, a skipped iteration, a timer or a changed count;
  - a free case that can no longer race (an observer that acts only after the open returns);
  - any other mode of the probe changed.
  
  Neither item changes an output of `achates` or of the runner, or a verdict: no suite and no command reads either file.

Runs: its set `tests/fixtures/review/C1-S5-f1/`, alone; the module tests; the self-test; for items 10 and 11, plants in private copies (`ChangedPaths` on planted bases; the probe with a forced taker), with no `run.sh` beyond the set's. No gate unless a finding needs one, and no `mutate` line beyond one entry if a finding needs it. The verdict goes in `docs/reviews/C1-S5-f1.md` and the review's line in `STATUS.md`.

### Step 3 (operator)

`ops/finish C1-S5-f1`: its merge gate on the shape, nothing beside it.

## C1-S5-r · [untrusted] · triage, with the operator's lines — the rerun of step 3's harness errors of kinds (b) to (e) and of its two survivors, at both tiers, and the joined report

**Why.** Decision "C1-S5", items 2 to 6, and decision "C1-S5, second pass", item 1 (a). Step 5: "fix, shrink, pin, rerun". The fix is C1-S5-f1, and its self-test cases are the pins. Nothing else is shrunk. The two survivors run again for C1-S5-f1's item 9 (if its step 0 split item 9 off, they leave both lists).

**Depends on:** `ops/finish C1-S5-f1`. A worktree of its own from `main`, with step 2's store (`ACHATES_CACHE=/cache/achates`). No merge between T3 and its tree changes a code root, a fixture, a golden, the catalog or a patch, except C1-S5-f1 (the join's condition). The merges of C1-S4 and C1-S4-f1 come after its lines end. *(C1-S4-f1 deferred to M6, 2026-10-18: only C1-S4's merge, after this task's own (step 4); decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 5.)*

**Resources** (rule 4; "Amended at C1-host"): the shape (`--cpus=4 --cpuset-cpus=0,2,4,6`), 12 GB, nothing heavy beside it, and no session writing its worktree while a line runs. The lines are the first at two jobs at deep. Their record (wall time, and any harness error that is the JVM's memory) is the measurement C2's full lines rest on.

### Step 1 (triage): the claim and the pre-run record

- Correct `docs/runs/C1.md`'s heading "Step 3 — the runs and their record (triage, 2026-10-18, …)" to 2026-10-17 (decision "C1-S5", item 8).
- Read and write down:
  - `main`'s head;
  - `git log --first-parent --format='%h %ad %s' a300a798..main` and `git diff --stat a300a798 main -- frontend lean mutation scripts bin build-logic tests conformance corpora`: only C1-S5-f1's paths (as amended 2026-10-18, items 10 and 11) and texts (C1-psirace's included), or a stop for the architect;
  - item 9's premise: `git diff --stat 1323f209 HEAD -- tests/fixtures/expected/ir tests/fixtures/expected/manifest` prints nothing (no golden changed since step 2's `review/M3-T3c --deep` on T2), or a stop for the architect;
  - the three check lines' output;
  - `/proc/loadavg`.
- State the deep line's growth, as round 6 asks, from step 3's deep line: no deep conformance, differential or evidence result computed is expected, and the store grows by the verdict memo's entries.
- Commit. The run's tree is that commit.

### Step 2 (operator): the lines

In `wt/C1-S5-r`, detached, as C1-S3's were run: each line to its own log under `/cache/c1-logs/` (`c1-s5r-pre.log`, `c1-s5r-quick.log`, `c1-s5r-deep.log`), each exit to `c1-s5r-exits.txt`, and `/proc/loadavg` every 600 s to `c1-s5r-load.txt` while they run.
```
printenv ACHATES_CACHE                                  # /cache/achates
awk -F'"' '/^path = /{p=$2} /^tree = /{print p, $2}' verified/trusted.toml | while read -r p t; do [ "$(git rev-parse "HEAD:$p")" = "$t" ] || echo "moved: $p"; done   # nothing
[ -z "${JAVA_OPTS:-}${JAVA_TOOL_OPTIONS:-}${JDK_JAVA_OPTIONS:-}${_JAVA_OPTIONS:-}" ] || { echo 'a JVM option is set in the environment'; false; }
bin/achates mutate --check-planting --one-per-path --tier quick
bin/achates mutate --targets lift,own,ir --tier quick --jobs 2 --only lift-drop-check-index,lift-drop-check-index-store,own-alias-args-read-only-rejected,lift-const-d1-descriptor-ignored,lift-const-d3-multianew-sum-of-counts,lift-const-d3-bound-per-allocation,lift-jdk-arraycopy-unequal-types-linked,lift-jdk-link-unlisted-same-class,lift-jdk-narrow-arg-range-unchecked,lift-jdk-nonnull-checks-dropped,own-statics-pass-writer-allowed,own-statics-read-anchored-as-allocation,own-extracted-constants-word-not-listed,own-jdk-arraycopy-equal-path-rejected,own-jdk-copyof-result-shares-source,own-jdk-externals-list-direct-only,ir-reader-field-final-from-nullable,ir-writer-switch-keys-text-order,ir-validator-nn1-adjacent-only,ir-validator-div1-kill-by-read,lift-no-freshness-store --report build/mutation-quick-s5r.md
bin/achates mutate --targets lift,own,ir --tier deep --jobs 2 --only lift-drop-check-index,lift-drop-check-index-store,own-alias-args-read-only-rejected,own-summary-drop-callee-writes,lift-const-d1-descriptor-ignored,lift-const-d3-multianew-sum-of-counts,lift-const-d3-bound-per-allocation,lift-jdk-arraycopy-unequal-types-linked,lift-jdk-link-unlisted-same-class,lift-jdk-narrow-arg-range-unchecked,lift-jdk-nonnull-checks-dropped,own-statics-pass-writer-allowed,own-statics-read-anchored-as-allocation,own-extracted-constants-word-not-listed,own-jdk-arraycopy-equal-path-rejected,own-jdk-copyof-result-shares-source,own-jdk-externals-list-direct-only,ir-reader-field-final-from-nullable,ir-writer-switch-keys-text-order,ir-validator-nn1-adjacent-only,ir-validator-div1-kill-by-read,lift-no-freshness-store --report build/mutation-deep-s5r.md
```
The two `--only` lists are each tier's harness errors, other than kind (a), and its two survivors, in step 3's JSON reports, computed from them (21 and 22). The exits are read as step 3's pre-run record reads them: a failed check line or preflight stops the lines for the architect; exit 0, or exit 2 with its report written, runs the next line; anything else stops. Expected: "0 of 21 (22) entries come from the memo".

### Step 3 (triage): the record

- Copy the reports, logs, exits and load samples into `docs/runs/` (`C1-s5r-*`).
- Write in `docs/runs/C1.md` "Step 5 — the rerun of step 3's harness errors, and the joined report":
  - the invocations' table, as step 3's;
  - each rerun entry's verdict, detection, detail and kind;
  - kind (c)'s units in error, each classified by table S: (c1) a failure of the harness or the machine that the plant did not cause, or (c2) the code's failure beside a harness unit, or a harness unit that the plant's own output caused. Under the person's answer (A) (decision "C1-S5, the person's answer (A), 2026-10-17"), a (c2) row stays a harness error, listed apart with its units in error and the methods whose verdict or reasons differ from their header. A (c1) row whose class is a defect of the harness goes to the architect for C1-S5-f2;
  - the joined reports, `docs/runs/C1-mutate-{quick,deep}-joined.{md,json}`, by decision "C1-S5", item 4. They are computed by a program from the four JSON reports, its text in the record and run from scratch under `build/`. Its checks: every catalog id once; the rerun's ids exactly its selection; the totals counted again; a line naming each invocation with its command line, tree, jobs, "from the memo" line and control;
  - the joined kill rates per tier and component;
  - the stand-in for the deep control's computed count (item 5);
  - the load samples, N6's listing, F2's catches by pair (planted component, stopping component), and the `manifest` catches apart, each with its part.
- Write `STATUS.md`, "Failures under triage": by kind, with (c)'s classification for the architect.
- The record in `verified/` waits for C1-S4-r (decision "C1-S5, second pass", item 5). If step 4 does not merge, it is added here when every harness error left in the joined deep table is a mutant's `internal-failure` or F3 line ("Amended at M5-F3b-f2, round 2").
- No entry is run again.
- *(Added 2026-10-18, decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 5.)* Move this task's line to "Done this milestone", beginning with `C1-S5-r` (the record written, with the joined numbers). Until then `ops/finish` reads the task as part way.

### Step 4 (operator)

*(Added 2026-10-18; the order lacked it.)* `ops/finish C1-S5-r`, after step 3's commit, with nothing beside its merge gate. It comes before C1-S4-r's branch is made: that worktree is made from `main`, and its `python3` line reads `docs/runs/C1-mutate-quick-joined.json` there.

## C1-S4 · [untrusted] · test writer, then a triage step, then a reviewer step (the goldens) — step 4: a targeted case for each non-catch that a fixture can hold

**Why.** C1's step 4: "Survivors: each becomes a targeted case from the test writer, or stays open and counts against the targets." Decision "C1-S5, second pass", items 1 (b), 2 and 3; `docs/notes/m5-s3-handoff.md`, section 6 (b).

**Its first session** (test writer, ended 2026-10-17 17:43 -0700, `29952890` on its branch):
- no fixture can catch the two survivors, because no suite of the harness read a manifest's `assumes` or `externals` (C1-S5-f1's item 9 reads the manifest now);
- `lift-cf2-off` cannot be a fixture;
- the six entries of section 6 (b) are step 4's;
- its `make gate` passed on the unchanged tree.

**Tier.** Untrusted: fixtures, the catalog's `caught_by`, goldens. No code. The goldens are reviewed, as M5-F4's were (PLAN §11.6).

**Depends on:** nothing, for its writing. Its merge comes after C1-S5-r's lines end, since a fixture merge breaks that join's condition (decision "C1-S5", item 4).

### Step 1 (test writer, continued; cores 8 and 10)

From the docs and the JVMS only, with the fixture checklist (rule 3) for each fixture.
- **Section 6 (b)'s constructs, five of them on this branch:**
  - one reader of a table `A`, with `B = A` declared and read by no method (`lift-const-d4-all-fields-not-fixed`);
  - an `arraycopy` whose operand is an `Object` parameter, or a merge of `int[]` and `long[]` (`lift-jdk-arraycopy-merge-typed-linked`);
  - a class with a constant table whose superclass is a JDK class other than `Object` (`lift-const-d2-superclass-not-object-allowed`);
  - a row of a static table stored into a fresh array (`own-statics-store-into-owned-tree-allowed`);
  - a lifted callee that reads a table through `getstatic` (`own-statics-pass-to-static-reader-allowed`).
  
  The sixth case needs a direct `System.arraycopy` whose source and destination are two paths that may overlap (`own-jdk-arraycopy-unequal-paths-accepted`). It is written on C1-S4-f1's branch, after that task's builder. Here its evidence could not pass, since check (5) opens only at a fixture call, and a waiting line cannot name a C1 task (`docs/fixture-format.md` 3.1). *(Deferred to M6 with C1-S4-f1, 2026-10-18: the entry stays an open gap; decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 1.)*
- **Decision "C1-S5, second pass", item 1 (b)'s six constructs**, each in an assembler listing where the format holds it:
  - a writer of a table's field, in a method of its class other than `<clinit>`, that names the field through a subclass (`lift-const-d2-writer-scan-named-owner-only`);
  - such a writer that nothing calls (`lift-const-d2-writer-scan-reachable-only`);
  - a `<clinit>` with an exception handler (`lift-const-d3-handler-allowed`);
  - a second method named `<clinit>` (`lift-const-d3-second-clinit-unchecked`);
  - two classes where the second's initializer needs the first (`lift-const-d4-loader-reused`);
  - a class method named through an `InterfaceMethodref` (`lift-jdk-link-interface-methodref`).
  
  Where the format cannot hold one (the tool stops with no document, as at CF3, or the JVM cannot load the class), its catalog entry says why, as C1-S4 found for `lift-cf2-off`.
- **Each fixture's checks:**
  - `fixtures lint` and `fixtures build`;
  - `evidence` over it, under every compiler its header names;
  - `bin/achates mutate --only <id> --tier quick` on the branch, read by type. A verdict that is not a catch is recorded, never forced.
- **`mutation/catalog.toml`:** the `caught_by` of the entries the new fixtures are for, and of no other entry.
- **At the end:**
  - `make gate` once;
  - a line in `STATUS.md` that begins with `C1-S4`, giving the entries its fixtures are for (each with its `mutate --only` verdict) and those it could not hold (each with the reason);
  - commit.

### Step 2 (triage)

- *(Added 2026-10-18, decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 5.)* First, `main` is merged into the branch (`git merge main`, a merge commit and nothing else). The branch is based at `4fa5ef16`, before C1-S5-f1's item 11, so without the merge its gate would run the descriptor-race probe that item 11 replaced. `main` touches none of its paths (`git merge-tree` clean, 2026-10-18). The gate then runs on the tree that the merge gate will judge. The union merge of `STATUS.md` keeps both forms of one line that `main` changed: C1-S3's Done line, dated 2026-10-18 on the branch's base and 2026-10-17 on `main`. This was measured with `git merge-tree` and line sets on 2026-10-18; no other line of any union file is affected. The old form is removed in an ordinary commit through the hook, and nothing else is edited.
- The goldens (IR, manifest, Lean) and the evidence results of the new files under every compiler, each checked against its header. A disagreement is a finding, never a golden to match.
- `make gate` once on the shape, with nothing beside it and not beside C1-S5-r's lines.
- `docs/reviews/C1-S4.md`: `status: requested`, the range `main...C1-S4`, the new files.
- Commit.

### Step 3 (reviewer), through `ops/finish C1-S4`

One round on the goldens' diff, read against the headers and the text (PLAN §11.6).

### Step 4 (operator)

`ops/finish C1-S4`, after C1-S5-r's lines end. Its merge gate runs on the shape, not beside a line. *(In the order since 2026-10-18: after `ops/finish C1-S5-r`; decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 5.)*

## C1-S4-f1 · [untrusted] · step 0 (reviewer, on branch `C1-S5`), builder, test writer, triage, then a reviewer step — check (5) opened at a JDK call, and the direct `arraycopy` fixture · **deferred to M6** (the person, 2026-10-17)

**Deferred to M6** (the person's answer, 2026-10-17, about 20:40 -0700, after its builder's stop `ba9871c9` and its architect's resolution `ba45c465`; decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17"). What follows in this section is C1's plan for the task, kept as a record. None of it runs in C1. *(In M6, since its step 0's round 2 (rejected, F1 and F2): the task's steps from round 3 on are `plan/M6-tasks.md`, "C1-S4-f1 in M6", and the design is `docs/notes/c1-s4-f1-design.md` (decision "C1-S4-f1-r2"). The bullets below that it replaces are marked.)*
- *The entry.* `own-jdk-arraycopy-unequal-paths-accepted` stays `not applicable`, in the denominator, an open gap. Its owner is the architect, at step 7's hand-off, for M6 (`plan/C1.md`, "Hand-off", item 1). It counts as it is in the joined reports.
- *The branch.* `C1-S4-f1` (`152c4ed5`, `83c9a3d7`, `ba9871c9`, `ba45c465`) stays unmerged, kept for M6. Nothing of it merges in C1: its code is not reviewed. There is no `ops/finish C1-S4-f1` in C1.
- *Its records,* none of them on `main`:
  - `git show C1-S4-f1:docs/notes/c1-s4-f1.md`, with `docs/notes/c1-s4-f1/` on that branch (the logs, the gate's table, `OwnerSweep.java`, `owner-sweep.txt`). Its section "Architect's resolution, 2026-10-18" holds the next command lines;
  - `git show C1-S4-f1:docs/decisions.md`: decision "C1-S4-f1, a call site whose owner names no class";
  - `git show C1-S4-f1:STATUS.md`: its lines under "Tasks in progress" and its answered entry under "Needs a human";
  - `git show C1-S4-f1:docs/runs/M5.md`: the failed gate's table.
  
  On `main`: `docs/reviews/C1-S4-f1.md` (step 0, round 1, approved, O1 to O4) and `tests/fixtures/review/C1-S4-f1/step0/`.
- *M6's starting point:* the step 0's approval (round 1) and the resolution. M6 begins with the reviewer's step 0, round 2, on the resolution's item 1, after the branch merges `main`. Then come the builder's step 1, continued, and steps 2 to 5 below (decision, item 3).

**Why.** Decision "C1-S5, second pass", item 2; decision "M5-S2", item 5; the hand-off, section 6 (b). `own-jdk-arraycopy-unequal-paths-accepted` is `not applicable`. Its case is a direct `System.arraycopy` of two paths that may overlap. The fixture's reject `ALIAS_ARGS` has the evidence `monitor` (`docs/fixture-format.md` 6.1). Check (5) opens only at a fixture call (6.2; `docs/notes/evidence.md`).

**The form** (C1-S5's step 0 reviews it). Check (5) is opened, as at a fixture call, at every `invokestatic`, `invokevirtual` and `invokeinterface` of a judged activation whose named owner class the JVM reports defined by the boot or the platform loader.
- It uses the same token, the same snapshot of the reference arguments with the receiver, the same comparison at return or throw, and the same forest condition at the activation's entry.
- The JVM's record of the class's loader decides, not a list of JDK methods.
- The differential still never opens check (5).
- No reason code, evidence kind or row of 6.1 changes.

**Tier.** Untrusted: `frontend/evidence` is a builder's path. The reviewer's steps are there because the change decides what a reject's evidence counts (PLAN §9.4's table), and the risk is a reject that passes by a finding that shows no sharing.

**Depends on:** `ops/finish C1-S5`, with this form approved at its step 0. If it was rejected, the architect redesigns first, on this branch. *(Approved at round 1, with O1 to O4, `docs/reviews/C1-S4-f1.md`; decision "C1-S5, step 0's round 1", item 3. The person kept it in C1: decision "C1-S5, the person's answer (A), 2026-10-17", item 4.)*
- Its merge comes after C1-S5-r's lines end. *(Not in C1: deferred to M6, above.)*
- C1-S4-r waits for it, unless its step 0 or its review is rejected. Then the entry stays an open gap with this task, after C1. *(Deferred to M6, so C1-S4-r does not wait for it, and the entry stays an open gap; decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", items 1 and 6.)*

**Paths:**
- `frontend/evidence/**`;
- the `monitor` paragraph of `docs/fixture-format.md` 6.2 (its sentence on check (5)), and `docs/notes/evidence.md`;
- `docs/notes/c1-s4-f1.md`, `docs/runs/M5.md` (the gate's table) and `STATUS.md`.

Not: a trusted path, any other module, the differential's use of the monitor, a fixture (the test writer's), a golden (triage's), the catalog (the test writer's), a review set or a promise file.

### Step 1 (builder)

- **The form**, as the step 0 approved it. Owners are resolved through the weave's hierarchy loader without initializing them (`Class.forName(name, false, hierarchy)`), as the frame computation does (O3). *(Replaced at decision "C1-S4-f1-r2", item 1: the owner test is the design note's section 2, decided from the boot layer and the image, with no class loaded.)*
- **6.2's sentence** (O1): the credit stays at the activation, as 6.2 has it today, and the sentence names the JDK calls among the places where check (5) opens. The sharper form of O1 (a token only at a site that a manifest's `ALIAS_ARGS` reason names) is not this task's; it is listed for step 7's hand-off.
- **Module tests of `frontend/evidence`:**
  - two reference arguments that share an object which a JDK call writes: a finding;
  - sharing with no write: none;
  - a value-class argument: none;
  - inputs that are not a forest at the activation's entry: none, as at a fixture call;
  - a JDK call that throws into a handler of the method, and one whose throw leaves the method: both close the token (O3);
  - a JDK call that calls back into a fixture method: the tokens nest;
  - an array owner (`int[].clone()`, owner `[I`): opened, with its one argument (O3);
  - an owner that the hierarchy loader cannot resolve: the weave is refused with its reason, as `getCommonSuperClass`'s is, never a choice either way (O3); *(Replaced at decision "C1-S4-f1-r2", item 8: the design note's section 10 lists the owner cases.)*
  - a named owner that the application loader defines: not opened.
- **Acceptance**, in `docs/notes/c1-s4-f1.md` with its numbers:
  - (a) the module tests;
  - (b) `bin/achates evidence --all` on the built fixtures, before and after: every result file byte-equal (a result's `checks [5]` is a set of rules, O4), and the count of check (5) findings at JDK calls;
  - (c) which keys move, and what the next gate and C1-S4-r's deep control compute again (O4): the witness memo's key hashes the `frontend/evidence` jar (`EvidenceJudge.java`:123), so every witness run is computed once (the stored results hold 279 `monitor`, 114 `static-write` and 41 `shared-vs-copied` checks); the differential's tool hash (`Diff.java`:61) is measured not to move; the install's digests and the keep code's listings that move with the jar;
  - (d) `make gate` once on the shape, with nothing beside it and not beside C1-S5-r's lines.
- **Then** a line in `STATUS.md`, under "Tasks in progress", that begins with `C1-S4-f1`: step 1 is done and the task goes on. Commit.

Beside C1-S5-f1 and C1-S4's test writer it edits and runs module tests only. (b) and (d) run with nothing heavy beside them.

**Step 1, continued** (amended 2026-10-18; decision "C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)", items 5 and 7).
- *Where it stopped.* The first session claimed the step at `152c4ed5` (cores 8 and 10). Its hook's `make t0` first reached its 180 s limit (load 2.62), then failed on C1-psirace's flake (495 of 496 CLI tests passed). Its implementation and records are uncommitted in its worktree.
- *The continuation runs on the shape* (`--memory=7g --cpus=4 --cpuset-cpus=0,2,4,6`), as the only session there and with nothing heavy beside it. Its first lines check the shape (`nproc` 4, `cpu.max` `400000 100000`, `cpuset.cpus.effective` `0,2,4,6`); any other reading is a stop.
- *First:* the worktree's work as it stands is read (`git status`, `git diff`, its note) and committed through the hook's `make t0`, under the flake's rule (C1-S5-f1, "The descriptor-race flake, until item 11 is on a branch"). Nothing is discarded or rewritten to get past the hook.
- *Then the rest of step 1, (a) to (d) included:* the module tests, acceptance (a) to (d) in `docs/notes/c1-s4-f1.md`, and its line under "Tasks in progress" (the test writer's step follows). Its (b) and (d) run now, because they cannot run beside C1-S5-f1's acceptance line or gate, or beside C1-S5-r's lines, later.
- *The flake's rule* holds for its `make t0` runs and its gate. This branch reads the plan as `main` had it at `defaa593`, so the rule is in its continue line, and in `git show C1-S5-f1:plan/C1-tasks.md` until C1-S5-f1 merges.
- *Its steps 2 and 3* take the same rule until the branch holds item 11, which happens at its merge.
- *(Amended 2026-10-18, second; the person's instruction of 2026-10-17 evening; decision "C1-S5-f1, acceptance (b)'s four checks, and the flake a stop", item 4.)* The flake's one-more-run reading is withdrawn for this task too: a failure outside the task in a `make t0` or a gate, the flake included, stops the session as `CLAUDE.md` says, and the tier is not run again (C1-S5-f1, "The descriptor-race flake, until item 11 is on a branch", as it now reads). Its continuation already read it so (`git show C1-S4-f1:docs/notes/c1-s4-f1.md`, "Continuation on the shape"). Its later lines carry it.

### Step 2 (test writer)

- The fixture: a direct `System.arraycopy` whose source and destination are two paths of one parameter that may overlap without being equal. Derive it from the docs and the JVMS, with the fixture checklist: its witness makes a shared cell differ at return.
  - The method that holds it holds no copy of `docs/ownership.md` 5.2's equal-path row.
  - The witness makes the two paths one object through the indices, from inputs that are a forest at the method's entry (6.2's forest condition). It does not use constant distinct slots, or rows made one object before the call.
- `evidence` over it.
- `bin/achates mutate --only own-jdk-arraycopy-unequal-paths-accepted --tier quick`, read by type.
- That entry's `caught_by`.
- Commit.

### Step 3 (triage)

- The fixture's goldens and evidence result, checked against its header. A disagreement is a finding.
- `make gate` once on the shape.
- The Done line: a line that begins with `C1-S4-f1`.
- `docs/reviews/C1-S4-f1.md`: `status: requested`, the range `main...C1-S4-f1`, and decision "C1-S5, second pass".
- Commit.

### Step 4 (reviewer)

One round on the diff:
- what the step 0 asked, read on the code, with its O3 (the throw paths, array owners, an unresolvable owner); *(Since decision "C1-S4-f1-r2": the owner test and its frame, the design note's sections 2 and 5, in place of "an unresolvable owner".)*
- a finding at a JDK call that shows no sharing;
- any evidence result that moved;
- the fixture's witness and its goldens, with the step 0's O1 and O2: no equal-path copy in the fixture's method, and a witness that makes the two paths one object through the indices from a forest at entry.

The verdict goes in `docs/reviews/C1-S4-f1.md` and `STATUS.md`.

### Step 5 (operator)

`ops/finish C1-S4-f1`, after C1-S5-r's lines end. Its merge gate runs on the shape, not beside a line. *(Not in C1: deferred to M6, above.)*

## C1-S4-r · [untrusted] · triage, with the operator's lines — the second rerun: the quick tier whole, the deep tier by entry, and the final joined report

**Why.** Decision "C1-S5, second pass", item 2.
- Step 4's fixtures add parts to every entry's suites, so a row of step 3 or of C1-S5-r can move on the new tree. The join by entry holds only for rows that cannot move.
- So the gate's tier is measured whole, on one tree.
- The deep tier runs again the entries that step 4 reaches, and every entry whose quick row moved.

**Depends on:** `ops/finish C1-S4` and C1-S5-r's record, merged (`ops/finish C1-S5-r`). *(Amended 2026-10-18: it no longer waits for C1-S4-f1, which is deferred to M6; decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 6. It read: "`ops/finish C1-S4`, `ops/finish C1-S4-f1` (unless C1-S4-f1's step 0 or its review was rejected), and C1-S5-r's record".)*
- A worktree of its own from `main`, with step 2's store.
- No merge between C1-S5-r's tree and its tree changes a code root, a fixture, a golden, the catalog or a patch, except C1-S4. *(C1-S4-f1 was the other exception; it does not merge in C1.)*

**Resources:** as C1-S5-r's. The quick line is the first whole run at two jobs, and its pre-run record states its time and memory from C1-S5-r's lines (rule 4).

### Step 1 (triage): the pre-run record

- `main`'s head. `git log --first-parent --format='%h %ad %s' <C1-S5-r's tree>..main` and the code-root diff, as C1-S5-r's: only C1-S4's paths, and texts, or a stop for the architect. A `frontend/evidence` path is a stop: C1-S4-f1 does not merge in C1. *(Amended 2026-10-18; it read "only C1-S4's paths, C1-S4-f1's paths and texts".)*
- `docs/runs/C1-s4r-catalog-ids.txt`: the ids whose catalog entry changed between C1-S5-r's tree and this one, one per line. A program computes it from the two `mutation/catalog.toml`, and its text goes in the record. *(The rule is unchanged by the deferral; only the content moves. `own-jdk-arraycopy-unequal-paths-accepted` would have been on it through C1-S4-f1's step 2. Measured on the branches on 2026-10-18: C1-S4 changes six entries, and C1-S4-f1's branch none. The list is computed here all the same, never taken from that count.)*
- Item 9's premise: `tests/fixtures/review/M3-T3c/run.sh --deep` once, on the shape, with nothing beside it. Its result is ok, or a stop for the architect.
- The three check lines' output, `/proc/loadavg`, and the lines' growth: what the deep control computes for C1-S4's paths (the new fixtures' parts). C1-S4-f1's key moves are not in it, since its jar does not merge. *(Amended 2026-10-18; it read "what the deep control computes again for C1-S4-f1's keys, from C1-S4-f1's note".)*
- Commit. The run's tree is that commit.

### Step 2 (operator): the lines

In `wt/C1-S4-r`, detached, as C1-S5-r's: each line to its own log under `/cache/c1-logs/` (`c1-s4r-pre.log`, `c1-s4r-quick.log`, `c1-s4r-deep.log`), each exit to `c1-s4r-exits.txt`, and `/proc/loadavg` every 600 s to `c1-s4r-load.txt` while they run.
```
printenv ACHATES_CACHE                                  # /cache/achates
awk -F'"' '/^path = /{p=$2} /^tree = /{print p, $2}' verified/trusted.toml | while read -r p t; do [ "$(git rev-parse "HEAD:$p")" = "$t" ] || echo "moved: $p"; done   # nothing
[ -z "${JAVA_OPTS:-}${JAVA_TOOL_OPTIONS:-}${JDK_JAVA_OPTIONS:-}${_JAVA_OPTIONS:-}" ] || { echo 'a JVM option is set in the environment'; false; }
bin/achates mutate --check-planting --one-per-path --tier quick
bin/achates mutate --targets all --tier quick --jobs 2 --report build/mutation-quick-s4r.md
python3 -c 'import json,sys; st=lambda p:{e["id"]:e["status"] for e in json.load(open(p))["entries"]}; w,j=st(sys.argv[1]),st(sys.argv[2]); c=set(open(sys.argv[3]).read().split()); print(",".join(i for i in w if i in c or w[i]!=j.get(i)))' build/mutation-quick-s4r.json docs/runs/C1-mutate-quick-joined.json docs/runs/C1-s4r-catalog-ids.txt | tee build/s4r-deep-only.txt
bin/achates mutate --targets all --tier deep --jobs 2 --only "$(cat build/s4r-deep-only.txt)" --report build/mutation-deep-s4r.md
```
- The `python3` line writes the deep line's list: every id of the catalog file, and every entry whose status in the whole quick report differs from its status in C1-S5-r's joined quick report. Its output goes into the quick line's log.
- The exits are read as C1-S5-r's. Expected: "0 of 242 entries come from the memo" at quick, and none from the memo at deep.

### Step 3 (triage): the record

In `docs/runs/C1.md`, "Step 5 — the second rerun, after step 4":
- the invocations' table;
- the whole quick report as the gate's tier: kill rates per component, and the 90 % line on one tree. Copy it as `docs/runs/C1-mutate-quick-final.{md,json}`;
- every entry whose quick status differs from C1-S5-r's joined quick report, with what moved it. Each is a finding to classify, by kind;
- the deep list, and why each entry is on it;
- the final joined deep report, `docs/runs/C1-mutate-deep-final.{md,json}`: C1-S5-r's joined deep report with this run's rows, by decision "C1-S5", item 4's rule, with its program and checks as C1-S5-r's. It names the join's limit: a row that step 4's fixtures would move at deep alone;
- kind (c)'s units again, the (c2) rows apart as C1-S5-r lists them (the person's answer (A)), the `manifest` catches, F2's pairs, N6's listing and the load;
  - *(Added 2026-10-18, decision "C1-S5-f2", item 2.)* The (c1) row, `own-summary-drop-callee-writes` at deep, apart as well, with that decision's class (M6-P1 round 17's reply framing) and owner (M6-P1-f1's parts 7 and 7b, after C1's close). It is never counted among the (c2) rows.
  - A rerun row with the same signature is read by that decision: a worker line that is not an outcome, under a heap-checked method of a `char` array or field.
  - A (c1) unit of any other class goes to the architect;
- `verified/`: the record (T2, T3, C1-S5-r's tree and this tree) when every harness error left in the final deep table is a mutant's `internal-failure` or F3 line. Otherwise it waits, and the record says why. *(Read at C1-close, 2026-10-18: it waits, on the four (c2) rows and the (c1) row, and the wait has no end in C1. Closing C1 without it, or changing the condition, is the person's; decision "C1-close", items 1 and 2.)*

Then `STATUS.md`, "Failures under triage", by kind. No entry is run again. *(Added 2026-10-18, decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 5.)* Last, this task's line goes under "Done this milestone", beginning with `C1-S4-r`, with the final numbers.

### Step 4 (operator)

*(Added 2026-10-18; the order lacked it.)* `ops/finish C1-S4-r`, after step 3's commit, with nothing beside its merge gate. Step 6 reads this record on `main`.

## C1-S6 · [untrusted] · the operator's line, then triage — step 6: the affected deep run since step 2's tree, and C1's report

**Why.** `plan/C1.md`, steps 5 and 6; RUNBOOK, Day 58, as it now applies (decision "C1-close", items 4 and 5).
- Step 2's tree, T2 (`1323f209`), was the deep tier's last whole run of conformance, the differential, the generator at scale and the near-miss suite. Steps 3 and 5 ran the mutation step alone.
- The affected run re-verifies what changed since T2, with memoization for the rest (C1's step 5; PLAN §10.4).
- A structural mismatch that only this run catches is an escape under PLAN §13's second condition, and step 7 reads it.

**Depends on:** `ops/finish C1-close` (this record on `main`) and C1-S4-r's record on `main` (`ops/finish C1-S4-r`, `4e1ec3b7`). It does not wait for the person's answer on `verified/` (decision "C1-close", item 3).
- The worktree `wt/C1-S6` is made from `main` by the line itself (`ops/sh -t`).
- Its tree is `main`'s head when the line starts. In C1's order only texts merge between `4e1ec3b7` and it (`ops/finish C1-close`). A code root that moved all the same is in the selection, by `AFFECTED_SINCE`; a trusted tree that moved stops the line, by its check.

**Resources:** lane T at 12 GB, `--memory=12g --cpus=4 --cpuset-cpus=0,2,4,6`, with the siblings 1, 3, 5 and 7 idle (decision "C1-host", item 1), as step 2's run had.
- Nothing beside it on lane T. Elsewhere, only edits and the hook's t0, on 8 and 10 and on the slow cores (decision "C1-host", item 1; decision "M6-plan", B3).
- No gate, merge gate, `mutate`, preflight, review set as a record, other deep tier or proof build anywhere while it runs. Nothing writes `wt/C1-S6`.
- *Expected time:* 6 to 10 hours, most of it the generator at scale. Step 2's rows on OLD were 31,593.6 s for the generator, 2,485.7 s for the differential, 1,669.2 s for deepTest, 395.6 s for conformance and 48.6 s for the near-miss suite. One thread of NEW's fast cores does OLD's work in about 0.57 of its time. That is a projection, not NEW's number; the record gives NEW's own. The deep tier has no wall-clock limit.
- *The store:* `/cache/achates`, unchanged until the line ends (decision "C1-close", item 7).

### Step 1 (operator): the affected deep run

The line is in the commands below. In `wt/C1-S6`, detached, its log at `docs/runs/C1-deep-affected.log` and in `ops/logs C1-S6`.
- *It checks first,* and stops before `make` if a check fails:
  - `ACHATES_CACHE` set (`/cache/achates`);
  - the cpuset `0,2,4,6` and the memory limit `12884901888`; it prints `nproc`, `cpu.max` and `/proc/loadavg` beside them;
  - every trusted tree still `verified/trusted.toml`'s (the awk line);
  - none of the four JVM option variables set.
- *Then:* `AFFECTED_SINCE=1323f209d74b354ebc58c3ff410880041194bcde make deep AFFECTED=1`.
- *Expected rows,* by `Affected`'s rules on the change since T2 (decision "C1-close", item 4):
  - the gate, fresh;
  - `gradle deepTest (affected since …)`, for the modules that `achates affected --list modules` prints;
  - conformance at deep, every operation;
  - the differential at deep, every fixture method;
  - the generator at scale, 9,999 programs from a fresh seed;
  - the near-miss suite;
  - `skipped (AFFECTED)` for the review sets' `--deep` and for `mutation analysis`; `real-world corpora` (M7) and `proof regression` (M8) skipped.
- *The exit:* the log's last line, `line exit=<n> at <UTC>`, which is also the container's exit. A red row is a finding for step 2, never a rerun.

### Step 2 (triage): the record and the report

In `docs/runs/C1.md`, two sections.

**"Step 6 — the affected deep run since T2"**, with `NEW wy-home-dual` and the shape line in its header:
- the log, committed;
- the checks as printed, the tree, `AFFECTED_SINCE` and `ACHATES_CACHE`;
- the selection's lines and the table;
- each deep row's counts: methods, rows, mismatches, violations, timeouts, crashes, rows not run;
- the generator's and the near-miss suite's seeds;
- kept against computed, where the run prints them.

A red row, a mismatch or a violation is shrunk, classified (PLAN §9.6), pinned and listed under "Failures under triage" with the role that fixes it. Nothing is fixed or run again here.

**"Step 6 — the report"**, from the records on `main` (step 6 of `plan/C1.md`; decision "C1-host", item 5):
1. mismatches and violations by component: step 2's run, this run, and C1's findings as each "What C1's report says of it" and "For C1's report" of `plan/C1.md` records them;
2. what the heap monitor caught that the differential run missed (open question 4), from the final reports' catches and the two deep runs;
3. the kill rates per tier and component, as `C1-mutate-quick-final` and `C1-mutate-deep-final` have them;
4. the quick-set size needed for 90 % (open question 5), from the final quick report's catches by suite: which catches needed the gate's generated set, with its count and seed. No run at another size;
5. kind (c)'s rows apart, as C1-S5-r's and C1-S4-r's records list them: (c2) 4 at each tier, (c1) 1 at deep, with its class and owner;
6. F2's pairs, the `manifest` catches, N6's catches, and the F3 line under "the tool failed under the plant";
7. the entries that stay open, each with the gate's check that its catalog entry names (decision "C1-S5, second pass", item 1 (b));
8. M5's kill-rate record against the final one, by entry;
9. the open gaps with their owners: `plan/C1.md`, "Hand-off", items 1 to 10, the (c2) rows, the join's limit (C1-S4-r's record, section 4), `verified/`'s record (decision "C1-close", item 1), and this run's findings;
10. every entry and table with its machine in the header. Across machines, verdicts and counts only.

**`verified/`:** under the person's answer (2), if it has come by this session, the record as decision "C1-close", item 2 says. Otherwise nothing is written there.

**Not run:** `mutate`, any tier or entry again, anything written to `/cache/achates`.

Then `STATUS.md`, "Failures under triage", by kind. Last, this task's line goes under "Done this milestone", beginning with `C1-S6`, with the deep run's result. Commit.

### Step 3 (operator)

`ops/finish C1-S6`, after step 2's commit, with nothing beside its merge gate. Step 7 reads this record on `main`. OLD stays untouched until this merge (decision "C1-host", item 9).

## C1-S7 · architect — step 7: the M12 decision by PLAN §13, and the hand-off

**Depends on:** `ops/finish C1-S6`. It does not wait for the person's answer; C1's close does (decision "C1-close", item 3).

**What:**
- **The rule** (PLAN §13): every real bug found since M1, and every surviving or uncaught planted bug, classified by component. Counted by `docs/notes/m5-s3-m12.md`'s rule (section 1):
  - its data to M5 (sections 2 to 6, with its borderline items read);
  - C1's findings, as `plan/C1.md` counts each ("Step 7 counts it as …");
  - C1-N1, C1-N7 and C1-N8;
  - C1-S6's record;
  - the final reports' non-catches by component: no survivor; 11 not applicable; at deep 6 harness errors (F3, four (c2), one (c1)). The open ones count against their side, as the note says.
- **The two conditions:** structural bugs (lifter, structurer, checker, emitter) at least as many as Lean-definition bugs; any structural bug that escaped the gate and was caught only by the deep run or a real library. The decision, whether M12 moves to directly after M8, goes in `docs/decisions.md` and `STATUS.md` either way.
  - If it moves: the plan files it touches, by RUNBOOK §6 ("A milestone's scope"), and a plan-change note for `PLAN.md`, the person's file. Check every branch for `docs/notes/plan-change-<n>.md` before picking its number.
  - M6-S1 applies it to M6's plan by "C1's outcomes", item 1.
- **The hand-off** (`plan/C1.md`, "Hand-off"): items 1 to 10, and what "Not on the list yet" and C1-S6's record add, written into `STATUS.md` with their owners, for M6-S1's `M6-G<k>` ids.
- **The exit criteria,** read one by one. C1's close follows decision "C1-close", item 3:
  - if the person has answered, the session records the answer and states the close;
  - if not, the Done line says that C1's close waits on it.
- **Not here:** the token's switch, which is M6-S1's, with its own gate on lane T; any run but the hook's `make t0`.

**Acceptance:** the decision in `docs/decisions.md`; `STATUS.md` (the M12 decision, the hand-off's list, the close or its wait); the hook's `make t0`. Last, the line under "Done this milestone", beginning with `C1-S7`.

Then `ops/finish C1-S7`, texts only, with nothing beside its merge gate.

**Done** (architect, 2026-10-18, on `85f42f99`; decision "C1-S7").
- *The decision:* M12 moves to directly after M8, by PLAN §13's first condition. The count is in `docs/notes/c1-s7-m12.md`. The plan files and plan-change-6 follow.
- *The exit criteria* are read in `plan/C1.md`, "Amended at C1-S7".
- *C1's close:* the person's answer (1) came with the line, so C1 closes at `ops/finish C1-S7`.
- *The hand-off's list* is `STATUS.md`, "C1 hand-off".
- *Runs:* only the hook's `make t0`.

## C1-S5's order, after its second pass: the commands

*Brought up to date at C1-S7 (2026-10-18; decision "C1-S7", item 7).* Ran since C1-close, kept as records:
- `ops/finish C1-close` (`5c53279a`);
- step 6's line and its triage, C1-S6 (`652f8a51`), then `ops/finish C1-S6` (`85f42f99`);
- C1-S7's session (this record).

The order's last line is `ops/finish C1-S7`. C1 closes at that merge, since C1-S7 recorded the person's answer (1). The lines for a later answer (C1-verified, C1-decide) are not needed. Then M6-S1, the switch.

*Brought up to date at C1-close (2026-10-18; decision "C1-close", items 3 to 7).* Ran since C1-S5-f2, kept as records: `ops/finish C1-defer` (`da161951`); C1-S5-r's step 3 and `ops/finish C1-S5-r` (`f7b22c06`); C1-S4's triage step 2, its reviewer's round and `ops/finish C1-S4` (`28c8803a`); `ops/finish C1-S5-f2` (`09824ff0`); C1-S4-r's steps 1 to 3 and `ops/finish C1-S4-r` (`4e1ec3b7`).
- *The order gains its last lines:* `ops/finish C1-close`, texts only; step 6's affected deep run (C1-S6, step 1); triage's record and report (C1-S6, step 2), then `ops/finish C1-S6`; step 7 (C1-S7), then `ops/finish C1-S7`.
- *The person's answer* on `verified/`'s record (decision "C1-close", item 2) holds no line of steps 6 and 7. It is given in the line of the first session after it, or gets lines of its own: triage's `C1-verified` under (2), and the architect's `C1-decide` after C1-S7. C1 closes at the merge of the session that records it.
- *`/cache/achates`* stays as it is until step 6's deep line ends. After that, no line of C1 reads it, and it may change (item 7).

*Brought up to date at C1-S5-f2 (2026-10-18; decision "C1-S5-f2", item 5).* Ran since C1-defer, kept as records: `ops/finish C1-defer` (`da161951`); C1-S5-r's step 3 and `ops/finish C1-S5-r` (`f7b22c06`). Running: C1-S4's triage step 2, its gate on the shape.
- The order gains one line: `ops/finish C1-S5-f2`, texts only, its merge gate on the shape with nothing beside it. It goes after `ops/finish C1-S4` and before C1-S4-r's step 1, so that C1-S4-r's step 3 reads this record on `main`. The code-root diff of C1-S4-r's step 1 sees texts only.
- C1-S4-r's step 3 and its line gain the (c1) row, listed apart with its class and owner. No other line changes, and C1-S5-f2 has no line of its own to run.

*Brought up to date at C1-defer (2026-10-18; decision "C1-S4-f1 deferred to M6, the person's answer, 2026-10-17", item 5).* The person deferred C1-S4-f1 to M6. Its lines below are records of C1's plan, marked so, and are not run in C1; M6 starts from its branch's own lines.
- *Ran since C1-S5-f1's second pass, kept as records:* C1-S5-f1's builder (to `e99248ba`), its reviewer (`86c741b7`, approved) and `ops/finish C1-S5-f1` (`c5db33c4`); C1-S4-f1's builder continuation (to `ba9871c9`, stopped in acceptance (b)) and its architect's resolution (`ba45c465`, on its branch); triage's C1-psirace and `ops/finish C1-psirace` (`497e4f3b`); C1-S5-r's step 1 (`611ddf3e`).
- *Running:* C1-S5-r's lines (started 2026-10-17 22:51 -0700).
- *The order from here:*
  1. `ops/finish C1-defer`, once the lines end;
  2. C1-S5-r's step 3, with its Done line, then `ops/finish C1-S5-r` (added: the order lacked it);
  3. C1-S4: triage's step 2, which first merges `main` into its branch, the reviewer's round on the goldens, and `ops/finish C1-S4`;
  4. C1-S4-r: steps 1 to 3, with its Done line, and `ops/finish C1-S4-r` (added);
  5. steps 6 and 7.
- *C1-S4-r without C1-S4-f1:* none of its lines changes. Its catalog-id list keeps its rule and its program; only the content moves (decision, item 6).

*Brought up to date at C1-S5-f1's architect pass (2026-10-18; decision "C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)", item 7).* Ran since the third pass, kept as records: the reviewer's round 2 (`4f92cd2b`, item 9's form approved); `ops/finish C1-S5` (`defaa593`); C1-S5-f1's builder start (to `592afbf5`, stopped in acceptance (b)); C1-S4-f1's builder start (claim `152c4ed5`; stopped at its hook's `make t0` on C1-psirace's flake, its work uncommitted); triage's C1-psirace (`efa04b03`, on its branch). C1-S4's test writer's third session committed `cec6740b` (five listings; no gate, by its brief). *Brought up to date at C1-S5's third pass (2026-10-18; decision "C1-S5, step 0's round 1", item 7).* Ran: the reviewer's step 0, round 1 (`3d0a7e89`), by its first line below, kept as a record; C1-S4's test-writer line, kept as a record, whose session is on its branch now (cores 8 and 10, item 1 (b)'s six assembler listings, no gate yet). Nothing is sent to that session now.

```
#  ran (round 1, 3d0a7e89: item 9 rejected on F1; check 5's form approved, O1 to O4), kept as a record:
#  ops/agent -d reviewer C1-S5 continue "C1-S5, step 0 (plan/C1-tasks.md, C1-S5 'Step 0'; decision 'C1-S5, second pass', items 1 (a) and 2; rule 1): one round on each design, before either builder: the manifest as an oracle (C1-S5-f1, item 9: a plant's manifest that differs on a byte-equal document and is the text's; a dump that differs by other than the plant; a golden that review/M3-T3c --deep has not derived on the run's tree; a row other than survived moved) and check 5 at a JDK call (C1-S4-f1's form: a finding with no sharing written, a callback, a throw, the forest condition, an inherited JDK method under a fixture owner, a reject passed with no sharing shown, the cost and the keys). Probes under tests/fixtures/review/<task>/step0/, no run.sh; no gate. Verdicts in docs/reviews/C1-S5-f1.md and docs/reviews/C1-S4-f1.md, first line 'status: step 0 approved (round 1)' or 'status: step 0 rejected (round 1)', never a bare approved; one STATUS.md line beginning C1-S5 (under Done if the manifest's form is approved, else under Tasks in progress). Commit."
#  item 9's round 2 (decision 'C1-S5, step 0's round 1', item 5), on this branch, before ops/finish C1-S5:
#  ran (round 2, 4f92cd2b: item 9's form approved), kept as a record:
#  ops/agent -d reviewer C1-S5 continue "C1-S5, step 0, round 2 (plan/C1-tasks.md, C1-S5 'Step 0, round 2'; decision 'C1-S5, step 0's round 1', items 1, 2 and 5; rule 1): one round on C1-S5-f1's item 9 alone, as round 2 states it (a part is read only when the run's snapshot, root after freezeInputs, holds its IR and manifest goldens and the control's .ir.json and .manifest.json equal them byte for byte; then a java-patch whose suites all pass with changed above 0 is caught, detection manifest, when a read part's .ir.json is byte-equal in both dumps and its .manifest.json is in both and differs). C1-S4-f1's approval is not read again. Build what breaks it: the parts it reads on round 1's dumps (no gen/ chunk; every fixture part with its two goldens; both survivors, each with its first part and count); a part name whose golden path is another part's, a part with one golden, a golden with no part; goldens read from a tree other than the run's snapshot, and whether a java-patch reaches a file read (patchProblems); a part read with its premise unchecked, or compared other than by whole bytes; round 1's held items read again. Probes: round 1's dump.sh and oracle.py extended under tests/fixtures/review/C1-S5-f1/step0/, no run.sh; no gate; one mutate --only entry at quick only if a finding needs it. The verdict: a section 'Step 0, round 2' above round 1's in docs/reviews/C1-S5-f1.md, its first line 'status: step 0 approved (round 2)' or 'status: step 0 rejected (round 2)', never a bare approved; docs/reviews/C1-S4-f1.md not touched; one STATUS.md line beginning C1-S5 (under Done this milestone if approved, else under Tasks in progress). Commit."
#  ran (defaa593), kept as a record:
#  ops/finish C1-S5                                              # once round 2 approves item 9's form; if it rejects it: ops/agent -d architect C1-S5 continue (round 3's form, or the split); a rejection at round 3: the split, and the person (PLAN §11.8)
#  ran (691864d6 to 592afbf5: implementation at b802fedc, acceptance (a) passed, stopped at K (b) on the already-R2 base), kept as a record:
#  ops/agent -d builder C1-S5-f1 start "C1-S5-f1, step 1 (plan/C1-tasks.md; decisions 'C1-S5', 'C1-S5, second pass' and 'C1-S5, step 0's round 1'; table S of decision 'M5-mutdeep-f2, round 6's form', item 4; decision 'M5-F3b-guards'): under --mutation-rows only, diff and evidence write the closing line for a run that stops before any run, each failed part counted by table S's row 'diff, before any run' by one classifier (its code and recorded type, never a message's words: the three refusal codes and an internal-error with a RuntimeException root and a trusted innermost frame are the code's, fail; not-built, internal-failure, any other code and an F4 internal-error are the harness's, error), with one unit record per part; evidence's parts not named selector|; the output without --mutation-rows byte for byte today's; RunCatalog's harness-error detail names the units in error from the run's own unit records (for evidence the first one's judged record); ir-rewrite and lean-rewrite keep a refusal before any run a harness error; item 9, the manifest as an oracle, in round 2's form as its step 0 approved it (a part is read only when the run's snapshot holds its IR and manifest goldens and the control's two files equal them byte for byte, so no gen/ chunk is read; a java-patch whose suites all pass with changed above 0 is caught, detection manifest, when a read part's .ir.json is byte-equal in the control's and the mutant's dumps and its .manifest.json is in both and not byte-equal; the detail names the first such part by name order and the count; no other status moves), with its cases; the sweep of every return of diff, evidence and conformance under --mutation-rows against table S; the cases. Not the seven nests of mutation/nests.txt, EvidenceJudge, any other module or file under mutation/, a trusted path, scripts/, a fixture, golden, catalog entry, patch or review set. Acceptance (a) to (d) in order in docs/notes/c1-s5-f1.md: self-test and module tests; K (a) to (c) with the keep code against main's install at the merge base (a difference stops for the architect; no K (d)); the one mutate line on real plants at quick (eleven entries), --jobs 2, on the shape, each entry read by type and none made to pass; make gate once on the shape, nothing beside it. The Done line; docs/reviews/C1-S5-f1.md status: requested above its step 0 sections. Commit."
#  running on its branch (cores 8 and 10): C1-S4's test writer, item 1 (b)'s six assembler listings, no gate yet. Its line ran as written, kept as a record; nothing is sent to it now:
#  ops/agent -d test-writer C1-S4 continue "C1-S4, step 1 continued (plan/C1-tasks.md, C1-S4; decision 'C1-S5, second pass', items 1 (b) and 2): the five constructs of docs/notes/m5-s3-handoff.md section 6 (b) other than the direct arraycopy (that one is written on C1-S4-f1's branch), and item 1 (b)'s six constructs in assembler listings where the format holds them (else the catalog entry says why); each fixture linted, built, evidence over it, bin/achates mutate --only <id> --tier quick read by type; caught_by only of the entries the fixtures are for; make gate once; a STATUS.md line beginning C1-S4 with the entries and verdicts. Commit."
#  beside C1-S5-f1, once ops/finish C1-S5 has merged C1-S4-f1's approved form (round 1, with O1 to O4):
#  ran (claim 152c4ed5, cores 8 and 10; its hook's make t0 reached its limit, then failed on C1-psirace's flake; implementation and records uncommitted in wt/C1-S4-f1), kept as a record:
#  ops/agent -d builder C1-S4-f1 start "C1-S4-f1, step 1 (plan/C1-tasks.md, C1-S4-f1; decision 'C1-S5, second pass', item 2; decision 'C1-S5, step 0's round 1', item 3; decision 'M5-S2', item 5): check (5) opened as at a fixture call at every invokestatic, invokevirtual and invokeinterface of a judged activation whose named owner the JVM reports defined by the boot or the platform loader, as its step 0 approved it (round 1), owners resolved through the weave's hierarchy loader without initializing them; docs/fixture-format.md 6.2's monitor paragraph (the credit stays the activation's; the JDK calls named among the places check (5) opens) and docs/notes/evidence.md; the module tests, with step 0's O3 (a JDK call that throws into a handler of the method and one whose throw leaves it; an array owner such as int[].clone(); an owner the hierarchy loader cannot resolve refuses the weave with its reason, never a choice either way); acceptance (a) to (d) in docs/notes/c1-s4-f1.md, (b) and (c) with step 0's O4 (no result file's bytes moved, the count of check (5) findings at JDK calls, every witness run computed once again, the differential's results measured unmoved, the install's digests and keep listings that move), (b) and (d) with nothing heavy beside them and not beside C1-S5-f1's acceptance line or gate or C1-S5-r's lines. A STATUS.md line beginning C1-S4-f1 under Tasks in progress (the test writer's step follows). Commit."
#  ran (152c4ed5 to ba9871c9: its work committed, then a stop in acceptance (b); its architect answered on its branch at ba45c465, whose note holds its next lines), kept as a record:
#  ACHATES_DOCKER_ARGS="--memory=7g --cpus=4 --cpuset-cpus=0,2,4,6" ops/agent -d builder C1-S4-f1 continue "C1-S4-f1, step 1 continued (git show C1-S5-f1:plan/C1-tasks.md, C1-S4-f1, 'Step 1, continued', and C1-S5-f1, 'The descriptor-race flake, until item 11 is on a branch'; decision 'C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)', items 5 and 7, in git show C1-S5-f1:docs/decisions.md; your branch's own plan is main's at defaa593): on the shape, the only session there, nothing heavy beside it; first check nproc 4, cpu.max 400000 100000, cpuset.cpus.effective 0,2,4,6, else stop. First commit the worktree's work as it stands (read git status, git diff and your note first; nothing discarded or rewritten) through the hook's make t0, run when the 1-minute load in /proc/loadavg is low. The flake's rule, for that t0, every later t0 and your gate: a run that fails only on MutationNativeTraceTest.psi1AndPsi2ClosedOrReusedDescriptorsKeepTheCallsOwnRow with 'STOP: trace probe: java.io.IOException: race open got M, expected N' and M = N + 1, every other step and test ok or only over its budget: a sub-bullet under your own line in Tasks in progress beginning C1-S4-f1 (C1-psirace's flake; the tier, the parameter, N, the cores, /proc/loadavg), the log in your note's data directory, then that tier once more as it was run; a second such failure, or a failure of any other form, is a stop (record it under Tasks in progress, leave uncommitted work in the worktree); never --no-verify, never an edit of that test or of mutation/NativeTraceProbe.java. Then the rest of step 1 (plan/C1-tasks.md, C1-S4-f1, step 1, with step 0's O1, O3 and O4): the module tests; acceptance (a) to (d) in docs/notes/c1-s4-f1.md, (b) and (d) now, with nothing beside them; a STATUS.md line beginning C1-S4-f1 under Tasks in progress (step 1 done; the test writer's step follows). Commit."
#  ran (3473c6ae to 789b828c: items 11 and 10 committed, (a) passed on 552fbd9d, stopped in (b) at References' trace), kept as a record:
#  ACHATES_DOCKER_ARGS="--memory=12g --cpus=4 --cpuset-cpus=0,2,4,6" ops/agent -d builder C1-S5-f1 continue "C1-S5-f1, step 1 continued (plan/C1-tasks.md, C1-S5-f1, items 10 and 11, 'Step 1, continued' and 'The descriptor-race flake, until item 11 is on a branch'; decision 'C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)'; triage's record in git show efa04b03:docs/runs/C1.md): on the shape, nothing heavy beside it; first check nproc 4, cpu.max 400000 100000, cpuset.cpus.effective 0,2,4,6, else stop. Item 11 first, in NativeTraceProbe's descriptorRace and heldDescriptor and their print lines alone: no case predicts a number; each observer finds the descriptor that holds the marker or the FIFO by its link, from names prepared before the window (as killedOpen does), and acts on it; the opener checks that its open returned that descriptor (else a stop naming both); each open's number printed after it; MutationNativeTraceTest checks each row's result against its own open's number (row i against open i); every other check of Ξ1 item 2 and of the held rows kept, 200 opens, the count printed with no assertion; no retry, timer, skipped iteration or changed count; the observer opens no descriptor and makes no traced call in the window, and does not act only after the open returned; a kept case per form in which the number moves by construction (a descriptor the opener opens after its close and before its open, kept to the run's end; where, at the least cost, is yours to name); plants in private copies, each once, recorded (the taker on today's probe: the free form's exact race open got N+1, expected N, and the held form's outcome; a lower descriptor closed in the window; the observer acting on the located number plus one, red). Then item 10: ChangedPaths.check picks its rule from the base's bytes (R0 exactly once: today's rule, unchanged; no R0 and R2 exactly once: B's build file byte-equal to the base's, else frontend/cli/build.gradle.kts: not the declared change, red, and today's unlisted-difference stop; any other base: a stop naming both anchors, to the architect), its cases in MutationChangedPathsTest, every existing case unchanged; no flag, argument or second statement of R0, R2 or the path rule. Each item through the hook's make t0 (the flake's rule until item 11's commit). Then acceptance on the final implementation commit, in order, in docs/notes/c1-s5-f1.md: (a) the self-test and the CLI module tests; (b) run-k.sh once, K (a), K (b), K (c), A main's install at the merge base with jar digests equal to b-install-digests' A lines (else stop), the changed-path listing read against the amended paths, a difference stops for the architect, no K (d); (c) the plan's eleven-entry line, --jobs 2, each entry read by type, none made to pass; (d) make gate once. Then the Done line, and docs/reviews/C1-S5-f1.md status: requested above its step 0 sections, with the range main...C1-S5-f1 and the four decisions. Commit."
#  ran (9a517c37 to e99248ba: (b) by the four checks, zero red; (c) the eleven-entry line, exit 2 with both reports, 7 caught, 4 of kind (c); (d) the gate passed; the review requested), kept as a record:
#  ACHATES_DOCKER_ARGS="--memory=12g --cpus=4 --cpuset-cpus=0,2,4,6" ops/agent -d builder C1-S5-f1 continue "C1-S5-f1, step 1 continued again (plan/C1-tasks.md, C1-S5-f1, 'Step 1, continued again' and 'The descriptor-race flake, until item 11 is on a branch'; decision 'C1-S5-f1, acceptance (b)'s four checks, and the flake a stop'): on the shape, nothing heavy beside it; first check nproc 4, cpu.max 400000 100000, cpuset.cpus.effective 0,2,4,6, else stop. (a) stands on 552fbd9d. (b): in docs/notes/c1-s5-f1-data/KChecks.java remove the two References lines (50 to 57) and nothing else, and in run-k.sh only its record directory (a new one; continuation/b-* unchanged); then run-k.sh once, whole: A's digests against b-install-digests' A lines (else stop), then K (a) KeyCode, K (b) ChangedPaths, K (c) ShapeCode and KeepCode, each exit 0 with a zero-red trace under its own RunCatalog.traceAllowed row; a difference or a stop goes to the architect; no K (d); the changed-path listing read against the amended paths. (c) after make t0, the plan's eleven-entry line, --jobs 2, each entry read by type, none made to pass: exit 2 with the report and its JSON written is its result (kind (c)'s harness errors), a missing file a stop. (d) make gate once. A line longer than one tool call: started once, detached, its output and exit to files in the data directory, waited for in the foreground without ending your turn; never split or run again. The person's instruction of 2026-10-17 evening: any failure outside the task in a make t0 or the gate, and any failure of MutationNativeTraceTest, stops the session as CLAUDE.md says (the record under your line in Tasks in progress, uncommitted work left in the worktree, never --no-verify, the tier not run again); CLAUDE.md's budget-only and busy-host readings stand. A failure of the task's own other code: fix it within the task's paths, commit through the hook, acceptance again from (a). No input, row, rule or comparison changed to pass. Then the Done line (a line beginning C1-S5-f1 under Done this milestone, with the results) and docs/reviews/C1-S5-f1.md status: requested above its step 0 sections, with the range main...C1-S5-f1, the PLAN.md and docs sections it implements, and the decisions 'C1-S5', 'C1-S5, second pass', 'C1-S5, step 0's round 1', 'C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)' and 'C1-S5-f1, acceptance (b)'s four checks, and the flake a stop'. Commit."
#  ran (86c741b7: approved at e99248ba, no finding; O1 to step 7's hand-off, plan/C1.md 'Hand-off'), kept as a record:
#  ops/agent -d reviewer C1-S5-f1 continue "C1-S5-f1, step 2 (plan/C1-tasks.md; decisions 'C1-S5', 'C1-S5, second pass', 'C1-S5, step 0's round 1', 'C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)' and 'C1-S5-f1, acceptance (b)'s four checks, and the flake a stop'): one round on main...C1-S5-f1: a harness part counted as the code's, a mixed run that closes fail, an F3 part caught, a part line from an IOException, a rewrite's refusal before any run caught, any output changed without --mutation-rows or on a path that did not end in a harness error at a300a798, or any status moved but a survived one (the join's condition, read on the diff), a detail naming an unrecorded unit; item 9: a row other than survived moved, documents read as equal that differ, a manifest in one dump only counted, a detail naming a part not in both dumps, a part read without its two goldens or with the control's files unequal to them, goldens read from a tree other than the run's snapshot; item 10: the R0 rule's code or outcomes changed, an R2 base accepting a B that differs from A in any byte, a base in neither state that does not stop, a flag, argument or second statement of the rule; item 11 (M5-mutdeep-f2's tracer probes, Ξ1's rows): a case of the four that still predicts a number (the forced taker, on today's probe and on the fix), a check of Ξ1 item 2 or of the held rows dropped or weakened (a row's result matched against a printed set, not its own open's number), the observer opening a descriptor or making a traced call in the window, a retry, a skipped iteration, a timer or a changed count, a free case that can no longer race, any other mode of the probe changed; tests/fixtures/review/C1-S5-f1/ alone, the module tests, the self-test, plants for items 10 and 11 in private copies; no gate unless a finding needs one. The verdict in docs/reviews/C1-S5-f1.md and STATUS.md. Commit."
#  ran (c5db33c4), kept as a record:
#  ops/finish C1-S5-f1                                           # its merge gate on the shape, nothing beside it
#  ran (5de18331 and a18e74cb; merged at 497e4f3b), kept as records:
#  ops/agent triage C1-psirace "C1-psirace (git show main:plan/C1-tasks.md, C1-S5-f1, item 11; decision 'C1-S5-f1, K (b) at a base that already holds R2, and the descriptor race (C1-psirace)', items 2 to 5 and 7): close your entry under Failures under triage as fixed by C1-S5-f1's item 11 (its merge commit named), with the hits recorded since (the sub-bullets of C1-S4-f1's and C1-S5-f1's lines, and the operator's); your entry's clause on the 'at least one unknown' assertion marked stale (Ξ1, item 2, removed it in M5-mutdeep-f2). No test, probe or gate run. Commit."
#  ops/finish C1-psirace                                         # texts only; its merge gate on the shape, nothing beside it
#  ran (611ddf3e: the pre-run record, no stop), kept as a record:
#  ops/agent triage C1-S5-r "C1-S5-r, step 1 (plan/C1-tasks.md; decisions 'C1-S5' and 'C1-S5, second pass'; plan/C1.md, 'Amended at C1-S5' and its second pass): correct docs/runs/C1.md's step 3 heading to 2026-10-17; the pre-run record (main's head, the merges since a300a798 with the code-root diff, no IR or manifest golden changed since 1323f209, the check lines, the load, the deep line's growth). No mutate, preflight, gate or deep run; nothing written to /cache/achates. Commit."
#  running now (started 2026-10-17 22:51 -0700, in wt/C1-S5-r on 611ddf3e; the checks ok and the preflight's exit 0 at 22:54 -0700): the operator's C1-S5-r lines of step 2 (21 entries at quick, 22 at deep), detached, as C1-S3's were run, each to its log under /cache/c1-logs/, exits and load samples beside them
#  ran after C1-S5-r's lines ended, every gate, merge gate and acceptance line one at a time on the shape, none beside a line or a merge gate; kept as records (marked at C1-close):
#  ran (da161951):
#  ops/finish C1-defer                                           # plans and records only; its merge gate on the shape, nothing beside it
#  ran (f7505118; merged at f7b22c06):
#  ops/agent triage C1-S5-r "C1-S5-r, step 3 (plan/C1-tasks.md; decision 'C1-S5', items 2 to 5, its second pass, and decision 'C1-S5, the person's answer (A), 2026-10-17'): copy the reports, logs, exits and load into docs/runs/; docs/runs/C1.md 'Step 5 — the rerun of step 3's harness errors, and the joined report': the invocations, each rerun entry by kind, kind (c)'s units classified by table S ((c2) rows stay harness errors, listed apart with their units and the methods against their header; a (c1) defect of the harness to the architect for C1-S5-f2), the joined reports computed by a program from the four JSON reports by item 4 with its checks, the joined kill rates, item 5's stand-in, the load, N6's listing, F2's pairs and the manifest catches; STATUS.md by kind; verified/ waits for C1-S4-r; last, your line moved to Done this milestone, beginning C1-S5-r, with the joined numbers (ops/finish reads the task as part way until then; decision 'C1-S4-f1 deferred to M6, the person's answer, 2026-10-17', item 5, on main). No entry run again. Commit."
#  ops/finish C1-S5-r                                            # records only; its merge gate on the shape, nothing beside it; before C1-S4-r's branch is made (its python3 line reads the joined quick report on main)
#  after ops/finish C1-S5-r:
#  ran (01124bfd to 1daa2650; the reviewer's round, approved, d21fb360; merged at 28c8803a):
#  ops/agent triage C1-S4 "C1-S4, step 2 (plan/C1-tasks.md, C1-S4; the person's instruction of 2026-10-17 evening for every make t0 and make gate (git show main:plan/C1-tasks.md, C1-S5-f1, 'The descriptor-race flake, until item 11 is on a branch'): a failure outside the task, the descriptor-race flake included, stops the session as CLAUDE.md says, the record under your line in Tasks in progress, uncommitted work left in the worktree, never --no-verify, the tier not run again): first merge main into your branch (git merge main: a merge commit and nothing else; it brings C1-S5-f1's item 11 and the records since, and main touches none of your paths, measured clean on 2026-10-18; the union merge keeps C1-S3's Done line in STATUS.md twice, its old 2026-10-18 form beside main's 2026-10-17 one, so remove the old form in an ordinary commit through the hook and edit nothing else), so that your gate runs on the tree the merge gate will judge; then the goldens and evidence results of the new files against their headers (a disagreement is a finding); make gate once on the shape; docs/reviews/C1-S4.md status: requested. Commit."
#  ops/finish C1-S4                                              # the reviewer's round on the goldens, then its merge gate
#  ran (09824ff0):
#  ops/finish C1-S5-f2                                           # texts only (decision 'C1-S5-f2'); its merge gate on the shape, nothing beside it; before C1-S4-r's branch is made (its step 3 reads this record on main)
#  deferred to M6 (decision 'C1-S4-f1 deferred to M6, the person's answer, 2026-10-17'): C1-S4-f1's lines below are records of C1's plan, not run in C1. M6 starts from the resolution's lines on its branch (git show C1-S4-f1:docs/notes/c1-s4-f1.md, 'Architect's resolution, 2026-10-18'), after that branch merges main:
#  (was) as soon as C1-S4-f1's step 1 is done (the test writer's cores; its mutate line not beside a line on the shape):
#  ops/agent -d test-writer C1-S4-f1 continue "C1-S4-f1, step 2 (plan/C1-tasks.md, C1-S4-f1; the person's instruction of 2026-10-17 evening for every make t0 and make gate (git show C1-S5-f1:plan/C1-tasks.md, or main's once C1-S5-f1 has merged, C1-S5-f1, 'The descriptor-race flake, until item 11 is on a branch'): a failure outside the task, the descriptor-race flake included, stops the session as CLAUDE.md says, the record under your line in Tasks in progress, uncommitted work left in the worktree, never --no-verify, the tier not run again): the fixture of a direct System.arraycopy of two paths of one parameter that may overlap without being equal, from the docs and the JVMS with the fixture checklist: its method holds no copy of docs/ownership.md 5.2's equal-path row, and its witness makes the two paths one object through the indices from inputs that are a forest at the method's entry (6.2's forest condition), not through constant distinct slots or rows made one object before the call; evidence over it; bin/achates mutate --only own-jdk-arraycopy-unequal-paths-accepted --tier quick read by type; its caught_by. Commit."
#  ops/agent triage C1-S4-f1 "C1-S4-f1, step 3 (plan/C1-tasks.md, C1-S4-f1; the person's instruction of 2026-10-17 evening for every make t0 and make gate (git show C1-S5-f1:plan/C1-tasks.md, or main's once C1-S5-f1 has merged, C1-S5-f1, 'The descriptor-race flake, until item 11 is on a branch'): a failure outside the task, the descriptor-race flake included, stops the session as CLAUDE.md says, the record under your line in Tasks in progress, uncommitted work left in the worktree, never --no-verify, the tier not run again): its goldens and evidence result against its header; make gate once on the shape; the Done line; docs/reviews/C1-S4-f1.md status: requested. Commit."
#  ops/finish C1-S4-f1                                           # its reviewer's round (step 4), then its merge gate
#  ran (9e1edf65; the operator's lines on it, 09:29 to 12:29 UTC on 2026-10-18; 828883f0; merged at 4e1ec3b7):
#  ops/agent triage C1-S4-r "C1-S4-r, step 1 (plan/C1-tasks.md, C1-S4-r; decision 'C1-S5, second pass', item 2; decision 'C1-S4-f1 deferred to M6, the person's answer, 2026-10-17', item 6): the pre-run record (main's head, the merges since C1-S5-r's tree with the code-root diff (only C1-S4's paths, and texts; a frontend/evidence path is a stop, since C1-S4-f1 is deferred to M6 and does not merge in C1), docs/runs/C1-s4r-catalog-ids.txt by a program, review/M3-T3c --deep once on the shape, the check lines, the load, the lines' growth from C1-S4's paths, with no key move of C1-S4-f1's). No mutate or preflight; nothing written to /cache/achates but review/M3-T3c's own reads. Commit."
#  the operator: C1-S4-r's lines of step 2, detached in wt/C1-S4-r, as C1-S5-r's
#  ops/agent triage C1-S4-r "C1-S4-r, step 3 (plan/C1-tasks.md, C1-S4-r): copy the reports, logs, exits and load into docs/runs/; docs/runs/C1.md 'Step 5 — the second rerun, after step 4': the whole quick report as the gate's tier, every quick row that moved with its cause, the deep list, the final joined deep report by decision 'C1-S5', item 4's rule with its checks and its limit named, kind (c)'s units with the (c2) rows apart (the person's answer (A)) and the (c1) row apart with its class and owner (decision 'C1-S5-f2', item 2), the manifest catches, F2's pairs, N6's listing, the load; verified/ by its condition; STATUS.md by kind; last, your line moved to Done this milestone, beginning C1-S4-r, with the final numbers. No entry run again. Commit."
#  ops/finish C1-S4-r                                            # records only; its merge gate on the shape, nothing beside it
#  (was; replaced at C1-close by the lines below) then step 6 (triage, C1-S6 in RUNBOOK.md, Day 58) on C1-S4-r's record, and step 7 (architect, C1-S7: the M12 decision by PLAN §13, and the hand-off, plan/C1.md 'Hand-off'); their lines are written on C1-S4-r's record
#  steps 6 and 7 (decision 'C1-close', items 3 to 7; C1-S6 and C1-S7 above), one at a time; every merge gate on the shape with nothing beside it:
#  ran (ops/finish C1-close at 5c53279a; C1-S6's line and its triage at 652f8a51, ops/finish C1-S6 at 85f42f99; C1-S7's session, this record), kept as records (marked at C1-S7):
#  ops/finish C1-close                                           # texts only; before wt/C1-S6 is made (its line and its triage read this record on main)
#  ACHATES_DOCKER_ARGS="--memory=12g --cpus=4 --cpuset-cpus=0,2,4,6" ops/sh -t C1-S6 -d C1-S6 bash -c 'set -o pipefail; { printenv ACHATES_CACHE && echo "nproc $(nproc)" && cat /sys/fs/cgroup/cpuset.cpus.effective /sys/fs/cgroup/cpu.max /sys/fs/cgroup/memory.max /proc/loadavg && [ "$(cat /sys/fs/cgroup/cpuset.cpus.effective)" = 0,2,4,6 ] && [ "$(cat /sys/fs/cgroup/memory.max)" = 12884901888 ] && git rev-parse HEAD && m="$(awk -F\" "/^path = /{p=\$2} /^tree = /{print p, \$2}" verified/trusted.toml | while read -r p t; do [ "$(git rev-parse "HEAD:$p")" = "$t" ] || echo "moved: $p"; done)" && echo "${m:-no trusted tree moved}" && [ -z "$m" ] && [ -z "${JAVA_OPTS:-}${JAVA_TOOL_OPTIONS:-}${JDK_JAVA_OPTIONS:-}${_JAVA_OPTIONS:-}" ] && echo "checks ok" && AFFECTED_SINCE=1323f209d74b354ebc58c3ff410880041194bcde make deep AFFECTED=1; rc=$?; echo "line exit=$rc at $(date -u +%FT%TZ)"; exit $rc; } 2>&1 | tee docs/runs/C1-deep-affected.log'   # step 6's affected deep since T2: lane T, 12 GB, nothing beside it on T or its siblings; 6 to 10 h expected, no limit; ops/logs C1-S6; /cache/achates unchanged until it ends, and then it may change (decision 'C1-close', item 7)
#  ops/agent triage C1-S6 "C1-S6, steps 5 and 6 (plan/C1-tasks.md, C1-S6, step 2; plan/C1.md, steps 5 and 6, 'Exit criteria', 'Hand-off' and 'Amended at C1-close'; decision 'C1-close', items 1, 2, 4 and 5; decision 'C1-host', item 5): docs/runs/C1-deep-affected.log re-verified what changed since step 2's tree T2 (1323f209); commit it. In docs/runs/C1.md, 'Step 6 — the affected deep run since T2', its header NEW wy-home-dual with the shape line: the checks as printed, the tree, AFFECTED_SINCE, ACHATES_CACHE, the selection's lines, the table, each deep row's counts (methods, rows, mismatches, violations, timeouts, crashes, rows not run), the generator's and the near-miss suite's seeds, kept against computed where the run prints them; a red row, mismatch or violation shrunk, classified (PLAN §9.6), pinned and listed under Failures under triage with the role that fixes it, nothing fixed or run again here. Then 'Step 6 — the report', from the records on main: mismatches and violations by component (step 2's run, this run, and C1's findings as each 'What C1's report says of it' and 'For C1's report' of plan/C1.md records them); what the heap monitor caught that the differential run missed (open question 4); the kill rates per tier and component as the final reports have them; the quick-set size needed for 90 percent (open question 5), from the final quick report's catches by suite, no run at another size; kind (c)'s rows apart as C1-S5-r's and C1-S4-r's records list them ((c2) 4 at each tier, (c1) 1 at deep with its class and owner); F2's pairs, the manifest catches, N6's catches and the F3 line under 'the tool failed under the plant'; the entries that stay open, each with the gate's check its catalog entry names; M5's kill-rate record against the final one, by entry; the open gaps with their owners (plan/C1.md 'Hand-off', items 1 to 10, the (c2) rows, the join's limit, verified/'s record, this run's findings); every entry and table with its machine in the header, across machines verdicts and counts only. verified/: nothing written, unless this line gives the person's answer (2). No mutate, no tier or entry run again, nothing written to /cache/achates. STATUS.md by kind; last, your line moved to Done this milestone, beginning C1-S6, with the deep run's result. Commit."
#  ops/finish C1-S6                                              # records only; its merge gate on the shape, nothing beside it; OLD stays untouched until this merge (decision 'C1-host', item 9)
#  ops/agent architect C1-S7 "C1-S7, step 7 (plan/C1-tasks.md, C1-S7; plan/C1.md, step 7, 'Exit criteria', 'Hand-off' and 'Amended at C1-close'; PLAN §13; decision 'C1-close', items 1 to 3 and 6; plan/M6-tasks.md, 'C1's outcomes' and M6-S1): classify every real bug found since M1 and every surviving or uncaught planted bug by component, by docs/notes/m5-s3-m12.md's rule of counting (section 1): its data to M5 (sections 2 to 6, its borderline items read), C1's findings as plan/C1.md counts each ('Step 7 counts it as'), C1-N1, C1-N7 and C1-N8, C1-S6's record, and the final reports' non-catches (no survivor; 11 not applicable; at deep 6 harness errors: F3, four (c2), one (c1)), the open ones counted against their side as the note says; apply PLAN §13's two conditions and record whether M12 moves to directly after M8, in docs/decisions.md and STATUS.md, either way (if it moves: the plan files it touches by RUNBOOK §6, 'A milestone's scope', and a plan-change note for PLAN.md, its number checked on every branch first). The hand-off: plan/C1.md's list, items 1 to 10, and what its 'Not on the list yet' and C1-S6's record add, into STATUS.md with their owners, for M6-S1's M6-G<k> ids. The exit criteria one by one; C1's close by decision 'C1-close', item 3: if this line gives the person's answer, record it and state the close; if not, say in your Done line that C1's close waits on it. No token switch (M6-S1's), no run but the hook's make t0. Last, your line moved to Done this milestone, beginning C1-S7. Commit."
ops/finish C1-S7                                              # texts only; its merge gate on the shape, nothing beside it; C1 closes at this merge when C1-S7 recorded the person's answer
#  not needed (marked at C1-S7): the person's answer, (1), came with C1-S7's line, which records it, and C1 closes at ops/finish C1-S7. The lines for an answer that comes later stay as a record:
#  the person's answer under 'Needs a human' (C1's close and verified/'s record; decision 'C1-close', items 2 and 3), when it comes:
#  - before C1-S6's triage session or C1-S7's session: add to that session's line "The person answered (<n>) on <date, time -0700>: <their words>." Under (2), C1-S6's triage writes verified/'s record (C1-S6, step 2);
#  - (2) after C1-S6's triage session, before the session that states the close:
#  ops/agent triage C1-verified "C1-verified (plan/C1-tasks.md, C1-S6, step 2, 'verified/'; decision 'C1-close', item 2 (2); the person's answer (2) of <date, time -0700>): verified/'s deep-run record: T2 (1323f209, step 2's table), T3 (a300a798, step 3's deep line and report), C1-S5-r's tree (611ddf3e) and C1-S4-r's tree (9e1edf65), each with every trusted tree read at that commit (git rev-parse <commit>:<path>) equal to verified/trusted.toml's, and the six harness errors of the final deep table with their kinds and owners as docs/runs/C1.md lists them; verified/README.md's line on it. No run. Last, your line moved to Done this milestone, beginning C1-verified. Commit."
#  ops/finish C1-verified                                      # records only; its merge gate on the shape, nothing beside it
#  - after C1-S7, whose Done line says the close waits (RUNBOOK §6):
#  ops/agent architect C1-decide "C1-decide (RUNBOOK §6; decision 'C1-close', items 2 and 3): record the person's answer under Needs a human, C1's close and verified/'s record: (<n>), <their words, date, time -0700>, in docs/decisions.md, plan/C1.md ('Exit criteria') and STATUS.md (the entry closed as answered; under (1) the hand-off's item 10 an open gap, owner the architect at C2's planning; under (2) C1-verified's record named); C1 closes at this task's merge. No run but the hook's make t0. Last, your line moved to Done this milestone, beginning C1-decide. Commit."
#  ops/finish C1-decide                                        # texts only; its merge gate on the shape, nothing beside it; C1 closes at this merge
#  then M6-S1 (plan/M6-tasks.md), the switch, after C1's close
```

## C1-S5-f2 · closed (architect, 2026-10-18; decision "C1-S5-f2") — kind (c)'s (c1) unit: a defect of the harness whose fix is M6-P1-f1's parts 7 and 7b, after C1's close

**Decided** (architect, 2026-10-18, on `f7b22c06`; decision "C1-S5-f2"; the reading in `docs/notes/c1-s5-f2.md`). C1-S5-r's one (c1) unit is `own-summary-drop-callee-writes` at deep. Its first unit is `kotlinc/kotlin/spec/JdkNarrowArgs`, `fillCCast([CI)V`, and the run has 6 units in error. It is a defect of the harness.
- **What happened.** Under the plant, the method's summary does not list `a` as written. So every call that changes `a` has a heap-monitor finding (rule 4), and the finding prints a `char` element as it is.
  - `HeapMonitor.after` replaces tab and `\n` in findings, but not `\r`, and `Worker.pump`'s `readLine` also ends a line at `\r`.
  - A deep input row whose first changed element is U+000D gives the reply in two lines, and the next request takes the second (`, and the summary says arg0 is not written`: the comma at column 1).
  - Replies are matched by position, so each of the five later methods of the unit fails too. Six units, the record's count.
  - The rows come from the fixed default seed, so this is not a transient.
  - This member makes harness errors only: no pass, no catch, no stored result.
- **Its class:** decision "M6-P1, round 17" (branch `M6-P1`), a terminator inside a payload and replies matched by position. Its fix by construction is the person's choice (A) of 2026-10-14: numbered, sized replies on a private socket, M6-P1-f1's parts 7 and 7b, approved at round 6 (`70a00cc0`). Under it this member holds by construction. The branch merges in M6's first merge window, after C1's close.
- **So the stub closes here.** No C1 code, no reviewer step, no rerun:
  - one construction for the class (a fix of this member alone is a case fix);
  - any byte of `frontend/jvmrun` moves every JVM-run, differential and evidence key, and C1-S4-r's lines would compute them all again;
  - C1-S4-r's condition holds no code-root merge but C1-S4;
  - the gain is one row at deep, which no C1 line rests on.
- **The row** stays `harness error` at deep, as `docs/runs/C1-mutate-deep-joined.md` has it, and `caught` at quick. C1-S4-r's record and step 6 list it apart as (c1), with its class and owner. Step 7's hand-off carries it (`plan/C1.md`, "Hand-off", item 9), with a plant and a census cell for M6-P1-f1 and the entry's next deep measurement after that merge.
- **Triage's question** (the report names one unit in error per entry): C1-jobs, item (d), below.

*The stub as it stood* (architect, 2026-10-17, at C1-S5; cut to its (c1) branch at the third pass, 2026-10-18, by decision "C1-S5, the person's answer (A), 2026-10-17"). The person answered (A): a (c2) row stays a harness error, and table S stands. The (B) branch is removed.
- *(c1) found:* a unit in error that is a failure of the harness that the plant did not cause, and whose class is a defect of the harness. The architect plans the task from C1-S5-r's record: the defect by its class, its own task's paths, a reviewer's step when it decides what counts, and a rerun of those entries alone that joins by decision "C1-S5", item 4. *(Found: one. The class's task is M6-P1-f1's parts 7 and 7b, after C1's close; decision "C1-S5-f2", item 1.)*
- *None found:* the stub closes with C1-S5-r's record.

Not before C1-S5-r's record. Nothing else waits on it. If it merges after C1-S4, its rerun of kind (c)'s entries joins C1-S4-r's final reports, at both tiers, by the same rule (decision "C1-S5, second pass", item 2). *(No rerun in C1: decision "C1-S5-f2". Its record merges by `ops/finish C1-S5-f2`, after `ops/finish C1-S4`, before C1-S4-r's step 1.)*

## C1-jobs · stub · after C1's close (M6 or later) · builder — `--jobs 2` in code, and the controls' counts printed by the run

**Stub** (architect, 2026-10-17, at C1-S5; decision "C1-S5", items 5 and 6). Not before C1's close: it changes `mutation/` and the gate (decision "M6-plan", B1 and B5). M6-S1 lists it with C1's hand-off.
- (a) `MutateCommand`'s and RunCatalog's default `--jobs` becomes 2. The deep tier's `mutation analysis` line (`scripts/gate.sh`:1299) runs at two jobs. Until then every plan line passes `--jobs 2` itself.
- (b) `mutate` prints, for each control line, the results it read and those it computed, per sub-store, from the hit records the CLI already writes (`mutation-hit`), by the hit rule's own reader. They go in its output and its report.
- (c) `ExpectedResults.compare`'s `STALE … (no active fixture and wired compiler produces it)` is also written for an active fixture whose method failed (kind (c)'s line). The wording says which case it is.
- (d) *(Added 2026-10-18, decision "C1-S5-f2", item 4; C1-S5-r's question.)* The report keeps every unit in error of an entry, not only the first.
  - `RunCatalog.harnessUnits` reads them all from the suite's own `mutation-unit` records, and keeps the count and the first.
  - The JSON report's entry holds each unit in error, by its record and, for `evidence`, its judged record. The text report keeps the count and the first.
  - The form, with a bound and a remainder row as in the diff report's forms, is set when this is planned.
  - It lets a later reading classify each unit by table S without a run. A deep line of `own-summary-drop-callee-writes` before M6-P1-f1's merge would list the five units that `docs/notes/c1-s5-f2.md`, section 4, predicts.

Acceptance set when it is planned. C2's step 2 reads (a), (b) and (d) if they have merged.

## C1-N1 · [trusted] (frontend/lift) · after C1's step 7 · stub: architect, then builder-trusted, then a reviewer step — the lifter follows L30 and L33 on `aload_0; nop; invokespecial java/lang/Object.<init>()V`

**Stub** (architect, 2026-10-12, at C1-S2-f4's fourth pass). The architect plans it after step 7.

**Why.** N1 (decision "C1-S2-f4, round 1", item 5; `docs/notes/c1-s2-f4.md`, sections 11 and 20; `docs/reviews/C1-S2-f4/Probes4.java`, `N1-ctorNopBeforeSuper`).
- In a constructor, `aload_0; nop; invokespecial java/lang/Object.<init>()V` is refused `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V`, and without the `nop` it is lifted.
- By L30 (`aload 0` pushes `load this`), L21's first sentence (a `nop` pops and pushes nothing) and L33 (`Object.<init>()V` with the receiver `this`: no statement), the record is the same either way.
- The lifter recognises the receiver only when `aload 0` is the instruction just before the call (`Constructors.thisReceiver`).
- It is an over-refusal, so sound. No check reaches it, and no compiler on record writes the shape.

**The person's answer** (2026-10-12, about 08:25 to 08:30, -0700; "for 1-4 all with default or recommendation"): the recommendation, option (a). The lifter follows L30 and L33, fixed after C1's step 7. No rule changes; L33's text does not adopt the adjacency.

**When.** After step 7, as any trusted change after step 3: its own affected deep, and a new record (`plan/C1.md`, "Carried from M5-S3", item 2).

**Scope, to be planned:**
- `frontend/lift` only. No rule of `docs/ir-spec.md` changes.
- The goldens that hold the shape: none known.
- Then `Probes4`'s N1, judged by L30 and L33, holds.

**Beside it:**
- C1-N7 (below): N7, the product's L19 (d) on a caller that only the structurer refuses. The person agreed (2026-10-12, about 10:30), so it is a stub of its own, of the same kind and on the same route.
- C1-N8 (below): N8, the product runs section 7's step 2 beside a link row of step 1 (`docs/reviews/C1-S2-f4.md`, round 4, N8). The person agreed on 2026-10-13 (decision "C1-host-note"), so it is a stub of its own, of the same kind and on the same route: the lifter follows section 7.

**Acceptance:** set when it is planned.

## C1-N7 · [trusted] (frontend/lift) · after C1's step 7 · stub: architect, then builder-trusted, then a reviewer step — the lifter follows L19 (d): no (d) for a caller that steps 1 to 3 refuse

**Stub** (architect, 2026-10-12, at C1-S2-f4's fifth pass). The architect plans it after step 7, with C1-N1.

**Why.** N7 (decision "C1-S2-f4, round 3, the person's fourth round", item 8; `docs/notes/c1-s2-f4.md`, section 24; `docs/reviews/C1-S2-f4/Probes6.java`, `N7-narrowArgIrreducible` and its control `N7c-inRangeArgIrreducible`; confirmed by the reviewer's round 4).
- A caller that passes an argument not shown in range to a `Z`, `B`, `S` or `C` parameter, and that only the structurer refuses (`IRREDUCIBLE_CFG`), gets `UNKNOWN_EXTERNAL` for that call beside it.
- L19 says (d) is decided only for a caller that steps 1 to 3 did not refuse, and the structurer's verdict is part of them (section 7, step 3; 7.1). So the text gives `IRREDUCIBLE_CFG` alone.
- It is an extra true reason on a method that is refused either way, so sound, and 7.1 propagates the same. No check reaches it. It needs no `nop`.

**The person's answer** (2026-10-12, about 10:30, -0700; "sounds good as recommended"): option (a). The lifter follows L19 (d), fixed after C1's step 7, by N1's route. No rule changes.

**When.** After step 7, as any trusted change after step 3: its own affected deep, and a new record (`plan/C1.md`, "Carried from M5-S3", item 2).

**Scope, to be planned:**
- `frontend/lift` only. No rule of `docs/ir-spec.md` changes.
- The goldens that hold the shape: none known.
- Then `Probes6`'s N7, judged by L19 (d), holds.

**Beside it:** C1-N1 and C1-N8.

**Acceptance:** set when it is planned.

## C1-N8 · [trusted] (frontend/lift) · after C1's step 7 · stub: architect, then builder-trusted, then a reviewer step — the lifter follows section 7: no step 2 beside a link row of step 1

**Stub** (architect, 2026-10-13, at C1-host-note). The architect plans it after step 7, with C1-N1 and C1-N7.

**Why.** N8 (reviewer, 2026-10-12, `docs/reviews/C1-S2-f4.md`, round 4; decision "C1-S2-f4, round 4, the person's fifth round", item 6).
- A dead `new T` whose Link(T) the link itself refuses, by a `VerifyError` or by L12's work bound, gives step 2's `UNSUPPORTED_INSN:iconst_0` beside step 1's `UNSUPPORTED_INSN:new`.
- Section 7 runs step 2 only when step 1 found nothing, so the text gives the `new` alone. A load failure gives the `new` alone, as the text says. No `nop` is needed.
- It is an extra true reason on a method refused either way, so sound, and 7.1 propagates the same. No check reaches it.

**The person's answer** (2026-10-13, recorded as the person's by not objecting to the operator's stated default; decision "C1-host-note"): option (a). The lifter follows section 7, fixed after C1's step 7 with N1 and N7. No rule changes.

**When.** After step 7, as any trusted change after step 3: its own affected deep, and a new record (`plan/C1.md`, "Carried from M5-S3", item 2).

**Scope, to be planned:**
- `frontend/lift` only. No rule of `docs/ir-spec.md` changes.
- The goldens that hold the shape: none known.
- Then N8's shape, judged by section 7, gives the `new` alone.

**Beside it:** C1-N1 and C1-N7.

**Acceptance:** set when it is planned.
