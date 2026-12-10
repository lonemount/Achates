# M8-T5k: the check recomputes every tagged declaration; the scan reads a quoted name by its content and is the first step of `make proofs`; `debug` options refused

Builder, 2026-10-27, lane T (cores 0,2,4,6). From `main` after `Merge M8-T5j` (`806d0c150`, the head of the first-parent line when the session began), branch `M8-T5k`.
The entry: `git show M8-T5:plan/M8-tasks.md`, "## M8-T5k"; its texts: `docs/notes/m8-t5b-binding.md`, "The check" as amended at round 5, and
`docs/promise/proof-templates.md` sections 1 and 5 on branch `M8-T5` (`32ad3a4be`). The root Gradle command (decision "M4-S3", item 11) ran first in the foreground, cold, exit 0
(`build/m8-t5k-cold.log`). `scripts/check-proof-statements.sh` is the check's product script, the builder's since M8-T4b: the hook did not refuse it.

## What changed

| File | Change |
|---|---|
| `scripts/check_statements.lean` | for every declaration with a tag, `AchatesProof.Templates.verify` (M8-T5j) on the environment the script imports; a refusal is a line `refused<TAB><declaration><TAB><reason>`; the header counts `<v> verified, <r> refused`; `statement`, `witness`, `module` and `# left out` lines are as they were |
| `scripts/check-proof-statements.sh` | `decide` refuses every `refused` line by name and reason; `scan_file` reads a `«…»` name by its content (over lines too); `set_option` of an option under `debug`, and of `sat.solver`, is refused; `--scan` (with `--root`) runs the source refusal alone; `--self-test` gained the cases of the entry |
| `scripts/proofs.sh` | the steps in order: `--scan`; `lake build`; the models; the axioms; the whole statement check (the root's doc). Its header lists them |
| `scripts/gate.sh` | the `proofs` step is `make --no-print-directory proofs` and nothing else; the step test pins the string and that the gate names the check nowhere else; a new step test for the order (below) |
| `scripts/proofs-plant.sh`, `scripts/proofs-plant/Templates.lean` | the plant follows the new order (a tag set by hand or by `run_cmd` is refused by `make proofs` before any build, then built by Lake directly); the stand-in has a `verify` that refuses a declaration named `refusedByVerify`, so that the listing's `refused` line, the check's refusal and `make proofs`' last step run on the real scripts |
| `docs/proof-regression.md`, `docs/notes/m8-t5h.md` | "The commands", "What the statement check refuses": the order, the recomputation, the quoted-name rule, the `debug` rule; the lexer's rule beside the lists |
| `docs/notes/m8-t5k/` | `options.sh` (the measurement), `snapshot.sh` |

## 1. The recomputation (`scripts/check_statements.lean`)

`verifyTagged env n` runs `(AchatesProof.Templates.verify n).run'.run'` as a `CoreM Unit` through `CoreM.toIO` (which sets `initHeartbeats`, so the heartbeat limit counts from the call)
over the environment the script imports. An exception comes out of `toIO` as an `IO.userError` whose text is the message; an error that the run logged instead of throwing is also a
refusal (the first error message of the state). The reason is one line: line breaks, carriage returns and tabs are blanks. The exit status stays 0 when the listing is written: a
refusal is a line, not a failure of the script (`tests/fixtures/review/M8-T1b/run.sh` and `tests/fixtures/review/M8-T5i/run.sh`: ok).

What the interpreter needs, inspected on the pinned v4.34.1 (`src/lean/Lean/Environment.lean`, `importModules`, lines 2427 to 2450):

- `verify` parses and elaborates the schema's text, so the extensions must be loaded: `importModules … (loadExts := true)`. The listing used the default (`false`: "every extension will have its
  initial value as its state"), which was enough for `templateOf?` and `declRangeExt.find?`, which read imported entries.
- `loadExts := true` needs `enableInitializersExecution` first (the call fails with "must be run before calling `importModules (loadExts := true)`": `lean --run` has not enabled it for the
  script's own calls). It is `unsafe`, so `listing` and `main` are `unsafe def`. The imported modules' `[init]` declarations are not run twice in one process (Lean keeps the list of those it
  interpreted), and the listing of the snapshot ran with no error.
- `lake env lean --run` interprets `verify` and the schema's elaboration: the 24 declarations of the snapshot take 1 to 2 seconds of the step.

On the library's own test module, `check_statements.lean AchatesProof.TemplatesTest` gives 37 verified and 12 refused, all twelve `fn module rule: expected a consumer constant outside models and
libraries`: those are `equivModel` statements whose `$fn` is a constant of the test module, which is a module of `AchatesProof`. Not a finding: the test module is no statement module of the suite
(its statements are checked when the command writes them, by M8-T5j's tests), and the suite's consumer functions live in `ProofRegression.*` (the snapshot: 24 verified, 0 refused).

## 2. The scanner

Inspected: Lean accepts a quoted name over lines (`def «x` / `-- » := 1` elaborates; the name contains the newline and the comment marks). So the lexer keeps a quote open across lines (`inq`),
puts the text (with `[`, `]` and `,` as blanks, so that it cannot open, close or split an attribute list) and the guillemets themselves into the code, and returns to code at the closing
guillemet; an unclosed quote at the end of the file is a refusal. The guillemets stay in the code so that `set_option«debug».x` and `«run_cmd»` keep their word boundaries: a keyword
adjoining a quote still ends at it. Where the attribute reader and the option rule read a name, they remove the guillemets first. `mawk` runs the scan in bytes (`length("«")` is 2), consistently.

- Before: a `«…»` identifier became one blank, so `@[«command_elab» Lean.Parser.Command.check]` reached the attribute reader as `@[ Lean.Parser.Command.check]`; and a multi-line quote ended
  at the end of its line, so the next line's `-- » run_cmd foo` was read as a comment (found while inspecting the lexer: the self-test has it, and it was not in the reviews).
- A quoted command word is refused as the word would be, on the sound side: Lean reads `«run_cmd»` as an identifier, not the command; no name of the suite meets it (`Cell.«#T»`, `C.«#zero»` match no list).
  The self-test's old passing line `def «macro» := 'x'` became `def «a_macro» := 'x'`, and the quoted `macro` has a test of its own as a refusal.
- The self-test computes from `DENY_ATTRS` and `DENY_COMMANDS`: every attribute quoted, each with and without `local` and `scoped` and after another attribute; every command word quoted;
  `«term_parser»`, `«builtin_init»`, `«builtin_foo»`; the second opinion's `QuotedAttribute.lean` as a four-line file; a quoted `]` and `,`; multi-line quotes (the comment mark inside, the code
  text inside, an attribute after the end, the harmless case that passes, unclosed); guillemets in a string and a comment (no quote).

## 3. The order

`scripts/check-proof-statements.sh --scan [--root DIR]` runs `scan_sources` alone (exit 0 or 1; it reads no doc, writes nothing, takes no other option: exit 2). `scripts/proofs.sh` runs it first,
before `lake build` (and before `mkdir -p lean/ProofRegression`), and the whole check as its last step with `--root "$root"` (the root's doc). Tested:

- `scripts/check-proof-statements.sh --self-test`: `--scan` on a good tree (exit 0, no output, no `build/`), on a tree with `Order.lean` (exit 1, the file, line 2 and `run_cmd`, "nothing was built",
  no `build/`), with a `debug` option, with no suite, and with `--doc`, `--listing` or `--schemas` (exit 2).
- `scripts/gate.sh --self-test` (2 m 19 s; all ok): the string `BG_TREE="$(proofs_tree)" q_add "proofs" - make --no-print-directory proofs`; that `tier_gate` names `check-proof-statements.sh` nowhere; and a plant
  under `build/proofs-order.*`: a Lake package with the two libraries and `lean/ProofRegression/Order.lean` (`run_cmd Lean.logError "…"` and nothing else), `scripts/proofs.sh --root <plant>`: exit 1,
  stderr names `lean/ProofRegression/Order.lean:4` and `run_cmd`, stdout has no `== lake build` line, no `Order*.olean` under the plant's `lean/.lake`, the message never printed; the plant without the
  file passes `--scan`. The test bites: `scripts/proofs.sh` with its `--scan` call removed (a scratch copy, deleted) prints `== lake build AchatesProof ProofRegression` and the file's message.

## 4. The options (item 4)

Method: `docs/notes/m8-t5h/enumerate.sh`'s (a line of a `.lean` file, outside a comment, that is a `register_builtin_option` or `register_option` command), as `docs/notes/m8-t5k/options.sh` over
`src/lean/{Init,Std,Lean}` and `LeanChecker.lean` of v4.34.1: **271 options** (`build/m8-t5k/options.tsv`, 35,701 bytes, SHA-256 `b9d3355e98282f0ffc8978450fc2c13a44d3ff0833791af38fec2eb249724b98`;
276 command lines match the pattern, 5 of them in macro definitions and docs). Other registrations in the core: `Lean.Option.register` for `max_memory`, `timeout` and `verbose` (`Lean/Shell.lean`,
command-line settings) and `registerTraceClass` (`trace.*`): none skips a check. By first name component: pp 75, linter 38, backward 27, compiler 14, **debug 11**, tactic 10, trace 8, grind 6, and
the rest.

The eleven under `debug`, each with its file; the first four are the ones whose effect is to skip a check or to put a term in the user's place, and the rule refuses the whole prefix:

| Option | File | Effect |
|---|---|---|
| `debug.skipKernelTC` | `Lean/Environment.lean:76` | `addDecl` adds the declaration without the kernel's check (`Lean/AddDecl.lean:25`); `bv_decide` then does not check its LRAT proof (`Lean/Elab/Tactic/BVDecide.lean:42`) |
| `debug.byAsSorry` | `Lean/Elab/Term/TermElabM.lean:1458` | replaces a `by` block with `sorry` when the expected type is a proposition (`TermElabM.lean:1469`) |
| `debug.proofAsSorry` | `Lean/Elab/MutualDef.lean:502` | replaces the body of a theorem with `sorry` (`MutualDef.lean:510`) |
| `debug.terminalTacticsAsSorry` | `Lean/Meta/Tactic/Util.lean:17` | `omega` and `grind` close a goal with `sorry` (`Omega/Frontend.lean:684`, `Grind/Main.lean:245`) |
| `debug.definition.wf.replaceRecApps` | `Lean/Elab/PreDefinition/WF/Fix.lean:22` | extra type checking of the well-founded translation (adds a check) |
| `debug.moduleNameAtTimeout` | `Lean/CoreM.lean:474` | the module's name in a timeout message |
| `debug.rawDecreasingByGoal` | `Lean/Elab/PreDefinition/WF/Basic.lean:16` | shows the raw `decreasing_by` goal |
| `debug.simp.check.have` | `Lean/Meta/Tactic/Simp/Main.lean:27` | `simp` consistency checks (adds a check) |
| `debug.tactic.simp.checkDefEqAttr` | `Lean/Meta/Tactic/Simp/SimpTheorems.lean:46` | a check of `dsimp` rewrite rules |
| `debug.tactic.try.onlyUserSuggestions` | `Lean/Elab/Tactic/Try.lean:27` | `try?` skips its built-in suggestions |
| `debug.autoTry.showEdits` | `Lean/Elab/Tactic/AutoTry.lean:88` | a message per suggestion |

Outside `debug` (the other 260), read by name and description for "kernel", "sorry", "skip", "unsafe", "native", "trust", "axiom", "solver", "exec", "process", "file", "path", "disable", "ignore", "check":
none skips a check of `addDecl` or the kernel or puts a term in the user's place. Read and found harmless: `warn.sorry` (`Lean/AddDecl.lean:71`: only the warning; a `sorry` is still `sorryAx`, which the
axiom audit refuses by name), `allowUnsafeReducibility` (reducibility attributes), `bootstrap.genMatcherCode` (code generation of matchers), `bootstrap.inductiveCheckResultingUniverse` (the
universe rule of a command; the kernel still checks the type), `Elab.async` (where elaboration runs), `maxHeartbeats` and `maxRecDepth` (limits), `hygiene`, `debugAssertions` (the `debug_assert!`
syntax; the name does not begin with `debug.`, and the rule does not refuse it), `warningAsError`, `sym.debug` (invariant checks), `tactic.skipAssignedInstances` (`rw` and `simp` skip synthesizing an assigned instance), the `trace`, `pp`, `linter` and `format` families.

**One outside `debug`, added by name: `sat.solver`** (`Lean/Meta/Tactic/BVDecide/Attr.lean:29`, a `String`): "If this is set to something besides the empty string they will use that binary." `bv_decide` runs the
named binary while Lean elaborates. Its answer is an LRAT proof that the checker verifies, so the option cannot make `bv_decide` prove a falsehood; but the file would choose a program to run at the
build, which the scan exists to prevent. The snapshot's eleven prover files hold no `set_option` at all (grep), so the rule costs them nothing. The rule: `DENY_OPT_PREFIXES='debug.'` and `DENY_OPTIONS='sat.solver'` in the script, each refusal naming the option
and the reason; the message names this note.

`set_option` is read as a token: `set_option` bounded by non-identifier characters, then the option's name, which may be on a later line (comments and blank lines between are blanks) or quoted
(`«debug».skipKernelTC`, `set_option«debug».x`). The self-test tries the eleven `debug` names and a twelfth, `debug.anythingElse`, in every form, `set_option maxHeartbeats 400000 in`,
`debugAssertions`, `maxRecDepth`, `linter.unusedVariables`, `pp.all`, `autoImplicit`, `sat.timeout` and `sat.solverX` (admitted), a pending `set_option` at the end of a file (no refusal), and the words in a
comment, a string and other names (`my_set_option`, `set_option_debug`, `x.set_option`: admitted).

## 5. The snapshot, end to end (item 5)

`docs/notes/m8-t5k/snapshot.sh` builds `build/m8-t5k-snapshot` from this branch's `lean/`, `scripts/`, `docs/promise/` and `Makefile`, the three provers' `lean/ProofRegression/` read with
`git ls-tree -r --name-only <branch> lean/ProofRegression` and `git show <branch>:<path>`, the doc of `M8-T5` and the goldens each model's `SOURCE` names; no worktree, no branch.
Revisions: M8-T3a `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`, M8-T3b `132a3b71ee58fefa2b816ed46a0d8db642d8441d`, M8-T3c `c8f261e6e0f015c04062986ab9e5f57be85f9889`, M8-T5 `32ad3a4be01660137ff3deb4e90e36238bbeb094`.

`ACHATES_CLI=$PWD/bin/achates make proofs` in the snapshot: **exit 0, 41 s** (`build/t5k/snap-proofs.log`). The scan ran first (`== the source refusal (check-proof-statements.sh --scan)`, no
output), then `lake build`, the models, the audit (`audit-axioms: ok`; the four `bv_decide` axioms listed apart: `Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_11` and `ax_5`,
`Crc32Step.crc32Step_is_crc32_byte_step._native.bv_decide.ax_11`, `PopTricks.popTricks_counts_set_bits._native.bv_decide.ax_9`), then the whole check:
`check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`. The listing's header (`build/proof-statements.txt` of the snapshot): `# check_statements: 11 modules, 262
declarations, 220 without a source range left out, 4 axioms left to the audit, 24 verified, 0 refused`.

The probes, each added to the snapshot in turn and removed (`scripts/proofs.sh`, so the scan and, if it had passed, the build; `find lean/.lake -name '<probe>*.olean'` finds none):

| Probe | Source | Result |
|---|---|---|
| `Order.lean` | the second opinion's, `git show M8-T5:tests/fixtures/review/M8-T7-r4/Order.lean` | exit 1: `lean/ProofRegression/Order.lean:4: uses \`run_cmd\`` … `nothing was built`; no olean |
| `QuotedAttribute.lean` | the second opinion's | exit 1: `lean/ProofRegression/QuotedAttribute.lean:4: the attribute \`command_elab\` registers code that runs while Lean elaborates`; no olean |
| `ProbeQ.lean` | the reviewer's, from `docs/reviews/promise-final-r4.md` on `M8-T5` (P2), as written | exit 1: `lean/ProofRegression/ProbeQ.lean:8: the attribute \`command_elab\` …`; no olean |

`ProbeQ`'s `setParam` by another means (the scan not run): the probe's `setParam` takes the triple of the older library; since M8-T5j the attribute holds an `Instance` record, so the plant's copy
(`build/t5k/probes/ProbeQ.lean`) takes the record of the honest `ProofRegression.GcdRec.gcd_correct` and sets it on `gcd_weak : ∀ (a b : JInt), True`, with a witness record on `gcd_weak_w`, by the
same quoted `@[«command_elab» Lean.Parser.Command.check]` and `#check 0`. A copy of the snapshot (`build/m8-t5k-plantq`), `lake build ProofRegression` directly: exit 0 (the module builds, the tag is
set). `check_statements.lean` on that plant: header `…, 24 verified, 2 refused`; the statement line `ProofRegression.ProbeQ.gcd_weak funCorrect 833ae01b…` is there, and

```
refused	ProofRegression.ProbeQ.gcd_weak	template funCorrect type rule for ProofRegression.ProbeQ.gcd_weak: expected: ∀ (a b : JInt),   0 ≤ BitVec.toInt a ∧ 0 ≤ BitVec.toInt b →     tricky.RecursionGcd.gcd a b = JResult.ok (BitVec.ofNat 32 ((BitVec.toNat a).gcd (BitVec.toNat b))) actual: ∀ (a b : JInt), True
refused	ProofRegression.ProbeQ.gcd_weak_w	template funCorrect type rule for ProofRegression.ProbeQ.gcd_weak: expected: … actual: ∀ (a b : JInt), True
```

`scripts/check-proof-statements.sh --root build/m8-t5k-plantq --listing …` (the probe file moved out, so that the scan passes): exit 1, `REFUSED, ProofRegression.ProbeQ.gcd_weak is refused by the recomputation
of its tag (AchatesProof.Templates.verify): template funCorrect type rule for …` and the same for the witness; `--scan` on the plant with the file: exit 1, `command_elab`.

`python3 -I build/t5k/r4/reproduce.py "$PWD" --ref HEAD` (the four files of `tests/fixtures/review/M8-T7-r4` read from `M8-T5` into `build/t5k/r4/`; the driver reads the named revision's scripts and builds
a minimal Lake package under `build/`): `control: ordinary command_elab refused before build`, `F1: closed: refused before elaboration`, `F2: closed: refused before elaboration`, exit 0.

`bash scripts/proofs-plant.sh` (5 m 0 s): ok, 41 steps, including the new ones (a tag by hand or by `run_cmd` refused by `make proofs` before any build; built by Lake directly and listed with its tag;
the stand-in's `verify` refusing `refusedByVerify`: the listing's `refused` line, the header `3 verified, 1 refused`, the check's refusal by name and reason, `make proofs` failing at its last step).

## Acceptance

| Command | Exit | Wall |
|---|---:|---:|
| `bash scripts/check-proof-statements.sh --self-test` | 0 | about 20 s |
| `bash scripts/gate.sh --self-test` | 0 | 139 s |
| `ACHATES_CLI=… make proofs` in the snapshot | 0 | 41 s |
| `bash tests/fixtures/review/M8-T1b/run.sh` | 0 | 6.1 s |
| `bash tests/fixtures/review/M8-T5i/run.sh` | 0 | 2.5 s |
| `bash scripts/proofs-plant.sh` | 0 | 300 s |
| `make gate` (lane T, once) | 1 (over budget only; every step ok) | 960 s |
