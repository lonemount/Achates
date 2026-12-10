# Review set M4-T16d: the checker for leaf classes

Reviewer's set for M4-T16d (`frontend/own`: `TypeClasses`, `Scan`, `CallGraph`), against `docs/ownership.md` sections 3 and 8 and
`docs/promise/assumptions.md` sections 1, 2 and 4 (decision "M4-leaf"). Verdict and findings: `docs/reviews/M4-T16d.md`.

**Property.** A class is plain exactly when it is final (super `java.lang.Object` or `java.lang.Record`) or a leaf class (kind
`class`, super `java.lang.Object`, and no record of the document names it as `super`, whether or not a method names that record);
the type classes follow from the records alone. An accepted method lists `closed_world` exactly when the closure of its callees
(reachable or not) has a `cha` call or names a leaf class, where the classes named are those of the parameters (`this` included),
the result, the locals and each `new`, the method's own class for an instance method or a constructor, and the classes of the
class-typed fields of each of them; the type of a `const` is not counted. So no accepted activation meets an object of a class
outside the analysed classes below a leaf class without the word.

**Run.** `tests/fixtures/review/M4-T16d/run.sh [--deep] [<repo root>]`; the gate runs it (about 25 CPU s alone; `--deep` about 2 min
40 s with 1,000 random documents and every plant). It needs the CLI's install (`bin/achates --version` builds it), the prototype of
`docs/notes/ownership-m4`, and the tools of the review sets M4-T2b (`Judge2b.java`, `docs2b.py`, `compare2b.py`) and M4-T16c
(`leaf16.py`, `cases16.py`); `reads` declares them.

| File | What it is |
|---|---|
| `tools/probes16d.py` | 72 hand-written documents (99 judged methods) in the builder of the M4-T3a prototype, made valid by the M4-T2b set's `docs2b.fix` **with the rule-4 records kept** (a record whose `super` is a reached record of kind `class`, named by no method; `docs2b.fix` alone would cut it and its superclass would look like a leaf class). Groups: `a` the type classes (five leaf shapes; an extended class with a final, an abstract and a chain of subclasses that no method names; the subclass sorting first; abstract, interface, kind `class` with super `Record`, a super with no record, a leaf shape open by a `String` field or a cycle, a final class with a field of an extended class; a super that differs in case; the open class of a result, a local and a `const`; a `const` of a leaf class alone); `b` each route into the set N alone (a parameter, the result of a method that always throws, a local, a `new`, fields one, two and four deep, through a value class and a record component, a final chain with no leaf class, own class of instance and static methods of final and leaf classes, a static `<init>` named `this`, the word's place among the others); `c` the closure of the callees (direct, three levels, a static method of a leaf class that names nothing, a dead arm, a call after a certain NPE, a dropped result, a cycle, a cycle with no leaf class beside one, `cha` and a leaf class once, an exact call of a final class, a callee that names an open class); `d` outlines, `switch` and `block` (`noproto`: the prototype cannot read them); `e` a leaf class treated as a final one (footprint and `ALIAS_ARGS`, a leaf value copied twice, a fresh owned leaf stored twice, returns, class flow, a constructor that leaves a field unset). |
| `tools/judge16d.py` | The judge, in five steps (its docstring): the probes' expectations and pin (`expected/probes.txt`); the M4-T16c set's 75 cases in one document (its own expectations, `cw` and `!cw` included, and the pin `expected/cases.txt`); the M4-T16c second reading (walker extended to `switch`, `block`, outlines) against the product in both directions (`closed_world` on every accepted method; every open class of a method's types and constants is an `UNSUPPORTED_TYPE`, and every `UNSUPPORTED_TYPE` an open class but for a class flow) and the prototype's line on every document it reads; random documents of the prototype's leaf profile (60 in the gate, 1,000 under `--deep`); the heap against the value model with the product's write-backs by the author's runner, whose inputs put objects of `C$Out` (outside the analysed classes) where a leaf class is declared (a run that meets one without the word is `UNLISTED`), and the forced places (every leaf-typed place reachable at entry, a leaf constructor's receiver included). `--variant`, `--reuse`, `--no-random`, `--no-heap` and `--power-heap` serve the power checks. |
| `tools/plants16d.py` | Fourteen plants of the product (scratch copies of `frontend/own`, exact texts of the branch): twelve that change the rule (the subclass record ignored, the super ignored, any kind but final, subclasses of kind `class` only, leaf classes not plain, no field closure, no parameters and locals, no result, the own class of static methods, `const` types counted, no leaf trigger, the trigger not propagated to callers) must each change an expectation or a pinned line; two that the IR makes equivalent (no own class: V-SIG-1; no `new`: V-ASG-1) must change nothing. Four in the gate, all under `--deep`; `--build` compiles one for step 4 of `run.sh`. |
| `expected/probes.txt`, `expected/cases.txt` | The driver's lines on the probes and the cases, byte for byte (`judge16d.py --update` rewrites both). |

**What the judge allows.** N1 of `docs/reviews/M4-T1d.md` (a standing note there): the product runs no analysis over a method that
names an open class and the prototype does. On the random documents it shows as a line with the same `UNSUPPORTED_TYPE` reasons and
fewer others (`N1`), and from a caller whose callee closure holds such a method, as different reasons on two `REJECT` lines (`N1
through a callee's summary`: the call is judged against an empty summary in the product). Both are counted and printed; every
other difference from the prototype fails. A class flow (`e07`) is the one `UNSUPPORTED_TYPE` of a class that is not open.

**M6-T1e reviewer step (2026-10-20).** `judge16d.py` installs review/M4-T2b's `tools/own6.py`; the pin's `e03_fresh_owned_leaf_stored_twice` gains `P1.m` in W (the refused second store is a write).

**M6-T4e reviewer step before round 1 (2026-10-23).** The two CallGraph plants keep M6's third trigger as the branch has it, now the
named node (`namesNode()`, ownership 8 item 7 under promise v4) in place of `closedTree`. `plainFinalOnly`'s text had been gone since
8be33d373 (the class-name guard's parentheses), so `--deep` failed on main; its text is the code's again, and `--deep` is all ok.
