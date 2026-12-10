status: approved

Diff range: `main...M4-T4b`.

M4-T4b implements object emission and the typed runtime bridge in PLAN §§6.3, 7,
8 and D7/D9/D10/D11; `docs/naming.md` Names/Overloads, Fields (M4), Exceptions,
Generated code (M4) and Runtime/Bridge; `docs/ownership.md` §§2–5.1 and 9;
`docs/ir-spec.md` M4 nodes and §11 examples; `docs/value-format.md` §§2, 5, 6 and 9.

The public emitter validates, checks ownership and emits only accepted methods.
Checker classifications select structures and formats, including the hand-written
`class` record regression under an accepting checked manifest. Constructors use
zero receivers, return the constructed object and have no receiver post-state.
Instance writes return whole roots; mixed field/index paths reread each parent
for every write-back. Narrow field/local/argument/result conversions use their
sealed operations. Throws use closed JExn chains. The two independent naming
implementations preserve complete parameter and return descriptors.

The bridge adds explicit finite object schemas and generated projection/update
formats. Descriptor-only readers still reject object descriptors; `Ty.toType`
uses `Empty` for an object schema and generated `Fmt.obj` supplies the actual
structure type. The reader preserves type recursively over every field. The
reconstruction theorem states child inverses, unique names, lookups and coverage;
a concrete two-field codec proves the unconditional instance. The 66 Java object
vectors pin errors, ordering, canonical output and depth boundaries. Their Lean
schemas are generated from the vector class tables; they test value decoding,
not a runtime class-table parser. Runtime code contains no forbidden keyword or
Lean import.

Validation and limitations: see `docs/notes/m4-t4b-emitter.md`. All active goldens
are unchanged; no golden or verdict fixture was rewritten. Six specification
examples run 23 accepted methods on 138 JVM comparison rows. Additional IR tests
cover two sibling field/index call write-backs, narrow fields and a class-null
local. The real `achates run` executes a primitive-parameter constructor and its
object output is decoded by the Java codec. Ordinary object signatures and
instance receiver CLI inputs still need M4-T15b's class-table integration.

The reviewer step BEFORE round 1 is required by plan/M4-tasks.md M4-T4b: update
`review/M3-T4a` (Reemit3), `review/M2-T6a` (Reemit2), `review/M1-S1` (Reemit),
`review/M2-T3b` (Emit) to derive the object forms from the approved text on this
branch's hand-written documents, and `review/M3-D2spike` to compare emitted object
operation names with the sealed set. Builder-trusted cannot edit those paths.
The sets run against real object goldens at M4-T2a's activation. Merge after
review approval and M4-T10, as the task requires.

Acceptance is blocked at the review fixtures, so the task is still in progress.
The foreground gate ran once at `a10902cd`, failed in 470.0/600 seconds, and had
no budget/cap failure. M4-T2b's review set still requires the accepted M4 call
`c01_use_mk` to stop at this task's old emitter guard, and pins `d08_this_chain`
constructor overloads as UNNAMED because `V` was unsupported. Its 197 ownership
expectations agree; its probe/random JVM comparisons and plants pass. The
reviewer must also derive these two updates in `tools/judge2b.py` and
`expected/probes.txt` before round 1. Builder-trusted has not edited any reviewer
fixture. The complete table, cancellations and continuation are in the note.


The affected deep invocation ran once, failed in 313.3 seconds in its gate
prefix at M3-T3b's `Overload` pins. This document is newly admitted by the full
array descriptor suffix; the affected expected files are
`review/M3-T3b/expected/{javac,ecj}/Overload.own.txt`. Its header anticipates that
update, and its reader at `tools/Judge.java:578` must also derive quoting for
components containing `[`. Both compilers' 72 model runs have zero divergence;
other expectation files, random checks and plants pass. The reviewer must make
these additional updates independently. No affected deep tests, deep conformance
or deep differential were reached; generator at scale was not run. Review
requires the remaining acceptance checks after these fixture handoffs, with
all existing comparisons retained.

## Reviewer step before round 1 (reviewer, 2026-10-06)

`plan/M4-tasks.md`, M4-T4b: the re-emitters learn the object forms from the text, on this branch's hand-written documents
(`review/M3-T4a`'s Reemit3, `review/M2-T6a`'s Reemit2, `review/M1-S1`'s Reemit, `review/M2-T3b`'s Emit); `review/M3-D2spike` compares the
names the emitter writes for objects with the sealed set; the sets run on the real goldens at M4-T2a's activation. Also the two sets the
request names as red for the change (`review/M4-T2b`, `review/M3-T3b`), derived again from the text. Not a round: no verdict on the diff
yet. Two findings came out of it and are filed as fixtures (`review/M4-T4b/`, the set of this task, red on the branch by design).

**Property** (the request's, PLAN §6.3, `docs/ownership.md` section 9): for every document, the five modules the product writes are what
`docs/naming.md` gives for the facts the checker hands the emitter, and the package computes what the JVM computes for every method the
checker accepts.

### What each set learned

- **The object forms' reading** is review/M4-T4a's `Reemit4` (approved at M4-T4a round 3), now fed what the emitter reads from the checker:
  `review/M3-T4a/tools/CheckerFacts.java` runs the product checker on the same bytes and hands its type classes, manifest entries and
  resolution to `Reemit4.Facts` (the resolution's statement addresses walked over the maps of the JSON reader; a path's index expression
  written by the IR writer's own node writer and read back). Before this step it had been compared with pins and the JVM only, never with
  the product. Against the 992 goldens and the product it was wrong in five places, all readings of M3's or M4's text that no pin of
  M4-T4a reached (no pin moved): the liveness of "Roots and snapshots" (a heap access with a usable path reads the root and the locals of
  the path's index expressions, never the base local); a constructor's one component (its returns and its entry); the temporaries in the
  order the text writes them, a path's index expression rendered where its step is read (the approved goldens `review/M3-T4b/Checks` line
  55 and `Snapshots` pin the product's order); an unreachable store's `let _ ←` with its temporary reserved (`review/M3-T1a/Nulls`); a
  `const null` stored into a row (`review/M3-T3a/NullFlow`). `review/M4-T4a/README.md` lists them.
- **`review/M1-S1`** (`tools/Reemit.java`, the base of the other three): the structures of `Types` by its own type classes of
  `docs/ownership.md` section 3 (the least fixed point of rules 1 and 2, the leaf rule; never `kind` alone), the formats of `Bridge`, the
  names of "Names" and "Overloads" (`new`, the descriptors verbatim, rule 2's quoting), and a record of M4 outside the M1 to M3 readers as a
  body of M3 is (a constructor, an instance method, a class type, a field place, `new`, `throw`, a call with a `dispatch` or of a
  descriptor the goldens of M1 to M3 never call). `Goldens` hands the golden's class records to the reading. New check:
  `tools/m4/ObjectsBlocks.java` against the product, block by block, on 141 documents of M4 (the spec's six M4 examples, review/M4-T4a's
  17, the M4-T2b probes): all the same. 43.6 CPU s alone at load 8 to 11.
- **`review/M2-T6a`** (Reemit2 through the base): check 6, the same 141 documents, all the same (12 records of M2). 21.8 CPU s alone.
- **`review/M3-T4a`** (Reemit3 through the base, and Reemit4): check 7 judges **every golden in full** with Reemit4 over the checker's
  facts (992 of 992, the bodies of M3 included, which check 1 judges block by block; a planted golden seen); check 8, Reemit3 block by
  block on the spec's examples and review/M4-T4a's documents (23 the same). 42.8 CPU s alone at load 12 to 15.
- **`review/M2-T3b`** (Emit): check 5 builds the product's package of review/M4-T4a's documents with a Java source (the library, no
  executable) and runs their `#eval`s against the JVM's `Check.java` lines and twelve bridge lines through each method's entry `«#call»`
  (constructors, an object argument with its members out of order, written receivers whole in `post`, narrow fields, a `long` field as a
  decimal string, a throw), the expected lines computed on the JVM (`tools/m4/BridgeJvm.java`): 17 values and 12 bridge lines equal (27
  and 12 with `--deep`). About 5.5 CPU s more (49 alone at load 26 to 29).
- **`review/M3-D2spike`**: check 6 reads every global the product writes in `Funs` and `Types` for the 141 documents of M4: the 51
  `Java.<name>`s are sealed (the ten field operations and `checkNonnull` among them), the 19 others are types and runtime values
  (`Option`, `Bool.false`, `JExn.sub` and its constants): no operation outside `Java`. Check 2 covers the object goldens from the activation.
- **`review/M4-T2b`** (the request's red set): `c01_use_mk` is now written (docs/naming.md, "Which methods": every accepted method), and the
  seven `UNNAMED` lines of `expected/probes.txt` (`d08`, `d09`, `d18` to `d20`, `d25`, `d26`: constructor overloads) went, because the
  suffix now names every overload by its descriptors; every other line of those probes is unchanged. 32.4 CPU s alone.
- **`review/M3-T3b`** (the request's red set at deep): `Overload.java`'s pin is now three entries derived from the text,
  `review.Overload.«f_[I_I»`, `«f_[[I_I»` (rule 2 quotes a component with `[`) and `g`; `tools/Judge.java`'s `lean` check quotes such a
  component. 35.7 CPU s alone.
- Re-run alone, all passing: `review/M4-T4a` (Reemit4 changed; every pin and reading unchanged), `M1-S2`, `M2-S1`, `M3-S1` (they compile
  the M1-S1 or M2-T6a tools).

The documents of M4: `review/M3-T4a/tools/objdocs.py` (the spec's M4 examples, the M4-T2b probes, the M4-T3a fixtures, seeded random
documents of the M4-T3a author's generator) and `tools/BuilderDocs.java` (this branch's hand-written documents: frontend/emit's
`ObjectPathsRunTest#document`, `NodesOfM4Test#objects`, `#calls`, `#throwing`, built by the test classes themselves).

### Findings (fixtures in `review/M4-T4b/`, red on the branch)

**F1. The checker's numbering of a dropped object result, against M4-T4a's approved pin** (`review/M4-T4b/run.sh`, check 1).
"Roots and snapshots" numbers every allocation statement, "a call with an array or an object as its result" included, reached or not,
and `docs/ownership.md` 5.1 rule 6 says "a call that returns an array or an object is an allocation site": `DropCall`'s `mk();` then
`u = new K()` gives the `new` the root `«#A1»`. The product writes `«#A0»`: the emitter takes `n` from the checker's resolution, and the
checker numbers only the calls whose result is assigned. M4-T4a's verdict held M4-T4b's emitter to its pins "unless the text changes
first" and recorded this one (its F6) for M4-T2b's checker; my M4-T2b review did not check it. Every other document of review/M4-T4a
equals its pin byte for byte (`All` and `LeafKind` against the checker's facts until M4-T16d, below). The fix is builder-trusted's on this
branch: the checker numbers the dropped call (`frontend/own`), or `docs/ownership.md` 5.1 rule 6 and "Roots and snapshots" say first that
a dropped result is no allocation statement, and the pin moves with the reason. A naming difference only: no value changes.

**F2. A constructor that writes another parameter loses the write** (`review/M4-T4b/run.sh`, check 4; `java/k`, `tools/ctorwrites.py`).
`docs/ownership.md` section 8 lists in a constructor's `writes` (and `updated`) every reference parameter it writes but the receiver, and
the checker accepts such constructors (review/M4-T3a's `ValueLeaveRoutes` has six, "ACCEPT, writes h" or "writes w"). `docs/naming.md`
says a constructor "has one component, the tree of its receiver, and writes nothing else", and the product follows that sentence: the
constructor's function returns `«#P0»` alone, its entry's written list is `[]`, and a caller binds `let wb1 ← C.new …` with no write-back.
On `java/k` (`Pt(Wrap w, int v) { w.n = v; this.x = v; }`, the same through a loop in `Q`, and the static callers `use`, `q` that read `w`
after the construction), with the checker accepting all four (each `writes [w]`):

| method | input | JVM | model |
|---|---|---|---|
| `k.Pt#<init>(Lk/Wrap;I)V` | `[{"n":7},3]` | `"ok":{"x":3},"post":[{"n":3}]` | `"ok":{"x":3},"post":[]` |
| `k.Pt#use(Lk/Wrap;I)I` | `[{"n":7},3]` | `"ok":303,"post":[{"n":3}]` | `"ok":703,"post":[{"n":7}]` |
| `k.Q#<init>(Lk/Wrap;I)V` | `[{"n":7},3]` | `"ok":{"x":2},"post":[{"n":2}]` | `"ok":{"x":2},"post":[]` |
| `k.Q#q(Lk/Wrap;I)I` | `[{"n":7},3]` | `"ok":2,"post":[{"n":2}]` | `"ok":2,"post":[{"n":7}]` |

An accepted method whose model gives another value than the JVM (`use`): the claim's first item (`docs/promise/same-behavior.md` 3.1) and
the written-parameters item fail. The text contradicts itself (section 8 of ownership and the constructor's sentence of naming; my M4-T4a
review did not see it), so the fix is a text change and the code with it, builder-trusted's on this branch: either a constructor's
components are its receiver's tree and then the written parameters (PLAN §6.3), its entry lists them, and its callers write them back as
for any callee; or the checker rejects a constructor that writes a parameter other than its receiver. The fixture accepts either: a method
the checker rejects is not asked (`-Dobjects.rejected=allowed`). The differential would show the constructors' `arity` at M4-T2b's
activation (review/M4-T3a's fixtures), and the callers' wrong values once a caller of such a constructor is a fixture.

### Notes (no fixture fails on them)

- **N1. The order of a store's lines.** The M3 table writes `alen(x)` "before the statement", and the M4 "Temporaries" puts "an index
  expression's divisions ... before the statement"; the product (on `main` too, M3-T4b) reads the place's path first, then the operation's
  index and value, then the operation, and the approved goldens pin it (`review/M3-T4b/Checks` line 55: `row1`, `q1`, the store). Reemit4
  takes that reading. A sentence in "A write goes to the root" would close it; no golden changes.
- **N2. The leaf rule.** The checker of this branch's base has no leaf rule (M4-T16d merged into `main` after the base), so a document with
  a leaf class (`LeafKind`, `All`, `m4-leaf`, `e06`) differs from the text's reading: the checks judge it against the checker's facts and
  name it "until M4-T16d" (review/M4-T4b check 1, `ObjectsBlocks`), and pass in both states. The counts of documents are lower bounds, so
  the sets pass after `main` (its M4-T2b set has one probe more) is merged.
- **N3. Fuel.** The product's fuel mode builds the object package; its functions take `fuel`, so review/M2-T3b's check modules run in
  fixpoint mode only (what `achates lean` writes).

### Three more sets red for the change, found by the gate and the runs alone

The builder's gate stopped at review/M4-T2b and its deep run at review/M3-T3b, so no set after them had run on the branch. The gate of
this step (below) stopped at review/M3-T16b; every set was then run alone, and three of mine were red for the change, each a stale pin of
the old state, derived again from the text:
- **`review/M3-T16b`**: `Props3.lean`'s reference writer and value generator match on `Val` and `Ty`, which now have the constructors of
  the text's table (`Ty.obj`, `Val.obj`, `Val.nullObj`): the two matches are total again (`docs/value-format.md` section 5 for the object
  writer; the generator makes no object type). Every property, pin and case unchanged (851 pins, 27,262 cases, 30,000 generated).
- **`review/M4-T1a`**: check 3's guards expected the emitter to stop on every construct of M4 naming M4-T4b, and the checker to give
  m4-objects no manifest (its overloaded constructors had no name). Now both run: the 12 documents are judged and written, with a function
  for exactly the methods the checker accepts (`Review4.guard`).
- **`review/M4-T1d`**: the emitter writes `c01_ctor_assigns_every_field` (an accepted constructor): the judge's expectation and the pin's
  `EMIT` line say `WROTE`.

### Gate (one run, foreground, on `13b6b45e`)

`make gate` once: **FAILED, 287.2 s of 600, at `review fixtures: M3-T16b`** (the stale match above, fixed after it); no budget or cap
failure. The pool stops at the first red set: `M2-T1a`, `M2-T1d` and the quick differential were cancelled, and the other review sets,
the goldens, the determinism check, conformance and evidence were not reached. The three sets of this step that ran passed under the cap:

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.4    598.1      0.4
achates fixtures lint                        ok                  1.0    596.9      0.9
achates fixtures build                       ok                  1.9    595.8      2.3
achates fixtures list                        ok                  0.9    593.8      1.0
no forbidden keyword in AchatesExec          ok                  0.1    592.8      0.0
mutation runner self-test                    ok                  2.7    592.5      3.7
make check-promise                           ok                  0.0    589.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.6      0.0
review fixtures: M3-T16b                     FAILED (1)        107.9    425.3     34.2
gradle build                                 ok                  1.4    596.9      0.7
review fixtures: M1-S1                       ok                 89.7    515.1     46.9     1.00     46.9   465/36767ms
review fixtures: M1-T6                       ok                 86.2    515.4     35.6     1.00     35.6   430/35176ms
review fixtures: M2-T1a                      cancelled             -        -        -
review fixtures: M2-T1d                      cancelled             -        -        -
review fixtures: M2-T3b                      ok                 67.1    429.0     47.4     1.00     47.4   463/42526ms
review fixtures: M3-T4a                      ok                158.5    515.7     45.4     1.00     45.4   940/82654ms
build of generated code                      ok                 71.5    515.8     22.5
diff --profile quick, fixtures + generated   cancelled             -        -        -
coverage rule (achates coverage)             ok                  2.0    592.9      1.5
licenses of the public fixtures (achates licenses check) ok                  0.4    592.8      0.3
total                                        FAILED            287.2    600.0
```

Not rerun (one gate). Instead every one of the 48 sets was run alone on the tree of the second commit of this step, one after the other,
host load 1 to 15: **47 pass; `review/M4-T4b` fails checks 1 and 4 (F1, F2), by design.** The builder's gate after the fixes runs them
all; while F1 and F2 stand it stops at `review/M4-T4b`.

### What the builder does next

Fix F1 and F2 on this branch (code, and text where the fix is the text), with `review/M4-T4b/run.sh` green and no other set changed; then
the remaining acceptance (`make gate`, `AFFECTED=1 make deep`) and the request for round 1.


## Builder continuation before round 1 (2026-10-06)

F1 and F2 are repaired on the task branch. Scan numbers a dropped reference
result even in unreachable code. Constructors return the built receiver, then
every written declared parameter in parameter order; callers write all those
components back, and bridge entries put the declared-parameter writes in post.
Naming now follows PLAN §6.3 and ownership §8, without changing a promise or
assumption word. This preserves the existing accepted constructor probes.

Validation: all 480 module tests pass; all 992 IR documents, 992 manifests and
4,960 Lean modules match the active goldens. The unchanged task review set
confirms every F1 pin matches and all four F2 JVM bridge lines are equal. It
still fails its hard-coded pin count (17 match, 0 differ, 2 leaf cases, while
the script requires 16 or 18) and nine Funs/Bridge comparisons whose independent
Reemit4 still returns only the constructor receiver. Check 3 still sees both
plants. Exact output and affected documents: docs/notes/m4-t4b-resume.md.

Main was attempted first, but its one conflict is review/M4-T2b/README.md and
the repository role check rejects the needed resolution outside the
builder-trusted allowlist. The merge was aborted; f4de9757 remains this fix's
base. A reviewer or human must merge main, preserving the branch's emitter/name
updates and main's leaf-rule notes. Then builder-trusted applies
docs/notes/m4-t4b-merge-integration.patch: the merged leaf example has 24
accepted methods/144 JVM rows, with readLone under closed_world and readBase
rejected. No reviewer set was edited by the builder.

Before round 1, the reviewer must also derive Reemit4's additional constructor
components from the amended text and correct the task set's fixed document
count without weakening its byte comparisons. Remaining gate/deep acceptance
then determines Done; this request is still in progress. Foreground gate table
and commit validation are recorded in the continuation note.

The required foreground gate ran once: budget-only failure, 603.5/600 s, all
completed steps passing and no cap/assertion failure. The quick differential
passes 8,169 methods / 1,777,166 rows with zero mismatches/errors. Four review
sets exhausted their slices; the task set and other queued checks were not
reached. This is not a green full gate, and it was not rerun. Full table and
cancellations: docs/notes/m4-t4b-resume.md.

Commit validation: make t0 passes in 23.6/60 s, 1,305 selected smoke methods /
76,992 rows all passing, zero mismatches/errors. Staged builder-trusted role
check and make check-roles pass. M4-T4b remains in Tasks in progress; the
request's first line stays `status: requested` for the continuation to round 1.

## Review, round 1 (reviewer, 2026-10-07): approved

Post-approval change (builder-trusted, 2026-10-07, after main merge `322aa84d`): the only code change is `ObjectsRunTest`. M4-T16d (`a6fe35c2`) admits the specification's `m4-leaf` `readLone` under `closed_world`; `readBase` remains refused because `Base` has an analysed subclass. Applied the already prepared integration patch: it explicitly pins those two outcomes and expects 24 methods / 144 JVM rows (the previous 23 / 138 plus `readLone`'s six rows). Production code and fixtures are unchanged. Foreground emit/own tests and T0 pass; the gate fails only over its 603.4/600 s budget, with every completed step passing and no CPU-cap failure. Full validation and unstarted checks are recorded in `docs/notes/m4-t4b-post-approval.md`.

Reviewer check of that change (2026-10-07, at `e212c38f`): **status stays approved for the reviewed diff, but the branch's emit tests are red after the second main merge.** What I checked: `150a667d` changes only `ObjectsRunTest` in code, and that change is byte-for-byte `docs/notes/m4-t4b-merge-integration.patch`; the rest of the commit is `STATUS.md`, this note and its notes file. Both main merges (`322aa84d`, `e212c38f`) have an empty `git show --remerge-diff`. The count is right for the right reason: by `docs/ir-spec.md` section 11 `m4-leaf` and `docs/ownership.md` sections 3 and 8, `Lone` has no analysed subclass, so `readLone` is accepted with `closed_world`, and `Sub` extends `Base`, so `readBase` stays refused. At HEAD the 24-method assertion and all 144 JVM-vs-model rows pass. **However, `./gradlew :frontend:emit:test --rerun` at `e212c38f` fails 1 of 106 tests.** `ObjectsRunTest.constructorThroughAchatesRun` (line 124) gets exit 2: `achates run: unsupported-type: class e0.A is not read in achates-value/0.1: the class is not in the table`. Main's M4-T15b, merged in `e212c38f` after `150a667d`, makes `achates run` read a constructor's result class from `--ir` (`RunCommand`, `HarnessShapes`, `MethodId.parse(id, RunShape)`), and this branch-only test passes no `--ir`. This is no defect of the emitter. builder-trusted must update the test, for example by writing the merged document and passing it with `--ir`, before the merge gate.

Test fix (builder-trusted `e1f77399`, checked by the reviewer 2026-10-07): only `ObjectsRunTest` changes; it writes the merged document the model was emitted from (`IrWriter.write(doc)`) and passes it with `--ir`, and the two expected outcome lines are unchanged; `./gradlew :frontend:emit:test --rerun` at `e1f77399` passes 106 of 106 (`build/m4-t4b-confirm-emit2.log`). Status stays approved.

`git diff main...M4-T4b` at `3b588981` (the builder's fixes of F1 and F2) with the reviewer's commits `934630e4`, `2fa593b5`, `cc29af5a`.

**Property** (the step's, unchanged): for every document, the five modules the product writes are what `docs/naming.md` gives for the
facts the checker hands the emitter, and the package computes what the JVM computes for every method the checker accepts; the bridge
reads and writes object values as `docs/value-format.md` sections 2, 5 and 9 say.

**F1 and F2 are closed.** F1: `Scan` numbers a call statement whose callee returns an array or an object, reached or not, so `DropCall`
equals M4-T4a's approved pin (`«#A1»`; check 1). F2: the builder took PLAN §6.3 and `docs/ownership.md` section 8 and amended `docs/naming.md`
("Calls", "A constructor", "The result of a method", the bridge's paragraph): a constructor returns its receiver's tree, then the tree of
each parameter in its `writes`, in parameter order; callers write each back; the entry puts them in `post`. Check 4 (`java/k`) equals the
JVM: `k.Pt#use` answers 303 with `w.n = 3`. No promise word, assumption or golden changed.

**Before the round** (the continuation's requests, commit `934630e4`): review/M4-T4a's `Reemit4` reads the amended text (receiver first,
then the written declared parameters, in returns, liveness, write-backs and the entry); review/M4-T4b check 2 then equals the product on
all 187 documents, and review/M4-T4a and M3-T4a pass unchanged (no pin moved: no constructor of their documents writes a declared
parameter). Check 1's count was my slip at the step (17 documents, the two with a leaf class counted as the same either way): it now
takes the number of documents. review/M4-T2b's README states the step's two changes in a paragraph away from the rows `main` changed:
`git merge main` on this branch now has no conflict (the continuation's blocker), and the merge commit's own change can be the builder's
`docs/notes/m4-t4b-merge-integration.patch` alone.

**Fixtures filed in round 1** (`tests/fixtures/review/M4-T4b/`, checks 5 to 7; all pass on the branch; no finding):
- **Check 5, `java/k2`** (`tools/ctorwrites2.py`, the IR by hand; `expected/k2-writes.txt`): six constructors that write declared
  parameters (two at once, an array and an object; `this(arr, box, 5)` from `Pair(Box, int[])`, whose write-backs go to `«#P0»`, `«#P2»`,
  `«#P1»`; a loop; one arm of an `if`; a write before a `return` inside a loop; an outlined body) and nine callers (arguments at `h.xs`,
  `m[1]`, `d.m[1]` with `d.h.b` below one root, a dropped construction). The checker accepts all 15 with the writes of section 8; the IR's
  heap semantics (the M4-T3a prototype's `HeapVM`) equals the JVM (`tools/JvmLines.java`) on every input both finish; the product's
  package equals the JVM on all 177 rows (`--deep`: 60 inputs per method).
- **Check 6, the bridge's object codec** (`tools/bridgecases.py`): `Bridge.decodeInput`/`decodeOutcome` and the canonical writer over
  `Ty.obj` schemas against review/M4-T15a's `codec2.py` (my reading of value-format 2, 5, 9 at M4-T15a) on ten fixed probes and random
  tables (561 cases in the gate, 8,588 under `--deep`, which I ran once: no difference); three other readings are told apart (an object's missing field before its
  unknown member; members written in the line's order; one level more than the bound). Before filing it, 12,059 random lines: no
  difference.
- **Check 7, random documents** of the M4-T3a author's generator: every accepted method's bridge lines (the product's `«#call»`, six
  inputs) against the heap semantics (2 documents in the gate, 40 under `--deep`).

The set takes 34 CPU s alone at load 2 (`--prove-reads` passes). It exports the set's JVM flags in `JAVA_OPTS` for `bin/achates`.
`--deep` once: all pass (check 2: 436 documents; check 5: 887 rows; check 6: 8,588 cases, the other readings differ on 20, 151 and 8;
check 7: 39 documents, 6,105 lines), 323 CPU s.

**What I tried that did not break it** (no fixture fails):
- the product's model against the IR's heap semantics, with inputs of the declared classes only and the edges of each type: the spec's M4
  examples (136 lines), review/M4-T4a's 17 documents (`All`: 407 lines) and the 13 M4-T3a fixtures, 39 random documents (1,026 accepted
  methods, 6,101 lines), 111 of the M4-T2b probe documents (195 methods, 1,123 lines; the prototype lacks `outlined` and `switch`, so
  three methods were not asked): all equal;
- names: a class `p.Unsafe` in an overload suffix (`p.A.«f_Lp/Un_safe;_I»`), `p.Out$In` in one (`«f_Lp/Out$In;_V»`), constructor
  overloads `new__V` and `new_I_V`, the four words in strings (`Fmt.obj "p.\x55nsafe"`, `JExn.sub "p.\x53orryExn"`): the product equals
  Reemit4, the package builds, 70 lines equal the heap semantics; the suffix cannot be read two ways (a run of complete descriptors ends at
  a `_` no descriptor starts with), and a constructor beside a method `new` of one descriptor is refused, as the text says;
- the reconstruction theorem of `AchatesProof/BridgeM4` is not vacuous (the concrete two-field `point` discharges every premise), and the
  depth guards of `encodeOutcomeF` (32 levels for `ok`, 31 for an entry of `post`) are the reader's bound, which check 6 also pins;
- **a trial merge of `main`** (not committed, then aborted): no conflict; with the integration patch `./gradlew :frontend:emit:test
  :frontend:own:test` passes; 19 sets pass on the merged tree (M4-T4b, M4-T4a, M4-T2b, M4-T1d, M4-T16d, M3-T4a, M1-S1, M2-T3b, M3-D2spike,
  M2-T6a, M4-T1a, M3-T3b, M3-T16b, M4-T16c, M4-T3a, M4-T1e, M1-S2, M2-S1, M3-S1), check 1 judges `All` and `LeafKind` against M4-T4a's
  approved pins (`until M4-T16d 0`), 188 documents equal Reemit4, and the leaf documents equal the heap semantics (`m4-leaf`, `LeafKind`,
  `LeafFinal`, `All`: 562 lines).
- Mechanical: no golden, verdict fixture or `docs/promise` file changed, and no `assumes` word is new.

**Notes** (no fixture fails on them):
- **N1** of the step stands (the order of a store's lines; the product's order is the approved goldens').
- **N4. Cost in a class graph with sharing.** `respondF` runs `checkTypes` (and `decodeInput` again) over every format on each call, and
  `Fmt.obj`'s `ofVal` compares a null object's schema with `decEq`: both walk the schema as a tree, so a class graph of depth `d` whose
  classes hold two fields of the next class costs `2^d` steps per call (interpreted: 1.0 s at `d = 16`, 15.9 s at `d = 20`). Program
  classes are far from that; a codability check once per format, where the emitter writes it, would remove it.
- **N3** of the step stands (fuel mode is not what `achates lean` writes; the object package is judged in fixpoint mode).

### Gate (round 1, once, on `cc29af5a`)

`make gate` once, foreground (detached and waited on): **FAILED, 602.4 s of 600, over budget, with four sets OVER CAP** under contention
(the probe read factors up to 3.58 and the cgroup throttled; every step that finished passed its checks). Not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.3    598.4      0.3
achates fixtures lint                        ok                  3.4    597.4      2.3
achates fixtures build                       ok                 11.8    593.9      8.6
achates fixtures list                        ok                  1.4    582.0      1.4
no forbidden keyword in AchatesExec          ok                  0.0    580.5      0.0
mutation runner self-test                    ok                  8.5    580.5     11.2
make check-promise                           ok                  0.0    571.9      0.0
lake build AchatesExec AchatesProof conformance ok                 17.3    598.8     10.3
review fixtures: M2-T1e                      OVER BUDGET        88.3     88.2     44.3
review fixtures: M3-T6                       OVER BUDGET        90.2     90.2     30.7
review fixtures: M4-T16c                     OVER BUDGET         4.3      4.3      0.1
conformance --profile quick                  OVER BUDGET         2.4      2.3      1.4
gradle build                                 ok                 16.8    597.4      2.2
review fixtures: M1-S1                       ok                101.8    239.0     57.9     1.00     57.9  951/120304ms
review fixtures: M2-T1a                      ok                134.4    137.1     45.3     1.14     39.7 1321/186495ms
review fixtures: M2-T1d                      ok                 63.6    152.1     33.2     1.00     33.2   604/71344ms
review fixtures: M2-T3b                      OVER CAP          129.4    134.1     72.4     1.14     63.5 1273/182683ms
review fixtures: M3-D2spike                  OVER CAP          161.0    385.3     72.9     1.00     72.9 1607/229790ms
review fixtures: M3-T12                      ok                139.9    518.2     32.2     1.00     32.2 1398/193981ms
review fixtures: M3-T13a                     ok                 76.4    167.0     21.9     1.00     21.9   703/79139ms
review fixtures: M3-T3b                      ok                 89.2    241.9     46.3     1.00     46.3  855/113245ms
review fixtures: M3-T3c                      ok                146.5    313.8     46.8     1.00     46.8 1456/220473ms
review fixtures: M3-T4a                      OVER CAP          203.4    517.6     75.4     1.00     75.4 2032/276689ms
review fixtures: M4-T2b                      ok                156.9    399.1     58.1     1.00     58.1 1566/226138ms
review fixtures: M4-T3a                      ok                 89.8    224.1     29.5     1.00     29.5  831/104597ms
review fixtures: M4-T4a                      OVER CAP          138.5    377.8     63.0     1.00     63.0 1382/204126ms
build of generated code                      ok                106.6    518.4     51.2
determinism check (extract, lean twice, cmp) ok                118.8    518.3     40.0
diff --profile quick, fixtures + generated   ok                 25.8    411.3     12.6
coverage rule (achates coverage)             ok                  8.1    580.5      5.3
licenses of the public fixtures (achates licenses check) ok                  0.6    580.5      0.3
total                                        FAILED, over budget    602.4    600.0
```

Run alone afterwards on the same commit (user+sys, load 2 to 8): the four OVER CAP sets pass under the cap, **M3-T4a 41.3, M4-T4a 33.3,
M2-T3b 48.3, M3-D2spike 39.3 CPU s** (as at the reviewer step: 42.8, 36, 49, 36); the three cut for budget pass (M2-T1e 24.4, M3-T6 20.4,
M4-T16c 15.0); **all 31 sets the gate did not start pass alone**, as do M4-T4b (34.3); `bin/achates fixtures golden` (992 IR, 992
manifests, 4,960 Lean modules equal), `conformance --ops all --profile quick` (81 operations, 0 failed), `evidence --all` (7,665 pass, 992
results equal) and `make check-roles` pass. So every set and step passes on its own; the gate's red is the budget and the cap under the
host's load.

**Next:** builder-trusted merges `main` into this branch (no conflict now) with `docs/notes/m4-t4b-merge-integration.patch` in the merge
commit, then the acceptance it still owes (`make gate` green at the merge gate, `AFFECTED=1 make deep`); `ops/finish M4-T4b` after
M4-T10, as the task says.
