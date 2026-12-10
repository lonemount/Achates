status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 13 (scoped)

**Recommendation (the person decides, `agents/reviewer.md`).** I recommend rejection, on the text alone. The round-13 amendment resolves the second opinion's round-12 F1 and my round-12 O1 to O4. Each element of the worker invariant is true of `main`'s code. Three changed sentences still say what `main` runs or holds more widely or more narrowly than `main` does. That is the class the person's round-13 rule covers.
- **F29.** The clause that replaced F28's clause says "two sets" run notes programs in a step of a tier. On `main` at least twelve do in `make gate`.
- **F30.** The ok line is "pinned byte for byte by the self-test and the sets". No set pins it.
- **F31.** M8-T5aa's header sentence and doc row say every Lake command of the repository is a call of the script. The record trees' admitted direct starts are not, and the gate runs some of them, `M0-T6`'s `run.sh` for one.

None of the three moves a guarantee, a check, a schema or a statement. Each repair is a sentence. Under step 13e a finding of round 13 is the person's ("Needs the person" 22).

**Scope (plan/M8-tasks.md, "Order", 13e).**
- The branch is `M8-T5` at `a4e63544e`; `main` is at `adbc50cc4`.
- The change since round 12:
  - `git diff f849e909a -- docs/promise/`: `proof-templates.md`, the version line, section 1's paragraph on the trees and route, and section 5's reading;
  - `git diff 65d2403ab..main -- scripts/lake.sh scripts/gate.sh docs/proof-regression.md` (M8-T5aa).
- The lines of `main`'s code that 13d lists.
- Where a changed sentence makes a claim about all of `main`, I checked that claim by grep over `main` (below).
- Since round 12, `main` changed only `STATUS.md`, one note and M8-T5aa's three files (`git diff --stat 65d2403ab..main`). So round 12's reading of the unchanged code holds.

**Disclosures.**
- The precondition read of `STATUS.md` showed M8-T7's round-13 line and its sub-line: approved, F1 resolved by the named worker exception, its sets adapted.
- The session's context listed recent commit subjects, among them `a4e63544e` ("M8: review: M8-T7 round 13") and the plan commit `9f6ef8390`, whose subject states the round-13 rule.
- I opened no review file but my round 12 and the second opinion's round 12, and no note's text. For F29 I grepped three program directories of `docs/notes/` on `main` for process starts and read only the matching lines. I planted one line in copies of two of their programs.

## 1. Round 12's findings and observations

- **F28 ("which no tier, step or set runs"): the false clause is gone, and its replacement is wrong in a new way (F29, open).**
  - The new clause names `M3-T3c` in `make gate` and `M5-T2a` under `--deep`. Both are as stated: `M3-T3c/run.sh` 86 to 91, `M5-T2a/run.sh` 70 and 552 to 554.
  - It then says these are the only two sets that do so.
  - My own round-12 text took round 11's item 113 (seven sets) as the list, and my suggested repair ("Seven sets run some of them") carried it on. I did not check that list then, and it was short too.
- **O1 (the "one way" sentences and the two exceptions): resolved.**
  - The one-way sentence now names `scripts/gate-probe.sh`'s `"$lean"` and the scan's workers where the rule is stated, with their invariant.
  - The shell-route sentence reads "but the allowed entry above".
  - Section 5's reading takes the two exceptions and asks for the invariant by line 112.
  - Every element of the invariant is true of `main` (section 3).
- **O2 ("those four places"): resolved.** The sentence names the places and adds "the census's shell rule reads them all". O3 below notes two code-tree places the parenthesis leaves out.
- **O3 (the census's ok line): resolved in meaning, with one wrong clause (F30).**
  - The new sentence of section 1 says the ok line's first clause means no start in the listed forms in the code trees outside the script and its allowed entries, and that its count is the record-tree files with a start in the listed forms and the check line first.
  - `main`'s header line 85 and the doc's paragraph on the tiers' first two steps say the same.
  - The count rule is as stated: `scripts/lake.sh` 579 counts an armed file once at its first start, and 618 prints it.
- **O4 (the version line's round count): resolved.** It reads "each finding of rounds 1 to 12". I did not open the summary.
- **O5 (probe effects):** a record; nothing to resolve.
- **The second opinion's round-12 F1 (the scanner starts a Lean worker directly): resolved for the package. F31 is a remainder in `main`'s two texts.**
  - The worker is named as the second exception where the rule is stated.
  - Its invariant is stated, and each element holds on `main` (section 3).
  - An entry call is told apart from a worker: the worker runs with what the parent's check covered, and its command is no quoted word.
  - "No check holds it" is said (item 126).
  - M8-T5aa reconciled the header and the doc for the Lean part.
  - I did not read the second opinion's set `M8-T7-r12`, which 13d gives to M8-T7.

## 2. New findings

### F29. "on `main` two sets do so in a step of a tier": at least twelve sets run programs of `docs/notes/` in `make gate`

**The sentence** (section 1, the paragraph on the trees; the version line repeats it as "two sets, in a step of a tier"):
> … the programs under `docs/notes/` (…; most only a reader runs, and a set may run one: on `main` two sets do so in a step of a tier, `M3-T3c`'s `run.sh` in `make gate`, …, and `M5-T2a`'s under `--deep` in `make deep`, …; a set's run of one is the set's, after the tier's first step, and none a set runs starts Lake or Lean (round 11, item 113's seven sets; …))

**What `main` holds.** `make gate` runs every `tests/fixtures/review/*/run.sh` as a review step (`scripts/gate.sh` 792 and 1209). Besides `M3-T3c`, these sets' steps compile or import programs of `docs/notes/` and run them as oracles:
- **The kit `docs/notes/ir-spec-check-m3/src/achates/lift/*.java`**, compiled into the set's tools and run:
  - `M3-T1a` (`run.sh` 50, 85 to 87);
  - `M3-T1c` (45, 82 to 84);
  - `M3-T3a` (60 to 61, 98 to 100, with `docs/notes/ownership-v1/src/achates/lift/*.java`);
  - `M3-T3b` (54 to 55, 96, the same two kits);
  - `M6-flake8` (37, 75 to 92, "the kit's interpreter").
- **The prototype `docs/notes/ownership-m4` (`own.py`, `diffrun.py`, `irdsl.py`)**, put on `sys.path` and imported:
  - `M4-T3a` (`tools/judge.py` 20 to 21);
  - `M4-T1d` (`tools/judge1d.py` 25 to 26);
  - `M4-T2b` (`tools/docs2b.py` 10 to 13);
  - `M4-T16d` (`tools/judge16d.py` 43 to 46, through `docs2b`);
  - `M4-T16c` (by run, below);
  - `M4-T2a` (`run.sh` 131, `goldens4.py`, through `M4-T16d`'s tools at line 47).

That makes twelve sets in `make gate`, and `M5-T2a` under `--deep`. Item 113's list misses eleven of the twelve.

**Scenario, by run.** Each was run in a copy where the files involved are byte for byte `main`'s (checked with `cmp`), and each copy was restored afterwards (`git status` clean).
- **`M4-T16c`.**
  - One line added to `docs/notes/ownership-m4/own.py` after its imports: `print("M8_T5_R13_NOTES_PROGRAM_RAN docs/notes/ownership-m4/own.py", file=sys.stderr)`.
  - Then `bash tests/fixtures/review/M4-T16c/run.sh .`, the gate's step `review fixtures: M4-T16c`.
  - Exit 0. The marker printed under its steps 1 and 2, in 4.8 s.
- **`M3-T1a`.**
  - One line appended to the kit's `BlockLifter.java`.
  - Then `bash tests/fixtures/review/M3-T1a/run.sh .`.
  - Exit 1: `M3-T1a review: FAIL the kit and the tools do not compile:` followed by `…/docs/notes/ir-spec-check-m3/src/achates/lift/BlockLifter.java:1338: error: reached end of file while parsing`, in 1.8 s.
- So each step's pass rests on a notes program, and the text says only two sets do this.

**What holds.**
- "None a set runs starts Lake or Lean" is true of the programs I found.
- In `docs/notes/ir-spec-check-m3/src`, `docs/notes/ownership-v1/src` and `docs/notes/ownership-m4`, the only process starts (`ProcessBuilder`, `Runtime.getRuntime`, `subprocess`, `os.system`, `os.exec`, `Popen`) are `Show.java` 22 and `SpecCheck3.java` 25. Both start `java` running kotlinc's `K2JVMCompiler`.
- Its cited measurement (item 113's seven sets) does not cover these sets, though.

**Repair (text only).**
- Drop the count, or give the right one. For example: "a set may run one, and many do in a step of a tier: `make gate` runs every set's `run.sh`, and the kits of `docs/notes/ir-spec-check-m3` and `docs/notes/ownership-v1` and the prototype of `docs/notes/ownership-m4` are oracles of twelve sets there (`M3-T1a`, `M3-T1c`, `M3-T3a`, `M3-T3b`, `M3-T3c`, `M4-T1d`, `M4-T2a`, `M4-T2b`, `M4-T3a`, `M4-T16c`, `M4-T16d`, `M6-flake8`); `M5-T2a` runs `GClosure.java` under `--deep`; none starts Lake or Lean".
- Rest the last clause on a grep of the programs the sets run, not on item 113.
- Correct the version line's "(two sets, in a step of a tier, …)".

**Owner:** M8-T5b.

### F30. "pinned byte for byte by the self-test and the sets": no set pins the ok line

**The sentence** (section 1, new at round 13):
> Its ok line, `lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; <n> files of the record trees check first)`, pinned byte for byte by the self-test and the sets, means what the header says and no more: …

**What `main` holds.**
- The one pin is the census's self-test, `scripts/lake.sh` 991, which compares the whole line for a 2-of-4 plant.
- On `main`, `git grep -F 'census ok'` over `tests/`, `scripts/`, `ops/`, `Makefile`, `frontend/`, `mutation/` and `build-logic/` finds only `scripts/lake.sh` 630 (the `echo`) and 991.
- No set under `tests/fixtures/review/` on `main` runs `--census`.
- On `M8-T5`, three of M8-T7's sets run it (`M8-T7-r8/run.sh` 24 and 45; `M8-T7-r11` and `M8-T7-r12`, `reproduce.py`). I grepped only for the line's words: none holds them ("census ok", "no lake or lean", "check first": no hit).

**Scenario.** Change the ok line's first clause at `scripts/lake.sh` 630, and nothing else.
- `--self-test`'s check at 991 fails.
- Every review set's result is unchanged, since none reads the line.
- A reader who takes "and the sets" at its word expects the sets to hold the words the sentence gives a meaning to.

**Repair (text only).** "pinned byte for byte by the census's self-test (`scripts/lake.sh` line 991)".

**Owner:** M8-T5b.

### F31. M8-T5aa's header sentence and doc row: "every Lake command of this repository is a call of this script", and the record trees' admitted starts are not

**The sentences** (on `main`, M8-T5aa):
- `scripts/lake.sh` 17 to 18: "The rule is one way: every Lake command of this repository is a call of this script, and every Lean command but two starts of the running toolchain's `lean` that are no call of it: …".
- `docs/proof-regression.md`, the row of `scripts/lake.sh`: "The one way Lake runs on a checkout, for every caller (M8-T5s; item 96): every `lake` command of the repository's code is a call of it, and every `lean` command but two starts …".

**What `main` holds.**
- The census's lint admits a direct start in a record-tree file after its check line. The ok line counts 69 such files on `main`, 54 of them under `tests/fixtures/review/`, and the gate runs the sets among them.
- Take `tests/fixtures/review/M0-T6/run.sh`, the gate's step `review fixtures: M0-T6`:
  - line 18 is the check line;
  - line 27 is `cd "$root/lean"`;
  - lines 29, 33, 36 and 52 run `lake env lean …` directly on the checkout's `lean/`.
- Each is a Lake command, and a Lean command, of this repository and of its code (section 1 calls the record trees "code a reader runs by hand"). It runs on a checkout and is no call of the script.
- The exception is stated, but far from the rule. In the header it comes about 65 lines later, at line 83 ("A start after the check line is admitted by its position …"). In the doc it comes later in the same row ("In the record trees … is admitted only in a file whose first command is the check line"). Neither states it where the rule is stated.
- The package's own sentence is scoped correctly: "the one way the code trees the census reads run Lake". The two texts of `main` are wider than it. This is the round-13 class: a sentence that says what `main` runs more widely than `main` does, with its exceptions not named where the rule is stated. It is also what the second opinion's F1 asked for: reconcile the header with the chosen rule.
- No guarantee moves: `M0-T6`'s starts come after the check of the same tree.

**Repair (comment and doc lines only).** Do one of these:
- Scope both sentences as the package does: "every Lake command of the code trees the census reads …".
- Or name the third case where the rule is stated: "…; and a record-tree file whose first command is the check line may start Lake or Lean after it (the census's lint; 69 files on `main`, the gate runs the sets among them)".

**Owner:** the builder (M8-T5aa's sentences).

## 3. What held, and what I tried that did not break it

- **The workers' invariant, element by element, on `main` and the toolchain's source (v4.34.1).**
  - `scripts/scan_sources.lean` 112: `cmd := (← IO.appPath).toString`, `args := #["--run", script, "--root", dir, "--child"]`. There is no `env` or `cwd` field, so the worker inherits both. The cwd is `dir` after line 95's `setCurrentDir`.
  - The workers are spawned per group of files with equal imports (lines 101 to 111).
  - `IO.appPath` is the running binary, so a proxy that `exec`s the toolchain's `lean` cannot be it.
  - Lake's `env` sets `LEAN_SYSROOT`, `LEAN_PATH` and `PATH` (`lake/Lake/Config/Env.lean` 302, 313 and 316).
  - `findSysroot` returns `LEAN_SYSROOT` when it is set and starts `lean --print-prefix` only when it is not (`Lean/Util/Path.lean` 180 to 187).
  - The parent: `scripts/check-proof-statements.sh` 194 to 195 runs `lake.sh --root "$here" build AchatesProof`, then `lake.sh --root "$here" env lean --run "$here/scripts/scan_sources.lean" --root "$root" --script "$here/scripts/scan_sources.lean"`.
  - On `main`, outside `docs/` and `plan/`, only `check-proof-statements.sh`, `gate.sh`, `lake.sh`, the scanner itself and one set's `reads` name `scan_sources.lean`. There is no other entry.
- **`scripts/gate-probe.sh`.**
  - Line 14 is `readonly lean=/cache/elan/…/v4.34.1/bin/lean`.
  - Line 24 is `/usr/bin/env -i -C "$here/../lean" "$lean" -j1 -M2048 "$here/probe/Probe.lean"`, after the script re-entered itself with `env -i`.
  - `Probe.lean` has no `import` and no IO.
  - Its cwd is the checkout's `lean/`, and the binary reads nothing there.
- **The census's words.** The scanner's spawn has no quoted `"lean"`, so no form reads it, as the new sentence says. The gate's comment (`scripts/gate.sh` 757) and the doc's paragraph on the tiers' first two steps agree with the package.
- **The two cited sets.** `M3-T3c/run.sh` 86 to 91 and `M5-T2a/run.sh` 70 and 552 to 554 are as the sentence describes them.

## 4. Observations (not findings)

- **O1. Two `--root`s, and "the same checkout".**
  - The new sentence gives the worker "the same `--root`" (the scanner's: the tree it scans) and gives the parent `scripts/lake.sh --root <checkout>` (the script's checkout, `$here`).
  - With `check-proof-statements.sh --scan --root DIR`, the lake.sh check is on `$here`, and the workers `chdir` to `DIR` and read its suite files. `scripts/proofs.sh --root <plant>` in the gate's self-test is one such call.
  - The workers read those files as input. They read no Lake configuration of either tree, so nothing moves.
  - Still, "the same checkout" and "what the parent's check covered" read best as "the parent's binary, environment and build". A suggestion: "it runs with the parent's binary, environment and build, which the parent's check covered, and reads the files of the tree `--root` names, which the scan judges".
- **O2. "`--run` of the same script" is the caller's property.**
  - Line 112 runs whatever `--script` names, resolved against `--root` after line 95's `chdir`.
  - It is the running script because `check-proof-statements.sh` 195 passes the same absolute path to `--run` and `--script`.
  - The header's own usage (line 5, `--run ../scripts/scan_sources.lean … --script <this file>`), given a relative `--script`, would have the workers run `<root>/../scripts/scan_sources.lean`. That is a hand run, outside the claims.
  - A suggestion for section 5's reading: add "and `check-proof-statements.sh` 195 passes the same absolute path to `--run` and `--script`".
- **O3. The shell places.**
  - The parenthesis names `Makefile`, `scripts/`, `ops/`, `bin/`, `demo/`, `mutation/` and a spike's script.
  - `main`'s code trees also hold `containers/*.sh` (4 files) and `gradlew`.
  - "The census's shell rule reads them all" carries the claim, and none of them starts Lake or Lean. Optional: "every shell file of the code trees (`Makefile`, `scripts/`, … among them)".
- **O4. "M8-T5z recorded as merged".** The version line's phrase is the package's only mention of M8-T5z (no date or commit). It is harmless; noted only because the line says it records something.

## Appendix: probes (under `build/rvpf13/` and round 12's copies, not committed)

- **The diffs.**
  - `git diff f849e909a -- docs/promise/` (30 lines; read by `--word-diff`).
  - `git diff 65d2403ab..main -- scripts/lake.sh scripts/gate.sh docs/proof-regression.md` (62 lines).
- **The greps on `main`.**
  - `git grep -n -I 'docs/notes' main -- tests/fixtures/review/ ':(exclude)*.md'` gives 315 lines.
  - Filtered to program paths (`.java`, `.py`, `.sh`, `.lean`, `/src`), 77 lines, 26 sets. Each `run.sh` was then read by its `kit=`, `own=`, `javac`, `sys.path` and `import` lines.
  - Process starts: `git grep -e ProcessBuilder -e Runtime.getRuntime -e subprocess -e os.system -e os.exec -e Popen main -- docs/notes/ir-spec-check-m3/src docs/notes/ownership-v1/src docs/notes/ownership-m4 docs/notes/m5-t2a-redesign`.
  - `git grep -F 'census ok'` and `git grep -e '--census'` over the trees named in F30.
- **The runs** (`taskset -c 8,10`).
  - `build/rvpf12/main` (`git archive` of `main` `65d2403ab`, committed): the `own.py` plant, `bash tests/fixtures/review/M4-T16c/run.sh .`, then `git checkout --`.
  - `build/rvpf12/snap` (round 12's snapshot, CLI installed): the `BlockLifter.java` plant, `bash tests/fixtures/review/M3-T1a/run.sh .`, then `git checkout --`.
  - The files involved: `cmp` against `git show main:<path>` (current `main`, `adbc50cc4`).
