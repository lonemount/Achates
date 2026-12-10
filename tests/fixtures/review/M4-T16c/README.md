# Reviewer fixtures for M4-T16c (`docs/ownership.md`: the leaf rule)

Filed by the reviewer on 2026-10-06 (round 1) against branch `M4-T16c` (a text amendment and its evidence, no code).
Verdict in `docs/reviews/M4-T16c.md`.

**Property.** A class of kind `class` with `super` `java.lang.Object` that no record of the document names as its `super`
is a type (value or owned, by the fields), and every accepted method whose activation names one, as
`docs/promise/assumptions.md` section 1 defines "names" (the parameters with `this` and a constructor's receiver, the
result, the locals, each `new`, the method's own class when it is an instance method or a constructor, and the closure over
field types, for the method and every method in the closure of its callees, reachable or not), lists `closed_world`, and no
other accepted method lists it unless a `cha` call is in that closure. Every other class of kind `class`, `abstract` or
`interface` stays open (`UNSUPPORTED_TYPE:<descriptor>`), whether or not a judged method names the subclass that makes it
so. So an accepted method whose activation meets an object of a subclass of a leaf class, outside the analysed classes,
has the word in its manifest.

**Run.** `tests/fixtures/review/M4-T16c/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with
it). Needs `python3`, `java` and `javac` (the pinned JDK 21) and the pinned ASM jar; ECJ, the assembler and kotlinc
(`--deep`) come from the CLI's install. No checker of leaf classes exists yet (M4-T16d), so the judge is the text read a
second time, against the author's prototype that computed the text's examples, and the JVM for the class shapes:

| Tool | What it is |
|---|---|
| `tools/leaf16.py` | The second reading: the leaf condition and the type classes of section 3, the callees' closure and the set N of classes an activation names (section 8, item 7; the promise's section 1), the word; and the readings the text rules out (`VARIANTS`), one each, for the power check. Written from the text, not from the prototype. |
| `tools/cases16.py` | 75 methods over 30 records, written with the author's builder: the mirrors of the four fixtures here (ids as `docs/fixture-format.md` section 8) and `Only`, the shapes no compiler writes (a local of a leaf class's type assigned `null` and never read; a call that follows a certain `NullPointerException`; an arm no execution takes; a leaf class with no field; a static method of a leaf class). Each carries the reviewer's expectation: the verdict and codes, and `cw` or `!cw`. |
| `tools/judge16.py` | The driver: the cases through the prototype (`docs/notes/ownership-m4/own.py`) byte for byte against `expected/cases.txt`; each expectation; the second reading against the prototype on every method (the word and its two triggers) and record (value, owned, open), and on the type-classes rule (an open class among a method's own types is reported, and every `UNSUPPORTED_TYPE` detail is an open class); the fixture headers against their mirrors; the author's heap run with objects of outside subclasses; and the forced run (every place of a leaf class's type at entry holds an outside object in turn: the method must list the word). `--random FIRST COUNT`: the same comparison on the prototype's leaf profile (`gen.py`). |
| `tools/Kinds.java` | Reads class files with ASM and prints each class's `kind` as `docs/ir-spec.md` 2.6 defines it from the header's access flags, its superclass, which classes name it as super, and the leaf set that section 3 would take. |
| `tools/shapes/Shapes.java`, `KShapes.kt` | The shapes: a leaf class, extended classes, a class with another superclass, abstract and interface, a class with an anonymous subclass, one with a local subclass, one with an abstract subclass, enums with and without bodies, a record, nested classes (`Outer$P`, private in the source, is kind `class`), a sealed class, a class that inherits a default method; the Kotlin forms (`open`, `sealed`, `object`, `data`, `enum`, `inner`, `value`, a companion, an object expression). Pinned per compiler in `expected/kinds-*.txt`. |
| `tools/Facts16.java` | The pinned JVM loads a class of kind `class` with super `java/lang/Record` (built with ASM) and a subclass of it; an anonymous and a local subclass's object pass where the leaf class is declared. |
| `expected/cases.txt`, `random.txt`, `kinds-*.txt` | The pins. `cases.txt` has, per method, the prototype's line and the second reading's N, `cha` and `leaf`; `random.txt` the summary of the gate's 500 documents. |

**The fixtures** (`// achates-fixture`; they waited under the architect's line in `STATUS.md`, "Waiting fixtures", until
M4-T16e's activation (`f217c9a5`), and are now judged by the product like any fixture; their manifest goldens pin
`closed_world`, which no header field can, and `review/M4-T2a`'s `tools/goldens4.py` reads every manifest golden against this
set's second reading):

| File | What it presses |
|---|---|
| `LeafRoutes.java` | The routes and the triggers (section 8, item 7; section 12, "the routes"): a leaf class as a parameter, a constructor's receiver, an instance method's receiver, a result, a `new` and a local, a callee's class at one and two levels and through a cycle, a final class's field at one and two levels, a final value class's field; and the places that list no word: a scalar method, a final chain with no leaf class, a static method of the leaf class itself. `tick` is a `cha` call through the leaf class (the word once). javac and ECJ. |
| `LeafOpenShapes.java` | The classes that look like leaf classes and are open: extended by a final class, by an anonymous class, by a local class, by an abstract class (a record names each as super, though no judged method names the subclass); a class with another superclass that nothing extends; abstract; interface; and a `cha` call through an extended class (`tickExt`: the class is refused, whatever the call). |
| `LeafRecordSuper.asm` | **The finding of round 1.** A class of kind `class` whose `super` is `java/lang/Record`, which no Java compiler writes and the pinned HotSpot loads (`tools/Facts16.java`): section 3 makes it open (neither a final class, by its kind, nor a leaf class, by its super), and section 10's first row does not name it among what waits. `Q`, the same with super `Object`, is a leaf class. |
| `KLeafRoutes.kt` | The Kotlin form: an `open class` as a leaf class (its `fun` is final, so the call is `exact` and the word is listed all the same), an `open class` with a subclass, a final class that names the leaf class through a field. |

What `run.sh` checks: (1) the judge; (2) the random differential (500 documents, 4,000 under `--deep`); (3) every source
compiles (javac, ECJ, the assembler; kotlinc under `--deep`); (4) the kinds of the shapes against the pins (javac, ECJ;
kotlinc under `--deep`); (5) the JVM facts; (6) power: the prototype's seven planted leaf faults and nine readings that the
text rules out each fail the judge, and the two readings the text calls equivalent (the method's own class adds nothing to
the parameters; a `new` is assigned to a local of its class) do not; under `--deep` the same on 100 random documents.
About 40 CPU s in the gate.
