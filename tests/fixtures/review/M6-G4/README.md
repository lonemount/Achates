# review/M6-G4: checker document fixtures and DF8

Reviewer's set for M6-G4's round 1 on the code (`docs/reviews/M6-G4.md`). It reads the branch as `docs/fixture-format.md` section 15,
the M6-G4 note (`docs/notes/m6-g4.md`, DF1 to DF8) and `docs/ownership.md` section 1, *Limits*, write it. No file here starts with the
fixture marker, so nothing here is a fixture of the format: a review set judges its own documents with its own tools (DF1).

## The property

- **The reader's refusal inside the unit is decided (DF5 item 2; fixture-format 15).** A document fixture's document is read by DF2's
  reader in the build (the control's CLI) and inside the extraction unit. Under a planted component the unit's reading may refuse where
  the control's build did not. Every such refusal is the unit's `manifest-failed` (or `document-mismatch`, DF2 (e)), "whatever reader
  refuses: the build's, or a planted one", never an internal error. An internal error whose innermost frame is not a trusted
  component's is F4 for the runner (`RunCatalog.dumpFailures`, `docs/mutation.md`): a harness error, the class that round 2's F2 closed.
- **The lint and the build (DF1, DF2, DF5 item 1).** A `.ir` outside `java/document/<Name>.ir`, a stem twin, a forbidden field, no method
  part, a wrong `source` or `compilers`, a `<clinit>` selector and a header CR are lint errors at their line. A document that is invalid,
  that has `classes`, a call, a `throw` or a parameter `kind`, a compiler other than javac, a class outside `document`, a selector that
  names no method or two, or a name that `docs/naming.md` refuses is a build error at its file; the valid ones are built. A parameter
  `kind` is refused whichever rule reaches it first: an unknown kind by 10e's V-SYN-2, `marker` on a method that is no marker method by
  V-MARK-1, and a marker declaration that 10e admits by DF2 (b)'s own clause ("Since M6-T3b's grammar", below).
- **DF8, now TB.** The text's checker gives round 1's F1 loop its manifest (the bound is never met); the catalog's
  `own-statics-store-into-owned-tree-allowed` on it ends at once with the bound's limit and no manifest; without the bound's call it does
  not end. Since M6-G4-r's R4 the bound is TB (below).

## The checks (`run.sh`)

| Check | What | Expected |
|---|---|---|
| 1 | control build and dump of `DocStaticAlias.ir`; P1, P2, P3 dumps and `evidence --mutation-rows` | dump = the two goldens; each plant's part `manifest-failed` or `document-mismatch`; evidence closes `fail` |
| 2 | `tools/probes.py lint`: 18 files in a scratch root | `expected/lint.txt` (file, line, rule); 3 valid |
| 3 | `tools/probes.py build`: 22 documents in a scratch root | `expected/build.txt` (file, line, rule, validator rule or DF2's phrase); 3 built |
| 4 | `probes/selfmove.json`: `achates check`; then with P4a and P4 | `expected/selfmove.txt`; P4a: exit 0, `expected/selfmove-p4a.txt`; P4: exit 2, TB's message for an array path (DF8's before), no manifest |
| 5 (`--deep`) | P5 on `probes/selfmove.json` | still running at 6 CPU s |
| 6 (`--deep`) | check 3's scratch root built with P6, with P7, and with both | the lines of `expected/build.txt` that each build loses are B14Kind's, B21Default's, and both, and no other |

## The plants (`tools/plants.py`)

Each is a copy of one product source, compiled against the install's jars and put first on the CLI's class path. A plant whose text or
patch does not apply fails the set.

| Plant | Source | What it changes |
|---|---|---|
| P1 `p1-compiler` | `IrReader` | a method's `compiler` `javac` is read as `ecj` |
| P2 `p2-id` | `IrReader` | each method id's class is read one package down (`document.X` as `document.sub.X`), the ids' order kept |
| P3 `p3-nn1` | `IrValidator` | the catalog's `ir-validator-nn1-adjacent-only` (a validator refusal; the control of check 1) |
| P4a `p4a-selfmove` | `MethodAnalysis` | the catalog's `own-statics-store-into-owned-tree-allowed` (P4 until R4) |
| P4 `p4-selfmove-no-tj2` | `MethodAnalysis` | P4a, and the move as before TJ2: `move` returns `rewriteMove(...)` without `tj2(...)` around it |
| P5 `p5-selfmove-no-tj2-no-tb` | `MethodAnalysis` | P4, and TB's call `checkPathLimit(st);` at the statement dispatcher removed (DF8's `arrayPathLimit.check(st);` before) |
| P6 `p6-unknown-kind` | `IrValidator` | a parameter's `kind` counts only when it is `marker`: an unknown kind is read as no kind, so neither V-SYN-2 nor V-MARK-1 is reported for it |
| P7 `p7-no-kind-clause` | `DocumentInput` | DF2 (b)'s clause "no parameter with a `kind` member" dropped (its `refuse` call made an empty block) |

## Finding F1 (round 1): the reader's own DF2 checks refuse inside the unit as an internal error

`DocumentInput.read` (`frontend/cli`) is DF2's one reader: it runs the IR reader, then DF2 (b), (c) and (f) on what it read, then DF2 (e).
Its (b) and (c) refusals throw `IllegalArgumentException` (`DocumentInput.refuse`). At the build that is a build error, as DF5 item 1
wants. Inside the unit `GoldenIr.unit` takes it as a `RuntimeException`: `internal-error`, with the innermost frame
`achates.cli.DocumentInput.refuse`. `PartFailures.status` reads that as `error`, and `RunCatalog.dumpFailures` as F4.

On the branch, P1 and P2 give, in the dump and in `evidence --mutation-rows`:

```
internal-error: document: java.lang.IllegalArgumentException at achates.cli.DocumentInput.refuse: document fixture: every method's compiler is javac
internal-error: document: java.lang.IllegalArgumentException at achates.cli.DocumentInput.refuse: document fixture: every class belongs to package document
mutation-close	evidence	error	1	1	0	0	1
```

P3, whose refusal is the IR validator's `IrException`, gives `manifest-failed` and closes `fail`. So the outcome depends on which check of
the reader refuses, and for two of them it is a harness error. No catalog entry reaches it today: none of the six `ir` patches changes a
method's compiler, id or a constant's class, and no `own` patch touches `FunctionNames`. A planted reader that misreads one of those
members does (P1, P2), and DF5 names that class ("whatever reader refuses ... or a planted one").

Repair (the builder's): every refusal of `DocumentInput.read` inside the unit is a decided failure (`manifest-failed`, or
`document-mismatch` for DF2 (e)), for example by an exception that `GoldenIr.unit` takes as it takes `IrException` and `OwnException`;
at the build it stays a build error with its message. Add a plant of this class, with the real `DocumentInput.read` over a planted reader
below it, beside DP3 and DP4's seams, which replace `DocumentInput.read` whole and so never run its checks. A copy of `DocumentInput`
whose `refuse` throws `OwnException` (tried in review, not committed) makes P1 and P2 `manifest-failed` and evidence close `fail`.

## Since M6-G4-r's R4 (reviewer, 2026-10-21): TB in DF8's place

M6-G4 reached `main` by a replay by role (decision "M6-G4-merge"); its trusted step, DF8, was not carried. TB, M6-T4b-f1's bound on
`main` (`MethodAnalysis.checkPathLimit`, called at the statement dispatcher after `budget.take`), stands in its place (item 2): no path of
the state and no shape of the method's own summary has more than L steps, L the most levels among the types of the method's parameters
and locals, its `new`s' classes and its assigned calls' results. On `probes/selfmove.json` (locals `[[I`, `[I` and `I`, no class type)
L is 2, DF8's D.

The catalog's patch alone no longer makes the loop on `main`: TJ2 (`tj2`, around `rewriteMove` in `move`) leaves out every tail of a
rewritten path that the slot's type does not give, so the paths stay within the types' levels and the planted checker ends with a
manifest, `REJECTED STATIC_ARRAY_WRITE@12` (the entry's bug: no `ALIAS_STORE`), at exit 0. Check 4 keeps that as P4a, pinned. To reach
the bound, P4 is P4a with the move as it was before TJ2 (round 1's F1 loop again): TB ends it with
`document.S#loop()V: the array path S(document.T#R:[[I)[k][k][k] has 3 steps, more than L = 2 (the limit on paths)`, then `OwnChecker`'s
section 1 "Limits" and "no manifest", exit 2, no manifest file; the message keeps "array path" for a path of index steps. P5 is P4 with
TB's call removed and is still running at 6 CPU seconds. Nothing either check asked is dropped: the exit, the absent manifest, the path's
form, the limit 2, section 1's "Limits" and the CPU limit stay. `docs/reviews/M6-G4-r.md`, "R4".

## Since M6-T3b's grammar (reviewer, 2026-10-22): the parameter kind `marker`

M6-T3b (`c2963f941`, on `main` and merged here at `409094428`) gave the grammar its first parameter kind: `docs/ir-spec.md` 2.3's
optional `"kind":"marker"`, whose 10e rows are V-MARK-1 (only the last descriptor parameter of a `$default` static method or of an
`<init>`, with its marker type and both flags false), V-MARK-2 and V-TYP-1's exception, and whose V-SYN-2 row "permits the optional `kind`
member only on a parameter, with the value `"marker"`; it is absent otherwise". Before it, every `kind` was an unknown member (V-SYN-2),
so B14Kind, whose parameter of `f(I)I` had `"kind":"marker"`, was pinned at V-SYN-2. Under 10e that document breaks V-MARK-1 instead, and
the set's check 3 was red on that line in M6-G4-r's R5 for round 4 (`docs/runs/M6.md`, "M6-G4-r — R5 for round 4"). The product is
right and the probe was stale: the cause is `main`'s grammar, and neither F3's repair nor any reader of this branch moved it.

The probe's point is DF2's "no parameter `kind`" (the M6-G4 note, DF2 (b); fixture-format 15): a document that carries a parameter kind
never builds. Under 10e that takes three probes, one for each rule that can reach a kind first, and no pin is loosened:
- **B14Kind** now has `"kind":"other"`, a kind that the grammar does not have: still V-SYN-2, and its line of `expected/build.txt` is
  unchanged. A reader that accepts an unknown kind makes it red: P6 (check 6) gives DF2 (b)'s phrase on that line, and P6 with P7 gives
  DF2 (e)'s (the writer drops the member).
- **B20Mark** is B14Kind's document as it was, `marker` on `f(I)I`: V-MARK-1, the text's new reading, pinned.
- **B21Default** is a marker declaration that every rule of 10e admits, `f$default(ILjava/lang/Object;)I` with its last parameter
  `{"name":"m","type":"Ljava/lang/Object;","nullable":false,"unsigned":false,"kind":"marker"}` and a body that never names it, beside
  `f()I`. The IR reader takes it, so DF2 (b)'s own clause is what refuses it: `document fixture: no parameter kind member`. Before
  M6-T3b no document reached that clause (the validator refused every kind first), and the module test's marker case (`DocumentFixtureTest`)
  still has a marker of type `I` on `f(I)I`, which the validator refuses; B21Default is the probe that reaches the clause. P7 (check 6)
  drops the clause, and the document builds, with two indexed methods.

Check 6 (`--deep`) runs those plants on check 3's scratch root and asks that each loses exactly its probes' lines. The run that showed it
(2026-10-22, before the commit): P6 loses B14Kind's line alone, P7 B21Default's alone, both plants both lines; each planted build gives
every other of the 19 lines of `expected/build.txt` as pinned. The text cited for the document kind in `tools/probes.py`'s docstring is
now fixture-format section 15 (section 14 is the stop fixtures since R4's renumbering; the docstring had been missed).

## Cost

About 24 CPU s for the gate part alone on lane S1 (cores 12 to 15, E-cores), 31 with `--deep` (before check 6). With the three kind
probes and check 6 (2026-10-22, lane L1, cores 8 and 10, host load 7.7 to 9.0): the gate part 15.4 CPU s (W12.3 s), `--deep` 25.0
(W20.7 s), check 6's two javac and three builds included. No check has a wall-clock limit: checks 4 and 5 are bounded by `ulimit -t`
(CPU seconds). One JVM at a time, each with `-XX:ActiveProcessorCount=1`.
