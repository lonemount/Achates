# M5-mutdeep-f2 builder checkpoint

Started 2026-10-11 from round 8's approval `f5945b4d`, with main after f6
already merged at `b759dfc0`. The operator reserved the timed slot for C1;
this checkpoint runs only the runner self-test, module tests and T0. No gate,
deep acceptance, load wait or review request.

## MC7's javac and rule R

`RunCatalog.plant` reads source bytes and classpath jar entries before starting
javac. Its forwarding file manager gives javac in-memory sources, classpath
entries and class outputs. Standard source, processor and class paths are
empty; annotation processing is disabled. The platform remains `--release 21`
from the running JDK's runtime image. Only the runner writes the replacement
jar; it keeps the original non-class entries and replaces all class entries.

The diagnostic key reader uses `Module.getResourceAsStream` on
`jdk.compiler`'s `com/sun/tools/javac/resources/compiler.class`, with no module
export option. Modified UTF-8 constants are read by `DataInputStream.readUTF`;
long/double constants take two pool slots. Null, truncated, unknown-tag,
wrong-magic and keyless bundles fail with an `IOException`, never an empty
family. Rule R is copied from round 7's form, including splitting at both
periods and hyphens. It finds 99 of 660 keys on this image. W (48) and N (17)
are copied verbatim from the architect's `Keys7.java` and checked against both
the actual keys and rule R's result. The runner caches the family once.

The refusal reader rejects any input-family diagnostic of any kind, even at
a source position. A refusal needs an error or warning positioned in an
in-memory plant source, and no unpositioned error except javac's own
`compiler.err.warnings.and.werror`. A jar/source read failure throws before
javac. The self-test checks real unresolved-name and Werror refusals,
memory-only dependencies, a deleted jar after its initial read, resource
preservation and no `.class` output on disk; it also plants every input-family
key as ERROR, WARNING, MANDATORY_WARNING and NOTE.

This piece does not yet establish MC5's snapshot. Source and archive reads
still start from main's planting path, and archives are read per plant. The
snapshot work must move the initial archive read into phase A and share the
immutable bytes once per run. No statement here treats the full form as done.

Validation: `bin/achates mutate --self-test` exits 0, all checks pass.
`./gradlew :frontend:cli:test :frontend:verify:test :frontend:fixture:test --console=plain`
passes, BUILD SUCCESSFUL in 49 s (103 tasks, 3 executed, 4 from cache).
Foreground `make t0` passes: W 10.4/180 s, C/f 13.0/240 CPU s,
Q 4/1, f 1.00; all steps ok. Acceptance, gate and review stay pending
until the operator has the slot.

## MC3 proposal, reverted after the key audit

The proposed layered-store code and tests are retained, uncompiled, in
`m5-mutdeep-f2-layered-store.patch`. They are not the implementation on this
branch. The proposal added upper/lower stores, `sub(name)`, upper-only writes,
directory-valued compile entries with unchanged keys and representation,
alias/overlap guards, CLI options and generated-source store propagation.

Tests covered lower hits without creating an upper directory, upper
precedence, upper-only writes, named sub-stores, directory entries, unreadable
upper entries, aliases, and an actual generated compile read below. Changing
the source stored its new compile only above and kept the lower class bytes.
The proposal passed CLI/verify/fixture module tests in 2m 7s; its final alias
guard passed a verify-module rerun in 5 s. After the first extraction-key
audit, its refusal guards and regression passed the three-module command in
1m 51s (99 tasks, 7 executed). The runner self-test also passed.

The later whole-jar audit below means the proposed API cannot be kept under
the approved no-key-change rule. Every MC3 source/test/build-file change was
reverted for that reason. The patch is evidence for the architect, not a
candidate to apply without resolving the question. No hash comparison or
hashed-class list was changed.

## Stopping point

This is a partial checkpoint. MC1/MC2, MC4, MC5's snapshot/roots/launch and
environment classes, MC6's hidden build/check commands, MC7's closing-line
and typed-count integration, all MC3 implementation, and the runner's lower-store wiring remain.
Jars must move to one immutable phase-A reading. All real-mutant acceptance
lines, the final table-C command measurements, gate, deep acceptance and
review request remain unrun. The task stays in progress and the interim rule
stays in force. The architect's questions below have no invented workaround.

## Architect question: MC3 store code versus unchanged result keys

`frontend/conformance/.../Hashes.code` hashes an anchor's entire code source:
every file of its directory, or every entry of its jar. It does not hash only
the named class. `Diff.toolHash` includes `achates.verify.InputGenerator`, so
changing `MemoCache` changes the verify jar and the differential's tool hash,
even with `Diff.java` and `InputGenerator.java` untouched. This defeats the
form's requirement that MC1 read C1's existing differential results by their
same keys. MC3's new store API therefore changes those keys.

Separately, `ExtractionMemo.OWN_CLASSES` includes `ExtractionMemo.class`.
Its raw-path reconstruction loses the lower layer; changing that to `sub`
changes the self-hashed class and extraction keys. The original constructor
is retained too. Please specify a route satisfying these constraints, or
amend the no-key-change requirement. No class was excluded or given an old
hash. The active runner has no lower-store route and no new MC3 verdict.

Two T0s before the final key audit reached the wall-clock limit. The first:
W180.5, C/f559.6/240 CPU s, Q4, f1, host load 5.47; Gradle ok W137.0,
all goldens equal, smoke ended at W25.1/C62.5. The unchanged retry: W180.1,
C/f612.2/240, Q4, f1, host load 7.18; Gradle memoized, all goldens equal,
smoke ended at W168.9/C593.0. No completed step failed. These do not count
as a passing T0. No load wait, resource change or hook bypass.

Two more T0s on the proposed code, with the extraction refusal guards, also
reached the limit: W180.5, C/f411.1/240, f1, Q4, load 7.44 (Gradle W66.9,
smoke W101.3/C303.1); unchanged retry W180.1, C/f614.4/240, f1, Q4,
load 6.81 (Gradle memoized, smoke W168.8/C595.2). All completed steps passed
and all 1,884 IRs/manifests and 9,732 Lean modules matched. These failed T0s
remain recorded; none was accepted as a pass. The whole-jar key conflict was
then found and the proposed MC3 code reverted. The reversion fixes the form
violation; it is not a change of test selection, hook inputs or comparisons.

## Architect question: MC4 completion events versus unchanged result keys

The approved form requires an operation's/method's `--mutation-rows` line as
each completes, and explicitly says no result key moves. Main's
`frontend/diff/.../Diff.java` runs methods privately and returns collected
results through `run`; `frontend/conformance/.../Harness.java` does the same
for operations. `Diff`'s `toolHash` includes `Diff.class`, and `Harness`'s
`harnessCode` includes `Harness.class`. Adding a completion callback to those
classes changes their bytes and result keys. Neither exposes a completion
listener today. The CLI currently emits `MutationRows` only after `run`
returns.

Please specify how MC4's completion events should be obtained while keeping
those hashes unchanged, or explicitly amend that constraint. No callback,
hash exception, parsing of partial results, or removal of a hashed class has
been improvised. MC4 remains unimplemented; the existing elapsed command
limits return harness errors on expiration and cannot produce catches.

## Final checkpoint validation

The active MC7 implementation is commit `169aa206`; its commit hook passes
T0 too (W9.1, C/f10.9/240, Q4, f1). After the conflicting MC3 code was
reverted, final foreground T0 passes: W11.6/180, C/f14.6/240 CPU s, Q4,
f1, every step ok. The installed CLI is restored to its original modules;
no live CLI/fixture/verify source change remains. Only the RunCatalog javac
piece is implemented, with its self-test and original three-module test pass.
The proposed patch remains an explicit uncompiled artifact for the architect.
The task is still in progress; gate, deep acceptance and review request wait.

## 2026-10-12 continuation: MC3

The operator's latest instruction is checkpoint only, and authorizes MC3 after
round 9 while holding conformance progress on F18. `LayeredStore` is a new CLI
file system. `CommandStore` supplies its root to conformance, diff, evidence,
and fixtures build/golden; each unchanged cache derives sub-stores by resolve.
The plain root without a lower option keeps the old cache/environment rules.
No hashed module, hashed CLI nest, build file or result-key expression changes.
The runner's lower-store arguments remain to be wired with MC5's owners.

Tests use the install modules' unchanged MemoCache and CompileCache through
all named sub-stores (including near-miss and top-level JVM entries), check
cross-store misses, first-writer semantics, directory-valued compile restore,
and upper-only mutations. Lower names, kinds, sizes, modification times and
bytes stay identical. Root aliases/overlap are refused. An upper file shadows
a lower directory; only NoSuchFileException permits read fallback, so an
upper access failure cannot silently read a lower result.

API inspection: the pinned JDK's CopyMoveHelper.copyToForeignTarget first
acquires the source's PosixFileAttributeView, then reads its attributes through
Files.readAttributes. Mirroring a parent while acquiring that view created
empty upper compile entries on a restore. Views now acquire without mutation;
a proxy forwards every method and mirrors a parent only on a mutating method.
The view still targets upper exclusively. The readAttributes provider method
continues to select upper or lower. The test caught and retained this behavior
without changing the requirement. A separate size assertion was corrected to
Long (BasicFileAttributes.size's type).

Focused LayeredStoreTest: 3/3 pass, `:frontend:cli:test --tests
achates.cli.LayeredStoreTest -x :frontend:cli:gateTest`, nice 19, 1 s final
Gradle run. The first unrestricted targeted command also ran the module's
gateTest dependency (finished), and failed the two assertions above; the
focused retries took 2, 1 and 1 s. CLI's full module command and runner
self-test follow the remaining checkpoint pieces. No gate, deep, K comparison
with main's install, acceptance or reviewer request.

MC3 commit `49cc60ab`: first hook T0 completed all checks but exceeded CPU,
W105.0/180 s, C/f266.1/240 s, Q4, f1.00. Unchanged foreground retry passed,
W97.4/180, C/f115.8/240, Q4, f1.00 (smoke W79.9/C100.0), every step ok.
Neither budget, hook nor selection changed, and no load wait.

## MC4: differential and evidence progress only

`ProgressSides` is a new CLI top-level class. All seven Sides methods forward
to the same overload of the delegate with the same arguments; returned objects
and thrown exceptions are unchanged. `jvm`, `model`, `objectInput` and
`endUnit` emit `mutation-progress` after completion or throw, in finally.
Close delegates without progress. DiffCommand and EvidenceCommand select it
only for --mutation-rows. EvidenceJudge emits a separate `mutation-judged`
record immediately after appending each Judged object, followed by a progress
line; its key-building expressions, witness results and kept bytes are untouched.
The judged record is escaped unit/id/Judged data; MC2 must compare that and
the summary and must ignore progress records. Standard output is unchanged.

F18 is held: ConformanceCommand's pool/progress and RunCatalog's conformance
limit are unchanged. Lake forwarding and RunCatalog's differential/evidence
progress limit still follow in their own pieces. ProgressSidesTest checks all
seven methods including their default overloads, exact return objects, the
same exception instance, and ordering for success and throw. EvidenceCommandTest
checks real judging emits one record/progress line with the same stdout/exit.
Focused CLI tests pass (8 s Gradle, nice 19); full CLI tests remain a final
checkpoint validation. No key proof is claimed from sources or K (a)-(c).

MC4 commit `0eadb1c9`: first hook reached the wall limit during smoke after
all prior steps passed (W180.2, C/f202.7/S240, Q4/f1, host-load9.72). The
unchanged retry passed, W96.6, C/f115.2/S240 (smoke W79.0/C99.7). No load
wait, budget change or hook bypass.

## MC6: hidden operations and runner build

`mutation-tool` is a hidden CLI command with exactly build and --check.
Build calls LeanBuild's existing refusal classifier; check accepts exit 0
with no error, or exit 1 with each recognized error positioned in its own
module. Unknown/global errors, other modules and signal/limit exits are L2.
Each judged operation emits its own final mutation-close record. Refused
builds include the failed module names. Launch/read failures emit failed/2;
interruptions throw and emit no closing record. RunCatalog still needs to
route its builds/checks to this command as part of MC5/MC7 integration.

LeanBuild forwards each merged complete line live and retains the original
UTF-8 log, including CRLF and a final partial line. Existing failure messages,
prepare's executable/registry and library targets stay the same. A typed
Failure holds the same message with L1/L2, exit and full log beside it.
ConformanceCommand now builds the runner through LeanBuild and passes an
empty buildCommand to Harness, keeping cases, JDK, seed, limits, jobs, runner
and every key value as before. Runner L1 gives fail/1 with zero units, and L2
error/2; neither can be a catch. Its pool/progress/command limit remain held
on F18. Diff/evidence pack-exit integration is blocked as below.

Focused MutationToolCommandTest, LeanBuildFailureTest and CommandLoadingTest
pass (9 s Gradle, nice 19). The first compile identified a missing
serialVersionUID on the new typed exception; added it, without weakening
-Werror. Tests cover live line ordering at every fragmented byte, unchanged
raw log, module-specific check errors, unknown/global errors, signal exits,
closing fields and failed-module names, and existing command loading.

## Architect question: MC6/MC7 typed differential error provenance

The form requires closing counts from each method's failure type, never its
message words (round 6 table S, MC7; Diff ERROR is the code's only with
LeanBuild L1). `Diff.runMethod` catches Exception and calls
MethodResult.error(name, methodId, String.valueOf(e.getMessage()))
(frontend/diff/src/main/java/achates/diff/Diff.java:203-209).
`MethodResult` retains status/note but no Throwable or kind. `Unit.prepared`
caches an exception; the CLI's prepare callback knows the unit, but not the
current method. One unit can have a pin/input error for one method and a
pack L1 for another, so a unit-level L1 mark cannot classify every ERROR.
An exact message match also is not typed provenance: unrelated failures can
carry the same text. Re-running prepare after an ERROR changes work and
still does not say which failure produced that method.

Diff, MethodResult and Unit are in the diff jar that result keys hash whole.
Changing that API would require a hashed byte, forbidden in this session.
The builder stops the typed-error/pack-exit rule and keeps no new verdict
from it. Please give a permitted association of a method result with its
original preparation failure type, or amend the constraint/closing rule.
No method ERROR has been relabelled, no message-word classifier added and
no key or stored result changed. MC6's hidden operations/runner and MC4's
public Sides seam do not solve this missing provenance.

MC6 commit `4cc8a584`: hook's first T0 completed all prior checks and reached
its limit in smoke (W180.1, C/f199.7/S240, Q4, f1.02, host-load8.78).
Unchanged retry PASS: W95.5, C/f99.6/S240, Q4, f1.15; smoke W78.3/C99.9.
No load wait or budget/resource change.

## MC5: frozen-input and cold-root primitives, not integrated

RunCatalog now has separately tested primitives for the snapshot/root part.
`freezeInputs` receives the phase-A listing and install-relative path. It opens
source components through Linux SecureDirectoryStream with NOFOLLOW_LINKS,
copies regular files with their bytes and executable bit, rejects listed
directories, links and other kinds, omits deleted listed files, validates the
copies, freezes them, then hashes every file's relative name, bytes and
executable bit. Hashes depend on the copies, not their locations. A daemon
worker has a byte-progress watchdog with the unchanged 60 s idle constant;
blocked opens produce no byte. Parent/link failures name the source path.
`frozenRoot` copies only frozen lean/, checks no .lake and empty manifest
packages, creates empty build/, links other top-level frozen inputs and
rejects copied text naming the phase-A forbidden references. Those references
are passed as strings: it does not re-read the checkout's real path later.

These helpers do not run production mutation commands, move result keys,
or claim MC5 complete. Production phase-A listing/source-digest/capability
checks, the launch/environment classes, owners/plant/archive sharing,
equivalence root, splice and per-mutant layout still need integration.
That integration and MC1/MC2 wait for a usable MC7 judgement boundary;
the current runner/interim rule are retained. No artificial control or
stand-in result is passed as acceptance.

Runner self-test passes after the helper changes. Added stand-in cases:
stable snapshot digest across locations; checkout edit/ignored output/deleted
file; cold root/empty build; links into frozen input; two roots' independent
writes; external-reference and seeded-build refusals; listed-byte,
install-byte and executable-bit digest changes; listed file/directory and
parent/installation links rejected; read-only mode bits; and the byte watchdog
with its test clock advanced to the same 60 s (no production limit change).
The first compile caught a missing test helper; added the IOException-only
helper and reran. All prior javac/rule-R and runner checks still pass.
FIFO/socket/capability probes and two java-patch plants are not claimed;
production capability guard and remaining MC5 cases are still pending.

MC5 primitives commit `e91b586a`: hook T0 PASS first attempt, W55.4/180,
C/f82.5/S240, Q4/f1, all checks ok. The new primitives have no production
caller; the existing mutation/interim route is unchanged.

## MC7: fatal pipeline I/O, independent of the blocked counts

PipelineFailures.root now treats IOException anywhere in the cause chain
as fatal, beside Error/UncheckedIOException/InterruptedException/cycles.
It rethrows a runtime wrapper unchanged or wraps a checked failure with its
original cause; internal() also aborts before formatting a part line. The
same ordinary product root remains readable. No hashed nest changes and no
failure is memoized by GoldenIr; this rule reaches no new kept verdict.
Focused PipelineFailuresTest passes (2 s Gradle, nice 19), covering direct
I/O, a wrapped unreadable-classpath I/O, internal formatting, ordinary roots,
cycles and the existing fatal kinds. Fixed a test method's missing return
type on the first compile. MC7's javac piece still stands; closing-line
integration and typed method counts remain stopped on the architect question.

MC7 I/O commit `308e1b85`: hook T0 PASS first attempt, W78.9/180,
C/f173.4/S240, Q4/f1, every step ok.

MC3 final inspection: directory unions and parent mirroring now use explicit
readAttributes, catching only NoSuchFileException. Files.isDirectory's false
on an attribute-read failure could have suppressed a lower listing, leaving
an incomplete compile restore. Such a failure must propagate as the harness's.
The same-file read also accepts an ordinary lower path and distinguishes it
from an upper shadow. Existing LayeredStoreTest with those identity checks
passes (10 s Gradle, nice 19); lower contents remain unchanged. No key-building
expression or stored value changes. Full CLI module validation follows.

MC3 correction commit `26a71b5d`: first hook ended the module stage at the
wall limit on the busy host (W187.8, C/f121.1/S240, Q4/f1, host-load35.91);
no assertion failure was reported. Unchanged retry PASS W109.7/180,
C/f173.8/S240, Q4/f1, all checks ok.

MC5 root-guard inspection: substring matching an empty packages array could
accept a duplicate or malformed manifest. The unintegrated helper now accepts
only the pinned manifest's closed scalar shape, with packages present once
and empty; duplicate/unknown fields, escaped or unsupported location values,
nonempty packages and malformed data are refused. Version/name scalar forms
and .lake locations match the pinned 1.2.0 manifest. Future unknown schema
fails closed, never imports a package. Additional self-test cases exercise the
actual shape and each rejection, without editing a pinned manifest.
Final runner self-test PASS: nice 19, shell time W9.014 s, U27.484/S0.820.
/usr/bin/time is absent from this image (exit 127 before starting anything);
timing used bash's builtin time instead. No production snapshot route enabled.

## Final continuation checkpoint (2026-10-12)

Implementation ends at `681541f7`, with seven per-rule commits this session.
The manifest-guard commit's hook passes T0 first attempt: W49.7/180,
C/f77.6/S240, Q4/f1, all steps ok. The final low-priority foreground module
command `./gradlew :frontend:cli:test --console=plain` passes, W69.344 s;
Gradle BUILD SUCCESSFUL in 1m9s, 94 tasks, one executed and 93 up to date.
CLI gateTest ran; fast test reused the passing hook's results. XML records:
299 fast + 14 gate-tagged module tests, 0 failures, 0 errors, 0 skipped.
Shell U1.274/S0.137 measures the wrapper, not Gradle's daemon/container CPU;
no CPU-budget claim is drawn from it. Final runner self-test passed above.

Built: MC3's layered file system/options, MC4's Sides/evidence records,
MC6's hidden operations/conformance runner build/live Lake output,
MC5's tested frozen-copy/digest/cold-root primitives (not production wiring),
and MC7's fatal pipeline I/O beside the original javac piece.
Remaining: MC1/MC2 controls and stand-ins; MC5's production launch/source
digest/capability/environment/owners/snapshot/plant/archive/equivalence/splice
integration and its remaining self-tests; RunCatalog's lower/progress wiring;
generated dump; MC6 pack exits and MC7 closing/count protocol.
Conformance pool/progress and its limit remain as main on F18.

Architect questions left: F17's actual unchanged-key proof/measurement and
the person's choice about round 10 (do not rely on K(a)-(c)); F18's exact
conformance progress sentence; and the new MC6/MC7 typed method-error
association recorded above and in STATUS. No type provenance was guessed
from message words, and no forbidden API or hashed byte was edited.
The result-key expressions, startup/per-call limits, selected units/cases/JDK,
model/registry and kept-byte expressions in the edited CLI classes were left
as they were; source inspection is not the missing key proof.

The session-only source audit (`24270726...HEAD`) changes only RunCatalog,
CLI src, this note and STATUS. The earlier architect/reviewer records after
f708fc3c remain theirs. No trusted module, other module, build file, Lean,
fixture or seven forbidden CLI nests changed in this continuation.
No gate, deep line, real-mutant acceptance, comparison with main's install,
review request, Done move or push. The task and interim rule remain in progress.

## Round-10 checkpoint continuation: MC5 launch (2026-10-12)

The operator authorizes only decision round 10 item 7's Now list; F19–F21
hold K(d) and its control-line check, and the conformance pool/progress and
differential recorder/counts/pack exits stay deferred. No gate, acceptance,
K run or review request in this checkpoint.

MutateCommand now refuses production calls outside this checkout's installed
CLI jar. It reads RunCatalog once, copies those bytes into a fresh mode-0700
launch directory, makes its empty cp directory, runs with that working
directory and clears the environment to E_L. Store and toolchains are resolved
by the caller and passed explicitly alongside the source digest. ELAN_HOME's
empty value falls back to HOME as elan does; neither set refuses before launch.
Self-test is the install-check exception and receives --root explicitly, since
its working directory is now private too. Cleanup removes both copy and cp.
RunCatalog validates E_L, PATH's value, working directory, cp, launcher VM
arguments, digest syntax and explicit store/toolchains on production calls.
The snapshot digest comparison is still the next integration step, not claimed
here. No result-key field/default/keep decision changed.

Focused MutateCommandTest: 9 tests, zero failures/errors/skips, nice 19,
foreground Gradle (XML timestamp 2026-10-12T02:44:30, test time 11.83 s).
The source-launcher's measured VM argument remains --add-modules=ALL-DEFAULT;
its own guard tests reject an absent digest, extra JVM argument, foreign
working directory/PATH and inherited variables. Final self-test/module checks
follow later pieces. T0 must pass before this checkpoint commit.

Launch checkpoint foreground T0 PASS: W76.3/180 s, C/f174.5/240 CPU s,
Q4/1, f1.00, all steps ok. Wall above 60 s stays within CPU share.

## MC4 command streams and differential/evidence idle limit

RunCatalog's command capture now keeps stdout and stderr separately, retaining
their exact bytes and combining them only for the existing detail/row readers.
An I/O failure in either pipe propagates as IOException instead of becoming
empty output. The watchdog uses the same command-limit constants, measured
from the last complete stderr mutation-progress line for diff and evidence.
Rows, summaries, stdout and incomplete lines give no progress. Other commands
keep their start limit. A Lake-job mode is present for the forthcoming hidden
build integration. Timeout and interruption kill descendants and the process;
a pipe held after the leader exits is also subject to the watchdog.

Self-test PASS (nice 19, foreground). Added deterministic-clock cases for a
progressing command beyond its start limit, a stalled command at the same
60-second limit, no-progress commands, Lake jobs versus diagnostics, fragmented
CRLF bytes, incomplete lines and pipe I/O failure; a Java stand-in checks real
stdout/stderr separation. Conformance progress and the differential counts
remain deferred. Command environments are not yet E_D; their production wiring
follows snapshot/owner integration. No result key/default/keep decision changed.
Launch commit 3b7a7588's hook T0 PASS: W9.2, C/f11.0/S240, Q4/f1.

## MC7 closing reader and MC6 hidden builds

Production command results carry separate stdout/stderr and a captured marker.
The suite reader authorizes only the single final stdout mutation-close record:
matching command/process exit, nonnegative integral counts, suite totals equal
to pass+fail+error, positive units for pass/fail/dumped, fail>=1 and error=0
for fail. Missing, duplicate, stderr-only, trailing-text, mismatched, empty,
overflowed and error records give a harness error. The existing two-field
Result constructor is for synthetic prior self-test data, not process capture;
its old summary checks remain as historical tests. Newly captured commands
cannot fall back to those summaries. Thus diff/evidence, whose closing/count
rules are deferred, cannot currently authorize a production verdict.

Conformance's report adds its own last stdout closing line only with
--mutation-rows, counting PASS/FAIL/ERROR from OpResult.Status and excluding
NO_CASE. Its exit is unchanged, including zero-result exit 0 with closing error.
Its pool, records' order, case/JDK selection and keys are unchanged. Dump adds
its closing record after writing every active fixture/compiler unit. Generated
programs still need to join the dump in MC2's piece.

The runner's replace-def root build, proofs builds and equivalence build/check
now run mutation-tool, not Lake/Lean directly. Build success/refusal must have
the hidden operation's closing pair; equivalence additionally checks its axioms.
Build limits remain 900/1800 s, and Lake jobs reset the idle watchdog. Root,
owner and E_D wiring remains the next piece; this is not MC5 completion.

Focused CLI ConformanceCommandTest, MutationToolCommandTest and MutationRowsTest
PASS, Gradle 4 s at nice 19. Runner self-test PASS. Closing self-test cases
exercise each suite's valid pass/fail, wrong exit/command/counts, zero units,
stdout after closing, duplicate, stderr-only, timeout, malformed decimals and
hidden build/check/dump pairs. No differential recorder/counts/pack exits,
conformance pool/progress or control-line check was added.
Progress commit f27db46b's hook T0 PASS: W50.5, C/f80.1/S240, Q4/f1.

## MC5 production snapshot, owners and roots

Phase A now checks CAP_DAC_OVERRIDE, lists and reads HEAD in E_L, then freezes
the listed tree and install before parsing the catalog/cases or checking the
install. Its snapshot's RunCatalog digest must equal the launch's digest;
catalog and splice must be listed relative paths. The first post-snapshot
command checks the frozen install in the new control root. The pinned Lake is
found by elan's directory naming and checked there once. Reports reuse phase
A's HEAD/version; RunCatalog's original checkout field is used only in phase A
and the splice comparison/write. Verdict/control stamps use the frozen digest,
including install bytes and executable bits; this intentionally changes the
mutation memo, not any suite/extraction key.

Each runtime/rewrite/Java mutant is under m/<id>, with its own cold root,
store, environment, plant and output. The Java suites no longer share jp-root
or jp-cache. All roots use frozenRoot. Fixture builds go to shared/fixtures,
validated and frozen before use. Java plants use secure copies, check the
patch's actual changed paths against its headers, compile from memory, and
replace their own install jar. Install archives are read into memory once in
phase A for javac and resource preservation. Selected unpatched plants/dumps
are frozen before workers. The equivalence root is separate, built before
workers when needed and frozen; a check's module lives in its mutant owner.

Every process clears inheritance. Environment names must be E_L, E_G or E_D;
E_D has the pinned PATH/JDK and only its owner's empty directories, read-only
elan directory, git ceiling and store. Mutants get --cache-below S2 explicitly;
control commands use S2 and their default jobs. Conformance retains its start
limit, with pool/progress deferred. Evidence's profile argument remains the
existing tier argument. No default/result-key/keep expression changed.

Splice compares the checkout's record bytes with the snapshot and on change
writes the section beside the report and exits 2. ExecutorService's close
joins workers before frozen inputs are removed. Cleanup restores directory
write permission only once their readers have ended, skipping symlink targets.

Runner self-test PASS. New cases cover exact owner/environment names and
values, separate empty directories, read-only elan, forbidden JVM/cache
variables, E_G's fixed configuration, capability refusal, changed/new/gone
plant paths, and a real Java stand-in's cwd/arguments in E_D. Existing snapshot,
manifest, javac and launcher cases pass. One old self-test expected a missing
patch source to be stale; updated to MC7's table: only git's two positioned
'does not apply' forms are stale, a missing source is a harness error.
MC1/MC2's full smoke comparison/key presence/generated dump still follows;
this checkpoint does not claim them complete or run production acceptance.
Closing/build commit 2a008b63's hook T0 PASS: W76.7, C/f174.9/S240, Q4/f1.

## MC1/MC2 control and stand-in integration

Controls are now one frozen CLI command per suite/profile, using S2 and default
jobs, including Java-patch selections. Java unpatched rebuilds serve MC2, not
separate full-profile controls. Before workers, each selected component's dump
must equal the frozen CLI's names and bytes, then its plant/dump is frozen.
One cold runtime/rewrite stand-in and one cold Java-patch stand-in (the first
selected PATCH_COMPONENTS component) run their suite kinds at smoke, from a
new store with no lower layer. They compare MC1's smoke closing counts and
ordered row records, or evidence's judged records and summary, ignoring progress
and timings. Every regular stored key produced by a stand-in must exist in S2
after MC1. A failed/different/missing-record/missing-key result stops with exit 2.
The differential/evidence closing rules are still held, so these production
paths currently fail closed when those commands lack their closing records.
No full-profile production control or acceptance was run.

Dump now includes the differential's generated seed set. GeneratedDump reads
DiffCommand's existing picocli defaults, uses unchanged GenRun, compiler/chunk
selection, DiffUnits.generatedIds and GoldenIr.generated, and writes each
chunk's IR, manifest and modules (trusted refusals as .error, machine I/O fatal).
No default, key expression or keep decision changes, and no hashed nest is
edited. Generated packages are dumped without building Lean. The old fixture
summary remains; the final dumped count includes both selections.

Focused FixturesCommandTest + GeneratedDumpTest PASS (Gradle 14 s, nice 19).
The new 3-program/2-program-chunk case compares dump modules and manifest ids
with real DiffUnits-generated units under every seed compiler. An initial run
found SourceSet requires its output's parent to exist; fixed by making/cleaning
the class directory exactly as DiffUnits does. Original dump tests pass with
the full default seed set (11 s final standalone command). Runner self-test
PASS after adding stand-in cases: equal rows despite progress/new timing bytes,
changed rows/exit, missing records/key, changed generated dump and judged method.
A test's stripTrailing had removed the closing record's final empty field;
its expected value now reads a line, preserving the tab as the real reader does.
MC5 commit 6ad82d4f's hook T0 PASS: W75.8, C/f175.9/S240, Q4/f1.

## MC7 evidence counts, independent of the held recorder

EvidenceJudge now retains an identity set of checks known to be the harness's,
from the existing typed/null outcomes: absent differential, no witness,
MonitorRun.failure, missing Seen/zero activations and unknown kind. A completed
observing witness with a disagreement remains the code's, as do manifest/SR1/SR2
and differential FAIL/NOT_MODELED. A harness failure dominates a manifest
problem on the same method. The returned Check/Judged fields are unchanged;
run's key builder, storable decision, write and read are untouched. No cached
failure is newly kept or relabelled in its stored bytes.

EvidenceCommand's mutation-close counts these judged methods only when it can
classify them without round 10 item 3. Any differential ERROR remains DEFERRED,
with no closing record and no mutation verdict, pending the operator's word.
Plain exits and ordinary output remain the same. Tests cover passing checks,
manifest failure, missing differential, completed shared/copied disagreement
versus missing activation, and a differential ERROR whose words say L1 still
being deferred. Focused EvidenceCommandTest + EvidenceJudgeTest PASS (4 s
Gradle, nice 19); existing expected-file bytes and witness memo counts pass.

**Architect question:** table S says that an expected artifact that differs,
is missing or is stale with no failed method, and a resolver failure, are the
harness's. MC7's counted units are judged methods. The expected-file comparison
can fail with every Judged method PASS; the resolver can produce FixtureError
without any Judged method for that selector. Their records provide no method
identity for a failed-unit count. Please specify a command/error unit, an error
judgement with zero failed-method count, or an attribution rule. These paths
currently return their original exit with no closing record, authorizing no
verdict. No synthetic count, string classifier, changed comparison or key/keep
change was invented. Recorded under STATUS's Needs a human.

MC1/MC2 commit 39fbc689: first hook T0 reached its wall limit beside the busy
host (load 11.34), after module tests passed: W180.1, C/f214.3/S240, Q4/f1,
lint ended at its remaining 0.9 s. Unchanged immediate retry PASS W15.9,
C/f12.5/S240, Q4/f1 (module test memo hit). No load wait, limit change or bypass.

## MC5/MC7 source boundaries and table C

Self-test parses and analyzes RunCatalog with the pinned javac's public
JavacTask/Trees API, on an in-memory source with empty class/source/processor
paths and -proc:none. Resolved symbols distinguish the checkout field from
local stand-in variables and ProcessBuilder/Process/Runtime/System from quoted
Java snippets. The only whole-environment read is in checkLaunch, exactly once;
process construction/start/environment/exitValue stay in run; Runtime.exec is
forbidden; the checkout field is read only by phaseA and the exact splice
resolve in execute. Added source plants for each violation and a quoted-text
negative case. No class file is generated by this analysis.

The process factory now recognizes table C's command families and requires
their E_L/E_G/E_D class before starting. Git listing/HEAD and self-test programs
cannot start after the frozen input exists. Unknown commands cannot start.
Self-test checks every family without running a tier or control-line check.
Self-test itself now captures and validates the launch environment too, so its
E_L children retain the caller's LANG/LC_* values. Digest/store/toolchain
requirements remain production-only; private cwd/cp/VM arguments still hold.
The real owner stand-in prints its complete environment, cwd and literal args.
It caught a bug: run merged launch locale names into a supplied E_D map. Fixed
by using a supplied class's exact map and by constructing E_G explicitly from
E_L plus its two constants. Production E_D already contained every launch
locale, so no production value/default/key/keep decision changes.

Added a real Unix-domain socket kind refusal using JDK NIO, no external tool,
and command-reader RuntimeException/Error propagation alongside IOException.
Initial source plants replaced their own quoted anchor as well as the method;
changed to replace the first declaration only. The source guard then caught
an extra getenv(name) in the launch method; it now checks the required single
whole-map read, as the form states. All source plants are rejected.

Final standalone runner self-test PASS (nice 19). Full CLI module command
`:frontend:cli:test --console=plain` PASS, BUILD SUCCESSFUL in 1m. Its initial
run (2m5s) passed gateTest but failed only the new exact-environment self-test
among 304 fast tests; the exact-map correction above fixes it. Final fast
suite is rerun; gateTest is up to date from that passing module step. No gate,
K command, acceptance, control-line check or review request was run.
Evidence commit ee4d2e5d's hook T0 PASS: W84.0, C/f197.8/S240, Q4/f1.

## Final Now-only checkpoint

The final audit includes Lake job lines forwarded by diff/evidence's own
LeanBuild, beside mutation-progress, in their existing idle limits. A completing
pack build is progress too; a test uses the same 60 s constant and clock to
check it. Patch/proof JVM reads are cached once per frozen entry; hashing,
plant headers and proof checking reuse the same bytes with strict UTF-8 text
conversion. Self-test reads remain fresh when no frozen snapshot exists.
These affect no suite default, result-key value, stored bytes or keep decision.

Final runner self-test PASS. Full CLI module XML: **304 fast + 14 gate-tagged**
tests, 0 failures, errors or skipped. The full module command passed before
the final runner-only correction; that correction's runner self-test and
foreground T0 pass. Final T0: W72.2/180 s, C/f114.9/240 CPU s, Q4/f1, every
step ok. Source/table-C commit cba56d37's hook: W10.1, C/f12.3/S240, Q4/f1.
No limit, selection, input count, CPU quota/share or probe constant changed.

This remains in Tasks in progress. Built in this session: MC1/MC2/MC5's wiring,
MC6's hidden-command builds, MC7's independent closing/count paths, runner
lower/progress wiring and expanded self-test cases. Runtime acceptance is not
claimed: Diff's recorder/counts/pack exits and conformance's pool/progress still
wait for the operator, and K(d)/its control-line check wait for F19–F21's choice.
Evidence artifact/resolver counts without a failed-method identity are the new
architect question above; their paths give no closing record/verdict. Some
adversarial snapshot/plant/equivalence/splice cases still need coverage. The
actual K, gate, acceptance and review happen later, in the operator's order.
No hashed module/nest, default or suite keep policy was changed, but source
scope is not the missing key measurement. No acceptance, K run, make gate,
deep run, review request or push was performed.

## Round-11 Now-only continuation: conformance (2026-10-12)

Resumed checkpoint 6728c6ec with plan/review records through e0c7b097.
The operator authorizes conformance's pool/progress, the identity recorder with
counts/pack exits, and remaining MC5 self-tests only. F22/F23 and the listing,
control-line check, KeepCode11 and evidence artifact/resolver closing remain
held. No main merge, gate, acceptance, K run or review request this session.

ConformanceCommand uses Harness.runOperation/runVectors with the same daemon
pool size, submission/collection order, exception cause and shutdownNow as
Harness.run. Worker finally blocks emit one mutation-progress line only with
--mutation-rows; MutationRows.conformance still writes ordered records once
collection ends. RunCatalog conformance now uses its existing SUITE idle
watchdog at the unchanged 1,800 seconds, including forwarded Lake job lines.
No case/config/key/default/store/keep expression changed. Focused tests force
later operations/vectors to finish before the first, verify daemon workers,
ordered row records, progress on throw with the original cause and quiet mode.
Focused ConformanceCommandTest PASS (Gradle 9 s, nice 19); standalone runner
self-test PASS. T0/hook results follow in the checkpoint record.
Conformance piece foreground T0 PASS: W80.2/180 s, C/f209.7/S240 CPU s,
Q4/f1.00; every step ok (smoke affected). No gate or acceptance.
Conformance commit 65be409b's hook T0 PASS: W9.8/C11.2/S240, Q4/f1.

## MC7 differential identity recorder and MC6 pack exits

DiffUnits wraps the fixture pack's Once body and every generated chunk's
prepare in its per-command PreparationFailures recorder. It records only
LeanBuild.Failure's message object in a synchronized IdentityHashMap with the
existing Failure.kind, then rethrows the same exception. A result matches only
when ERROR and its note is that same object. The two prepare sites, Unit's
exception cache and Diff's String.valueOf(e.getMessage()) are unchanged apart
from the decorator; no strings are parsed and no failure field is copied.

DiffCommand's closing counts PASS, FAIL/NOT_MODELED and recorded L1 as code
outcomes, every other ERROR as harness error. Mixed failures close error.
EvidenceCommand gives its DiffUnits recorder to EvidenceJudge, whose diff+monitor
metadata now counts recorded L1 as fail and other ERROR as error; its known
harness checks still dominate. Both commands return exit 2 on a recorded L2
result, with or without --mutation-rows; ordinary exits/output remain the same.
Artifact/resolver closing and witness read/computed counts remain held. No
key builder, stored bytes, storable decision or hashed nest changed.

Focused DiffPreparationTest/EvidenceJudgeTest/EvidenceCommandTest PASS
(Gradle 5 s, then 3 s after expanded evidence cases, nice 19). Cases cover
same exception/repeated Unit failure across methods/units, equal-text distinct
exceptions and notes, errors before prepare, no side calls, each differential
status and counts, L2 with/without rows, successful prepare identity and the
original InterruptedException. Evidence tests retain identical Judged checks
and harness dominance. The targeted gate-tagged module test (not make gate)
builds a real invalid pack via LeanBuild.prepare against the pinned library:
L1's two scalar methods count fail, the same unit's earlier array-shape error
counts error, and the exact closing records agree. PASS, Gradle 2 s, test 0.738 s.
Recorder piece first foreground T0: every check ok, all 14,157 smoke methods
pass and memoized, W114.5/180, C/f304.5/S240, Q4/f1.00, over CPU budget.
Immediate unchanged retry passes; the exact timing is recorded next. No load
wait, scope/limit/input/resource change or hook bypass.
total ok wall=36.6 budget=60 limit=180.0 C=103.5 f=1.00 judged=103.5 Q=4/1 S=240.0
Recorder commit 49ede9dc's hook T0 PASS: W36.6/C103.2/S240, Q4/f1.

## MC5 snapshot history, frozen writes and splice checks

Expanded the runner self-test with a private git repository committed before
the snapshot, committed after it and reset --hard to its earlier HEAD. Frozen
bytes stay identical throughout; ignored Lean writes do not appear in a newly
made command root. Git is the existing self-test row in E_G, with reset invoked
through git -c gc.auto=0. Added an ignored symbolic-link parent, an install
socket and shared-fixtures link refusal. An actual Java stand-in fails to write
read-only shared input (AccessDeniedException, exit 2), and MC2 rejects it.

Extracted the existing splice statements into spliceRecord, preserving their
order, bytes comparison, destination and separate report path. Self-tests
exercise unchanged and concurrently changed records: other sections are kept;
a changed checkout record stays untouched and the new section is saved beside
the report with SPLICE_CHANGED. No verdict/key/default/keep change. Standalone
runner self-test PASS twice, including the real read-only write after expansion.
Parallel plants/equivalence and blocked-open adversaries follow separately.
total ok wall=80.5 budget=60 limit=180.0 C=120.2 f=1.00 judged=120.2 Q=4/1 S=240.0 (wall over the budget)
Snapshot/splice commit d1643af6's hook T0 PASS: W10.6/C11.5/S240, Q4/f1.

## MC5 parallel plants and equivalence stand-ins

The self-test now starts two workers together on the production plant and
cold-root paths. A tiny own-module stand-in is patched to two different
constants inside a private git worktree; each result owns its source, root,
install and distinct compiled class bytes. Frozen source/install bytes stay
identical. It uses the existing C12 memory javac and E_D git apply row.

Two workers then call production equivalent against a single frozen shared
root. The hidden-command stand-in records exactly the module it read in the
mutant's own directory, refuses a real attempt to write shared input, and gives
the checked/axiom records that this plumbing consumes. Each private module is
its expected source; shared bytes/modes stay unchanged. A proof added to the
checkout afterward stays absent in the frozen tree, under "no proof", and its
survivor returns unchanged without making an owner. These are plumbing checks,
not a real Lean equality proof or a production mutation acceptance.

All globals/cache maps are restored after joined workers, before cleanup.
Standalone self-test PASS after correcting a missing qualified ZIP type and
the test's patch directory to the production mutation/patches name. The checks
also exercise patching inside a git worktree via the existing git ceiling.
No default, keep decision, command environment/key value or hashed byte changes.
total ok wall=81.8 budget=60 limit=180.0 C=124.9 f=1.00 judged=124.9 Q=4/1 S=240.0 (wall over the budget)
Parallel-owner commit cc549bca's hook T0 PASS: W9.2/C11.0/S240, Q4/f1.

## MC5 blocked opens, FIFO kinds and remaining source/owner guards

The self-test invokes the real secure-copy function through a secure-directory
stand-in that lets lstat and mode reads finish, then blocks the channel open on
a JDK Pipe. Advancing its byte clock to the same fixed 60 seconds proves the
watchdog throws, cancels the worker, leaves no output file and joins the stand-in
before removal. ByteProgress now retains the current source path for the error
message; setting the path never resets the byte clock. SNAPSHOT_NO_PROGRESS
names the blocked path. This is a deterministic stalled-open stand-in, not a
measurement of native named-FIFO interruption.

SnapshotFifoTest compiles this worktree's RunCatalog with Java 21 into a private
module-test directory and invokes its unchanged filesystem boundaries through
a platform-parent class loader. The test setup alone uses /usr/bin/mkfifo;
RunCatalog starts no new table-C command. Real named FIFOs in a listing, install
and shared fixtures are rejected with SNAPSHOT_KIND and their paths without
being opened. Focused module test PASS (Gradle 4 s). The listed/install/shared
paths are all temporary; no repository fixture is edited.

Also added an untracked repository-kind refusal, shared/control/standin ids
remaining under m/, explicit S5 attach-command refusals and an attach-API source
plant. The existing SHA-256 launch-source comparison is factored unchanged into
requireSourceDigest so the self-test checks changed snapshot source against the
original launcher digest. Matching bytes still pass. This does not enumerate
control lines, build a listing, run K or alter any suite key/keep decision.
Final standalone runner self-test PASS after these additions.
total ok wall=71.8 budget=60 limit=180.0 C=120.7 f=1.00 judged=120.7 Q=4/1 S=240.0 (wall over the budget)
Blocked-open/FIFO code commit 4254d465's hook T0 PASS:
W10.1/C11.3/S240, Q4/f1.

## Final round-11 Now-only checkpoint

All five pieces are committed: 65be409b (conformance), 49ede9dc (recorder/counts/
L2 exits), d1643af6 (history/splice), cc549bca (parallel plants/equivalence) and
4254d465 (blocked opens/FIFO/source/owner guards). No hashed nest, other module,
build file, trusted/fixture/Lean path, governance file or scripts/gate.sh was
changed in this session. No default, suite key expression, stored-result bytes,
keep policy, budget/share/limit or input-set constant changed. This source scope
is not K or an unchanged-key proof; none was run.

Standalone self-test PASS. Full foreground nice-19 CLI module command:
`./gradlew :frontend:cli:test --console=plain`, BUILD SUCCESSFUL in 1m11s,
90 tasks (1 executed, 89 up to date). Gate-tagged module tests ran; fast results
are the full passing suite from T0's hook. XML totals: **310 fast + 15 gate-tagged**,
zero failures/errors/skips. The gate-tagged command is not make gate. The real
refused pack, cold library concurrency and existing generated/run model tests
pass. Full T1 scoped output/timings are in docs/runs/M5.md.

No new architect blocker. Remaining questions are the review's F22 (K(d)'s
complete command coverage, including review and affected routes) and F23 (a
measured evidence witness read/computed count); the choice stays with the person
and any new form with the architect. RunCatalog listing/control-line check,
KeepCode11, evidence artifact/resolver closing and K(d)/acceptance evidence-count
work are held, even where the reviewer found them sound. No work on those pieces
was slipped into this continuation. After C1's deep run, the operator owns the
main merge/cold T0 and authorized K/acceptance/gate/review order. No acceptance,
K run, main merge, make gate, deep or review request was run. Task remains in
progress and the interim rule holds. Ending this session before 23:45 UTC with
all work committed; never pushed.
Final record-only foreground T0 PASS: W10.0/C11.2/S240, Q4/f1.00;
every step ok. The final record commit uses the normal hook again.
