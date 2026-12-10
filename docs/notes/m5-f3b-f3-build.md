# M5-F3b-f3 — trusted failure forms (builder-trusted, 2026-10-11)

The plan and decision are read on `M5-F3b-f2` at `429fc922`, not ported onto this branch. The authoritative census is `git show M5-F3b-f2:docs/notes/m5-f3b-f3.md`. Base: main `dd54dd5c`; claim: `92af867c`. This is the person's single exception to C1's trusted freeze. No CLI reader changes here.

## API/spec readings

- [JVMS 21 §5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5): a non-Error thrown by an initializer is wrapped in ExceptionInInitializerError; an Error is passed through, with VM failure taking precedence here. Thus a bare RuntimeException of the tool's worker is never an initializer answer. The value walk has its own catch, so an Error of that walk is also a tool crash, rather than an initializer answer.
- [JVMS 21 §4.7.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.3) and ClassFiles.Checks.attributes: CF's walk bounds the complete Code header, code bytes, exception table, and nested attribute headers/payload slices. It deliberately does not interpret a LineNumberTable payload or the constant-pool operand of an ldc.
- Pinned ASM 9.10.1, inspected with `javap -c -p` on this worktree's install jars: ClassReader.readUnsignedShort performs two byte-array loads; getItem directly indexes cpInfoOffsets; getItemCount is that array's length. Analyzer.analyze wraps runtime exceptions as AnalyzerException with the runtime exception as cause; Frame.execute passes its own AnalyzerExceptions and bounds exceptions through. See the architect's note, section 3, and [ClassReader API](https://javadoc.io/doc/org.ow2.asm/asm/9.10.1/org/objectweb/asm/ClassReader.html).
- [JLS 21 §17.4.5](https://docs.oracle.com/javase/specs/jls/se21/html/jls-17.html#jls-17.4.5): successful join makes the worker actions visible to its caller. The API-answer cell uses the same existing publication mechanism as values, result and failure; no timing decides the origin.
- [JDK 21 JavacTask](https://docs.oracle.com/en/java/javase/21/docs/api/jdk.compiler/com/sun/source/util/JavacTask.html): parse provides syntax trees without attribution. The census uses javax.tools, JavacTask.parse and TreeScanner; it does not run annotation processors or resolve dependencies. Every .java file under the module's src/main/java is parsed, including nested/anonymous methods and lambdas. Duplicates stay in the sorted list. The module's source directory is a declared relative Gradle test input; its path travels through the test-only environment variable ACHATES_CATCH_SOURCES, adding no tool JVM argument.

## L3's bounds

The reads that can pass the end after CF acceptance are LineNumberTable's entry count (a+6), each start_pc (a+8+4*j) and each line_number (a+10+4*j). Each now tests the bytes before ASM's load and throws private CutShort with the same missing-index message. The ldc operand can index beyond the constant pool; its explicit index test uses getItemCount and today's index/length message. The pre-existing nextAttribute end test throws the same private type with its existing attribute-length message. The wrapper's existing diagnostic remains exactly “the Code attribute is cut short or its lengths are inconsistent”. Other IndexOutOfBoundsExceptions are internal.

All other raw Code reads are bounded by CF's structural walk and the existing instruction-length tests: method/field/attribute headers, fixed Code header and exception rows, opcodes and operands, wide, switch headers, and valid constant-pool byte offsets. An exception from such a read is a crash, rather than evidence that one of those tests failed.

## Origins and preservation

The four checked failure types keep their existing constructors and diagnostics. Constructors are decided; their new internal factories retain cause and mark the crash form. L1's own checks use Malformed; L2 is internal. L4-L7 and S1-S3 preserve diagnostics while marking caught crashes. L8 carries the solo-check exception with the selected id, so the final existing validator-error message is internal if culprit selection crashed. Returned validator errors remain decided.

L9/L10 accept only cause chains entirely made of AnalyzerException, reject cycles and VM failures, and preserve WorldFailure's LiftFailure object. L11/L15-L17 carry a Problem's message, origin and cause; a failed value test or the named JVM answer is decided, while a caught tool exception is internal. ConstantExtraction's own measurement mismatch has a private type but retains the old IllegalStateException string. L12 keeps interruptions/VM errors internal, including nested and suppressed VM failures. L13 records the exact Throwable caught at a named definition/link/initialization or lookup/getter API call. A worker-bookkeeping throwable of the same broad type is internal; the tool walk also stays internal. L14 is internal. L18 carries the original final class-path diagnostic across the checked-I/O interface without constructing an IOException for a crash. L19-L21 preserve internal failures instead of swallowing them. O1/O2 and E1 keep the same messages and retain their crash causes. E2 propagates OwnException.internal exactly.

Only the single permitted sentence of ir-spec L38.4 changes; no promise file, PLAN, reason, manifest or output format changes. Exceptions.rows and Statics.writes files are byte-identical to main; ClassPath.pinnedKotlinStdlib's method text is byte-identical. Their three outside findings are explicit in the census resources.

## Seams and tests

Production seams added: one ConstantExtraction.read overload accepts the value walk (L13); one LeanEmitter.checkerFailure helper is E2's conversion itself. Both are package-private. Lifter.validate's pre-existing Check seam is retained. Other injections use reflection on existing private wrappers, validators and cached measurement fields, not additional production hooks.

InternalFailuresTest in lift, structure, own and emit pins the constructors/factory messages and causes, CF versus ASM, explicit bounds versus tool indexing, returned versus thrown validator errors, culprit selection, analyzer chains and actual Frame/Analyzer behavior, measurement origin propagation, interruption/VM failures, initializer answers versus tool walk, link answers versus TOOL, the forbidden-name measurement, the class-path carrier, grammar preservation and decided text-block absence. Five CatchCensusTests pin every catch. The parser finds 64 original clauses, rather than the architect note's reported 65: ir 7, lift 36, structure 5, own 7, emit 9. main, M5-F3b-f2 and the frozen 7e38beba have the same lift src/main/java tree (93ee4a23c461ae516d16c272102129897402e411). The parsed baseline is retained as census.before.txt. These become 74: split L1, L3, L18, L19 and L21, plus the tool-walk catch, three exact API-answer catches in L13, and the index-carrier catch. No excluded finding disappears. This counting discrepancy is for the reviewer; it changes no site or rule.

Crash-only sites that have no input through the correct component: L4-L6, S1, L16's caught measurement exception and L17's caught measurement exception; internal injections into L20/L21 need the reviewer's plants. No larger production seam was added for these. The reviewer should attack those sites directly, as the plan's step 2 requires; the module census records their unchanged enclosing method and types. Worker-start fallback catches still run on the caller's stack and do not decide a method.

## Validation and next step

The first focused command passes (33 tests: five censuses and 28 form tests), 75 s Gradle wall. The full five-module test/gateTest command passes, 146 s Gradle wall, no failure/error/skip. After additional lift propagation cases, the final lift focused command passes, 21 tests, 2 s Gradle wall. Raw outputs: m5-f3b-f3-data/. CPU for those unwrapped Gradle commands was not measured. The claim's foreground T0 passes: W40.8/180 s, C/f45.6/240 CPU s, Q4/f1.00; claim hook passes too.

Stored evidence also passes: 12,239/12,239 methods, all 1,884 stored results equal, 0 fail/pending/stale/missing; 9,936 differential results read. Bash time W35.899 s, user+system 130.433 s.

Full golden check passes after fixture build: all 1,884 IR documents, 1,884 manifests and 9,732 Lean modules equal, 0 missing/failure. Bash time W15.475 s, user+system 52.297 s. All 15,384 tracked expected files have no diff against main; their aggregate SHA256 (path + NUL + each file SHA256) is c9109b622f47ca5b15a7e4f0dd826fef72858654c3bb50ecd457684f8fb8a74b. No file was updated.

The checkout initially has no built fixture outputs; an attempted golden command reports not-built for all 1,884 builds, before comparing anything. Build the active fixture outputs, then repeat that command; no fixture/golden is updated. `/usr/bin/time` is absent, so that first timing invocation did not launch the command; subsequent commands use Bash time.

Patch selection is by the intersection of each catalog java-patch's diff paths with git diff main's changed files, in catalog order. It selects 31 entries; exact ids are in m5-f3b-f3-data/patch-ids.txt. Run the patch checker before the one gate. A stale or uncompilable patch stops this trusted step for builder step 1b. The historical mutation report predates six activated fixtures; its changed counts cannot establish equality on current main by themselves. After every selected patch applies and compiles, compare the changed part sets on current main, then take the single gate and request review. No affected deep or catalog mutant suite belongs to this task.

The preliminary git apply --check over all 31 selected entries lists four stale patches: lift-const-d3-handler-allowed, lift-const-d4-loader-defines-classpath, lift-const-d4-loader-reused, lift-const-d4-all-fields-not-fixed. They affect the census-site context in ConstantGrammar, ConstantExtraction and Lifter. Their files/catalog entries are not changed here. The formal selected patch check and the implementation commit follow; the single gate remains unused until builder step 1b refreshes the patches and the check passes. No new promise/PLAN decision is requested.

The implementation's cold foreground T0 finishes every step successfully but exceeds its CPU share: W118.9/180 s, C/f344.7/240 s, Q4/f1.00. It is not a hook pass. The immediate warm T0, in the person's priority slot without a load wait, passes: W22.0/180 s, C/f39.6/240 s, Q4/f1.00. Its affected generated smoke reads all 4,221 results from the memo, 190,569 rows, 0 mismatches/errors/timeouts/crashes. All five modules' full XML reports contain 1,600 tests (including 24 gate-tag tests), 0 failures/errors/skips; the final root T0 restores the unfiltered lift suite with the added cases. See module-summary.txt and the two T0 logs.

## L13's final origin boundary

The first selected patch check on 5bd6a34b completes in W502.318 s, exit 1: 27 apply/compile/count, four stale, zero uncompilable. Raw output is patch-check-5bd6a34b.log. On auditing the worker I found that an Error of bookkeeping before the walk could still look like an initializer's bare Error. The L13 follow-up records the exact failure caught at each named API call; all other worker failures are internal. No throwable's words or stack frames decide it. A one-time throwing key iterator exercises this path (a fallback enumeration would succeed, so the old code could actually return CLINIT_SIDE_EFFECT); a missing getter pins the named reflection answer. Focused lift tests pass, 23 tests, 3 s Gradle wall. The census now has 74 catches. Updated goldens/evidence/T0 and the final selected patch check follow. The gate still must wait for step 1b.

After L13's final boundary, full goldens pass again: 1,884 IR + 1,884 manifests + 9,732 Lean modules equal, 0 failure/missing (W17.388 s, user+system 54.288 s). Evidence passes again: 12,239/12,239, all 1,884 stored results equal, no pending/fail/stale/missing (W35.465 s, user+system 128.367 s). This repetition follows a production change; no model, verdict or tracked expected byte changed.

L13's cold root T0 completes every step but is only over its CPU share: W120.5/180 s, C/f339.8/240 s, Q4/f1.00. Immediate warm T0 passes in the priority slot, W22.9/180 s, C/f40.1/240 s, Q4/f1.00, no load wait. Generated smoke again reads all 4,221 results, 190,569 rows, no mismatch/error/timeout/crash. The final normal suites contain 1,578 tests, no failures/errors/skips (38 census/form tests among them); the 24 gate-tag tests previously passed in the full module command and their XMLs are retained. Their final rerun belongs to the gate after step 1b. No budget, cap, limit, input bound or CPU share changed.

## Stop before the gate — 2026-10-12

The rule-selected checker on implementation `16a7a485` completes in **W485.351 s, exit 1**: all **31 rows accounted for; 27 apply, compile and count; four stale; zero uncompilable or dump/control failures**. All 27 changed counts equal the first check's on 5bd6a34b (the only intervening production change is L13's origin boundary). This is not a comparison against current main: that remains part of the resumed acceptance after the refresh, since four rows cannot yet be planted. The older stored mutation report is not substituted for it.

| Patch needing builder step 1b | Failing context |
|---|---|
| lift-const-d3-handler-allowed | ConstantGrammar.java:52 |
| lift-const-d4-loader-defines-classpath | ConstantExtraction.java:86 |
| lift-const-d4-loader-reused | ConstantExtraction.java:41 |
| lift-const-d4-all-fields-not-fixed | Lifter.java:264 |

No catalog or patch file was edited. The trusted builder stops here under the plan's explicit patch rule. No make gate ran, no Done line is added, and no review request is filed before the required gate. The next session is builder step 1b (the four patch files, same planted bugs), then builder-trusted continues: selected patch check and current-main part-set comparison, the single foreground gate, the Done line and `docs/reviews/M5-F3b-f3.md` with status requested. Reviewer's step 2 remains on M5-F3b-f2, read with `git show M5-F3b-f2:plan/M5-tasks.md`. No new promise/PLAN decision is needed; only the operator's scheduling of the already planned roles remains.

The exact rule is executable as `python3 docs/notes/m5-f3b-f3-tools/select-patches.py`; the selected ids and command/output are in data/patch-ids.txt and data/final-patch-check.log. The C1 retag, deep run and reader changes belong to their separate tasks. No push or affected deep.

## Last L10 object-preservation correction

After the patch check, before the handoff commit, I noticed that the VM override in L10 rewrapped a WorldFailure even when its LiftFailure was already internal. That kept the form but lost the original object/message. The branch now preserves an already-internal WorldFailure's LiftFailure even with a VM cause; an undecided VM-bearing failure still cannot become decided. A module test injects the existing private carrier through MethodNode's instruction-list API and pins the same object for a decided check, an internal runtime failure and an internal VM failure. Focused lift tests pass, 24 tests, 2 s Gradle wall. No extra production seam or catch; census still 74. TypeAnalysis is touched by no catalog java-patch. The last full selected check remains the recorded one on 16a7a485; its four stale contexts are untouched. The current-source selected check and current-main part-set comparison must run after builder step 1b, before the unused gate. Full goldens/evidence and T0 are repeated on the handoff source below.

Handoff source after L10's correction: full goldens **1,884 IR + 1,884 manifests + 9,732 Lean equal**, W16.556 s, U+S53.642 s; evidence **12,239/12,239 and all 1,884 stored results equal**, W35.183 s, U+S127.899 s. No tracked expected byte changed. No additional selected patch check is run after the four-stale stopping result: the changed TypeAnalysis file has no java-patch entry, and step 1b must be followed by the required check on the refreshed branch before the gate.

Final handoff source: **1,579 normal module tests pass**, no failure/error/skip; 24 gate-tag tests passed in the earlier full module command and await the gate's current-source rerun. There are 39 census/form tests. The last cold T0 finishes every step but is only over CPU share (W119.2/180 s, C/f336.2/240 s); immediate warm T0 **PASS** (W21.9/180 s, C/f39.5/240 s). Q4/f1.00 throughout, no load wait; cold results remain red, no hook bypass. Smoke 4,221/4,221 memoized, 190,569 rows, no mismatch/error/timeout/crash. Final handoff commit preserves the four-stale stopping result, does not add Done or a review request, and leaves the single gate unused.

## Step 1c — the value sites (2026-10-12)

Resumed from `ac8e2d19` under the operator's amended order: V1–V3 first, their module tests and the rule-selected patch check once, then commit and stop before the gate for step 1b. The added decision "M5-F3b-f3, the value sites", the person's "include them", the amendment and census section 6 are read on `M5-F3b-f2` at `2690ad55`; no plan or decision text is ported. This section supersedes the earlier statement that the three value catches are excluded and byte-identical. No new promise, PLAN or spec text changes.

API readings for this step:
- The pinned ASM 9.10.1 `Analyzer` and `Frame` were inspected again with `javap -c -p` on this worktree's installed jars. Analyzer rewraps runtime exceptions and AnalyzerExceptions; Frame.execute does not. An empty-stack pop throws IndexOutOfBoundsException; a dup of a category-2 value throws AnalyzerException. V1's tests distinguish both from an injected runtime throwable, after the original type analysis has completed.
- [Class.getProtectionDomain](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Class.html#getProtectionDomain()), [ProtectionDomain.getCodeSource](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/security/ProtectionDomain.html#getCodeSource()) and [CodeSource.getLocation](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/security/CodeSource.html#getLocation()): a class's source or its location can be absent; querying protection can fail. [Path.of(URI)](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#of(java.net.URI)) can reject a non-file location. [Files.isRegularFile](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html#isRegularFile(java.nio.file.Path,java.nio.file.LinkOption...)) follows links and returns false for a missing or indeterminate regular file. V3 treats those absences as a tool error with a cause, never an empty Optional or an IOException.

V1 removes `ran` and throws the crash form at its existing catch, retaining the same caught object. A completed walk always runs the end-of-block check. No new production seam: tests read the original analysis, then replace an instruction only in their in-memory Code to make the walk throw. A completed exception-entry block pins the exact UNSUPPORTED_INSN:goto row at its last instruction.

V2's `Statics.Writes` carries the original list or the same empty list as before, plus the exact caught throwable. `Refusal.Scan` carries that object with the unchanged step-1 reasons; `Lifter.Scanned` keeps it with its method. The only guard is immediately after `verifier.require`, before any translation or shape. It reads only whether the object is null, never its type or cause chain, and never reruns the flow. The package-private static-flow parameter in `Refusal.scan` and `Lifter.candidates` is the seam for a failure that ordinary verified bytecode cannot cause. Tests pin the actual flow's caught AssertionError, its successful STATIC_ARRAY_WRITE row, a refused method's unchanged reasons, the linked-method crash with four throwable types and exact object identity, and one invocation in each path. An actual bad max_stack gets the same refusal or L10 failure; an unrelated invalid method makes L12 fail before the kept object is read. The constant for that last probe is in a separate valid class: a constant in the invalid class instead reaches its initializer refusal first.

V3 keeps `ClassPath.pinnedKotlinStdlib()`'s public Optional<Path> signature and delegates to package-private `KotlinPin.pinnedKotlinStdlib(ClassLoader)`. Its single catch of Throwable always throws IllegalStateException with the caught cause. It never returns empty, and checks that its normalized location is an existing regular file. The loader parameter is its only seam. Tests pin Compilers.kotlinStdlib's exact jar path; no kotlin.Unit; a LinkageError, runtime error or assertion from the loader; no code source; no source location; a non-file URL; a directory; and a missing file. Moving the package-private helper to its own source file avoids javac's auxiliary-class warning under -Werror; an ordinary lift clean rebuild resolves the incremental compiler's stale auxiliary-class dependency. No hook ran during those initial failing compile/test probes, and no rule or comparison was relaxed.

The same three census entries now describe V1's crash, V2's preserved object until L12 and V3's tool error, citing the added decision. V3's catch is now in KotlinPin.java. There are still 74 catches overall; no accepting-value catch is marked outside.

Validation so far: final focused **11/11 pass** (10 ValueSitesTest plus lift census), W28.442 s. The plan's five-module acceptance command passes, W140.835 s, **1,589 normal + 24 gate-tag tests**, no failures/errors/skips. Gradle's Bash U+S timings measure its client, not daemon/worker CPU, and are not tier CPU judgements. Full goldens **1,884 IR + 1,884 manifests + 9,732 Lean equal**, W18.524 s, U+S55.018 s. All 15,384 tracked expected files remain byte-identical to main, aggregate SHA256 `c9109b622f47ca5b15a7e4f0dd826fef72858654c3bb50ecd457684f8fb8a74b`.

The one-time `tools/ValueSiteAudit.java` uses the module seam to observe the actual V2 flow without changing it, for the recorded methods of every golden document and their closure on each fixture's built class path. This is necessary because a refused record could stay equal even if its flow threw. It reads **all 1,884 documents, observes 633 static flows, and finds zero V2 catches**, W9.813 s, U+S23.664 s. V1 or V3 failures on those extractions would stop that probe and also fail the golden check. No recorded fixture reaches the changed failure paths. Dynamic review sets have not run in this continuation; their current-source execution remains the single gate after step 1b. No regression pin or corpus directory exists.

Evidence on step 1c's final source: **12,239/12,239 methods pass, all 1,884 stored results equal**, no pending/failure/stale/missing, 9,936 differential results read. W35.181 s, U+S127.699 s. Raw output is `data/value-sites-evidence.log`.

Patch selection uses the existing `tools/select-patches.py` rule over the complete diff from main (including this session's edits), in catalog order. It still selects 31 entries: no java-patch touches Exceptions.java, Statics.java, ClassPath.java or the new KotlinPin.java. The new V2 seam moves a context in Lifter.java: the selected `lift-const-d2-writer-scan-reachable-only` is now stale too. The full checker has completed once; its final result and stale list follow. No patch or catalog is edited.


Step 1c's **single rule-selected patch check finishes with exit 1**, W468.383 s, Bash U+S1453.934 s: **31 rows, 26 apply/compile/count, five stale, no uncompilable or dump/control failures**. All 26 available changed counts equal the previous step-1 check's counts; this is not a current-main changed part-set comparison. That comparison remains after all stale patches can be planted in step 1b. Nothing is rerun or refreshed here.

| Stale patch for builder step 1b | Failing context | Relation to step 1 |
|---|---|---|
| lift-const-d2-writer-scan-reachable-only | Lifter.java:245 | Newly stale in 1c: candidates now delegates through the static-flow seam. |
| lift-const-d3-handler-allowed | ConstantGrammar.java:52 | Already stale. |
| lift-const-d4-loader-defines-classpath | ConstantExtraction.java:86 | Already stale. |
| lift-const-d4-loader-reused | ConstantExtraction.java:41 | Already stale. |
| lift-const-d4-all-fields-not-fixed | Lifter.java:264 | Already stale; now the scan explicitly carries its flow throwable too. |

The operator starts step 1b to refresh all five in one pass with the same bugs, and then starts the builder-trusted gate/review continuation. **No make gate, Done line or review request in this session.** The review request did not exist at `ac8e2d19`; it remains absent until the required gate. That request must start `status: requested`, name `main...M5-F3b-f3`, both decisions (including "M5-F3b-f3, the value sites"), CF3, L12, L38.4, L35, L38, 2.6 and 7.1, and point the reviewer to step 2 and its value-site plants on M5-F3b-f2. No new design, promise or PLAN approval waits for the person; only the already directed operator scheduling remains. The recorded-fixture audit finds no site failure, and dynamic review sets remain unrun here. No patch, catalog, fixture, golden, CLI, reason, manifest, promise, PLAN or spec text changes in step 1c. No affected deep, load wait or push.

Final step-1c foreground **T0 PASS, exit 0**: W69.5/180 s, C/f112.4/240 CPU s, Q4/f1.00. Wall above 60 s is within the CPU share, so this is a normal pass, not a budget-only exception. Every step passes; smoke **4,221/4,221 memoized methods, 190,569 rows, zero mismatch/error/timeout/crash**. The complete official table and output are `data/value-sites-t0.table` and `data/value-sites-t0.log`. No standalone T0 retry, host-load wait or hook bypass. The normal commit hook enforces T0 again. Step 1c is committed as the handoff for all five stale patches; the task stays in progress and the single gate remains unused.

## Builder step 1b — refresh handoff (2026-10-12)

The builder continuation refreshes all five stale patches with their original
mistakes; none remain stale and no catalog meaning or suite changes.
The one foreground rule-selected check passes all 31 rows (W642.790 s,
Bash U+S1783.698 s): zero stale, uncompilable or dump/control failures.
A sequential check of the original patches on copied main `dd54dd5c`, with
all five unmutated components rebuilt, passes too: all 31 exact changed-part
sets equal (W701.297 s, Bash U+S1839.627 s). This completes the formerly
pending current-main part-set comparison. Detailed adaptations, output and
part lists: `m5-f3b-f3-1b.md`, `m5-f3b-f3-data/builder-1b-*`.
The trusted acceptance/gate/review continuation remains next; no gate or
review request runs in builder step 1b.

## Round 1's F1 repair — step 1r (2026-10-12)

The amendment at M5-F3b-f2 `6c0b09a4` replaces L13's type list with five
isolated answer calls: explicit loader.define(), Class.forName,
privateLookupIn, findStaticGetter and getter.invoke. OnlyD overrides nothing;
L11 uses its explicit define step and retains its existing classification.
The census's answer rows check each call's syntax boundary and OnlyD's shape.
The package neighbours, all five injected call answers, surrounding worker
crashes and VM precedence pass. Full five-module acceptance: 1,595 normal
and 24 gate-tag tests, no failure/error/skip. The javac/CLI F1 and neighbour
probe passes. Detailed API citations, tests, timings, and subsequent hook/
patch handoff: `m5-f3b-f3-round1-repair.md`, `m5-f3b-f3-data/round1-repair-*`.
The patch check follows the repair commit, with a stop before gate on any
stale patch, as the operator directed.

Step 1r's final origin ordering is committed at `6d4c82f1` through T0 PASS
(W77.3 s, C/f138.9/240.0 s); all hook golden comparisons equal and smoke
4,221/4,221 passes. The single rule-selected checker finishes with exit 1:
31 rows, 29 apply/compile/count, exactly two stale —
`lift-const-d4-loader-defines-classpath` and `lift-const-d4-loader-reused`.
Zero uncompilable or dump/control failures; all 29 available changed counts
match the prior step 1b. W600.385 s. **STOP before gate for builder step 1b**,
as the operator directed. No Done line or new review request; the round-1
rejection remains the review document's status. Full handoff and output are
in `m5-f3b-f3-round1-repair.md` and `m5-f3b-f3-data/round1-repair-*`.
