# M8-T4b — what inspecting Lean 4.34.1 showed (builder, 2026-10-25)

The task: `scripts/check_statements.lean` refused the declarations Lean realizes on first use in a proof's module ("M8-T3a → M8-T4", (a); "M8-T3c → M8-T4"), and
`scripts/proof-models.sh --update` refused `import AchatesExec.Jdk.Math` ((b)). Decision "M8-T4b" has the rule; this note has what it rests on.

## The evidence

- **Before** (the version on `main`), on the modules of `M8-T3a` and `M8-T3c` (seven modules, a scratch copy with the real `AchatesProof.Templates` and the two
  accessors appended): 8 statements with their templates, and 9 refused declarations that no person wrote: `tricky.AlgoBinSearch.search.loop1.eq_def` and
  `.fixpoint_induct`, `tricky.AlgoGcdIter.gcdEuclid.loop0.eq_def`, `tricky.AlgoGcdIter.gcdSubtract.loop0.eq_def`, `tricky.AlgoNestedLoops.triSum.loop0.eq_def`
  and `.loop1.eq_def`, `tricky.AlgoPrecondition.dotPrefix.loop0.eq_def`, `tricky.AlgoWrapSum.sum.loop0.eq_def`, `tricky.RecursionGcd.gcd.eq_def`. The old script
  takes 7.0 s on them.
- **After**, on the modules of `M8-T3a`, `M8-T3b` and `M8-T3c` together (eleven modules, 12 theorems): exactly the 12 statements remain, each with its template
  and the doc's fingerprint; 57 realized names are left out (`# left out:` lines); 7.3 s. (A first version took 106 s: it recomputed the imports of a module for
  each name, with a linear search of the module names for each import; the closures are now computed once per checked module.)
- Why `eq_<n>` could not simply stay skipped by Lean's `Name.isInternalDetail`: it also skips `theorem eq_5 : P`. And why it cannot simply be dropped: the
  equations of a `match` (`f.match_1.eq_1`, `Java.checkNonnull.real.match_1.eq_1` of the library) are made on first use too and are not reserved names.

## Facts about Lean 4.34.1 the rule uses (each seen by running it)

- `f.eq_def`, `f.eq_unfold`, `f.eq_<n>` of a safe definition, `f.fixpoint_induct` of a `partial_fixpoint` function, `f.induct` of a structural or well-founded one
  are reserved (`Lean.isReservedName`); the prover's `rw [f.eq_1]`, `unfold f`, `simp [f]` or `have := @f.fixpoint_induct` makes Lean add them to the module of the
  proof (the first module that asks), so `definedIn` sees them there.
- A reserved name cannot be declared by hand: `theorem _root_.tricky.AlgoGcdIter.gcdEuclid.loop0.eq_def : True := trivial` stops the build with "is a reserved name"
  (in a namespace the same text is another, unreserved, name). `def late …` after `theorem late.eq_1 : …` or `late.induct` is refused ("has already been
  declared"); after `theorem late.fixpoint_induct` (with `partial_fixpoint`) it is accepted. Hence rule 1(b) of the decision.
- `Lean.Meta.isMatchEqName?` (the predicate for `m.eq_<n>`, `m.splitter`) starts with `privateToUserName? p`, which is `none` for a name that is not private: the
  equations of `ProofRegression.X.elemsOf.match_1` are not reserved, and are in the environment. A hand-written `theorem twice.match_1.eq_9` for the matcher of a function of the same module is
  refused by Lean as reserved.
- The matcher table (`Lean.Meta.Match.Extension.extension`) is a persistent extension whose state is built from its imported entries only by
  `importModules (loadExts := true)`; without it `Lean.Meta.isMatcherCore` is false for every imported matcher. Its imported entries (`getModuleEntries`) are there
  either way, and the script reads those.
- `Name.isInternalDetail` also skips `match_<n>`, `proof_<n>`, `omega_<n>` and any part starting with `_`, all names a person can write.

## The plant

`scripts/proofs-plant.sh` (about 5 minutes) gained the cases above. Until M8-T1b defines `templateOf?` and `witnessOf?` in `lean/AchatesProof/Templates.lean`, the
plant puts the stand-in `scripts/proofs-plant/Templates.lean` in its copy and leaves out the two modules that need the real macros (`TemplateChecks`,
`ProofSupportAudit`); the selection is by the two definitions (`^def (AchatesProof\.)?templateOf?`), no longer by the file. When M8-T1b merges, the plant would use
the real attributes, which validate the fingerprint at the attribute (so the plant's two fingerprint cases cannot be written with them): the lane-T session that
runs the gate with M8-T1b merged decides whether the plant keeps the stand-in always (the check is exercised on the attributes alone either way).

## The source-level refusal (O1 of the review of M8-T1b; a continue session on lane T)

`scripts/check-proof-statements.sh` reads the source of the files under `lean/ProofRegression/` (not `Models/`; and the root `lean/ProofRegression.lean`) before
any build and refuses, with file and line: the text `achates_template` or `achates_witness_of` anywhere (comments and strings too), a command of `DENY_COMMANDS`
or an attribute of `DENY_ATTRS` (or `builtin_*`) as a token of the code, a block comment, string or `@[` list left open. The reader (`scan_file`, an awk
state machine) blanks comments (`--`, nested `/- -/`), strings (escapes and gaps), raw strings (`r"…"`, `r#"…"#`), character literals (`'"'`, `'\"'`, against the prime
of `x'`) and `«…»` names, keeps the text of `{…}` in a string as code, and looks for whole tokens (a name's `.` and prime are part of it: `Foo.macro`, `prefix'`,
`elab_as_elim` are no hit). Its limits: not Lean's parser; a Lean-valid interpolation with a string inside a string can hide a `run_tac` (the one term-level word
of the list); a lone `\r` is no line end. Each of these was checked by running it: the 11 files of `M8-T3a`, `M8-T3b` and `M8-T3c` (`git show <branch>:<path>`, a
copy under `build/m8-t4b-root/`) pass (`check-proof-statements: ok`), and the self-test (3 s) has the eleven words of the brief and every word of the lists, the
modifiers before a command, the hand tags, the attribute lists over two lines, and the hiding attempts (a raw string ending in a backslash, `'"'`, `«x--»`, a quote
in a comment, a nested comment closed or still open), with two mutations that it catches (the scan switched off: 85 failures; raw strings not read: 2).

A word of the list in a comment does not matter (the provers' files say "syntax check" in doc comments and pass); `achates_template` in a comment is refused on
purpose: the macros need no spelling of the attribute, and a plain text search does not depend on the reader being right.

The root `lean/ProofRegression.lean` is scanned too, though the statement listing does not read it (its module is not in the list `check()` builds from the
files under `ProofRegression/`): a `theorem` written in the root would never be listed. A finding in `STATUS.md`.

**The plant after M8-T1b and the source-level refusal (decided in this session).** The plant keeps the stand-in `scripts/proofs-plant/Templates.lean` always
(`standin` is gone): the real attribute checks the fingerprint, so the plant's fingerprint fault cannot be written with it, and a file of `lean/ProofRegression/`
may no longer write the attribute, so the stand-in defines two commands, `plant_tag "<name>" "<fingerprint>" <theorem>` and `plant_witness <theorem> <witness>`
(`attribute [..] decl`, in AchatesProof, which the refusal does not read), and the plant's statements and faults use them. The copy of AchatesProof leaves out the
four modules that import the real `Templates` (`TemplateChecks`, `TemplateImportChecks`, `TemplateWitnessChecks`, `ProofSupportAudit`). New cases (24 in all, 3 m 47 s):
a tag written by hand builds under `make proofs` and is refused by the statement check with its lines before any build (no `build/check-statements.log`); a tag
set by `run_cmd` builds, is listed by `check_statements.lean` with its tag, and is refused with its line. A plant on the real macros and the real doc waits for M8-T5
(the real `fingerprints` are those of the draft's blocks, which are not on `main`).
