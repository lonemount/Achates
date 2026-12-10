status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 14 (scoped)

**Recommendation (the person decides, `agents/reviewer.md`).** I recommend rejection, on the text alone. The round-14 amendment and M8-T5ab resolve my round-13 F29, F30 and O1 to O4, and F31 for the case it named. Each changed sentence that cites code is true of `main`'s code, line for line. Three changed sentences still say more, or less, than `main` holds. That is the class of the person's round-14 rule: state what a guarantee needs and no more, and scope a rule as the package already scopes it.
- **F32.** M8-T5ab gives the one-way rule a new scope, "the tracked files outside the record trees". That scope is wider than the package's, "the code trees the census reads", because the census reads no `*.md`. On `main`, tracked `*.md` files outside the record trees give direct Lake commands: `lean/AchatesProof/README.md` 5 and `RUNBOOK.md` 1237, for two. Owner: the builder.
- **F33.** Section 1's new clause says "a set may compile or run one as its oracle". In `make gate`, `M4-T4b`'s step runs `docs/notes/ownership-m4/gen.py` as an input generator, not as its oracle. This is shown by run. Owner: M8-T5b.
- **F34.** The version line's new sentence says sections 1 and 5 drop every count and enumeration that no guarantee rests on, "the callers that reach Lake through the script" among them. Section 1 still enumerates those callers, together with "three projects' tests". Owner: M8-T5b.

None of the three moves a guarantee, a check, a schema or a statement. Each repair is a few words, listed below. All three are text: F32 is two comment and doc lines on `main`; F33 and F34 are one clause each of the package. Under step 14e, a finding of round 14 is the person's ("Needs the person" 24).

**Scope (plan/M8-tasks.md, "Order", 14e).**
- The branch is `M8-T5` at `10d5a970e`, and `main` is at `1420746ee`.
- The change since round 13:
  - `git diff a31281d40 -- docs/promise/` on the branch: `proof-templates.md` lines 3, 16 and 130 only;
  - `git diff adbc50cc4..main -- scripts/lake.sh docs/proof-regression.md`, which is M8-T5ab: `lake.sh` 16 to 21 and the doc's row at line 13.
- Since round 13, `main` changed four files: `STATUS.md`, one note (not opened), M8-T5ab's doc row, and `scripts/lake.sh`'s comment lines (`git diff --stat adbc50cc4 main`). So round 13's reading of the unchanged code holds.
- The lines of `main`'s code that 14d lists:
  - `scripts/check-proof-statements.sh` 76 and 190 to 196;
  - `scripts/scan_sources.lean` 38 to 80 and 112;
  - `scripts/lake.sh` 36 to 90 (the census header) and 625 to 631, 984 to 992 (the ok line's `echo` and the self-test's comparison);
  - for the one changed sentence that cites it, `build-logic/…/JavaModulePlugin.java` 107 to 124.
- Where a changed sentence makes a claim about all of `main` (F32's "tracked files", F33's sets), I checked it by grep over `main` and read only the matching lines.

**Disclosures.**
- The precondition read of `STATUS.md` showed M8-T7's round-14 line, "approved", and the first words of its sub-line ("Round-13 worker invariant and entry-call distinction retained").
- The session's context listed recent commit subjects. Among them were `10d5a970e` ("M8: review: M8-T7 round 14") and the plan commit `34d69de28`. That plan commit's subject states the round-14 rule, M8-T5ab's opening and "the kept enumerations named with their reason". F34 is about the package's text, which names no such reason.
- I opened no review file but my round 13, and no note's text.
- For F33, I planted one line in a copy of `docs/notes/ownership-m4/gen.py` and read only the traceback. The copy is round 12's snapshot. Its 244 files of the sets involved and of `docs/notes/ownership-m4/` are byte for byte `main`'s (checked with `cmp`), and the copy was restored afterwards (`git status` clean).

## 1. Round 13's findings and observations

- **F29 (the "two sets" count): resolved.**
  - The clause has no count and no names now. The version line's thirteenth-amendment paragraph drops its "(two sets, in a step of a tier, …)".
  - "That run is the set's, after the tier's first step" is true of `main`. `make gate`'s review steps come after its first step, `scripts/lake.sh --check`. `make deep` runs `M5-T2a --deep` on a copy made after its first step.
  - The new qualifier "as its oracle" is F33.
- **F30 (the ok line's pin): resolved.**
  - The new text is "pinned byte for byte by the census's self-test (`scripts/lake.sh --self-test`)".
  - On `main`, the census prints the ok line at `scripts/lake.sh` 631 (`echo`). The self-test compares its whole output, standard error included (`2>&1`), with that line for a two-of-four plant (984 to 992). `git grep -F 'census ok'` finds no other holder of the line.
- **F31 (the header and doc row on "every Lake command of this repository"): resolved for its case, with a new gap (F32).**
  - M8-T5ab's sentences now begin "The rule is one way outside the record trees (docs/, plan/ and tests/fixtures/review/, which the census below lints)". The doc's row begins "The one way Lake runs on a checkout from the tracked files outside the record trees (…)".
  - `tests/fixtures/review/M0-T6/run.sh` is in a record tree, so its starts after its check line are outside the sentence's scope. The three trees named are the census's (`lake.sh` 40, 589).
  - The new scope is "the tracked files outside them", though, not the package's "the code trees the census reads". See F32.
- **O1 (the two `--root`s): resolved.**
  - Section 1 now says the workers read "the files of the tree `--root` names, which the scan judges", and run "with the parent's binary, environment and build, which the parent's check covered". The header now says "the parent's environment and build".
  - This is true of `main`. The child enters `dir` (`scan_sources.lean` 62). It reads only the suite's and the group's files from its standard input (`S` and `F` lines, 53 to 60), and every suite file is in some group the scan judges. It loads the imports from the `LEAN_PATH` that `lake env` set for the parent (68 to 70).
- **O2 (the same script by the caller): resolved.**
  - Sections 1 and 5 cite `check-proof-statements.sh` line 196, "the same absolute path to `--run` and `--script`".
  - On `main`, line 196 passes `"$here/scripts/scan_sources.lean"` to both. `$here` is `cd … && pwd` at line 76, so it is absolute. The parent's Lake call is `--root "$here"`, the `<checkout>` of the text, and the scan's `--root "$root"` is the elided `…`.
- **O3 (the shell places): resolved.**
  - The list is gone: "the shell files of the code trees, which the census's shell rule reads".
  - The census's shell rule reads every `.sh` and `.bash` file, `Makefile`, `gradlew`, and every file whose `#!` names `sh`, `bash` or `dash`. Every extensionless shell file of the code trees on `main` carries such a line (`bin/achates`, `ops/*`, `scripts/hooks/*`).
  - The one shell text the rule does not read is `ops/image/Dockerfile`'s `RUN` lines. They hold no `lake` or `lean` (its only hit is a comment, line 2), so nothing moves.
- **O4 ("M8-T5z recorded as merged"): resolved.** The phrase is dropped.

## 2. New findings

### F32. M8-T5ab's scope, "the tracked files outside the record trees", holds `*.md` files that give direct Lake commands, which the census does not read

**The sentences** (on `main`, M8-T5ab):
- `scripts/lake.sh` 16 to 18: "The rule is one way outside the record trees (docs/, plan/ and tests/fixtures/review/, which the census below lints): every Lake command of the tracked files outside them is a call of this script, and every Lean command of them but two starts …".
- `docs/proof-regression.md` 13, the row of `scripts/lake.sh`: "The one way Lake runs on a checkout from the tracked files outside the record trees (…): every `lake` command of those files is a call of it, and every `lean` command of them but two starts …".

**What `main` holds.**
- The census reads every tracked file "but every *.md (prose)" (`lake.sh` 38; the code at 626 is `git ls-files -z -- . ':(exclude)*.md'`). It also skips the data kinds (68).
- So the package scopes its rule as "the one way the code trees the census reads run Lake", while M8-T5ab's scope also takes in every `*.md` and data file outside `docs/`, `plan/` and `tests/fixtures/review/`.
- Among those `*.md` files, these give a Lake or Lean command that is no call of the script (by grep of `main`):
  - `lean/AchatesProof/README.md` 5: "Build all checks with `env -C lean lake build AchatesProof`." This is a direct `lake build` on the checkout, with no check before it.
  - `RUNBOOK.md` 1237: `ops/sh -t C2-S3 bash -c 'make proofs && (cd lean && lake env lean ../scripts/print_axioms.lean) && …'`. This is a command the operator runs as written on the `C2-S3` worktree. Its `lake env lean` is direct, though `make proofs` before it checks the tree.
  - `lean/Spikes/README.md` 10: `cd lean && lake env lean Spikes/<file>.lean`.
  - `demo/java-to-lean/README.md` 33 and 199: `cd demo/java-to-lean/proofs && lake build`, and `lake env lean Rejected.lean`.

**Scenario.**
- Plant a `lean/lakefile.lean` in a checkout, and follow `lean/AchatesProof/README.md` 5.
- Lake reads the planted file and runs it. No check runs first, and `--census` passes on the tree, since it reads no `*.md`.
- Taken at its word, the header says every Lake command of that tracked file is a call of the script.
- Under the header's own vocabulary, a `*.md` file "runs nothing" (68). On that reading the sentence is true, but then it rests on a reading it does not state where the rule is stated. That is the round-14 rule's case: neither the exception named nor the sentence scoped as the package scopes it.

**What holds.**
- No tier runs these commands.
- The package claims nothing of them: its scope is the code trees the census reads.
- So no guarantee moves.

**Repair (comment and doc lines only).** Do one of these:
- Scope both sentences as the package does: "… every Lake command of the files the census reads outside them (every tracked file but *.md and the data kinds) …".
- Or name the case where the rule is stated: "…; a *.md file is prose the census does not read, and a command it gives a reader is the reader's".

**Owner:** the builder (M8-T5ab's sentences).

### F33. "a set may compile or run one as its oracle": `make gate` runs the notes' generator `gen.py` as an input generator

**The sentence** (section 1, the paragraph on the trees, new at round 14):
> the programs under `docs/notes/` (the builders' and architects' measurements; most only a reader runs, and a set may compile or run one as its oracle in a step of a tier: that run is the set's, after the tier's first step (…))

**What `main` holds.**
- `make gate` runs `tests/fixtures/review/M4-T4b/run.sh` as its step `review fixtures: M4-T4b`. Its lines 75 to 77 run `review/M3-T4a/tools/objdocs.py … random "$nrand"`, with `nrand=30` (300 under `--deep`).
- `objdocs.py` 54 to 59 is `import gen` (`docs/notes/ownership-m4/gen.py`), then `gen.gen_doc(20261006 + i)` for each document.
- These documents are inputs of the set's check 1 (`… 30 random …`) and check 7 ("the generator's random documents: every accepted method's bridge lines against the IR's heap semantics"). The generator makes them; the checks judge them against other readings.
- The same generator makes the random documents of three more gate steps:
  - `M4-T2b` (`tools/judge2b.py` 189 to 190, "7. random documents", 60 in the gate);
  - `M4-T16c` (`tools/judge16.py` 203, `run.sh` 73 to 74);
  - `M4-T16d` (`tools/judge16d.py` 431, `run.sh` 54 to 56).

**Scenario, by run.**
- I added one line at the end of the copy's `docs/notes/ownership-m4/gen.py`: `raise RuntimeError("M8_T5_R14_NOTES_GENERATOR_RAN docs/notes/ownership-m4/gen.py")`. Then I ran `bash tests/fixtures/review/M4-T4b/run.sh .`.
- Unplanted, the step exits 0 in 21 s (`ok   2 random documents, 287 bridge lines equal the heap interpreter's`).
- Planted, it exits 1:
  - the traceback runs `objdocs.py, line 54, in main` → `gen.py, line 601` → `RuntimeError: M8_T5_R14_NOTES_GENERATOR_RAN …`;
  - then come `FAIL review/M3-T4a/tools/objdocs.py`, `FAIL the documents of M4: … got 'objects same 160, …'` and `FAIL check 7 ran on fewer than two documents (0)`.
- So a gate step's pass rests on a notes program that the set runs, but not as its oracle. A reader who asks "does a tier run a program of `docs/notes/` other than as a set's oracle?" gets "no" from the text, and `M4-T4b`'s step does so on every `make gate`.

**What holds.** The run is the set's, and comes after the tier's first step: `M4-T4b/run.sh` 41 is its check line. No guarantee rests on the qualifier.

**Repair (text only).** Drop "as its oracle": "… and a set may compile or run one in a step of a tier: that run is the set's, after the tier's first step (…)".

**Owner:** M8-T5b.

### F34. The version line says the callers that reach Lake through the script were dropped; section 1 still enumerates them

**The sentence** (the version line, line 3, new at round 14):
> sections 1 and 5 drop every count, list and enumeration of sets, files or places that no guarantee rests on (the sets that run a program of `docs/notes/`, the shell files of the code trees, the files M8-T5w gave a line, the callers that reach Lake through the script) and scope what remains …

**What the package holds.**
- The changed sentence "Of the one way: …" in section 1 (line 16) keeps an enumeration:
  > … as a call of it (`<root>/scripts/lake.sh --root <root> -C <dir> …`, `root` the checkout whose `lean/` the run reads: the CLI's `LeanBuild`, reached by the `conformance`, `diff`, `counterexample`, `eval-corpus` and `mutation-tool` commands and by `make mutate` and `make corpus`; the conformance harness's build command and version line; the differential run's toolchain identity; the mutation runner's version check and its K trees; the tests of `frontend/cli`), `frontend/emit`'s test helper builds the same line by the same rule, and the Gradle convention plugin's version line for three projects' tests calls the script by its path.
- These are callers that reach Lake through the script, plus a count ("three projects"). The guarantee the sentence states is that every Java start of Lake builds its command line in `LakeRoute` as a call of the script, and it holds whatever the list holds.
- The list is true of `main` as far as it goes. `JavaModulePlugin.java` 107 names `:frontend:cli`, `:frontend:conformance` and `:frontend:emit`, and the rest keeps round 9's reading. The package gives no reason it is kept.

**Scenario.**
- A reader checks the package against its version line. They find "the callers that reach Lake through the script" listed as dropped, then find section 1 enumerating them, down to the CLI's five commands and two `make` targets.
- Either the version line's "every" is wrong, or a guarantee rests on the list that the package does not name.
- If a sixth CLI command reaches `LeanBuild` on `main`, the list goes stale and no check notices. That is the staleness the person's rule removes.

**Repair (text only).** Do one of these:
- Drop the enumeration and the count: "… as a call of it (`<root>/scripts/lake.sh --root <root> -C <dir> …`, `root` the checkout whose `lean/` the run reads), `frontend/emit`'s test helper builds the same line by the same rule, and the Gradle convention plugin's version line calls the script by its path".
- Or narrow the version line to the four enumerations it names, and say there why section 1 keeps this one.

**Owner:** M8-T5b.

## 3. What held, and what I tried that did not break it

- **The parent's call** (section 1; section 5, line 130), "line 196: `scripts/lake.sh --root <checkout> env lean --run <checkout>/scripts/scan_sources.lean … --script <checkout>/scripts/scan_sources.lean`": this matches `main`'s 195 to 196 word for word, after the check and after line 193's `lake build AchatesProof` through the script.
- **The worker's start** is unchanged at `scan_sources.lean` 112: `IO.appPath`, `--run`, `script`, `--root`, `dir`, `--child`, and no `env`. The child's reads are as O1 says:
  - `importClosure` reads only the headers of suite files (`lean/AchatesProof/Scan.lean` 328 to 335, "No suite module is imported or elaborated");
  - `scanFile` reads the file it judges (394 to 400);
  - the environment is made from the non-suite imports alone, so no suite file's build product is loaded.
- **The ok line's meaning** is unchanged since round 13. Its pin is the self-test alone (F30).
- **The record trees' scope:** the census header (40, 589) and M8-T5ab's parenthesis name the same three trees.
- **Line 37's dropped parenthesis**, "(itself, the CLI, Gradle, `make`, the emitter's test helper)": the sentence left, "A file that reaches Lake only through a call of the script starts nothing the census reads and needs no line …", is true as round 13 read it.
- **The record of M8-T5w** loses "in 40 `run.sh` and 16 tools". Nothing rests on the count.
- **The version line's thirteenth-amendment paragraph** now records "section 1 says what runs the programs under `docs/notes/`", which matches round 13's change.
- **Section 5's other counts** ("the Gradle tests of three projects", "the two tasks merged") record the reviewers' runs. They are unchanged since round 13 and keep its reading; I did not treat them as F34's case.
- **The shell rule:** I looked for code-tree shell files the shell rule does not read (`*.mk`, other shells, YAML, `Dockerfile`, extensionless files without `#!`). There are none that start Lake or Lean (O3).

## 4. Observations (not findings)

- **O1. The `*.md` files in F32 are the builders' and the operator's.**
  - `RUNBOOK.md` is the operator's text, under the governance rules, and `lean/AchatesProof/README.md` is trusted code's.
  - F32's repair touches only M8-T5ab's two sentences. It asks nothing of those files. Whether `lean/AchatesProof/README.md` 5 should name the script (`bash scripts/lake.sh build AchatesProof`) is the builder-trusted's to decide, outside this package.

## Appendix: probes (under `build/rvpf14/` and round 12's snapshot, not committed)

- `build/rvpf14/promise.wdiff`, `old*.txt`/`new*.txt`, `d16.txt`: the sentence-level diff of lines 3, 16 and 130 against `a31281d40`.
- `build/rvpf14/md-hits.txt`, `nonmd-files.txt`, `notes-refs.txt`: the greps of `main` behind F32 and F33.
- `build/rvpf14/p1-base.txt` (exit 0, 21 s) and `p1-plant.txt` (exit 1): `M4-T4b/run.sh` in `build/rvpf12/snap`, without and with the one-line `gen.py` plant. The plant was restored with `git checkout -- docs/notes/ownership-m4/gen.py`.
