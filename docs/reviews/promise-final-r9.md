status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 9

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 9g), 2026-10-28, lane L1 (cores 8 and 10), nothing timed.
- Branch `M8-T5` is at `d5bea5f2f`.
- `main` is at `8110adfb8`, and it holds M8-T5r, M8-T5s and M8-T5t. It is not merged into `M8-T5`: step 9d has not run, and the merge base is still `2b9a07bde`. So I read the mechanics from `main` (`git show main:<path>`) and ran them on a snapshot.
- The prover branches are unchanged since round 2: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`. `M8-T5` is not merged into them.
- Precondition: the line "M8-T7 second opinion, promise final round 9" is in `STATUS.md` (it reads "rejected"), and the tree was clean.

**Recommendation (the person decides):** do not approve v6 as amended yet. One finding is open, F24. Round 9's sentence says `scripts/lake.sh` is the one way the repository's code runs Lake or Lean, "on any route, in a tier or outside one". Section 5 then makes it the reviewer's reading that the trees the census does not read "hold nothing that runs as the repository's code".
- That holds for every tree the census reads. I confirmed it by reading and by run.
- It does not hold for `tests/fixtures/review/`. The gate runs all 152 of its sets as steps, and 40 of their `run.sh` files start `lake` directly. One of them, run by hand on a tree with a planted `lean/lakefile.lean`, made Lake read and elaborate that file.
- The gate's verdict is not affected, because every tier checks the configuration first. So the claim is wider than the mechanism, round 9's class again.
- F24 needs no schema change and affects no statement.

Everything else round 8 left open is resolved: F23 for the code trees, O1, O2, and F21's leftover heading. On the snapshot `make proofs` passes all nine steps (39 files, 9 models, 12 statements and 12 witnesses, audit ok).

**Disclosure.** The precondition read of `STATUS.md` printed M8-T7's round-9 line:
- its verdict, rejected;
- its F1 (builder, the listing/check boundary): "a quoted witness name containing tabs/newlines becomes additional listing records, so a theorem with `pre := False` passes without a witness", with a fixture under `tests/fixtures/review/M8-T7-r9/` that reproduces on `main` `8110adfb8`.

I did not open that fixture or M8-T7's review, and I did not examine its topic. F24 is about who starts Lake, not about the listing. I found it with my own grep, which section 5 asks for. I read no other review of the package and no note.

## 1. Earlier findings

| Finding | Resolution |
|---|---|
| **F23** (the CLI and the Gradle build ran Lake outside `scripts/lake.sh`) | **Resolved for the code trees; for one tree the census does not read, see F24.** By reading `main`:<br>• `LeanBuild.operation` (`frontend/cli/.../LeanBuild.java:113`), `Harness` (132 and 415; the CLI's call passes `List.of()`, so no second build) and `Fingerprints` (60) build `LakeRoute.command(LakeRoute.rootOf(lean), dir, args)`, which is `<root>/scripts/lake.sh --root <root> -C <dir> …` (`frontend/verify/.../LakeRoute.java`).<br>• The mutation runner's version line (`RunCatalog.java:240`) and its K trees (`KSteps.java:150`) use `RunCatalog.lakeRoute` (5511), the same line (O1).<br>• `frontend/emit`'s `LeanScratch` (61-65) builds the line itself.<br>• `JavaModulePlugin.java:113-118` runs `bash <root>/scripts/lake.sh --root <root> --version`.<br>• The demo (233, 312, 394), the spike (`lean/Spikes/d3attr/run.sh:14`) and `mutation/test-reads.sh:49` call the script.<br>• My grep over every file the census reads found no other start of `lake` or `lean`, in any spelling, beyond O2. It covered the shell files by command word, the Java, Kotlin and Gradle process starts by their program argument, the data files by the word, and the Lean, Python and Go files by their process calls.<br>**By run** (round 8's probe, on a full `git archive main` with `main`'s CLI built there and `lean/lakefile.lean` = `#check M8_T5_R9_LAKEFILE_READ`), each of these is refused by `lake: REFUSED, lean/lakefile.lean exists …` before Lake starts, and the marker appears in none of their outputs:<br>• `bin/achates mutation-tool --root . build AchatesExec`;<br>• `mutation-tool --check`;<br>• `conformance --vectors`;<br>• `make mutate` (`RunCatalog: pinned Lake version disagrees: lake: REFUSED, …`);<br>• the demo, at its step 5;<br>• `./gradlew :frontend:emit:test --tests achates.emit.ConstantsRunTest` (6 failed, each on that line).<br>`make corpus` stops earlier on this host (the corpus jars are not fetched), before any Lake call. Control, on the unplanted tree: `mutation-tool --check` ran Lean (`Unknown identifier M8_T5_R9_CONTROL`). |
| r8 **O1** (the stores the merge gate reuses) | **Resolved.** Section 1 names the three stores and states the assumption for check 6. `scripts/proofs.sh` 84-94 (the listing and its key) is unchanged. A smaller remark is O3. |
| r8 **O2** (the walk's clauses) | **Resolved.** The text says "ASCII letters", has the newline clause, and puts the name refusal in the walk. `main`'s `_lean_walk` (`scripts/proof-suite.sh` 74-112) refuses a non-module `.lean` path itself, judged in the C locale. **By run** on the snapshot with `lean/ProofRegression/foo-bar.lean`:<br>• `proof-models.sh --check` alone exits 2 with the walk's line (`… is no module name: …`) and "no model was checked";<br>• `suite_files` and `suite_data` exit 1;<br>• `proof-suite.sh --self-test` passes. |
| F21's leftover (the audit's heading) | **Resolved.** `audit-axioms.sh` prints "native (bv_decide's certificate axioms, by name and type)". Its self-test and the gate's label say the same. |
| F1–F22 | Resolved in earlier rounds, and nothing reopens them. On `main`, `Templates.lean`, `Scan.lean`, `BuildConfig/`, `scripts/scan_sources.lean`, `scripts/check_statements.lean`, `scripts/check-proof-statements.sh` and `scripts/proofs.sh` have not changed since round 8 (`git diff 2b9a07bde 8110adfb8`). |

## 2. New finding

### F24. "The trees the census does not read … hold nothing that runs as the repository's code": the gate runs every reviewers' set as a step, and 40 of them start Lake directly

**The sentences.**
- Section 1: "`scripts/lake.sh` is the one way the repository's code runs Lake or Lean, on any route, in a tier or outside one".
- Section 1, on the census: "it reads every tracked regular file but those under `docs/`, `plan/`, `tests/fixtures/` and `conformance/cases/` and every `*.md` (prose; fixtures, goldens and cases, inputs the tools read; the reviewers' sets, records of forms and plants by design)". Later: "that no other line of the code trees starts Lake or Lean, and that the excluded trees hold nothing that runs as the repository's code, is the reviewer's reading, not the census's".
- Section 5, the reviewer's reading: "that the trees the census does not read (`docs/`, `plan/`, `tests/fixtures/`, `conformance/cases/`, `*.md`) hold nothing that runs as the repository's code".

**What `main` holds.**
- **The gate runs the sets.** `scripts/gate.sh:792` lists every `tests/fixtures/review/*/run.sh`, and `review_begin` (1054-1061) runs each as `bash "$run" .` in the checkout, one step per set. The deep tier also runs each set in a scratch copy of the checkout (`review_scratch`, 1129) and runs `run.sh --deep` (1244). `tier_t0`'s own comment (757-758) counts "the copies the review sets make" among what runs after the check.
- **The sets start Lake directly.** I ran the census's own rules (the `census_awk` program of `main`'s `scripts/lake.sh`, file by file) over the 152 sets:
  - 88 files in 59 sets have a line the shell rule would refuse, and 40 of those files are a set's `run.sh`. For example:
    - `M8-T5e/run.sh:51`: `( cd "$root/lean" && lake build AchatesProof )`;
    - `M3-S1/run.sh:216`: `( cd "$root/lean" && lake build AchatesExec AchatesProof )`;
    - `M1-T3/run.sh:26`: `lean_run() { ( cd "$root/lean" && lake env lean "$@" ); }`;
    - `M0-T3b`, `M1-T6`, `M2-T3b`, `M3-D2spike` and `M3-T13a`, the same form in `$root/lean`.
  - The sets' tools do the same, for example `M8-T5e/tools/survey4.sh:75`.
  - Some sets also run programs from `docs/notes/`, for example `M5-mutdeep-f2/probes10r.sh:44` (`java docs/notes/m5-mutdeep-f2-r9/KeyCode.java …`). So `docs/` holds code that runs too.
- **Nothing checks them outside a tier.** A set is a script of its own: run by hand (`bash tests/fixtures/review/<set>/run.sh .`, as a reviewer runs a set), it starts Lake without `scripts/lake.sh --check`.

**Scenario** (`build/rvpf9/plantT`: a full `git archive main` with `lean/lakefile.lean` = `#check M8_T5_R9_LAKEFILE_READ`; the only effect is a build error):
- `bash scripts/lake.sh --check` gives `lake: REFUSED, lean/lakefile.lean exists …`, exit 1.
- `bash tests/fixtures/review/M8-T5e/run.sh .` gives exit 1 with:
  - `info: [root]: lakefile.lean and lakefile.toml are both present; using lakefile.lean`;
  - `error: …/plantT/lean/lakefile.lean:1:7: Unknown identifier 'M8_T5_R9_LAKEFILE_READ'`;
  - `package configuration has errors`.

  Lake read and elaborated the planted file, and nothing refused it first.

**What holds, and why this is still a finding.**
- Inside a tier, the preflight is the first step on the same checkout, and round 8's run showed that a refusal runs nothing else. The deep tier copies the checkout only after that check. So the gate's verdict, the suite's build and check 6 are not affected.
- The text promises more: "the repository's code … on any route, in a tier or outside one". It calls the sets "records of forms and plants by design". And it makes "hold nothing that runs as the repository's code" an item of the reviewer's reading, which fails on `main`: the gate runs 152 sets from that tree.
- This is the class of round 9's rule, a sentence that claims more than the mechanism on `main` enforces. It is the same shape as F23 (Lake started outside the script, unchecked outside a tier), in a tree that F23's repair left out of the census by design.

**Repair (the person chooses).**
- (a) **Text only (M8-T5b).**
  - Section 1 says the one way holds for the code trees the census reads.
  - The reviewers' sets are code the gate runs as its review steps: `tests/fixtures/review/*/run.sh`, their tools, and the `docs/notes/` programs some of them call. They start Lake and Lean directly. In a tier this happens after its preflight on the same checkout (in the deep tier, on a copy made after it). Run by hand, outside a tier, they are unchecked, and what they produce there is no evidence of the package.
  - Section 5's item reads "hold nothing that runs as the repository's code but the reviewers' sets, which the gate runs after its first step".
- (b) **Code, then text.** Each set's Lake and Lean starts go through `scripts/lake.sh`, or each `run.sh` starts with `scripts/lake.sh --root "$root" --check`. The census then also reads the sets' scripts by the shell rule, with the files that hold plants by design named as allowed entries or kept as data. The sets are the reviewer's paths (`agents/paths.toml`) and the census is a builder's, so (b) is a reviewer task over about 40 sets plus a builder task.
- (c) **A check line per set, and text.** Each of the 40 sets' `run.sh` (and each tool that starts Lake by itself) starts with `bash "$root/scripts/lake.sh" --root "$root" --check || exit 1`. That is the reviewer's task, with no rerouting of each call and no change to the census. Section 1 then names the sets as code the gate runs, which check the configuration first when run by hand too, and which the census does not read.

**Owner:** M8-T5b for the text. For (b), the reviewer for the sets and the builder of M8-T5s's line for the census.

## 3. The provers' statements against the amended templates

Round 9 changed no schema. Since round 8 the diff touches `proof-templates.md` lines 3, 16 and 130 only, and no fenced `template=` block. The other four promise files are unchanged since round 2. The three prover branches are unchanged.

On the snapshot (`main` `8110adfb8` + the three branches' `lean/ProofRegression` + `M8-T5`'s `proof-templates.md`), `ACHATES_CLI=<snapshot>/bin/achates bash scripts/proofs.sh` passes all nine steps in 26 s wall:
- step 0, the configuration;
- `scan_sources: 39 files admitted`;
- `proof-models: ok (9 model(s) match the emitter)`;
- `audit-axioms: 2894 declarations audited`, 48 native declarations, ok;
- `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`.

My reading of rounds 2 to 8, each statement against its template, stands: each command's statement is its template's schema at holes that pass, recomputed by `verify`. Section 5's list of trivial and weak instances is unchanged. It is still complete for what the mechanics admit, apart from M8-T7's open F1, disclosed above and not examined by me.

## 4. What held, and what I tried that did not break it

- **The preflight and the tiers.** `main`'s preflight reads as section 1 states: (a) `lean` is a directory and no link, and `lean/lakefile.lean` has no entry of any kind; (b) for each of the three files, the file and its copy are regular, not links, and equal under `cmp -s`; (c) nothing under `lean/.lake` is tracked. It now runs on the tree `--root` names. `tier_t0` and `tier_gate` start with `--check`, then `--census`, then the first build (`gate.sh` 759-761 and 1300-1303). The step tests that pin this (2727-2728) and the plant runs (2734-2829) are unchanged since round 8. `scripts/lake.sh --self-test` gives "all ok".
- **The census on `main`.** It passes on `main` and on the snapshot. Its scope, kinds, forms and allowed entries are as section 1 states:
  - the scope is `git ls-files` minus `docs`, `plan`, `tests/fixtures`, `conformance/cases` and `*.md`, then `-f`;
  - the kinds come from `kind_of`;
  - the forms are those of `literal_hit` (a)-(d) and the shell rule;
  - the allowed entries are `allowed()` (two lines) and `gate-probe.sh`'s absolute `lean`.

  No tracked file of the scope has an unlisted extension and a `#!` line, so no shell script there is read as data. The data-kind files that hold the word (the `lake-reports` record, `.gitignore`, manifests, `catalog.toml`, `paths.toml`) run nothing. I did not look for spellings that evade the census (round 8's topic of M8-T7). The text now says such spellings pass, and section 5 makes the rest the reviewer's own grep (above, and F24).
- **`LakeRoute`.** `rootOf` takes the real path of the Lean directory, requires its last component to be `lean`, and refuses a path with a character outside printable ASCII, a quote or a backslash. The root is that path's parent, so a test's `tmp/lean` link resolves to the checkout that Lake reads. `command` refuses a root without a regular `scripts/lake.sh`.
- **The walk.** By run of `main`'s `_lean_module_path` (in the C locale), with `Ok_1.lean` as the control, which it admits:
  - `.lean`, `.Foo.lean`, `A.B.lean`, `foo-bar/X.lean` and `1x.lean` are refused;
  - `Δ.lean` is refused (ASCII only, as stated);
  - a name holding a newline is refused by `_lean_walk` whatever its kind (by reading, and the self-test's case).
- **The stores.** `make proofs` reuses only the listing and its key. Lake reuses `lean/.lake`, and the gate's memo store holds a pass under `proofs_tree`'s key, which includes the install key. These are the three section 1 names (O3 adds one remark).
- **Vacuous instances.** Nothing new: no schema changed.

## 5. Observations (not findings)

- **O1. "Every Java start of Lake builds its command line in one place, `achates.verify.LakeRoute`".**
  - The mutation runner's two starts that section 1 lists inside that parenthesis, the version check and the K trees, are built by `RunCatalog.lakeRoute` (`mutation/RunCatalog.java:5511`). That is a copy, because `mutation/` compiles without a class path, and `MutationLakeRouteTest` pins the two equal. `scripts/lake.sh`'s header says so.
  - The property holds: each is a call of the script.
  - Suggestion (optional; M8-T5b): "in one place, `achates.verify.LakeRoute`, and its copy `RunCatalog.lakeRoute`, pinned equal by a test".
- **O2. The scan's children are Lean starts that do not go through the script.**
  - `scripts/scan_sources.lean:112` spawns `IO.appPath` (the toolchain's `lean` binary) with `--run <script> --root <dir> --child`, one process per import group. The census's rule for `.lean` files, a quoted `"lake"` or `"lean"`, cannot see it.
  - It is harmless:
    - it is a child of a Lean run that the script started after its check (`check-proof-statements.sh:193`, `lake.sh --root "$here" env lean --run …`);
    - it is the same binary, not elan's proxy, so `lean-toolchain` is not read again;
    - with `--run` it reads no Lake configuration.
  - Suggestion (optional): "the repository's code starts Lake or Lean only through the script (a Lean run of the script may start its own binary again: the scan's children)".
- **O3. The models check's emitter is also a store.**
  - Step 3 of `make proofs` runs `bin/achates`, the install that the gate's install step builds. Gradle builds it from its own state in the worktree (`frontend/*/build`, `.gradle/`) and its caches under `/cache`. `bin/achates` itself rebuilds when a source is newer.
  - The proofs key includes the install key (`gate.sh:1267`), so a different install moves the key. The install still comes from stores that the session being judged can write. Round 8's text covered this by analogy ("as Gradle's caches are"), and round 9's three-store sentence no longer does.
  - The standing assumption it states covers this. Naming Gradle's state beside the three stores would make the sentence whole (optional; M8-T5b).

## Appendix: probes (all under `build/rvpf9/`, not committed)

- `plantT/`: `git archive main` (`8110adfb8`) in a scratch repository (27,137 files, 422 MB). `main`'s CLI was built there with `./gradlew -q :frontend:cli:installDist` (30 s).
  - Unplanted: `--check` 0, `--census` ok, the control `mutation-tool --check` (`probe/ctl.out`).
  - With `lean/lakefile.lean` = `#check M8_T5_R9_LAKEFILE_READ`: `probe/p1.out` and `p2.out` (`mutation-tool`), `p3.out` (`conformance --vectors`), `p4.out` (`make corpus`, jars missing), `p5.out` (`make mutate`), `p6.out` (the demo), `p8.out` with `frontend/emit/build/test-results/gateTest/TEST-achates.emit.ConstantsRunTest.xml` (Gradle), and `p7.out` (`bash tests/fixtures/review/M8-T5e/run.sh .`, F24's scenario). The plant was removed after.
  - Then the three prover branches' `lean/ProofRegression`, `M8-T5`'s `proof-templates.md` and a copy of the worktree's `lean/.lake` were added and committed. `proofs1.log` (44,219 bytes, sha256 `1d0449b01ac9a889…`) is the nine steps, exit 0. The O2 plant `foo-bar.lean` (`o2.out`) was removed after. `psself.log` and `lakeself.log` are the two self-tests.
- `census.awk`: `main`'s `census_awk`, cut from `scripts/lake.sh` with `sed -n "/^read -r -d '' census_awk <<'AWK'$/,/^AWK$/p"`. `revcensus.txt` is `awk -f census.awk <file>` over each tracked regular file of `tests/fixtures/review/` (88 lines; 59 sets; 40 `run.sh`).
- Greps: `grep1.txt` (quoted words), `pb.txt` (Java, Kotlin and Gradle process starts), `shhits.txt` and `shcmd.txt` (shell lines with the word, and with it as a word), `datahits.txt` (data-kind files).
