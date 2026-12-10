# M5-F3b builder patches

2026-10-10, builder, branch M5-F3b; product-source base `a4ae44a4`.
The 91 catalog entries are unchanged. Patches affect scratch Java sources
only; no trusted source or fixture is edited in this builder step.

Checkpoint 1: 20 constant grammar, writer-scan and value-walk patches.
The allocation-count mutants also omit the walk API's defensive 1024-element
check: otherwise that second check masks the exact grammar bug the entries
plant. The within-field-only walk runs each field as a separate batch.
The first-field-only walk retains repeated identities inside one field but
attributes cross-field repeats only to later fields in key order.
The requested-fields-only extraction accumulates successful individual
field results for final record pruning, while walking each requested field
separately; it misses sharing with an unrequested field.

Validation and final reviewer request will be appended after the CLI patch
check and selected quick acceptance. No gate has run in this builder step.

Checkpoint 2: 20 additional patches (D1's three links, D4's two loader
mutants, eight CF1–CF4 reader/index mutants, seven emitter mutants).
All forty patches apply to pristine scratch sources and compile with Java
21, `-Xlint:all -Werror`, against the installed module dependencies.
The descriptor-ignored lookup rewrites the read to the first field's descriptor;
the inherited-owner lookup rewrites it to the declaring class. The loader
classpath mutant passes the run's World only into extraction, while the
reuse mutant holds one platform-parent loader and runs extraction on the
caller's thread. CF1's unused-entry mutant delays canonical-byte checking
until the declared class/interface/member names and descriptors are read.
The emitter's misleading `name-from-class-only` id is implemented from its
bug text: keep the class and field name, omit only the descriptor.

Checkpoint 1 T0: wall 85.4 s, judged CPU 21.2/240 s, Q 4, f 1.00, exit 0;
hook passed and committed `b9ddb4ea`. Host load reached 61.26; no budget,
CPU share, wall limit, fixture or catalog entry was changed.

Checkpoint 3: the remaining 25 patches (15 ownership, eight JDK-link,
and equal-path arraycopy emission). All 65 patches now apply and compile
with the same Java compiler flags. The final batch is saved together
before any long CLI check or mutation suite starts.

The equal-path emitter mutation first checks the original full operation
for null/range errors, then copies cells forward one at a time with the
updated destination also used as the next source. Different paths retain
the original bulk call. Range-fill linking retains the original four-argument
call for CallRanges' narrow-argument proof and emits the whole-array call
with the array and value; it deliberately drops the two range arguments.
The unlisted-method mutant marks primitive-signature methods of the four
named JDK classes as external terminals even though no model exists;
the downstream validator can therefore report a missing-model error.

The static-reader closure mutant removes array keys only from callee
summaries, retaining the separate extracted_constants assumption closure.
The local-alias store mutant marks copies of static references and row
loads through those aliases, preserving the direct-store rejection.
The scalar-read assumption mutant changes only the manifest vocabulary.
No rule, comparison, suite input count, time budget, CPU share or limit in
the product is relaxed: all changes above are isolated planted bugs.

The patch check's `changed` compares fixture dumps, including `.error`
parts. Thus a deliberate CF2 name-only failure, or invalid generated code,
is recorded as a changed part rather than requiring an accepted fixture.
Patch controls rebuild the unpatched module by the same Java compilation
and jar-replacement route; suite controls must pass before mutants run.
| Patch id | Scratch source files |
|---|---|
| `lift-const-d1-nestmate-link` | ExtractedConstants.java |
| `lift-const-d1-owner-subclass-link` | ExtractedConstants.java |
| `lift-const-d1-descriptor-ignored` | ExtractedConstants.java |
| `lift-const-d2-superinterface-allowed` | ExtractedConstants.java |
| `lift-const-d2-superclass-not-object-allowed` | ExtractedConstants.java |
| `lift-const-d2-interface-holder-allowed` | ExtractedConstants.java |
| `lift-const-d2-writer-scan-named-owner-only` | ExtractedConstants.java |
| `lift-const-d2-writer-scan-reachable-only` | ExtractedConstants.java, Lifter.java |
| `lift-const-d3-backward-branch-allowed` | ConstantGrammar.java |
| `lift-const-d3-invokestatic-allowed` | ConstantGrammar.java |
| `lift-const-d3-handler-allowed` | ConstantGrammar.java |
| `lift-const-d3-second-clinit-unchecked` | ConstantGrammar.java |
| `lift-const-d3-multianew-sum-of-counts` | ConstantGrammar.java, ConstantValues.java |
| `lift-const-d3-bound-exclusive` | ConstantGrammar.java |
| `lift-const-d3-bound-per-allocation` | ConstantGrammar.java, ConstantValues.java |
| `lift-const-d3-aconst-null-allowed` | ConstantGrammar.java |
| `lift-const-d4-version50-allowed` | ExtractedConstants.java |
| `lift-const-d4-loader-defines-classpath` | ConstantExtraction.java, ExtractedConstants.java |
| `lift-const-d4-loader-reused` | ConstantExtraction.java |
| `lift-const-d4-all-fields-not-fixed` | ExtractedConstants.java |
| `lift-const-walk-identity-unchecked` | ConstantValues.java |
| `lift-const-walk-sharing-within-field-only` | ConstantValues.java |
| `lift-const-walk-sharing-first-field-only` | ConstantValues.java |
| `lift-const-null-value-unchecked` | ConstantValues.java |
| `lift-const-null-row-allowed` | ConstantValues.java |
| `lift-cf1-compare-decoded-only` | ClassFiles.java |
| `lift-cf1-unused-entries-skipped` | ClassFiles.java |
| `lift-cf2-off` | ClassFiles.java |
| `lift-cf2-name-only` | ClassFiles.java |
| `lift-cf4-off` | ClassFiles.java |
| `lift-cf4-nesthost-threshold-56` | ClassFiles.java |
| `lift-cf4-code-attributes-unchecked` | ClassFiles.java |
| `lift-cf3-checks-used-classes-only` | World.java |
| `lift-jdk-arraycopy-unequal-types-linked` | Lifter.java |
| `lift-jdk-arraycopy-merge-typed-linked` | Lifter.java |
| `lift-jdk-range-fill-linked` | Calls.java, Lifter.java, Translator.java |
| `lift-jdk-link-owner-ignored` | Calls.java |
| `lift-jdk-link-unlisted-same-class` | Calls.java, Lifter.java |
| `lift-jdk-link-interface-methodref` | Lifter.java, Translator.java |
| `lift-jdk-narrow-arg-range-unchecked` | Lifter.java |
| `lift-jdk-nonnull-checks-dropped` | Translator.java |
| `lift-jdk-copyof-newsize-before-null` | Translator.java |
| `emit-jdk-arraycopy-no-writeback` | Translator.java |
| `emit-jdk-arraycopy-equal-path-reads-after-rebind` | Translator.java |
| `emit-jdk-fill-narrow-no-conversion` | Translator.java |
| `emit-jdk-copyof-writes-back-source` | Translator.java |
| `emit-const-scalar-no-width-conversion` | ConstantEmitter.java |
| `emit-const-array-child-id-off-by-one` | ConstantEmitter.java |
| `emit-const-array-elements-reversed` | ConstantEmitter.java |
| `emit-const-name-from-class-only` | ConstantEmitter.java |
| `own-statics-array-write-allowed` | MethodAnalysis.java |
| `own-statics-array-write-local-alias-missed` | MethodAnalysis.java |
| `own-statics-return-allowed` | MethodAnalysis.java |
| `own-statics-store-into-owned-tree-allowed` | MethodAnalysis.java |
| `own-statics-pass-writer-allowed` | MethodAnalysis.java |
| `own-statics-pass-to-static-reader-allowed` | OwnChecker.java |
| `own-statics-pass-scalar-reader-refused` | MethodAnalysis.java |
| `own-statics-read-anchored-as-allocation` | MethodAnalysis.java |
| `own-extracted-constants-word-not-listed` | OwnChecker.java |
| `own-jdk-arraycopy-equal-path-rejected` | MethodAnalysis.java |
| `own-jdk-arraycopy-unequal-paths-accepted` | MethodAnalysis.java |
| `own-jdk-fill-summary-no-write` | JdkSummaries.java |
| `own-jdk-arraycopy-dst-write-missing` | JdkSummaries.java |
| `own-jdk-copyof-result-shares-source` | MethodAnalysis.java |
| `own-jdk-externals-list-direct-only` | OwnChecker.java |

Before the CLI check, two scope refinements also apply and compile.
The unequal-type arraycopy plant still requires each non-null operand to
have one of the six primitive-array analysis types; only their equality
is dropped. The reachable-writer plant starts from the run's supplied entry
ids and follows analysed bytecode call edges, including calls into another
class, rather than treating the method containing each static read as its
only entry. All other writer-scan clauses stay unchanged.
Two inserted-method patches use two context lines to avoid a blank context
line at patch EOF; their resulting Java source bytes are unchanged.

The static-read allocation mutant uses one fake allocation root per statement
address, matching A(s), rather than one root per field key. The index starts
after the method's real allocation indices. Its standalone scratch compilation
passed; the official CLI check will read these final patch bytes when it reaches
this entry.

Official CLI check completed once on the 65 Java IDs, with `JAVA_TOOL_OPTIONS=-Xmx1g`:
all patches apply and compile; 63 fixture dumps complete, 37 change active
fixture parts and 26 change zero. Two dumps fail at independent emitter
checks. No patch is stale and none fails compilation. Wall 5008.965 s,
user 3706.631 s, system 303.051 s, exit 1. The per-statement allocation-root
refinement above was checked from its final bytes.

API inspection for the two failures: `RunCatalog.patchProblems` restricts a
patch to its declared component's existing Java sources. An `own` patch cannot
also disable `emit.Flow.refuseFrozenWrite`, which rejects the writer-call
mutant after the ownership checker accepts it. `emit.Heap` registers allocation
types only at new/newarray/multianewarray/call statements; merely publishing an
allocation fact at a static load cannot make the allocation-root mutant emit.
Both entries remain faithful to their bugs. The guards and catalog are not
changed; the test writer/reviewer routing is under STATUS's Needs a human.

Patch-check record T0 passes: W 40.1 s, C/f 21.1/240 CPU s, Q 4, f 1.02.

## Step 2: R1 and R2 (2026-10-10)

Main `bb512d74` (guard decision and M5-T4's generator fix) merged at
`24db8ca7`, after the rule-5 foreground fast build. T0: W 30.5 s,
C/f 44.9/240 s, Q 4, f 1.00; merge hook: W 28.5 s, C/f 42.0 s.
Separate STATUS reconciliation `c362eb33` removes the answered builder
guard entry and corrects the interrupted run's state. Its T0 and hook:
W 12.3/11.9 s, C/f 11.5/11.4 s, Q 4, f 1.00.

The operator stopped the earlier jobs-2 quick run during its controls:
no mutant ran and no verdict was stored. All 91 ids still need acceptance.
At session start M5-mutdeep-f2's last commit was `099aaea3`; during this
step the architect committed interim rule `d7a71d1e`. Its decision allows
one invocation over all 91 at jobs 1. That is this session's route: every
invocation runs sequentially, no two Java patches overlap. The acceptance
must print zero memoized entries; any unexpected memo verdict is a stop.

R1 wraps fixture-unit extraction at the existing three reason-code catches.
`PipelineFailures` checks the whole cause chain for node stops, Errors,
UncheckedIOException, InterruptedException and cycles before formatting the
root cause. Its innermost `achates.` frame includes the method name, including
`<init>` for a constructor; line separators in the message become spaces.
Generated chunks have the same runtime-failure handling, continue extracting
other chunks and return a failure before any execution. `extract`, `check`
and `lean` retain their command-level handling.

R2 reads only the structured internal-error payload's class and frame.
The JVM's own assignability test decides whether the recorded class is a
RuntimeException (without initializing it); unknown classes, nonruntime
roots and nontrusted frames are F4. The runner also reads installed jar
metadata for types absent from its own classpath: the own module has a private
LimitException and lift has a private WorldFailure. The stand-in self-test
uses a separate jar whose RuntimeException initializer would throw an Error,
and proves that class initialization is never run. Dump and suite checks
both reject F3/F4. A rebuilt control's dump is checked before its suites and
before the mutant pool starts. Suites require a summary or a structured
part error, and stack-trace words do not select a catching oracle.

The prior 63 successful fixture dumps stand: R1 preserves the successful
pipeline and the three reason-coded outputs byte for byte. Only an unexpected
runtime exception changes to internal-error, and none of those 63 had one.
R2 changes classification, not dump bytes. The 38 older patches and the two
failed dumps are checked on this tree before any quick mutant runs.

Component acceptance: `./gradlew :frontend:cli:test --console=plain` passed,
including fast and gate-tagged tests (BUILD SUCCESSFUL, 2 m 9 s). The runner's
`bin/achates mutate --self-test` passed: W 5.266 s, user 7.010 s, system
0.364 s, exit 0. Stand-ins cover both emitted Flow and constructor Heap
frames, F2 at dump/suite, F3 at dump/generated suite, Error-root F4,
nontrusted/nonruntime roots, a bare stack trace, and an internal-error control.
The CLI tests also exercise fatal wrapped machine failures and node stops,
a cycle, and successful units collected/written beside a failed one.

R1/R2 checkpoint `ef154012`: T0 W 135.8 s, C/f 180.9/240 CPU s,
Q 4, f 1.00, exit 0; hook W 33.7 s, C/f 42.7 s, exit 0. The wall time
alone is not the budget judgement. No budget or limit changed.

Final runner self-test after metadata loading and the stricter part-line
grammar: all checks pass, W 3.206 s, user 6.387 s, system 0.231 s, exit 0.
The grammar requires a unit path before its line/code, so the message of a
stack trace cannot masquerade as a part error.

The generated path buffers its unit errors until all chunks finish, as the
fixture path already does. Thus an F4 that aborts a later chunk cannot leave
an earlier F1/F2 line in a command that failed fatally. No output is judged
until the extraction phase completes. Metadata checkpoint `c414ad75`: T0
W 51.1 s, C/f 55.0/240 s; hook W 12.8 s, C/f 11.6 s, Q 4, f 1.00.

Final CLI acceptance after buffering generated errors: BUILD SUCCESSFUL,
W 168.438 s (2m 48s in Gradle), exit 0. Fast and gate-tagged tests pass.
Shell user/system 1.446/0.151 s excludes the Gradle daemon's CPU.

The generated-error checkpoint's first T0 was ended by its wall limit on the
busy host, before any commit: W 180.1/180 s, C/f 101.4/240 CPU s, Q 4,
f 1.00, host load 28.33. Gradle fast tests were still making progress (a
Lake/clang compilation at the last process inspection); only that step was
ended, at W 173.6 s. Content hashing and AchatesExec finished ok. No failing
assertion or comparison was reported. The commit command did not run. As
CLAUDE.md requires for T0, wait for low 1-minute load and retry unchanged.

## Step 2 continuation under M5-F3b-order (2026-10-10)

The generated-error T0 retry did pass before the operator stopped the session:
launch load 7.86, W 92.2 s, C/f 107.7/240 CPU s; hook W 12.8 s,
C/f 12.0 s, committed `658576bb`. This restores the session's uncommitted
STATUS correction. R1 and R2 are committed in `ef154012`, `c414ad75`
and `658576bb`.

Merged main `8cfa31d4` at `39fba146`. The merge brings plans and notes only;
no product source, fixture, patch or tool changes. Rule-5 foreground prebuild
passes. Merge T0: W 13.3 s, C/f 12.3/240 s; hook W 12.7 s,
C/f 12.0 s, Q 4, f 1.00. `git diff main -- STATUS.md` was inspected:
the differences are this branch's F3b records, not restored unrelated waiting
or task lines. Separate status reconciliation `167fe7ac` replaces the stale
quick-run plan and restores the completed T0/commit facts. Its T0 W 11.8 s,
C/f 12.3/240 s; hook W 12.4 s, C/f 11.8 s, all pass.

The operator stopped the prior check after 19 rows (17 older entries and
the two F2 entries). Its time file is empty and no exit was captured, so
that partial output is not acceptance. Preserved in ignored build output
as `m5-f3b-check-patches.interrupted.log` and `.interrupted.time`.
The continuation launches the full 40-patch check once on `167fe7ac`,
in one foreground blocking shell command, with `JAVA_TOOL_OPTIONS=-Xmx1g`.
An initial timing wrapper failed before launching Achates because this image
has no `/usr/bin/time`; Bash's built-in `time` records the actual invocation.

Decision "M5-F3b-order" supersedes the earlier planned quick acceptance in
this note. No mutant suite runs on M5-F3b. Its acceptance is the CLI test,
self-test, 40-patch check, one gate and reviewer step. The two F2 entries
at quick and all 91 new entries belong to M5-T6a, after the reviewer's set
and this branch merge. The preceding 63 dump checks stand for this builder
step; M5-T6a's rows check all patches on its own record tree.

The full check completes: **40/40 apply, compile and change parts, exit 0**,
W 985.296 s, user 2120.370 s, system 200.529 s. Its selected ids exactly
equal its output ids. No stale, compile failure, F3 or F4 occurred and no
patch needed repair. The two expected F2 rows are `own` plants stopped by
`emit`: writer-pass has 3 parts at `Flow.refuseFrozenWrite`; allocation-root
has 39 at `Heap.<init>`. Each row quotes the root `IllegalStateException`,
frame and message. Full output and environment: `docs/runs/M5.md`,
"M5-F3b — builder step 2 continuation under M5-F3b-order".

Fresh continuation self-test: all checks pass, W 2.824 s, user 6.020 s,
system 0.260 s, exit 0. Main's merge changed no CLI source, so the final
prior-session CLI acceptance (fast and gateTest, W 168.438 s, exit 0)
stands on this tree. The single gate follows these completed acceptances.

The single gate **fails at review/M3-T18**, not over CPU budget:
W 770.3/1800 s, C/f 2346.3/2400 CPU s, Q 4, f 1.00, exit 2.
Its text checker reports missing independent pins for all 65 new Java
patches: 65 changed-line pins and 65 file/count pins, 130 failures.
The other 92 recorded step rows pass; no review cap/limit failure.
Quick differential 14,122/14,122, evidence 12,168/12,168, conformance
125/125 and all goldens pass. Six review sets have no recorded row after
that failure; the run record names them. No gate exception or retry.

This is the planned patch review's prerequisite, outside the builder's
allowlist (`tests/fixtures/review`). No pin, reader, guard or comparison
is weakened. `docs/reviews/M5-F3b.md` requests each new patch's review,
R1/R2 and both F2 dump rows, stating the failed gate explicitly.
The continuation stops at this blocker, leaving M5-F3b in Tasks in
progress; completion/merge awaits the reviewer step and operator's route.

Final foreground T0 passes before the record commit: W 11.4/180 s,
C/f 11.7/240 CPU s, Q 4, f 1.00, exit 0; normal hook enabled.
No product or patch changed in this continuation. No push.

## Round 2: F1–F3 patch repair (2026-10-10)

Start: reviewer `5763adc8`, round 1 rejected. Read each of the three
unchanged catalog entries and its finding before editing. Only those three
patch files change; the catalog, product sources, reviewer sets/pins and
the other 62 patches stay byte-identical to the starting commit.

F1 now collects every GETSTATIC owner/name/descriptor from the fixed run
before any constant extraction. API inspection: `Lifter.candidates` fixes
the run using prepared entries and, when requested, `Calls.sites` and
`declared` for the closure. It previously called `Refusal.reasons` during
that discovery, which can extract a batch through `ExtractedConstants`.
The patch defers that same refusal scan until discovery finishes, passes
the run's methods to `world.constants.requested`, and restricts each D's
sorted extraction keys to that set. It keeps one `ConstantExtraction.read`
and one shared value walk for the whole requested batch. Thus two requested
fields sharing an array still refuse; sharing with an unrequested field is
the only missed sharing. Closure selection, D1–D3, the loader, value walk
and final record pruning keep their existing checks. The patch now touches
scratch `Lifter.java` as well as `ExtractedConstants.java`; the earlier
per-field implementation and mapping above are historical and superseded.

F2 changes the two object tests to exact equality with ASM's
`Type.getObjectType("java/lang/Object")`. `TypeAnalysis.mergeTypes` uses
that type for a merge of differing primitive arrays. Other object-class
operands keep the existing `UNKNOWN_EXTERNAL` result. Null and the six
primitive-array descriptors retain the existing handling.

F3 binds a dropped, resolved reference result to `scope.fresh("wb")` and
writes that result back to the source. A call with a target retains its
existing binder; dropped scalar results and unresolved heap paths retain
their existing behavior. The erroneous source update remains the catalog's
plant, while the dropped reference result no longer introduces a Lean hole.

No mutant suite or gate is run in this repair session, as the person's
scoped brief requires. Reviewer round 2 supplies the three pins and runs
its sets; the operator's merge gate follows. The previous failed gate
remains a failed historical prerequisite, not an accepted gate.

The single focused foreground check passes, exit 0: all three apply and
compile, changed **0/0/13** (F1/F2/F3), W **115.913 s**, user **249.747 s**,
system **23.453 s**. F1's prior changed 3 was the excessive cross-requested-
field sharing bug; it now changes zero active fixture parts. No waiting
fixture was included. Full three rows in `docs/runs/M5.md`, "M5-F3b —
round-2 repair of F1–F3". Reviewer probes and the dropped-result Lean build
remain for reviewer round 2, with no independent pins changed here.

Repair-record foreground T0 passes: W 88.0/180 s, C/f 114.5/240 CPU s,
Q 4, f 1.00, exit 0. No check fails; wall over 60 s is within the fixed
CPU share. The normal hook remains enabled for the commit.
