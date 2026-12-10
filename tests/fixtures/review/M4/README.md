# Reviewer fixtures for M4-R2 (the whole checker, `docs/ownership.md`)

Filed by the reviewer on 2026-10-08 against `main` at `0439925f` (the checker as M4-T1d, M4-T2b, M4-T16d and their repairs left
it, with the lifter of M4-T1c and M4-T2a). Verdict in `docs/reviews/M4-R2.md`.

**Property.** No method that the checker accepts shares mutable state: on an execution that satisfies the method's assumptions,
the objects of owned types (primitive arrays, final and leaf classes with mutable fields) reachable from the arguments and the
result form a forest when the method returns, the result is reachable from no argument, no unwritten parameter changes, and at
every call inside, the arguments whose places the callee writes reach no place it reaches through another argument. A leaf
class (kind `class`, super `Object`, no record of the document names it as `super`) is a type on those terms, and every accepted
method whose activation names one lists `closed_world`.

**The question** (`plan/M4.md`, "Reviewer scope"): a program the checker accepts that shares mutable state. None was found. The
attack was by compiled programs (javac, ECJ, kotlinc), where the earlier reviews of the checker (M4-T1d, M4-T2b, M4-T16d, M4-T3a,
M4-T16c) had hand-written IR and the author's prototype: the shapes a compiler writes for one source expression (a value on the
operand stack across two stores, a store inside a return or an argument list, evaluation order between a field read and a store
to the same field, `dup` before `astore`), constructors (javac's `this$0` store before `super()`, a record's compact constructor
that refers to `this` before the fields are assigned, `this(…)` chains with helpers before and after, field and instance
initializers, Kotlin's `init` blocks around property initializers, data classes, secondary constructors), leaf classes
(extended by a nested class of another class, by an anonymous class, by an abstract class, by a Kotlin object expression; with
final, private and static methods; through an interface-typed local; reached through fields two levels down), calls (the
receiver with its own array, interiors of one object, rows with variable indices, mutual recursion with the writer in the
partner, `ping`/`pong` through receivers, one fresh array twice, a constructor with one array for two parameters) and the
paths through fields in loops with moves and calls. The fixtures are the attacks that held, each an accept or a reject with its
evidence; a set that pins the checker's answer to each shape so that a later change which lets one through is caught.

**Run.** `tests/fixtures/review/M4/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with it).
Needs `java` and `javac` (the pinned JDK 21), `bin/achates` and the CLI's install (the jars, ASM, ECJ, kotlinc). About 20 CPU s
in the gate once the compiles are in the fixture store (40 the first time); `--deep` adds the differential of the 83 accept parts.

| File | What it holds |
|---|---|
| `ShareStores.java` | 11 `ALIAS_STORE` parts with a witness: chained stores (`a.w = b.w = new int[2]`, `m[0] = m[1] = …`, `c.b = d.b = new SBox()`, `int[] t = m[0] = …; m[1] = t`, a row into a field and a field into a row), a fresh array stored twice, a leaf parameter into a field and a leaf's array into another's, a constructor that keeps its array parameter, and javac's inner-class constructor (`this$0`). |
| `ShareReturns.java` | 9 `ALIAS_RETURN` parts and 1 `ALIAS_STORE` with a witness: `return b.w = new int[n]`, `b.w = t = new int[2]; return t`, `return c.b = b`, a conditional whose one arm stores, a part of a fresh object returned after the object moved, `return this` from a builder and from `self()`, a leaf class's getter and a field of a leaf class returned; and a fresh array of arrays returned after one row moved into a parameter (`ALIAS_STORE`, the witness sees the row twice). |
| `ShareArgs.java` | 9 `ALIAS_ARGS` parts with a witness (check 5 at the call inside the activation): `b.fill(b.w)`, `copy(b.w = new int[2], b.w)`, `c.b.fill(c.b.w)`, `copy(c.m[i], c.m[j])`, one object two levels down passed twice, `wEv(a, a, 3)` whose partner writes, `a.ping(a, 3)`, `copy(t, t)` on a fresh array, `new ABox(a, a)`. |
| `Rejects.java` | 24 parts with evidence `none`: `AMBIGUOUS_PATH` (a field read before a store to it in one expression, a conditional of a move and a fresh array, a local that a call's write ends, a row before a loop that replaces rows, a fresh array moved in each pass, a value local joined with a fresh one, a loop that returns the first or the last array, an index that is then incremented, `alen` of a field in an index, a path through a copy of the base), `NULLABLE_FIELD` (a value class's receiver leaving through a holder, a copy of `this`, a call on `this`; the record's compact constructor), `UNKNOWN_EXTERNAL` (the record's delegating constructor, a default method through a leaf class, a builder's caller), `UNRESOLVED_DISPATCH` (two implementations, a class an anonymous class extends), `UNSUPPORTED_TYPE` (the anonymous class, a class a nested class of another class extends, an abstract class). |
| `Accepts.java` | 34 `ACCEPT` parts, `diff+monitor`: the accepts beside the rejects (`incIdx`, a part of a fresh object returned, a fresh row kept, the receiver with its own array to a reader or an array-only writer, rows with different constants, two trees of one object, a row kept across a scalar-writing call, a loop that moves a fresh array in each pass, a value copied in a loop, a `this(…)` chain with a helper that writes the receiver after `DA`, three levels down, a throw after a move, a leaf class through an interface-typed local, with final and private methods, a copy constructor and static factories, a value shared by two holders, a record whose other constructor lets `this` out after `this(…)`, example 15's `interiorWriteX`, constructors of value and owned classes). `gen` hooks build the value objects (final fields) and the holders of them. |
| `KShare.kt` | 11 sharing parts with a witness (kotlinc): a `@JvmField` property stored from another's, `also { it.w = a }` (`ALIAS_STORE` and `ALIAS_RETURN`), a hand-written setter, `class KSCell(val b: KSBox)`, the setter of an `open` leaf class's property; the getters kotlinc writes, `apply { x = 1 }` inlined; the receiver with its own array to a writer, and a leaf class's method that writes its parameter, called with the receiver. |
| `KRejects.kt` | 8 parts with evidence `none`: `init { h.p = this }` before a property initializer, `lateinit`, an `open class` with a subclass, a `sealed class`, an object expression, `b ?: KRBox()`, a swap through accessors; and two `ACCEPT` parts of milestone M6, `diff+monitor`: `KRHold`'s constructor, whose `p: KRPt? = null` is a `nullable` field since M6-T1c's flags (ownership 5.0; it was `NULLABLE_FIELD` until then), and, since M6-T3b's reviewer step, `copyDefault`'s `copy(y = 5)` (`copy$default` a marker method; `KRPair` has a `gen` hook). |
| `KAccepts.kt` | 17 `ACCEPT` parts: an `open class` nothing extends (`cha` and `exact` calls, `closed_world`), a leaf class through a field, a data class as a value (copy, components, a secondary constructor that stores `this` after the fields), `?.`, `?:` on a scalar, `!!`, `also` on a fresh object, a function with a default argument (its `$default` forwarder is not judged), a loop over a `@JvmField` array. The `@JvmStatic` forwarders `KAHold#gen` and `KAPt#gen` read `Companion`: `UNSUPPORTED_TYPE:L…$Companion;` since the M5-T1d reviewer step (L38.2). |
| `tools/Judge.java` | One JVM: every method of every fixture's class files (ASM) through the CLI's own `extract --closure` and `check`; the manifest as one line per method against `expected/<Stem>.<compiler>.txt`; each header part against the manifest's entry. `PIN=1 run.sh` rewrites the pins (the reviewer, never the gate). |
| `expected/` | The pins: verdict, reason codes with details and lines, reads, writes, the result's kind, `closed_world` (which no header field can say) and the number of callees, for 13 (file, compiler) pairs; the helpers, drivers and the compilers' synthetic methods included. |

**How the fixtures are judged.** The files wait under the M4-R2 line of `STATUS.md` ("Waiting fixtures") and are judged by the
product like any fixture once the line is Done (the builder-trusted step of `plan/M4-tasks.md`, M4-R2, writes their goldens and
evidence results). Before that, and in every gate after, `run.sh` judges them in a scratch root of milestone M4 with no waiting
line: the judge (every method, the pins, the headers), then `achates evidence` on the files with a REJECT part (the verdicts and reasons,
and every witness under the monitor: 72 witness runs, each with a violation of the check its code names; KRejects' two ACCEPT parts
are of milestone M6, deferred there), and under `--deep` the files with an ACCEPT part through the differential in the real root (83
parts, model = JVM, the monitor silent). A method the checker accepts that shares would
fail twice: its header's REJECT against the manifest's ACCEPTED, and the witness's finding against the accept.

**What the set does not do.** No fixture can exercise `closed_world`'s second case (an object of a subclass of a leaf class
outside the analysed classes): the harness builds the declared classes themselves, and every class of a fixture file is on the
class path of its run. The reviewer's probes of the lifter's rule 4 are M4-T2a's and M4-T16b's.

## M6-T3b's reviewer step before round 1 (2026-10-21; `docs/reviews/M6-T3b.md`, "Step before round 1")

M6-T3a's text, on M6-T3b's lifter and checker, moves four kotlinc lines; each was derived from the text first.
- `KRejectsKt#copyDefault`: `p.copy(y = 5)` calls `KRPair.copy$default`, a marker method by IR L40 (synthetic, static, `$default`,
  last `Object`, its slot never loaded) whose only reason is the marker's entry-only `UNSUPPORTED_TYPE` (`docs/ownership.md` 5.1, 8):
  in S\*, callable. The call pushes `aconst_null` right before the invocation, so `copyDefault` is `ACCEPT reads=["p"] writes=[]
  ret=value - callees=2` (the helper and `getY`). Its part is `milestone: M6`, `verdict: ACCEPT`, `evidence: diff+monitor` (deferred
  in this set's scratch root of milestone M4, as `review/M6-T1c` does for `KRHold#<init>`); its selector stays, so the fixture's
  entries and goldens do not move (`fixtures golden`: IR, manifest and five Lean modules equal). The differential needs a way to
  build a `KRPair` (`docs/fixture-format.md` 9.1, "Neither"), so `KRPair` gains `companion object { @JvmStatic fun gen(seed: Int) }`
  on its own line; the prose loses two lines for the header's two, so every source line stays. `achates diff` on the part: 144 rows,
  0 mismatches. The hook adds four methods to the judge's pin, each from the text: `KRPair$Companion#<init>()V` `ACCEPT` (fresh),
  `KRPair$Companion#gen` `ACCEPT` (a value), `KRPair$Companion#<init>(Marker)V` a marker method in S\* (`REJECT` with the marker's
  reason alone), and the `@JvmStatic` forwarder `KRPair#gen` `UNSUPPORTED_TYPE:Lreview/KRPair$Companion;` (L38.2: "an `@JvmStatic`
  wrapper").
- `KRSeal#<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V`: lifted as a marker method (L40); its own reason (the open
  receiver `KRSeal`), the closure's `UNKNOWN_EXTERNAL` of `KRSeal#<init>()V` (rejected) and the marker's entry-only reason.
- `KRSeal$A#<init>()V`: lifted now (its callee has a record), rejected by its own type reasons, and, by `docs/ownership.md` 8
  ("Callees", as M6-T3a wrote it: "a lifted method outside S\* is rejected, with its own reasons and `UNKNOWN_EXTERNAL:<callee id>`"),
  with `UNKNOWN_EXTERNAL` of the marker constructor at line 42. The product leaves that reason out (**finding F2 for round 1**): the pin
  is the text's, so this set fails on that line until the product or the text moves.
- `KAcceptsKt#defaultArg$default`: lifted as a marker method; `b` joins the parameter and a fresh `KABox` (`AMBIGUOUS_PATH@65`, as
  `elvis`), beside the marker's reason; outside S\*.

## M6-T3b-F2, step (4) (reviewer, 2026-10-21; decision "M6-T3b-F2", items 2, 7 and 8)

F2 is settled by the text, not the product (`docs/ownership.md` 8, "Callees", builder-trusted's `e8e06ba43`). `KRSeal$A#<init>()V` is
an ordinary constructor (no `DefaultConstructorMarker` parameter) with its own type reasons, so it is outside S and has exactly its own
reasons: `UNSUPPORTED_TYPE:Lreview/KRSeal$A;` and the class flow `UNSUPPORTED_TYPE:Lreview/KRSeal;@42`, without the closure's
`UNKNOWN_EXTERNAL` of the marker constructor. The pin returns to that line, the product's. `KRSeal#<init>(Marker)V`, a marker method
outside S\*, keeps its own reason, the closure's `UNKNOWN_EXTERNAL:review.KRSeal#<init>()V` and the marker's, as the text's marker
sentence gives; the five unmoved lines F2 named (`KROpenSub#<init>`, `anon`, `useOpen`, `useSealed`, `KRejectsKt$anon$o$1#<init>`)
already follow the text. On a document of every method of `KRejects` (48, `extract --closure`), `review/M4-T2a`'s `goldens4.py`
prototype lines, brought to the marker case in the same step, equal the product's on all 48.

## M6-T1c's merge of main after M6-T3b, step (5) (reviewer, 2026-10-22; `docs/reviews/M6-T1c.md`)

`KRejects.kt` carries both sides: M6-T3b's `copyDefault` part (`milestone: M6`, `verdict: ACCEPT`, `evidence: diff+monitor`) and
`KRPair`'s `gen`, and this branch's `KRHold#<init>` part (the same three lines). Its comment keeps M6-T3b's sentences and this
branch's on `KRHold`, and no longer lists "a nullable property starting at `null`" among the rejects. The two headers add four
lines and the comment is one line longer than either side's, with the blank line after `package review` left out, so every source
line is two below the base's (and main's), as at builder-trusted's merge `af530f0b3`, whose regenerated goldens give the same lines
(the hook's `golden --affected`: IR, manifest and five Lean modules equal). With the blank line kept, every line would move once
more, and the goldens would have to be regenerated in the same commit. `expected/KRejects.kotlinc.txt` moves by those two lines
alone: 14 line numbers in 12 entries, each +2 (`KRPt` `@39`, `KRLate` `@41`, `KROpenSub` `@43`, `KRSeal$A` `@44`, `KRBox` `@46`,
`tickOpen` `@48`, the object `@51`, `elvis` `@53`, `swap` `@54`). The judge's output is that derived pin byte for byte, and nothing
else in the set moved. The line 42 that the M6-T3b paragraphs above cite for `KRSeal` is 44 here.

## M6-T4c's reviewer step before round 1 (2026-10-22; `docs/reviews/M6-T4c.md`, "Step before round 1")

M6-T4c marks `KRSeal`'s tree (docs/ir-spec.md 2.6.1, KS1: an abstract `KRSeal` with `PermittedSubclasses [KRSeal$A]`, a final
`KRSeal$A` whose `super` is `KRSeal`), and lifts 6.1's delegation case (KS2.5). kotlinc writes `private KRSeal()V` as `aload_0;
invokespecial Object.<init>()V; return` (no store for `var n = 0`), the synthetic `KRSeal(DefaultConstructorMarker)V` as `aload_0;
invokespecial KRSeal.<init>()V; return`, and `KRSeal$A()V` as `aload_0; aconst_null; invokespecial KRSeal.<init>(Marker)V; return`.
Each of the three is a delegation (6.1's shape), and each of the two `invokespecial`s of a node's `<init>` on `this` is a linked
delegation call (a `Methodref`; `D` is `C` or its direct superclass and declares the descriptor; `D` accessible; the constructor private
from its own class, or public). So both calls are dropped: no IR `call`, and "the closure's step 4 does not demand a method model for
an omitted delegation call". Two lines of `expected/KRejects.kotlinc.txt` move, and no other:
- `KRSeal#<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V` loses the closure's `UNKNOWN_EXTERNAL:review.KRSeal#<init>()V`
  (the call of the rejected `KRSeal()V` is gone); its own `UNSUPPORTED_TYPE:Lreview/KRSeal;` (a node-typed `this`: ir-spec 6.1, "A
  node constructor requested as an entry still has node-typed `this` and is rejected by ownership 3.1") and the marker's reason stay.
- `KRSeal$A#<init>()V` loses the class flow `UNSUPPORTED_TYPE:Lreview/KRSeal;@44` (the flow of `this` into the call's `KRSeal`
  receiver, M6-T3b-F2 above) with the call; `UNSUPPORTED_TYPE:Lreview/KRSeal$A;` stays: `KRSeal` declares `n`, so by 3.1 ("No node on
  its chain may declare an instance field") `KRSeal$A` is no type, and its node is open.
The judge's output is the pin byte for byte; nothing else in the set moved (210 header parts, `evidence` 127 methods pass).
