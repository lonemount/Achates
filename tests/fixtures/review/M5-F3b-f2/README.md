# review/M5-F3b-f2

Reviewer fixtures for M5-F3b-f2: C1's planting preflight `achates mutate --check-planting [--one-per-path]` (P1), lift and structure
failures read by their cause (P2), and `IrRewrites` checking each candidate against the document as rewritten so far (P3).
Request `docs/reviews/M5-F3b-f2.md`; plan `plan/M5-tasks.md`, M5-F3b-f2; `plan/C1.md`, "Carried from M5-S3", item 3; decision
"M5-F3b-guards", items 1 and 5, which P2 amends.

## The property

- **P1.** A broken planting path stops C1 in minutes. `--check-planting` runs each selected entry's own planting path at smoke, with no
  control, memo or report. It exits 2, naming the entry and the cause, when a command errs before any run, a patch is stale or does not
  compile, a build fails, a suite cannot be judged, or a part ends as F3 or F4. A plant that changes nothing is `not applicable` and
  passes. It keeps no verdict, report or scratch. `--one-per-path` takes the first entry, in catalog order, of every (kind, component).
- **P2 (withdrawn, decision "M5-F3b-f2, F1", item 1).** A decided `LiftFailure` or `StructureFailure` is read as `main` reads it: an
  `ir-extract-failed` part, F1, with or without a cause. The product's own reason-coded failures stay F1: "No golden, fixture verdict,
  evidence result or reason code changes". Wrapped `Error`s still end the command.
- **The crash form (round 2; decisions "M5-F3b-f3", item 3, and "M5-F3b-f2, round 2").** The CLI reads `internal()` alone: the crash
  form of `LiftFailure`, `StructureFailure`, `OwnException` and `EmitException` is an `internal-failure` part with the failure's own
  words. The runner reads that kind alone, never its payload. Beside any other line (CF2's decided lines, a mismatch) it is a harness
  error, at the dump, in a control's dump and in every judge of the long run, and it is never kept. The preflight fails on it: exit 2,
  with the id, the step, status `harness error` and the part. `lift-cf2-name-only` is such an entry on today's trees.
- **F2's form (decision "M5-F3b-f2, F1", item 4).** Every FAILED line names the id, the planting step, the verdict's status and the
  evidence the classifier read; for a run that printed nothing, the command, its exit status and "no output".
- **P3.** Whole-document rules (V-CST-1, V-CLS-2) hold of the document the run builds.

## Files

| File | What it is |
|---|---|
| `run.sh` | Runs the three checks below. The gate runs it. Check 3's three runs launch the runner by table L, on a stand-in root that phase A reads, with the stand-in answering in f2's forms (section "Read again for f2's launch and runner"); about 30 CPU s alone. |
| `reads` | `cli`, `mutation/RunCatalog.java`, `mutation/catalog.toml`. |
| `tools/Cause7.java` | Lives in the CLI's package and runs against the install's jars (`java -cp`). It runs two CF2 class files (a duplicate method, a duplicate field) through `GoldenIr.unit` with the real lifter. Round 2: the crash form of the four types (roots in their own component and in another, and L15's TOOL over CF2's decided failure, `lift-cf2-name-only`'s path), decided failures with a cause, and wrapped `Error`s in both forms. It runs a reason-coded failure without a cause and four hand-written documents through `IrRewrites.apply("drop-else")`. It writes each part line where `fixtures dump` writes it. Last, it checks `MutateCommand`'s runner launch (the self-test's and `--check-planting`'s) against main's launcher rule of M5-mutdeep-f6: one empty directory as the class path. |
| `tools/Plant7.java` | Lives in RunCatalog's unnamed package and is compiled with it. `lines` gives what `dumpFailures` and `suiteProblem` make of Cause7's lines, for a patch of each component; round 2 adds CF2's decided lines beside L15's TOOL line (in two orders, and in a control's dump) and the long run's three judges (`judgePatch`, `judge`, `judgeOne`) on a diff with a crash-form part, CF2's part and 3 mismatches. `paths` gives the entries `--one-per-path` takes from `mutation/catalog.toml`. |
| `tools/judge7.py` | Has its own reading of the catalog for `paths`. It also judges the stand-in runs against `expected/standin.tsv`. |
| `tools/standin.py` | Builds a stand-in checkout whose `bin/achates` and build tool are bash programs, so everything else is RunCatalog's own code: plant, git apply, javac, jar, copyLean, apply, the readers. Its catalog plants 48 working and broken paths (round 2: an `internal-failure` part beside CF2's decided parts in a lift patch's dump, beside a mismatch in a replacement's and a rewrite's diff, and an F4 part beside a mismatch). Since f2's reading, the root is phase A's: a git work tree with one commit, the launched runner's bytes, the pin and a package manifest with no packages, the build tool under the toolchains directory, and module jars compiled with plant's javac list. The CLI answers in f2's forms. |
| `expected/standin.tsv` | Gives the status, the cause pattern (matched against the evidence after `step=... status=...:`) and, where it matters, the verdict status of each stand-in entry. `tools/judge7.py` also requires each line's step for its kind. Since f2's reading, `jp-class-missing`'s evidence shows exit 2 (MC7), as its comment says. |
| `expected/plants.txt` | The record of `probe/plants.sh` (round 2): 28 of 31 plants make a check fail that passes unplanted. Main's `MutateCommand` and F4's one-line repair are inverse plants; `judge-without-parts` is equivalent on the merged runner. |
| `expected/probes.txt` | The record of `probe/probes.sh` on the real checkout (r2, r3, r4), the sweep of the 24 other caught lift patches, and the three self-test launch forms; round 2's r3 at the end. |
| `probe/` | `plants.sh`, `probes.sh`, `farm.py` (r3's checkout: java patches into the real lift module) and the catalogs of r2 and r4. These are helpers that the gate does not run. |

## Findings (round 1)

- **F1 (P2).** `causedPipelineFailure` reads *any* `LiftFailure` or `StructureFailure` with a cause as a crash. But the lifter throws
  its own reason-coded failures with a cause. The main example is the class-file reader (`ClassFiles.reader`/`parse`, docs/ir-spec.md
  2.6 CF1 to CF4: "a tool failure under L12, with no refusal reason invented"), whose cause is the check's own
  `IllegalArgumentException`. Others are L12's `JvmVerifier.fail` (`MeasurementFailure`), `TypeAnalysis` ("the method does not
  verify"), `Code` ("cut short") and `World` (I/O).
  - On the branch a CF2 part becomes `internal-error: ... IllegalArgumentException at achates.lift.ClassFiles.malformed: CF2: ...`. For a
    lift patch the runner reads that as F3, and in a suite as F3 too, never as a catch.
  - The catalog's own `lift-cf2-name-only` is affected. M5-T6a recorded it as caught by exactly such a part. It now fails
    `--check-planting` (and `--check-patches`, which shares `checkPatch`) as F3, and C1 would read it as a harness error
    (`expected/probes.txt`, r3).
  - Cause7 checks 1-2 and Plant7's four CF2 checks fail on the branch. They pass with main's `GoldenIr` (plant `main-goldenir`).
  - The 24 other caught lift patches are unaffected: they pass with M5-T6a's changed counts.
- **F2 (P1).** A FAILED line prints the verdict's detail and drops its status. That detail is `tail(out)`, so for a suite or rewrite run
  that ends without output the line names no cause at all, and for an L2 build or an emitter refusal in a rewrite's run it shows only the
  summary line. Five stand-in rows fail. With the real CLI and a `lake` that cannot build (r4), the lean rewrite's line reads
  "FAILED: 0 JVM timeout(s), 0 model timeout(s), ...".

- **F3 (agreement with main).** The branch does not merge with `main` as it is today. `MutateCommand.java`, `MutateCommandTest.java`
  and `RunCatalog.java` conflict with M5-mutdeep-f6, which merged after this branch's base `ef648c1a`.
  - The conflict is in substance as well as in text. f6's `RunCatalog.execute` refuses any launcher class path except one empty
    directory, for `--self-test` too, and `MutateCommand` makes that directory. The branch's self-test loading fix gives the self-test's
    launcher the caller's product class path, and `plantingDocumentChecks` relies on it.
  - The fix has to be redone under f6's rule when main is merged. The single gate (on `c217f7f0`) saw neither the fix nor f6.
  - Cause7's two launch checks fail on the branch and pass with main's `MutateCommand`.

## What held

- **P1 broken paths.** Every broken path fails with exit 2 and the entry's id, and every working one passes. This covers 44 stand-in
  entries; on the real checkout it covers the r2 replace-def and rewrite entries, r3's stale, uncompilable, no-op and crashing lift
  patches, and r4's replace-def under a `lake` that cannot build.
- **P1 invariants.** The scratch is removed. No memo store or report is made. `git status` and the verdict memo are unchanged.
- **P1 inputs.** Suites always run at smoke with `--stop-at-first-mismatch`, also with `--tier deep` and a `diff:quick` declaration.
  `--one-per-path` takes all 8 pairs of the catalog.
- **P2.** Wrapped `Error`s still end the command. (Round 1 also saw the wrappers' crash form read by its root; those checks are retired,
  see "Step 1r-a".)
- **P3.** All four documents are correct on the branch, and all four fail with main's `IrRewrites`.

## Step 1r-a: retired checks (decision "M5-F3b-f2, F1", items 1 and 6)

P2's new reading leaves the branch: only a trusted change (M5-F3b-f3, after C1's step 7) can tell a wrapped crash from a reason-coded
failure that has a cause. So the checks that pinned P2's reading of the wrapper form are retired, and neither reading is pinned:

- `tools/Cause7.java`, old section 2: "the lifter's internal-error wrapper ends its part by the root's class and innermost achates
  frame" (`LiftCrash`) and "the structurer's internal-error wrapper ends its part by the root (the last cause), not by the wrapper"
  (`StructureCrash`). Their part lines are no longer written.
- `tools/Plant7.java`: the four cases built from those lines, two checks each (the dump reading and the diff-run reading): `LiftCrash`
  under lift (F3/F3) and structure (changed/catch), `StructureCrash` under structure (F3/F3) and lift (changed/catch).

That is 10 checks. All 10 passed on the branch at `5aa75230`, and under the plant `main-goldenir` all six of that plant's bites were among
them. So that plant now bites nothing, which is right now that main's reading stands. Kept: the CF2 checks (F1's six), the cause-free and
`Error` checks, P3's four, the two launch checks (F3), `paths` and the stand-in runs (F2's five). At `b1d3c1ae` the set fails the same 13
checks as round 1. For M5-F3b-f3's reviewer: a wrapper-form pin belongs to that task's crash form (`internal()`), not to this set.

## Round 2 (step 1r-c; decisions "M5-F3b-f2, F1", items 1, 4 and 5, "M5-F3b-f3", item 3, and "M5-F3b-f2, round 2")

- **The launches.** `run.sh`'s three stand-in runs source-launch the runner with one new empty absolute class-path directory each
  (M5-mutdeep-f6's rule). No expectation changed for that.
- **F2's form.** The stand-in lines now read `<status>: step=<step> status=<verdict>: <evidence>`. `tools/judge7.py` parses that form
  on every line (the step by kind; FAILED with a failing verdict status, ok with caught or survived) and matches the cause pattern
  against the evidence. Two patterns take the new evidence beside the old words: `ir-stops-before-any-run` (the part line the run
  stopped on) and `jp-class-missing` (`fixtures dump, exit 1: `).
- **Back, in the crash form:** Cause7's two wrapper lines (LiftCrash, StructureCrash) and Plant7's four cases, plus roots in another
  component (LiftCrashOther, StructureCrashOther), L15's TOOL (LinkTool), OwnCrash and EmitCrash.
- **Added:** decided failures with a cause (DecidedLift, DecidedStructure; an `UncheckedIOException` cause still ends the command);
  CF2's decided lines beside an `internal-failure` part; the long run's three judges; four stand-in entries (48).
- **Finding F4 (class F2), open on the branch:** `ir-internal-beside` fails. On a rewrite's run, an `internal-failure` part after a
  decided part gives the right status (harness error), but the FAILED line shows the decided part, not the part the classifier read.
  The plant `repair-evidence-internal` (the `internal-failure` line first in `commandEvidence`) passes the whole set.

## Read again for f2's launch and runner (2026-10-16)

The reviewer's step 5 of M5-mutdeep-f2, Ц: `plan/M5-tasks.md`, the twenty-eighth note of 2026-10-16 to the fourth amendment; decision
"M5-mutdeep-f2, step 5, a review whose stand-in launches the runner in main's form"; `docs/notes/m5-mutdeep-f2-n28.md`, sections 2 and
3. Branch `M5-mutdeep-f2` at `f9ec25a5`. On `main` the set stays as it was, since `main`'s runner takes f6's launch. This reading merges
with f2.

**The property.** Check 3 keeps each of its 48 planting paths on the runner that the branch runs. The runner is launched by table L, on a
root that phase A reads, and the stand-in answers in f2's forms. Three inputs are each red: a launch that is not table L's, a snapshot of
another runner, and a stand-in install that is not its own rebuild.

**What changed.** Only `run.sh`, `tools/standin.py`, `expected/standin.tsv` and this file.
- **Ц1, the launch** (`run.sh`). Each of the three runs:
  - D is a new directory beneath `$tmp`, mode 0700. `$tmp` is taken by its real path: the JVM reads its working directory real, and the
    runner compares `D/cp` with it. Under a symbolic-link `TMPDIR` the launch was refused before; it now passes.
  - `D/RunCatalog.java` is a copy of `$runner`, and `D/cp` is a new empty directory. D is the working directory.
  - The environment is `env -i` with `PATH=/usr/local/bin:/usr/bin:/bin` and the set's `LANG` and `LC_*`.
  - The program is the JDK's `java` by its real path, with no JVM option. Its arguments are `--class-path D/cp D/RunCatalog.java --root
    <stand-in root> <the run's arguments> --scratch <scratch> --source-digest <SHA-256 of D/RunCatalog.java> --result-store
    $tmp/s/store --toolchains $tmp/s/toolchains`.

  The short JVM flags stay for checks 1 and 2. The stand-in's `PATH` and `ACHATES_CACHE` are gone.
- **Ц2, the root** (`tools/standin.py <dir> <runner>`):
  - it is a git work tree with one commit of everything written. git runs with no inherited variable but `PATH`, with
    `GIT_CONFIG_NOSYSTEM=1` and `GIT_CONFIG_GLOBAL=/dev/null`, and the identity as `-c` options;
  - `mutation/RunCatalog.java` holds the runner's bytes;
  - `lean/` holds the pin `leanprover/lean4:v4.34.1`, read from the build tool's own `--version`, and a package manifest with no
    packages, in the closed shape that phase A reads;
  - the build tool sits at `<dir>/toolchains/leanprover--lean4---v4.34.1/bin/` and answers `--version` as before;
  - the module jars are compiled with plant's javac list.
- **Ц3, the stand-in CLI's answers:**
  - `--version` gives `achates 0.1.0`;
  - one `mutation-close` record, in `MutationRows.close`'s form, ends the stdout of each of these: `fixtures dump`, `conformance` and
    `diff` with `--mutation-rows`, and the hidden `mutation-tool`'s build and check;
  - `conformance` and `diff` write one `mutation-result` record per unit on stderr before their summary, as `MutationRows` does. Their
    closing counts follow `DiffCommand.report`: a unit in error is the harness's unless its error is L1 (MC7's differential clause);
  - `mutation-tool --root <r> <targets>` and `--check <module>` run the build tool in `<r>/lean` and read its report by MC6:
    - exit 0 is `built` or `checked`;
    - exit 1, with a failed module job, a positioned error and no exit-code line, is `refused` with the failed modules;
    - anything else is `failed`, exit 2.

    So replace-def builds and proof modules answer from the same marks as before. The diff whose package build is L2 now ends with exit
    2 (MC6), where round 2's ended with 1;
  - each command takes only the words that the runner passes: `--root`, `--built`, `--cases`, `--ops`, `--profile`, `--method`,
    `--out`, `--mutation-rows`, `--cache-below`, `--jobs`, `--check`, `--stop-at-first-mismatch`, the rewrite options and
    `--with-waiting`. Any other word gets the stand-in's refusal, exit 2;
  - an answer planted with no closing line or summary still has none: the diff with no summary, `nostart`, `silent`, the run that stops
    before any method, the two rewrite runs with no output, and the dump that cannot start. Every other mark, part line and count is
    round 2's.
- **Ц4, the expected lines.** One line changed: `jp-class-missing`'s `exit 1` became `exit 2`, with a comment that names MC7's reading
  (a dump that ends with no closing record is a harness error, and its evidence shows exit 2). No other line, entry, run, id or check
  changed, and no pattern was widened.
- **Ц5, what stays:**
  - the three runs, with their exits and ids;
  - the four no-trace checks, as written. Their store is the launch's absent `--result-store`, and their tree now includes `.git`;
  - checks 1 and 2, `tools/Cause7.java`, `tools/Plant7.java`, `tools/judge7.py` and `reads`.

  No `.java`, `.kt` or `.asm` file was added or changed, and `run.sh` names no `gradlew`. `reads` holds by what the files open: in the
  checkout, check 3 reads only `$runner`. The gate runs the set under its declared tree.

**The run.** By the set's own command, with a new empty scratch store (`ACHATES_CACHE=<scratch> bash
tests/fixtures/review/M5-F3b-f2/run.sh .`), on this commit's tree:
- exit 0, `M5-F3b-f2 review set: all ok`, 151 ok lines and no FAIL;
- W 11.6 s and CPU 29.8 s (user 28.3, sys 1.5), at load 2.0 to 2.4. The scratch store held no file after it.

CPU rose from about 10.5 s, because table L allows no JVM option: the three launches compile and run the runner at full tier. All 48
entries reach their lines. The replacement that Lean refuses is "does not compile" through `mutation-tool`'s `refused`; the L2 build is a
harness error through `failed`; the proof module is `built`; `rd-ok`, `rd-jdk` and `rd-diff` pass their suites by `pass` records.

**Plants.** Each ran in a scratch copy of the set; none is committed. All ran on this commit's tree, except (ц1).

| plant | what it changes | result |
|---|---|---|
| (ц1) | today's set (`f9ec25a5`), whole | exit 1 with 7 FAIL lines, the gate's record on `f28b26c6` exactly (2, 3 and 2 by run) |
| (ц1), again | f6's launch lines in the changed set | the same 7 lines; the runner stops with `mutation launch must use its private directory and the source launcher's arguments only` |
| (ц2) | `-XX:TieredStopAtLevel=1` before `--class-path` | 7 FAIL; every run exits 2 with no planting line: `... private directory and the source launcher's arguments only` |
| (ц2) | `ACHATES_CACHE` inherited into `env -i` | 7 FAIL, no planting line: `mutation launch environment must be E_L` |
| (ц2) | another new empty directory as the class path | 7 FAIL, no planting line: `... private directory ...` |
| (ц2) | no `--source-digest` | 7 FAIL, no planting line: `mutation launch must give its source digest` |
| (ц3) | the root's `mutation/RunCatalog.java` one byte off (its last byte XOR 1) | 7 FAIL: `SNAPSHOT_SOURCE_CHANGED` |
| (ц4) | the module jars compiled without `-g` | 5 FAIL (runs 1 and 2; run 3 selects no Java patch): `unpatched rebuild lift: 1 differing or duplicate entries; first: achates/lift/B.class` |
| (ц5) | `plant-survives`' diff without its closing record | 2 FAIL: `ir-survives` and `ir-declared-quick`, each a harness error. Both plant the rewrite `plant-survives`, and the stand-in answers by name, never by id |
| no trace | the runner makes its `--result-store` (`resultStore`) | 3 FAIL: `a memo store was made` |
| no trace | the runner writes `build/mutation-quick.md` in the stand-in root (`checkout`) | 3 FAIL: `a mutation report was written` |
| no trace | the runner writes a file in the stand-in root's `.git` | 3 FAIL: `the checkout changed` |

**The set's own plants** (`probe/plants.sh`, against round 2's record `expected/plants.txt`). Unplanted, there are 0 FAIL lines. 26 of
the 30 plants that run make a check fail.
- **The same FAIL lines as recorded:** 23 plants.
- **`no-status`:** the same 54 checks. Four lines show their evidence in f2's forms, `jp-class-missing`'s by Ц4.
- **`cf2-beside-catch`:** the recorded 6, and `ir-internal-beside`. Under f2's closing record (`error`), the judge names the first part
  line, CF2's, which the plant leaves in place.
- **`evidence-tail`:** 9 of the recorded 10, on the same entries but the L2 rewrite. f2's runner reads stdout, then stderr, so the tail
  is the stand-in's L2 line, which matches `/L2/`. `jp-class-missing`'s line is changed by Ц4.
- **`memo-made` and `report-written`:** red, with 7 lines each (no planting line in any run). Their code reads `main`'s runner:
  - `ACHATES_CACHE`, which table L's runner does not have;
  - `root`, which is now phase A's read-only snapshot.

  Their f2 forms (the no-trace rows above) bite their own checks, as recorded.
- **`main-goldenir` and `main-irrewrites`:** bite nothing, because today's `main` holds M5-F3b-f2's own `GoldenIr` and `IrRewrites`. On
  round 2's `main`, `b56be277` (`git show b56be277:<file>`, compiled against the install's lib, `CAUSE_FIRST`), they give exactly the
  recorded 34 and 4 lines.
- **`cli-by-root`:** red, with Cause7's 5 crash-form checks. The 18 recorded Plant7 lines are not printed (note N2). It is the same on
  round 3's head's `GoldenIr` (`f5a47f31`).
- **As recorded:** `main-mutatecommand` (an inverse) and `judge-without-parts` (equivalent, round 2's N1) give 0.
  `repair-evidence-internal` does not run: its old text has been gone since round 3.

**Notes** (no finding):
- **N1.** For a rewrite run that fails with no place, f2's `judge` gives `no place, and the run fails: ` and then `tail(r.out())`.
  f2's `Result.out` is stdout, then stderr. So with `mutation-result` records on stderr, the tail is a record, not the summary. The line's
  pattern holds. For f2's own review: that evidence is a record line.
- **N2.** In check 2, under f2's runner, `Plant7 lines` cannot read an `internal-error` part line. `internalComponent` reads the
  installed CLI through `RunCatalog.root`, which Plant7 never sets, so it ends with a NullPointerException. Today Cause7 writes no such
  line, so the set passes. A CLI plant that writes one keeps the set red only through `run.sh`'s `|| rc=1`, with no FAIL line. Plant7
  stays as it is (Ц5).
- **N3.** The stand-in's part lines beside a summary are round 2's. The real diff never reaches its report with one: part errors stop
  "before any run". Their closing counts take them as units in error, so they are the harness's, which keeps round 2's status for those
  entries. Counted as the code's, the emitter's refusal would read "does not compile", with a record line as its evidence, and its line
  would fail.
- **N4.** `$tmp/s/store` is now the launch's `--result-store`. The no-trace check's words still say `$ACHATES_CACHE`, as written (Ц5).

## Brought to the Lake route (M8-T5s, 2026-10-28)

Phase A now starts the build tool through `<snapshot>/scripts/lake.sh` (`mutation/RunCatalog.java` 240; decision "M8-T5b", round 9,
item 96) and refuses a snapshot without it, so check 3's three runs ended before any entry (7 FAIL). Only `tools/standin.py` changed:
the root commits a stand-in route `scripts/lake.sh` (the route's arguments and its check, then the build tool on PATH), a
`lean/lakefile.toml` and the three configuration files' copies under `lean/AchatesProof/BuildConfig/`, and the stand-in CLI's
`mutation-tool` builds through that route, as the CLI now does. It is a stand-in, not the checkout's script, because `reads` does not
declare that path and a `RUNCATALOG=` plant has no checkout beside the runner. No verdict, judge or check changed: 151 ok alone,
`--prove-reads` passes; the real route's `--check` passes on the stand-in root, both routes refuse four plants of what it checks, and a
route refusing all but `--version` turns 16 rows red.
