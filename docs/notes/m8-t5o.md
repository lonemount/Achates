# M8-T5o: the suite's walk by entry kind, the key as a tree, step 0, the plant tools removed

(builder, 2026-10-27, lane T cores 0,2,4,6; branch `M8-T5o` from `40a532682`, `Merge M8-T5n`. `plan/M8-tasks.md` on branch `M8-T5`, "M8-T5o", items 1 to 7; decision
"M8-T5b", round 7, items 63, 65, 66, 69 and 70; `docs/notes/m8-t5b-binding.md`, "The tree, the names and the configuration (round 7)".)

No trusted path is touched (`lean/AchatesProof/BuildConfig/` is read, not changed): the work is `scripts/proof-suite.sh`, `scripts/check-proof-statements.sh`,
`scripts/proof-models.sh`, `scripts/proofs.sh`, `scripts/gate.sh`, `docs/proof-regression.md`, two scripts removed and this note. No review file (CLAUDE.md's list of paths).

## 1. The walk by kind (`scripts/proof-suite.sh`)

`_lean_walk <root> <Lib>` reads `lean/<Lib>.lean`, `lean/<Lib>` and everything under it with `find -P … -printf '%y %p\0'` (lstat: a link is `l`, whatever its target),
NUL-separated, with the status of `find` carried as a last record (`rc=<n>`) because the walk is read through a process substitution. A directory (`d`) is walked, a regular
file (`f`) is a module when its name ends in `.lean` (`lean_files`) and data otherwise (`suite_data`: a regular file named `SOURCE`), and every other kind is a refusal made
by the definition: one line on stderr, status 1, from `_lean_walk` itself, which `lean_files`, `suite_files`, `suite_modules`, `suite_data` and `lean_modules` all return.
The `-type l` branches of the old `lean_files` and `suite_data` are gone.

- **The line.** `proof-suite: lean/ProofRegression/Linked is a symbolic link: the suite admits directories and regular files only` (kinds: a symbolic link, a socket, a named pipe, a block
  device, a character device, else `an entry of kind 'x'`). One line, for the first refused entry in `LC_ALL=C` order of the path, so the line does not depend on the order of the directory.
- **Beyond the entry's list**, each a refusal in the same function: the root file that is a directory (`lean/ProofRegression.lean is a directory: the root module is a regular
  file`), the library's directory that is a regular file, a name with a newline (the lists are lines; the path is printed `%q`-quoted), a directory that `find` cannot read
  (`lean/ProofRegression cannot be read: find reported an error (above)`; the self-test plants it only when not root). Soundness over coverage: a tree the definition cannot
  read in full is not a tree with fewer files.
- **A bug the plants found in the first draft:** `lean_modules` read `lean_files` through `done < <(…)`, which loses the status, so `suite_modules` returned 0 on a link. The
  self-test's `refused_all` runs the four functions on every plant and caught it; `lean_modules` now captures the list first (`files="$(lean_files …)" || return 1`).
- **Unchanged:** the name rule (a `.lean` file whose path has a component that is no module name is the same error, in `lean_modules`); a non-`.lean` regular file is
  data; `LC_ALL=C sort`; an absent root or library has no entry and no refusal.
- **`--self-test`** gains (all in `scripts/proof-suite.sh --self-test`, each by the four functions: exit 1, the line first on stderr, nothing on stdout): a directory link;
  under `Models/`; a `.lean` link to a file outside the tree and to one inside; a dangling link named `X.lean`; a link whose name is no `.lean`; a `SOURCE` that is a link; a link as the
  root file; a link as the library directory, and a dangling one; a link under `AchatesProof` (`lean_modules AchatesProof` and `lean_files AchatesProof`, with the suite's walk
  unaffected); the root file as a directory; the library's directory as a file; a newline in a name; two links (the first by path, not by directory order); a fifo, and a fifo
  named `X.lean` (`mkfifo` present here); an unreadable directory (not root); an absent root. A socket has no plant (bash cannot make one without another tool; the kind is
  in the same `case`).

## 2. Every reader stops on the status

| Reader | How it stops | Exit, first stderr line | Plant |
|---|---|---|---|
| `scripts/check-proof-statements.sh` (`scan_sources`; the full check's `suite_modules`, `lean_modules "$here" AchatesProof`) | `x="$(suite_modules …)" \|\| die …`, `files="$(suite_files …)" \|\| die …`: no call in a pipeline | exit 2 (`die`, as for a file that is no module name before); the definition's line is first, then `check-proof-statements: the suite of <root> is refused by scripts/proof-suite.sh (its line above): nothing was scanned` | its `--self-test`: `--scan` and the full check on a directory link: exit, first line, empty stdout, no `scan_sources` line, the probe behind the link never reported |
| `scripts/proofs.sh` | `suite=` and `library=` are computed before step 0, before the `mkdir` | exit 1; the definition's line, then `proofs: FAIL: the suite is refused by scripts/proof-suite.sh (its line above): nothing was run` | the gate's step tests, through `scripts/proofs.sh --root <plant>`: nine tree plants (below) |
| `scripts/proof-models.sh --check`, `--named` | `model_dirs` reads the two lists apart (`suite_files`, `suite_data`) and returns 1; `check` and `named` capture it (`dirs="$(model_dirs)" \|\| die …`) and read it from a here-string, not a process substitution | exit 2; the definition's line first; nothing on stdout (a partial list of goldens would be a key) | its `--self-test`: `--check` and `--named` on a directory link, then the link removed and the models check again |
| `scripts/scan_sources.lean`, `scripts/check_statements.lean` | they take the lists as arguments; the shell stops before calling them | (the two rows above) | — |
| `scripts/gate.sh`'s `proofs_tree` | see 3 | — | the `pk()` tests |

`scripts/exec-keywords.sh` (a gate step) has a walk of its own (`find … -name '*.lean' -type f` over the two libraries); it is no reader of the suite's definition (the entry
lists none), it reads code for forbidden words, and a link is simply not read by it. A tree with a link is refused by `make proofs` in the same gate; I did not change it.

## 3. The key (`scripts/gate.sh`)

`PROOFS_PATHS` gains `lean/ProofRegression`, `lean/ProofRegression.lean`, `lean/lakefile.lean` (absent on `main`). `proofs_tree` no longer sources the definition: the file table
keeps every file under the suite root, and the appended listing is `find -P … -printf '%y %p %l\n'` over `lean/ProofRegression.lean`, `lean/ProofRegression`, and, beyond the
entry's list, `lean/AchatesProof.lean` and `lean/AchatesProof` (the library's tree is refused by `make proofs` in the same way, so a link there must move the key as well; `tree_files`
cannot see it, ignored or not), `LC_ALL=C sort`, nothing of a target read. A root that cannot be read is no key (`return 1`, empty: the step's fallback key, `MEMO_TREE`, applies).

**Where I read the entry two ways and chose.** Item 2 says "a refusal is no key: no cached pass is read and the step runs `make proofs`, which fails at its `suite=` line; the
builder uses the form `gate.sh` already has for a key it cannot compute". Item 3's test says the key before and after a directory link differ, and after the link's target path
changes they differ. The two cannot both hold if "no key" is an empty output: two refused trees would both have the empty key. I took the second as the test and the first as
its purpose: **a refused tree has a key (it includes the listing: kind, path, target) and no pass is stored under it**, because a pass is stored only by a run of `make proofs`
that passed, and that run fails at its `suite=` line on any tree with the same listing. The step runs `make proofs`, which fails: the plants show it (2 above). The form for a key
that cannot be computed (an empty `BG_TREE`, which falls back to the whole checkout's hash) remains only for a root `find` cannot read. If the architect wants the empty key
for a refusal as well, it is one line (`suite_files . > /dev/null 2>&1 || return 1` in `proofs_tree`) and the target-path test goes; the second opinion's `key.sh`
accepts either ("Refusing to make a key is also safe; reusing the old passing key is not").

The `pk()` tests (in `scripts/gate.sh --self-test`) gain: a file under the suite root that is neither Lean nor `SOURCE` moves the key; `lean/lakefile.lean` appearing moves it;
the key returns when they go; a directory link moves it, is the same twice, moves again when the path it names changes (`ln -sfn`), and the key returns when the link goes; a
dangling `.lean` link; a link under the library; a fifo; and an ignored directory link and an ignored `.lean` link (the file table has neither; `.gitignore` itself is no part of
the key). The tests of `docs/notes/n.md` and the like (not in the key) are unchanged.

`tests/fixtures/review/M8-T7-r6/key.sh` (the second opinion's), run from a copy of the branch's fixtures against this tree: **exit 0, `M8-T7-r6: ok (the linked directory
invalidates the proof key)`** (the branch made a key for the refused tree and it differs from the key before; the script's other arm, no key, is also accepted). Its reading that a change to the
target's bytes moves the key is not this rule's (decision "M8-T5b", round 7, item 70): the step refuses whatever the target holds, so the key is read from the listing and nothing of a target.

## 4. Step 0 (`scripts/proofs.sh`)

Before step 1 (`lake build AchatesProof`, Lake's first read of the lakefile): `lean/lakefile.lean` present (a file or a link) is `proofs: REFUSED, lean/lakefile.lean exists: Lake
would read it before lean/lakefile.toml`; for each of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, a missing pin is `proofs: REFUSED, lean/AchatesProof/BuildConfig/<f>
is missing: it is the pin of lean/<f>`, and a missing or different configuration file is `proofs: REFUSED, lean/<f> differs from its pin lean/AchatesProof/BuildConfig/<f>`
(`cmp -s`); exit 1, nothing built. The header lists nine steps, "0." first, with the reason. The gate's step tests (`scripts/gate.sh --self-test`) run a fresh, never-built plant
for each of: `leanOptions` gaining `debug.skipKernelTC = true`; the lakefile differing by one byte; a different manifest; a different toolchain; an empty `lean/lakefile.lean`; the same as a link;
a missing pin; a changed pin; a configuration file gone. Each: exit 1, the line above first on stderr, a `== 0.` line and no `== 1.` line on stdout, **no `lean/.lake`** (a Lake run would make it), and
the probe in the plant (`run_cmd Lean.logError "M8_T5O_CONFIG_ELABORATED"`) never reported. The unchanged configuration passes step 0 in the three existing order plants (each now
asserts a `== 0.` and a `== 1.` line and no `proofs: REFUSED`); the plants' lakefile is named `Achates`, as the real manifest names the package.

Tree plants through the same entry point (`tree_plant`; each: exit 1, the definition's line first and `proofs: FAIL:` second on stderr, **no output on stdout**, no `lean/.lake`, the file
behind the entry never elaborated): the second opinion's directory link, a `.lean` link to a file outside the suite, a link as the root file, a link as the library directory, a
directory link under `Models/`, one under `AchatesProof`, a dangling `.lean` link, a fifo.

## 5. The plant tools

`grep -rn 'proofs-plant\|audit-plant'` over `Makefile`, `scripts/`, `docs/`, `tests/`, `mutation/` and the rest of the tree (not `.git`, `build/`, `.lake`): the two scripts and
`scripts/proofs-plant/Templates.lean` (the stand-in) are read by no product and no review set; the other hits are `STATUS.md` (the two findings, marked repaired by this task),
`docs/proof-regression.md` (the two rows, replaced by one that says where the plants live: the self-tests), and the closed milestone's notes, runs and decisions, which describe
what they were (left as written). `scripts/proofs-plant.sh`, `scripts/audit-plant.sh` and `scripts/proofs-plant/` removed (`git rm`).

## 6. The snapshot and the plants, end to end

The snapshot (`docs/notes/m8-t5m/snapshot.sh build/m8-t5o/snapshot`): this checkout's `lean/` (its `.lake`), `scripts/`, `Makefile`; the doc of branch `M8-T5`; the files of
`lean/ProofRegression/` of `M8-T3a` (`9d034924e`), `M8-T3b` (`132a3b71e`) and `M8-T3c` (`c8f261e6e`) by `git show`; the models' goldens: 47 files from three branches. `ACHATES_CLI=bin/achates
make proofs` in it:

```
exit 0 (18.4 s the first time, 10.1 s the second: the listing of the unchanged compiled modules audited and decided again)
== 0. the build's configuration (lean/AchatesProof/BuildConfig/)       (lean/lakefile.toml, lean/lake-manifest.json and lean/lean-toolchain are their pins; no lean/lakefile.lean)
== 2.                                                                  scan_sources: 39 files admitted
== 3.                                                                  proof-models: ok (9 model(s) match the emitter)
== 6. # check_statements: 39 modules, 536 declarations, 379 without a source range left out, 4 axioms left to the audit, 24 verified, 0 refused; 2354 declarations of the library audited
== 7.                                                                  audit-axioms: 2890 declarations audited, 1752 use standard axioms; audit-axioms: ok
== 8.                                                                  check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)
```

(logs `build/m8-t5o/snapshot-proofs-1.log`, 44,208 bytes, sha256 `028624d819f36177…`; `-2.log`, 41,588, `f4ad63111c7ee88e…`.)

The plants, each added to a fresh copy of the snapshot, `scripts/proofs.sh --root <copy>` (`docs/notes/m8-t5o/plants.sh build/m8-t5o/snapshot <dir>`, output `docs/notes/m8-t5o/plants.log`, 1,682 bytes):

| Plant | Result |
|---|---|
| the second opinion's directory link, `lean/ProofRegression/Linked -> ../../payload`, `Probe.lean` = `tests/fixtures/review/M8-T7-r6/LinkedProbe.lean` | exit 1; first stderr line `proof-suite: lean/ProofRegression/Linked is a symbolic link: the suite admits directories and regular files only`; no `== n.` line; `M8_T7_R6_LINK_ELABORATED` never printed; no `.olean` of `Linked` under the plant's `lean/.lake/`; no step 5 |
| the reviewer's `Probe6.lean` (round 6, F20; the reviewer's text; its effect is a trace line) | exit 1 at step 2: `scan_sources: REFUSED, lean/ProofRegression/Probe6.lean:6:36: Lean.ofReduceBool outside nativeReductionNames`; `M8_T5_R6_REDUCEBOOL` never printed; no olean of it; no step 5 |
| `leanOptions = { autoImplicit = false, debug.skipKernelTC = true }` | exit 1 at step 0: `proofs: REFUSED, lean/lakefile.toml differs from its pin lean/AchatesProof/BuildConfig/lakefile.toml`; no `== 1.` line |
| an empty `lean/lakefile.lean` | exit 1 at step 0: `proofs: REFUSED, lean/lakefile.lean exists: Lake would read it before lean/lakefile.toml`; no `== 1.` line |

The earlier plants (`docs/notes/m8-t5m/plants.sh build/m8-t5o/snapshot build/m8-t5o/plants-t5m`, 12 plants, 97 s, exit 0; the log is 6,213 bytes, `99359d9da23c3208…`): `Interpolation.lean` as
given and under `import AchatesProof`, `QuotedAttribute.lean` and `Order.lean` both ways, `Models/Probe.lean` and `_nd`'s file: refused at step 2, no step 5. `RootVacuous.lean` as given
and with `exact False.elim hpre`: they stop at step 3 (`Models/. has no SOURCE`, the stand-in model) because `contradiction` is admitted since M8-T5n, so the scan no longer refuses the first
at step 2 as it did in M8-T5m's table. The vacuous statement in the root module over a real model, and its control in a child module: built (step 5) and refused at step 8 for want of a witness.

The review sets (the second opinion's and the reviewer's, taken from branch `M8-T5` into `build/m8-t5o/review/` by `git show`, run with this checkout as the root):

| Command | Exit, result |
|---|---|
| `M8-T7-r6/key.sh $PWD` | 0: `M8-T7-r6: ok (the linked directory invalidates the proof key)` |
| `M8-T7-r6/run.sh $PWD` | 0: its key line, then `M8-T7-r6: ok (the linked source is refused before the suite build)` (its Lake control builds the linked file and prints the message; the scan then refuses with a line naming `Linked`) |
| `M8-T7-r5/run.sh $PWD` | 0: `F1: ok`, `F2: ok`, `control: ok` |
| `tests/fixtures/review/M8-T5l/run.sh` (as M8-T5n's reviewer left it) | 0: `M8-T5l review: ok` |
| `M8-T1b/run.sh`, `M8-T5i/run.sh`, `M8-T5j/run.sh`, `M8-T5e/run.sh` | each 0: `<set> review: ok` |
| `tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh build/m8-t5o/snapshot <dir>` | **exit 2**, last line `audit-internal-name: _nd: the run did not reach the audit: …/proofs-_nd.log`: `make proofs` stops at step 2 (`ProbeNd.lean:14:36: Lean.Parser.Tactic.nativeDecide outside admittedKinds`), as in M8-T5m; it did before this task |
| `docs/notes/m8-t5m/past-the-scan.sh build/m8-t5o/snapshot <dir> _nd`, and `nd` | each exit 0: the listing has the `native_decide` auxiliary axiom; the audit exits 1: `audit-axioms: REFUSED, ProofRegression.ProbeNd._nd uses the axiom …_nd._native.native_decide.ax_1` (and `nd` likewise): the property of decision "M8-T5b", round 7, item 69 (b), holds |

## 7. Checks run

`scripts/proof-suite.sh --self-test`, `scripts/check-proof-statements.sh --self-test`, `scripts/audit-axioms.sh --self-test`, `scripts/proof-models.sh --self-test` and
`scripts/gate.sh --self-test` (508 checks, `self-test: all ok`, 153 s): green. `make proofs` on this checkout: ok. `docs/proof-regression.md` ("The commands", "What the statement
check refuses", "The axiom audit"): the walk by kind, step 0, the key's listing, the plants' home.

## 8. The gate

`make gate` on lane T, resumed once (the tool ended the first invocation at its limit): **over budget only**, every one of the 174 step rows ok (147 ran, 27 memoized), no cap, cancellation or wall-limit stop; wall 1,226.1 s, judged 4,681.5 of 2,400 CPU s (Q=4); counts under CLAUDE.md and is not rerun. Table and the two logs' sizes and checksums: `docs/notes/m8-t5o-gate.md`.
