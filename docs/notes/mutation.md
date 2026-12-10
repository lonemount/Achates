# Rewrite mutants (M2-T11)

The test writer may not read `frontend/{lift,structure,emit}`, so it cannot write a `replace-def` of a Java method. The planted bugs of the structurer and the emitter are rewrites of their *output*: a structurer bug shows as wrong IR, an emitter bug as wrong Lean. Decision "M2-T11" in `docs/decisions.md`; the table of names is in `plan/M2-tasks.md` (M2-T11). This file fixes what each rewrite matches.

## The entries and the hook

```toml
[[mutant]]
id = "ir-break-outer"
component = "structure"          # lift or structure for an ir-rewrite, emit for a lean-rewrite
kind = "ir-rewrite"              # or "lean-rewrite"
rewrite = "break-outer"          # a name below; there is no target and no replacement
jvms = "§6.5 goto"
caught_by = "diff:smoke, then diff:quick; <the fixture or program that should catch it>"
```

- A rewrite entry is caught by `diff:<profile>` alone (`smoke` or `quick`), in the order written. Conformance has no structurer to hit, and a proof module has no document. `RunCatalog` refuses an entry that names another suite.
- `achates diff` and `achates lean` take the hidden options `--ir-rewrite <name>`, `--lean-rewrite <name>` and `--rewrite-report <file>`. `RunCatalog` runs `achates diff --method all --profile <p> --ir-rewrite <name> --rewrite-report <file>` on a scratch root (a copy of `lean/`, the checkout's other files linked, its own `build/` and memo store): the tree is never written.
  - `--ir-rewrite` is applied to each IR document right after the lifter (and, once M2-T2c wires it, the structurer) and before the emitter: the fixtures' documents and each chunk of generated programs. The Lean that is built and run is the emission of the rewritten document.
  - `--lean-rewrite` is applied to the modules the emitter wrote, before they are written and built. A pack of several fixtures (`PackagePlan`) is rewritten the same way as each member.
  - A unit's memo key is the hash of its Lean modules, so a mutant's results never meet the unmutated ones.
- The report is one line, `rewrite=<kind>:<name> places=<n> units=<n> changed=<n> skipped=<n>` (`places` matches applied, `units` methods or modules changed, `changed` documents or packages that had one, `skipped` IR places left out, below). **`places=0` and a passing run is "not applicable"**: no document of the run has the pattern, a gap in the fixtures for the test writer, never a catch. `places=0` and a failing run is a harness error. With places, a method that fails is "caught"; every method passing is "survived"; a package that does not build, or an emitter refusal, is "does not compile" (a broken rewrite or a broken emitter, never a catch).
- Every rewrite applies at every place it matches, in every document of the run, and is deterministic.

## IR rewrites (`IrRewrites`)

A *place* is one match, numbered by a traversal that does not depend on which places are applied: statements in text order, the arms of an `if` before what follows it, an outline's body where its `outlined` statement stands (docs/ir-spec.md 3.5), a dropped arm still numbered. All six apply to lifted methods only; a refused method passes through.

**A place whose result is not a valid document is not a place** (`skipped` counts them). The validator of `docs/ir-spec.md` sections 10 and 10a decides (a statement after one that cannot complete, a local read before it is assigned, a method that ends normally). The rewrite applies every place of a method; if that method is then invalid, the places are tried one at a time in order and each is kept when the method stays valid. A planted bug that the document cannot hold is not planted; that is the only reason a place is left out.

| `rewrite` | A place is | What it becomes |
|---|---|---|
| `break-outer` | a `break t` whose target `t` is a `loop` that has another `loop` around it (the nearest `loop` among the statements that enclose it, blocks and outlines looked through), and that is **not the first** `break t` of its loop in text order | `break o`, `o` the id of that outer loop. The first `break` of each inner loop stays, so the loop can still end where it did; a loop with one `break`, or with no loop around it, has no place |
| `continue-as-break` | every `continue t` | `break t` |
| `drop-else` | an `if` whose `else` is not empty | the same `if` with `else` empty (the dropped arm's own places are numbered, not applied) |
| `swap-arms` | an `if` whose two arms differ | `then` and `else` exchanged, `cond` and `line` kept |
| `cmp-strict` | an `if` whose `cond` is `icmplt`, `icmple`, `icmpgt` or `icmpge` | `icmple`, `icmplt`, `icmpge`, `icmpgt`. `icmpeq` and `icmpne` have no place |
| `fallthrough-break` | a `break t` inside a `switch` (its cases, its `default`, anything nested in them) where the `switch` is a statement of the `body` of the `block` `t`, that block is followed by another statement in its own array, and something (a `loop` or `block`) encloses the block | `break p`, `p` the nearest `loop` or `block` that encloses the block `t`. The case that fell into the code after block `t` now ends, as if the source had a `break` there. A block that is the last statement of its array, or that nothing encloses, has no place |

Where a place is taken, nothing else of the document changes: labels, ids, `locals`, `outlines` and every other statement are as the lifter and the structurer wrote them.

## Lean rewrites (`LeanRewrites`)

Text edits of the modules, in the shapes `docs/naming.md` ("Control flow (M2)") fixes. A definition runs from its `def` line to the next line that starts at the left margin. Every module of the package is read; only `Funs.lean` has these shapes.

| `rewrite` | A place is | What it becomes |
|---|---|---|
| `exit-tag-swap` | a call of a loop function: `let (…, tagN) ← [_root_.]<name>.loop<k> …` or `let tagN ← …` (a loop with two or more exits; an outlined block's call is not one), when the lines after it in the same definition test `tagN = 0` or `tagN = 1` | in those lines, `tagN = 0` and `tagN = 1` exchanged (`tagN = 10` is not touched). With two exits only `= 0` is tested and becomes `= 1`: the arm of exit 0 now runs for tag 1. The exits inside the loop's own function are not changed |
| `tuple-swap` | an exit `.ok (c₁, …, cₖ)` on one line of a loop function `def <name>.loop<k> … : JResult (T₁ × … × Tₖ) := do` that has two components of the same type, not `Nat` (the tag), where the two components differ as text | the first such pair (lowest `i`, then lowest `j`) exchanged in that exit. The call sites are not changed, so the caller reads the values in the wrong order. A function whose result is not a tuple, or a tuple of different types, has no place; the components are split at the commas outside parentheses |

## What is not here

- `RunCatalog` does not know the names: the CLI refuses an unknown one (exit 2, a harness error in the record). A new rewrite is a decision entry and a row in M2-T11's table, added at the architect's next checkpoint, then a case in `IrRewritesTest` or `LeanRewritesTest` (`frontend/cli`).
- Until M2-T2c wires the structurer into the CLI, the lifter's documents have no `if`, loop or switch, so every IR rewrite and every Lean rewrite is "not applicable" in a real run. The rewrites are tested on hand-built documents and Lean text (`IrRewritesTest`, `LeanRewritesTest`), on the spec's `m2-*` documents through `achates lean --ir-rewrite`, and the plumbing of a catch on a trial rewrite (a Lean rewrite of `Java.iadd` to `Java.isub`, not kept) through `RunCatalog` and `achates diff`: caught at `diff:smoke`, 12,813 mismatches.

# Java patches (M3-T18)

Decision "M3-mutkinds". A planted bug in a trusted Java component (`lift`, `structure`, `own`, `emit`, `kotlin`, `ir`) is a patch of that module's source, built in a scratch copy; the product has no code for it. This section says how `mutation/RunCatalog.java` does it. It prints no patch text, and neither does any output of the runner.

## The entry and the patch

```toml
[[mutant]]
id = "own-off-alias-store-params-borrowed"   # lower-case words and digits joined by hyphens: it names the patch file
component = "own"                            # lift, structure, own, emit, kotlin or ir: the module frontend/<component>
kind = "java-patch"
bug = "..."                                  # what the component does instead (the test writer's)
spec = "docs/ownership.md section 6, rule: params-borrowed (ALIAS_STORE)"
caught_by = "diff:smoke, then diff:quick; evidence:all; OwnStoreRowAlias (rowAlias)"
```

- `jvms` is optional. `target`, `replacement` and `rewrite` are refused. The suites are `diff:smoke`, `diff:quick` and `evidence:all`, run in the order written; `conformance:`, `proofs:` and any other profile are refused. In an entry of another kind the word `evidence:all` is prose, as before.
- The patch is `mutation/patches/<id>.patch`, the output of `git diff` at the root of the checkout. It changes existing `.java` files under `frontend/<component>/src/main/java/` and adds, removes, renames, re-modes or encodes (binary) none. The runner reads the `diff --git` headers and refuses anything else before it builds. The test writer never opens these files; a builder writes them from `bug` and `spec`; the reviewer checks each against its entry.
- It is applied by `git apply -p1` to a scratch copy of the module's sources (`<scratch>/jp/<id>/tree`), with no fuzz. A patch that does not apply is **stale**: a finding for a builder (a trusted change moved the code), never a catch or a survivor, and not memoized. The message names the file and line `git apply` gives and never a line of the source.

## The build

- All main sources of the module are compiled, not only the patched file, with the Gradle build's options (`JavaModulePlugin`): `--release 21`, `-encoding UTF-8`, `-Xlint:all -Werror`, by the JDK that runs the runner (in process, `javax.tools`). The class path is the jars of the checkout's CLI install (`frontend/cli/build/install/achates/lib`) except the module's own jar and the third-party Kotlin jars, which are named by artifact id and numeric version (`<id>-<digit>….jar`), never by the prefix `kotlin-`: `kotlin-build-tools-api`, `kotlin-compiler-embeddable`, `kotlin-daemon-embeddable`, `kotlin-metadata-jvm`, `kotlin-reflect`, `kotlin-script-runtime` and `kotlin-stdlib`. Achates' own `kotlin-<v>.jar`, `kotlinx-coroutines-core-jvm` and every other jar stay. The compiler's five jars (all but `kotlin-metadata-jvm` and `kotlin-stdlib`) are left out for every module, because no planted module compiles against them. `kotlin-metadata-jvm` and `kotlin-stdlib` stay for the module `kotlin` alone (`DECLARED_KOTLIN_LIBRARIES`): its build declares the metadata reader and its sources import `kotlin.Metadata` and `kotlin.metadata.*`, so without them the control of a `component = "kotlin"` entry could not compile. A module that does not compile is **does not compile**, never a catch; its message is the first diagnostic (file, line and message, no source line).
- The jar keeps every entry of the installed jar that is not a class (the manifest, the resources) and takes the compiled classes. The mutant's CLI is a copy of the whole install with that one jar replaced, run as `<copy>/bin/achates`. The checkout, its build directories and its install are only read.
- The **control** of a component is built by the same path from the unpatched sources, once per run of the runner. Each suite an entry names must pass on it first, in full (no stop at the first mismatch), and its text is memoized as the other controls are, under the kind `jp:<component>:<suite>`. So a mutant differs from its control by the patch alone.

## The suites

- Both run on the scratch root `<scratch>/jp-root`: a real copy of `lean/` (not a link, see below) with `tests/values` copied and the checkout's other files linked in; the fixtures are those of the checkout, built by `achates fixtures build` into the checkout's `build/fixtures` (read with `--built`). The memo store is `<scratch>/jp-cache`, the same for the control and every mutant of the run.
  - A result is keyed by the Lean modules, the manifest and the inputs of its unit (`DiffUnits`), so a result that a mutant reads from the store is one it would compute, and a bug that changes a manifest or a module changes the key. A mutant's results never meet the checkout's store.
- `diff:<profile>` is `achates diff --method all --profile <profile> --stop-at-first-mismatch` with the mutant's CLI (the generated programs are included, as for the other kinds).
- `evidence:all` is `achates evidence --all` with the mutant's CLI, the same root, `--built` and `--cache`. The CLI needed nothing new for this: `evidence` already takes `--root`, `--built` and `--cache`. **How it gets the differential's results:** it builds the units of `achates diff` for the same fixtures with the same configuration (`DiffUnits.config`, profile `quick`), and looks each method's result up in the store under that key; a result that a `diff:quick` run of the same entry stored is read, and one that is not is computed once and stored (M3-T6: never a second run of a unit). The extraction (lifter, structurer, checker, emitter) is live, so the manifests it judges and compares with the header are the mutant's; the results it compares with `tests/fixtures/expected/evidence` are read from the checkout, which is not written (`--update` is never given).

## `changed` and the verdicts

- **`changed`** is the number of fixture parts (a compiler and a fixture: `javac/java/arrays/ArrInt`) with a file that differs between the control's dump and the mutant's, or that only one of them has. The dump is `achates fixtures dump` (a hidden command of the CLI, `FixturesCommand.Dump`): the IR document, the manifest and the Lean modules of each active fixture, or `<compiler>/<fixture>.error` when the lifter, the structurer, the checker or the emitter now fails on it (unlike `fixtures ir` and `lean`, which stop at the first failure). It counts fixtures, not the methods in them, and not generated programs. A fixture that waits for a task of `STATUS.md` "Waiting fixtures" is not in the dump (nor in a suite) until its task is done; `--check-patches --with-waiting` includes them.
- **caught**: a suite fails where the control passed, and `changed` is above 0. The record says how: `heap violation` (the differential's `[heap-shape: …]`, or a monitor check of `evidence`), `mismatch` (a differential mismatch), `verdict or reasons` (a part's header against the manifest) or `error` (a trusted component that refuses or fails on a part the control handled: V-IDX-1 of the validator, an extraction failure; for the differential, error rows with no mismatch). The way is in the column "Op" of the table; the column "Result" has `caught: <how> (changed <n>)`. Errors are counted apart from the oracles' catches by that column, so C1 can read both.
- **survived**: `changed` above 0 and every suite passes. A test gap (PLAN §9.5).
- **not applicable**: `changed` is 0 and every suite passes. No fixture reaches the bug: a gap for the test writer. While the fixtures of an entry wait for their tasks the entry is this.
- **harness error**: a suite fails with `changed` 0, a suite ends in neither 0 nor 1, the patch file is missing or is not a patch of the component, the dump fails. Not memoized; the runner exits 2.
- **stale**, **does not compile**: above.
- The memo key of an entry holds every field, `bug` and `spec` included, and the SHA-256 of the patch file's bytes (`mutation/patches` is not among the code roots, so another entry's patch does not move it). `stale` and harness errors are not kept.

## `--check-patches [--with-waiting] [--only id,id]`

For each `java-patch` entry: the patch is checked, applied, the module compiled and `changed` counted; no suite, no memo. One line each (`applies, compiles, changed <n>`, or why not); exit 0 when every entry has a patch that applies and compiles, and, with `--with-waiting`, changes some part (`fixtures build --with-waiting` and `fixtures dump --with-waiting` then include the fixtures that wait). Without it `changed 0` is printed with a note and is not a failure. A missing patch is a failure (use `--only` while a patch is not written). The builder, the reviewer and triage use it.

## `--catalog file`

`--catalog` reads another catalog (the builder's trial; the patches stay `mutation/patches/<id>.patch`). The default is `mutation/catalog.toml`.

## The control failure M3-F4 saw

A `diff:quick` control in a scratch copy failed once, after `lake build` had to rebuild, on `…/control/lean/.lake/build/ir/AchatesExec/Java/Bool.c.o.export: no such file or directory` (126 method errors). **Not reproduced and the cause is not established**; nothing was run only to see it. From the code:

- The copy shares nothing with the checkout: `lean/.lake` is a real directory, `cp -a` keeps mtimes and the copy's `lake build AchatesExec` should find its traces valid, so "had to rebuild" says the copy's build was not up to date, and a missing `.c.o.export` that Lake itself writes says a second Lake wrote or removed files of the same directory.
- `diff()` makes the scratch root `<dir>/diff-root` with `lean` a **symbolic link** to `<dir>/lean`. The CLI takes `<root>/lean` as the library: `LeanBuild.library` runs `lake build AchatesExec` with that path (once per process, by the string of the path), and each generated package's `lakefile.toml` requires `Achates` by the same path (`LeanPackage.lakefile`). Lake works out the dependency's package directory from that path without resolving the link, while `cp -a`, the control's own build and any run in `<dir>/lean` see the real one. The same directory can therefore be built under two names by Lake processes that do not share a lock (`LeanBuild`'s lock is in-process; the packages are built `--jobs` at a time).
- That fits the one failure (a rebuild in the copy, two writers of `Bool.c.o.export`, a unit's build seeing a file removed by the other, once under load) and the run after it, which had no differential entry and so no `diff-root`.

It is a candidate and no more. The `java-patch` kind does not meet it by design: its scratch root `jp-root` holds a **real** copy of `lean/`, so the library is one directory under one name. The first run of a `java-patch` suite does `lake build AchatesExec` in that copy once, in `LeanBuild.library`, before any unit. If the failure shows again on a `replace-def` or rewrite control, the thing to try is the same: make `<dir>/diff-root/lean` real (a copy, or the root be `<dir>` itself) and see whether it goes. Triage owns that run (M3-T15a).
