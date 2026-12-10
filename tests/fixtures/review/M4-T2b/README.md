# Reviewer fixtures for M4-T2b: the checker for calls (`frontend/own`)

Filed by the reviewer on 2026-10-06 (round 1) on branch `M4-T2b`, against `git diff main...M4-T2b` (`frontend/own`: `CallAccess`,
`CallGraph`, `Summary`, `MethodAnalysis.call`, the rounds of `OwnChecker.run`, `Scan`). The request is `docs/reviews/M4-T2b.md`, which also
holds the verdict. The set waits under its line of `STATUS.md` ("Waiting fixtures") like every review set of the M4 pipeline; its
`run.sh` runs in the gate all the same, since nothing here is a fixture that the pipeline judges: the documents are hand-written or
generated IR, and the judge is the product checker.

**Property.** For a document with calls, the checker gives each method the verdict, the reasons, `reads`, `writes`, `returns`, `assumes`
(with `closed_world` exactly over the closure of the callees) and `hazards` that `docs/ownership.md` sections 1, 4, 5.1 and 8 give it, and
the summary `Σ = (R, W)` of section 5.1 (callees first, each component until no summary changes, the limit counting every round); a call
is accepted only when rule 3 holds, its writes end the paths they cover and become the caller's, a reference result is a root of its own,
and a constructor's receiver is judged by `DA`, rules 2 and 5 and the flag `L`; an accepted method's value model, with the callees'
write-backs that the product's manifest says, agrees with the JVM's heap.

**Run.** `tests/fixtures/review/M4-T2b/run.sh [--deep] [<repo root>]`; the gate runs it (about 34 CPU s alone: the driver's compile 2, the
judge 9 with 60 random documents, four plants about 5 each; `--deep` takes 1500 random documents and all 24 plants, about 4 min). It
needs `python3`, `java` and `javac` (the pinned JDK 21), the CLI's install (`bin/achates --version` builds it) and the prototype of
`docs/notes/ownership-m4`.

**Since M4-T4b** (reviewer, 2026-10-06, the reviewer step of M4-T4b; written here, away from the table, so that the merges of `main` and
of this branch touch other lines). Two sentences of the table describe the set before M4-T4b. `Judge2b`'s `UNNAMED`: since M4-T4b the
suffix names every overload by its descriptors, so no probe is `UNNAMED`; the seven `UNNAMED` lines of the pin (`d08`, `d09`, `d18` to
`d20`, `d25` and `d26`: constructor overloads) went, and the rest of their lines is unchanged. `judge2b.py`'s `c01_use_mk`: the emitter
writes it (`docs/naming.md`, "Which methods": every accepted method), where until M4-T4b it stopped there naming M4-T4b; the text it
writes is judged by `review/M3-T4a`'s object check and `review/M4-T4b`'s check 2.

| Tool | What it is |
|---|---|
| `tools/probes2b.py` | 121 hand-written documents (200 expectations) in the builder of the M4-T3a prototype, each method with the line the reviewer reads off the text: `ACCEPT reads=[..] writes=[..] ret=<kind> assumes=[..] hazards=[..] callees=[..] R=[..] W=[..]`, `REJECT [codes]`, or `DOC NOMANIFEST`. Groups: `a` rule 3 (examples 15 of section 11; constant and symbolic rows; two rows of a fresh root; interiors of an object; two fields of one object; `check.index`, `alen` and `check.nonnull` as reads; values left out, also a value that is a part of a written argument; a write below a read row; `x.mul(x)`, `x.dot(x)`; four arguments); `b` rule 4 and rule 1 (a row, a field and a path below the argument ended; a scalar written below kept; the result into the argument's local; `x = fill9(m[x & 1])`; calls in `⊥`; null, maybe-null, two-path and stale arguments; `alen` in a scalar argument; the class flow of an argument); `c` rule 6 (a result moved, returned, moved twice, returned after its move, a value result stored twice, dropped, moved on every pass of a loop, a part of the callee's fresh root, the class flow of a result); `d` constructors (`new` and its call, the receiver's binding kept, example 14's `helper`, `this(…)` alone, through a copy, to a rejected constructor, the receiver before and after `DA`, a field of the receiver passed, the receiver of a value class leaving through a call, a read-only call, `this(…)` after a leave, a leave on one arm and in a loop body, into a holder's constructor, a `new` of the class inside its own constructor); `e` summaries (a callee of a callee, mutual recursion, a self-recursive writer, a ring of three, a cycle that permutes its arguments, a member that names an open class, a recursive call aliased under the final summary, a rejected callee's summary, a chain of four through fields, a kill through a recursive summary, a recursive self-kill); `g` dispatch and `closed_world` (cha and exact, through two and three levels, in `⊥`, in a cycle, below a constructor, a rejected target, the order of the words, in an outline); `h` descriptors (narrow constants and parameters, `long`, a narrow element as an argument, a two-dimensional result); `i` structured control (a loop, a `switch`, an outline, a `block` with a `break`); `n` what rests on L33 (a constructor called on a parameter of an owned class, on `null`, on a parameter of a value class); `j` the limit (a method that calls nothing judged in two rounds: under and over 1,000,000, and one with no summary). |
| `tools/docs2b.py` | Shared: a document of the prototype's builders made valid for the product (the copies of V-BOOL-1, the receiver checks of V-NN-1, `dispatch: exact` on a constructor's call, the class records a method reaches), the prototype's interpreters with `conv`, `idiv`, `irem`, `ishr`, `iushr` and the `long` operations, and the heap against the model with the callees' write-backs taken from the product's manifest. |
| `tools/Judge2b.java` | The driver, in the package `achates.own`: the validator, then `OwnChecker.check` in one JVM over a directory of documents, one line per method with `R` and `W` (recomputed by the loop of `OwnChecker.run` over the product's own `CallGraph`, `MethodAnalysis` and `Summary`, and checked against the manifest's lists: `DRIFT`) and the facts of the resolution (`FACTS`); `UNNAMED` for a document whose overloads `docs/naming.md` cannot name yet (M4-T4a): then the product's pipeline after the analysis without the names, by reflection on `OwnChecker`'s own `closure`, `closureReasons` and `entry`; `NOMANIFEST`, `CRASH`, `INVALID`; with `-emit <probe>`, the emitter on that document. |
| `tools/compare2b.py`, `tools/judge2b.py` | The judge: the expectations (an ACCEPT field by field, `R` and `W` as sets; a REJECT as codes and details); `expected/probes.txt` byte for byte; the emitter stops on `c01_use_mk` (an accepted document whose one construct of M4 is a call) naming M4-T4b; the prototype on every probe it reads, its differences pinned in `expected/notes.txt` line by line, in the group `standing` (N2 of the verdict; the group `until-M4-T16d` of M4-T16c's leaf rule on `e06` was emptied at M4-T16d's review); the heap against the model on the 180 accepted methods of the probes (12 inputs); the M4-T3a set's 13 fixture documents (`tools/review_cases.py` of that set) against its 103 pinned lines; random documents of the prototype's generator (`gen.py`, half in its `alias` profile; 60 in the gate, 1500 under `--deep`): the prototype agrees with the product on every method, and the heap with the model on every method the product accepts (4 inputs, 8 under `--deep`). |
| `tools/plants2b.py` | The power check against the product: 24 plants, each the branch's source of `frontend/own` with one rule of calls removed (rule 3 a and b, values in rule 3, the kill, the writes and the reads of a call, `[*]` against an index, overlap of unequal lengths, one round, replace for union, callers first, `closed_world` direct or never, the budget per round, rule 2 at a call, the leave, rule 5 at `this(…)`, `DA` after `this(…)`, the class flow of a result and of an argument, a null and a const null argument, the `alen` of a scalar argument, a result bound to a parameter). Four in the gate, all under `--deep`; each must make some expectation or the pin fail. `sccReplace` is seen by the pin only (a summary of a rejected method). |
| `expected/probes.txt` | The product's lines on the probes, byte for byte (`judge2b.py --update` rewrites it, and nothing else). |
| `expected/notes.txt` | The probes on which the M4-T3a prototype differs from the product, one line each with both sides and its group, written by hand (its header says what the groups mean). The group `until-M4-T16d` held the three methods of `e06` from M4-T16c's leaf rule until M4-T16d's review, where each became an agreement. |

**Findings.** None that fails against the branch. The notes of the verdict (`docs/reviews/M4-T2b.md`): N1, an M3 document with no call
whose one round needs between 500,001 and 1,000,000 judgements has a manifest on `main` and none here, since the text counts the second
round of a component (probes `j01` to `j03` pin the text's reading); N2, the receiver of a constructor that is `null` (`n02`, a document
the lifter does not write: L33) is `NULL_ELEMENTS` in the product and accepted by the prototype, and the sentence of section 5.1, rule 1,
reads either way; N3, a constructor called on a parameter (L33) is accepted with the parameter written for an owned class (`n01`) and
ends the run with an internal error for a value class (`n03`, `IllegalStateException` from `OwnChecker.entry`: no manifest, and
`achates check` exits 1 with a stack trace); its `CRASH` line is pinned, and it is the one `CRASH` that the judge lets through.

**Since M4-T16d** (reviewer, 2026-10-06, the reviewer step of M4-T16d's review). The checker takes leaf classes, so `e06`'s three
methods became agreements with the prototype and the group `until-M4-T16d` is gone (`judge2b.py` knows `standing` alone). `e06` was
read again from `docs/ownership.md` section 8: `Base` is a leaf class, openB's local names it, so openB lists `closed_world`, and
openA and callOpen list it because openB is in the closure of their callees; all three are accepted with no reads or writes. The
probe keeps its name. `e06b` (group `k`, built last so that no other line moves) keeps the cycle with an open class, `Node` (open by
its cycle): openB `UNSUPPORTED_TYPE:Lp/Node;`, openA and callOpen `UNKNOWN_EXTERNAL`. The pin moved on `e06`'s lines and gained
`e06b`'s; the heap against the model runs on 183 accepted methods of the probes.

**Since C1-S2-f3 (2026-10-12).** The plant `valuesInRule3` (only `--deep` runs it) had lost its text in `MethodAnalysis.java` to
`8617a7ff` (M5-T2c, approved and merged): rule 3's `independence` takes the call's parameter types, so a JDK row with no callee record
reads them too, and the second argument's test is `!classes.isTracked(params.get(j))`. It is planted again as the same bug on that
line: the test is dropped, so the arguments of value classes enter rule 3. Still seen: 2 expectations fail and the pin differs.
Nothing else in the set changed.

**M6-T1e reviewer step (2026-10-20).** `tools/own6.py` installs docs/ownership.md's KN4 (M6-T1a's text: copy groups and held slots, the two null refinements, event 3, the universal write) over the prototype; `judge2b.py`, review/M4-T16d's `judge16d.py` (and so review/M4-T2a's `goldens4.py`), review/M4-T1d's `judge1d.py` and review/M4-T3a's `judge.py` install it. The pin's `d03_make_twice` gains `P1.b` in W (the refused second store is a write); `plants2b.py`'s `callNoKill`, `callNoWrite`, `nullArgOff`, `constArgOff` and `resultIsParam` are ported to the branch's text.

**Since M6-T4b-f1 (2026-10-20, the reviewer step on the review sets; `docs/reviews/M6-T4b-f1.md`).** `docs/ownership.md` section 4,
"Typed junctions", and 5.1, rule 4: a call's effect `p ++ w` is made only where the argument is typed at its parameter, a class of the
parameter's type being a class of `p`. One pinned line moved, and nothing else in the set: `b19_class_flow_of_an_argument`'s
`p.G#cellAsBox(Lp/Cell;)V` keeps its verdict and its reason (`REJECT [UNSUPPORTED_TYPE:Lp/Box;@571]`: section 3's report of the class
flow, after which "the state goes on as it was") and its `R=[]`, and its shape `W=[P0.x]` became `W=[]`. The argument `c` is `Ref(P(0))`,
whose class is `p.Cell` only, for the parameter `b : p.Box`. So the call is a junction that is not typed at `P(0)`, and takeBox's effect
`P0.x` is left out ("an argument that is not typed at its parameter has none"). Both classes are owned, so they are reference types, and
the state after the call is `⊥` (5.1, rule 4). Re-pinned by `judge2b.py --update`; the expectations, the prototype's notes, the JVM
against the model and the four plants of the gate are as before.
Carried onto `main`'s README at merge step (e) of the merge after M6-T1e (`f76607823`): the pinned line and the set are the same on the merged branch.

**M6-T1c owner update (2026-10-21).** `tools/own6.py` reads 5.0's flags (KN4 (d)) as M6-T1c's lifter writes them, one function per slot kind: a nullable entry parameter starts `M((P(k)))`; a nullable callee parameter takes `const null`, `Null` and `M(p)` with no null reason; a nullable callee result is `M((A(s)))`; a nullable return takes them too (ALIAS_RETURN still read); a nullable field is outside DA, its read is `M(p ++ [.f])` with the heap-read group rule, and a store into it follows the table's rows (null store, the move of `M((A(s)))` with its group then `M(q)`, ALIAS_STORE for another `M(p)`, the copy of a value class). Before, a document with a parameter or return flag stopped the module (counted unread by review/M4-T2a's goldens4) and a field flag was ignored. On the 19 flagged goldens the module reads 15 (the other 4 for a block or a JDK callee, as before) and gives the manifests' 103 entries line for line; every set that installs it is green.
Carried onto `main`'s README at merge step (3) of the merge of main before M6-T1c's lane-T checks (`cf0594a2c`): on the merged branch main's `expected/probes.txt` (`b19`'s `W=[]`) is the product's 1,104 lines byte for byte beside this `own6.py`, the module reads the same 15 of the 19 flagged goldens and gives their 103 entries line for line, and every set that installs it is green alone.
