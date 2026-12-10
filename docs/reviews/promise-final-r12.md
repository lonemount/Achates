status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 12

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 12e), 2026-10-28, lane L1 (cores 8 and 10), nothing timed.
- Branch `M8-T5` is at `f31740584`. Since my round 10 (`b7b8e2f00`), the package changed in `docs/promise/proof-templates.md` only: the version line and sections 1 and 5, by round 11's amendment and round 12's narrowing. No schema changed, and the four fingerprints stand (step 4 of `make proofs` passes, below).
- `main` is at `65d2403ab`. It holds M8-T5x and M8-T5y, which `M8-T5` merged at `f692796de`, and M8-T5z, which `M8-T5` has not merged: step 12b has not run, and the merge base is `c7c8ca8c0`.
  - M8-T5z changes comment lines only. No non-comment line of `scripts/lake.sh` or `scripts/gate.sh` differs between `c7c8ca8c0` and `main`.
  - Since round 10's `main` (`de44c7e3d`), `main`'s code changed in `scripts/lake.sh` (M8-T5y's census, M8-T5z's comments) and in one comment of `scripts/gate.sh`. Nothing under `lean/`, no other script, and nothing of `frontend/`, `mutation/` or `build-logic/` changed.
  - So I read the mechanics from `main` (`build/rvpf12/main`, a `git archive main`, committed in a repository of its own) and ran them there and on a combined snapshot (below).
- The prover branches are `M8-T3a` `8e92b7ce0`, `M8-T3b` `75354cd00` and `M8-T3c` `fff71ecd6`. `lean/ProofRegression/` is unchanged on all three since round 10. Each branch's review set gained the check line (M8-T5x, item 5: `ca69038e5`, `fbf88034f`, `7831ba2b6`).
- Precondition: the line "M8-T7 second opinion, promise final round 12" is in `STATUS.md`, and the tree was clean.

**Recommendation (the person decides):** do not approve v6 as amended yet. One finding is open, F28, and it is text only.
- F28 is one clause of section 1, written at round 11, which I did not review. It says no tier, step or set runs the programs under `docs/notes/`. On `main`, sets do run them, among them a step of `make gate` and a step of `make deep`. Decision "M8-T5b", item 113, which wrote the sentence, says so too.
- No check, schema, statement or guarantee depends on the clause. Its repair is one clause, owned by M8-T5b. With it, I find nothing else open.

Everything else holds, by reading and by run:
- **The narrowing.** The text now claims of the record trees only what `main` enforces: the lint for the listed forms, and nothing of a program run by hand. F28 is the one exception, a description of what runs, not a claim of a check.
- **The census.**
  - On `main` it gives `ok` with 69 files that check first. On the branch it gives `ok` with 73, and on `main` + `M8-T5` + the three prover branches `ok` with 76.
  - Its self-test passes.
  - Every round-10 scenario I planted is refused: a set or a notes program without its line, and a start before the line.
- **The code trees.** My grep finds no Lake or Lean start in them outside the script, except the two that section 1 names.
- **The routes.** Three routes of the round-8 probe each refuse a planted `lean/lakefile.lean` before Lake starts.
- **The proofs.** `make proofs`'s script passes all nine steps on the combined snapshot, with `verdict bindings ok` and 12 statements with 12 witnesses.
- **Earlier findings.** Every finding of my round 10 and the second opinion's round 11 is resolved (section 1).

**Disclosure.**
- The precondition read of `STATUS.md` printed M8-T7's round-12 line. It gave the verdict (rejected) and its F1 headline, "the code-tree scanner starts Lean workers directly by `IO.appPath`, outside the universal wrapper-route sentence".
  - My O1 is about the same lines. I read and weighed them myself, and I give my reasons for an observation rather than a finding. But I knew the topic first, and I say so.
- I read the second opinion's round-11 findings (F1 to F4), as the brief allows, and no other review of theirs.
- I read decision "M8-T5b": round 12, items 117 to 124, and round 11, item 113 (F27's premise and F28).
- I opened no note for its prose. To test item 113's statement, I grepped seven programs under `docs/notes/` that sets run, for `lake` and a quoted `lean`.
- I grepped the sets for two things only: runs of `docs/notes/` programs (F28), and plants written into the checkout's `lean/` (sentence on plants, section 4). I did no other reading of the record trees.

## 1. Earlier findings

| Finding | Resolution |
|---|---|
| **F25** (round 10: "starts Lake or Lean" and "a tool that runs by itself" undefined; `M8-T5t/tools/real-lake.sh` reached Lake through the CLI before its checkout's refusal) | **Resolved.** Section 1 now defines it: "'Starts Lake or Lean' is what the census reads: a line of the file that names `lake` or `lean` as the program of a process, in the forms its header lists for the file's kind". "Runs by itself" is gone (0 hits). A file that reaches Lake only through a call of the script "starts nothing the census reads and needs no line", with `real-lake.sh` named. On `main`, that tool now carries the line as its first command (line 10). The package claims nothing of a run by hand. |
| **F26** (round 10: four sets of the second opinion, on the branch only, outside M8-T5w; three started Lake directly with no line) | **Resolved.** M8-T5x, item 5 (`da49de787`), put the lines in `M8-T7-r2`/`r3`'s `reproduce.py` and in `r6`/`r8`'s `run.sh`. The census on the branch gives `ok` with 73 files. On the combined tree it gives `ok` with 76. Planted without its line (`M8-T7-r6/run.sh`, `M8-T7-r2/reproduce.py`) or with a start before it, each is refused (P1 to P3). |
| **F27** (round 10: programs under `docs/notes/` start Lake on the checkout; the text said the excluded trees hold nothing that runs as the repository's code) | **Resolved in the package, as the person chose: the programs got the line (M8-T5y), and the text narrowed.** Section 1 calls the rule a lint and claims nothing of a program run by hand, "its output a note's record". `docs/notes/m8-t5h/enumerate.sh` is refused when planted without its line or with a start before it (P4, P5). Item 113 corrected item 106's premise in the decision record. But the clause that round 11 wrote in its place says no tier, step or set runs the notes' programs: F28. |
| r10 **O1** ("reads no `witness` or `module` record for a decision") | **Resolved.** Sections 1 and 5 now read "(it validates them, and refuses a malformed, duplicate or orphan one)". |
| r10 **O2** (stale "until they merge" clauses) | **Resolved.** No section holds one now; the phrase is left only in the version line's history. M8-T5u, v, w, x and y are recorded as merged. |
| r10 **O3** (probe effects) | Nothing to resolve. The same holds this round (section 5, O5). |
| Second opinion r11 **F1** (`docs/notes/value-bridge*/mutate.py` start `/cache/elan/bin/lake` with no check) | **Resolved by the narrowing.** Section 1 states the limit by its form: "a path to the binary, `/cache/elan/bin/lake`". The package claims nothing of a program run by hand from the record trees. The code is as `main` has it (item 118). |
| Second opinion r11 **F2** (`run_cases.py` checks its checkout, then starts Lake in `--runtime <dir>`) | **Resolved by the narrowing.** The limit is stated: "a tree the caller names, `--runtime <dir>`". |
| Second opinion r11 **F3** (`bash() { :; }` before the check line replaces the check) | **Resolved by the narrowing.** The limit is stated: "a function that replaces a command, `bash() { :; }` before the line". When the gate runs a set, the tier's first step has already checked the same checkout, and no set's prelude can skip that step. |
| Second opinion r11 **F4** (the three prover sets outside the rule) | **Resolved.** Details below the table. |
| Earlier findings (F1 to F24) | Resolved by round 10. Nothing reopened: the code that held them is unchanged since round 10 (`git diff de44c7e3d main` touches `scripts/lake.sh` and one comment of `scripts/gate.sh` only). |

**F4 of the second opinion, in detail.**
- On each prover branch, the set's first command is now the check line.
- On the combined tree, the census gives `ok`, and each set exits 0:
  - `M8-T3a review: ok (583 JVM results from the four theorems, 4 statements pinned)`;
  - `M8-T3b review: ok`;
  - `M8-T3c review: ok`.
- With a planted `lean/lakefile.lean`, each set prints the one refusal line and exits 1. None prints the plant's identifier.
- With its line removed, each set is refused by the census at its first start (P7: lines 39, 40 and 33).

## 2. New finding

### F28. "the programs under `docs/notes/` (the builders' and architects' measurements, which no tier, step or set runs; …)": sets run programs of `docs/notes/`, two of them in steps of `make gate` and `make deep`

**The sentence** (section 1, the paragraph on the trees; the clause is round 11's):
> The reviewers' sets (…), the programs under `docs/notes/` (the builders' and architects' measurements, which no tier, step or set runs; `docs/notes/m8-t5h/enumerate.sh` for one) and the records under `docs/reviews/` and `docs/runs/` are code a reader runs by hand.

**What `main` holds.**
- **`make gate` runs `tests/fixtures/review/M3-T3c/run.sh`** as a review step.
  - Its lines 86 to 89 compile two programs of the notes into its tools: `docs/notes/ir-spec-check-m3/src/achates/lift/Json.java` and `docs/notes/ownership-v1/src/achates/lift/OwnCheck.java`.
  - Line 91 runs them: `judge() { java … -cp "$tmp/tools" achates.lift.Manifests3c "$@"; }`.
  - So the prototype checker of `docs/notes/ownership-v1` is the set's oracle, and the step's pass rests on it.
- **`make deep` runs `bash "$run" --deep .`** for each set whose `run.sh` has `--deep` (`scripts/gate.sh` 1243 to 1244).
  - `M5-T2a/run.sh` sets `note="$root/docs/notes/m5-t2a-redesign"` (line 70). Under `--deep`, lines 553 to 554 run `java … "$note/GClosure.java" --ids …`.
  - `GClosure.java` is on `main`, with a `main` method at line 263.
- **`M5-mutdeep-f2`** (a set without a `run.sh`) runs notes programs from its probes:
  - `bash docs/notes/m5-mutdeep-f2-r10/p26.sh` (`probes10r.sh` 72);
  - `java docs/notes/m5-mutdeep-f2-r9/KeyCode.java` (`probes9r.sh` 40, `probes10r.sh` 44);
  - `LayeredProbe.java` and `Provenance10.java` of the same notes.
- **The decision that wrote the clause says so itself.** Decision "M8-T5b", round 11, item 113: "the seven sets that run programs of `docs/notes/` (`C1-S5-f1`, `M3-T3c`, `M3-T4a`, `M4-T4b`, `M5-T2a`, `M5-mutdeep-f2`, `M6-T4a`) run none that starts Lake or Lean".

**Scenario.**
- A reader of section 1 who takes the clause at its word puts every program under `docs/notes/` outside what `main` runs, and so outside the gate's verdict.
- On `main`, change a line of `docs/notes/ownership-v1/src/achates/lift/OwnCheck.java`. `make gate`'s step `review fixtures: M3-T3c`, run on that tree, judges by the changed checker, and its pass or failure moves with it.
- Change a line of `docs/notes/m5-t2a-redesign/GClosure.java`, and `make deep`'s `M5-T2a --deep` step moves the same way.
- The text says no tier or step runs either program.
- This matters for round 12 in particular: the narrowing draws its line between "what `main` runs" (the package's guarantees) and "a program run by hand" (no evidence) partly through this sentence.

**What holds.**
- None of the notes programs that a set runs starts Lake or Lean:
  - item 113 says so;
  - my grep of the seven programs named above finds no `lake`, and one quoted `"lean"`, a configuration string (`Provenance10.java` 64, the leanId of a `Diff.Config`).
- So the part of the guarantee the narrowing rests on is untouched: when the gate runs a set and what it calls, Lake reads only the checkout the tier's first step checked, or trees the text claims nothing of.
- No check, schema or statement depends on the clause. The error is in what the text says `main` runs.

**Repair (text only).**
- Replace "which no tier, step or set runs" with what `main` holds. For example: "most of which only a reader runs. Seven sets run some of them (decision 'M8-T5b', round 11, item 113), none that starts Lake or Lean; a set's run of one is the set's, after the tier's first step when the gate runs the set".
- Or drop the clause, so the sentence describes the trees without saying what runs them.
- Section 5 asks for no reading of the record trees, so it needs no change.

**Owner:** M8-T5b.

## 3. The provers' statements against the amended templates

- `git diff --stat <round-10 head> <head> -- lean/ProofRegression lean/ProofRegression.lean` is empty on all three branches, and no schema changed. So round 10's reading of each statement against its template stands. (The heads at round 10 were `9d034924e`, `132a3b71e` and `c8f261e6e`.)
- **By run.** The combined snapshot is `build/rvpf12/snap`: `git archive` of `M8-T5`, plus `main`'s `scripts/lake.sh`, `scripts/gate.sh` and `docs/proof-regression.md`, plus each branch's `lean/ProofRegression/` and its set, committed in a repository of its own. On it, I ran `./gradlew -q :frontend:cli:installDist` (27 s), then `ACHATES_CLI=$PWD/bin/achates bash scripts/proofs.sh` (exit 0, 28 s). The nine steps:
  - step 0 passes;
  - `scan_sources: 39 files admitted`;
  - `proof-models: ok (9 model(s) match the emitter)`;
  - the schemas' values pass against the doc;
  - the listing has `verdict	bindings	ok` and 24 `statement`/`witness` records;
  - `audit-axioms: 2915 declarations audited`, `ok`, with `bv_decide`'s certificate axioms admitted by name and type;
  - `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`;
  - `proofs: ok`.

## 4. What held, and what I tried that did not break it

- **M8-T5z.**
  - Only comment lines changed (a diff of the non-comment lines is empty), and `scripts/lake.sh --self-test` gives `all ok`.
  - The text matches section 1's lint:
    - the usage line ("in the listed forms … a lint");
    - the header's new sentence (the four forms, "the package claims nothing of one");
    - the line on what a start after the check line runs ("not read and not claimed");
    - the ok-line definition ("'check first' in the ok line means that and no more");
    - `gate.sh`'s comment;
    - `docs/proof-regression.md`'s added sentence.
- **The census against the text.** The section 1 sentences on the check line, "starts Lake or Lean", the kinds and the allowed entries restate the header: the shell and Python check lines, the prelude words, the forms by kind, the four literal forms, the record trees' Python and Lean forms, a `.patch` or `.diff` there as a record, `*.md` and the data kinds not read, and the three allowed entries. I found no difference.
- **The census by run.**
  - It gives `ok` on `main` (69 files of the record trees check first), on the branch (73) and on the combined tree (76).
  - P1 to P7 on the combined tree are each refused with exit 1, naming the start's line and the first command's. The control passes.
    - P1 and P2: `M8-T7-r6/run.sh` without its line, then with a start before it.
    - P3: `M8-T7-r2/reproduce.py` without its line.
    - P4 and P5: `docs/notes/m8-t5h/enumerate.sh` without its line, then with a start before it.
    - P6: `mktemp` before `M8-T5e`'s line.
    - P7: the three prover sets without their lines.
- **The tiers' first two steps.** These are `scripts/gate.sh` 759 to 760 (`tier_t0`) and 1300 to 1301 (`tier_gate`), pinned by the gate's self-test (2724 to 2728). Their code is unchanged since round 10, so round 10's reading of `proofs_tree`, `pk()` and the step tests stands.
- **The Lake route.** It is unchanged since round 9. On the snapshot with `lean/lakefile.lean` = `#check M8_T5_R12_LAKEFILE_READ`, three routes of the round-8 probe each printed `lake: REFUSED, lean/lakefile.lean exists …` and never the plant's identifier:
  - `bin/achates mutation-tool --root <snap> build AchatesExec` (exit 2);
  - `make mutate` (exit 2, `RunCatalog: pinned Lake version disagrees: lake: REFUSED …`);
  - `bash demo/java-to-lean/run.sh` (exit 1).
  - After each, the plant was removed and `scripts/lake.sh --check` was silent.
- **My grep over the code trees** covered the 20,914 tracked files outside `docs/`, `plan/` and `tests/fixtures/review/`.
  - **Shell files.** There are 67, by extension or `#!`. Every non-comment `lake` or `lean` word in them is one of: a call of the script; the gate's arrays `lake_exec` and `lake_all`, which are calls of it; a stand-in (`build-generated.sh` 251, the gate's poison `PATH`); a step label; a CLI subcommand (`achates lean`, `fixtures lean`); or a path.
  - **Java, Kotlin and Gradle.**
    - Every process start whose command names Lake is built by `LakeRoute.command` or `RunCatalog.lakeRoute`, or is the Gradle plugin's script line.
    - The `"lean"` literals are directories, keys or subcommands.
    - `MutationToolCommand`'s `env lean <file>` goes through `LeanBuild`, and so through `LakeRoute`.
    - `Harness`'s `buildCommand` is a test-only override.
    - No `.gradle` file starts a process with a single-quoted `lake`.
  - **Lean.** There is one process start: `scripts/scan_sources.lean` 112, `IO.appPath` with `--run … --child`, the scan's children, which section 1 names.
  - **Other languages.** The only process start is the containers' Go (`apparmor_parser`).
  - **The fixtures, cases and corpora** hold no process start at all.
  - **Data kinds.** No code-tree file has a `#!` line under an extension the census reads as data.
  - So no line of the code trees starts Lake or Lean other than through the script, except the two that section 1 names (O1).
- **The sentence on plants** ("writes it after the check, in a tree of its own"). A grep of the sets for a configuration file written into the checkout's `lean/` finds none. Each hit copies from the checkout into a tree of the set's own.
- **Unchanged since round 10:** the binding, the listing, the readers, the scan, the pins, the suite's definition and `proofs.sh`. I re-read no code there; round 10's reading and the run in section 3 stand.
- **Vacuous instances.** No schema or rule of `verify` changed. Section 5's list of trivial and weak instances stands.

## 5. Observations (not findings)

- **O1. The "one way" sentences and the two exceptions.** Three sentences are each contradicted on `main`, read alone, by one of two exceptions that section 1 itself names in the same paragraph.
  - **The sentences.**
    - "`scripts/lake.sh` is the one way the code trees the census reads run Lake or Lean, on any route".
    - "every `lake` and `lean` command of the shell code (…) is a call of it".
    - Section 5's reading: "that no line there, in a spelling or form the header does not list, starts `lake` or `lean` otherwise than through the script".
  - **The two exceptions.**
    - `scripts/gate-probe.sh`'s `"$lean"`, an allowed entry.
    - `scripts/scan_sources.lean` 112's `IO.appPath` children ("A Lean run the script started may start the running `lean` binary again itself").
  - **Why I do not count it as a finding.**
    - Both exceptions are stated, and section 5's reading cites section 1.
    - Neither reads a Lake configuration:
      - the probe runs the toolchain's binary under `env -i` on its own `Probe.lean`;
      - the children are the running binary, started with `--run` after the script's check, with the parent's `LEAN_PATH`, and no elan proxy reads `lean-toolchain` for them.
    - So no guarantee moves.
  - **Suggestion (M8-T5b, optional).** In section 5's reading: "otherwise than through the script, or as the two exceptions section 1 names".
  - **Disclosure.** M8-T7's round-12 headline (above) is about the same lines, and the second opinion weighs them as a finding. The person decides.
- **O2. "those four places".**
  - Section 1's route sentence reads "every `lake` and `lean` command of the shell code (those four places, `demo/`, `mutation/`, a spike's script)". Since round 10, nothing before it names four places. Round 9's text named the census's scope then: `Makefile`, `scripts/`, `ops/`, `bin/`. I missed this at round 10.
  - Suggestion: name them, or write "every shell file of the code trees".
- **O3. The census's ok line.**
  - On `main`, the ok line still reads "no lake or lean command in the code trees outside scripts/lake.sh". That is wider than the narrowed text, which says the listed forms only, and an allowed entry runs `"$lean"`.
  - M8-T5z's brief kept every output byte for byte, and the usage line now says "in the listed forms". Owner: the builder, if the pinned outputs ever change.
- **O4. The version line.** It says the summary gives "each finding of rounds 1 to 8". The rounds now number 12. I did not open the summary (the brief forbids it), so I do not judge what it holds.
- **O5. Probe effects.** Every plant was one of: a one-line `#check` in `lean/lakefile.lean`; a `sed` of one line in a tracked file of a committed copy, restored after the census ran; or the removal of a check line. All were under `build/rvpf12/`. After each run the copies were restored: the census gives `ok` again, and `scripts/lake.sh --check` is silent.

## Appendix: probes (all under `build/rvpf12/`, not committed)

- `main/`: `git archive main`, then `git init`, `add` and `commit`. Here `scripts/lake.sh --census` (`census-main.txt`) and `--self-test` (`selftest-lake.txt`) ran.
- `snap/`: the combined tree of section 3. `cp -a lean/.lake` from the worktree, then the Gradle install (`gradle-snap.txt`), `scripts/proofs.sh` (`proofs-snap.txt`), the three prover sets (`set-M8-T3{a,b,c}.txt`), the plants and the routes.
- `tools/plants.sh <snap>`: P1 to P7 and the control. Each plant is applied with `sed -i`, the census runs, and the file is restored. Output in `plants.txt`.
- The code-tree lists are `codefiles.txt`, `shfiles.txt`, `jfiles.txt` and `fixfiles.txt`. `sh-words.txt` holds the non-comment `lake` and `lean` words of the shell files.
