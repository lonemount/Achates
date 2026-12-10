# review/M5-T1-f1: M5-T1-f1 (L12's linking): step 0 rounds 2 and 3 (the redesign G0 to G7, G6 as the person's code changed it), step 1a4, step 2 (rounds 1 and 2)

The reviewer's probes of the architect's design for L12's linking, before any code. Round 1 (`7b51174c`) attacked M5-S2's G1 to G6
and found F1 to F4; this set models the redesign (`plan/M5-tasks.md`, "M5-T1-f1", G0 to G7; decision "M5-T1-f1, the redesign").
The record is `docs/reviews/M5-T1-f1.md`, "Step 0".

**The property.** What a link decides (L12's Link(C), the checks of L31 and L32) is a function of the name of its target, of the bytes
of the run's class path as the reader read them, and of the pinned JDK. It is never a function of the lifter's depth, of what its JIT
has compiled, of the run's other checks or their order, of the host's memory or speed, or of the options of the tool's JVM. And no
link verifies a class of major version 50, whose verification JVMS 4.10 leaves to the JVM.

**How.** `tools/Probe1f1.java` generates its class files with ASM and reads each check three ways:
- *design*: G0 to G7 as written (`Linker`, `Loader`, `Paths`, `G0`). Link(T) in a fresh loader per link, its parent the platform
  loader, memoized by T (G1). The loader answers a name from the name, the class path and the image, with `World.jdkClass`'s reading
  of "the image has n" (a `jrt` resource of the system class loader), supertypes first from a post-order work list; a cycle is a
  `ClassCircularityError`; a `java/` name of the class path is not found (G2). Each link runs at the base of a fresh thread of 8 MiB
  (G3). W, the sum of P over the classes the loader defines, is at most W_L = 65,536, with P read as the note's numbers read it (an
  interface's class-file superclass, `Object`, counts) (G4). The outcome is read by kind (G5), with the cause of MethodHandles'
  `ReflectiveOperationException` unwrapped; the kinds probe prints the kind at the top of the thread beside it (F5). No link over a
  class of major 50 (G6), decided before G0 is read (L12's words since step 1; R3-N2). G0 is L12's two measurements, read with a
  canary of this file's own since step 1a4 (`G0.canary`: by the form, a class that does not verify ends with a
  `ReflectiveOperationException` over a `VerifyError`, a sound one links, no initializer runs), and L38.4's closed list over
  `RuntimeMXBean.getInputArguments()`. L12
  links the class, and fails when the image has C's name. G7's loop is modelled by `loopResolve`.
- *main*: the product's `achates.lift.JvmVerifier` (since step 1a4 as `Refusal` runs it: `verifierChoice`, step 1's class row,
  before `require` for L12; Link(T)'s outcome before `loadable` for L31 and L32), `World.resolveField` and `Lifter.liftBlocks`,
  from the CLI's install, by reflection.
- *JVM*: a plain loader that defines a class when the JVM asks for it, on a thread of 64 MiB; and, for G2's names, a child JVM whose
  application loader holds the class path (`Probe1f1.Run`, `java -cp <dir>`): what the pinned JVM says of the class.

`run.sh [--deep] [--update] [<repo root>]`: 27 JVMs, one at a time (the gate part, with round 3's child JVM; the chains under `-Xint`
and `-Xbatch`; G5 under `-Xint`; G0 under 20 forms of the tool JVM's options and the harness channels, `tools/Agent1f1.java` the
agent; since step 2, `tools/Form1f1.java`; since step 2's round 2, `tools/Form2f1.java`). The output is compared with
`expected/probes.txt` (357 lines), and then each line below is checked (169 checks; `tools/programs.py` reads the programs' records);
step 2's output with `expected/form.txt` (56 lines since round 2) and 23 checks more; round 2's with `expected/form2.txt` (284 lines) and
53 checks more (245 in all). About 45 to 50 CPU s; `--deep` adds about 85 (the vtable shape, the native margins in child
JVMs, main's crash, World under -Xint; round 2's two option JVMs and three plants, about 8). No file carries the fixture marker: nothing
here is a program with a verdict of the product. The builder-trusted step of M5-T1-f1 turns the probes into module tests.

## Step 2, round 1 (2026-10-11): the diff, finding F1 (`tools/Form1f1.java`, `expected/form.txt`)

The reviewer step on the diff (`plan/M5-tasks.md`, M5-T1-f1, step 2; the record is `docs/reviews/M5-T1-f1.md`, "Reviewer step 2,
round 1"). `tools/Form1f1.java` runs in one JVM (about 1 CPU s) after the G0 JVMs. Its output is a file of its own: every line but
main's (the lines that begin `  main` and the last) equals `expected/form.txt` (45 lines), and then one check per shape.

**F1.** Link(T)'s second call, `privateLookupIn(c, lookup()).findVirtual(c, "getClass", methodType(Class.class))`, resolves the member by
name and descriptor in T and its superclasses before `Object` (JVMS 5.4.3.3; 5.4.3.4 for an interface). HotSpot loads a class whose
own `getClass()Ljava/lang/Class;` is static (its final-override check skips static and private methods), and one whose superclass
declares it private or static. Then the call ends, after HotSpot has linked T, with an `IllegalAccessException` over an
`IncompatibleClassChangeError` (a static declaration) or an `IllegalAccessError` (a private one, or one the lookup class may not access),
and G5 reads that as the JVM's "no". Eleven shapes, each a sound class at 61 unless it says otherwise:

| shape | what T's hierarchy declares | JVM | the form | main | the text |
|---|---|---|---|---|---|
| `Own` | T: `public static getClass()` | links, runs | IAE over ICCE | L31 `UNSUPPORTED_INSN:new`, L32 `:getfield`/`:putfield`, L12 the tool's | lifted |
| `OwnPriv` | T: `private static getClass()` | links, runs | IAE over ICCE | the same | lifted |
| `SubPs` | superclass: `private static getClass()` | links, runs | IAE over IAError | the same | lifted |
| `SubPi` | superclass: `private getClass()` | links, runs | IAE over IAError | the same | lifted |
| `SubProt` | superclass: `protected static getClass()` | links, runs | IAE over ICCE | the same | lifted |
| `q.SubPkg` | superclass in another package: package-access `static getClass()` | links, runs | IAE over IAError | the same | lifted |
| `Ifc` | T, an interface: `public static getClass()` | links, runs | IAE over ICCE | L12 the tool's | lifted |
| `Plain` | nothing (control) | links, runs | returns | lifted | lifted |
| `OwnPi` | T: `private getClass()` (control) | links, runs | returns | lifted | lifted |
| `OwnBad` | T: `public static getClass()` and a method that does not verify (control) | `VerifyError` | IAE over `VerifyError` | `UNSUPPORTED_INSN`, L12 the tool's | the same |
| `OwnPiBad` | T: `private getClass()` and a method that does not verify (control) | `VerifyError` | IAE over `VerifyError` | the same | the same |

The JVM column is a plain loader per check (parent the platform loader): T initialized, its `s()` run, and a reader's `new T`,
`getfield T.x` and `putfield T.x` run on an instance. Main is the product's `Lifter.liftBlocks` from the CLI's install on each entry
alone (M4's dialect, no closure). On the branch 7 of the 11 shapes fail (the first seven); the controls pass. The last two show that F1
runs one way: HotSpot links, and so verifies, T before it resolves the member, so no shape makes Link(T) linked where the JVM does not
link T. A repair keeps them. The pinned javac rejects every one of these declarations (JLS 8.4.8: "cannot override getClass() in
Object"), so only an assembler or a bytecode tool writes them; none is on record.

## Step 2, round 2 (2026-10-11): the repaired form (`tools/Form2f1.java`, `expected/form2.txt`; `tools/Plant2f1.java`, `--deep`)

The record is `docs/reviews/M5-T1-f1.md`, "Reviewer step 2, round 2". Step 2a's repair (decision "M5-T1-f1, G5's form by class")
makes Link(T)'s second call `findStatic(c, "achates;link", methodType(void.class))`: JVMS 4.2.2 forbids `;` in every member name, so
no class the link can meet declares it, HotSpot links T and its supertypes before it looks the name up, and the lookup then finds
nothing. *Linked* is a `NoSuchMethodException` over a `NoSuchMethodError`; *not linked* is the load's answer or an
`IllegalAccessException` over a `LinkageError`; every other end is the tool's. G0's fourth check measures that the JVM refuses to
define a class that declares the name.

- **F1's shapes** (`tools/Form1f1.java`). Each block keeps round 1's form (`JVM, round 1's form`) and adds the new one (`JVM, the form
  since step 2a`): linked on the nine sound shapes, not linked over the `VerifyError` on `OwnBad` and `OwnPiBad`. `expected/form.txt`
  is now 56 lines; 11 checks read the new line. The `main` lines (the product) are lifted on the seven shapes and keep the controls'
  records.
- **`tools/Form2f1.java`**, one JVM, every line pinned (`expected/form2.txt`). 48 targets, each read by the JVM
  (`Class.forName(T, true, <a fresh loader>)`), by main (`JvmVerifier.link(T)` over a ClassPath of the set, as the lifter's run reads
  it) and by the text; one check per target, and no initializer may run in main's link:
  - the name: `achates;link` declared at majors 45.3 to 65 (`Name45` … `Name65`), as an instance, private, native method and as a
    field, in an interface, as a superinterface's default method, in a superclass, and with `;` as the overlong `c0 bb` at 47 (the
    reader's CF1 stops the run: the tool's). Each is a `ClassFormatError` at the load, for the JVM and for main: not linked;
  - names a class file can declare (`LegalInst`, `LegalStatic`: `achatesLink()V`), and class-path classes named as the tool's own
    (`achates.lift.JvmVerifier`, G0's canary `achates.lift.canary.ForbiddenName`): linked;
  - supertypes that fail to load or link: a superinterface (no default method) or a super-interface of an interface that does not
    verify, a superclass whose verification needs a missing class, a superclass of the image that is sealed, final or in a package
    java.base does not export, a sealed interface of the image, a missing superclass: not linked, with the JVM's own error;
  - initializers: `Clinit`, `SubClinit`, `IfcClinit` linked and none run; `ClinitBad` not linked over its `VerifyError`;
  - classes of the image through `publicLookup()`: `Object`, `Runnable`, `MethodHandle` and `VarHandle` (signature-polymorphic
    methods), `Record`, `AbstractMap$SimpleEntry`, `ArrayList`, `IllegalStateException` linked; `sun.security.util.Debug`,
    `jdk.internal.misc.Unsafe` and `HashMap$Node` the tool's (the lookup's own access check, G5); `jdk.incubator.vector.Vector`, of
    a module outside the boot layer, not linked (G2); a class-path `module-info` not linked;
  - a class the JVM generates at run time: `AsgSpecies`'s verification needs `BoundMethodHandle$Species_LLLLLLLLLL`, which has no
    `jrt` resource. Main says not linked before and after this JVM generates the species; the JVM's own answer moves (it links
    `AsgSpecies` once the species exists). G2 answers by name, so the link is a function of the name (note R2-N1 of the record);
  - G0 on this JVM (`problem()`, `measureLinkName()` both null) and the premise at every version a link can define: 36
    declarations (method, instance method, field at 45.3 to 65, 50 included), each a `ClassFormatError` naming `achates;link`, in a
    fresh loader whose parent is the platform loader.
- **`--deep`**: both probes under the options of L38.4's list (one JVM `-Xint` with `-ea`, the trace form and `-D` names of the list;
  one C1-only with `-da`) give the plain JVM's lines byte for byte; and three plants of the installed `JvmVerifier.class`
  (`tools/Plant2f1.java`, ASM, no source read): `legal-name` (the form looks up `achatesLink`: G0's fourth check fails, every link
  the tool's), `legal-name-unchecked` (the same with the fourth check silenced: exactly `LegalInst` and `LegalStatic` move, F1's
  family with a legal name) and `one-reading` (the answers read by kind without the `NoSuchMethodException` pair: G0's sound canary
  is not linked). Each is caught.

**The crash form (2026-10-12, the reviewer step on the change that gives the four failure types `internal()`).** Its decision (item
2) gives the CF checks a private type of their own (`ClassFiles.Malformed`, a subclass of `IllegalArgumentException`), so
`r2.Overlong47`'s main line reads `TOOL (LiftFailure over Malformed)` where it read `... over IllegalArgumentException`: one line of
`expected/form2.txt` moved, by that name alone. The names are this probe's reading of the cause chain of `JvmVerifier.link`'s
private result (`Form1f1.chain`, simple names), not a text's: CF1 and CF3 make the overlong name the reader's stop, the tool's under
L12, and Link(T)'s outcome (`TOOL`) and the JVM's answer (`ClassFormatError`) are unchanged. No CLI line reads that class: the
failure's message is built from the check's message, and the CLI names a root class only for an unwrapped `RuntimeException`
(`PipelineFailures.internal`). The probe meets CF1 inside Link(T) only because it builds the verifier over `ClassPath.ofClasses`
without CF3's index; a lifter run stops at the index first.

## Step 1a4 (2026-10-11): the main lines read the product of step 1, and the harness channels

Step 1 implemented G0 to G7 in `frontend/lift`, so the lines that showed main's exposure as a contrast now read the text's answer.
Each expectation below was derived from the text (L12's Link(T) and G0 paragraphs, L31, L32, L38.4) before the product's output
was read, and every main line now agrees with the design's: L12 links the class (`Desc`, whatever its descriptors name); a name
the image has fails L12 by name; step 1's class row and L31's and L32's rows give `VERIFIER_CHOICE` (main read as `Refusal` runs
it); round 3's programs give every one of 30 methods the design's record (`tools/programs.py`; on the step-0 pin 19 differ); World
resolves the 6,000-class walk on 1 MiB, and L32 refuses the `getfield` past W_L; `Q` links alone; under `-Xint` main does not
link the chains past W_L; under `-Xbatch` and under every one of G0's forms outside the list, every link of main and the product
lifter are the tool's. The design's G0 no longer reads `Self` on main (step 1 merged the list into it): its canary is its own.

New (decision "M5-T1-f1, the tool JVM's arguments", items 1 and 2; L38.4's words): an `ACHATES_` variable, a program argument
shaped like three JVM options (`-Dachates.deep.record=...`, `-javaagent:...`, `--add-modules=ALL-DEFAULT`) and `JAVA_TOOL_OPTIONS`
holding an option of the list are read as the plain JVM; `-Dachates.deep.record`, `-Dfuzz` and the source-file launcher (its
`--add-modules=ALL-DEFAULT`) fail the list. In each of the 20 G0 JVMs a class at 50 is `VERIFIER_CHOICE` in main and the JVM's
choice in the design, never the tool's (R3-N2: decided before G0's measurement).

## Round 3: G6 as the person's code changed it (decision "M5-T1-f1, the person's code for version 50", plan change 4)

The model's G6 now gives Link(T) a fourth outcome, *the JVM's choice*, decided first from the class files (before G2 defines
anything); L12 reads it as step 1's class row (`VERIFIER_CHOICE`, no `at`), L31 and L32 as `VERIFIER_CHOICE` at the instruction. The
pin's 14 G6 lines of version 50 moved so (round 2: "not linked"), and nothing else in it moved; 49 lines were added:

| What | How | The lines |
|---|---|---|
| V(T) against the JVM | A child JVM with `-Xlog:class+init=info` links each shape's T by `linkClass`'s form in a plain loader of its own; HotSpot's "Start class verification for" and "Fail over" lines name each class it verifies. 22 shapes, each in a package of its own. | `V(T) for <shape>`: V(T) as G6 words it, the design's outcome, HotSpot's outcome, the classes it verified and failed over, and whether they are V(T). Equal on the 19 of 22 shapes whose link reaches verification: T at 50.0, 50.1, 50.65535 (fail-over each), 49, 51, 50.0 that type checking accepts; a superclass, a superclass's superclass, a superinterface, an interface's superinterface, a superclass's superinterface, a diamond, at 50; a class at 50 that the verifier loads for an assignability check or a handler's catch type, or that T only names (field, descriptor, `new`, `invokestatic`, `getfield`, `checkcast`); a class-path copy at 50 of a name the image has; and `OrdWide`, `OrdBad`, `OrdBad50` below. The other three (`Java50`, `OrdMissing`, `OrdCycle`) end at a definition, before HotSpot verifies anything. |
| The order | Five shapes with a class at 50 in V(T) and another answer of the same link. | `OrdMissing` (HotSpot: `NoClassDefFoundError`, nothing verified), `OrdCycle` (`ClassCircularityError`), `OrdWide` (W past W_L; HotSpot links 362 classes), `OrdBad` (T at 65 fails verification after I at 50 failed over), `OrdBad50` (neither verifier accepts T): the JVM's choice in each, as "Decided first" says. |
| The rows | 14 programs: an entry `Use<k>#m()I` whose activation makes the program's JVM link a class (a `new`, a `getfield`, a static call, a subclass's static call, an inherited static call, a constant's `getstatic`, a virtual call CHA resolves, a cycle of calls, an initializer, a run with an unrelated entry, a `new` of an abstract class, an interface's superinterface) and two near-misses (51, 49). Columns: the design (a model of section 7: step 1's class row, L31, L32, D4, then 7.1 over the run), main (`liftBlocks` with the closure), the pinned JVM, and a JVM that does not fail over at 50.0 (each class at 50 read at 51.0). | `Program <name>`; the summary: 9 programs run differently under the two choices; the design refuses the entry of 8 and lifts 1, whose difference is in a class initializer the activation runs (`clinit_ok`, note R3-N1). Main lifts 6 of the 8 (it refuses the inherited call by L19 and the constant with `CLINIT_SIDE_EFFECT`) and the ninth. |

## Round 2's findings (each a line of the output)

| | What | The lines |
|---|---|---|
| F5 | G5 names the kinds at the top of the link's thread, but Link's form (`findVirtual`, as `linkClass` on main) ends the thread with a `ReflectiveOperationException` whose cause is the JVM's `LinkageError`. As written, every class that fails verification is the tool's, not "not linked". | `BadV`, `BadIfc`, `ImplBad`: at the top of the thread `IllegalAccessException, over VerifyError`; `AsgBig`: over `NoClassDefFoundError`; define-time failures (`NoSuper`, `CycA`, `Trunc`, `V99`, `ExtIfc`, `ExtJdk`) come bare. "G5 read at the top of the thread, as written: the tool's" against "the cause read: not linked (VerifyError)". |

## The notes (lines of the output, and the record)

- **N1.** A class-path class in a package that a module of the boot layer owns (`javax/xml/parsers/Mine`) links in the design and in
  `main`, and the program's JVM cannot load it (`NoClassDefFoundError`: standing condition 1's resolution bullet, as L38.4 already
  says for D4). G2's sentence "the program's application loader works in that order too" is exact for names, not for packages.
- **N2.** `-XX:Flags=<file>` puts the file's lines into the input arguments as written (`+UseSerialGC`), beside the option itself.
- **N3.** The vtable's work: a chain of 360 classes with m distinct methods each costs about 1.2 s at m = 50, 6 s at 100 and 30 s at
  200 (`--deep`), and 5 s at 180 classes, 0.6 s at 90 (m = 200): about n³·m². Polynomial, as G4 says, but far above the note's
  "95 s at the format's largest class", which is the ladder's extrapolation.

## What held (also lines of the output)

- **G1.** `Two`, `Share` and `Tall` (each target at W ≤ 65,340) have one verdict per method over `{a}`, `{b}`, `{a, b}` and `{b, a}`,
  with the memo and without it; M5-S2's loader per lifted class with W, the contrast, refuses `Two#b()V` in `{a, b}` and stops the
  tool on `Tall#b()V` alone. One Link(`Desc`) for four methods whose descriptors name `X`, `Missing`, `SubFinal` and `BadV`; on `main`
  before step 1 two of them were failures of the tool (since step 1 all four link), and `Desc.m2(null)` runs.
- **G2.** A class-path name that the image has, in a platform module or in a module of the application loader, is the image's as a
  target (the loader defines nothing) and a failure of the tool as C; a name of a module outside the boot layer is the class
  path's, as in the program's JVM; a `java/` name is not found. Cycles of two, one, two interfaces and 1,000 classes, and one that
  only the verifier reaches, fail before any class of the cycle is defined.
- **G4.** At the bound and one step past it: chains of 360 and 361 classes (W 65,340 and 65,702), the edge (W 65,536 links,
  65,540 does not), interface chains of 254 and 255, the ladder at n = 11 and 12, every interface extending all earlier ones at
  n = 14 and 15, each in milliseconds; the ladder with 1,000 abstract methods in 1.3 s. The failing definition is the last one.
- **G5.** Every overflow landed inside a check (four variants, `-Xint`) has a `StackOverflowError` in its chain.
- **G6.** As in round 1, with "not linked" in place of "not made" (round 2); round 3: the JVM's choice (above).
- **G7.** `World.resolveField` on `main`, the loop and the JVM's `getstatic` agree on five shapes of JVMS 5.4.3.2's order (a
  superinterface before the superclass; the first superinterface's own superinterfaces before the next; the superclass's
  superinterfaces before its superclass; a static field of a superinterface shadowing an instance field, which the product refuses)
  and on 1,440 resolutions over 60 random hierarchies. The loop resolves the 6,000-class chain on 64 KiB; `World` overflowed on 1 MiB
  before step 1 and resolves it since.
- **The chains under both JIT modes.** `Super300` and `Iface200` link, the 1,000-, 1,560- and 1,420-class chains are past W_L, with
  the caller 0 and 1,000 frames deep, first and after a warm-up, the same lines under `-Xint` and `-Xbatch`.
- **G0.** Each of 14 forms appears in the input arguments outside L38.4's list, and the design makes every link the tool's. With G1
  to G7 alone: an agent (through `JAVA_TOOL_OPTIONS` or an `@argfile`) and `--add-exports` move a link, which G0 closes; the
  boot-class-path forms and `--patch-module` are closed by G2 alone, since the loader never asks the parent for a name the image
  lacks; `-Xverify:none` fails the canary too. Before step 1 `main` linked `Impl` and lifted `Use#u()I` under every road of F3; since
  step 1 every form makes main's links the tool's.
- **--deep.** The deepest chain W_L allows (360 classes) dies with the JVM on 128 KiB and links on 192 KiB; the interface chain of 254
  links on 96 KiB (N2 of round 1, G3's margin). `main`'s run-wide loader still dies at 4,000 unlinked supertypes.

**Since C1-S2-f3 (2026-10-12).** Three `--deep` checks were stale; the gate part was not.
- N2 and F2 still pinned `main` before step 1: its run-wide loader linked 1,500 unlinked supertypes at once and died with the JVM at
  4,000, and World's recursive field walk overflowed 1 MiB compiled but not interpreted. Step 1 (`b9097b93`, approved at step 2b and
  merged) is L12's Link(T): a fresh loader per link whose work W may not exceed 65,536, a load failure past it, and field resolution
  "an explicit work-list search". The checks now expect that. `Ytop` over a chain of n classes has W = n(n-1)/2 + 3n + 2, so L31's
  check links at 359 classes (W 65,340) and is a load failure at 360 (W 65,702), 1,500 and 4,000, with the JVM alive. The `--crash`
  runs gain 359 and 360 so that the check shows the bound decides. F2: World's walk over 4,000 superclasses on 1 MiB resolves in both
  modes.
- The plant `legal-name-unchecked` emptied `measureLinkName()`. Since M5-F3b-f3 (`5bd6a34b`, merged), G0 calls
  `measureLinkNameProblem()` and the former only wraps it, so the fourth check still ran and every link was the tool's. The plant now
  empties `measureLinkNameProblem()`: the same bug (the fourth check gives no problem). It is still caught on exactly `LegalInst` and
  `LegalStatic`.
