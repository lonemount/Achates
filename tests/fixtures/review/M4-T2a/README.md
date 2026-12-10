# Reviewer set for M4-T2a: the lifter for calls and the complete class-path index

Reviewer step 3 of M4-T2a (`plan/M4-tasks.md`), 2026-10-07. The set waited under its line of `STATUS.md` ("Waiting fixtures") until
M4-T2a's activation (bddadedf removed the line); `run.sh` ran in the gate all the same. Activation round 2 (2026-10-08) added section 6:
every manifest golden read again (`tools/goldens4.py`).

## The property

From `docs/ir-spec.md` 2.6, L19, L33, L34, 3.2.3 and 7.1, and `docs/ownership.md` section 3:

1. **Rule 4 of the class set.** The document holds a record for every analysed class whose `super` is a member that is an object class of
   kind `class`, read from every class file of the run's class path, whatever the entries and the closure. A record of kind `class` that no
   record names as its `super` has no analysed subclass: a document that leaves one out makes a class look like a leaf class that is not
   one, and the checker accepts methods on it under `closed_world`. A class that cannot be written is counted, not left out: its analysed
   superclasses cannot be written either, and their methods are refused, never failed.
2. **L34.** An `invokevirtual` or `invokeinterface` names the method that JVMS 5.4.6 selects for every concrete analysed receiver: `exact`
   when the method is private or final or the class is final, `cha` when the selections give one method, `UNRESOLVED_DISPATCH` when they give
   none or several, or when such a class, or any superclass or superinterface of one, cannot be written (whether or not the selection
   reads it: decision "M5-F4, review round 1: F1 and F2").
3. **3.2.3 and L19 (d).** A call whose parameter is `Z`, `B`, `S` or `C` is linked exactly when the IR shows its argument in range.
4. **7.1.** The document holds the records of the run set: the entries and, with the closure, their callees (the constructors of object
   classes, the one target of an instance call); the platform's classes (the JDK, the pinned Kotlin standard library, by where a class was
   read from) declare no callee.

## Files

| File | What |
|---|---|
| `run.sh` | Compiles `tools/` against the CLI's install and runs `review.Review2a` (one JVM, one processor, about 8 CPU s), then `tools/goldens4.py` (about 4 CPU s); `want` is the `ok` count: 70 since round 4, 80 since activation round 2, no finding open |
| `tools/Review2a.java` | The driver: lifts with `Lifter.liftDocument` (closure, structurer) over `ClassPath.of`, what `achates extract --closure` runs; the checks of each section; the pins |
| `tools/Index2a.java` | A second reading of 2.6 from the text: the class path's first-hit class files (a multi-release jar's `META-INF/versions/` left out since round 1, a jar without `Multi-Release: true` read whole; a module descriptor, `ACC_MODULE`, at any place no class, and since round 2 a file called `module-info.class` that declares a class is one; since round 3 the flag makes a descriptor only at version 53.0 or above, as the pinned JDK reads it, by the major version alone), writability by 2.2, the propagation up the superclasses, throwable and object classes, the class set by rules 1 to 4, and the false leaves of a document |
| `tools/Range2a.java` | A second reading of 3.2.3 on IR documents: the T-locals of each narrow type and every narrow argument of a lifted call |
| `tools/Fuzz2a.java` | Random methods with narrow arguments (constants at the edges, conversions, bit and arithmetic operations, locals, joins, loops, narrow call results, array elements), lifted with the narrow callee and with an `int` twin: linked exactly when Range2a reads the twin's argument in range |
| `tools/Scenarios.java` | The class paths (javac in process, ASM, jars) and what the text gives for each: S1 to S37, E1 (section 1; S29 to S31 since round 2, S32 to S35 since round 3, S36 and S37 since round 4); D1 to D21 and D9i (section 2; D18 and D19 since round 1, around the F2 repair; D20 since round 3; D21 since round 4); N (section 3); I1 to I6, K1 (section 4) |
| `tools/Checker2a.java` | Round 1 (F10, fixed in round 2): the checker (`OwnChecker.check`) on a document whose methods walk a list, in a thread, under a budget of 10 CPU s of the process; the last check of the set (a thread over its budget runs on until the JVM exits) |
| `tools/Build2a.java` | javac, ASM, jars, a multi-release manifest, the JVM's class-path loader, `Unsafe.allocateInstance` |
| `expected/*.ir.json` | The pins: the product's documents of the scenarios that hold, read against the text when written (`--write`); a finding's document is pinned when it is fixed |
| `tools/goldens4.py` | Activation round 2: every IR golden with its manifest golden (1,409 at the activation) through the leaf rule read again (review/M4-T16c's `leaf16.py` with review/M4-T16d's walker: `closed_world` exactly when the reading lists it; every open parameter, result, local or constant type an `UNSUPPORTED_TYPE`; any other `UNSUPPORTED_TYPE` a class flow, docs/ownership.md section 3: a reason with a line on a record that the reading takes as open) and the M4-T3a prototype (`docs/notes/ownership-m4/own.py`: its line on every document it reads, the standing N1 differences of review/M4-T16d allowed); floors of 1,400 documents, 8,000 accepted and 7,800 prototype lines the same; eight manifests planted in memory, each reported on its method beside the unplanted control; since M6-F5's second gate both readings read section 3's class-name guard (`tools/names6.py`), with six more plants. `--deep` (under 3 GB of address space since then): review/M4-T16d's heap against the value model on every accepted method, 20 inputs (about 5 min) |
| `tools/names6.py` | M6-F5's second gate: docs/ownership.md section 3's class-name guard (M6-T1a's text) installed on both readings of `goldens4.py`: a class whose binary name is not ASCII identifier segments `[A-Za-z_$][A-Za-z0-9_$]*` is no plain class, before the fixed point, so it is open, and so is a class with a field of it. Also the prototype without the guard (for the planted acceptances) and each reading with the guard after the fixed point (for the plants of the readings) |
| `tools/trees6.py` | M6-T4c's reviewer step after the triage dry run: the closed class trees installed on both readings of `goldens4.py`: docs/ir-spec.md 2.6.1's rule on the records (candidate records, the tree of a root, (c) to (e); the marked records must be exactly the nodes), docs/ownership.md 3.1 (a variant a type by the final-class rule with a node as its superclass and no field on its chain of nodes; a node a type when no node of its whole tree declares a field and every variant of that tree is a type, a value class when every variant below it is one; KS7: a node parameter or result is `UNSUPPORTED_TYPE`; the flow of a class into a node above it; the narrowing; a test reads nothing) and section 8's match trigger of `closed_world` (a `test` or a `narrow: true` assignment anywhere in the activation); `ALT` names eight readings the texts rule out, for the plants |
| `tools/objects6.py` | M6-F1b's reviewer step: `docs/ownership.md`'s object-methods (KD4) over the prototype: a lifted instance `equals(Object)`, `hashCode()` or `toString()` gets `OBJECT_METHOD` in its own judgement (`own.type_reasons`), so its callers leave S* by the prototype's closure; `ALT` 'off' (no rule) and 'static' (a static one refused too) for the power (below, "M6-F1b's goldens"). |
| `documents/` | M6-T4c's reviewer step after the dry run: `Trees6.ir.json`, lifted from `src/Trees6.java` with the entries in `Trees6.entries` (three trees: a typed one with a value and an owned variant, one open by a node's field, one open by a variant beside an intermediate node; an injection, tests, a narrowing, the trigger through a callee, a variant and a node parameter); `run.sh` writes its manifest with the product checker in each run, and `--deep` lifts it again |
| `LeafRule4.java` | A marked fixture (javac, ECJ): a leaf class accepted, a class with an unreferenced subclass and one with an anonymous subclass rejected as open; judged by the evidence since the activation (bddadedf: all six results pass) |

## Findings (FAIL FINDING lines; docs/reviews/M4-T2a.md has the evidence)

F2 to F7 were fixed in step 4 and are plain checks since round 1 (their documents pinned: `S23`, `S26`, `E1`). F8 to F10 were fixed for
round 2 and are plain checks since (pinned: `S27`, `I5`). F11 and F12 were fixed for round 3 and are plain checks since (pinned: `S29`,
`S30`, `S31`). F13 was fixed for round 4 and is a plain check since (pinned: `S32`, `S33`, `S34`; D20 judged against the JVM). No finding
is open.

Round 4 added, around the F13 repair (`ACC_MODULE` read by the major version, 53 or above): **S36** (`p/Sub` at 52.1 with the bit, a
directory), **S37** (`p/module-info` at 52.1 with the bit, a jar) and **D21** (D20 with B at 45.3). HotSpot keeps the bit by the major
version alone and takes any minor below 56.0, so each is a class the JVM loads and makes (their `note` lines). ASM's `ClassNode.version`
is `minor << 16 | major`, so a test of the whole word takes 52.1 (65588) and 45.3 (196653) for 53.0 or above. Power (round 4): the
version word compared unmasked in `World` and `Dispatch`, ahead of the lib: 67 ok, 12 FAIL (S36 and S37 four lines and the pin each,
D21 two); unmasked in `Dispatch` alone: 69 ok, D21's two lines; the branch: 70 ok, 0 FAIL.

Round 3's finding, fixed for round 4, as round 3 wrote it:

- **F13 (S32, S33, S34, D20):** a class file below version 53.0 with the flag `ACC_MODULE` (0x8000). JVMS 4.1 gives the flag to the class
  file of a module, which is 53.0 or above (Java SE 9 assigned it); the pinned JDK's HotSpot keeps the bit only from major version 53 on and
  masks it below, so the JVM's application loader loads such a file as a class and makes one (each scenario's `note` line says so). The
  product leaves out every class file with the bit, whatever its version: `World.index`, `World.analysed` and `World.analysedClasses` (since
  `927b7e4e`), round 3's `ClassPath.classes` for a file called `module-info`, and `Dispatch`'s concrete classes. `p/Sub` (S32, a directory),
  `p/module-info` (S33, a jar) and the root `module-info` (S34), each version 52.0 with the bit and `super p/Base`, are missed: `Base` looks
  like a leaf class and `get(Base)` is accepted under `closed_world` (four lines each). D20 is D2 with B at 52.0 and the bit: `call` is
  lifted `cha p.A#m()I` and accepted, and its target returns 1 where the JVM's call on a B returns 2 (two lines; with only the index
  repaired, D20 still fails on `Dispatch`'s concrete classes). S35, the boundary, holds: at 53.0 the JVM derives no class
  (`NoClassDefFoundError`, "is not a class because access_flag ACC_MODULE is set"), and the product leaves it out.

Power (round 3): the bit read as a module's only at version 53.0 or above in `ClassPath.classes`, `World` (index, `analysed`,
`analysedClasses`) and `Dispatch`'s concrete classes, ahead of the lib: 67 ok, 0 FAIL; without the `Dispatch` part: 66 ok, D20's two lines;
the branch: 63 ok, 14 `FAIL FINDING` lines.

Round 2's findings, fixed for round 3, as round 2 wrote them:

- **F11 (S29, S30):** the F9 repair skips every file called `module-info.class`, at any depth, by its name. A class called `module-info` in
  the package `p` (the pinned kotlinc 2.4.20 writes `p/module-info.class`, public final, `super p/Base`, no `ACC_MODULE`, for
  `package p; class `module-info` : Base()`) is a class file of the path, and the JVM's application loader loads `p.module-info` from a
  directory or a jar and makes one. 2.6 leaves out `module-info.class` because it "declares a module and no class"; this one declares a
  class. It is missed: `Base` looks like a leaf class and `get(Base)` is accepted under `closed_world` (four lines each: the class set twice,
  the false leaf, the checker's status). Before round 2 the index read it (`classes [p.Base, p.module-info]`, `get` open).
- **F12 (S31):** the class `module-info` of the unnamed package (kotlinc writes it for `class `module-info` : p.Base()` in a file with no
  package), at the root of a directory: `World.jdkClass` takes it for a class of the JDK, because the run-time image has a resource
  `module-info.class` (`java.base`'s module descriptor), and since round 2 the index skips it by name too. The JDK has no class of that
  name, and the JVM's application loader loads it from the class path and makes one. A false leaf as in F11 (four lines).

Power (round 2, kept for the record): `ClassPath.classes` skipping a `module-info.class` only when it declares a module (`ACC_MODULE`, read with ASM) and
`World.jdkClass` answering false for `module-info`, both ahead of the lib: 62 ok, 0 FAIL; the branch: 59 ok, 12 `FAIL FINDING` lines.

Round 1's findings, fixed for round 2, as round 1 wrote them:

- **F8 (S27):** the F4 repair leaves out the `META-INF/versions/` entries of *every* jar; `docs/scan.md` section 2 leaves out those of a
  multi-release jar only. A jar without `Multi-Release: true` holding `META-INF/versions/9/p/Sub.class` (its class `META-INF.versions.9.p.Sub`
  extends `p.Base`; the JVM's loader loads it from that jar and makes one) is missed: `Base` looks like a leaf class and `get(Base)` is
  accepted under `closed_world` (four lines: the class set twice, the false leaf, the checker's status).
- **F9 (I5):** since the F4 repair a directory's `META-INF/versions/9/module-info.class` (a multi-release build's output, an unpacked
  multi-release jar) is taken for the class `META-INF.versions.9.module-info`, and the run stops on it ("the class file says it is
  module-info"); 2.6 says that `module-info.class` declares no class and is no analysed class, and `docs/scan.md` that it is skipped.
  The failure direction, never a wrong model.
- **F10 (section 5, `Checker2a`):** the F1 repair runs section 5's analysis on every method that names an open class, and a class on a
  cycle of field types is open because no finite tree has it (`docs/ownership.md` section 3): in `while (h != null) { c++; h = h.next; }`
  the binding of `h` gains a step `.next` on each pass and the loop's head never settles. The checker had not ended after 604 CPU s (1.26 GB
  resident and growing) on a document of three methods, so it gives no manifest, where before the repair it gave one in 0.1 s (`count` and `build` `UNSUPPORTED_TYPE` of
  the class, `plain` accepted), as section 3 and section 1's "Limits" (no unsettled head but the fresh-array store) give.

Step 3's findings, fixed in step 4, as step 3 wrote them:


- **F2 (D7):** `Dispatch.selection` walks the superclass chain from the top and lets a public declaration *above* the resolved method's class
  into its "overriding" list, so a method of a subclass in another package is taken as an override of a package-private resolved method.
  JVMS 5.4.5 and HotSpot select `A.m` (1); the IR says `cha q.C#m()I` (3).
- **F3 (D14, D15):** L34 step 2's "such a class cannot be written" is not asked of the concrete receiver class itself (only of the classes
  the selection reads after it). A one implementor whose name holds `#` makes the document invalid, a failure of the whole run ("a bug of
  the lifter"); one with two fields of one name gives `UNKNOWN_EXTERNAL` where the text gives `UNRESOLVED_DISPATCH`.
- **F4 (S23):** `ClassPath.classes` leaves out every file under `META-INF/` of a directory and of a jar, where the text leaves out only a
  jar's versioned entries. A class `META-INF.x.Sub extends Base` (a legal binary name; the JVM's loader loads it and makes objects of it) is
  missed: `Base` looks like a leaf class and `get(Base)` is accepted under `closed_world`.
- **F5 (S26):** a class whose binary name holds a backslash, in a jar entry `p\Sub.class` (JVMS 4.2.1 allows it; the JVM's loader loads it):
  `ClassPath.find` refuses the name, and the index stops the run ("an enumerated class file cannot be read") where the text has an analysed
  class that cannot be written, and refusals.
- **F6 (E1):** the closure adds the constructor of every analysed class to the run set; 7.1 adds "the constructor of an `invokespecial` of an
  `<init>` of an object class (L33)" only. The documents hold refused records of `Ä#<init>` and `1E#<init>` (throwable classes). The pins of
  `review/M4-T1c` hold such records too (constructors of throwable classes: `Stackless`, `Mid`, `Leaf`, `ExnMembers$Cov`, `E`, `F`, ...):
  they move when F6 is fixed.
- **F7 (K1), for the text first:** L29 recognises `Intrinsics.checkNotNull*` by owner, name and descriptor. A class of the user's called
  `kotlin.jvm.internal.Intrinsics` (an analysed class: 2.6, where a class was read from decides it) is taken as the pinned library's: `f` is
  accepted with `writes: []`, and its model returns 7 where the JVM returns 42 and writes the array.

## Notes (no check fails for them)

- **N1 (S22):** a multi-release jar whose root `p/Sub` does not extend `Base` and whose `META-INF/versions/21/p/Sub` does: the text reads the
  root entries only (`docs/scan.md` section 2, "as the lifter reads it"), and the JVM's class-path loader loads the versioned class (it says
  so on every run). The lifter then models classes that the JVM does not run. A question for the text.
- **N2 (D17):** an `invokeinterface` whose selection is a package-private method: the JVM throws `IllegalAccessError` (JVMS 6.5). L34's
  linking (a) to (e) all hold; the product refuses the call (`Linking.linkedInstance`), the sound direction, which D17 pins. L34 should say so.
- **N3:** `ClassPath.find` and `platform` open every jar of the path again for each name (`indexOf`), so the index of a large class path
  is slow: the CLI's own 35 jars (32,313 classes) take 101 s in `classes()` and about 2.4 ms a `find`, some three minutes a run.
- **N5 (S28):** the JDK versions no entry name under `META-INF/`, so the JVM's loader loads `META-INF.versions.9.p.Sub` from a multi-release
  jar too, which the text leaves out (its versioned entries): S28 pins the text's reading (Base a leaf); beside N1, a question for the text.
- **N6 (I6):** a multi-release build's output directory (`META-INF/versions/9/p/Sub.class` that says `p/Sub`) stops the run since the F4
  repair (I4's failure), where the index skipped `META-INF/` before; the JVM never loads such a file. 2.6 does not say what a class file at
  another place than its name is for the lifter (only `docs/scan.md` does, for a scan): a question for the text.
- **N7 (round 2):** since the F8 repair `ClassPath.classes` reads each jar's manifest, and a manifest that Java cannot parse (an invalid
  header name, a line over 512 bytes, `Multi-Release:true` with no space) stops the run ("the class path cannot be read"), where round 1
  lifted it. The JVM's loader loads no class of a named package from such a jar either (`ClassNotFoundException`). The failure direction;
  the text does not say what such a jar is.
- **I4:** a class file at another place than its name says is a failure of the run (as `docs/scan.md` section 2 says for a scan); S24, a
  superclass cycle, ends with the methods that name the classes refused.
- **Power:** a plant in `CallRanges` (`i2b` in range of `C`) is caught by the fuzz on dozens of methods (the 31 fixed cases alone miss it); a
  plant in `ClassPath.classes` (the first element only) is caught by S6, S7 and S9 (false leaves, the checker's status, the pins).

**M5-T1d dry run (reviewer, 2026-10-10).** Section 6 failed 171 times on the scratch activation: the M4-T3b prototype has no `static`
place, so a local loaded from a constant table was unbound, `extracted_constants` was never written, and a write or a return through the
table was accepted. tools/own5.py installs docs/ownership.md's M5 words on the prototype's module, written from the text: `S(F)` a
read-only root of no parameter (in no `reads` or `writes`); `statics`: a store through any descendant of `S(F)` is `STATIC_ARRAY_WRITE`
(at the call for a callee's write to an argument rooted there), a static-derived reference stored is `ALIAS_STORE` and returned is
`ALIAS_RETURN`, a table passed to a callee whose closure reads a reference static is `ALIAS_ARGS`; section 8 item 6: `extracted_constants`
exactly when a `load static` is in the method's transitive closure, after `clinit_ok`. A method that reads no static is judged as before.
On the activation every manifest equals the layer's line: 45 documents read statics, 156 accepted entries with `extracted_constants`,
9 `ALIAS_RETURN`, 6 `STATIC_ARRAY_WRITE`. No golden holds the `ALIAS_ARGS` clause (review/M5-T1b's probes do). Four more plants
(`extracted_constants` dropped, and added beside a static read; a static-table write and a returned static table accepted) are reported,
and are notes before the activation.

## M5-T1-f1, step 1a4 (2026-10-11)

Since M5-T1-f1 every link of the lifter reads L38.4's closed list over the JVM's input arguments (G0, L12), so the set's old
`-Dfuzz=N` made every link the tool's (63 FAIL lines in triage's dry run). The fuzz seeds now go by an environment variable,
`ACHATES_REVIEW_FUZZ_SEEDS` (3 in the gate, 40 under `--deep`), a harness channel that L38.4 names (decision "M5-T1-f1, the tool
JVM's arguments", item 2); no check or count changed.

## M6-T2g's reviewer step before round 1 (reviewer, 2026-10-20; `docs/reviews/M6-T2g.md`, "Step before round 1")

The branch implements 2.6's class-path index as `main`'s text has it since M6-T2a (CP1 to CP4, "One reading", P2k, "Stops and their
order"; `docs/ir-spec.md` at `18629b0a`): `PathIndex` reads every class file of every element through the shared reader when the index
is made, and the first stop ends the run with a decided failure of the class path naming the rule, the element and the entry. The text
names this set: "This stops the versioned subclass of S22 and the versioned-path classes of S27/S28 in `review/M4-T2a`, including a path
the JVM loads under its literal `META-INF.versions.…` name. It also stops a directory's such file (I6)" (CP1); "I4: CP4 stops as today"
and "S26 ... CP4 holds" (`docs/notes/kotlin-unsigned.md` section 3). Brought to that text:

- **S22, S27, S28** were class sets with a document each (N1 and N5's questions for the text, F8's pinned repair); they are stop checks
  now (`Review2a.stop`): the lifter fails with `class path: CP1: <jar>!/META-INF/versions/<n>/p/Sub.class: versioned class file`, writes
  no document, and `Index2a.stop`, the second reading of "Stops and their order", stops at the same rule, element and entry. Their
  three pins `expected/S22-multi-release.ir.json`, `S27-versioned-path-plain-jar.ir.json` and `S28-versioned-path-multi-release.ir.json`
  are removed: no document exists for them. The JVM notes stay (the loader still loads the versioned classes, which is why CP1 stops).
- **I4** (`p/Wrong.class` that says `q/Other`) and **I6** (a multi-release build's output directory) were notes (N6); they are stop checks
  now: CP4 and CP1 with their diagnostics.
- `Index2a` gained `stop` (CP3 before CP2 for a jar; the class files in ascending UTF-8 order; magic, header, module descriptor, then
  CP1, CP4, P2k) and `stopped`: a class set where the second reading stops and the product writes a document is a `FAIL`.
- `S23`, `S26`, `S29` to `S37`, `K1`, `I1` to `I3`, `I5` and every other scenario hold as pinned: `want` is 86 ok lines (81 before).
- N1, N5 and N6 above describe the index before M6-T2g; the text answered them with CP1.

## M6-T3b's reviewer step before round 1 (2026-10-21; `docs/reviews/M6-T3b.md`, "Step before round 1")

`tools/goldens4.py` read every manifest golden with M4's prototype, which knows no marker parameter: on M6-T3b's goldens it rejected
`review/M4/KRejects`'s `copyDefault` with `UNKNOWN_EXTERNAL` of `KRPair#copy$default`, a marker helper the text makes callable. Both
readings now take M6's marker methods as M6-T3a's text gives them: `demarked` leaves a lifted method's `kind: "marker"` parameter out
(`docs/ownership.md` 3, "Marker declarations"; 5.1), the prototype judges the rest, and a marker method's own line is then `REJECT` with
the entry-only `UNSUPPORTED_TYPE:<marked descriptor>` beside its other reasons (`docs/ownership.md` 8); the leaf rule (section 1) reads
the same copy and requires exactly one such reason, without a line, of each marker entry. Three plants on KRejects, each reported: the
caller refused as before M6-T3b, the helper's own entry accepted, its entry-only reason dropped. `--deep`'s heap check counts
`copyDefault` and `KtStaticCompanion`'s readers among the methods the interpreters cannot run (no failure).

## M6-T3b-F2, step (4) (reviewer, 2026-10-21; decision "M6-T3b-F2", items 2 and 7)

`proto_lines` added the marker reason to the M4 prototype's line of each marker method, and the prototype gives the closure's
`UNKNOWN_EXTERNAL` to members of S only (`own.py`'s closure). `docs/ownership.md` 8, "Callees", as the decision gives it, lists for a
marker method outside S\* its own reasons, `UNKNOWN_EXTERNAL` at each call whose lifted callee is outside S\*, and the marker's. The
reading now adds that `UNKNOWN_EXTERNAL` (at the call statement's line) to a marker method outside S\*, with S\* the methods whose
prototype line is `ACCEPT` before the marker's reason is added. No golden holds a marker method outside S\* (the one lifted marker
method of the goldens, `KRPair#copy$default`, is in S\*), so no result moved. On a document of every method of `review/M4`'s
`KRejects` (48 methods), the old reading differs from the product at `KRSeal#<init>(Marker)V` alone (it drops
`UNKNOWN_EXTERNAL:review.KRSeal#<init>()V`) and the new one equals the product on all 48.

## Since M6-G4's reviewer step on the review sets (2026-10-20)

`tools/goldens4.py` gave 4 failures on M6-G4's document fixture `DocStaticJoin`: `joinTwoTables`, `joinTableParam`, `joinTableFresh` and
`joinRowsDifferent`. In each, the manifest (and the test writer's header) says `REJECT [AMBIGUOUS_PATH]` at a store through a join of a
table with another table, a parameter, a fresh array or another row. `tools/own5.py` added `STATIC_ARRAY_WRITE` at that store, because
it took any path of the base rooted at S(F). `docs/ownership.md` section 4's write rule says "Every `store` whose base is usable calls
`write(q)` ... `STATIC_ARRAY_WRITE`" and "A non-usable base reports its use and gives no usable slot". So `own5.static_slot` now asks a
usable base (not stale, one path, not maybe-null) whose one path is rooted at S(F). No lifted golden has such a store, since L38
refuses it before the checker. Over every IR golden, the prototype lines with the old and new `own5.py` differ in exactly those 4
methods. Two plants (a document store through a table, its `STATIC_ARRAY_WRITE` dropped; the code added at the join's store) are
reported. The plant "a write through a static table accepted" stays on a lifted golden (`OwnStaticTablePassed#passRowWrite`): the
document goldens sort before `ecj/` and took it otherwise. `docs/reviews/M6-G4.md`, "Step 6".

## M6-F5's second gate (reviewer, 2026-10-21)

Triage's gate on lane T of the M6-F5 branch (`docs/runs/M6.md`, "M6-F5 — second gate on lane T") stopped here: 18 FAIL lines, none a
finding, all on the branch's `UnsupClassNameGrammar` (assembler and kotlinc). Section 6's two readings are the M4 text's and had no rule for a
class name, so they took `spec.Hy-phen`, `spec.Module-info` and `spec.Café` (each a valid object class) as plain classes, and `spec.Holder`
(a field of `spec.Hy-phen`) too, and said ACCEPT where the manifests say `REJECT [UNSUPPORTED_TYPE:<descriptor>]`. docs/ownership.md section 3
(M6-T1a's text, on the branch) gives the manifests' verdicts: such a class "is open and reports `UNSUPPORTED_TYPE:<descriptor>` with no line",
the rule is "applied before the type fixed point, so a field of such a class makes its containing class open too". `tools/names6.py` now
installs that rule on both readings; nothing else of them changed, and no file is left out or pinned:

- On the 1,982 IR goldens (13,162 method lines), the prototype's lines and the leaf reading's (`closed_world`, open descriptors) without the
  guard and with it differ on exactly the eight methods (`useAccent`, `useCapital`, `useHolder`, `useHyphen` in each file), now REJECT with
  each manifest's reason. The only records that the guard refuses are those three classes of the two files.
- Six plants: an acceptance of a method that names such a class, directly (`useAccent`) and through a field (`useHolder`), as the prototype
  without the guard writes it, reported by each reading; and each reading with the guard after the fixed point, where `useHolder`'s reason is
  then unexplained (reported). `want` is 90: the six, and the four M5 plants, `ok` since M5-T1d's activation, which the floor of 80 had left out.
- `--deep`: `goldens4.py` runs under 3 GB of address space. The interpreters' runs of PitBoundsNegSize's `sizeOverflow` and
  `sizeOverflowByte` (each compiler) allocate without bound: under the bound each is a `MemoryError`, counted as a method the interpreters
  cannot run (the same six under the M4 readings), where an unbounded run met the lane's 7.5 GB limit and was killed.

## Main merged into M6-F5 (reviewer, 2026-10-22)

M6-F5's merge of `main` (at `de463bcd1`, after M6-T3b) conflicted in this README and `run.sh` only: both sides had appended sections
(the three above from `main`, the M6-F5 one from the branch) and both had raised `want` (`main` 86, the branch 90). Both texts are kept.
`tools/goldens4.py` merged without a conflict, so both readings take M6-T3b's marker methods and section 3's class-name guard
(`names6.py` replaces the prototype's `Doc.classify`, under `proto_lines` and `demarked`). `want` is 95, the `ok` lines of the merged set
run alone: the branch's 90, less the three class sets that are stop checks now (S22, S27, S28), plus `main`'s five stop checks (S22, S27,
S28, I4, I6) and its three marker plants on KRejects. The six M6-F5 plants are all reported. `--deep`: all ok (96);
`scripts/gate.sh --prove-reads M4-T2a` passes.

## Main merged into M6-F5 again (reviewer, 2026-10-22)

The merge of `main` at `62ba4d0b7` (after M6-G4-r and M6-F7) conflicted in this README only: both sides had appended at the end
(`main`'s M6-G4 section, the branch's two). Both texts are kept, `main`'s section first. `tools/goldens4.py` (M6-G4's two document plants)
and `tools/own5.py` (`static_slot`) merged without a conflict, so the prototype reads section 4's usable base and section 3's
class-name guard together. `want` is 97, the `ok` lines of the merged set run alone: the branch's 95 and `main`'s two plants on
`DocStaticJoin` (`joinSameTable`, `joinTwoTables`); the six M6-F5 plants are all reported. `--deep` and
`scripts/gate.sh --prove-reads M4-T2a` are recorded in `docs/reviews/M6-F5.md`.

## M6-T1c owner update (2026-10-21)

review/M4-T2b's `own6.py` reads 5.0's flags (its README), so `goldens4.py`'s second reading takes the flagged goldens: before, the 12 with a parameter or return flag were counted unread and the 7 with a field flag were read with the flag ignored (6 FAIL lines: `OwnKtNullableField#<init>`, `OwnNullFieldSetter#set`, `FieldDefaults`'s four). Now 1,686 documents are read, 10,501 lines the same. A new plant, an accepted method with a nullable return planted with the prototype's reading of the document with every flag cleared (`OwnNullReturn#maybe`, `NULL_ELEMENTS@21`), is reported: the reading is the flag's.
Carried onto `main`'s README at merge step (5) of the merge of main after M6-T3b (`af530f0b3`): `tools/goldens4.py` keeps M6-T3b's marker readings (`demarked`, `proto_lines`) and its three marker plants, with this plant after them. On the merged branch the prototype reads 1,699 documents, 10,566 lines the same; the four plants are reported (this one on `OwnNullReturn#maybe`, `NULL_ELEMENTS@21`), and the set is green alone.

## Main merged into M6-T1c after M6-F5 (reviewer, 2026-10-22)

The merge of `main` at `248b7a665` (after M6-F5) conflicted in this README only: both sides had appended at the end (`main`'s three
M6-F5 sections, the branch's M6-T1c owner update). Both texts are kept, `main`'s sections first. `tools/goldens4.py` merged without a
conflict, so both readings read section 3's class-name guard (`tools/names6.py`, `main`'s six plants) and 5.0's flags (the branch's plant
on a nullable return read without its flag). The merged set run alone prints 98 `ok` lines: `main`'s 97 and the branch's plant
(`OwnNullReturnKt#maybe`, `NULL_ELEMENTS@21`); the same tree with `main`'s `goldens4.py` prints 97, and that plant's line is the only
difference. `run.sh`'s `want` is `main`'s 97, as git merged it. `scripts/gate.sh --prove-reads M4-T2a` passes (98). `--deep` is red, 147
FAIL lines, none a finding, as before the merge (the branch's `goldens4.py` gives the same 147 on the merged tree): section 3's value model
(review/M4-T16d's) has no null, and eight methods that M6-T1c's activation accepts by 5.0's flags return null (`OwnNullReturnKt#nothing`,
`#maybe`), read a reference field left null (`FieldDefaultsKt#nullObjectRead`, `#nullArrayRead`) or leave a nullable field null in a
constructor (`OwnKtNullableField`, `FieldDefaults`'s `NullObject` and `NullArray`, `KRHold`). The model is the set's to bring to 5.0.

## UnsupNelDetail's goldens: V-RSN-1 in the prototype's lines (reviewer, 2026-10-22; M6-T1c, review/M6-F5 after the deep's red)

At the merge above the set printed 98 `ok` lines alone and `run.sh` kept `main`'s 97. Then triage wrote the goldens of
`java/spec/UnsupNelDetail.asm` and `kotlin/spec/UnsupNelDetail.kt` (`42052ceb3`): M6-T1c's activation had removed group N's waiting
lines, so both files are active. The set was red alone on them: 2 FAIL lines, 96 `ok`. The caller `viaRejected` calls a lifted callee
`g<U+0085>` that the checker rejects (`ALIAS_RETURN`). The manifest's `UNKNOWN_EXTERNAL` detail has U+FFFD there, and the prototype's
line had the raw U+0085. The manifest is the text's: `docs/ownership.md` 7 says "The checker sanitizes every control character in a
generated `detail` to U+FFFD, by the lifter's spelling in `docs/ir-spec.md` 7 (including U+0085)", and V-RSN-1 defines the control
characters. The M4-T3a prototype predates that sentence, so the fault was in this set's reading, not a finding.

`goldens4.py` now reads the prototype's lines with V-RSN-1's replacement (`v_rsn_1`, in `proto_lines`, which covers the marker
methods' closure reasons too). Two details that differ only in the replaced characters are one reason. Only four IR goldens hold a
control character (UnsupNelDetail's and UnsupNelDetailLifter's two each), and only UnsupNelDetail's two lines moved: they were the
run's only FAIL lines, and they are now the same. One more plant: the checker's detail with N8's raw U+0085, in UnsupNelDetail's
manifest, is reported ("the prototype says"). So `want` is 99, the `ok` count of the set run alone, by this set's rule: the
merge's 98 and that plant.

## M6-T4c's reviewer step after the triage dry run (reviewer, 2026-10-23; `docs/reviews/M6-T4c.md`, "Sets after the dry run")

Triage's dry run of M6-T4c's activation (`docs/runs/M6.md`, "M6-T4c — dry run", mismatch 2) found this set red on the 49 goldens
that the activation adds under `*/review/M6-T4c/`: 116 FAIL lines on ParamJoin, SlotJoin, SlotStale, SlotJoinK and SlotStaleK ("the
manifest lists closed_world, the second reading does not", "L<hierarchy class>; is open by the second reading", and the prototype's
REJECT lines). Both readings were the M4 text's, which has no hierarchy: a class whose `super` is a node is no final class, an
abstract class no plain class, and a test names no word. The manifests are the texts': no finding.

`tools/trees6.py` brings both readings to the texts (the table above), and `goldens4.py` reads, beside the goldens, the set's
documents (`--docs`: `documents/Trees6.ir.json` with the manifest that the product checker writes for it in the run). On the branch
before the activation the only golden with a marked record is review/M4's `KRejects`, whose tree is open (its node `KRSeal` declares
`n`) and whose node is a parameter (KS7), so the shapes the plants need are the documents': a typed tree named by a method (`inject`,
`test`, `callsTest`, `narrow`, `narrowJoin`, `variantParam`), a node parameter (`nodeParam`), a variant below a node with a field
(`fieldVariant`, `fieldNode`) and an intermediate node of a tree with an open variant (`openTreeMiddle`). After the activation the
plants take review/M6-T4c's goldens first where they have the shape. 25 plants, each reported on its method:
- manifests the texts rule out: `closed_world` dropped at a match (each reading), added at an injection alone (each reading); a typed
  node local reported open; an injection into a node reported as a class flow (each reading); a variant parameter reported open; a node
  parameter accepted (each reading); a variant below a node with a field accepted; a node of a tree with an open variant accepted;
- readings the texts rule out (`trees6.ALT`), each run on the unplanted manifests: the marks not read, a closed tree read as open (each
  reading); a node's fields not read, an open tree read as closed (each); a node typed by the variants below it, an open tree read as
  closed (each); no match trigger (each); no KS7 (each); and in the prototype no flow into a node, a narrowing judged as an ordinary flow,
  and a test's operand a use.

`want` is 125 (99, the line of the set's documents and the 25 plants), the same count before and after the activation. The plants
of the whole set (the reading taken as the text in a copy of the review tree) are in the review's record: each turns the set red.

**M6-T4e reviewer step before round 1 (2026-10-23).** `tools/trees6.py` reads M6-T4e's text (promise v4): no first boundary rule (KS7)
at a node parameter, `this`, result or field; a node constructor entry `UNSUPPORTED_TYPE` of the node; the typed nodes inside section 3's
least fixed point (both readings: the leaf reading's `type_classes`, the prototype's `classify`); section 8's named-node trigger (the
set N closed over the permitted lists) in place of the match trigger. `documents/src/Trees6.java` gains a node result, node fields (a
holder, a variant holding another tree's node), a node's own and static methods, its constructor as an entry and a cycle between two
trees (19 entries, 27 methods). `goldens4.py`'s tree plants are 35 (the injection-alone and variant-alone triggers, KS7's first form as a
manifest and as a reading, a node constructor entry accepted, M6-T4c's match trigger, a node-typed field open); `want` is 135. Every
golden agrees with both readings, as before (no golden manifest moved).

**M6-T4e reviewer step after the triage dry run (2026-10-23).** On the scratch activation the leaf reading reported
`Round4eJ#callOne` (javac, ECJ): `UNSUPPORTED_TYPE:Lreview4erj/JOneA;` at line 39 was "no declared open type of the method and no class
flow", since M4's reading takes a flow reason only into an open record (between two classes that are not open, M4's verified bytecode has
no flow). With trees it has one: the one target that class-hierarchy analysis selects for a node receiver is a variant's method, and the
receiver flows from the node into that method's `this`, which docs/ownership.md 3.1 ("Flow and narrowing": "Every other ordinary
unequal-class flow retains `UNSUPPORTED_TYPE:<destination descriptor>` at its statement") and section 3 ("Class flow": "an argument for a
parameter") refuse. `tools/trees6.py`'s `unequal_flows` reads section 3's list of flows (two locals, a heap read or a call result into its
target, an argument for a parameter, `this` included, a field store's value, a return) with 3.1's one exception (C into a node D above it)
and the narrowing; the leaf reading takes a reason of a typed variant or node, every one with a line, as a class flow only where a flow
into that class is at that line. `documents/src/Trees6.java` gains the shape before the activation (`ON`, one variant `OA` implementing
its abstract `f`; `nodeCallsVariant(ON)`: `UNSUPPORTED_TYPE:Lreview2a6/OA;` at line 76; 20 entries, 29 methods, re-lifted). Six more
checks, each on the first document with the shape (Trees6 on the branch, Round4eJ on the activation): the reason moved off its flow's
line (the leaf reading; the prototype's comparison drops the lines of an `UNSUPPORTED_TYPE`-only refusal, judge16d's N1), the reason
naming the receiver's node in place of the destination (both readings), the method accepted (the prototype), the reading that takes any
such reason with a line as a flow (`flowany`) not reporting the first, and M4's reading alone (`noflowtree`) reporting the unplanted
manifest. `want` is 141, on the branch and on the activation; the two plants of a node constructor entry, red on the dry run because
the unplanted Round4eJ failed, pass there.

## M6-F1b's goldens: object-methods over the prototype (reviewer, 2026-10-23; STATUS.md, "M6-F1b reviewer")

On M6-F1b's goldens the set was red alone (2 FAIL lines and the two marker plants that need an unplanted KtDataClass): the prototype
accepted `spec.Tagged#hashCode()I` (`override fun hashCode(): Int = tag`) and its caller `KtDataClassKt#tagHash`, where the manifests
have `OBJECT_METHOD` and `UNKNOWN_EXTERNAL:spec.Tagged#hashCode()I@254`. The text makes the goldens right: `docs/ownership.md`'s
`object-methods` (M6, KD4) refuses a lifted instance `equals(Ljava/lang/Object;)Z`, `hashCode()I` or `toString()Ljava/lang/String;` in
its own judgement, by the name, descriptor and instance flag alone, and its callers get `UNKNOWN_EXTERNAL` through the closure. No
golden held such an accepted override before (the rule's paragraph says so), so the prototype never met it. `tools/objects6.py`
installs the rule over the prototype (its own reasons, `own.type_reasons`), as `names6.py` and `trees6.py` do. Four checks more (145,
`want` raised from 141): Tagged's entry and tagHash's entry each planted as the reading without the rule writes them, the reading without
the rule (`objects6.ALT = 'off'`) on the unplanted goldens, and the reading that refuses a static `hashCode()I` too (`'static'`, on
`assembler/java/spec/AllStaticLink`'s accepted static one: "a static method of that name and descriptor does not match"); each is
reported. Alone: all ok (145), W18 s, about 20 CPU s; `scripts/gate.sh --prove-reads M4-T2a` passes. `--deep` stays red as before
(the paragraph above: the value model has no null and no closed trees): 238 FAIL lines, none a finding; M6-F1b adds 30 of them of the
same two kinds (KtNullableOption's null results, ObjSealedResult's node-typed results, as review/M6-T4e's Boundary4e on `main`).

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` failed on `main` with 252 lines of the heap check on 20 methods (RESULT 76, CTOR 80, NOT IN MODEL 96): the runner is M4's (docs/notes/ownership-m4: a reference slot never holds null, an object at a place of class C is C's structure) and the goldens hold M6's accepted methods with a nullable field, parameter or result and with a node of a closed class tree. `tools/values6.py` reads the two shapes over the runner, as `own5`, `names6`, `trees6` and `objects6` read their rules over the prototype: a `nullable` reference holds none or a tree (a new object's nullable field starts none, a null store, a null result, a null argument), and the value at a node-typed place is the variant's, with its fields. Every other null stays `NotInModel`; the projection onto the declared class stays for every other class. The inputs learn the shapes on a random stream of their own (a variant in place of an object of a node's own class, a null in a nullable field or argument in about one case of four), so every other method's inputs are what they were: the same 12,622 accepted methods are run and the same 3,304 are ones the interpreters cannot run (the two lists compared before and after). Power: four readings the texts rule out (`unset`, `nullret`, `project`, `first`), each reported on a golden that has the shape.

## The mutual-block bound (C2-T1x reviewer step, 2026-11-27; STATUS.md, "C2-T1x reviewer")

On C2-T1x's goldens `tools/goldens4.py` failed on the 45 documents of the `MutualBound…Past` fixtures: `the manifest says REJECT [… FIXPOINT_BLOCK …]; the prototype says ACCEPT …`, and the same for each caller's `UNKNOWN_EXTERNAL`. The prototype had no rule for `docs/ownership.md` section 7's "Mutual-block bound (`FIXPOINT_BLOCK`, C2-T1w)" (decisions "C2-T1v", item 2 (b), and "C2-T1za", item 1): "A method with a function in a block above the bound is rejected with `FIXPOINT_BLOCK`; its detail names the first function and gives n, R, N, Q, P and A. S* is computed again without it, and callers leave by `UNKNOWN_EXTERNAL`." The goldens follow the text (review/M3-T3c's README, last section, where each refused block is counted).

What `goldens4.py` reads since this step, on every golden:
- *The count is not this set's.* The measures are of a block's functions as the emitter writes them, and no reading here writes a model. Which methods are refused for a block is taken from the manifest; the count of each such block is review/M3-T3c's (`Manifests3c.blocksOf` on the writer's text).
- *Each reason against the text* (`block_refusals`): the code stands on a lifted record only, without `at` or `line`; its detail names a function and gives the six counts; n is at least 2; the detail's own counts are above the bound by the text's comparison (512 nR + 512 N + Q + 8 P + 64 A > 8,388,608; equality is within); and no more methods carry one block's detail than the block has functions.
- *The rule around the count* (`proto_lines`): a refused method must be one the prototype has in S* before the bound; the prototype then reads the document again with those methods as records outside S*, so the line of each (the code and its detail alone) and of each caller (`UNKNOWN_EXTERNAL` at the call's line, by the prototype's closure) is the prototype's, compared as every other line is. A marker method's closure reasons read the final S*, as section 8 gives them. A document the prototype read before the bound and cannot read again is a failure on each refused method, never a document "it cannot read".
- The bound has its own line (276 methods at this step, all in documents the prototype reads) and a floor: a run with refused methods and none in a document the prototype reads fails.

Power, four plants more: a refused block's counts brought within the bound; a method of a refused block with another reason in the code's place; a caller whose `UNKNOWN_EXTERNAL` names another callee; the code on a caller of a block whose functions are its methods (one method more than n). `run.sh` asks 150 checks (145 before).

