# Reviewer fixtures for M4-T1d: the checker for objects (`frontend/own`)

Filed by the reviewer on 2026-10-06 (round 1) on branch `M4-T1d`, against `git diff main...M4-T1d` (`frontend/own`, the two helpers of
`frontend/ir`, the guard of `frontend/emit`). The request is `docs/reviews/M4-T1d.md`, which also holds the verdict. The set waits under its
line of `STATUS.md` ("Waiting fixtures") like every review set of the M4 pipeline; its `run.sh` runs in the gate all the same, since
nothing here is a fixture that the pipeline judges: the documents are hand-written IR, and the judge is the product checker.

**Property.** For a document with objects and no call of M4, the checker gives each method the verdict, the reasons, `reads`, `writes`,
`returns`, `assumes` and `hazards` that `docs/ownership.md` sections 3 to 6 and 8 give it, and the summary `R`, `W` of section 5.1 that
M4-T2b will build Σ from; an accepted method's value model agrees with the JVM (no two locations of owned types hold one object, no unset
or `null` field is observed, the receiver of a value class is complete when it is copied and never written after); a document with a call
of M4 gets no manifest (the run ends naming M4-T2b), and the emitter ends its run on an object naming M4-T4b; no verdict of M3 moves.
Since M4-T2b (its reviewer step, 2026-10-06) the checker judges calls: the three documents of group `z` that stopped it get the verdicts
of section 5.1 (`z01_call_of_m4_judged_new_and_constructor`, `z02_instance_call_judged`, `z03_array_descriptor_call_judged`), and the
driver runs the analysis over the components of the call graph with the callees' summaries (`Judge1d.sigma`, the loop of
`OwnChecker.run`); every other line of `expected/probes.txt` is the same byte for byte. The rules of calls are judged by `review/M4-T2b`.

**Run.** `tests/fixtures/review/M4-T1d/run.sh [--deep] [<repo root>]`; the gate runs it (about 17 CPU s alone: the driver's compile 1,
its run 1, the judge 2, six plants about 2 each; `--deep` runs all 24 plants and all 22 prototype faults, about 60). It needs `python3`,
`java` and `javac` (the pinned JDK 21), the CLI's install (`bin/achates --version` builds it) and the prototype of `docs/notes/ownership-m4`.

| Tool | What it is |
|---|---|
| `tools/probes1d.py` | 203 hand-written documents (213 judged methods) in the builder of the M4-T3a prototype, each method with the line the reviewer reads off the text: `ACCEPT reads=[..] writes=[..] ret=<kind> assumes=[..] hazards=[..] callees=[..] R=[..] W=[..]` or `REJECT [codes]`. Groups: `c` constructors and `DA` (unset, read before assigned, through a copy of `this`, `this` rebound, one arm, a loop that may run zero times, `break`, `continue`, `block`, `switch`, an outline, a `throw` on the other arm, an early return, `null` and maybe-null values, a parameter array, a call of M3 in a constructor, a rejected M3 callee, narrow parameters, a constructor that always throws); `v` the receiver of a value class (every constructor of section 11, example 20, that has no call, and the leave on one arm, in a loop body, through a copy of `this`, into a fresh object's field, through a holder read back, a rebound `this`, another instance, a fresh value object, a part of the receiver, a field of another value class, a usable and a maybe-null base, `VB` with a final owned field); `p` paths through fields (the move, the copy, the replacement of the same and of another field, one field name in two classes, an index against a field step, an assignment to a base local, a chain of moves and the return of a part, a part of a fresh object stored, the index rule with a field path, both reports on one use); `t` the type classes and class flow (fourteen open classes by each clause of section 3, records with and without arrays, a value chain, a dependency that sorts last, 255 dimensions, the flow at every place with the descriptor of the place, `null` flowing anywhere, an open local that stops the analysis, `t06` with `Base` and, since M4-T16c, `t06b` with `Node`, open by its cycle, built last so that no other line number moves); `m` the manifest (the words with `this` first, a static `<init>` with a parameter named `this`, every `returns.kind`, `narrow-field` and the order of the hazards, a hazard in an unreachable statement); `s` the shapes of the examples 12, 15 and 16 of section 11 and of `check.index`; `x` the verdicts of M3 (examples 2 to 9); `z` the stops. |
| `tools/Judge1d.java` | The driver, in the package `achates.own` so that it reads what no manifest shows: the validator, then `OwnChecker.check` (the CLI's entry) in one JVM over the documents, one line per method as above, plus `R` and `W` from `MethodAnalysis.Judgement` and the facts of the resolution (`FACTS`: uses, `alloc`, `moves`, `copy`); `STOP <task>` when the checker ends its run; with `-emit`, the emitter on the first document, which until M4-T4b stopped naming M4-T4b and since M4-T4b's reviewer step writes it (`EMIT c01_ctor_assigns_every_field WROTE`, in the judge and in the pin: docs/naming.md has the emitter write every accepted method; the text it writes is review/M4-T4b's to judge). |
| `tools/compare1d.py`, `tools/judge1d.py` | The judge: every expectation is the product's line (a REJECT as the set of codes and details); `product.txt` is `expected/probes.txt` byte for byte (the lines of the reasons, the shapes and the facts included); the prototype of M4-T3a judges every document it can read (it has no `block`, `switch` or outline) and each difference from the product is a `note` with both lines, and the notes are `expected/notes.txt` line by line (`run.sh` pins the count too); every method the product accepts and the prototype accepts runs on the JVM's heap and in the value model on 12 inputs that satisfy `A`, one in two sharing a value-class object between a field of an argument and another argument (84 methods; the three the prototype rejects are N1's and the two that rest on L31); with each of the prototype's planted faults some document's lines must change (8 in the gate, 22 under `--deep`; the five faults of the rules of calls are skipped). |
| `tools/plants1d.py` | The power check against the product: 24 plants, each the branch's source of `frontend/own` with one rule's text replaced (a text that is not found fails), compiled against the install's `ir` jar and put first on the driver's class path; each must make some expectation or the pin fail. Six in the gate, all under `--deep`. Two plants (`rule2Off`, `nullFieldOff` before `p31c`) are seen by the pin's lines only: rule 2's report coincides in code with rule 5's or rule 3's. |
| `expected/notes.txt` | The prototype's differences from the product, one line each in the group `standing` (header there): the two that `docs/reviews/M4-T1d.md` records (`m03b`, the static `<init>`; N1, on `t06b`). The group `until-M4-T16d` (M4-T16c's leaf rule, six lines) was emptied at M4-T16d's review: each became an agreement. |
| `expected/probes.txt` | The product's 1066 lines, byte for byte (`judge1d.py --update` rewrites it; a change of a verdict, a line, a shape or a fact of any probe is a change to explain). |

**Since M4-T16c** (reviewer, 2026-10-06, at M4-T16c's merge of `main`). M4-T16c extends the prototype to leaf classes, which the
checker takes only from M4-T16d, so the prototype differs from the product on six more methods: wherever `p.Base` (kind `class`,
super `java.lang.Object`, no subclass in the document) is named, the product says `UNSUPPORTED_TYPE:Lp/Base;` and the prototype
the leaf rule's verdict. `t06`, N1's probe, was one of them, so N1 is kept by `t06b`. The count of 2 became `expected/notes.txt`,
line by line in two groups (above); the expectations, the pin (one line more, `t06b`'s), the JVM runs (84 of 87), the eight
faults and the six plants are as they were.

**Since M4-T16d** (reviewer, 2026-10-06, the reviewer step of M4-T16d's review). The checker takes leaf classes, so the six lines of
`until-M4-T16d` became agreements and the group is gone (`judge1d.py` knows `standing` alone). The expectations of `t01_open_Base`,
`t03` to `t07` were read again from `docs/ownership.md` sections 3 and 8: `Base` is an owned leaf class, `use`, `newBase` and
`dirty` are accepted with `closed_world` (a parameter, a `new` and its local name it), `nullConst` without it (a `const` names no
class, item 7), `several` is `UNSUPPORTED_TYPE:Lp/Node;` alone, and `typeThenAlias` (t06) is `ALIAS_STORE` now that the rules run
over it. The probes keep their names. The pin moved on those six methods only (and `t03`'s `FACTS` line), and the JVM runs take the
four newly accepted methods.

**Findings.** None that fails against the branch: the 212 expectations hold, the JVM agrees with the model on every accepted method, and
every plant is seen. Two notes for the text and for M4-T2b are in the verdict (N1: whether the flow analysis runs over a method that
names an open class, the prototype says yes and the product no, both reject; N2: a `new` whose constructor never runs rests on L31,
probes `c23`, `c24`).

**Since C1-S2-f3 (2026-10-12).** Two of the 24 plants (only `--deep` runs them) had lost their text in `MethodAnalysis.java` to
`a36f06e1` (M5-T1b, approved and merged): `write` takes the statement's line (a frozen root reports `STATIC_ARRAY_WRITE`), and a
return aliases a frozen root's path as well as a parameter's. Each is planted again as the same bug on the new lines:
`valueReturnAlias` drops `&& classes.isTracked(result)` from the return's condition and keeps the frozen branch (a value class is
then returned as an alias); `moveWritesOwner` writes `owner`, not `q = owner.plus(step)`, with the line. Both are still seen:
4 expectations and the pin, and 26 expectations and the pin. Nothing else in the set changed.

**M6-T1e reviewer step (2026-10-20).** `judge1d.py` installs review/M4-T2b's `tools/own6.py` (`reads` declares it). Five expectations move by KN4 (c30 both accepted; c31 and v23 REJECT NULLABLE_FIELD alone; p28 accepted; x02 ALIAS_STORE and AMBIGUOUS_PATH, the refused first store being a write), with the pin; eleven plants of `plants1d.py` are ported to the branch's text.
