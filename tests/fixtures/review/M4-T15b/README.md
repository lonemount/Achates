# Review set M4-T15b: the classification API and the object harness

Reviewer, 2026-10-06, round 1, extended in round 2 with F2 and F3 and in round 3 (2026-10-07) with F4; round 4 (2026-10-07, F4 only) approved the repair with no new check (`docs/reviews/M4-T15b.md`). The task's trusted change is `OwnChecker.classify` and the public
`TypeClasses.kind` (`frontend/own`, commit `f709d87b`); its untrusted consumers are the harness for objects (`frontend/jvmrun`,
`frontend/diff`, `frontend/cli`). One review covers both.

**The property.** (1) Outside `achates.own`, `OwnChecker.classify(doc.classes()).kind(n)` is the type class that docs/ownership.md
section 3 gives `n` in the document's records (value, owned, open; absent names open), whatever the order of the records and whatever
the caller does with its list afterwards, and two records of one name are refused; nothing else of the checker is reachable. (2) The
differential's JVM side judges an accepted method by the method alone: its inputs meet the manifest's words (docs/fixture-format.md 9.1:
the hook first, the declared class itself at every depth, nonnull, fresh, no static reaching them) and are the lines the model reads; its
outcome and post-states are read at the objects of entry; the monitor reports exactly the four rules of docs/testing.md 2.2 over
footprints of arrays and owned objects (leaf ones too), value objects shared freely and compared by their fields; and check (5) reports
exactly the overlap writes of plan/M4-tasks.md, M4-T15b.

## Checks (`run.sh`)

| Step | What | Judge |
|---|---|---|
| 0 | compiles `java/rv`, `java/rg`, `java/rb` and `tools/Probe15b.java` (package `achates.cli`, against the CLI's install); GH's hidden class gets GHSub's bytes, whose class file then leaves the class path | javac |
| 1 `api` | `OwnChecker.classify` on hand cases (255 and 256 dimensions, `[F`, `D`, `String`, arrays of classes, `Record` and other supers, subclass records, cycles, a field of an absent class, value through owned), on every spelling of a name other than the binary one, on duplicates in five positions, on a list changed after the call; then 2,000 random class sets (`tools/classsets.py`; 20,000 under `--deep`) against the second reading of the M4-T16c set (`M4-T16c/tools/leaf16.py`), in two other orders with the list cut after the call; the surface of `TypeClasses` (final, no public constructor or field, `kind(String)` the one public query) | the text, through leaf16.py |
| 2 `run` | 42 monitor probes through `JvmRunner` with the shape `HarnessShapes` makes, as `achates diff` runs them: rule 1 (array, owned, leaf owned objects shared or reached twice; value, leaf value and record objects shared: no finding), rule 2 (a static of the method's class by the run-time class, through an `Object[]`; a value object: none), rule 3 (array, leaf, static at entry; a value: none), rule 4 (scalars, value objects swapped or replaced by equal ones, a value class whose `equals` says all are equal, records, leaf and nested arrays), receivers (`args[0]`, written or not, returned, two posts, leaf and value receivers), constructors (declared inputs only, the result's footprint, a static, a written parameter at index 0), each with its exact outcome line and rule set; materialization (a record constructor that changes a value is a harness error); the shapes (a subclass record makes a leaf open; static, instance, constructor layouts; the manifest's written names as indices); `DiffInputs` with no admissible object; the input builder (hook values in seed order and their calls; anonymous subclass at the root, in a field, after a null field, a hidden class, a null result: errors; a null field: skipped; shared arrays across results, a static of the class, the same object: errors; shared value objects: allowed; a hook not deterministic: a harness error at the call; records with and without a hook; a class with neither rule; a `gen` that is no hook; the default builder three classes deep and every kind of field with lengths 1, 2, 4, 8 and edge values); `jvm-run --ir` through the CLI (a receiver, a constructor's exit 3 and rules, an open class not run); **F1** (`rb.Big`), **F2** (`rb.BigRefs`), **F3** (`rb.Rows`) and **F4** (`rb.RowsArg`) | the text |
| 3 `overlap` | check (5) through `HeapMonitor.callEntry` with the checker's owned classes: the four cases of the task's brief, a leaf object, a value object, a write undone, a reference to an equal copy, a throw, an object twice in one argument, the rows of a matrix, nested tokens | the text |
| 4 `--plants` | twelve copies of the product with one rule broken, each seen by a check of 1 to 3 (below) | |

## Finding F1 (round 1): the cost of a call grows with every static primitive array of the method's class

`HeapMonitor.walk` and `footprint` now take an object's children from `cells()`, which makes a `Cell` and a path string for every element
of a primitive array; on main they recursed into `Object[]` rows only. `walk` runs over the static fields of the method's class in the new
input check before every call (`inputViolations`, with or without `--heap-check`) and twice more under the monitor. `rb.Big#id(I)I`
reads no static; its class holds `static int[] TABLE = new int[1 << 22]`. On main's harness (`git archive main frontend/jvmrun`) three calls
take 170 ms with or without the monitor; on the branch every call times out at the default 2 s (D13), which the differential counts as a
mismatch. Measured on the branch: 2^19 elements, about 0.7 s a call; 2^20, about 1.5 s; 2^21 and more, a timeout. The elements of a
primitive array are values, never followed (docs/testing.md 2.2; the javadoc of `walk`). Checks `run`: `cost.static-array` and
`cost.static-array.heap-check`. With primitive arrays as leaves in `walk` and `footprint` (their elements stay in `snapshot`), every check
of the set passes.

## Finding F2 (round 2): the cost of a call grows with every element of the method class's static reference arrays

The round-2 repair makes primitive arrays leaves in `walk` and `footprint` (`referenceCells`); a reference array still gives a `Cell` and a
path string for every element through `cells()`, and only then does `walk`/`footprint` drop the elements that are no footprint object (null,
a `String`, a value object, an object of an open class). On main, `walk` and `footprint` looked at each element of an `Object[]` row and
made a path only for an element that is an array. `rb.BigRefs#id(I)I` reads no static; its class holds `static String[] NAMES` and `static
Object[] SLOTS`, each `new ...[1 << 22]`, all null. On main's harness (`git archive main frontend/jvmrun`, compiled against the install's
other jars, a three-call driver): 2 ms a call without the monitor, 30 ms with it. On the branch at `4b112903`: every call times out at the
default 2 s (D13), with or without `--heap-check` (the input check walks the statics before every call; the monitor twice more), which
`achates diff` counts as a mismatch. One such array of `1 << 22` nulls: 1.3 s a call without the monitor, a timeout with it; `1 << 20`
non-null strings: 1 s a call under the monitor (main 50 ms). The input builder calls the same check for every generated object, so a
class with such a static also slows each of its generated inputs. Checks `run`: `cost.static-ref-arrays` and
`cost.static-ref-arrays.heap-check`. A scratch repair that, for an `Object[]`, makes cells only for the elements that are tracked (arrays and
objects of owned classes), with the same paths, passes every check of steps 2 and 3 (151 and 17); semantics are unchanged, since `walk` and
`footprint` skip the other elements anyway. The plants leave the cost probes out (`-Dnocost`).

## Finding F3 (round 2): without the monitor, a call with only scalar inputs walks the statics of the method's class

`HeapMonitor.inputViolations` runs before every call, with or without `--heap-check`, and walks the static fields of the method's class
before it looks at the inputs; when no input is an array or an object of an owned class, the walk can find nothing (an input reachable from a
static needs an input in a footprint). On main a call without the monitor reads no static of the class. `rb.Rows#id(I)I` reads no static; its
class holds `static int[][] ROWS = new int[1 << 22][0]`. Without the monitor, main: 3 ms a call; the branch: a timeout at the default 2 s
(D13), or, given longer, the worker dies of its heap (`-Xmx512m`) and the runner reports "the worker JVM died (exit 1); the method may have
called System.exit". At `1 << 21` rows: 2.3 s a call with a fresh worker, under 2 s with one warmed by the set's other probes; hence
`1 << 22`. Under the monitor, rule 2 must walk the statics, and main times out at `1 << 21` rows too, so that mode is not judged. Check
`run`: `cost.static-rows` (without the monitor only). A scratch repair that returns no finding at once when no input is tracked, on top of
the F2 repair, passes every check of steps 2 and 3 (152 and 17); the F2 repair alone still fails `cost.static-rows`.

## Finding F4 (round 3): without the monitor, a call whose tracked inputs are all decoded arrays walks the statics of the method's class

The round-3 repair of F3 skips the statics walk of `HeapMonitor.inputViolations` only when the input footprint is empty. When an input is an
array, the check still walks the static fields of the method's class before every call, with or without `--heap-check`, to see whether the
array is reachable from one. The worker decodes every array argument afresh from its line, and no fixture code sees it before the call:
docs/promise/assumptions.md section 5 says of exactly this that "none is reachable from a static field" (and docs/value-format.md
section 4, "Copies"); docs/fixture-format.md 9.1 asks the statics check of hook inputs, which fixture code builds. On main a call without
the monitor reads no static of the class. `rb.RowsArg#len([I)I` (`return a.length;`) reads no static; its class holds `static int[][] ROWS
= new int[1 << 22][0]`. Without the monitor, main's harness (`git archive main frontend/jvmrun`, the three-call driver of round 2): 1 ms a
call at `1 << 19`, `1 << 20`, `1 << 21` and `1 << 22` rows; the branch at `6fd30190`: 0.4 s, 0.6 s, 1.2 s and a timeout at the default 2 s
(D13). Under the monitor the extra walk is one more on top of main's two (at `1 << 19` rows, main about 0.55 s a call, the branch about
0.9 s, with the repair below about 0.7 s), a constant factor like N4 and not judged. Check `run`: `cost.static-rows-array` (without the
monitor only). A scratch repair that returns the forest findings at once, without the statics walk, when every object of the input
footprint is an array (`if (m.entry.keySet().stream().allMatch(HeapMonitor::isArray)) return List.copyOf(findings);` in place of the
round-3 early return; an owned object in the footprint, which a hook or a constructor built, still gets the walk) passes every check of
steps 2 and 3 (153 and 17), the gen.* static and freshness probes included; 2 ms a call at `1 << 22` rows. My round-2 request named only
inputs that are all scalars: F4 is the same cost with an array among them, which I missed then.

## Plants (`--plants`, and in `--deep`)

| Plant | Broken | Seen by |
|---|---|---|
| api-duplicates | `classify` takes two records of one name | api.duplicate |
| api-subclass-records | a record's `super` does not make a class extended | api hand cases and random sets |
| values-by-equals | value objects compared with their `equals` | rule 4 on `Q` (missed) and `P` (false) |
| arrays-only | the M3 footprint: arrays, no owned object | 26 monitor and overlap checks |
| no-class-check | `ObjectInputs` without `getClass() == declared` | gen.null-then-anonymous (elsewhere `from()` still refuses the class) |
| no-earlier | no memory of earlier hook results | gen.share.1 |
| no-exact-value | a materialized object need not equal its line | materialize.normalized |
| no-determinism | a rebuilt hook object need not equal its line | gen.nondet.call |
| no-rule-3 | rule 3 off | leak and constructor probes |
| overlap-per-path | check (5) counts paths, not arguments | overlap.one-argument |
| overlap-no-arrays | check (5) leaves arrays out | overlap.interior-array, row-shared |
| shape-direct-records | `HarnessShapes` classifies without subclass records | shape.subclass-record, cli.open-class |

The plant runs leave out the F1 to F4 probes (`-Dnocost`), so that each plant is seen by its own checks.

## Notes (not findings)

- N1: check (5) follows arrays and the objects of the classes it is given (the javadoc: the checker's owned classes), so an object of an
  open class is neither counted nor walked through; the brief says "leave out the objects of value classes, as a footprint does", and a
  footprint (assumptions.md section 1) holds only arrays and owned objects, so the two agree on what is counted. A judged method that
  shows `ALIAS_ARGS` names no open class (it would be refused for it), so its own calls carry only footprint objects; fixture-format.md
  6.2's sentence names only value classes. M4-T6 passes the set.
- N2: `jvm-run --ir` on a method whose signature names an open class exits 1 with the message on the inputs file; main gives the same for
  any signature the format does not read.
- N3: the monitor still judges after a throw (docs/testing.md 2.2, "a throw included"), where same-behavior.md 3.2 says the shape rule
  does not apply: stricter than the promise, as on main.
- N4 (round 2): under the monitor, a static array of many rows (each an array, so each tracked) costs the branch's walk about twice main's
  per walk, even with the F2 and F3 repairs: `static int[][]` of `1 << 20` rows, main 1.2 s a call, the branch with both repairs a timeout.
  A constant factor (a `Cell` for each row); main itself times out at `1 << 21`, so no check is filed on it.
- N5 (round 2): an `OutOfMemoryError` or `StackOverflowError` in the harness's own walk (outside the reflective call) is not caught in
  `WorkerMain.call`, so the worker dies and the runner reports "the method may have called System.exit"; main's monitor does the same.
- N6 (round 4): no check here sees a plant that drops the worker's input check (`WorkerMain.call`, before each call). Scratch probes do:
  an owned receiver, or an owned argument beside an `int[]`, that its constructor makes reachable from a static of the method's class
  is refused there. No check is filed: that refusal is stricter than the text. fixture-format.md 9.1 asks the statics check of hook
  inputs, against their own class's statics, and point 2 of `unshared(p)` is a run condition on the statics the activation reads.
  `gen.static` and `gen.share.1` (the text's cases) see the plants of the round-4 line (`anyMatch`; no walk at all).

About 10 CPU s alone in the gate on the branch (each timed-out call adds 2 s); `--deep` 40 s wall, 51 CPU s. Round 3: 8 s wall, 9 CPU s
(user+sys) alone at one-minute load 5.8, with F4's timeout; `--plants` 33 s wall. Round 4: 4.8 s wall, 6.6 CPU s alone at one-minute load 1.9; `--plants` 23 s wall.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** The plant `no-class-check` did not apply on `main` (its text left `ObjectInputs.java` with `dce37c612`, M6: `exact(object, declared)` reads a node's variants too), and re-cut it was seen by no check: an object of an anonymous or hidden class is refused a second time by the coding of the object (`is not a codable class of the table`), so the four probes that asked for "an error" (`gen.anonymous-root`, `gen.anonymous-field`, `gen.hidden`, `gen.null-then-anonymous`) could not tell whether the exact-class rule ran. They now ask for that rule's own error, naming the declared class (`Probe15b.classError`; docs/fixture-format.md 9.1, "Exact runtime classes"), which is more than they asked; the plant, re-cut to the product's line, fails all four.

**C2-T1b (reviewer, 2026-11-17; C2-T1a's F4, `docs/runs/C2.md`).** The plants `values-by-equals` and `arrays-only` did not apply on `main` (`the text occurs 0 times`): their search text left `HeapMonitor.java` with `c28d86c3d` (M12: the monitor's `owned` and `values` are sets of class names, `o.getClass().getName()` where the line read `o.getClass()`). Each is re-cut to the product's line; the replacement is unchanged, so each plants the change it names, and each is seen by the checks of the table above (2 and 26 failures, the first `monitor.unwritten-value-equal.rules` and `monitor.share-array.rules`). No check and no probe changed.
