# C1-S4-f1 — check (5) at a JDK call: the design, as round 3 states it

Architect, 2026-10-20, on branch `C1-S4-f1` at `cbdbdec7` (lane L1). Decision "C1-S4-f1-r2". It answers the step 0's round 2
(`docs/reviews/C1-S4-f1.md`, "Step 0, round 2": rejected, F1 and F2; observations R2-O1 to R2-O4). It is the text that the
reviewer's step 0, round 3 attacks, the last round before the person (rule 1 (e); PLAN §11.8; R10 (c)). Nothing is built here.

**What this note is.** No earlier text states the design whole: the form is in `plan/C1-tasks.md` (C1-S4-f1, "The form"), O3 in
decision "C1-S5, step 0's round 1", item 3, and round 2's item 1 in decision "C1-S4-f1, a call site whose owner names no class".
This note states it whole. Section 2 is the one statement of the owner test; every other place names it.

**What it replaces, and what stands.**
- *Replaced:* the form's owner clause ("whose named owner class the JVM reports defined by the boot or the platform loader");
  O3's third bullet (an owner the hierarchy loader cannot resolve refuses the weave) and fourth bullet (owners resolved through
  the hierarchy loader without initializing them), as decision "C1-S5, step 0's round 1", item 3, lists them; round 2's item 1
  (rejected), and that decision's items 2 and 5 where they state it.
- *Stands:* the token, the snapshot of the reference arguments with the receiver, the comparison at return or throw, the forest
  condition at the activation's entry, the credit at the activation (section 8); O3's throw paths and array owners (section 7);
  O1's and O2's constructs for the test writer (section 11); O4 and acceptance (a) to (d) (section 10).

## 1. The form

Check (5) is opened, as at a fixture call, at every `invokestatic`, `invokevirtual` and `invokeinterface` of a woven method
whose named owner is an *image owner* (section 2). It uses the same token as a fixture call (`Probe.open(-1, null, arguments)`),
the same snapshot of the reference arguments with the receiver, the same comparison at return or throw (`HeapMonitor`'s
`CallOverlap`: arrays and checker-owned objects only), and the same forest condition at the activation's entry. Its findings are
credited to the judged activations active at the call. The differential never opens check (5). No reason code, evidence kind or
row of `docs/fixture-format.md` 6.1 changes, and no promise text: `docs/promise/soundness.md`'s row for the monitor says that a
REJECT's evidence shows that its witness really shares, which a finding of check (5) still is (section 4, P2).

## 2. The image owner (the owner test)

Let N be the owner that the instruction names, and L the element type of N when N is an array descriptor, else N.
N is an **image owner** exactly when:
- (a) L is a primitive type; or
- (b) L is a class whose package is a package of a module M of the boot layer's configuration, where M is defined to the boot
  or the platform loader, M's descriptor neither declares M an open module nor opens that package to every module (an `opens`
  with no `to`), and M's content holds L's class file.

A class in no package is never one. The weave decides it from the boot layer and the image alone. It loads, links or
initializes no class to decide it, and asks no class loader. Reading M's content is the one step that can fail; a failure
refuses the weave of the class with its reason (`cannot read the image for call owner: N`), as the frame computation's refusal
does. There is no other outcome.

*The API* (JDK 21): `ModuleLayer.boot().configuration().modules()`; M's loader is
`ModuleLayer.boot().findModule(M).get().getClassLoader()` (null for the boot loader); M's descriptor is
`ResolvedModule.reference().descriptor()` (`packages()`, `isOpen()`, `opens()` and `Opens.isQualified()`); M's content is read
by `ResolvedModule.reference().open()`, whose `ModuleReader.find(L + ".class")` is present or not. The package map may be built
once for the process, and an answer kept for the process or for the class, since it is a function of the name in a process.
The frame computation keeps the hierarchy loader (`getCommonSuperClass`), unchanged.

## 3. Why it holds by construction

**P1. Nothing a run can change decides it.** The boot layer is made by the JVM when it starts and never changes
(`ModuleLayer.boot()`); a `ModuleDescriptor` is immutable; M's content is the run-time image's, which is pinned and hashed, and
that hash is the witness key's `jdk` (`Fingerprints.evidenceJdkIdentity`, the image checked by its bytes, M6-P1-f1). So the
sites that the weave opens in a class are a function of the class's bytes, the image and the boot layer. No witness, no earlier
run and no tool code that ran before in the process can move them. Round 1's form and round 2's item 1 asked the loaders what
they hold now (`Class.forName` through the hierarchy loader), and the boot and the platform loaders are the CLI process's,
shared by every witness of a command (`EvidenceJudge.java`:389–415): that is F1's class.

**P1′. At an opened site, the class the JVM resolves is the image's own.** The two loaders that resolve a fixture's names, the
run's loader and the hierarchy loader, ask the platform loader first (`MonitorRun.java`:56–57, 101–111). The one exception is
`achates.evidence.Probe`, whose package is no package of a boot-layer module, so it is never an image owner. For a package of M,
the platform loader has the class defined by M's loader from M's content. The only way that L's name holds other bytes in M's
loader is a definition made before the JVM first loads L. By the JDK's API, code in an unnamed module defines a named class of
its own bytes into a package of a boot-layer module only through a `MethodHandles.Lookup` with package access on a class of that
package (`Lookup.defineClass`), which `privateLookupIn` gives only when the package is open to the caller. Under the pinned launch
the packages open to every module are two, `sun.misc` and `sun.reflect` of `jdk.unsupported` (measured, section 15), and (b)
leaves them out. Of the classes that the JDK defines at run time, a dynamic proxy takes a name `$Proxy<n>`, and the image holds
no class of that name (measured); the others are for the step 0 to attack (section 14, question 1). So no run can put its own
bytes under an image owner's name, and no run can make a name an image owner, since the answer is the image's.

## 4. The property, for the step 0's round 3

- **P1** and **P1′** (section 3).
- **P2** (round 1's, unchanged): a token reports a finding only for an object reachable from two or more of the call's reference
  arguments whose own cells changed during the call.
- **P3:** every site whose owner is an image class of a boot-layer module that the boot or the platform loader defines is
  opened, but for the image classes of the two open packages (section 6). `System.arraycopy` and every admitted row of
  `JdkModels` (`java.lang` and `java.util` owners) are in it.

What a reading may still depend on is the witness's own run, as on `main` (section 5, last item).

## 5. The frame: what the rule rests on, and what it does not claim

- **The pinned launch.** The installed launcher passes no JVM option (`DEFAULT_JVM_OPTS=""`). Module options that a launch may
  add (`--add-modules`, `--limit-modules`, `--patch-module`, `--upgrade-module-path`, `--add-opens`, `-Xbootclasspath/a`), an
  agent, or native code change the boot layer, M's content or who can define into M; they change, on `main`, which class any JDK
  name of a witness resolves to. The rule claims nothing for them.
- **The one JVM per command.** Every witness of a command runs in the CLI's process (`EvidenceJudge.java`:389–415), as on `main`.
- **JDK-wide state across witness runs (`main`'s, M6-G1-f2).** The isolation of `docs/fixture-format.md` 6.3 is the run's loader
  and the fixture's statics. The boot and the platform loaders' classes and the JDK's static state are the process's. Measured on
  `main`'s weave (`main-history.txt`): (1) L0's witness ends in `NoClassDefFoundError` when it runs first in a JVM, and in
  `ClassCastException` after L1's witness made `jdk.proxy1.$Proxy0`; (2) a witness whose fixture call writes a shared row only
  when a system property is set reads `rules []` first and `rules [5]` after another witness set the property: F1's silent shape,
  on `main`, at a fixture call. The witness key has no input for it. A JDK call that round 3 opens shows that state as a fixture
  call does on `main`. P1 and P1′ add no dependence of their own.

## 6. What it gives up (measured)

- *Classes that a run defines through the boot or the platform loader:* proxies (`jdk.proxy<n>`), classes defined in `sun.misc`
  or `sun.reflect`, and classes the JDK generates at run time that the image does not hold. None is an image owner. Round 1's
  form and item 1 opened such a site only in a process where the class already existed: F1's dependence. Of these, nothing that
  was the same in every run is given up.
- *The image classes of `sun.misc` and `sun.reflect`* (`sun/misc/Unsafe`, `sun/misc/Signal`): item 1 opened them; (b) does not.
- *On record:* none. The sweep reads every site that the weave looks up on the inputs on record (1,910 results, 3,189 classes,
  5,958 sites): 2,124 sites open under item 1 and under the rule, 27 under neither (the five assembler fixtures with absent
  owners), 3,807 application owners, 0 differences. The rule decides the 501 distinct owners in about 2 ms.

## 7. Throws, resolution failures and the wrapper (O3, R2-O4)

- A JDK call that throws into a handler of the method, and one whose throw leaves the method: both close the token by
  `Session.unwind` (O3).
- A call that fails at resolution or linkage before any method is entered (`NoClassDefFoundError`, `IllegalAccessError`,
  `IncompatibleClassChangeError`, such as an `itf` call of an image class, R2-O4): the token opened before the instruction is
  closed by `unwind` with no cell changed, so no finding, and `complete()` holds.
- Array owners: `[I` (`int[].clone()`) and `[[J` are image owners by (a), `[Ljava/lang/String;` by (b): opened, with their
  arguments. `[Lmissing/Owner;` is not.
- The wrapper passes the instruction through unchanged: opcode, owner, name, descriptor and `isInterface` (R2-O4).
- No owner test runs in `<clinit>`, native or abstract methods, which the weave leaves as today.

## 8. The credit at the activation, and M6-G6 (F2)

- The credit stays at the activation, for fixture calls and JDK calls alike, as 6.2 has it (O1).
- **M6-G6 leaves this task.** The sharper form needs a site, and the checker's reasons name a line at most, never an
  instruction: "The checker never sets `at`, since the IR holds no bytecode offsets" (`docs/ownership.md`, "Reports"). The
  reviewer's (a) to (c) measure it: two JDK calls on the reason's line (`SameLine.two`), a second method on that line
  (`SameLine.b` and `c`), and a reason with no line (an assembler listing). A form keyed by the line decides by the source's
  layout, which is not a property of the program, and it makes the checker's manifest an input of the witness run (d). It is not
  taken.
- **M6-G6 becomes a stub:** a site-precise check (5) needs the checker to set a reason's `at`, so the IR's statements must carry
  their instruction's offset: a trusted change of the IR, the lifter and the checker, every `ALIAS_ARGS` manifest golden moving
  (85 reasons), with its own design and step 0. No M6 task carries offsets. Owner: the architect, at M6-S2's hand-off, which
  places it.
- Meanwhile O1's constructs bind the test writer and the step 4 reviewer (section 11).

## 9. The texts (the builder's, with the code)

`docs/fixture-format.md` 6.2, the `monitor` paragraph, says the same as section 2:
- "whose named owner the JVM reports defined by the boot or platform loader" becomes "whose named owner is a class of the JDK's
  image (below)";
- "Owners are resolved through the weave's hierarchy loader without initializing them; an unresolved owner refuses the weave."
  becomes: "A named owner is a class of the JDK's image when it, or an array owner's element type, is a primitive type, or a
  class whose class file is in the content of a module of the boot layer that the boot or the platform loader defines, in a
  package that the module does not open to every module. The weave decides it from the boot layer and the image alone and loads
  no class to decide it, so a class that a run defines, such as a proxy, is never one, whatever ran before; an image that cannot
  be read refuses the weave."

`docs/notes/evidence.md`, "Check 5 at fixture and JDK calls", its second paragraph: the same rule, P1 and P1′ in a sentence each,
and the two open packages as measured. Its sentence "An unresolvable owner refuses the weave (`cannot resolve call owner:
<owner>`); it is never silently classified" goes.

## 10. The builder's step 1, continued

First `git merge main` (`main` has moved since `68a4bea1`), `STATUS.md` by rule 5 in a commit of its own.

`Weave`: section 2's test in place of `platformOwner`; the hierarchy loader stays for frames only.

`JdkCallTest`: the refusal case becomes these cases, each named by its owner, beside the cases that stand (direct writes, no
write, value inputs, non-forest entry, callbacks, the two throw paths, the three opcodes, wide and reference returns):
- `missing/Owner` and `[Lmissing/Owner;`: the class weaves, no token;
- a build-output class whose superclass is absent, named as an owner: no token;
- a build-output class in a package of a boot-layer module (`javax/xml/<Name>`): no token;
- an image class of a module outside the boot layer (`jdk/incubator/vector/IntVector`): no token;
- an image class of a boot-layer module of the application loader (`com/sun/tools/javac/Main`): no token;
- `sun/misc/Unsafe`: no token (an open package);
- `[I`, `[[J`, `[Ljava/lang/String;`, `java/lang/System`, `java/sql/DriverManager` (the platform loader): opened;
- classes that the test's JVM defines through the boot or the platform loader: a proxy with each loader, and a public class
  defined in `sun.misc` through `privateLookupIn` under a name the test chooses. A site that names each, once it exists, opens no
  token; and the woven bytes of a class that names the `sun.misc` class are byte-equal before and after the test defines it;
- one class with a site of no token beside a JDK call that writes a shared row: a witness that never runs the site keeps its
  finding at the JDK call; one that runs it in a fixture handler keeps the session balanced; one that runs it outside a handler
  ends with the JVM's `NoClassDefFoundError`;
- an `itf` call of an image class (`invokestatic java/lang/System ... itf`, class version 52 or later): opened, then
  `IncompatibleClassChangeError` at resolution, the token closed by `unwind`, no finding, the session balanced; the woven
  instruction keeps `isInterface`;
- a failure to read a module's content refuses the weave with its reason, if the builder gives the content reader a seam; else
  the step 4 reviewer reads it on the code.

The texts: section 9.

Acceptance, in `docs/notes/c1-s4-f1.md` with its numbers:
- (a) the module tests;
- (b) on the merged tree's built fixtures, with nothing heavy beside it: `main`'s install, then the changed install, each
  `bin/achates evidence --all` once (about 14 s each on record): every result file of the changed install byte-equal to its
  golden, the method counts beside the base's, and the count of check (5) findings at JDK calls (O4);
- (c) `KeyReport.java` once more (O4);
- (d) `make gate` once, on lane T ("C1-S4-f1 in M6", `plan/M6-tasks.md`).

Then the line beginning `C1-S4-f1` under "Tasks in progress": step 1 done, the test writer's step 2 next. No Done line and no
review request: triage's step 3 writes them.

## 11. The test writer, triage and step 4

- **Step 2 (test writer):** the fixture of `plan/C1-tasks.md`, C1-S4-f1, step 2, from the docs and the JVMS, with O1's and O2's
  constructs, and one more from round 2's `SameLine.b`: the method that holds the overlapping copy holds no copy of
  `docs/ownership.md` 5.2's equal-path row, and calls no method that holds one, directly or through others; the witness makes the
  two paths one object through the indices, from inputs that are a forest at the method's entry.
- **Step 3 (triage):** as written there, with M6's lanes: the goldens and evidence result against the header, `make gate` once on
  T, the Done line beginning `C1-S4-f1`, the review request.
- **Step 4 (reviewer):** as written there, its first bullet read as section 2 and section 5 (in place of "an unresolvable
  owner").

## 12. Round 2's findings and observations, answered

| Item | What it showed | Answer | Where |
|---|---|---|---|
| F1 | A name the hierarchy loader gives no class for can be one that the boot or the platform loader defines later in the run; item 1's reading depends on what ran before (`L1`, `L2`, `L3`, `L3r`) | The owner test reads the boot layer and the image, never a loader: P1 and P1′. The `layer` sketch is not taken: measured, a public class defined at run time by the boot loader in `sun.misc` is in a boot-layer module (`r3-shapes.txt`). Content alone is not taken either: measured, a run's own `sun.misc.Signal` is then a token in its first run and a `LinkageError` in its second (`r3-shadow-content-only.txt`), a history-dependent pass that `main` does not have; (b) leaves the open packages out | sections 2, 3, 6; decision items 1, 2 |
| F1, "What it gives up" | Item 1's "every site whose owner the boot or the platform loader defines in the run is opened" was false | Restated: section 6, measured. Of the classes a run defines, nothing that was the same in every run is given up; besides them, only the image classes of the two open packages; none on record | section 6 |
| F1, "Why it matters" | The witness key has no input for the process's history | The weave's decision now has none to need. The witness's own run on `main` does depend on JDK-wide state (measured): `main`'s, M6-G1-f2 | sections 3, 5; decision item 5 |
| F2 | M6-G6 has no design; the reasons name a line, not a site ((a) to (d)) | M6-G6 leaves this task: a stub for M6-S2's hand-off (a site needs the checker's `at`, a trusted change). O1's constructs extended by `SameLine.b` | sections 8, 11; decision item 3 |
| R2-O1 | Fixture code that names `achates.evidence.Probe` gets `checks [5]` from a token it opens itself, on `main` too (`P`) | Not this task's: the rule does not move it (`achates.evidence` is no image package). A refusal of a class whose bytes name `Probe` would not see a name built at run time and passed to `Class.forName`, which the run's loader answers with `Probe` (`MonitorRun.java`:109). Follow-up M6-G1-f1, a by-construction design with its own step 0 | section 13; decision item 4 |
| R2-O2 | The plan's texts still had O3's refusal | Brought together now: `plan/M6-tasks.md`, "C1-S4-f1 in M6", holds the steps; `plan/C1-tasks.md` and the two decisions are marked; the builder's texts are section 9's | decision item 6 |
| R2-O3 | A `java.*` class in the build output makes the hierarchy lookup throw `SecurityException`, which item 1 refused | No lookup now: such a name is no image owner; the run's loader still throws at `MonitorRun.java`:64, as on `main` | section 2 |
| R2-O4 | An `itf` call of a JDK class opens a token; the JVM throws at resolution | A builder's case: closed by `unwind`, no finding, `isInterface` kept | sections 7, 10 |

## 13. Follow-ups (`main`'s, outside this round's scope; rule 1)

- **M6-G1-f1 · the tool's probe reachable from fixture code by name** (R2-O1). Untrusted. The architect's by-construction design
  (no list of names), a reviewer's step 0, a builder, a reviewer step. After C1-S4-f1's merge (the same files).
- **M6-G1-f2 · witness runs share the CLI process's JDK-wide state** (section 5's measurements). The design reads what 6.3's
  isolation covers, the witness key's inputs, and what a stored result can depend on (a witness is fixture code that the checker
  does not judge), with the cost of each way out (a JVM per witness, per fixture, or a check). Untrusted. The architect's design,
  a reviewer's step 0, then a builder. After C1-S4-f1's merge. If a way out needs a budget or a limit, that part is the person's.

## 14. Questions for the step 0's round 3

1. *Section 2 against the JVM.* A name that section 2 calls an image owner whose class at the site, when the site resolves, is
   not M's class from M's content; or a name it does not call one whose class is the image's own, other than section 6's. Try:
   a class defined into a package of a boot-layer module by any route a fixture has under the pinned launch (`Lookup`, `Proxy`
   with a non-public interface, JDK code that defines classes for its caller); a split package across the hierarchy loader and
   M; an array of each kind; the unnamed package; a name in a package that M's descriptor opens only to some modules.
2. *P1.* Anything in a process that moves section 2's answer for a name between two witness runs.
3. *The frame.* Whether section 5's frame is the launch's and `main`'s, or whether round 3 adds a dependence of its own that
   `main` lacks (`L1` to `L3r` with the rule; `P`; `M0` to `M2`).
4. *Section 6 on your own probe:* the 5,958 sites, the 2,124 tokens, the 27 and the 3,807, the two open packages.
5. *F2's answer:* whether M6-G6's stub is the right home, and whether section 11's constructs keep the sixth case's fixture
   meaningful under the credit at the activation.

Runs: probes under `tests/fixtures/review/C1-S4-f1/step0/round3/`, no `run.sh`; single fixtures or a scratch root only; no gate,
no `evidence --all` on the tree.

## 15. Measurements (the architect's, read-only)

The tools are `c1-s4-f1/R3Owner.java` (section 2's test as a function, measured, not product code) and `c1-s4-f1/MainHistory.java`
(round 2's `Late.java` writers, `main`'s weave). The records are beside them:
- `r3-shapes.txt`: 19 names through item 1 and the rule, before and after one JVM makes `jdk.proxy1.$Proxy0` (boot),
  `jdk.proxy2.$Proxy1` (platform) and `sun.misc.R3Made` (boot, `jdk.unsupported`, public, exported): item 1's answer changes for
  3, the rule's for none. `opens`: 43 boot-layer modules of the boot or the platform loader, 642 packages taken, and two packages
  open to every module, `sun.misc` and `sun.reflect`. `shadow`: `sun.misc.Signal` defined from a run's bytes in a first run and a
  `LinkageError` in the second, no token both times. `proxynames`: 27,846 image class files, none named `$Proxy…`;
- `r3-shadow-content-only.txt`: the same shadow under section 2 without its open-package clause: a token both times;
- `r3-sweep.txt`: the sweep of section 6, on the reviewer's round-2 fresh build of this tree (`fc6385d0`; this tree differs by
  review files only);
- `main-history.txt`: section 5's two measurements on `main`'s weave (`main` at `fbc3c8e6`, built by round 2's `variants.sh`).

Commands, from the repository root, the installed CLI's `lib/` on the class path:

```
java -XX:ActiveProcessorCount=1 -cp 'frontend/cli/build/install/achates/lib/*' docs/notes/c1-s4-f1/R3Owner.java shapes build/<fresh dir>
java -XX:ActiveProcessorCount=1 -cp 'frontend/cli/build/install/achates/lib/*' docs/notes/c1-s4-f1/R3Owner.java opens
java -XX:ActiveProcessorCount=1 -cp 'frontend/cli/build/install/achates/lib/*' docs/notes/c1-s4-f1/R3Owner.java shadow sun/misc/Signal
java -XX:ActiveProcessorCount=1 -cp 'frontend/cli/build/install/achates/lib/*' docs/notes/c1-s4-f1/R3Owner.java proxynames
java -XX:ActiveProcessorCount=1 -cp 'frontend/cli/build/install/achates/lib/*' docs/notes/c1-s4-f1/R3Owner.java sweep . <built fixtures> frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
```

`MainHistory.java`'s header gives its three commands. Each run is seconds; none writes outside `build/`.
