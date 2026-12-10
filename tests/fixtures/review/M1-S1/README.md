# Reviewer fixtures for M1-S1 (the first goldens)

Filed by the reviewer on 2026-10-01 against branch `M1-S1`. Verdict in `docs/reviews/M1-S1.md`.

**Property.** Every committed golden is what the specification gives for its fixture, and nothing else: the IR under
`tests/fixtures/expected/ir/javac/` is the document that `docs/ir-spec.md` sections 2, 6 and 7 prescribe for the fixture's
`javac` bytecode (canonical bytes of section 9, valid under section 10), its outcome under section 4 is the JVM's for every
argument tuple, and the Lean under `tests/fixtures/expected/lean/javac/` is the text that `docs/naming.md` ("Generated code")
prescribes for that document. A golden that disagrees with the spec would be a lifter or emitter defect frozen into the tree.

**Run.** `tests/fixtures/review/M1-S1/run.sh [<repo root>]` (about 10 s; the gate runs it). Needs `java`, `javac` (the pinned
JDK 21) and the pinned ASM jars from a Gradle dependency cache (`$GRADLE_USER_HOME/caches`, `$GRADLE_RO_DEP_CACHE`,
`$ACHATES_GRADLE_SHARED_HOME/caches`, `<root>/.gradle-user/caches`, `~/.gradle/caches`) or the CLI's install
(`frontend/cli/build/install/achates/lib`). The tools under `tools/` carry no marker.

| File | What it does or pins |
|---|---|
| `tools/Relift.java` | A second lifter, written from `docs/ir-spec.md` alone (2.1–2.5, L1–L13, section 7): ASM's tree API over the fixture compiled alone with `javac -g --release 21`; the abstract stack with the stack instructions by category, L3's freshness stores and its 256-node bound on copies, L4's checks, L6's `iinc`, L7's `boolean` boundary, L10's lines, L13's depth-64 stores, the naming scheme of 2.5, the refusal table of section 7 with `at` computed from instruction sizes, the id order by code points. Its document goes through the M1-T1a reviewer's canonical writer and must equal the golden byte for byte. |
| `tools/Reemit.java` | A second emitter, written from `docs/naming.md` alone: the five modules, the component rules (the four words, quoting against Lean's token list, `_hyg`/`_root_`, overload suffixes), the variables (globals renamed with `_`, uniqueness, quoting), the division temporaries `q<n>`/`r<n>`, the steps of a statement with the divisions bound first (left operand before right, inner before outer), the entry's argument product and projections, the registry. Must equal the five goldens byte for byte. |
| `tools/Statics5.java` | **M5-T1d reviewer step:** the reading of a `getstatic` by L38.1 to L38.5 and 2.7, from the text (the link and L19's access, the flags and the descriptor, the class clauses, a raw scan for a `putstatic` of the field, the names, every `<clinit>` against L38.3's list on the raw bytes with the pool tags and `wide`, major 50, D alone in a fresh platform-parent loader on an 8 MiB thread and its fixed batch by `findStaticGetter`, the walk by identity with 2.7's attribution and record). `Goldens.staticRows` holds every golden's rows at a read to it; `withStaticReading` reads Relift's generic row as it says. `review/M4-F2` compiles it too. |
| `tools/Goldens.java` | The driver: for every active fixture with a golden, Relift (1), the M1-T1a reviewer's Canon (2: canonical, valid, and the interpreter of section 4 against the JVM on the edge values of every parameter type, method by method), Reemit (3). Fails on a planted error (an `isub` written as `iadd` in a golden is reported three times: by the spec's document, by the JVM at 728 of 784 edge tuples, and by `Funs.lean`). **Scope since M2-T2c** (the structurer in the CLI; a golden holds every method of the closure): Relift is an M1 lifter, so each record of a golden is read by what the M1 subset says about it. A method Relift lifts, or refuses for M1 reasons alone, is judged as before (its record byte for byte, Canon, its Lean text). A method Relift refuses for M2 instructions alone (a branch, `goto`, a switch, `invokestatic`, `lcmp`) is the M2 lifter's: the golden must hold a body or a refusal with M2 codes only, and it is printed `skip … outside this M1 reader` and left to the M2 readers (the M2-T1a, M2-T1d, M2-T2a, M2-T1e sets) and the differential. A method refused for both must be refused in the golden with Relift's M1 reasons once the M2 codes are left out. A golden with any M2 record is judged record by record (the M1 records' canonical bytes must stand in it; Canon runs on it with the M2 bodies left out; each M1 definition and each module's head, refusal comments included, must stand verbatim in the golden Lean, the overload suffixes counted over the whole document); a golden without one is judged as a whole, as before. The summary line counts the skipped methods. **Since M2-R2:** a golden with no record of the M1 kind is skipped and counted (`N of them without an M1 record (heads only)` in the summary), never validated as an empty document; the head of each module is what naming gives for every record of the golden; the reasons the M2 lifter may give a method M1 refuses for M2 instructions alone are those of section 7 (`m2Refusal`). |
| `DivKept.java` | A `check.divisor` is never dropped and a `long` divisor is tested at its own width (3.3, L4, L9, section 5.3). Dead quotients (`unusedQuotient`, `twoDead`, `deadAfterLive`), one check per division instruction (`sameTwice`, `chainDiv`), and divisors whose low 32 bits are zero (`byTwoPow32`, `remTwoPow32`, `byShiftedHigh`, `remShiftedHigh`, `byWidenedHigh`). The last five are the differential tier's catch for `mutation/catalog.toml` `rt-checkdivisor-low32`, which survived conformance in `docs/runs/M1.md`: with that mutant applied to a copy of `lean/`, the generated `main` answers `throw java.lang.ArithmeticException` for `byTwoPow32(5)` and `byShiftedHigh(5, 1)` where the runtime and the JVM answer `0` (`docs/reviews/M1-S1.md`). |
| `LeanNames.java` | Names at the Lean boundary end to end: method names that are tokens (`end`, `at`, `Type`), 26 parameters named by tokens (`fun`, `def`, `by`, `in`, `Prop`, `Sort`, `let`, `theorem`, ...), parameters named like the globals the text uses (`Java`, `JInt`, `Bool`, `Unit`, `Bridge`, `JLong`, `JResult`, `JExn`, `JBool`, and `Java_` beside `Java`), parameters named like the division temporaries (`q1`, `r1`, `q2`, `r2`), the four words in method names (`sorry`, `Sorry`, `unsafeAdd`, `axiom`, `implemented_by`), four overloads of `f`, and `many` with twelve parameters of the three types. The package must build with no warning and agree with the JVM. |
| `DeepBool.java` | L13 at the boundaries javac reaches without a branch: a `boolean` under 63 `^ true` is stored before `toBool` (`flip63`: `t1`), under 62 it is not (`flip62`); a left-nested sum of 300 `ldc` constants (`sum300`, the pool passes 255 entries so the later ones are `ldc_w`) gets `t1`..`t4`, and 130 `ldc2_w` longs (`lchain`) get `t1`, `t2`. |
| `Mixed.java` | One document with lifted and refused methods chosen by method parts: bodies, an instance method (`UNSUPPORTED_TYPE:Lreview/Mixed;`), an unselected method that must appear nowhere; the refused ones are a comment block in `Funs.lean` and absent from `Bridge` and the registry. Until M2-T2c the call `viaHelper` was `UNSUPPORTED_INSN:invokestatic at 1` and the helper class appeared nowhere; since M2-T2c `viaHelper` is lifted (its part is `ACCEPT`, milestone M2, judged by the differential) and the golden holds its callee `Helper#twice` as a record of the closure, which this judge reads like any straight-line method (the M1-S2 plant is in that record). |

**Since M2-T2c (2026-10-02, the reviewer step of `plan/M2-tasks.md` M2-T2c).** `achates extract` runs the lifter and the structurer of M2, the goldens of `review/M1-T1a/Refuse.java` (`nb`, a branch) and `Mixed.java` (`viaHelper`, a call) changed with it, and the judge reads goldens by the scope above: on the tree of that step, 68 fixtures judged, 2 methods of M2 outside this reader (those two), 0 failures. What the judge does not vouch for is an M2 record: a wrong `cmp` in `nb`'s golden is not caught here (tried in a copy; the differential judges `nb`), while a wrong `at` in `tryDiv`'s record, a wrong constant in `Helper#twice` and an `iadd` written `isub` in `Mixed`'s `Funs.lean` are (the M1-S2 set keeps one of them planted).

**Since M2-R2 (2026-10-02, after M2-T6a wrote the goldens of the M2 fixtures).** With 200 goldens under `javac` the judge found most M2 fixtures with no record of the M1 kind, and validated the restricted document with no methods (`V-DOC-2 /methods: empty`, 71 fixtures); five more failed on what the M2-T2c scope had not seen: a golden that refuses a method with `UNSUPPORTED_INSN:invokestatic` at a call whose callee does not fit L19 (section 7's row of step 1, which the trusted lifter gives beside `UNKNOWN_EXTERNAL`: `CallStatic#callPick`, `Calls2#useZ`, `RefJoin#join*`), the refusal comments of the M2 lifter's refusals in the head of `Funs.lean`, and a definition that is the last of the module (`Nestmate$Inner#hidden`: the emitter writes definitions in dependency order since M2-T3b, so an M1 definition can end the file without the blank line that follows it in Reemit's text). No golden, fixture verdict or trusted path changed. The judge now: (1) skips and counts a golden with no M1 record, and judges only the heads of its modules (`Types`, `Consts`, the `Funs` head with every refusal comment, the `Bridge` head, the `Main` registry's head); (2) computes the `Funs` head over every record of the golden (`Reemit.funsHead`: the rendering is naming's, the reasons of the M2 records are the M2 readers'); (3) reads a method Relift refuses for M2 instructions alone by section 7 (`Goldens.m2Refusal`): the golden holds a body, or a refusal whose reasons are `UNKNOWN_EXTERNAL` (step 4, in any case), `UNSUPPORTED_INSN:invokestatic` at one of the method's calls (the L19 row of step 1; `Relift.callOffsets`), the lowest-offset unreachable instruction alone (step 2, only if step 1 gave nothing; `Relift.unreachable` walks the branches, `goto` and the switches: javac writes no dead code, ECJ does, finding "M2-T2b: ECJ leaves unreachable code behind"), or `IRREDUCIBLE_CFG` (step 3, only if steps 1 and 2 gave nothing); any other reason, or `IRREDUCIBLE_CFG` beside a step 1 or 2 reason, fails; (4) for a method refused for M2 instructions and M1 reasons, leaves out `UNKNOWN_EXTERNAL` and the L19 row before comparing the M1 reasons, and fails on `IRREDUCIBLE_CFG`; (5) accepts an M1 definition as the last of the module. `run.sh` prints the failures and the summary, and counts the `skip` lines instead of listing them (579 methods and 71 fixtures under `javac`). On this tree: `javac` 200 fixtures judged, 71 of them without an M1 record, 579 methods of M2 outside this reader, 0 failures (3,440 checks, 25 s of wall, 38 CPU s alone at load 7); `ecj` (`-Dgoldens.compiler=ecj`, every fixture that lists it) 158 judged, 54 without an M1 record, 404 methods of M2, 0 failures. Planted on a copy of the tree, each caught by its own message: a changed `set_option` in the `Funs` head of an all-M2 golden (`IfIcmp`); in `RefJoin#joinJdk`'s golden the call row moved to a non-call offset, `IRREDUCIBLE_CFG` added beside it, `FLOAT:ldc` added, and a dead-code reason at a reachable offset; a refusal comment's offset changed (`CallStatic`) and one removed (`Calls2`); `Nestmate`'s last definition removed; `Nestmate#secret`'s constant changed in the IR (the record, and the JVM at every edge value). `Relift.unreachable` was run on assembled methods (dead code after `goto`, after a `lookupswitch`'s arms, after a return, and a dead `goto` to a loop head; a method with every instruction reached): the instruction and offset are the spec's in each. Verdict in `docs/reviews/M2-R2-report.md`.

**Results on the branch (2026-10-01).** All 64 fixtures with goldens pass the three checks: 64 IR documents equal the spec's
derivation, 548 methods (538 lifted, 10 refused) are canonical, valid and agree with the JVM, and 320 Lean modules equal the
naming file's text (1060 checks). The 11 expected documents of the M1-T1a, M1-T1d and M1-T2 reviews equal the goldens too, and
the refusal offsets of `Refuse.java` were checked against `javap -c`. The four fixtures of this directory have no goldens yet
(triage writes them, PLAN §11.6); on the branch the tool's output for each equals the derivation of Relift and Reemit, each
package builds with no warning, and `achates diff --method all --profile quick --generated 0 tests/fixtures/review/M1-S1`
passes with 0 mismatches. What was tried and did not break the goldens is in `docs/reviews/M1-S1.md`.

**Since M4-T4b's reviewer step (2026-10-06; `plan/M4-tasks.md`, M4-T4b: the re-emitters learn the object forms from the text).**
`tools/Reemit.java`, the base of Reemit2, Reemit3 and Reemit4, writes the object forms of `docs/naming.md` ("Objects, calls and exceptions
(M4)") that a reader of the M1 to M3 records meets in a document of M4: the structures of `Types` (`types`: one for each value or owned
class, by this reader's own type classes of `docs/ownership.md` section 3 with the leaf rule, `typeClasses`; the depth-first order; the
fields' Lean types and zeros), the formats of `Bridge` after its header (`formats`, `withFormats`), the names of "Names" and "Overloads"
(`<init>` is `new` and counts with the methods `new`; the suffix is the descriptors as the class file writes them, quoted by rule 2), and
a record of M4 outside this reader as a body of M3 is (`m4Record`: a constructor, an instance method, a class type in its signature or
locals, a field place, `new`, `throw`, a call with a `dispatch` or of a descriptor that M1 to M3 never call, anything but `(I|J)*` to `I`,
`J` or `Z`). `Goldens` hands the golden's class records to the emitter's reading with the M1 records (`Types` is judged whole, and the
formats are blocks of `Bridge`). The goldens hold no object before M4-T2a's activation; until then the new check after the judge runs
`tools/m4/ObjectsBlocks.java` (in `m4/` so that the M1-S2 and M2-S1 sets, which compile `tools/*.java` with ASM alone, do not link the
product) against the product emitter on 141 documents of M4 (the spec's six M4 examples, review/M4-T4a's 17, the M4-T2b probes, through
review/M3-T4a's `tools/objdocs.py`), block by block: every one the same (the four with a leaf class are judged without the leaf rule while
the checker of the branch lacks it, until M4-T16d), 10 M1 records written, 104 formats. On the tree of the step: 141 judged, all the same;
the golden judge unchanged (every check of it passes); the set 43.6 CPU s alone at load 8 to 11.

**M4-T2a reviewer step (2026-10-07): the scope of the M1 reader at M4.** The lifter of M4 (M4-T1c, M4-T2a) is the default of `achates
extract`, so the goldens hold instance methods, class types, instance calls, `new`, fields, `throw` and the rows of L31 to L38.
`tools/Goldens.java` reads them as it read M2's and M3's: `M4_INSNS` (`new`, `getfield`, `putfield`, the three instance calls, `athrow`,
`checkcast`, `if_acmpeq`, `if_acmpne`, `putstatic`) and the class type of an analysed class (a parameter, the return, `this`) are reasons
of Relift (M1) that the text of M4 does not give (`laterReason`), and the four codes of M4 (`IDENTITY`, `MUTABLE_STATIC`,
`STATIC_ARRAY_WRITE`, `UNRESOLVED_DISPATCH`), an analysed class type and an `UNSUPPORTED_INSN` of those instructions are rows of the golden
that Relift cannot give (`m4Row`). A method that Relift refuses for those alone is `skip` (outside this reader: the M4 readers', and
the differential's); one whose M1 reasons stand beside them is compared on its M1 reasons, and a record with a code of M4 is left out of
Canon's document (Canon knows the codes of M1 and M2). `Mixed#inst` and `Refuse#inst` (instance methods of leaf value classes) are such
skips now, which M1-S2's pinned summary says.

**M4-T2a step-5 fourth attempt: the sweep of the activation (reviewer, 2026-10-08).** On the scratch activation (510 javac goldens) the
judge failed 31 records, all its own readings of M4's text, read again: (1) L29 as M4 amends it: an `ldc` of a `String` whose next
instruction in the same block is an `invokespecial` of a constructor `(Ljava/lang/String;)V` of an exception class pushes a text entry
(L35), which Relift (M1) refuses as `UNSUPPORTED_INSN:ldc`: `laterReason(x, reader)` takes it as a reason M4 does not give (an exception
class read as a throwable class of 2.6, the superclasses from the fixture's class files and then the JDK's; "the same block": no label
that a branch, a switch or a handler names between the two; `Relift.insnAt`, `Relift.blockLabels`). A probe of nine shapes: the
constructors of `IllegalStateException`, a user `RuntimeException`, `Error`, an anonymous `IOException` and `IOException` are text
entries; `new NotExn("…")`, `new StringBuilder("…")`, a static call and both `ldc` of `new Mine(c ? "p" : "q")` are not. (2) L39's row:
`INVOKEDYNAMIC` at an instance call (a record's `equals`, `hashCode`, `toString`) is a row of M4 (`m3Row(x, reader)`), where M1 and M2
give the code at an `invokedynamic` only. (3) A type row of step 3 at an instruction that M2 translates with no row of step 1 (a branch,
`goto`, a switch, `lcmp`: L35's exception entry at the end of a block, `ExnShapes#ternary`'s `goto`) is not a reason of step 1 or 2
(`withoutM3Rows`), as M3's mnemonics already were not. On the activation: 0 failures, 2,566 methods outside this reader; on the branch:
unchanged.

**M4-T2a step-5 sixth attempt, finding A16: the gate part and `--deep` (reviewer, 2026-10-08).** The set read 62.5 CPU s in the
gate of the activation (factor 1.02, 61.0 judged, over the cap of 60) with every check passing, and its cost grows with the active
fixtures (510 javac goldens on the activation; M4-T16e activates more). Its pieces one at a time on the scratch activation (two-core
quota): the tools' javac 3.4, the judge 35.8, ObjectsBlocks' javac 3.7, objdocs.py 0.2, ObjectsBlocks 4.1. The judge's JVM ran JIT and
collector threads beside the main thread: 36.4 CPU s in 20.1 s of wall even on one processor, 27.2 in 25.9 on C1. By JFR samples
its main thread spent 46 % in javac's `--release 21` platform file manager, which reopens and indexes `lib/ct.sym` on every compile
(18 ms each on C1), and a third in Canon's interpreter of section 4. Canon compiled each of the 175 goldens with an M1 record a second
time: the same source, Relift's flags but `-proc:none`. 173 of these gave the same bytes, and two gave a SourceFile of `Src.java`, Canon's name
for a source with no public class. Three changes, no check dropped:

1. `tools/Goldens.java`: check 2 runs the class files Relift compiled, for javac as for ECJ (`Canon.classesOverride`). The judge's
   output on the activation is the same byte for byte.
2. `run.sh` gate part: every JVM of the set on the gate's short flags (`-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1
   -XX:+UseSerialGC -XX:-UsePerfData`, javac through `-J`), and `-Xss64m` in both modes (javac's recursion over `review/M1-T2/Deep.java`
   overflows the default stack under C1).
3. Check 2's JVM run in the gate samples at most 4,096 tuples of a method's edge product (`-Dcanon.cap=4096`,
   `../M1-T1a/tools/Canon.java`), with the least step from total/4,096 up whose tuples give every parameter each of its edge values
   (`Canon.everyValue`, a dry pass over the indices; otherwise the method fails). `--deep` runs Canon's 120,000 with its old step on the
   JVM's defaults. On the activation the gate's sample is 401,731 runs where `--deep` has 2,989,007. Plain strides of the same cap would
   hold 40 methods to some edge values of a parameter (step 6 over `(III)`: the even indices of the last parameter only), and a step
   that shares no factor with 28, 24 and 2 is not enough either: over `LeanNames#many`'s `(IJZIJZIJZIJZ)` it gives two middle parameters
   1 and 2 of their values (the step's digit at the seventh is a multiple of 28). The least covering step there is the 443rd one tried.

The plant after the judge keeps the moved check honest in the gate. In a copy, `DivKept#twoDead(III)I` returns `a + 1` where `c = 7`, by the
straight-line term `((((c ^ 7) | -(c ^ 7)) >>> 31) ^ 1)`, beside its committed golden. So the JVM differs from the golden's record at the
runs with `c = 7` alone, index 7 of the last parameter's 28 values. The gate's step 9 reports 84 of 2,440 runs, `--deep` 756 of 21,952,
and the old stride at the same cap (step 6, a copy of Canon without the step rule) 3,659 runs that all agree: missed. Check 1 fails on
the copy too, but the plant requires check 2's line. The M1-S2 and M2-S1 sets keep their plants on these tools (default cap, unchanged).

**M5-T1d dry run (reviewer, 2026-10-10).** On the scratch activation `java/spec/UnsupEnum` failed twice: `first()` and `second()` read an
enum constant, which L38.2's descriptor clause refuses with `UNSUPPORTED_TYPE:Lspec/Dir;` at the read (`Dir` is an object class of 2.6, so
the result type has no row; the golden is the text's). `Goldens.laterReason` took that row for M4's type row of an analysed class (the
same code and detail) and left the method no M1 reason. A stage's row at a static read is now an M1 reason before anything else is asked,
as `m3Row` already read it, and it is compared with the golden's as the others are. run.sh plants `MUTABLE_STATIC` at `first()`'s read in a
copy of the golden: `staticRows` and the M1 reasons each report it, `second()` beside it passes (the plant waits for the golden before the
activation). No other comparison changed.

Measured once alone on the scratch activation as the gate runs a plain set (`scripts/gradle-env.sh`, `short_jvm`'s `JAVA_OPTS`,
`ACHATES_NO_REBUILD=1`, `bash run.sh .`, CPU from bash `times`): **25.5 CPU s**, 21.8 s wall, 3 throttled periods, all ok. A first reading
of the same set with a step rule that only avoided common factors read 25.1. `run.sh --deep` once: all ok, 48.1 CPU s, 26.6 s wall (the
step rule does not run without `-Dcanon.cap`). M1-S2, M2-S1, M1-T1a and M1-T1d pass with the changed tools. In passing, `reads` gained
`path tests/fixtures/expected/manifest/javac`. The judge has read the manifest goldens since M3-T4b (`manifestOf`: the head of Funs lists
the methods the checker rejects), and `scripts/gate.sh --prove-reads M1-S1` (the deep tier) failed 57 such heads without them. It now
passes.

**M5-T2c reviewer step (2026-10-09).** tools/Reemit.java reads `docs/naming.md`'s "Calls and imports": a Funs with a call of an admitted JDK row (a target with no record, `JDK_ROWS`, the 29 rows of ir-spec 7.2) imports `AchatesExec.Jdk.<Class>` for each class its accepted methods call, after `import AchatesExec`, by simple class name (the text fixes neither the place nor which class name orders them: review/M5-T2c's note N1); `jdkModel` gives naming.md's model name. The Funs heads of Calls2, Nops and KtIntrinsicsCheckNotNull move.

**Since M5-T1c's reviewer step (2026-10-09; `docs/reviews/M5-T1c.md`, "Reviewer step").** M5-T1c's emitter writes `Consts.lean` from
the document's `constants` record and reads a static place (docs/naming.md, "Extracted constants (`Consts`, M5-T1a)"). `Reemit.consts`
is this set's reading of that section, written from the text alone and used by Reemit, Reemit2, Reemit3 and Reemit4 (each had the M1
text of an empty module): the M1 text without a record ("retains exactly its existing Consts.lean"); otherwise the import, the
generated-by line, `set_option maxRecDepth 16384`, then each `def` after a blank line, the records in document order (their key order,
V-CST-1), a scalar at its boundary type (`_root_.Bool.true`, `v#w`, `(-v#w)`), each node `def <field>_a<id> : _root_.JArray α :=
⟨[…], by decide⟩` in the recorded order, a child as `_root_.Option.some` of the earlier node, then the field `_root_.Option.some` of the
root; names `«#constants».f_<hex(D)>_<hex(n)>_<hex(desc)>`. The layout (blank lines, the dotted `def` name rather than a `namespace`
block) is where the text is silent; it reads as `Funs` is written and agrees with the product. `Reemit.constRead` is the read (the
conversions of the field-read table for `Z`, `B`, `S`, `C`). `Reemit.m5Record`: a record with a `static` place is outside the M1, M2 and M3
readers, as a body of M3 or M4 is (`m3Body`), and Reemit4 judges it. `Goldens` hands the golden's `constants` to the reader with the
records it writes. No golden holds a constant before M5-T1d's activation, so no check moved: the set passes alone, 29 CPU s. The readers
before the step refuse a document with constants (`ObjectsBlocks`: a NullPointerException on the record's place); review/M5-T1c's check 2
runs Reemit, Reemit2 and Reemit3 block by block on documents with constants.

**What the gate reads, and what `--deep` reads (M5-t0cost-f2, 2026-10-11; `docs/reviews/M5-t0cost-f2.md`).** The judge walks
`tests/fixtures/{java,review}` and judges every active javac fixture with a golden (Relift, Canon against the JVM, Reemit): its cost
grows with every fixture (about 600 at M5's end). Since M5-t0cost-f2 the gate judges a list whose size does not grow with the corpus:
- *The fixtures:* `GATE_FIXTURES` (200, in `run.sh`) of those the walk lists (headers read, no fixture compiled), picked by
  `Goldens.pick` (`-Dpick=200` on the judge's JVM): the 200 whose SHA-256 of `M1-S1:javac:` followed by the path under `tests/fixtures`
  (UTF-8, `/` between names) is the smallest, in unsigned byte order; all of them when there are no more than 200. The judge prints
  `fixtures listed N, picked K by the gate's rule`, and `run.sh` requires K to be the smaller of N and 200. The set's name in the hash
  makes another set that samples the tree by the same rule judge other fixtures.
- *Unchanged:* the plants (DivKept, the L38 rows, UnsupEnum) name their fixtures, so the rule does not touch them, and the object forms
  (`ObjectsBlocks`) read fixed documents. review/M1-S2 and review/M2-S1 run the judge on named fixtures, without `-Dpick`.

`--deep` (`make deep`, no cap) gives no `-Dpick`: the judge judges every fixture, on the JVM's defaults with Canon's 120,000 tuples, as
before. Every check, comparison and verdict runs in both modes, and `reads` is unchanged.

## M6-T3b's reviewer step before round 1 (2026-10-21; `docs/reviews/M6-T3b.md`, "Step before round 1")

`tools/Statics5.java`, the reviewer's reading of L38 that this set, `review/M2-T6a` (`Reads6a`), `review/M4-F2`, `review/M5-T1d` and
`review/M2-T1a` share, is brought to M6-T3a's text, written from it alone: L38.3's one companion production (`new C; dup; aconst_null;
invokespecial C.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; putstatic D.f:LC;`, five consecutive instructions, none but
`new C` a branch target, at most once among all of D's initializers; C an analysed class other than D, final, no interface, directly
under Object, no superinterface, no field, no `<clinit>`, exactly the two constructors of the text's code with no handler, local 0
loaded in any of its three encodings, the references read raw); L38.4's version refusal of either class of N(D); and its loader, which
defines D and C from their bytes before any delegation (D first, C when the JVM asks for it) and sends every other name to the
platform. Before this, `review/M2-T6a` failed on `kotlin/spec/KtStaticCompanion` (the old reading's `CLINIT_SIDE_EFFECT` against the
golden's extraction); `review/M6-T3a`'s companion probes read the same through this reading as through the product.

**M6-T1c reviewer step (2026-10-22, O1).** `tools/Reemit.java` reads M6-T3b's marker helpers (docs/naming.md, "Default-argument markers
(M6)" and "Which methods"; docs/ownership.md 8). A lifted marker method whose rejected entry carries only `UNSUPPORTED_TYPE` with the
marker's descriptor (no `at` and no `line`) is in S\* (`helperEntry`). It is in no `No model` list and has no registry or Bridge entry, and
its function has no marker parameter or variable (`ordinaryParams`, `withoutMarker`). The marker's `Ljava/lang/Object;` no longer makes a
record one of M4's. `-Dalt=markerRejected` (`OLD_MARKERS`) is the reading before M6-T3b, for review/M3-T4a's power checks. No M1 document
has a marker, and this set alone is ok.

**M6-T1c reviewer, round 3 (2026-10-22, O2).** `tools/Reemit.java`'s `typeClasses` applies docs/ownership.md section 3's class-name
guard (M6-F5): a class whose binary name has a dot-separated segment that is not `[A-Za-z_$][A-Za-z0-9_$]*` is open, before the fixed
point, so a field of such a class makes its containing class open too. Without it the reader wrote a structure and a `«#fmt»` for
`spec.Café`, `spec.Hy-phen`, `spec.Module-info` and `spec.Holder` of M6-F5's `UnsupClassNameGrammar` (both compilers), which the
goldens rightly lack: review/M3-T4a `--deep` check 1 was red there on `main` since M6-F5's merge (`248b7a665`). No M1 document has
such a name, and this set alone is ok.

**M6-T4c reviewer step before round 1 (2026-10-22).** M6-T4c's lifter marks closed trees (docs/ir-spec.md 2.6.1, KS1), and the first
golden with a marked record is kotlinc `review/M4/KRejects` (`review.KRSeal`, `sealed`, `permitted: [review.KRSeal$A]`), which
review/M3-T4a check 10 (b) reads through `Reemit.types`. M6-T4b's stop at every marked record is replaced by docs/ownership.md 3.1 on
the records: the marked records are the nodes; a variant (a name of a node's list whose record is of kind `final`) is plain by section
3's final-class rule with its `super` a node, when no node on its chain declares an instance field (`nodeChainHasNoField`); a record
outside every tree that names a node keeps the M4 reading (open). A node is a type only when every variant of its tree is one, and its
form and the order of its variants' structures are docs/naming.md "Closed class trees", which this reader does not write: it stops
loud at a variant that is a type, so a golden that reaches one (the activation's dry run) is read there, never by M4's structures.
`KRSeal` declares `n`, so `KRSeal$A` and `KRSeal` are open and Types, Bridge and the `No model` lines are those of M4's open classes:
the goldens' bytes. Plant: a chain read without the node's field makes `KRSeal$A` a value class, and check 10 (b) stops there (red).
No M1 document has a marked record, and this set alone is ok.

**M6-T4c reviewer step after the triage dry run (2026-10-23).** `tools/Reemit.java` writes the closed class trees instead of stopping
at a variant that is a type: `closedTrees` reads docs/ir-spec.md 2.6.1's rule on the records (and refuses a document whose marked
records are not the nodes of its closed trees), `typeClasses` docs/ownership.md 3.1 (a node typed when its whole tree is, as a value
class when every variant below it is one), and `structureOrder`, `types` and `formats` docs/naming.md "Closed class trees" (the variants
visited from a node in the traversal through `permitted`, the inductive after their structures, an open node visiting them and writing
nothing, no zero object or format for a node). Section 3's scalars are read as Z, B, S, C, I and J (a `float` field was a scalar to the
reader). `TREE_ALT` names seven readings the text rules out, for review/M3-T4a's check 11. No M1 document has a marked record, and this
set alone is ok.

**M6-T4e reviewer step before round 1 (2026-10-23).** `Reemit` is brought to M6-T4e's text (promise v4): a typed node has the format of
docs/naming.md "Node boundaries (promise v4)" in Bridge (`Reemit.nodeFormat`, shared with review/M4-T4a's Reemit4: `Fmt.node` with one
case per variant in the inductive's order, its pack and unpack, the comment and blank line of an object format), and `typeClasses` types
the nodes inside section 3's least fixed point, so a field of a typed node's type is a type ("A node-typed field is judged in the same
least fixed point ..."; a cycle through nodes stays open). Two more readings the text rules out, for review/M3-T4a: `treeNoNodeFormat`
(M6-T4c's "no ... object format") and `treeNodeFieldOpen` (a node-typed field open). Both readers give review/M6-T4c's seven changed
`Bridge.lean` goldens byte for byte (review/M3-T4a, checks 1 and 7).

**M6-T4e reviewer step after the triage dry run (2026-10-23).** On the scratch activation the judge failed seven methods of
`review/M6-T4e/Boundary4eJ.java` (picked by the gate's rule): Relift refuses every `instanceof` (`UNSUPPORTED_INSN:instanceof`, an M1
reason), where the golden has a body with M6's test. `Goldens.closedTreeTest` reads docs/ir-spec.md 3.2.4 and 7.3: an `instanceof P` of an
accessible class (public or in the method's package) of a closed tree of 2.6.1, read on the fixture's class files
(`Goldens.closedTreeClasses`: the candidates, the tree from a root over `Object`, (c) to (e), "can be written" by 2.2 and rule 4), is M6's
test, so the method is a later lifter's (`laterReason`) and the golden's `UNSUPPORTED_INSN:instanceof` there is step 3's type row (`m3Row`);
any other `instanceof` stays step 1's row, an M1 reason the golden must hold. `run.sh`'s plant: a copy of review/M6-T4c/SlotJoin.java with
its node `N` not sealed, beside its committed golden, fails each of its four methods ("the golden has a body, the spec refuses it for" the
`instanceof`), and the reading that takes every `instanceof` as M6's (`-Dgoldens.alt=anyInstanceof`) does not see it. The set is ok on
the branch and on the activation (200 fixtures judged, 0 failures).

**M6-F1b reviewer step on review/M3-T4a (2026-10-23).** `Reemit.JDK_M6` holds the fourteen rows of docs/naming.md "Unsigned
boundaries and external rows (M6)" (Integer's and Long's unsigned rows, K's four `constructor-impl` identities, `Intrinsics.compare(II)I`
and UnsignedKt's two comparisons), each with its model as that table writes it (`Jdk.Integer.compareUnsigned`, `Jdk.Kotlin.uintConstructor`,
`Jdk.Kotlin.compare_i`, ...): the table is copied row by row, since no rule gives K's names. `JDK_ROWS` is the M5 table's 29 (still checked
as 29) plus these 14, with the module of each (`Integer`, `Long`, `Kotlin`), so every reader that compiles this file (review/M3-T4a's
Reemit3, review/M4-T4a's Reemit4, review/M2-T6a's Reemit2) writes the calls and the imports. K's import is ordered by its `<Class>`,
`Kotlin` (Integer, Kotlin, Long), as the product writes it. `TREE_ALT` gains `treeInductiveBefore` (an inductive before the first structure
of its variants wherever the search wrote them) for review/M3-T4a's check 11. This set alone is ok.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/Reemit.java` writes Main from the text (`MAIN_IMPORTS`, `MAIN_DEF`: `import Ir`; `["--sem", "print"]` writes `Sem.Ir.canonical Ir.doc`; `"--sem" :: "run" :: rest` serves `Sem.entry Ir.doc id writes` for each of `Ir.entries` through `Bridge.serve`; any other arguments the registry), and review/M2-T6a's Reemit2, review/M3-T4a's Reemit3 and review/M4-T4a's Reemit4 take it. It writes no `Ir` and no `Tv`: M12-T4's review reads them. Run alone on the branch: exit 0.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` failed on `main` on `JdkArraycopyObjectOperand#fromMerge` and `#intoMerge` (C1-S4, `96e7b60f2`): the golden's `UNSUPPORTED_INSN:iconst_0` at the join is step 3's stack-entry type row (docs/ir-spec.md section 7, "The type rows (step 3)": a `[I` and a `[J` met as an `Object` under the stack), and `Goldens.withoutM3Rows` read a row at an instruction M1 translates as a step 1 row. `Goldens.stackEntryRow` judges the shape and does not take it on its mnemonic: the instruction at the offset is the one named and one of `Relift.TRANSLATED`, the class file has a frame at it, and the frame's stack holds a reference that is no array and no analysed class. A row that fails any of the three is read as before. The gate part and `--deep` run a control (the committed golden: both methods judged) and a plant (the same row at the other `iconst_0` of each method, offsets 11 and 1, where no frame stands: each a FAIL of the M2 reading).
