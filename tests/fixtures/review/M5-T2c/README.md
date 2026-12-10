# Review set M5-T2c: the pipeline for JDK calls (rounds 1 to 4, and the reviewer's step before round 4)

Reviewer's set for M5-T2c's steps 1 and 2 (`docs/reviews/M5-T2c.md`, "Round 1"). The set waits with the JDK tasks (`STATUS.md`,
"Waiting fixtures"): its three fixtures carry the marker and are judged by `achates evidence` once M5-T2c's activation removes the
lines; until then `run.sh` judges them with `--with-waiting`.

**The property** (`docs/ir-spec.md` 7.2 E2, L19, V-JDK-1/2; `docs/ownership.md` 5.2; `docs/naming.md`, "JDK models (M5)" and "The external
template (M5)"): a call that E2 links is a call of the model the text names, after the text's null checks, judged with the text's fixed
summary (the equal-path exception of `System.arraycopy` alone), written back once at the destination's path, and the JVM agrees with
the model; every other platform call stays `UNKNOWN_EXTERNAL`; the template is the text's, and an existing one is never overwritten.

| File | What it attacks | Result on the branch (8617a7ff, b134d430) |
|---|---|---|
| `JdkPaths.java` (javac, ECJ) | equal-path `arraycopy` through one local, two locals of one binding and one row read twice; two constant rows; `fill` through a row with an earlier alias of it; fresh `copyOf` results; narrow `fill` arguments (conversion, `boolean` parameter, constant, a `boolean` on the stack); the order of 7.2 (a division or an array read in an argument before the null check; null before `copyOf`'s size); a call after a certain null failure | 19 parts ACCEPT, 38 methods: the differential and `evidence --with-waiting` pass (`--deep`) |
| `JdkObjects.java` | the write-back through a receiver's field, a fresh copy moved into a field and into a row, one fresh root as both operands, the writer in a loop function and in a recursion, models in the arms of a switch | 10 parts ACCEPT, 20 methods: pass |
| `JdkIndexPaths.java` | write-back paths whose index holds a division or a parameter's length, two-level paths, one deep row as both operands, a fresh copy of one row moved into another | 7 parts ACCEPT, 14 methods: pass |
| `expected/verdicts.txt` | every manifest entry of the three fixtures (status, reads, writes, returns, `externals`, `callees`); `externals` and `callees` are also read again from the IR by 5.2 | pinned, 72 entries |
| `expected/validator/` | 27 documents: 7 valid (constants, masks, `ixor` of in-range forms, a T-local), 20 each reported with the rule its name gives: V-JDK-2 (no check, a check after the call or in an arm, out-of-range constants, an `I` parameter, a mask of 255 or -1 for `B`, `i2c`/`i2s` for `B`, `ior` with 128, a T-local with an `iadd` or a dead out-of-range assignment), V-JDK-1 (`dispatch`, `[I` with `[J`), V-CALL-1 (four arguments), V-CALL-2 (the blocked range `fill`, an unlisted method, a refused record with a row's id: the record's precedence) | all as the text says |
| `tools/probes/PA.java`, `PB.java` | the lifter's E2 3 and E1: null sources and destinations (a local that holds only `null`, `aconst_null`, a `long[]`-declared null beside an `int[]`), both null, `[Z` or `[B` merged, `int[]` or `null` merged, mixed, nested and flat-to-nested copies, one linked and one unlinked copy in a method, the range `fill`, `copyOfRange`, `Integer.sum`, `StrictMath.abs`, `Math.absExact`; extract and check pinned in `expected/probes.txt` | all refused or accepted as the text says; no whole-run failure |
| `tools/Review2c.java` | the driver: `fixtures` (in-process `IrValidator` on every document, the pin, 5.2's `externals`), `validator`, `templates` (every golden's template against `../M2-T6a/tools/JdkTemplate.java`, the reviewer step's reading of IR 7.2 and naming.md), `templatePlants`, `product`/`productPlants` (`achates lean`'s template on review/M5-T2a's listings, six planted readings), `writeTo` (`Emitted.writeTo`) | 280 golden templates (617 entries) and 1410 packages without one equal the text; the five packages built from M5-T2a's `Escapes`, `Recorded`, `Receiver`, `Template` (with and without the user's class) equal it; six plants each seen; `Emitted.writeTo` keeps a user's and an earlier template |
| `run.sh` section 7 | **F1**: `achates lean` into a package that holds `JdkExternal_Template.lean` | **fails**: `frontend/cli`'s `LeanPackage.write` writes the template like a module and replaces a user's file and an earlier generated one |
| `JdkRefusedCallers.java` (javac, ECJ), `JdkRefusedRaw.asm` (version 49); `run.sh` section 8 | **F2**: callers that step 1 or 2 refuse (`synchronized`: MONITOR; a `float`: FLOAT; a handler: EXCEPTION_HANDLER; code after a return: UNSUPPORTED_INSN) with a `System.arraycopy` of two `int[]` that E2 links; controls with `fill` and `Math.abs` | **fails** for the 7 arraycopy parts (both compilers and the listing): the lifter adds `UNKNOWN_EXTERNAL:java.lang.System#arraycopy(…)` (and so a template entry for it); the 3 controls pass |

**F1** (finding of round 1): `docs/ir-spec.md` 7.2 ("An existing file at the output template path is a user copy for preservation,
including a previous generated template: never overwrite it") and `docs/naming.md` ("Preserve any existing file at the template output
path byte for byte, including a template generated by an earlier run"). The trusted `Emitted.writeTo` keeps the file, but `achates lean`
writes through `LeanPackage.write`, which replaces it. The builder named the fix as a planned step (`docs/reviews/M5-T2c.md`, "Required
next work", item 1); the check fails until it lands.

**F3** (finding of round 1, from the reviewer's gate): `scripts/build-generated.sh`, the gate's "build of generated code", takes only
`import AchatesExec|Types|Consts|Funs|Bridge` in a package's modules, so every package with a JDK call fails D7's check ("an import outside
AchatesExec and the package"): Calls2, KtIntrinsicsCheckNotNull and Nops in the gate. D7 and `docs/naming.md` ("The package": Funs
imports "from M5-T2c also the `AchatesExec.Jdk.<Class>` modules its calls need") allow them; `plan/M5-tasks.md` lists this gate step under
M5-T2c ("calls of models, the template"), with its `docs/testing.md` §7 row. `run.sh --deep` runs the script on Calls2 alone (4.7 s
while it refuses; a Lake build once it takes the package). The builder's gate never reached the step (it stopped at review/M2-T2b).

**F2** (finding of round 1): 7.1 refuses a caller with "its reasons of steps 1 to 3 and, for each of its calls ... which is not so satisfied,
UNKNOWN_EXTERNAL", where a call is satisfied when it "links to an admitted JDK row by E2". E2 3 asks for the analysis types of
`arraycopy`'s two operands (L22, L30), with no exception for a caller that steps 1 to 3 refuse (L19 (d) has one: "only for a caller that
steps 1 to 3 of section 7 did not refuse"). The lifter reads those types from the frames of step 3, which it computes only for a method
that steps 1 and 2 let through (`Lifter`, `frames` stays null), so for any other caller the call never links: `syncCopy`'s record is
`MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(…)` where the text gives `MONITOR`, and `JdkExternal_Template.lean` asks the user for
a model of `System.arraycopy` at each such site. The scalar rows and `fill` need no analysis type and are right. Either the lifter computes
the two operand types for such a caller too, or the text says, as L19 (d) does, how E2 3 is decided for a caller that steps 1 to 3 refuse;
the headers here follow the text as it stands.

**Notes.** N1: `docs/naming.md` fixes neither the place of the `AchatesExec.Jdk.<Class>` imports among `Funs`'s imports nor which class
name orders them (the simple name puts `Arrays` first, the binary name puts `java.util.Arrays` last); the emitter writes them right
after `import AchatesExec`, by simple name, and the readers of review/M1-S1, M2-T6a, M3-T4a and M4-T4a read it so. No golden has two.
N2: the template's rule "absent positions sort before present ones" is seen on no document the pipeline writes: every `UNKNOWN_EXTERNAL`
of a refused record has its `at` (V-RSN-4), and a REJECTED manifest entry's reason without one names a recorded callee, whose key D
holds. N3: the fix of F1 should keep the goldens' and the generated-code tree's templates regenerated (`fixtures golden --update`,
`GoldenIr.writeLean`): those are outputs, not user copies.

## Round 2

Judged on `41b956fb` (the builder's `24a73a22`: F1, F3, B3; the test writer's `7a076369`: B2; builder-trusted's `41b956fb`: F2, B1).
Sections 1 to 8 and `--deep` pass: F1's two preservation checks (section 7), F2's 10 judged methods (section 8) and F3's build of
Calls2's package (`--deep`).

| File | What it attacks | Result on the branch (41b956fb) |
|---|---|---|
| `JdkRefusedUnverified.asm` (version 49, a class HotSpot rejects); `run.sh` section 9 | **F4**: the analysis that `41b956fb` now runs for E2 3 in a caller that step 1 refused. `lenAfterCopy` (`synchronized`: MONITOR) and `underflowAfterCopy` (a `float` parameter: FLOAT) copy two `int[]` and then do what ASM's `Analyzer` refuses (an `arraylength` of an `int`, a `pop` of an empty stack); `lenAfterAbs` is the control (MONITOR, `Math.abs`) | **fails**: `achates evidence` (and `extract`) stop the whole run with `the method does not verify`; no document is written. With `7a076369`'s `Lifter.java` first on the class path all 3 methods pass (MONITOR + UNKNOWN_EXTERNAL, FLOAT + UNKNOWN_EXTERNAL, MONITOR) |

**F4** (finding of round 2): `docs/ir-spec.md` L12: "A method that this section refuses is refused, with its reasons, whether or not its
class verifies, since a refusal is about what the method contains". L12 makes a throwing analysis a failure of the tool for a method
that is translated (after the verifier) and for the type rows of step 3, which are asked only when steps 1 and 2 found nothing. A caller
that step 1 or 2 refused reads the analysis only for E2 3, which the text does not add to that list; E2 3 says "if neither operand gives
a unique one of these types, the call does not link", so the header gives the method's own reason and UNKNOWN_EXTERNAL. The repair is
the builder's choice: the lifter treats an analysis that throws for E2 3 in such a caller as no type (no link, the call's
UNKNOWN_EXTERNAL), or the text adds E2 3's reading in a refused caller to L12's failures of the tool (then this fixture's header and
section 9 change with it). Not unsound: either way the caller has no model.

## Round 3

Judged on `85556a9a` (builder-trusted's `2875e31d`/`edbe9845`: F4, `TypeAnalysis.analyzeRefused`; the builder's merge of main `12f20078`;
the test writer's `85556a9a`: N5, N6). Sections 1 to 9 pass unedited (216 checks; F4's section 9: 3 of 3).

| File | What it attacks | Result on the branch (85556a9a) |
|---|---|---|
| `tools/Resources2c.java`; `run.sh` section 10 | **F5**: what `analyzeRefused` does with the tool JVM's own errors. It writes two version-49 listings that HotSpot verifies and runs (`copyAfter` copies `src = {7}` into `dst`: 7), each `synchronized` (MONITOR) with a `System.arraycopy` of its two `int[]` parameters, which E2 3 links: `DeepDefaults`, 5,400 `lookupswitch`es whose defaults chain (65,025 bytes of code; ASM's `findSubroutine` visits a default by recursion), and `WideLocals`, a store to local 65,534 and 600 `nop`s (ASM keeps max_locals + max_stack values per reached instruction). `achates extract` under the set's JVM, `-Xint`, `-Xss16m` and `-Xmx512m` must give MONITOR alone, byte-identical; under `-Xmx64m` that document or none | **fails** 3 checks: under the set's JVM `DeepDefaults` is MONITOR + `UNKNOWN_EXTERNAL:java.lang.System#arraycopy(…)` (a `StackOverflowError` taken as "no type"), under `-Xint` and `-Xss16m` MONITOR alone; `WideLocals` under `-Xmx64m` writes the `UNKNOWN_EXTERNAL` document (an `OutOfMemoryError` taken as "no type"), under `-Xmx512m` MONITOR alone. A planted `analyzeRefused` that runs the analysis on a thread of a fixed 256 MiB stack and lets a `VirtualMachineError` stop the tool passes all five |

**F5** (finding of round 3): PLAN 2.2: "the same input always produces byte-identical output". E2 3 decides by the analysis types (here
`[I` and `[I`: the call links) and L12 keeps the caller's own reason, so the record is MONITOR alone, whatever the tool's JVM. The branch
catches `StackOverflowError` and `OutOfMemoryError` in `analyzeRefused` and answers "no type", so the document depends on the stack, the
heap and the JIT: at the CLI's default options a 3,000-level copy of `DeepDefaults` gave the `UNKNOWN_EXTERNAL` document in 2 of 4 runs of
one command. The text's own rule for the other analysis of input bytes that can exhaust the JVM (L38.4) is "A `VirtualMachineError`,
including an `OutOfMemoryError`, `StackOverflowError` or `InternalError`, ... is **tool failure**, ... never a reason code", with a
thread that bounds the stack. The repair is the builder's: a fixed stack for the lookup (the recursion is bounded by the 65,535 bytes of
code), and the JVM's errors as a failure of the tool, never a verdict; or a text that says otherwise.

## The reviewer's step before round 4: the closed form

Round 4 (the person's, the last; decision "M5-T2c, the person's fourth round and the closed form") replaces the lookup of rounds 2 and 3
with two paragraphs of `docs/ir-spec.md`. L12: "A method that step 1 or step 2 refuses is not analysed ... So no failure of an analysis,
and no error of the tool's JVM in one, reaches that record". 7.2 E2 3: "A caller that step 1 or step 2 of section 7 refuses is not
analysed: no operand of an `arraycopy` in it has an analysis type, so the call does not link, whatever its operands, and 7.1 gives the
caller `UNKNOWN_EXTERNAL` at it". Sections 8 and 10 read them; section 9 passes as it was; section 11 is N10's check. The rows above for
F2 and F5 are history: their expected records are now these.

| File | What it checks now | Result on the branch (41c5e239) |
|---|---|---|
| `JdkRefusedCallers.java` (javac, ECJ), `JdkRefusedRaw.asm`; `run.sh` section 8 | the 7 arraycopy callers' headers are their own reason and `UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V` (the detail spelled, so no other `UNKNOWN_EXTERNAL` passes); the 3 controls' own reason alone, as before. New: `achates fixtures ir` on both and `tools/sites2c.py` against `javap`: in all 10 records the arraycopy's `UNKNOWN_EXTERNAL` is at its `invokestatic`, once, and nowhere else | pass: 10 of 10 judged, 10 records at javap's offsets |
| `tools/Resources2c.java`; `run.sh` section 10 | `DeepDefaults` (5,400 chained defaults), `DeepDefaults3000` (new: the depth at which round 3's lookup flipped run to run), `WideLocals`; one `achates extract` of the three under the set's JVM, `-Xint`, `-Xss16m`, `-Xmx64m` and `-Xmx512m`, and four runs with no JVM option: each record MONITOR and `UNKNOWN_EXTERNAL` at the arraycopy (javap), and the nine documents byte-identical. `-Xmx64m` must now write the document too (a refused caller is not analysed, so nothing needs 65,535 locals' frames) | pass: 11 checks |
| `tools/Resources2c.java`; `run.sh` section 11 (N10) | `JsrCopy` (2,000 `jsr` sites to one subroutine, then the arraycopy; 8,000 until C2-T1zc, "Sizes" below), `JsrPlain` (the same without it), `JsrOne` (one site, run in HotSpot as the shape). Records: MONITOR, 2,000 `UNSUPPORTED_INSN:jsr`, `UNSUPPORTED_INSN:ret`, and for `JsrCopy` the arraycopy's `UNKNOWN_EXTERNAL` at javap's offset. Time: CPU seconds (user + system) of one run each, compared within the run, `JsrCopy` at most 2 times `JsrPlain` and `JsrPlain` at most 3 times `JsrOne`. No time is pinned; each run ends at 20 times `JsrOne`'s wall time (10 s at least) | pass: 0.75, 0.70 and 0.58 CPU s |
| `tools/sites2c.py` | the oracle of the `at`: `javap -sysinfo -c -p -s`'s offsets of `invokestatic java/lang/System.arraycopy` per method, against each record's `UNKNOWN_EXTERNAL` of it | — |

**Power** (`run.sh --plant <classes>`: every `achates` command with the planted classes first on the install's class path; the plants
are compiled from `git show <commit>:frontend/lift/src/main/java/achates/lift/{Lifter,TypeAnalysis}.java`, or the current two with a
change, against `frontend/cli/build/install/achates/lib/*`):

| Plant | Fails |
|---|---|
| round 3's lifter (`85556a9a`: `analyzeRefused` takes `StackOverflowError`/`OutOfMemoryError` as no type) | 14: section 8 (7 records linked), section 10 (MONITOR alone under `-Xint` and `-Xss16m`; with no option `DeepDefaults` is `UNKNOWN_EXTERNAL` in runs 1 and 2 and MONITOR alone in runs 3 and 4), section 11 (`JsrCopy` ended at the limit) |
| round 2's lifter (`41b956fb`: the lazy analysis, its failure the tool's) | 15: sections 8, 9, 10 (no document: `StackOverflowError` under the set's JVM, `-Xmx64m` and every run with no option) and 11 |
| round 3's planted copy (the lookup on a 256 MiB thread, a `VirtualMachineError` rethrown) | 15: sections 8, 10 (MONITOR alone everywhere, no document under `-Xmx64m`) and 11 |
| the current lifter, plus an analysis at a refused caller's arraycopy whose result and failures are dropped (records unchanged) | 2: section 11 (`JsrCopy` ended at the limit, 8.6 CPU s against 0.73) |
| the current lifter, plus an analysis of every method that steps 1 and 2 refuse, result and failures dropped | 3: section 11 (`JsrPlain` 22.4 CPU s against `JsrOne`'s 0.57, both 8,000-site runs ended at the limit) |

`java Resources2c --l38 <dir>` writes and assembles the listings of note N12 (`docs/reviews/M5-T2c.md`): L38's flow, an ASM `Analyzer`
over a method with a `getstatic`, runs at step 1 on refused methods too. `run.sh` does not run them: it is `main`'s code, outside this diff.

## Round 4: the closed form by class, and the merged constants with E2's rows

`run.sh` section 12 (`tools/rows.sh`, sourced; `tools/rows/`, `tools/rows2c.py`, `expected/rows.txt`). Round 4 asks whether any method
can reach the lifter's analysis after a step 1 or step 2 refusal, and whether the two paragraphs (L12 and E2 3, as step 4b2 leaves
them) say what the lifter does. So the probes go by class: one caller for each row of step 1 of section 7 that sections 8 to 11 did not
hold, and one for each later step, each with a `System.arraycopy` of two `int[]` parameters.

| Probes (javac; `R3Raw.asm`, `RBase.asm` assembled by `tools/Resources2c.java --asm`) | Classes | Expected, from the text |
|---|---|---|
| `R1`, `REx`, `RL`, `RK#copyU` | step 1: `INVOKEDYNAMIC` (a lambda; a record's `hashCode`, L39), `NULL_ELEMENTS`, `UNSUPPORTED_TYPE` of a parameter and of `this` (a throwable class), the `ldc` and `instanceof` rows, `IDENTITY` of a call (L37), `MUTABLE_STATIC` of a `putstatic` and of a `getstatic` (L38), `CLINIT_SIDE_EFFECT` (L38, D3), L38's `STATIC_ARRAY_WRITE` flow, `MONITOR` beside an identity test (no `IDENTITY`: L37), and the rows that L12's scratch loader decides (`new` and `getfield` of `RSub`, whose superclass `RBase` is assembled `final` over javac's: an object class by 2.6 that HotSpot cannot load) | the method's own reasons and `UNKNOWN_EXTERNAL` at the arraycopy (not given the analysis: L12, E2 3) |
| `R3`, `R3Raw` | a type row (`IDENTITY` of `if_acmpne`), 7.1 (an unlisted `Integer.sum`), L34 (`UNRESOLVED_DISPATCH`), the structurer (`IRREDUCIBLE_CFG`) | the own reason alone: step 3's analysis, and the arraycopy links |
| `RK` (with `RU`) | where the merges of `main` meet this branch: extracted tables (L38, 2.7) given to `fill`, `arraycopy` and `copyOf` (ownership.md 5.2 and section 6) | reads, fresh copies and a read-only helper accepted (`extracted_constants` where the closure reads a static); every summary write rooted at a table `STATIC_ARRAY_WRITE` at the call, through a lifted wrapper, at zero length and at equal positions too; two rows of a table `ALIAS_ARGS` as well; a table that is not final `MUTABLE_STATIC`, its arraycopy unlinked and its fill linked |

`expected/rows.txt` was written from the text before the first run, and the first run equalled it but for one probe: with `RBase.class`
deleted, `getUnlinked` also has `UNSUPPORTED_TYPE` of its `RSub` parameter (nothing shows that a class whose superclass is missing is not
throwable, the cautious reading of 2.6). The text does not settle that case, so `RBase` is now present and `final`, which it does.
`tools/sites2c.py --linked` judges the `at` of each arraycopy's `UNKNOWN_EXTERNAL` against javap in both groups (40 records).

**Power of section 12** (`build/rv2c-r4/sec12.sh <classes>`, scratch: section 12 alone with planted classes first, as `run.sh --plant`):

| Plant (a change to the branch's file) | Fails |
|---|---|
| `Lifter`: the analysis also for a method whose only step-1 reasons are the loader rows (`instructionClasses`) | 4: `RL#newUnlinked`, `RL#getUnlinked` (arraycopy linked), their sites |
| `Lifter`: the analysis also for a method whose only reason is L38's `STATIC_ARRAY_WRITE` (J6's shape) | 3: `R1#staticWrite` |
| `Lifter`: no arraycopy link in a method that a type row refuses | 3: `R3#same` |
| `MethodAnalysis`: a JDK row's write into a table not reported | 9: `fillT`, `fillRow`, `fillB`, `copyIn`, `copySelf`, `copyZero`, `viaLocal` accepted; `copyRows` `ALIAS_ARGS` alone |
| `MethodAnalysis`: the equal-path arraycopy exception also excuses the write into a table | 5: `copyIn`, `copySelf`, `copyZero` accepted; `copyRows` `ALIAS_ARGS` alone |

For M5-T2-f1: J6 moves L38's flow to step 3, which changes `R1#staticWrite`'s record by the text then (its arraycopy links), as the
second plant shows. That change is J6's, and its reviewer step brings `expected/rows.txt` to it.

**Brought to J6 (M5-T2-f1's reviewer step before round 1, 2026-10-19; `docs/reviews/M5-T2-f1.md`, "Step before round 1").** On
branch `M5-T2-f1` `R1#staticWrite`'s record is `refused STATIC_ARRAY_WRITE / REJECTED STATIC_ARRAY_WRITE externals=- consts=-`,
derived from the text before the run: its table `RC.T` is an extracted constant, so steps 1 and 2 give nothing; step 3's analysis
runs; L38's row (ir-spec section 7, step 3, "beside the type rows") gives `STATIC_ARRAY_WRITE` at the `iastore`; E2 3 reads the
analysis's types (two `[I`), so the `arraycopy` links and 7.1 adds no `UNKNOWN_EXTERNAL`. `tools/rows.sh` says so in its case for
that id and counts it among the linked callers of `sites2c.py --linked`; the other R1 records are step 1's as before. Section 10
(`DeepDefaults`, `DeepDefaults3000` and `WideLocals`, refused at step 1 by `MONITOR`, under five JVM options and four runs with none)
did not move, and no unrefused copy was added: the nine documents stay byte-identical on the branch.

About 40 CPU s alone (`run.sh .`); section 12 about 4 of them; `--deep` about 37 more. `--update` rewrites the three pins (the three
ACCEPT fixtures' entries, the probes, and `expected/rows.txt`, which is a derivation from the text: read its diff against the text).

**Since C1-S2-f3 (2026-10-12).** `--deep`'s differential check read the last line of `achates diff` as its totals. Since
M5-deeprow-f2 (`804a84dc`, merged) a second line follows them: timeouts, crashes, model rows not run and the failures that stopped
batches. A timeout, a crash or a row not run makes its method FAIL, so that line adds nothing to judge. The check now reads the one
totals line by its form (exactly one), with the same test as a regular expression anchored at `<n> pass, 0 fail`. The old glob,
`*"0 fail, ..."*`, also matched `10 fail`. On crafted outputs it fails on 10 fail, an error, a mismatch and two totals lines, and
passes in either order of the two lines. `--deep` alone: 70 s wall, 72 methods, 0 mismatches.

**M6-T1e reviewer step (2026-10-20).** `PA#orNull` is accepted (docs/ownership.md 6.2): the check.nonnull before the linked arraycopy refines the maybe-null operand. Its pin and the named check of section 5 move.

## M12-T2d, the launcher sets `extract`'s environment (2026-11-12)

Since M12-T2d `bin/achates` starts `extract` in an environment built from nothing (`LANG=C.UTF-8`, `TZ=UTC`, `JAVA_HOME` and no
other), so `JAVA_OPTS` does not reach an extract's JVM through it. The set's other `achates extract` runs (sections 5, 6, 12) are the
launcher's one fixed JVM. Two sections are about the JVM's options, and their runs with options are now the install's start script's
(`frontend/cli/build/install/achates/bin/achates`, which reads `JAVA_OPTS` as `bin/achates`'s launch did before M12-T2d: the same JVM
command as before, option for option), so that each comparison is the one it was:

- **Section 10 (F5).** The five runs with options (the set's JVM, `-Xint`, `-Xss16m`, `-Xmx64m`, `-Xmx512m`) are the start script's;
  the four runs with no JVM option are `bin/achates`'s. The nine records and the byte equality of the nine documents are unchanged.
- **Section 11 (N10).** The three timed extracts run under the set's JVM, through the start script, as before.

`--plant <classes>` is unchanged (it starts `java` itself). The set: 272 checks, 32.5 CPU s alone (W 23.0, load 13 to 18).

## Sizes (C2-T1zc, reviewer, 2026-11-22)

**The instruction.** The person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test cases are closer to real life code and don't go too extreme which wastes resources". Decision "C2-T1zb" makes it a rule (every generated test input within the sizes real code reaches; a boundary or guard that no input within those sizes reaches is tested at the smallest shape past them that reaches it) and names this set's 5,400 switch levels and 8,000 `jsr` for a cut by its reviewer where a shape is larger than its boundary needs. No comparison, rule of a result or verdict changed.

**What changed** (section 11, N10): `JsrCopy` and `JsrPlain` have 2,000 `jsr` sites for 8,000 (`tools/Resources2c.java`, `JSR_SITES`; the records hold 2,000 `UNSUPPORTED_INSN:jsr`), and the probes of note N12 (`--l38`, not run by `run.sh`) stop at `StaticJsr2000`. 2,000 sites are about 2,000 instructions, the most a real method has (99.99 % of 241,111 methods have at most 2,195). The purpose is kept: a refused caller is not analysed, seen as the run's CPU time (`JsrCopy` at most twice `JsrPlain`, `JsrPlain` at most three times `JsrOne`, each run ended at 20 times `JsrOne`'s wall time). An analysis of 2,000 sites was measured at 18.4 CPU s (`StaticJsr2000`, the review's record of N12) against under 1 s for a run that analyses nothing, so each comparison separates it by a factor of ten and more; at 1,000 sites (2.9 CPU s) the margin would be under two.

**What stays above the envelope, and why** (section 10, F5: a refused caller's record does not depend on the tool JVM's stack or heap; the purpose needs a shape that reaches the stack or the heap, which no method of real size does):
- `DeepDefaults`, 5,400 `lookupswitch`es each the next one's default: the size at which round 3's lookup overflowed the stack under the set's JVM in every run, and the most the code of one method holds (65,025 of 65,535 bytes);
- `DeepDefaults3000`, 3,000: the smallest size recorded to overflow under a JVM with no option (2 of 4 runs);
- `WideLocals`, `max_locals` 65,535 and 600 `nop`s: the class file's own limit, where an analysis keeps a frame of 65,535 values an instruction.

No smaller shape is recorded to reach either guard, so none of the three is cut.

