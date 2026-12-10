# M8-T5h: the listing judges a declaration by its kind before its range; the deny list measured against Lean's means

Builder, 2026-10-26, lane T. From `main` after `Merge M8-T5i` (`1667758a6`), branch `M8-T5h`. The entry: `git show M8-T5:plan/M8-tasks.md`, "## M8-T5h";
its texts: `docs/notes/m8-t5b-binding.md`, "The check" as amended at round 4 (item 32), and `docs/promise/proof-templates.md` section 1 on branch `M8-T5`
(`b4d51dc37`). The root Gradle command (decision "M4-S3", item 11) ran first in the foreground, cold: 3 m 44.8 s, exit 0.

## What changed

| File | Change |
|---|---|
| `scripts/check_statements.lean` | an untagged `axiomInfo` is left out by kind (`# left out (axiom, the audit's): <name>`), counted apart in the header; every other kind by its range as before; the header text says what was measured, on what, and the two directions apart |
| `scripts/check-proof-statements.sh` | the comment line is read as a comment (the `#` rule of the script's `decide` function covers it; the header regex `^# check_statements: ` is unchanged); the header names the audit as the judge of an axiom; `DENY_COMMANDS` and `DENY_ATTRS` extended by the measurement (below); `--self-test` gained the fabricated listings, the measured tokens and the attribute loops |
| `docs/proof-regression.md` | "What the statement check refuses": the kind rule in its place, the audit named as the judge of an axiom, the deny list measured by rule |
| `docs/notes/m8-t5h/` | `snapshot.sh`, `measure.lean`, `attrs.lean`, `enumerate.sh`, `means.tsv`, `compare.sh` (below) |

The `statement`, `witness` and `module` lines keep their form: `tests/fixtures/review/M8-T1b/run.sh` ok (15.9 s).

## The kind rule (items 1, 2)

`ci` of an untagged declaration is matched first: `.axiomInfo _` goes to a list of its own, every other kind to `declRangeExt.find?` as at round 2. An axiom has no
proof, so it cannot be a statement of the suite, whatever wrote it. What a proof rests on is the axiom audit's (`scripts/audit-axioms.sh`, in the same `make proofs`
and the same gate step `proofs`), so a tree with an axiom the audit refuses does not pass, and leaving an axiom out of the listing admits nothing. Shown on the
snapshot (a scratch file `lean/ProofRegression/EvilAxiom.lean` with `axiom evil_ax : False`, removed after):

| Step on the snapshot with the scratch axiom | Exit | Line |
|---|---:|---|
| `scripts/check-proof-statements.sh` | 0 | header `…, 220 without a source range left out, 5 axioms left to the audit`; `# left out (axiom, the audit's): ProofRegression.EvilAxiom.evil_ax` |
| `make proofs` (the audit) | 2 | `audit-axioms: REFUSED, ProofRegression.EvilAxiom.evil_ax uses the axiom ProofRegression.EvilAxiom.evil_ax` |
| `scripts/exec-keywords.sh` | 1 | `./lean/ProofRegression/EvilAxiom.lean:2: axiom evil_ax : False` |

`--self-test` (green, 13.3 s wall, 5.7 s CPU) gained: a fabricated listing with the four names of item 3 as `# left out (axiom, the audit's)` lines (exit 0); the same four lines with a
hand-written `statement … - -` of the first name (refused by name: `REFUSED, statement ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_11 has no
achates_template attribute`); and `foo._native.bv_decide.ax_1` as a `statement … - -` line with the four lines present (refused by name).

## The snapshot, end to end (item 3)

`docs/notes/m8-t5h/snapshot.sh` builds `build/m8-t5h-snapshot`: this checkout's `lean/`, `scripts/`, `docs/promise/` and `Makefile`; `git archive <branch>
lean/ProofRegression` of `M8-T3a` (`9d034924e2aa27c42c7060fa11442cb1ad0b16d6`), `M8-T3b` (`132a3b71ee58fefa2b816ed46a0d8db642d8441d`) and `M8-T3c`
(`c8f261e6e0f015c04062986ab9e5f57be85f9889`); `git show M8-T5:docs/promise/proof-templates.md` (`b4d51dc379cd52b31f1859856190adc1a6c3a7a1`); the goldens each model's
`SOURCE` names; `lean/.lake` as a cache. No worktree and no branch is made.

| Command in the snapshot (`ACHATES_CLI` = this worktree's `bin/achates`) | Exit | Wall s |
|---|---:|---:|
| `env -C lean lake build AchatesProof ProofRegression` | 0 | 14.6 |
| `make proofs` (build, regeneration of the models, axiom audit) | 0 | 29.9 |
| `bash scripts/check-proof-statements.sh` | 0 | 4.4 |

The check: `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`. The doc's fingerprints (`build/proof-templates.tsv`):
`exnFree 6d59ed958ba5694dafa5ded95d9f6acd62c8ae7dcde2bd8158f2fda940899b55`, `loopInv 44fddaf6808f6b04cf36fe7b7dcbc5f204cb9f7fa9b71de0c8889e2c14f6fe8d`,
`funCorrect 833ae01b89fa4d084862292f8d582fa5efb7e1be00e41272fe6dac8fc6d971de`, `equivModel cfa1f2167148634d7818273f78a28b18fc04c114322a44640d0d3d4971d7399a`.
The listing's header: `11 modules, 262 declarations, 220 without a source range left
out, 4 axioms left to the audit`. The twelve statements, each with its witness in its module, each carrying the doc's fingerprint of its template:

| Template | Statements (`ProofRegression.<module>.<name>`) |
|---|---|
| `funCorrect` | `Adler32.adler32_is_rfc1950_adler32`, `Crc32Step.crc32Step_is_crc32_byte_step`, `GcdIter.gcdEuclid_correct`, `GcdRec.gcd_correct`, `PopTricks.popTricks_counts_set_bits`, `WrapSum.sum_correct` |
| `exnFree` | `AlgoBinSearchSearch.search_exnFree`, `AlgoPreconditionDotPrefix.dotPrefix_exnFree`, `Crc32ExnFree.crc32_returns_on_every_array` |
| `loopInv` | `AlgoBinSearchSearch.search_loopInv`, `AlgoNestedLoopsTriSum.triSum_loopInv` |
| `equivModel` | `GcdSubtract.gcdSubtract_eq_gcdEuclid` |

The four `bv_decide` axioms of `M8-T3b`, left out by kind (`# left out (axiom, the audit's): …`): `ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_11`,
the same `…ax_5`, `ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step._native.bv_decide.ax_11`, `ProofRegression.PopTricks.popTricks_counts_set_bits._native.bv_decide.ax_9`.
The audit (the same `make proofs`): `audit-axioms: 1553 declarations audited, 948 use standard axioms (propext, Classical.choice, Quot.sound)`, 24 declarations under
"native", the four among them (`ProofRegression.Adler32.adler32_is_rfc1950_adler32: …ax_11, …ax_5`; `ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step: …ax_11`;
`ProofRegression.PopTricks.popTricks_counts_set_bits: …ax_9`); `audit-axioms: ok`.

### The measurement for the header (item 1)

`docs/notes/m8-t5h/measure.lean` (`env -C lean lake env lean --run … <module>...` from the snapshot): every declaration of the named modules by kind and by whether it has a
declaration range, then each untagged declaration with a range whose selection text is neither a suffix of its name nor the keyword `instance` (an anonymous
`instance` has the name Lean gives it; counted apart). Its first output, the twelve proofs' modules (11 modules):

| Kind | with a range | with none |
|---|---:|---:|
| axiom | 4 | 0 |
| def | 14 | 20 |
| theorem | 24 | 200 |
| opaque, quot, inductive, constructor, recursor | 0 | 0 |

262 declarations; 24 tagged (12 statements, 12 witnesses); 3 anonymous instances (`instDecidableNonNullPre`, `instDecidableSortedPre`, `instDecidableDotPrefixPre`, each
written by an `instance` command). **The declarations with a range that no command of the file named: the four axioms, selection text `bv_decide`, and nothing else**
(`Adler32.lean:33` and `:41`, `Crc32Step.lean:34`, `PopTricks.lean:24`). The library's 44 modules (`AchatesProof` and every module under it), 2,160 declarations: axiom 20/0,
def 358/495, theorem 456/766, opaque 18/0, inductive 14/0, constructor 19/0, recursor 0/14 (with a range / with none). With `--statement-kinds` (only a theorem or an axiom
can state something) the declarations with a range that no command named: 20 axioms, each `…._native.bv_decide.ax_1_5` (selection text `bv_decide`, one `java_bv_decide`, the
library's macro that expands to it), and no theorem. (The library's other kinds with a range, listed by the first run of the measurement without the flag, are the
structures' constructors and projections, the derived instances, and what `elab`, `macro`, `syntax` and `initialize` define: each written by a command of the file.)

### The synthetic case (item 3)

`build/m8-t5h-synthetic/Synth.lean`: `theorem foo._native.bv_decide.ax_1 : True := trivial` and `axiom bar.baz : True`. Compiled with `lean --root`, listed by
`scripts/check_statements.lean Synth`:

```
# check_statements: 1 modules, 2 declarations, 0 without a source range left out, 1 axioms left to the audit
# left out (axiom, the audit's): bar.baz
statement	foo._native.bv_decide.ax_1	-	-
module	foo._native.bv_decide.ax_1	Synth
```

`scripts/check-proof-statements.sh --root build/m8-t5h-snapshot --listing …`: exit 1, `REFUSED, statement foo._native.bv_decide.ax_1 has no achates_template attribute:
write it with a macro of AchatesProof.Templates`. The theorem is a statement whatever its name; the axiom is the audit's.

## The deny list, by rule (item 4)

Run: `docs/notes/m8-t5h/enumerate.sh` (the command; it reads `lake env lean --print-prefix` of `lean/` and the sources under `<prefix>/src/lean`, v4.34.1), then
`docs/notes/m8-t5h/compare.sh`. `enumerate.sh` writes, to `build/m8-t5h-enum/`:

- `sites-elab.tsv`: 57 sites under `src/lean/Lean/Elab/**` (the entry's scope), and `sites-rest.tsv`: 60 under the rest of `Lean`, `Std` and `Init` (the attributes and
  extensions that evaluate a constant by name). A site is a line outside a comment (nested block comments, doc comments and `--` are stripped by the script) that names
  `evalTerm`, `evalConst`, `evalConstCheck`, `evalExpr`, `evalExpr'`, `evalDecl` or `runInit`, with the nearest declaration above and its attributes. Why beyond `Lean/Elab`:
  `Lean/PostprocessTraces/Basic.lean:245` evaluates a `CoreM` function a file writes, and every keyed attribute (`macro`, `command_elab`, …) is evaluated in
  `Lean/KeyedDeclsAttribute.lean`; the entry's scope alone misses both.
- `attrs.txt`: the 213 attribute names of the environment of `import Lean` and `import Std` with the modules' initializers run (`attrs.lean`), and the 44 leading tokens of the
  `attr` category (the form a file writes: `simproc`, not the registered name `simprocAttr`).

`means.tsv` classifies the sites (48 rows): **M** a term or constant of a monad over the elaboration state (`CommandElabM`, `TermElabM`, `TacticM`, `MetaM`, `CoreM`, `DocM`):
code that can set an attribute or add a declaration; **P** a pure value (Bool, Nat, a file path, a configuration record, `Syntax`, a parser, JavaScript text): no handle on
the environment; **N** no surface a file can write, or not an elaboration-time evaluation. `compare.sh` exit 0: `48 rows, 117 sites, 0 failures` (every site in a row; every
site a row names a site; every `listed` or `added` token in its list; every attribute token an attribute of the core).

**Gaps found and added** (scan tokens; each tested by name in `--self-test`, and a removed name is found by it: checked by removing `cpass` and `by_elab` from the lists, which fails
the two tests):

| Added | Class | Site | Why a gap |
|---|---|---|---|
| `by_elab` (term) | M | `Lean/Elab/BuiltinNotation.lean:588,594` | runs `TermElabM Expr`; a term, not a command, so no command keyword stopped it |
| `postprocess_traces`, `#postprocess_traces` | M | `Lean/PostprocessTraces/Basic.lean:245` | a `TracePostprocessor` is `Array TraceTree → CoreM (Array TraceTree)`, CoreM code run on any message with traces |
| the keyed attributes `app_delab`, `formatter`, `parenthesizer`, `category_parenthesizer`, `grind_tactic`, `doElem_control_info`, `doElem_elab`, `sym_simproc`, `sym_discharger`, `sym_dsimproc`, `inductive_elab`, `quot_precheck`, `try_tactic` | M | `Lean/KeyedDeclsAttribute.lean:125,166` (the list is every `mkElabAttribute` and `KeyedDeclsAttribute.init` of the core) | the list had `command_elab`, `term_elab`, `tactic`, `macro`, `delab`, `app_unexpander` only |
| `combinator_formatter`, `combinator_parenthesizer` | M | `Lean/ParserCompiler/Attribute.lean:53` | `runDeclFor` evaluates the named constant |
| `cpass`, `doc_role`, `doc_code_block`, `doc_code_suggestions`, `doc_code_block_suggestions`, `doc_directive`, `doc_command`, `doc_inline_md`, `doc_block_md`, `deferred_doc_check`, `try_suggestion`, `frameproc`, `library_suggestions`, `missing_docs_handler`, `unused_variables_ignore_fn`, `package_code_quality_check`, `sevalproc`, `cbv_simproc`, `hole_code_action`, `command_code_action`, `code_action_provider`, `server_rpc_method` | M (`unused_variables_ignore_fn`: registered code of the linter) | `means.tsv` has each site | handlers Lean runs (elaboration, a linter, the language server) |
| every attribute ending `_parser` (a rule of the scan, as `builtin_*` is) | P | `Lean/Parser/Extension.lean:263–273`, `Lean/ParserCompiler.lean:156,157` | a parser registered by attribute extends the syntax as `syntax` does, which is listed |

**Absent, explained** (rows `P` and `N` of `means.tsv`; none of these has a handle on the environment, so none can set a tag or add a declaration):

- `#guard` (a `Bool`; a proof may check a model on a concrete input with it, and the self-test says a file with it passes), `include_str` (a `System.FilePath`),
  `register_error_explanation` (a record of strings), `test_extern` (a `Bool`), `native_decide`, `bv_decide` and `decide +native` (a `Bool` or `Nat` through
  `Lean.ofReduceBool`: the proofs use `bv_decide`; the audit lists `Lean.ofReduceBool` and the certificates apart, by name and type), `widget_module` (JavaScript text), the
  autoParam `Syntax` constants and the parser descriptors a doc string names (data).
- The configuration terms of the tactics, `(config := …)`, `+opt`, `-opt` (`Lean/Elab/ConfigEval/**`, `Lean/Elab/Tactic/Config.lean:151`): a record of `Bool`, `Nat` and enumerations. The
  last site compiles with `safety := .unsafe`, so a term that names a core `unsafe` function (`unsafeBaseIO`) compiles there. It runs `IO` and cannot reach the elaboration state.
  What it can still touch is a global `IO.Ref` of the elaborator, and a file that does so is hostile, not mistaken: the reviewer of each prover's branch reads every file, and
  the promise reviewer reads the lists at each approval. The scan does not refuse the names `unsafeBaseIO`, `unsafeIO` and `unsafeEIO`; the word `unsafe` is refused by
  `scripts/exec-keywords.sh`. **A recommendation for the architect**, not made here: refusing those three names in `DENY_NAMES`, or an allow-list of the attributes a proof uses (the
  twelve proofs write none), would close the one class this enumeration explains rather than closes.
- `set_option` is not a means of evaluation: the command reads no option (decision "M8-T5b", round 2, item 18). (M8-T5k adds a rule beside the lists for the few options that turn a check off:
  `set_option` of an option under `debug`, and `sat.solver`; `docs/notes/m8-t5k.md`, "The options".)
- `dsimproc` stays in `DENY_ATTRS` though no attribute or token of the core has the name (it is a command, and listed there); `derive_handler` likewise (no such attribute in v4.34.1).
  Both are harmless and stay: removing a name only shrinks a deny list.
- The 94 attributes of the core that no row names (`build/m8-t5h-enum/attrs-unnamed.txt`: `simp`, `ext`, `inline`, `grind`, `norm_cast`, `spec`, `wf_preprocess`, `cbv_eval`,
  `export`, `extern`, …) have no evaluation site in the sources: their handlers store a name or a theorem, or run Lean's own code. The enumeration is textual, not a call graph: a
  handler that reaches a primitive only through a function defined in a file the grep does not list would be a site there, and every such file is a row.

**The lexer's rule, beside the lists (M8-T5k; decision "M8-T5b", round 5, item 42).** The lists are matched against the *code* of a file, and what the lexer hands them is a rule too. Lean reads
`«…»` as one identifier whose text is the name between the guillemets, so `@[«command_elab» Lean.Parser.Command.check]` registers an elaborator (the second opinion's `QuotedAttribute.lean`, F2 of round 4;
until M8-T5k the lexer replaced the identifier with a blank, and the attribute reader saw nothing). The rule is: a `«…»` name is read by its content, as a name of the code, wherever it stands; quoting is no
place, as a comment or a string is. The text goes into the code the attribute reader (with its `local` and `scoped` prefixes), the commands' expressions and the option rule read, between the guillemets
(which stay, so that `set_option«debug».x` and `«run_cmd»` keep their word boundaries); the characters that open, close or split an attribute list (`[`, `]`, `,`) inside the name are blanks. A name may
run over lines (Lean accepts `def «x` / `-- » := 1`, and the comment marks are then part of the name), so the lexer keeps the quote open across lines: the rest of the line it ends on is code again, and an
unclosed quote at the end of the file is a refusal. A quoted command word (`«run_cmd»`) is refused as the word would be, which is the sound side (Lean reads it as an identifier, not the command): no name of the
suite meets it, and `Cell.«#T»` and `C.«#zero»` match no list. The names rule (`achates_template`, `achates_witness_of`) reads the raw line, comments and quoted names included, and needs no change.

The limit of the rule, in one sentence: the lists are complete for the primitives and the toolchain named here; a toolchain bump re-runs `enumerate.sh` and `compare.sh`
(and fails on a site nobody classified), and a means that reaches code without one of the six primitives would not be found by it.

**The lists are the self-test's data now (M8-T5m; decision "M8-T5b", round 6, item 58).** The lists above (`DENY_COMMANDS`, `DENY_ATTRS`, `DENY_OPT_PREFIXES`, `DENY_OPTIONS`, and the
names rule `DENY_NAMES`) and the lexer that matched them went from `scripts/check-proof-statements.sh` with the parser-based scan (`lean/AchatesProof/Scan.lean`, M8-T5l; `scripts/scan_sources.lean`,
M8-T5m): the scan reads each file by Lean's own parser and admits only an allow-list of syntax kinds, so a deny list is redundant (a kind that is not admitted is refused whatever it is called) and a
second reader of Lean's lexical rules was the class of round 4's F15 and round 5's F1. What the measurement above found stays as *test data*: the shell's `--self-test` writes each spelling into a
plant and requires a refusal through `--scan`. Every `DENY_COMMANDS` word as a command (and quoted, `«run_cmd» foo`), every `DENY_ATTRS` name as `@[name foo]` (plain, with `local`, with `scoped`,
after another attribute, and quoted), the `<category>_parser` and `builtin_` forms, the eleven `debug.` options the core registers and an unregistered one under the prefix, `sat.solver` and the options outside the two admitted ones (`linter.unusedVariables`,
`maxRecDepth`): the lines are computed from the lists, which the test holds, not retyped; and the plants of the note's table (`docs/notes/m8-t5b-binding.md`, "The scan"). The test says that the
allow-list refuses each means that the enumeration found, which is what this section was written to establish; a means added to Lean later is found as before, by running `enumerate.sh` and
`compare.sh` on the new toolchain, and its spelling is added to the test's data, where the scan refuses it or does not. `DENY_NAMES` (`achates_template` and `achates_witness_of` anywhere, a comment
included) is gone with no data: no attribute kind is admitted, so a tag is written only by the library's two commands.

## Acceptance

| Check | Result |
|---|---|
| `bash scripts/check-proof-statements.sh --self-test` | ok |
| snapshot: the check exit 0 (12 statements, 12 witnesses, the four axioms left out by kind), the audit exit 0 with the four under native | ok (above) |
| the synthetic case | refused by name (above) |
| `tests/fixtures/review/M8-T1b/run.sh` | `M8-T1b review: ok` |
| `scripts/gate.sh --self-test` | exit 0 (2 m 12 s) |
| `docs/notes/m8-t5h/compare.sh` | `48 rows, 117 sites, 0 failures` |

## The gate

`make gate > build/m8-t5h-gate.log 2>&1`, once, in the foreground (the tool moved it to the background at its 600 s limit; the process was not stopped), lane T (cores 0,2,4,6), on
implementation `9ed5eadd2` (base `1667758a6`). **Exit 0, green:** every one of the 172 step rows `ok` (99 memoized), no set over its cap, nothing ended by the 1,800 s limit, no stall
diagnostic, no M6-flake3 stop. `total ok wall=613.6 budget=600 limit=1800.0 C=1837.6 f=1.00 judged=1837.6 Q=4/1 S=2400.0`: judged 1,837.6 CPU s of the 2,400 s share, so the
tier is within its budget (the wall of 613.6 s passes 600 s, which the gate marks as information, not a failure). The step `proofs` ran: `ok 59.8 s, cpu 26.5 s`. Probe factor 1.00 to
1.11 (host load 0.4 to 4.1 by `/proc/loadavg`). Raw log `build/m8-t5h-gate.log`: 1,553,539 bytes, SHA-256 `9ba0b033589290ac4526313a5b6b48a9d37e4874709e96e1d72a0adf1afb6b5f`.

## Found, outside the task

`scripts/audit-plant.sh` (M8-T4c) fails on `main`: line 29 appends to `lean/AchatesProof/TemplatesTest/Models/Funs.lean`, which M8-T5c's layout does not have (the test
models are under `lean/AchatesProof/Models/`), so the plant builds nothing (`9 failed`, 10.7 s, `build/m8-t5h-audit-plant.log`). The gate does not run it (nothing outside the script
names it). Left as found; recorded in `STATUS.md`.

## Evidence

Raw files stay under `build/` (untracked); each is reproduced by the command above it. Size and SHA-256:

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5h-library.log` | 38949 | `db7a4f68dc41f47473a4f9ea2844eba3f0ff452997d9f5b2fbe3b5330337b578` |
| `build/m8-t5h-proofs.log` | 36958 | `99431b834ee631abedf6d5d132f1e29eaa86fd2e01be2f2f09c065efda4cdfea` |
| `build/m8-t5h-statements.log` | 123 | `b7e7127a304e5ce60f6f71134859f796857968e9cc67af684755192743f58745` |
| `build/m8-t5h-snapshot/build/proof-statements.txt` | 17827 | `7f4e6a4d308088ba90cbe717d11e41b492932e0656a8872ce04ba41f123b1890` |
| `build/m8-t5h-measure-suite.txt` | 986 | `f0f6545764082a8149928463b3f00683e155af4d228eda481a53cf93e0b2dc0c` |
| `build/m8-t5h-measure-lib.txt` | 3554 | `f4cbb3a929236d425a61508e9c7b269f1c42b579ae5cdddd4efffb631f0930d1` |
| `build/m8-t5h-enum/sites-elab.tsv` | 4203 | `463975ad569f56769f9678c16b0c63535bf6c1779c8f257e387bb593514a7bc9` |
| `build/m8-t5h-enum/sites-rest.tsv` | 5145 | `d7433bb1ead7aa210497cd1c9a19eef75582db12a2db1fb65d58a640da714d34` |
| `build/m8-t5h-enum/attrs.txt` | 6460 | `3e81d558daa93688636e99cb71ee497bb348fd5c9ea906649a05da706f255446` |
| `build/m8-t5h-evil-proofs.log` | 37226 | `4a82801565c36fbc2827776eef27b3000cff38adcedee90e69e26b2e1d537a50` |
| `build/m8-t5h-synthetic/listing.txt` | 231 | `d66571a57dd7008b99b6f2d77b479329e3ab5056af81cfcecec71b629cb16070` |

Commands: the snapshot `docs/notes/m8-t5h/snapshot.sh`, then in `build/m8-t5h-snapshot` (with `ACHATES_CLI`): `env -C lean lake build AchatesProof ProofRegression`, `make proofs`,
`bash scripts/check-proof-statements.sh`; the measurement `env -C lean lake env lean --run ../../m8-t5h-measure.lean [--statement-kinds] <modules>` (a copy of `measure.lean`, run from
`build/m8-t5h-snapshot`, whose `lean/` it reads the sources from).
