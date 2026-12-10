status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 10

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 10g), 2026-10-28, lane L1 (cores 8 and 10), nothing timed.
- Branch `M8-T5` is at `b7b8e2f00`. Since round 9 the package changed in `docs/promise/proof-templates.md` only: the version line and sections 1, 4 and 5 (`git diff d5bea5f2f HEAD -- docs/promise/`). No schema changed.
- `main` is at `de44c7e3d`. It holds M8-T5u (`checkBindings`, `moduleOf` and their tests), M8-T5v (the `verdict` record, the encoding and the two readers) and M8-T5w (the check lines in the sets).
  - `main` is not merged into `M8-T5`: step 10d has not run, and the merge base is `8110adfb8`, round 9's `main`.
  - So I read the mechanics from `main` (`git show main:<path>`, or `build/rvpf10/main`, a `git archive main`) and ran them on a snapshot of `main`.
- The prover branches are unchanged since round 2: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`. `M8-T5` is not merged into them.
- Precondition: the line "M8-T7 second opinion, promise final round 10" is in `STATUS.md`, and the tree was clean.

**Recommendation (the person decides):** do not approve v6 as amended yet. Three findings are open, F25 to F27. All three concern the round-10 sentence on the reviewers' sets and the trees the census does not read. None touches a statement, a template, the binding or the gate's verdict. Each has a text-only repair.

The binding repair holds, by reading and by run (section 4):
- `checkBindings` decides over exactly the declarations `verify` accepted, by `Name` and module.
- Every field of the listing is encoded, and both readers validate every field and refuse duplicates.
- On a snapshot of `main` with the three prover branches, `make proofs`'s script passes all nine steps: 39 modules, 24 declarations verified, `verdict bindings ok`, and 12 statements with 12 witnesses.
- Two planted binding faults are refused by name.

F24 is resolved for the sets M8-T5w listed: each set I ran by hand on a planted tree refused before Lake started. What stays open is at the edges of that sentence:
- **F25.** "Starts Lake or Lean" and "a tool that runs by itself" are undefined. On `main`, a self-starting tool that reaches Lake through the emitter's helper or the CLI has no check line. My run of one of them on a planted tree started Lake six times, one of them before the checkout's refusal.
- **F26.** The branch under review holds four sets of the second opinion that are not on `main`, and M8-T5w, cut from `main`, could not reach them. Three of the four start Lake directly with no check line, one of them a set the gate runs. My run of that set by hand started the planted toolchain's Lake.
- **F27.** `docs/notes/` holds programs that start Lake directly on the checkout. The text says the excluded trees hold nothing that runs as the repository's code but the sets. One of those programs elaborated the planted `lakefile.lean` when run by hand. Decision "M8-T5b", item 106, left `docs/notes/` out on a premise that `main` does not bear out.

**Disclosure.**
- The precondition read of `STATUS.md` printed M8-T7's round-10 line: its verdict (rejected) and its F1, "standalone `M8-T5t/tools/real-lake.sh` starts Lake on scratch cases before checking its root", with `tests/fixtures/review/M8-T7-r10/` reproducing it.
- F25 names the same file. I read and ran it myself (scenario below), but I knew its topic before I looked, and I say so.
- I did not open `M8-T7-r10`'s fixture beyond a grep of its `run.sh` for Lake starts (section 2, F26's census).
- I read no review of the package but my rounds 1 to 9, and no note. I did grep `docs/notes/` for programs that start Lake, and read one such program's first 30 lines before running it (F27).
- I read decision "M8-T5b", items 104 and 106, in `docs/decisions.md`, for the round's scope and the meaning of "a tool that starts by itself".

## 1. Earlier findings

| Finding | Resolution |
|---|---|
| **F24** (round 9: the gate runs every reviewers' set; 40 start Lake directly, unchecked when run by hand) | **Resolved for the sets M8-T5w listed; open at its edges (F25, F26).** See the details below the table. |
| r9 **O1** ("in one place, `achates.verify.LakeRoute`" left out the mutation runner's copy) | **Resolved.** Section 1 now names `RunCatalog.lakeRoute`, "which compiles without a class path, pinned equal by `MutationLakeRouteTest`". |
| r9 **O2** (the scan's children are Lean starts outside the script) | **Resolved.** Section 1 names them: `scripts/scan_sources.lean`, `IO.appPath` with `--run` and `--child`, which read no Lake configuration. `scan_sources.lean` is unchanged since round 9. |
| r9 **O3** (the models check's install comes from Gradle's state, a fourth store) | **Resolved.** Section 1's sentence names four stores, Gradle's state among them, and section 5 reads "the four stores … the `proofs` step and the models check's install reuse". |
| Earlier findings (F1 to F23) | Resolved by round 9. Nothing reopened: the code that held them is unchanged since round 9, or, for the listing and the readers, replaced by code I read in section 4. |

**F24 in detail.**
- On `main`, 41 `run.sh` files and 18 tools carry `bash "$root/scripts/lake.sh" --root "$root" --check || exit 1`. Six of the tools write `$repo`, `$top` or `$CO` for `$root`. In every one, only `set`, the argument loop and the root assignments come before it.
- I ran main's own census rule (`census_awk`, file by file) over every file of `tests/fixtures/review/` and `docs/notes/`. It refuses 90 files in 60 sets, and 26 files of `docs/notes/`.
  - 41 of the 60 sets have the line first in their `run.sh`. `M5-mutdeep-f2`, which has no `run.sh`, has it in the probes that hold its starts.
  - The other 18 sets' hits are words, not starts:
    - quoted `'lean'` keys and path elements of Python programs (`C1-S4`, `M3-T18`, `M3-T3c`, `M3-T4b`, `M5-F3a`, `M5-F4`, `M6-F1`, `M6-F1b`, `M6-F2`, `M6-F4`, `M6-F5`, `M6-F7`, `M6-G4`, `M6-G4-r`);
    - `M5-F3b-f2`'s stand-in `scripts/lake.sh`, which checks before its `exec`;
    - `M5-T10b`'s argument lists;
    - `M6-T3a/run.sh` 89, a Python heredoc;
    - `M8-T5t/run.sh` 32, an awk pattern. `M8-T5t`'s `tools/real-lake.sh` is not a census hit (F25).
- By a wider grep of my own, I found starts the census's forms miss: `fixed … lake build` and `ED … lake build` in `M5-mutdeep-f2/probes3.sh`, `probes4.sh` and `probes7r.sh`; `List.of("lake", …)` in `M2-T3b/tools/Emit.java`; `subprocess.run(['lake', …])` in `M4-F4/tools/emitrun.py`. Each is in a file that has the line, or is run by a `run.sh` that has it.
- By run on `build/rvpf10/plantT`, a full `git archive main`, committed:
  - With `lean/lakefile.lean` = `#check M8_T5_R10_LAKEFILE_READ`, I ran `bash tests/fixtures/review/<set>/run.sh .` for `M8-T5e`, `M2-T3b`, `M4-F4`, `M3-T2`, `M1-T4b`, `M8-T5u`, `M6-T2c` and `M3-D2spike`. Each printed one line, `lake: REFUSED, lean/lakefile.lean exists …`, and exited 1. None printed the plant's identifier.
  - With `lean/lean-toolchain` = `leanprover/lean4:v4.34.0` (an installed toolchain, so no download), `M0-T4`, `M3-T13a`, `M5-T2b`, `M8-T5i` and `M5-mutdeep-f2/probes4.sh .` each printed one line, `lake: REFUSED, lean/lean-toolchain differs from its copy …`, and exited 1.

## 2. New findings

### F25. "Every set, and every tool of a set that runs by itself, that starts Lake or Lean begins with the same check on its root": "starts" and "runs by itself" are undefined, and self-starting tools that reach Lake through the emitter's helper or the CLI have no line

**The sentences.**
- Section 1: "every set, and every tool of a set that runs by itself, that starts Lake or Lean begins with the same check on its root, `bash "$root/scripts/lake.sh" --root "$root" --check || exit 1`, before anything else runs, so that a set run by hand, outside a tier, refuses a planted configuration before Lake or Lean starts, as the tiers' first step does (a set that holds a plant by design keeps it and checks the tree it builds in)".
- Section 5: "of which every one that starts Lake or Lean, and every tool of one that runs by itself, begins with the script's check on its root, so that a set run by hand refuses a planted configuration before Lake starts".

**What is undefined.**
- The text does not say whether a set or tool "starts Lake" when Lake starts through the script's own call: the CLI (`bin/achates diff`, `conformance`), Gradle, `make`, or the emitter's test helper `LeanScratch`, all of which build `<root>/scripts/lake.sh --root <root> -C <dir> …`.
- It does not say what "a tool that runs by itself" is. Decision "M8-T5b", item 106, defines it ("a `tools/*.sh`, a `probes*.sh`, a program a reader runs on its own with its own root argument"), and it gives `M8-T5t`'s `tools/real-lake.sh` "through the script" as an example of a set with plants by design. The promise text carries neither definition.
- M8-T5w's listing, as `main` shows it, reads "starts" as "a line of the file itself starts `lake` or `lean`" (the census's forms, plus the forms above found by reading). Every set and tool with the line has such a line. No file that reaches Lake only through the script's call has the line.

**What `main` holds.** These tools run by themselves by item 106's definition, start Lake by the second reading, and have no check line:
- `tests/fixtures/review/M8-T5t/tools/real-lake.sh`: executable, its own usage line `tools/real-lake.sh [<repo root>]`, "not part of run.sh: it starts the pinned toolchain". It starts the real Lake through `LeanScratch` on scratch plants, and on the checkout's `lean/` as a control.
- `tests/fixtures/review/M5-mutdeep-f2/probes5.sh`: executable, "`probes5.sh [repo root] [section ...]` … one cold Lean build of lean/ (section suite)", through `achates diff --root "$R"` at line 183.
- `tests/fixtures/review/M5-mutdeep-f2/probes13r.sh`: `bin/achates conformance --root "$R"` at line 150.
- `M5-T8-f1/probes.sh`, `probes2.sh` and `probes3r.sh` (Gradle); `M5-t0warm/tools/demo.sh` (Gradle); `M8-T5j/tools/audit-internal-name.sh` (`make proofs`, on a tree it builds).
- Four `run.sh` files reach Lake only through `achates diff`: `M3-T6`, `M4-T3b`, `M5-T2c` and `M6-T6-act`.

**Scenario** (by run; `build/rvpf10/plantT` with the planted `lean/lakefile.lean`; `TMPDIR` under `build/`): `bash tests/fixtures/review/M8-T5t/tools/real-lake.sh .` exits 1, the tool's "not reproduced". Its 19 lines, in order:
- Nine routes refused by `LakeRoute` before Lake starts (F1, F2, `F4.escape`).
- `F4.quote.build with the real lake: … built, output [✔ [2/4] Built Main …` — Lake ran, on a scratch package.
- `the checkout's lean/ with the real lake: exit 1, out [], err one line, lake: REFUSED, lean/lakefile.lean exists`.
- `F3.relative.query` (exit 0), then `F3.relative.build`, `F3.proc-cwd.query`, `F3.proc-cwd.build` and `F4.proc-cwd-up.build` — Lake ran five more times.
- F5's locale line, then its two routes, refused.

So, run by hand on a tree with a planted configuration, the tool started Lake once before the checkout's refusal and five times after it. "Refuses a planted configuration before Lake or Lean starts" is false as written.

**What holds.**
- The planted file was not read. Every Lake start of these tools is a call of a `scripts/lake.sh` (the checkout's, or a scratch copy's) that checks the tree it names. The scratch trees hold copies of the checkout's three files and their pinned copies, and no `lakefile.lean`.
- In a tier, the tier's first step comes first. The gate's verdict is not affected.

**Repair (the person chooses).**
- (a) **Text (M8-T5b).**
  - Say what the line covers: "every file of a set (its `run.sh`, a `tools/*.sh`, a `probes*.sh`, a program a reader runs on its own with a root argument) a line of which starts `lake` or `lean` itself".
  - Add: "a set or tool that reaches Lake only through a call of the script (the CLI, Gradle, `make`, the emitter's test helper) relies on that call's check of the tree it names, which refuses a planted configuration of that tree before Lake starts there; such a tool may start Lake on scratch trees of its own before it reaches the checkout".
- (b) **The sets (the reviewer).** The line as the first command of `M8-T5t/tools/real-lake.sh`, `M5-mutdeep-f2/probes5.sh` and `probes13r.sh`, and of the others above, then the text says "every set and tool that starts Lake by any route".

**Owner:** M8-T5b for (a); the reviewer for (b) (`tests/fixtures/review/**`).

### F26. The same sentence on the branch under review: four sets of the second opinion that are not on `main` were outside M8-T5w, and three of them start Lake directly with no check line

**The sentence.** As F25. Section 1 also gives the measurement behind it: "92 files in 63 of 162 sets, 42 of them a set's `run.sh`".

**What the branch holds.**
- `M8-T5` has 163 directories under `tests/fixtures/review/`, and `main` has 155. Nine are on the branch only: the second opinion's `M8-T7-r2` to `M8-T7-r10`.
- Decision "M8-T5b", item 106, measured "in the checkout" (162 sets, the branch's). M8-T5w was cut "from `main`" (10c), so it could not edit them. Step 10d brings `main` into `M8-T5` and adds nothing to these sets.
- By main's census rule and my grep, read only for their Lake starts:
  - `M8-T7-r6/run.sh` is a set the gate runs. Line 15 is `cp "$root/lean/lean-toolchain" "$work/lean/"`, and line 30 is `env -C "$work/lean" lake build ProofRegression`, through elan's proxy. It has no check line.
  - `M8-T7-r3/reproduce.py` is executable, with "Run: … reproduce.py [repo]". It runs `['lake', 'build', …]` (line 53) and `['lake', 'env', 'lean', …]` (line 57) in `lean/` of a `git archive main`, with no check.
  - `M8-T7-r2/reproduce.py` runs `["lake", "build", "AchatesProof", "ProofRegression"]` (line 47), `["lake", "env", "lean", …]` (75, 99) and `["lake", "build", …]` (98) in a snapshot's `lean/`, with no check.
    - Item 106 counts `M8-T7-r2` among the noise of one reading ("a quoted `'lean'` key"). The census's hit there is noise (line 35); the four lines above are starts.
  - `M8-T7-r8`'s hit is a shell function named `lake`, not a start. `r4` and `r5` reach Lake only through the scripts (`proofs.sh`, `check-proof-statements.sh`), and `r7` through the gate's own functions (item 106). `r9` and `r10` have the line first.
- `M8-T7-r2`, `r3` and `r4` have no `run.sh`. The text defines the sets as `tests/fixtures/review/*/run.sh` and their tools. Whether a directory of the tree without a `run.sh` is a set is undefined: M8-T5w gave the line to `M5-mutdeep-f2`'s probes, also a directory without one.

**Scenario** (by run). `build/rvpf10/plantT` (`main`) plus `tests/fixtures/review/M8-T7-r6` from the branch (`git archive HEAD tests/fixtures/review/M8-T7-r6`), which is the tree `main` will have once `M8-T5` merges:
- Unplanted, `bash tests/fixtures/review/M8-T7-r6/run.sh .` gives exit 0 and `M8-T7-r6: ok (the linked source is refused before the suite build)`.
- With `lean/lean-toolchain` = `leanprover/lean4:v4.0.0` (installed), `bash scripts/lake.sh --check` gives `lake: REFUSED, lean/lean-toolchain differs from its copy …` and exit 1.
- The set gives exit 2 with:
  - `error: no such file or directory (error code: 2)`
  - `  file: ./lakefile.lean`
  - `M8-T7-r6: setup failed: the Lake control must build`

  v4.0.0's Lake, the planted toolchain's, started (it reads only `lakefile.lean`), and nothing checked first.

**What holds.**
- In a tier, the gate's first step checks the checkout before this step copies its `lean-toolchain`. The gate's verdict is not affected.
- `r2` and `r3` build in archives of committed refs, not in the working tree. A plant in the checkout's working tree does not reach them; a plant committed to `main` would.

**Repair.**
- (a) **The sets (the reviewer of the second opinion's sets, before `M8-T5` merges).** The line first in `M8-T7-r6/run.sh` (it copies the checkout's `lean-toolchain`), and in `M8-T7-r2/reproduce.py` and `M8-T7-r3/reproduce.py`. For the last two, check the root first and then the archive they build in (`scripts/lake.sh --root <archive> --check`: the archive holds `lean/AchatesProof/BuildConfig/`).
- (b) **Text (M8-T5b), in any case.**
  - Say that the rule holds for the sets on `main` after M8-T5w, and that a set added since carries the line by its author's hand and the reviewer's reading, no check enforcing it.
  - Say what a directory without a `run.sh` is.
  - Restate the measurement as `main`'s. On `main` after M8-T5w, main's census rule gives 90 files in 60 of 155 sets, plus 26 files of `docs/notes/` (F27).
- (c) **Optional (builder).** A census rule for `tests/fixtures/review/`: a file a line of which starts `lake` or `lean` is refused unless the check line comes first.

**Owner:** the reviewer for (a); M8-T5b for (b); the builder of M8-T5s's census line for (c).

### F27. "The excluded trees hold nothing that runs as the repository's code, but the reviewers' sets": `docs/notes/` holds programs that start Lake directly on the checkout, which nothing checks

**The sentences.**
- Section 1: "that no other line of the code trees starts Lake or Lean, and that the excluded trees hold nothing that runs as the repository's code, but the reviewers' sets named above, each checking first, is the reviewer's reading".
- Section 5: "that the trees the census does not read (`docs/`, `plan/`, `tests/fixtures/`, `conformance/cases/`, `*.md`) hold nothing that runs as the repository's code but the reviewers' sets".

**What `main` holds.**
- Main's census rule refuses 26 files under `docs/notes/`. Among them are programs that start Lake directly in the checkout's `lean/`:
  - `docs/notes/m8-t5h/enumerate.sh` 17 and `docs/notes/m8-t5k/options.sh` 11: `env -C "$here/lean" lake env lean --print-prefix`.
  - `docs/notes/m8-t5s/identities.sh` 14: `cd lean && lake --version`.
  - `docs/notes/m6-t4a-text-check.py` 121: `["lake", "env", "lean", …]`, `cwd="lean"`.
  - `docs/notes/m8-t5m/past-the-scan.sh` 19 and `docs/notes/m6-t1e-item4b/run-b03.py` 11: `lake build` on trees they make.
  - Six of the 26 files are executable, among them `enumerate.sh`, `options.sh`, `past-the-scan.sh` and `identities.sh`.
- No set runs any of them. Decision "M8-T5b", item 106, left `docs/notes/` as it is because "one of those programs starts Lake, `docs/notes/m6-t4a-text-check.py` 121 …, run by `M6-T4a`'s `run.sh` after its first line, so the calling set's check covers it".
  - On `main`, `M6-T4a/run.sh` has no check line and does not run that program. The set names it only in `tools/merge/renumber.py`'s table of headings and in `expected/merge.txt`.
  - So the program is standalone, like the others.
- "Runs as the repository's code" is undefined:
  - Round 9's F24 counted the sets because the gate runs them. Nothing runs these programs.
  - They are what a reader runs by hand to reproduce a note's measurement, the same position as "a set run by hand", which the text now covers.

**Scenario** (by run, `build/rvpf10/plantT` with the planted `lean/lakefile.lean`). `bash docs/notes/m8-t5h/enumerate.sh` exits 1 with:
- `info: [root]: lakefile.lean and lakefile.toml are both present; using lakefile.lean`
- `error: …/plantT/lean/lakefile.lean:1:7: Unknown identifier 'M8_T5_R10_LAKEFILE_READ'`
- `error: …/plantT/lean/lakefile.lean: package configuration has errors`

Lake read and elaborated the planted file, and nothing refused it first. This is round 9's scenario, in a tree the round-10 text still describes as holding nothing of the kind.

**What holds.** No tier, step or set runs these programs, and the gate's verdict is not affected.

**Repair (the person chooses).**
- (a) **Text (M8-T5b).** Section 1 and section 5's item add: "`docs/notes/` also holds the programs of the builders' and architects' measurements, some of which start Lake or Lean directly on the checkout (for example `m8-t5h/enumerate.sh`); no tier, step or set runs them; run by hand they are unchecked, and their output is a note's record, no evidence of the package". Correct item 106's premise about `M6-T4a`.
- (b) **The programs (their authors).** The line first in each program of `docs/notes/` that starts Lake or Lean (about a dozen), then the sentence as it stands. `docs/notes/` is not the reviewer's path.

**Owner:** M8-T5b for (a); the builders and architects whose notes they are for (b).

## 3. The provers' statements against the amended templates

- No schema changed in round 10, and the prover branches are unchanged since round 2 (`git diff main...M8-T3x -- lean/ProofRegression/`: files added only; the root `lean/ProofRegression.lean` untouched on all three).
- I built the snapshot from `build/rvpf10/plantT`, adding:
  - the three branches' `lean/ProofRegression/` (`git archive M8-T3x lean/ProofRegression`);
  - `M8-T5`'s `docs/promise/proof-templates.md` as the doc;
  - `cp -a lean/.lake` (untracked: main's `.gitignore`).

  Then I committed it, ran `./gradlew -q :frontend:cli:installDist` (25 s), and ran `ACHATES_CLI=$PWD/bin/achates bash scripts/proofs.sh` (wall 49.7 s, CPU 51.5 s user).
- Result: exit 0, `proofs: ok`, all nine steps:
  - the scan admitted the suite;
  - `proof-models: ok (9 model(s) match the emitter)`;
  - the values matched the doc;
  - the listing's header: `39 modules, 536 declarations, 379 without a source range left out, 4 axioms left to the audit, 24 verified, 0 refused, 0 bindings refused; 2379 declarations of the library audited`, then `verdict bindings ok`, one record;
  - `audit-axioms: ok` (2915 declarations; the native list is M8-T3b's certificate axioms);
  - `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`.
- The twelve witnesses are each in their statement's module, under the plain names `achatesWitness` and `achatesWitness_1`. So each statement's type is its template's schema at its tag's holes, as `verify` recomputes it, with its fingerprint the doc's and its witness bound in Lean. Nothing on a prover branch needs a session 10 (10e).

## 4. What held, and what I tried that did not break it

- **`checkBindings` and `moduleOf` (M8-T5u).**
  - `moduleOf` is `env.getModuleIdxFor?`, then the module's name, or the main module for none.
  - `checkBindings env verified` gives each statement among `verified` a witness among `verified` whose tag's `theoremName` equals it as a `Name`, of the same `moduleOf`. It gives each witness among `verified` a statement among `verified` with the template tag and the same module. It returns the failures in input order. The decision uses no text: printed names occur only in the reasons.
  - `verify` refuses a declaration with both tags, so a statement cannot be its own witness.
  - `TemplateBindingModuleChecks` builds witnesses in another module than their statements, two of them under names holding a tab or a newline, and pins both directions and the order of failures.
- **The listing (M8-T5v).**
  - `check_statements.lean` collects `verifiedNames` in the same loop that calls `verify`, from the suite's declarations only, and calls `checkBindings` over that array.
  - It prints one `refused` record for each failure and one `verdict` record.
  - Every record goes through `record`, which applies `enc` to every field after the kind. `enc` maps each UTF-8 byte from 0x20 to 0x7E other than `%` to itself, and every other byte to `%XX` (uppercase hex), so it is injective and emits no tab or newline. The `# left out` names go through `enc` too.
  - On the snapshot, `«…»` names appear as `%C2%AB…%C2%BB`.
- **The readers.**
  - `decide` and `audit` validate every field (`^([ -$&-~]|%[0-9A-F][0-9A-F])*$`, with a non-canonical `%XX` refused).
  - `decide` refuses as unreadable a second record of a kind for one declaration, a second `verdict`, a `module` record of an unnamed declaration, a comment that is no header, and a missing `verdict`. It refuses on every `refused` record and on a verdict that is not `ok`. It decides the template and the fingerprint of each `statement` record against the doc.
  - `audit` refuses two `type` records of one axiom and a repeated pair.
  - Both self-tests pass (`audit-axioms self-test: ok`, `check-proof-statements self-test: ok`).
  - My hand-made listings, cut from the snapshot's listing:
    - no `verdict`: exit 2, "the listing has no verdict record";
    - two `verdict` records: exit 2;
    - `%41` in a name: exit 2, "field 2 is not an encoded field";
    - a second `statement … - -` for one declaration: exit 2;
    - one fingerprint digit changed: exit 1, "its fingerprint … differs from the doc's".
- **The binding by run.** The probes add or edit one suite file of the snapshot (`bash scripts/check-proof-statements.sh` from the snapshot's root), and their only effect is a refusal line:
  - **P1.** `lean/ProofRegression/ProbeR10W.lean` imports `ProofRegression.GcdRec` and declares `achates_witness funCorrect ProofRegression.GcdRec.gcd_correct 12#32, 18#32`. Exit 1: "`REFUSED, ProofRegression.ProbeR10W.achatesWitness: witness … names ProofRegression.GcdRec.gcd_correct, which is no verified statement of its module`", and the listing's `verdict bindings refused`.
  - **P2.** P1, with `GcdRec`'s own witness line removed. Exit 1, with that refusal and "`theorem ProofRegression.GcdRec.gcd_correct has no witness: no verified declaration of its module carries achates_witness_of …`".
  - Both files restored, and the plant removed, after each.
- **The code trees.**
  - `scripts/lake.sh`, `scripts/gate.sh`, `scripts/proof-suite.sh`, `scripts/scan_sources.lean`, `lean/AchatesProof/Scan.lean`, `lean/AchatesProof/BuildConfig/` and every file under `frontend/`, `mutation/` and `build-logic/` are unchanged since round 9's `main` (`git diff --stat 8110adfb8 main`). So round 9's reading of the preflight, the census, `LakeRoute` with its callers, the tiers' first two steps, `proofs_tree` and the walk stands.
  - The changed scripts add no Lake or Lean start outside the script (a grep of their added lines). `bash scripts/lake.sh --census` on the snapshot gives `lake: census ok`.
  - `ScanTest` imports the two new test modules, and the library builds in `make proofs`'s step 1.
- **Section 4 (the witness).** The amended sentence states what `main` does: the proof by `decide` at the build, and the binding by `checkBindings` in the check's Lean step, the shell refusing on the verdict.
- **Vacuous instances.** Nothing new: no schema or rule of `verify` changed. Section 5's list of trivial and weak instances stands.

## 5. Observations (not findings)

- **O1. "Reads no `witness` or `module` record for a decision".**
  - `decide` does decide on both kinds: a second one for a declaration, and a `module` record of a declaration that no `statement` or `witness` record names, are unreadable (exit 2).
  - Each can only refuse, and the binding decision reads neither, so the property holds.
  - Suggestion (optional; M8-T5b): "for the binding decision; the reader validates them and refuses a malformed, duplicate or orphan one".
- **O2. The "until they merge" clauses.**
  - Sections 1, 4 and 5 still describe `main` before M8-T5u, M8-T5v and M8-T5w ("until they merge, `main` decides the witness and module rules in the shell …"; "until it merges, the sets are unchecked by hand"). All three are on `main` (`de44c7e3d`), and step 10d is still to run.
  - The conditionals read correctly, but stale. Recording the merges as section 1 does for M8-T5s and M8-T5t ("merged 2026-10-28") would make the text say what the approved tree does.
- **O3. Probe effects.** Every probe above changed the meaning of nothing outside `build/rvpf10/`. Each plant was a one-line `#check` (a build error) or a toolchain name. The planted trees were restored after each run (`lake.sh --check` silent).

## Appendix: probes (all under `build/rvpf10/`, not committed)

- `main/`: `git archive main`. `tools/census-files.sh <snapshot>`: main's `census_awk`, file by file, over `tests/fixtures/review/` and `docs/notes/`; output `census-hits.tsv` (116 lines).
- `wide-lake.txt`, `wide-lean.txt`, `nocheck.txt`, `indirect.txt`: the wider greps (perl) of section 1, F25 and F26.
- `plantT/`: `git archive main`, then `git init`, `git add -A`, commit `abfbf73`; later the three prover branches' `lean/ProofRegression/`, `M8-T5`'s doc and `lean/.lake`. Plants:
  - `lean/lakefile.lean` = `#check M8_T5_R10_LAKEFILE_READ`;
  - `lean/lean-toolchain` = `leanprover/lean4:v4.34.0` or `v4.0.0`;
  - each restored from `lean-toolchain.orig`.
- `reallake-planted.txt`: F25's run, `bash tests/fixtures/review/M8-T5t/tools/real-lake.sh .` (19 lines, exit 1).
- `proofs.log`: section 3's run. `p1.log`, `p2.log`: the binding probes. `dec/`: the hand-made listings.
- Lane L1; nothing timed. The one timing above is a record, not a check.
