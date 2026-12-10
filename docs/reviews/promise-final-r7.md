status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 7

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 7e), 2026-10-27, lane L1 (cores 8 and 10), nothing timed.
- Branch `M8-T5` is at `1bf989e92`.
- `main` is at `36586939d`. It is not merged into `M8-T5` (step 7c is not done), so I read the mechanics from `main` and ran them on a snapshot.
- The prover branches are unchanged since round 2: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`.
- Precondition: the line "M8-T7 second opinion, promise final round 7" is in `STATUS.md`, and the tree was clean.

**Recommendation (the person decides):** do not approve v6 as amended yet. Two sentences need repair. Both are text only: no code change, no schema change, no statement affected.

Round 6's finding and both of its observations are resolved, on `main`'s code and by run. On the snapshot (`main` + the three prover branches + `M8-T5`'s `proof-templates.md`), `scripts/proofs.sh` passes all nine steps:
- the configuration matches its pins;
- the scan admits 39 files;
- 12 statements and 12 witnesses are verified;
- the audit passes.

Round 6's two plants are now refused at the identifier, before anything is built.

Two new findings are open, both in `proof-templates.md`:
- **F21.** Section 5's new sentence says `bv_decide` uses `Lean.ofReduceBool`. In the pinned Lean it does not. It compiles and runs an auxiliary definition at elaboration (`Lean.Meta.nativeEqTrue`) and declares the certificate axiom that the same bullet names. The conclusion holds (no definition of the file is in what runs), but the reason given is wrong. This is round 4's F17 class, back in a new sentence.
- **F22.** Section 1's walk sentence never says what a regular `.lean` file whose path is not a module name is. Lake builds such a file (a probe built `P.«Foo-Bar»` and `P.«A.B»`). The definition refuses it (`suite_modules`, exit 1, every reader stops), so the code is sound, but the text's case split leaves it out, and "module name" is undefined.

**Disclosure.** The precondition read of `STATUS.md` printed M8-T7's round-7 line and its two topics:
- F1: the gate runs Lake before the configuration preflight.
- F2: an ignored regular suite module changes without moving the proof key.

I did not pursue F2. Reading the gate's `proofs` step, as the brief asks, I saw the order F1 names; my reading is in section 4, and I file no finding of my own on it. F21 came from following section 5's sentence into the toolchain's source (`Lean/Meta/Native.lean`, `Lean/Meta/Tactic/BVDecide/Prover/Bitblast.lean`). F22 came from `proof-suite.sh`'s comment "Lake would not build it", checked against Lake. I read no other review of the package and no note.

## 1. Earlier findings

| Finding | Resolution |
|---|---|
| **F20** (a term that names `Lean.ofReduceBool` makes Lean run the file's own definition at the build, and the scan admitted it) | **Resolved.** In code, `Scan.lean`'s `judge` reads every identifier leaf. It refuses one if any component of its name is in `nativeReductionNames` (`reduceBool`, `reduceNat`, `ofReduceBool`, `ofReduceNat`), even below a refused parent. `ScanTest` recomputes the census over every constant's type and value (opaque and theorem values included) in the environment of all of `AchatesProof`'s modules. It pins both the four whole names and the four components, and it holds the `open … in`, `_root_`, `«…»`, `.eq_1`, `simp [..]`, `renaming` and `export` cases. **By run:** round 6's `Probe6.lean` (the `dbgTrace` plant) gives `scan_sources: REFUSED, lean/ProofRegression/Probe6.lean:6:36: Lean.ofReduceBool …`, and `ProbeRB.lean` (Crc32Step with an `ofReduceBool` step) is refused at 19:29. Result: "2 refusal(s) in 2 file(s) … nothing was built". **Completeness:** in the pinned toolchain's whole source (`src/lean`: `Init`, `Std`, `Lean`, `Lake`), the only code that builds a native-reduction term from a name literal is `Lean/Util/TestExtern.lean:33` (`test_extern`, a command outside the list); `WHNF.lean` 984-986 only matches. So a file can bring the term in only by naming it, or through a constant that refers to it, and the census covers both. I found no admitted kind that brings it in otherwise (section 4). In the text, sections 1 and 5 now say this, apart from F21's sentence. |
| r6 **O1** (the scan's environment is not quite the build's) | **Resolved.** Section 1 now states the environment as it is (round 7, item 67): the imports outside the suite; the suite's modules are scanned and register no syntax; a top-level `open` of a suite-only namespace is refused; `open … in` is parsed whole and not elaborated. |
| r6 **O2** (the lakefile's options are outside the scan) | **Resolved.** `lean/AchatesProof/BuildConfig/` holds byte-for-byte copies of `main`'s `lakefile.toml`, `lake-manifest.json` and `lean-toolchain` (I compared them with `diff`). Step 0 of `scripts/proofs.sh` compares each with `cmp` and refuses a `lean/lakefile.lean` before its first Lake run. `ops/lib.sh`'s `REVIEW_RE` now names the three files (the person's change). The gate's `PROOFS_PATHS` include all four paths. |
| F1–F19 | Resolved in earlier rounds, and this diff reopens none, except that F21 restates F17's resolved point in a new sentence. Section 5's audit sentence still says correctly what the audit admits. `Templates.lean` has not changed on `main` since round 6 (`requireTheorem` is still `verify`'s first test). |

## 2. New findings

### F21. Section 5 says `bv_decide` uses `Lean.ofReduceBool`; in the pinned Lean it compiles and runs an auxiliary definition instead

**The sentence** (section 5, "Proof technique is not locked", new in round 7): "`bv_decide`'s own use of `Lean.ofReduceBool` is in the term it builds, not in the file, and runs Lean's checker on Lean's certificate."

**What Lean v4.34.1 does.**
- `bv_decide` names no `Lean.ofReduceBool` anywhere: no source line of `Lean/` or `Std/` builds that constant.
- `LratCert.toReflectionProof` (`Lean/Meta/Tactic/BVDecide/Prover/Bitblast.lean` 26-48) adds two auxiliary definitions: the reflected formula, which is `toExpr` of Lean's own `BVLogicalExpr` value (`ReflectionResult.expr`, "a cache for `toExpr bvExpr`", `Prover/Basic.lean` 36-52), and the certificate (`toExpr cert`).
- It then calls `nativeEqTrue `bv_decide (verifyBVExpr expr cert)`. That function (`Lean/Meta/Native.lean` 37-90) compiles a third definition, `_native.bv_decide.decl_<n>`, runs it at elaboration with `evalConst`, and, if it returned `true`, declares the axiom `_native.bv_decide.ax_<n> : verifyBVExpr expr cert = true`.
- So `bv_decide` does run compiled code at the build, at an admitted kind, by `evalConst`, not by reducing `Lean.reduceBool`.

**Why it matters for the text.**
- **The guard rests on an unstated fact.** Section 1's argument ("no definition of a file runs as compiled code at the build") holds for `bv_decide` only because what it runs is `verifyBVExpr` on data that Lean builds itself, with the goal's atoms abstracted. The text never states that; it states a mechanism that does not occur.
- **The text contradicts itself.** The same bullet says that every proof by `Lean.ofReduceBool` rests on `Lean.trustCompiler`, which the audit refuses. A reader who takes the new sentence at its word would then expect the suite's twelve `bv_decide` proofs to be refused. They pass because they rest on the certificate axioms, as the same bullet's earlier clause says.

**Scenario.**
- On the snapshot, the listing has 149 lines naming a `<theorem>._native.bv_decide.ax_<n>` (for example `ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step._native.bv_decide.ax_11`, `ProofRegression.PopTricks.popTricks_counts_set_bits._native.bv_decide.ax_9`).
- None of its 4,085 lines contains `reduceBool` or `ofReduceBool`.
- `audit-axioms: ok`.

Round 4's F17 was this point, made of the same bullet, and round 5 resolved it.

**Repair (owner: M8-T5b).** Replace the sentence. For example: "`bv_decide` does not name `Lean.ofReduceBool`: in the pinned Lean it compiles `verifyBVExpr` applied to the reflected formula and the certificate, two values Lean builds itself (`toExpr`) with the goal's atoms abstracted, runs it at elaboration (`Lean.Meta.nativeEqTrue`), and declares the axiom `<theorem>._native.bv_decide.ax_<n>` that it returned `true`, which the audit admits by name and type; no definition of the file is in what it runs." No code changes. If section 1's argument should name the evaluation sites, the same sentence can say that this is the only one an admitted kind reaches. The decision measured those sites (round 7, "the 55 evaluation sites"), and I did not re-count them.

### F22. A regular `.lean` file whose path is not a module name: the text's case split leaves it out, and Lake builds it

**The sentence** (section 1, round 7, item 63): "The definition walks the tree by entry kind, so that its walk and Lake's are the same walk on every tree it admits: a directory is walked; a regular file whose name ends in `.lean` and whose path is a module name is a module; every other kind of entry, a symbolic link first of all, whatever it points to, is a refusal of the whole suite …"

**The gap.**
- "Module name" is defined nowhere in the package.
- A regular file ending in `.lean` whose path is not a module name is not a module. It is also not "another kind of entry", since it is a regular file, so by the words it is not refused either. The text leaves it unclassified, and a reader can take it as data, like a `SOURCE`.
- Lake builds it. With `globs = ["P.*"]`, Lake's walk (`Lean.forEachModuleInDir`, `Name.mkSimple` of the stem) built `P/Foo-Bar.lean` as `P.«Foo-Bar»` and `P/A.B.lean` as `P.«A.B»`: both reported my planted type mismatch at 2:27. So on that reading the two walks differ on a tree the text admits.

**The code is sound.**
- `suite_files` lists such files, and `suite_modules` refuses them: exit 1, one line each ("… is no module name: a component is letters, digits and underscores, first not a digit").
- `scripts/proofs.sh` (its `suite=` line), `check-proof-statements.sh --scan` (line 187) and the listing (line 253) all stop on that status before anything is built.
- The key hashes the file, because it is a file under `lean/ProofRegression`.

On a scratch tree, the definition refused `A.B.lean`, `my-file.lean`, `Sub/.hidden.lean`, `Sub/é.lean` and `X.lean/Y.lean` (a directory named `X.lean`), and ignored `Sub/T.LEAN`, which Lake ignores too.

`proof-suite.sh`'s comment says such a file is refused because "Lake would not build it". That is wrong; the refusal itself is right.

**Repair.** Owner: M8-T5b, for the text. The builder can correct the script's comment, which is optional and changes nothing. One clause would do: "a regular file whose name ends in `.lean` is a module when each component of its path is letters, digits and underscores, the first not a digit, and a refusal of the whole suite otherwise (Lake would build it under a `«…»` name); any other regular file is data".

## 3. The provers' statements against the amended templates

The prover branches are unchanged since round 2, and round 7 changes no schema: the four blocks and section 6's fingerprints are byte-for-byte as in round 6 (`git diff a02cd9df3 HEAD -- docs/promise/` touches lines 3, 16, 102, 122 and 127-131 only). On the snapshot, `check_statements.lean` recomputes every tagged declaration from its tag with `main`'s `verify`, and the decision step gives `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`. No statement names a component of the four, uses `contradiction` or sits behind a link, so step 7d had no session, as item 70 expected. Item 68's sentences (an `equivModel` statement can require a throw or a divergence, and its witness proves `pre` alone) describe what the schema already said; no statement of the three branches changes meaning under them.

## 4. What held, and what I tried that did not break it

- **The leaf rule against the admitted kinds.** I looked for a route to put `Lean.reduceBool c` into a term without naming it.
  - **Unification and instances.** The census finds only the two axioms that refer to a root, and no instance or simp lemma does.
  - **Library search** (`exact?`, `apply?`), which could pick `Lean.ofReduceBool` for any `Bool` equation: outside the list.
  - **`simp [f]` with a definition of the file as a simproc:** `elabSimpArgs` takes a simproc only from `simprocDeclExt`, so a plain `def` is unfolded, not run.
  - **`decide`'s native path** (`Decide.lean` 59): only under `+native`, a config item outside the list.
  - **`bv_decide`'s `evalConst`:** Lean's data only (F21).
  - **Dot notation, `«…»`, `_root_`, field and named-argument identifiers:** all identifier leaves, all judged.
  - **A macro of the import closure expanding to one of the names:** none in the toolchain's source (the only name-literal builder is `test_extern`), and none in `AchatesProof` or `AchatesExec`.

  Interpretive reduction of the file's definitions, by `decide`, `rfl` or `simp`, performs no effect: `dbgTrace` and `IO` primitives are stuck or reduce to their values.
- **The walk.**
  - A symbolic link, pipe, socket or device, or a name with a newline, is refused by `_lean_walk` itself (`find -P … -printf '%y'`).
  - Every reader calls `suite_modules` or `suite_files` with `|| die`.
  - Uppercase `.LEAN` is ignored by both walks.
  - Names that are not module names: F22.
- **The configuration.**
  - Step 0 runs before step 1. `cmp` follows a link, so a link to the pin passes harmlessly. A missing pin is refused.
  - Lake (v4.34.1, `Lake/Load/Package.lean` 107-118) reads `lakefile.lean` before `lakefile.toml`, and the step refuses the former.
  - The manifest has no packages, so `.lake/packages` is never read.
- **The order of `make proofs`.** Configuration, library, scan, models, values, suite build, listing, audit, decision, as section 1 says. The gate's `proofs` step is `make proofs` alone, and its step test pins that.
- **The gate's earlier Lake step (M8-T7's F1 topic, disclosed above).**
  - `tier_gate` runs `lake build AchatesExec AchatesProof conformance` (`gate.sh`, `lake_all`, `bg_begin_always`) before the `proofs` step, so that Lake run reads `lean/lakefile.toml`, or a `lean/lakefile.lean`, before step 0 compares them. The package's sentences speak of `make proofs` and are true of it.
  - My reading of the exposure: a configuration and an unscanned suite file can meet in that early step only on a tree whose one branch changes both. No role but `human` may (the builder is denied `lean/ProofRegression/**`, and the prover is allowed nothing outside it). The early step builds no module of the suite under the pinned configuration.
  - I leave the second opinion's file to state its own scenario.
- **Vacuous instances.** Nothing new beyond what section 5 lists. Item 68 adds the `equivModel` case to section 4's "what it does not exclude" and to section 5's trivial instances, consistently.

## 5. Observations (not findings)

- **O1. "Everything of the checkout that Lean reads when it builds the suite is one of three things."**
  - Lean also reads the libraries the suite imports: `lean/AchatesExec*` and `lean/AchatesProof*`, trusted code under review.
  - Lake also reads its build directory `lean/.lake/`, whose traces decide whether an `.olean` is rebuilt. A builder may track files there with `git add -f` (`agents/paths.toml`, `[builder]` allows `**`); the path is in neither `REVIEW_RE` nor `PROOFS_PATHS`. That is a builder's reach, the same as `scripts/`, not a prover's.
  - The sentence could say "everything a prover can write that Lean reads …", or name the other two.
- **O2. Section 5 says "the scan, the listing, the audit, the models check and the gate's key read it" (the definition).** The key deliberately reads the tree instead: `PROOFS_PATHS` plus a `find -P` listing ("The suite is read as a TREE, not as the list the definition gives", `gate.sh`). That is wider, so it is the safe side, but the sentence should say "the key reads the whole tree".
- **O3. The refusal line reads backwards for the fourth list.** It says `Lean.ofReduceBool outside nativeReductionNames`, although the identifier is refused because it is *in* that list (`Scan.lean`'s one message form, `<subject> outside <list>`). The owner is builder-trusted, and the fix is cosmetic. Relatedly, section 1 calls the list "the measured set of constants" when it holds four name components; the measured set is the four constants, two of them the roots themselves.

## Appendix: probes (all under `build/rvpf7/`, not committed)

- `snap/`: `git archive main lean scripts docs/promise Makefile ops/lib.sh tests/fixtures/expected bin`, then `git archive M8-T3{a,b,c} lean/ProofRegression`, `M8-T5`'s `proof-templates.md`, and `cp -a lean/.lake`. Running `ACHATES_CLI=$PWD/bin/achates bash scripts/proofs.sh` there gave exit 0, 41 s wall, 47 CPU-s. The log is `proofs1.log`, and the listing is `snap/build/proofs/listing.txt` (4,085 lines).
- `plantA/`: the snapshot's suite plus round 6's `Probe6.lean` and `ProbeRB.lean`. `check-proof-statements.sh --scan --root ../plantA` gave exit 1 with two refusals at the identifier (`scanA.log`).
- `walk1/`: `suite_files` (exit 0) and `suite_modules` (exit 1) on the odd names of F22.
- `lakeprobe1/`: a two-file Lake package (`globs = ["P.*"]`) whose files `P/Foo-Bar.lean` and `P/A.B.lean` each hold one false `rfl`. `lake build P` built both and failed on both (`lakeprobe1.log`). The probes' only effect is a build error.
- Toolchain reads: `Lean/Meta/Native.lean` 30-90, `Lean/Meta/Tactic/BVDecide/Prover/Bitblast.lean` 26-60, `Prover/Basic.lean` 36-80, `Lean/Util/TestExtern.lean` 33, `Lean/Meta/WHNF.lean` 976-988, `Lake/Load/Package.lean` 107-118, `Lean/Elab/Tactic/Simp.lean` 218-243 (a simp argument is a simproc only if `simprocDeclExt` holds it); a source-wide search for name literals of the four names.
