# M5-mutdeep-f2 step 1, new host (2026-10-13)

Resumed the round-11 implementation at a893329d through the consolidated
round-18 brief at 6abda4a7. Main e9e38f2b supplies the C1-host decision.
Assigned execution: Intel Core i5-13600K, CPUs 0,2,4,6, nproc 4;
the unchanged 1906 ms probe gives raw CPU judgement on this machine.

## Main merge

The only conflict is mutation/RunCatalog.java. Main's M5-F3b-f2 preflight
adds check-planting, one-per-path and a one-suite rewrite overload. The
merged preflight retains those checks and uses f2's frozen shared fixtures,
MC2 preparation/dumps, private m/<id>/root and hidden mutation-tool build.
It starts no checkout command after phase A and no direct Lake build.
Both the captured closing-line judgement and main's internal-failure
refusal remain. The javac input-family self-tests remain intact.

Read git diff main -- STATUS.md and main's deletions since the merge base.
Main's removed open PLAN static-read question is not resurrected: its
closed entry remains. No waiting fixture line is restored. No separate
STATUS cleanup is needed.

Required foreground post-merge command:
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
PASS, exit 0. T0 and the merge hook results follow.

The operator has supplied item 16's K5a default: build both round 11's
smoke and round 12's tier line sets. This settles implementation scope
without selecting only one approved form.

The merge commit is 3469ea68. Its normal hook T0 PASS:
W10.0/180 s, C/f18.3/240 CPU s, Q4/1, f1.00.

## Item 1: command listing

`bin/achates mutate --list-commands` starts the copied source launcher,
which starts no child, freezes no inputs and creates no mutation owner.
It reads the catalog and case-operation names and prints JSON records:
role, id, suite, environment, words, plant_options. Each command is a
list of words, preserving spaces inside an argument. Its environment is
E_D for all listed suite/build/dump commands. No phase-A git, version
check, patch application or equivalence command is labelled a suite.

The live conformance, diff, patchSuite, buildFixtures, dump and hiddenBuild
methods use the same pure argument builders as the listing. Control and
MC2 lower layers are absent; mutant suite/dump lower paths use <below>.
Explicit jobs are preserved. Rewrites carry their own marked options and
<report>; no default selector, seed or generated-program count is added.
The listing includes all selected mutant forms; K0 has not yet been built
to choose the first entry of each form. A self-test invocation lists no
suite command and returns an empty listing.

Executed on the assigned four fast cores:

- quick/all listing: exit 0, 702 JSON rows, no stderr;
- deep/all listing: exit 0, 466 JSON rows, no stderr;
- self-test listing: exit 0, empty stdout and stderr;
- proof-only listing: exit 0, the two rows reproduced below;
- standalone runner self-test: exit 0, all checks pass, including P28's
  two control-kind comparisons and the real proof command;
- MutationCommandListingTest: PASS, 1 test, 0 failures/errors/skips,
  JUnit wall 0.644 s. It compiles the real runner into a platform-parent
  loader and calls the production command methods against an executable
  argument-printing stand-in. Actual child vectors match the listing's
  builders for both owner types, implicit/explicit jobs, rewrites, both
  patch suites, stop/no-stop, waiting/no-waiting, dumps and proof builds.

The listing tests use temporary inputs only. None is mutation acceptance,
a proof of unchanged keys, or K's measured comparison.

## Stop before item 2: the required proof line

Item 15 explicitly includes rt-exn-arith-chain's proof build in Lambda_R.
Item 2 says every suite command matches a gate line for the same suite,
after only its named harness/plant removals and ops/profile differences.
The proof-only listing produced:

```json
{"role":"control","id":"","suite":"proofs","environment":"E_D","words":["<cli>","mutation-tool","--root","<root>","AchatesProof.Runtime"],"plant_options":[]}
{"role":"mutant","id":"rt-exn-arith-chain","suite":"proofs","environment":"E_D","words":["<cli>","mutation-tool","--root","<root>","AchatesProof.Runtime"],"plant_options":[]}
```

These are the real proof commands: proofs -> hiddenBuild -> buildCommand.
After the allowed --root removal the command is mutation-tool
AchatesProof.Runtime. The gate source has no mutation-tool command; its
proof command is env -C lean lake build AchatesExec AchatesProof
conformance. That is L, not a matching CLI suite line. Round 16's P47
examples exercise conformance/diff/evidence only. Round 11's decision,
item 3, and the consolidated item 2 contain no proof-suite exception.

Recorded under STATUS.md Needs a human, as the brief requires. The
architect must specify an exception for this first check while retaining
the proof line in K(d), or supply an approved matching rule. No proof was
removed/renamed, no comparison relaxed, no gate or hashed byte changed.
The universal check is not implemented with an inferred exception.
Items 2–19, K, overlay pass, acceptance, gate, route comparison and the
review request are pending. No Done claim or push. The existing step-0
review remains approved; no builder review is requested for partial work.

Pre-merge-commit foreground T0 PASS: W13.9/180 s, C/f21.7/240 CPU s,
Q4/1, f1.00. All nine check rows pass; 4,221 selected smoke methods,
190,569 rows, zero failures/errors/mismatches, all 4,221 memoized.

Full foreground CLI module test command:
./gradlew :frontend:cli:test --console=plain
PASS: BUILD SUCCESSFUL in 46s; 94 tasks, 1 executed, 93 up-to-date.
XML totals: 314 fast + 15 gate-tagged, zero failures/errors/skips.
The new child-argument test's full-run JUnit wall is 0.480 s (focused
run 0.644 s). Shell elapsed 46.485 s, client U+S 0.778 s; the latter
excludes the Gradle daemon/workers and is not a tier CPU judgement.

Item-1 foreground T0 PASS: W88.7/180 s, C/f49.9/240 CPU s,
Q4/1, f1.00, every check row ok. Wall above 60 s is within the CPU
share; no cancellation or wall-limit end. The normal hook runs again
for the stage commit. No whole gate was run.

Item-1 implementation committed as de0d1fdd. Its normal pre-commit
T0 PASS: W4.3/180 s, C/f5.0/240 CPU s, Q4/1, f1.00, every row ok.
The working tree was clean after this commit. This final record-only
update makes the top STATUS checkpoint current and records that hook.

## Item 2 continuation: word-vector component

The architect answered at 87a1d7f5. Implemented the P47 matcher on lists
of whole words, with only the named harness/plant options stripped, and
the amendment's exact nonkeeping forms recognized before matching.
Every other row goes through the closed suite comparison. Malformed
valued options and an empty gate listing stop. No source-text parsing or
shell rendering is used by the matcher. Exclusion counts are returned
per form for the live check's record.

`ACHATES_NO_REBUILD=1 bin/achates mutate --self-test` passes on NEW's
assigned CPUs 0,2,4,6. Cases include all quick/deep catalog commands
against P27/P47's example suite vectors (585/349 checked; 1 fixture
build, 108 dumps and 8 proof builds excluded at each tier), the five
near-option words and the amendment's eight near forms, missing values
and a missing gate listing. These examples verify the component; they
are not a measurement of the gate's live listing. The production
`controlLines` consumer takes that listing as word vectors; connecting
its producer (consolidated item 15) remains pending. Item 2 is not
claimed complete. No item 3 change, K, acceptance or gate yet.

Stage foreground T0 PASS: W37.5/180 s, C/f62.3/240 CPU s,
Q4/1, f1.00, every row ok; nothing affected for the smoke differential.

The component stage is committed at 88a1366f. Its normal hook T0 PASS:
W4.3/180 s, C/f5.0/240 CPU s, Q4/1, f1.00, every row ok.

## Item 3: artifact and selector errors

`EvidenceCommand` now includes each failing artifact, when no judged
method failed, as one harness error unit beside its judged-method
counts. Resolver errors each add a unit as well. Missing current-
milestone artifacts remain listed, not failing. GoldenIr's preparation
validates selectors before the judge runs, so its early `found.errors`
path also closes with `error` and one unit per reported error. The
runner already treats an error closing line as a harness error, never
a kept verdict; control/stand-in failure exits the mutation run with 2.
No EvidenceJudge keep method, cache key, stored result or fixture changed.

Cases: a differing artifact, a stale artifact, a missing older artifact,
a listed missing current artifact, a failed judged method, a valid but
unresolved method selector, and plain-output stability. A `none`
judgment also asserts the absence of differential/witness cache entries.
The focused EvidenceCommandTest run passes (11 tests); the full
foreground CLI module run passes, 316 fast + 15 gate-tagged tests,
zero failures/errors/skips. Gradle BUILD SUCCESSFUL in 1m8s;
shell elapsed 68.437 s, client U+S 0.789 s. The client CPU excludes
the Gradle daemon/workers and is not a tier CPU judgement.

Machine: NEW wy-home-dual, Intel Core i5-13600K, assigned CPUs 0,2,4,6,
nproc 4. The old committed probe remains unchanged, judgement f1.00.

## Stop before item 4: evidence's units are not its cached results

Consolidated items 4 and 17 / decision round 15 row 47b require the
per-result hit records to be counted against MC7's closing units and
every unit to be shown read. MC7 evidence counts judged methods; the
allowed hit records are differential MethodResults and witness
MonitorRun.Results. `EvidenceJudge.check("none")` directly returns
Check.PASS; it invokes neither result-producing target. A reject has
no ACCEPT differential unit either. A passing `none` method thus has
no result of either permitted type, no result serialization and no
diff/evidence lower read for the required byte match. Counting its
`mutation-judged` report cannot make it shown read under item 4.

This is in the actual F from `m5-mutdeep-f2-r11/selection.txt`:
`tests/fixtures/java/spec/UnsupFloatParam.java`, five methods under
javac and ecj, all REJECT/FLOAT/none. Probe on the installed CLI, whose
item-3 change does not change this passing path, using existing
`build/fixtures` and a fresh private store pair beneath this worktree:

```sh
mkdir -p build/m5-mutdeep-f2-none-probe/above build/m5-mutdeep-f2-none-probe/below
ACHATES_NO_REBUILD=1 bin/achates evidence --root "$PWD" \
  --built "$PWD/build/fixtures" --profile quick --show 2147483647 \
  --mutation-rows --cache "$PWD/build/m5-mutdeep-f2-none-probe/above" \
  --cache-below "$PWD/build/m5-mutdeep-f2-none-probe/below" \
  tests/fixtures/java/spec/UnsupFloatParam.java
cp -a build/m5-mutdeep-f2-none-probe/above/. build/m5-mutdeep-f2-none-probe/below/
mkdir build/m5-mutdeep-f2-none-probe/above2
# Repeat the same evidence command with --cache .../above2.
```

Both runs exit 0 and print:

```text
evidence results: 2 equal to tests/fixtures/expected/evidence, 0 differ or are stale or missing, 0 missing (a fixture of M5, listed)
evidence: 10 method(s) judged, 10 pass, 0 pending, 0 fail, milestone M5, 0 differential result(s) read
mutation-close\tevidence\tpass\t0\t10\t10\t0\t0\t
```

The closing line above uses `\t` to show its actual tab characters.
stderr has ten `mutation-judged` records with Check(kind=none,
status=pass). The first upper contains exactly two extract entries;
those alone were copied below. The second upper is empty. There are
no diff or evidence entries below. Row 47b asks for ten shown-read
result records although there is no differential or witness result.
This small probe is not K(d) or overlay acceptance; it demonstrates
the count mismatch in a required F member without changing it.

The architect must specify evidence's counted universe / relation,
including noncacheable judgments and witnesses shared across methods
or multiple witness kinds on one method. No exemption or fabricated
hit flag is introduced. The approved four-result pass prototype in
Hit15.pass calls an operation, vectors, one differential method and
one witness; it never runs an evidence command or reconciles its MC7
judged-method counts (row 47b was explicitly left to the builder).

Per the brief, stopped here and recorded it under STATUS.md Needs a
human. Item 2's matcher is staged, with its item-15 live-listing
connection pending; item 3 is built. No item-4 bracketing/record change,
items 4–19, K, overlay acceptance, whole gate, route comparison, Done
claim or builder review request. The existing step-0 review is retained.

Item-3 foreground T0 PASS: W34.2/180 s, C/f47.8/240 CPU s,
Q4/1, f1.00, all nine checks ok. The ordinary commit hook runs T0
again. No branch change in the user's conditional trusted/expected/
proof/bridge paths; no incomplete builder review is requested.

## Item 4 continuation: brackets, read bytes and unit associations

Resumed at e29edfe7 with E and C1–C15. The operator authorizes BOTH
forms in K1 and K5a. Assigned execution remains NEW wy-home-dual,
Intel Core i5-13600K, CPUs 0,2,4,6, cgroup quota 400000/100000.

MutationCalls.operation, vectors and differential each invoke their one
target directly inside a MutationHits bracket. EvidenceJudge.bracketRun
does the same for the private witness target, outside M. Inherited
brackets retain their closed state for a late thread. The overlay hashes
the bytes delivered by its read channel, without opening the entry
again; absent opens, upper reads, lower reads and reads outside a bracket
all have records. Seeking or an I/O error prevents a matching digest.

With --mutation-rows, stderr holds mutation-hit (id, bracket, sub-store,
result name, own flag, own serialization SHA256), mutation-read
(bracket, open, relative path, layer, bytes SHA256) and mutation-unit
(suite, unit name, status, result ids). A witness flag is false: its
matching lower evidence read carries it. Unit associations are captured
where checks obtain results, including the shared monitor, both paired
runs and the differential check. None/static-read/manifest-only units
have no results. Selector/artifact harness units have error records.
Every returned differential result is recorded even when no evidence
check names it. Trace.judge applies the one-read-per-result rule and E's
unit reconciliation; this is the component, not the unbuilt K3/pass.

Attacks pass: a forged flag without a read; another bracket, layer,
sub-store or digest; equal-byte results sharing one read; a shared result
carrying three units; one computed paired result; missing result or unit
records; an unused computed result; an error with no result; concurrent
brackets and a late inherited thread. Real Diff's worker pool reads its
own cached MethodResult inside its parent's bracket; a null runtime key
is not shown read. Real Harness operation/vector results and the private
EvidenceJudge witness serialization match their own lower bytes.
Evidence's no-result and selector/artifact cases include unit records.

The focused run first exposed an invalid outcome in the test stand-in;
it was corrected to ValueCodec's own encoding. The corrected focused
suite passes (Gradle 40 s). Full CLI module plus installDist passes
(Gradle 1m10s): 322 fast + 16 gate-tagged, zero failure/error/skip.
Every command runs in the foreground on the assigned CPUs.

Additional bounded verification compiled e9e38f2b's EvidenceJudge in
private build scratch and compared ASM's instructions, constants and
flags for run/read/write against this build: same, all three. No new
lambda was inserted in EvidenceJudge, so run's synthetic call-site name
also stays the same. This is not K(c) acceptance; the full set found by
rule and its shape half remain pending. No hashed nest or module,
fixture, governance file or M instruction was changed.

Item-4 foreground T0 PASS: W50.1/180 s, C/f93.8/240 CPU s, Q4/f1.00,
every check ok; 14,157 methods / 678,126 rows all memoized, no mismatch
or error. The normal hook runs again for this stage commit. K(a)–(d),
the live item-2 check, overlay acceptance, gate and review remain pending.

Item 4 committed at 96a8ed86; normal hook T0 PASS W16.8/C48.7/S240,
Q4/f1.00. No K or gate run.

## Item 5: bracketing declaration

mutation/brackets.tsv is the one declaration, outside the CLI jar.
Four bracket rows name the owners, method names and full descriptors,
each bound to its one target. Class flags, superclass, interface list
and method flags are explicit, for the later shape check. The open and
close rows name MutationHits' API, also with full descriptors. Descriptors
were read with the pinned JDK's javap from the item-4 classes. The flags
are 48 (final/super) for each owner, 8 (static) for MutationCalls' three
methods and 2 (private) for EvidenceJudge.bracketRun. The bytecode
reference/binding/API and shape checks and their plants are items 7/12,
not claimed built by writing this declaration. No jar resource is added.

Item-5 foreground T0 PASS W4.7/C5.5/S240, Q4/f1.00. Its normal hook
runs again for the declaration stage commit. Item 6 is next.

Item 5 committed at 0e3ae5bc; normal hook T0 PASS W4.3/C5.0/S240,
Q4/f1.00. Correction: its foreground T0 was W4.8/C5.7/S240 (the
preceding paragraph rounded from the wrong reading; these are the log's
actual numbers).

## Item 6: the one Java reader and shared class-file reader

mutation/ClassFiles.java is Java 21 only, with no dependency on a
checkout source or Python. Its nests entry point takes the CLI jar and
the declared list, reads OWN_CLASSES' constants and every nestHash
reference from compiled code, and compares with mutation/nests.txt's
seven names. The shared structural parser follows constant-pool members,
handles, dynamic constants and bootstrap arguments; decodes modified
UTF8 strictly; folds Synthetic attributes into flags; reads nest members,
interfaces, permitted subclasses, methods and instructions; refuses
native methods, non-65.0 classes and non-ASCII member/class names. Jars
require a manifest and unique entry names. Missing/malformed inputs stop
with exit 2 and a STOP line. Unknown attributes remain ignorable, including
repeated unknown attributes, as the class-file format permits.

Installed CLI read: exit 0, nests: DocumentDerivation ExtractionMemo
GoldenIr Lifting NearMissCommand NodeFailures PackagePlan. Cases pass:
wrong declared list; an extra ConformanceCommand constant call; nestHash
through a handle; a missing jar or manifest; invalid/overlong modified
UTF8; malformed bytecode; version 66 or preview 65; native method; a
Synthetic attribute without ACC_SYNTHETIC. A source comment changes no
reader result. Focused MutationClassFilesTest PASS (two cases; Gradle
41 s, including the unchanged gate-tagged tests). Its initial compile
needed qualification of ASM Type to avoid java.lang.reflect.Type.
The listing, K(a) and keep half are future items; none holds another
reader in this stage. This is component validation, not K acceptance.

The shared jar reader also validates every central entry's referenced
local header name (ZIP64 offsets included). java.util.zip.ZipFile alone
does not hold that name; N77's renamed local header now stops, and its
module case passes. This keeps the prototype's stop rather than allowing
Java's central-directory-only read. The final focused run PASS, Gradle
41 s. No Python prototype was run.

Item-6 foreground T0 before local-header validation PASS W35.7/C60.2;
final foreground T0 PASS W35.7/C60.0/S240, Q4/f1.00, all check rows ok.
The normal hook runs again for the reader stage commit.

Item 6 committed ba02599b; normal hook T0 PASS W4.3/C4.9/S240,
Q4/f1.00.

## Item 7: structural listings and their self-test

mutation/References.java uses the shared ClassFiles reader and its one
nests function. Loaded achates jars are identified by jar filename and
binary class names; a renamed CLI, duplicate identity, versioned entry,
manifest attribute/section, wrong entry name, class outside the CLI
package, native/non-65.0 class and malformed UTF8 stop. Target owners
must be final/Object/no-superinterface with one method of each target's
name. The declaration is checked against direct opener/target/closer
instructions, with the bridge/synthetic and exact identity conditions.
R is the target set closed over hashed methods. Flag/type references,
R references, handles/bootstrap arguments, unreached constants and the
distinctive strings are judged by the approved side/call rules.

Installed output: four allowed caller invokes, 21 allowed hashed
references (flags/type constructors included), zero refused; R adds
Harness.run and Harness.lambda$run$1. The typed reflective list has 21
sites. mutation/reflective-sites.tsv declares them; LayeredStore's two
sites are the MC3 provider's attribute-view proxy and its Method.invoke,
not a call into result code. The self-test compares the complete sorted
list and stops on a change. No completeness claim is made for the typed
reflective entry-point list.

RunCatalog's structuralChecks takes a fresh read-only MC5 snapshot of its
check sources/declarations/catalog/case files and the complete install.
It compiles the two Java check units with an empty application/source
path and runs the reader, reference listing and reflective listing via
one structuralCommand starter. Explicit table-C rows CHECK_READER,
CHECK_REFERENCES and CHECK_REFLECTIVE use E_D in a private owner and
record exit/time. The item-2 check now reads mutation/gate-suite-lines.tsv
through that snapshot, by C6/C7: eight whole-word vectors, and prints
exclusion counts per tier. K0's comparison with live routes is pending.

The three module cases pass (Gradle 45 s). Plants cover invoke, handle,
indy/condy, unreached constant, distinctive string, wrong descriptor,
non-target R reference, flag invoke/handle/string; no opener, late opener,
second target/own invoke, bridge, wrong package/nest identity/binding,
nonfinal target owner and missing inputs. These use temporary jars,
never fixture edits. The first test compile exposed that asm-tree is not
on the CLI test compile path; visitors replaced that test dependency,
without changing a build file.

Foreground standalone runner self-test PASS, including the snapshot's
reader/listings and both whole-catalog control-line checks. No check's
trace is claimed yet (item 14); no K(a)–(d), overlay acceptance, gate or
review request yet. Items 8–19 and the ordered acceptance remain.

Item-7 foreground T0 PASS W41.3/180 s, C/f67.6/240 CPU s, Q4/f1.00,
every check row ok. The normal hook runs again for this stage commit.

Item 7 committed 26d35699; normal hook T0 PASS W4.3/C5.0/S240,
Q4/f1.00.

## Item 8: whole-store walker

mutation/StoreWalk.java implements list/empty/gate-memo/same/layout and
an explicit same-times comparison for K4/K5b's named time lines. Every
walk starts at the supplied real-directory root, never descends a link,
records directories and other entry kinds, and hashes regular-file bytes
with streaming reads. Missing roots stop, never look empty. The gate
pattern admits only its named single-line memo records and decimal cost
records under the exact 64-hex / 16-hex paths. The outside-store layout
scan catches memo/compile/gate entries by the exact two-hex plus 64-hex
shape; git's 38-hex loose object is excluded by that shape alone.

The time comparison ignores only millis lines in diff/conformance
result/2 entries and the leading numeric clock line of a conformance
entry. Other bytes, paths and entry kinds remain compared; timestamps
are not part of any walk. The listed-path representation is a raw URI
path: Path.toString would collapse distinct invalid UTF8 Unix names to
the same replacement character. A measured module case using Path.of(URI)
with %FF and a valid U+FFFD filename proves their walk entries remain
distinct (%FF vs %EF%BF%BD), with equal file bytes. This is an API
observation on the pinned JDK, not a rule that excludes a new path shape.

Five focused module cases PASS, Gradle 41 s: root/stray entries,
symlink kinds and no traversal, timestamp independence, missing roots,
gate memo/cost patterns, compile/memo layout, ignored git objects,
explicit store exclusions and only the named time lines masked.
No K's real store was walked and no S2 byte was read by this component
validation. The domain helper is item 9, next. Gate/acceptance pending.

Item-8 foreground T0 PASS W42.1/180 s, C/f68.5/240 CPU s, Q4/f1.00,
every check row ok. The normal hook runs again for this stage commit.

Item 8 committed f6aac82e; normal hook T0 PASS W4.3/C5.0/S240,
Q4/f1.00.

## Item 9 component and stop: missing Gradle inputs

Built NativeDomain.java, DomainProbe.java and DomainLines.java under
mutation/. NativeDomain uses Java 21's preview foreign API to create the
ABI-6-or-later Landlock rules, then execve; no Python, C compiler, JNI
library or CLI jar change. It handles all ABI-1–5 filesystem rights,
TCP bind/connect and ABI-6 abstract-socket/signal scopes; grants reads by
resolved paths with denied ancestors split; writes only the scratch,
optional /tmp and /dev/null as a file. Every descriptor beyond 2 is
closed; 0/1/2 are checked before restriction. Scratch beneath /tmp/S2,
S2 within a write grant, and read-denial/write-grant overlap stop. Native
path pointers preserve Unix bytes by decoding raw URI paths, just as the
walker preserves their identity. The ABI is read, never typed from OLD.

NEW measurements: ABI 6; 38 P38 attempts match the approved outcomes;
read grants 207 in the final manual attempt, one withheld path, one
scratch write grant, one /dev/null file grant. Metadata operations,
UDP/pathname UNIX and SysV IPC remain the not-claimed costs. mq_open
returns EACCES but creates its queue, as P38's actual row says; the
outside driver removes that queue, and SysV resources are removed in
their attempts. /dev/mqueue and /dev/shm empty after the runs. A short
private /tmp pathname socket is removed too: the worktree's long test
path exceeded Linux's sockaddr_un bound. It is not the check's scratch.

Initial probe corrections are retained as failures, not acceptance: the
Java timestamp setter opens the denied file, unlike P38's path syscall;
the probe now uses utimensat. The initial mq_open expectation was wrong;
P38 explicitly expects its refusal with the queue made. That queue was
removed immediately, and the corrected probe models that exact outcome.
The first module setup used JUnit's /tmp scratch and correctly stopped;
its scratch is now beneath build/. No confinement rule or comparison was
loosened. Corrected three module cases PASS (final Gradle 4 s): all 38
attempts, the optional /tmp grant, 14 P44 transfer denials with unchanged
readable/denied bytes, bad standard descriptor and bad scratch roots.

Required small lines run: fixtures list --json (6,494,963 JSON bytes),
gen --seed 1 --count 1 --out <scratch> (6 methods, 4 files), the Lean
proxy --version (4.34.1), jvm-run --heap-check over P38#add(II)I (two
outcomes, exactly one private store entry). They exit 0. The first
fixtures smoke ran in an ungranted ancestor of the denied stand-in and
HotSpot left its cwd in hsperfdata; the private-owner cwd fixes the setup,
without a new grant. The first JVM smoke omitted required --inputs and
exited 2; supplying P38's actual file option passes. These are component
probes, never K(d) or overlay acceptance. Logs:
docs/notes/m5-mutdeep-f2-domain-data/.

**Blocking dependency, discovered before proceeding to item 10.**
frontend/cli/build.gradle.kts declares mutation/RunCatalog.java as the
extra CLI test input (lines 66–69). The new tests compile/read other
mutation sources; the self-test reads their declarations and sources
through its MC5 snapshot. Those are not Gradle task inputs. The gate's
outer tree hash cannot fix Gradle's inner UP-TO-DATE reuse.

Bounded proof: after the successful filtered MutationDomainTest, removed
NativeDomain.descriptors' unused parameter (no behavior change). Its
SHA256 changed from
311d182e62c67c5451e52e63531b23105c7901657b7d97283aa748fd5efda186 to
2ad858718191834de53f1eeb414a6db0c8751559e65ec9fd5b4fe5da4b2cce8b.
The identical foreground Gradle command reports :frontend:cli:test
UP-TO-DATE, 90/90 tasks up-to-date, BUILD SUCCESSFUL in 363 ms. The
actual tests did not consume the changed source. Exact hashes and log
are retained beside the domain records. ClassFiles/References/StoreWalk
and their declarations have the same missing-input issue; catalogue and
case inputs newly read by the self-test also need accounting.

A normal repair declares these inputs in the CLI build file. The task
allows implementation in mutation/ and frontend/cli/src only, and K(b)
holds build files unchanged against main. No named fallback addresses
this conflict. Stopped and wrote it under STATUS Needs a human: an
allowed way to bind these bytes to the test task's key, or an explicit
architect/person change to the protected build-file constraint. No
build file changed, no comparison relaxed, no helper digest substituted
for the missing dependency, no forced rerun treated as the repair.

Item 9's helper/component is built; its full measurements (platform
costs and remaining probe cases) and K integration are incomplete.
Items 10–19, K(a)–(d), overlay/acceptance lines, gate, route comparison
and review request remain pending. Not Done. The existing step-0 review
is retained; no builder review request for this partial work.

Final partial-checkpoint verification: full CLI module PASS, Gradle 38 s,
335 fast + 16 gate-tagged, zero failure/error/skip. This default-filter
run executes the fast suite on the actual checkpoint helper bytes; it
is not claimed as the missing-input repair. Foreground T0 PASS
W4.8/180 s, C/f5.7/240 CPU s, Q4/f1.00, every row ok. The ordinary hook
runs again for the partial checkpoint commit. No gate was run, because
the required K(d)/overlay acceptance order has not been reached.

## Item 9 continuation: platform costs and domain invocation

Continued from 32042724 on NEW wy-home-dual, Intel Core i5-13600K,
CPUs 0,2,4,6, cgroup Q4. I6 permits this work while I3/R1 waits for the
person. No build file changed. Claim commit 8e2844fe, foreground T0
W4.2/C4.9/S240 and normal hook W4.2/C4.8/S240, f1.00.

NativeDomain.command is the common argv builder for the upcoming K0,
K1–K5 and pass starters. It adds no environment or working-directory
choice: the caller supplies those. The helper handles each --deny-read
argument as one Unix path; repeated arguments replace a colon-separated
list, so a colon in a path is preserved. An actual colon path, a second
such path and a symlink alias all refuse reads in the module case.
The grant computation and rights remain unchanged.

DomainPlatform measures the explicitly not-claimed platform behaviour,
using only new private entries, removed after each probe. /cache is ext4,
/tmp overlay. Both allow first-writer hard links and atomic rename of a
complete directory. Both reused the removed entry's inode on the recorded
run (34664474 and 18267938 respectively). No inode is used as identity.
A normal domain JVM makes its own /tmp/hsperfdata_agent/<pid> and removes
it at exit; it removes the probe's own stale numeric-pid entry at start.
SIGKILL leaves its perf file, and the next domain JVM removes it. This
observes only the probe's named files, never scans /tmp or another store.
The old pathname-socket/UDP and IPC outcomes are also reproduced by the
38 P38 attempts, exit 0; the refused mq_open makes its queue and the
outside driver removes that exact queue.

DomainCacheCosts and DomainCompileCosts measure installed MemoCache,
ExtractionMemo and CompileCache APIs from helper classes outside the CLI
jar. Five private metadata changes per kind, inside the domain: file or
directory mode 000 causes a miss or UncheckedIOException (a result whose
file alone is inaccessible is not overwritten); +/-20-day times and an
extended attribute leave the original bytes readable and the entry held.
A denied-store read causes a miss or UncheckedIOException; the write
never changes that store. Compile restore's temp directory is new under
/tmp and removed. No rule, store key or hashed class changed.

Setup failures are retained: the first P38 driver needed its parent made
before it ran; /usr/bin/time is absent in this image, so the measurements
use Bash's TIMEFORMAT; redirecting the domain's stdout to a notes file
outside its write grant correctly stopped at descriptor 1. The corrected
run uses a pipe to the outside recorder, with pipefail; that refusal's
log is stage9-metadata.err, not treated as a passing measurement.

Bash foreground timings (wall, user+system CPU seconds), raw CPU with
no load discount: P38 .463/.873+.074; /cache .040/.059+.006;
/tmp .051/.057+.008; perf .318/.559+.054;
metadata .180/.306+.046; denied readers .152/.282+.030.
Logs: docs/notes/m5-mutdeep-f2-domain-data/stage9-*.

I6's exact forced form ran in the foreground: ./gradlew
:frontend:cli:installDist --console=plain && ./gradlew
:frontend:cli:gateTest --rerun :frontend:cli:test --rerun --console=plain.
PASS, install 1 s, forced tests Gradle 1m20s, zero failures/errors/skips.
This measures the checkpoint's actual helper bytes; it does not repair
Gradle's missing declared inputs. The hook's T0 is not that evidence.
Item 10 next. K0/K1–K5/pass integration and P46's full cases belong to
their starters/walks in items 15–18 and remain pending. No acceptance,
gate, route comparison, Done claim or review request.

## Item 10: K(a)'s component

mutation/KeyCode.java compares every non-CLI jar entry by name/bytes,
including third-party manifests, signatures and versioned entries. The
CLI jar compares the approved hashed binary-name pattern and resources,
with achates-commands.tsv alone excepted. The shared ClassFiles.nests
reader is called on A's compiled CLI with mutation/nests.txt; no source
reader or declaration in the installed jar. Every key nest member that
names its host must be inside the compared pattern. References.load
supplies the loaded-code assumptions; all top-level binary identities
across jars are checked structurally for duplicates.

The first installed A-against-A component run exposed an implementation
error: counting module-info.class as a class identity made ASM's module
descriptors collide. JVMS 21 section 4.1 says ACC_MODULE defines a module,
not a class/interface (https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1).
ClassFiles now shares the constant-pool parser with its binaryName header
reader: a structurally recognized module descriptor has no binary class
identity. Its bytes remain fully compared. No filename-only exclusion,
no third-party class dropped, no duplicate class allowed.

Installed component self-comparison: exit 0, seven declared nests,
38 A jars / 38 B jars, zero differences. This is not acceptance against
the merge base's install; both actual installs and the trace come later.

Inspection also found References.hashed used a broader dollar-prefix
match than the approved slash-free suffix (refs18.py's anchored pattern).
The exact binary-name classifier is now shared in ClassFiles and used
by References and KeyCode. GoldenIr$Nested is hashed; a class beneath
GoldenIr$package/ is a caller, as is other/GoldenIr. This implements the
approved pattern, with no source/jar change on the hashed side.

Four module cases use temporary jars: control, a new caller and the
excepted command resource pass; an added resource, a hashed byte, an
out-of-pattern key nest member, a changed picocli versioned entry and an
added jar are red; missing inputs, no manifest, wrong this_class/entry
name and a duplicated CLI identity stop. Initial forced full CLI module
measurement PASS, Gradle 1m51s (KeyCode's four cases 31.131 s), before
the classifier correction; its corrected-byte forced run is recorded
separately. I6's forced form is used; neither run repairs Gradle inputs.

Corrected-byte forced CLI run PASS, Gradle 2m5s, 340 fast + 16
gate-tagged tests, zero failures/errors/skips. The exact forced form and
whole install/test stdout are stage10-pattern-cli-forced.log. The normal
hook will run T0 again for the item-10 commit. Item 11 next; no actual
base-against-branch K(a), trace, K(d), acceptance, gate or Done claim.

Item-10 foreground T0 PASS W4.8/180 s, C/f5.7/240 CPU s, Q4/f1.00.
Item-9 commit 25e86d30 normal hook PASS W4.3/C5.0/S240, f1.00.

## Item 11: K(b), as approved before I3's answer

mutation/ChangedPaths.java takes exactly one file, the git changed-path
listing, and reads nothing of git or a build file. Its path rule is
kb18.sh's: mutation/, frontend/cli/src/, docs/, plan/, the reviewer's
fixture directory, or STATUS.md. Everything else is named red. Missing
input and every exception stop with exit 2 and STOP. It has no R1
exception enabled. The branch's actual committed changed-path listing
against the merge base passes: K(b): 0 paths outside.

Module case: each approved prefix passes; frontend/cli/build.gradle.kts,
the root/settings build files, gradle.properties, versions.toml, a hashed
module source, scripts/gate.sh and a near-prefix path are each returned
red by name; empty listing passes; missing listing throws IOException.
Forced full CLI measurement, I6's exact form, PASS, Gradle 1m51s,
341 fast + 16 gate-tagged, zero failure/error/skip. Log: stage11-cli-forced.log.
No build file touched. I3's three-argument amendment is still the person's
question and will be built only after the answer. Item 12 next.
Item-10 commit 499721da normal hook PASS W4.3/C5.1/S240, Q4/f1.00.

Item-11 foreground T0 PASS W4.8/180 s, C/f5.7/240 CPU s,
Q4/f1.00, every row ok. The normal hook runs again for its commit.

## Item 12: K(c)'s shape and keep components

mutation/ShapeCode.java compares target owners' flags, superclass,
interfaces and PermittedSubclasses and the target methods' flags and
descriptors with A's. It enforces the final/Object/no-superinterface
condition and one method of each target name, and each bracketing
class/method against mutation/brackets.tsv (bridge or synthetic by flag
or attribute stops). Differences and stops are both printed when both
apply, with E1's stop exit taking precedence.

mutation/KeepCode.java derives M from the CLI jar's classes outside the
one nest reader's set: NEW CacheKey or direct MemoCache.get/put, then
same-class invoked methods transitively. It compares all selected methods
by resolved instruction identities, including the exception table.
ClassFiles shares the constant-pool/instruction reader: resolved typed
constants/bootstrap arguments, instruction indices for branches/handlers,
wide local/iinc operands and normalized ldc widths. Debug source, frames,
line/local names, max-stack and max-locals are not compared (prototype's
instruction rule). No ASM or source-text reader is added to a check.

The one nest reader's body is ClassFiles.NestReader.read, with
ClassFiles.nests its single forwarding entry. Separating its class loading
from the format parser makes use of the reader observable in item 14:
a shape check needs the parser but never loads ClassFiles$NestReader.
There is still one reader, no implementation held by an individual check.

Installed component controls exit 0: shape zero differences/stops;
keep M exactly EvidenceJudge.run/read/write, three A/B methods, zero
differences. These controls do not replace the actual A/B acceptance at
the merge base or the required trace.

Four module cases: actual M and nop red at run's first instruction;
debug-only change and judgment outside M leave M unchanged; class flags,
parent, interfaces and sealed plants red and stop; target method access
red; bracketing access/bridge/Synthetic-attribute plants stop; missing owner
stops; constant-pool indices and ldc widths normalize, with wide local 300
and iinc -300 preserved. The pool-width plant crosses the byte operand's
255 boundary, not a tier's input count or a confidence run.

The first forced module run had one test-setup failure (1m50s): the M
case passed ShapeCode's all-project class map to the CLI-only keep rule,
selecting 38 methods instead of three. The corrected case gives the
CLI jar's classes, exactly as KeepCode.main does; the expected set and
production comparison were not changed. Corrected I6 forced full CLI
measurement PASS, Gradle 2m38s, 345 fast + 16 gate-tagged, zero
failure/error/skip. Logs: stage12-{cli,corrected-cli}-forced.log.

Item-11 commit cf8c31b4 normal hook PASS W4.3/C5.0/S240, Q4/f1.00.
Item 13's self-test crash table next, then the trace/T, K(d), pass and
remaining cases/documents, in order. I3/R1 still waits for the person;
no build file, hashed nest, M method, fixture or gate script changed.

Item-12 foreground T0 PASS W4.9/180 s, C/f5.9/240 CPU s,
Q4/f1.00, every row ok. The normal hook runs again for the stage commit.

## Item 13: E1 and the crash table

The snapshot now includes every built check source (RunCatalog,
ClassFiles, References, ControlCheck, KeyCode, ChangedPaths, ShapeCode,
KeepCode, StoreWalk, NativeDomain). Its helpers compile with empty
application/source paths and Java 21 preview enabled only for the foreign
helper's feature; none enters the CLI jar. Each starter has an explicit
table-C row and E_D environment, working directory and arguments.

Item 2 now runs as mutation/ControlCheck.java in a child process, calling
RunCatalog.commandListingChecks and its actual builders on the supplied
frozen tree. The shared source is compiled once from that snapshot; no
second command builder and no checkout-source read by the check. This
prepares its process for item 14's trace rather than leaving the control
check in the self-test's own JVM.

E1's self-test crash table: 15 missing-input commands, every one exit 2
and STOP (reader, control, K(a), K(b), shape, keep, domain; references'
check and reflective modes; walk list, empty, gate-memo, same, same-times,
layout). The three classifier outcomes are tested, with -1, 124, 126,
127, 128, 137, 143 and 255 all STOP. Every structural result other than
0 is not a pass. Rows 14–17's new checks will join this table as built.

Foreground standalone source-runner self-test PASS; 19 table-C check
starts, four positive and 15 negative, each exit/wall time recorded in
stage13-self-test-final.err. Launcher setup corrections are retained:
relative empty class path refused; absolute class path outside the
launcher's private cwd/cp and a non-E_L environment refused. Corrected
launch runs in build/m5-crash-stage13 with its absolute cp directory and
only PATH=/usr/local/bin:/usr/bin:/bin and LANG=C.UTF-8. Neither launch
rule was relaxed. Full I6 forced CLI measurement PASS, Gradle 1m53s,
345 fast + 16 gate-tagged, zero failure/error/skip; stage13-cli-forced.log.

Item-12 commit f462fce6 normal hook PASS W4.5/C5.1/S240, Q4/f1.00.
Item 14's Java-only tracer and T next, then items 15–19. No build-file
change, actual A/B trace/acceptance, K(d), pass, gate, Done or review request.

Item-13 foreground T0 PASS W4.7/180 s, C/f5.7/240 CPU s,
Q4/f1.00, every row ok. The normal hook runs again for its commit.

## Item 14 partial: traced self-test, T1, and the required stop (2026-10-14)

NEW wy-home-dual, Intel Core i5-13600K, CPUs 0,2,4,6, Q4. Item 13
committed 3b5a1ad1; normal hook T0 W4.4/C5.1/S240, f1.00.
No I3/R1 answer was received; no build file was edited.

NativeTrace.java ports P49's method to Java 21's preview foreign API:
posix_spawn starts a new helper JVM (no fork from a JVM and no Java
ProcessReaper competing for ptrace waits); its main thread requests
PTRACE_TRACEME, stops, installs the x86-64 seccomp filter for open,
openat, openat2, creat, execve and execveat, then execs the target.
PTRACE_GET_SYSCALL_INFO supplies entry/exit data. Fork/vfork/clone/exec
are followed, including the Java main thread's tid change at exec;
child attribution is retained independent of the order of fork/stop
notifications. A check's environment and argv remain the supplied ones.
No C, assembly, Python, JNI library, dependency or CLI JVM flag change.

TraceRecord's strict nine-field rows: pid, worker-marker ancestor, call,
raw flags, raw returned result (negative errno on refusal), absolute-path
URI, actual-path URI, NUL-separated command argv in Base64, exec argv in
Base64. A trace has a versioned header and no missing/malformed/empty
record passes. URI paths preserve Unix name bytes. Successful opens use
the returned descriptor's actual target; failed paths resolve in the
tracee's proc context. Symlinks are resolved before .., /proc/self and
/proc/thread-self use the calling process/thread, and virtual fd links
remain proc handles. NativeDomain.real was corrected to preserve the
same symlink-before-.. rule; absent path components remain explicit.

Two module cases exercise all six syscalls, ENOENT, JVM threads and an
exec descendant, exact worker-marker attribution, failed launch, a
symlink/.. alias into a private stand-in protected root, and a changed
tracee cwd through both proc aliases. No real store read in these cases.
All pass in the ordinary forced module run.

The self-test compiles the tracer/readers from its frozen snapshot and
runs every check through one starter under NativeTrace, then judges
its record through TraceKinds. Both starts have explicit table-C rows,
E_D environment, cwd and arguments. The trace-kind table is per check,
not a union of every check's permissions. Source-text attempts and S2
opens stop even on refusal. The reader's body is the observable
ClassFiles$NestReader: required for reader/reference listings, absent
for the control/shape path, and allowed as partial on the crash cases.
The CLI's self-test call now carries its existing result-store path as
an argument, without changing E_L or any result key, so the trace rule
has the actual store rather than a typed old-host path.

Standalone traced self-test PASS, including 17 missing-input cases
(the tracer and kind judge joined E1's table), with all leaf/tracer/kind
rows and times in stage14-self-test-table.err. Initial setup refused the
nonexistent owner/tmp record parent; records now use E_D's actual
owner/env/tmp. No permission was widened. Four required source-reader
plants: the old KeepCode11 reader (Java prototype, with the current
install compared to itself), ExtractionMemo.java, versions.toml and
PLAN.md. Each underlying command exits 0; each trace policy exits 2,
naming source-text attempts. No Python prototype was run. Full plant
policy outputs and the legacy green output are retained in stage14-*.

### T's actual model

mutation/test-reads.sh compiles the shared tracer and TestReads reader
into a new mktemp scratch, then runs I4's one exact forced Gradle line
from the worktree. TestReads compares all worker descendants, including
refused opens and execs, with the two models' union and records their
difference. It treats class-path/input-directory roots as directories,
not ancestors guessed from individually declared files. Scratch roots
are the task tmp roots and MutationDomainTest's atomic build/domain-module-
roots, from the tests' code; /tmp and the named outside resources remain
not claimed. A store is never bound even if it occurs in the model.

The init script is G2 copied under mutation/, with the one observation
change at input-row emission: full model input files (absolute file URIs)
and its directory-root metadata, rather than pathRow's checkout-only
filter. Every task declaration, property/environment observation and
JVM flag stays untouched. This one block both retains build outputs
and prints the outside class-path files I4 expressly names. A preliminary
copy that merely removed build directories from the ignored list still
omitted 16 actual input jars per Test task. The read-only dry-run proof
and corrected full-model dry run are retained. Gradle's structural file
collection visitor exposes the whole directory roots; only a tree with
an empty PatternSet is taken whole. The failed fileProperties accessor
probe is retained too, not used as an input source.

### T1: attribution holds, but T stops (no passing plant claimed)

A temporary fast TReadPlantTest read docs/testing.md. I4's full one-run
command executed under NativeTrace. The trace attributes that read to
Gradle Test Executor 2 (worker root 150018, opening tid 150020), flags 0,
returned fd 92; TestReads reports it red-checkout by name. The plant's
source was removed afterwards, before the final ordinary verification.
Its body was Files.readString(FixturesCommand.findRoot(...).resolve(
"docs/testing.md")); assertFalse(...isEmpty()). No fixture byte changed.

The outer run fails the ordinary self-test and NativeTrace module cases:
the inner helper is already traced by T; PTRACE_TRACEME gives errno 1.
The inner tracer says its child did not stop, the record is empty, and
the kind judge stops. This is an actual conflict between I4's required
outer trace and item 14's per-check traces. No inner tracer disabled,
process detached, test skipped, trace scope reduced or check made optional.
A nested-record/delegation protocol is not in the approved form. The
builder stops and asks the architect to name the route.

Separately the same trace records 2,528 real-store opens (910 distinct
store paths), including /cache/achates/compile/.../spec/Arith.class and
extraction entries. I2 excludes a store and I4 directs a stop when a read
cannot bind. No declaration or R1 addition can repair those reads.
They need an architect-directed private-stand-in repair. The additional
checkout/other rows are kept for that reading; five main .git opens are
O_PATH handles (flags 2621440), not claimed reads of git contents.
Private /tmp repositories are stand-ins, not the checkout's .git: the
classifier correction reuses the same trace, without another test run.
One reclassification mistakenly passed /opt/lean as the toolchain,
producing extra red-other rows; that failure is compressed and retained.
The final classification uses the actual pin's lean --print-prefix.
T's script was corrected to resolve that prefix from lean/, instead of
taking the elan proxy's broader home as the toolchain.

T1 exit 2, forced Gradle exit 1. W122.696 s, raw container CPU169.329224 s
(shell user+system 169.009 s). Counts after the classification corrections:
13,059 bound, 230 Gradle-own, 989 Lean-output, 134 scratch, 167,867 outside
not-claimed, 6,668 red-checkout, 5 red-git handles, 829 red-other, 2,528
red-store; 7,556 refused opens counted. Four worker-marker roots include
the two component-probe markers as well as the two real Gradle workers.
No discount, budget/share/limit change, or host-load wait.

Raw trace (deterministic gzip), complete Gradle output/model, original
and corrected complete row reports, small summary and checksums are
stage14-T1-* in docs/notes/m5-mutdeep-f2-domain-data/. Original and final
row logs are compressed only to preserve every row without a large
uncompressed repository file. T1 is not a baseline T run or a passing
plant. T2/T3/T4, the unplanted T and items 15–19 are not run/built after
these required stops. No actual A/B acceptance, K(d), pass, gate,
route comparison, Done or builder review request.

### Restored partial checkpoint

After removing the temporary plant, I6's exact two-command forced form
PASS again: Gradle 1m57s, wall118.284 s, raw container CPU168.820052 s,
347 fast + 16 gate-tagged, zero failures/errors/skips. Earlier ordinary
item-14 forced run PASS, 2m1s. This verifies the built bytes outside the
unsupported outer-trace situation, not the missing-input repair or T.
The final T0 and normal hook are recorded below; I3/R1 is still open.

Final partial-checkpoint foreground T0 PASS W34.4/180 s,
C/f47.4/240 CPU s, Q4/f1.00, all rows ok. No host-load wait.
The normal hook runs again for the partial stage commit. Tasks in progress
and Needs a human record both mandatory blockers, with no Done claim.

## J10 first part: R1 (2026-10-14)

Resumed from 9ac406fb. Replaced R0 in place with I3's R1: decision
comments and one Test configureEach block with mutation, conformance/cases,
installDist in that order, exactly three declarations. No other build-file
byte changed. The exact replacement will be the one literal in ChangedPaths
(K(b)'s next, separate amendment); this record does not duplicate it.
Foreground make t0 PASS: W91.6/180, C/f132.6/240 CPU seconds, Q4/f1.00;
every row ok, no load wait. This is the required commit check, not an I6
module measurement. R2, acceptance and gate remain held under J10.

## J10 first part: K (b), then the required S1 stop (2026-10-14)

R1's normal hook passed W4.3/C5.0/S240, Q4/f1.00; commit eec8f236.
K (b) now takes exactly the three I3 files, with R0 and R1 held as UTF-8
literals in ChangedPaths. Base must hold R0 exactly once. The expected
file is built by replacing those bytes in place, and every byte compared;
paths retain the prior boundary, with the one CLI build file added.
The build path missing from the listing while files differ stops.
No current checkout file is consulted by the check besides its arguments.

I3 cases: the branch and its approved paths pass; a line at the beginning,
in the suffix, or at the end is red; a fourth declaration, mutation/patches,
the checkout root, and R0 retained alongside R1 are red; another module's
build file and the other excluded build/source/script paths are named red;
R0 absent or twice in base, an unlisted build-file difference, each missing
file and each omitted argument stop. E1's ChangedPaths starter now supplies
three missing files. The exact three-file comparison of committed
main...HEAD (base e9e38f2b, B eec8f236) prints `K(b): 0 differences`.

S1 cannot be planted as written. The historical proof already removed
NativeDomain.descriptors' unused parameter and committed that result in
ca3d3146. That commit has `descriptors(Path scratch, boolean tmp)` and its
two-argument call. Both parameters are used, then and now. The recorded
post-removal digest is 2ad858718191834de53f1eeb414a6db0c8751559e65ec9fd5b4fe5da4b2cce8b;
current digest a62cf7408f23c8aede0c6f9275150b97fc7d69c79c035b69d8fd032eab47a487
reflects only the later approved launcher/path-rule changes. No unused
parameter was restored. I5 requires the baseline on the current branch,
then removal and restoration. Reconstructing an original baseline, adding
an unused parameter, reversing the removal or choosing another byte is
not its named plant. No such edit was applied, and no S1 success claimed.
The user's ordered rule requires a stop and a Needs a human entry when a
line does not run as the section says. STATUS records this exact stop;
S1–S9 and every later J10 operation remain pending in this continuation.
R2, acceptance and gate stay held, and the task is not Done.

K (b)'s final I6 forced module measurement PASS (installDist, then gateTest
--rerun and test --rerun, --console=plain): 350 fast + 16 gate-tagged,
zero failure/error/skip, Gradle 2m, W120.492 s and raw container CPU
173.118396 s. The first forced run passed in 2m1s; the final measurement
reran after spelling the fourth-declaration test plant with the same
path-sensitivity form. No module test was reported from a filtered or
UP-TO-DATE run. Final measurement, cgroup counters, four-case XML and the
actual branch check are retained as domain-data/j10-Kb-*; the T0 result
follows. These are K(b)'s cases, not S1–S9's binding measurements.

Final checkpoint foreground make t0 PASS W4.8/180 s, C/f5.8/240 CPU s,
Q4/f1.00, all rows ok, no load wait. The ordinary hook runs again for the
K(b)/stop-record commit; no bypass. Worktree plants were never applied.
Normal K(b)/checkpoint commit hook PASS W4.3/C5.0/S240, Q4/f1.00.

## J10 continuation: S1–S5 held; mandatory stop at S6(a) (2026-10-14)

Resumed from afc929e8, claim committed at c4388080. Read the consolidated
section, its four amendments and the dated note on plants; no round-mark
prototype substituted for that note. Host: NEW wy-home-dual, assigned CPUs
0,2,4,6, cgroup CPU share 4. No host-load wait. Claim foreground T0 PASS
W4.1/C4.8/S240, Q4/f1.00; its normal hook PASS W4.2/C4.8/S240.

Each baseline is c4388080, with `git status --short` empty. N0's exact
command for S1, S2, S4 and S6 is
`./gradlew :frontend:cli:test --tests <class> --console=plain`;
S5 uses `:frontend:cli:gateTest`. These are filtered **binding
measurements**, not reported full module-test runs. All 19 Gradle
invocations below end BUILD SUCCESSFUL, exit 0. Wall seconds use
`date +%s%N` before/after the foreground command (the image has no
`/usr/bin/time`); raw nanoseconds and exit codes are retained.

In the table, E is the exact line `> Task :frontend:cli:<task>` with no
outcome suffix (executed), U adds `UP-TO-DATE`, and C adds `FROM-CACHE`.
Each pair is gateTest/test; S5 prints gateTest alone. The logs retain the
exact lines and task order.

| row | class | first | repeat | planted | restored | wall seconds, in run order |
|---|---|---|---|---|---|---|
| S1 | achates.cli.MutationDomainTest | U/E | U/U | E/E | C/C | 5.734292, 0.435463, 41.257747, 0.430066 |
| S2 | achates.cli.MutationReferencesTest | U/E | U/U | E/E | C/C | 6.166447, 0.415194, 44.705905, 0.421804 |
| S3 | none (N0: no run) | | | | | |
| S4 | achates.cli.MutationDomainTest | U/C | U/U | E/E | C/C | 0.413612, 0.430122, 40.838451, 0.421332 |
| S5 | achates.cli.MutationHitsTest (gateTest) | E | U | E | C | 1.208263, 0.426819, 1.025355, 0.471602 |
| S6(a) | achates.cli.MutationDomainTest | C/U | U/U | **E/E, mandatory stop** | not run | 0.401769, 0.419306, 41.623461 |

Plants, exactly as the dated note names them:

- S1 appended `// S1 plant (I5): a comment, no behaviour` after the last
  line of mutation/NativeDomain.java. Both tasks execute. Restored SHA-256
  a62cf7408f23c8aede0c6f9275150b97fc7d69c79c035b69d8fd032eab47a487
  equals the baseline's; both tasks FROM-CACHE.
- S2 changed `# kind` to `# Kind` on brackets.tsv's first line. Both
  tasks execute. Original file digest restored, both FROM-CACHE.
- S4 added mutation/plant-S4.txt, one line. Both execute. File removed,
  both FROM-CACHE.
- S5 added conformance/cases/plant-S5.txt, one line, never a `.case`.
  gateTest executes. File removed, gateTest FROM-CACHE. No existing
  fixture byte edited, no file beneath conformance/cases committed.

Each of S1, S2, S4 and S5 has the empty status captured before its first
run, after undoing the plant before run 4, and after run 4. Baseline and
planted digests are recorded (an added file's baseline says absent).
S3 requires none: S1, S2 and S4 demonstrate the directory binding.

### S6(a): the baseline's gate marker is not an installDist product

N0's first run prints gateTest FROM-CACHE and test UP-TO-DATE. The repeat
prints both UP-TO-DATE. The installed tree at that repeat has 41 regular
files, including empty `.built` (SHA-256 e3b0c442…b855). Recorded both the
whole tree's path/digest list and the installed CLI jar's digest.
Then removed `frontend/cli/build/install/achates` whole, the named plant,
and ran the same filtered command once. Its lines, in order:

```
> Task :frontend:cli:installDist
> Task :frontend:cli:gateTest
> Task :frontend:cli:test
BUILD SUCCESSFUL in 41s
```

Both tests executed, contrary to the note's required UP-TO-DATE. This
is the note's explicit stop: “If a test task executes in S6, the install
was not made again byte for byte: a stop, with the differing file named.”
The differing path is `.built`, missing after installDist. All remaining
40 relative paths and SHA-256 digests equal the baseline's; no jar or
launcher byte differs. The CLI jar passes its original checksum.
The whole-tree comparison removes exactly this one line:

```
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  ./.built
```

The marker's producers are the unchanged checkout launcher (`bin/achates`,
stamp at line 11, touch after its Gradle invocation) and the tier's normal
install handling (`scripts/gate.sh`:646, 679). Gradle's installDist does
not produce it. R1's third declaration takes installDist's output tree
whole, so the marker's absence is an input change, consistent with the
executed test tasks. The architect's private Gradle probe had no tier's
marker in its baseline; it does not establish S6's required outcome on
these checkout bytes.

No marker was removed before the baseline, restored by hand after the
plant, or excluded from equality. No retry, replacement plant, relaxed
comparison or build/gate/launcher change. The install was regenerated by
its task, and `git status --short` is empty after S6(a). S6(b) and step 4,
S7–S9, J1/J5/J4/J6/J7, base T/T1 and both self-test measurements remain
pending in this continuation. R2, T2–T8/S10, item 14 completion and
acceptance/gate stay held. The task is not Done and no review requested.
The mandatory question in STATUS asks for S6's treatment of `.built` in
its baseline, plant, outcome and tree comparison.

Evidence directory: `docs/notes/m5-mutdeep-f2-domain-data/j10-S/` holds
all raw Gradle logs, nanosecond timings, HEADs, file/tree checksums, the
one-line tree diff and clean statuses. No plant or backup source file
is committed. Required normal T0 and commit hook follow this record;
if they recreate `.built` by their existing command, that is their own
operation, not a fourth S6 run or evidence of S6 passing.

Final checkpoint foreground make t0 PASS W4.1/180 s, C/f4.8/240 CPU s,
Q4/f1.00, every row ok; Gradle result memoized (not a module measurement).
Normal install handling recreated `.built`; no S6 command rerun. Its
complete table is j10-S/stop-t0.log. No host-load wait or hook bypass.

## J10 continuation: S6–S9 pass; J7's roots conflict with the helper (2026-10-14)

Resumed from ae741625, claimed at 2d88ad79. Read STATUS, CLAUDE, the
builder role/path rules, M5's plan, the consolidated step-1 section and
its four amendments, both dated notes, the person's answers and their
evidence, branch history, and PLAN 10.3/11.6/11.8. R2 and K form (1)
remain approved. No main merge or host-load wait. Claim foreground T0
PASS W4.2/C4.8/S240; normal claim hook PASS W4.1/C4.7/S240, Q4/f1.00.

All S rows start from 2d88ad79 with empty `git status --short`. Their
evidence is `m5-mutdeep-f2-domain-data/j10-S-resume/`: full logs, raw
start/end nanoseconds and exits, checksums, clean statuses and HEADs.
These are N0's filtered **binding measurements**, not reported full CLI
module-test runs. All 18 Gradle commands run in the foreground and end
BUILD SUCCESSFUL/exit 0. No T0 within a row. E is the exact task line
without an outcome suffix; U is UP-TO-DATE; C is FROM-CACHE. Pairs are
gateTest/test.

| row/class | first | repeat | planted | restored | wall seconds in run order |
|---|---|---|---|---|---|
| S6 / MutationDomainTest | C/C | U/U | (a) C/C; (a′) U/U; (b) U/U | U/U | 2.447887, 0.490899, 0.628599, 0.597734, 0.759786, 0.437777 |
| S7 / MutationDomainTest | U/U | U/U | E/E | E/E | 0.423084, 0.433568, 43.308938, 43.107517 |
| S8 / LeanBuildFailureTest | U/E | U/U | E/E | C/C | 1.799949, 0.419644, 40.273570, 0.431588 |
| S9 / MutationDomainTest | U/C | U/U | E/E | C/C | 0.443589, 0.423902, 42.106441, 0.433037 |

Every command is `./gradlew :frontend:cli:test --tests achates.cli.<class>
--console=plain`, with the class in the table. gateTest runs unfiltered
as N0 says; each printed task outcome is judged.

S6 restarts at step 1, with the marker present in the install as left by
the normal claim hook. Step 2 records its presence (M) and all 40 other
regular files' relative paths and SHA-256 hashes. Removed the install
whole in (a), then again in (a′); in (b), changed the installed CLI jar's
first byte from P to Q in place. Each plant's own command executes
installDist before both tests. In (a) both return FROM-CACHE, the key
without the marker stored by the previous stop; in (a′) and (b) both are
UP-TO-DATE. Step 4 is all UP-TO-DATE. Each after-tree equals step 2's
40-file listing byte for byte, both ways; the marker is absent at each
after-step. Nobody makes, removes separately or excludes the marker by
hand. The old S6 stop/run remains in j10-S/ as required. Java 21 deletes
only this worktree's generated install tree for the two removal plants.

S7 inserts `// S7 plant (I5)` directly after MutateCommand's package
line. Step 3 executes compileJava, jar, installDist, gateTest and test in
order. The original source is restored byte for byte before step 4;
compileJava FROM-CACHE, then jar/installDist/both tests execute. The
installed jar digest changes from
`9065498741e9261f3ca32745af7650994b7d41fd240f0c4be625aa834444c8d7`
to `7d1fa82d8c0726ad6eb365e7511207faa4374fcdb7c5f3687ec1351880ddae5a`,
as the note requires. No marker manipulated.

S8 changes unknown.log's `an unrecognized` to `an Unrecognized`, then
restores its original bytes. processTestResources executes in steps 3
and 4; both tests execute at step 3 and return FROM-CACHE at step 4.

S9 changes one context-line byte in the named first patch,
emit-call-no-writeback-this.patch: `steps.add` to `Steps.add`. Both
tests execute; measured wall 42.106441 s, gateTest included. Original
patch bytes restored; both FROM-CACHE at step 4. No existing fixture,
catalogue or trusted-source byte changed. All post-restoration/post-run
statuses are empty; all original source/resource/patch checksums pass.
No plant or backup source file is committed.

### Mandatory stop: J7 does not run on item 9's unchanged helper

While reading the remaining ordered J10 work before implementation,
J7's required roots conflict with the built helper and item 9:

- J7 says a module test's scratch is under `/tmp`, the denied paths'
  listed ancestors are `/` and `/tmp`, and the domain code does not
  change.
- NativeDomain.java:150 rejects every scratch under `/tmp`, deliberately;
  item 9 requires that rejection and MutationDomainTest tests it.
- The existing tempGrantAndReadableLowerCannotBeWrittenRenamedLinkedOrTruncated
  case needs `--tmp`. With the store/read denial under `/tmp`, :153
  rejects the denial overlapping that write grant; :154 separately
  rejects S2 under that grant. Moving just the denied paths while
  retaining a helper owner under build therefore cannot run that case.

Two Java-only source launches on fresh private paths confirm the
protections. Neither is a module run or an implementation of J7:

```
java --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData \
  --source 21 mutation/NativeDomain.java \
  --scratch /tmp/m5-f2-j7-probe.KUnegeid/owner \
  --store /tmp/m5-f2-j7-probe.KUnegeid/store \
  --deny-read /tmp/m5-f2-j7-probe.KUnegeid/store -- /usr/bin/true
```

Exit 2, W0.552816 s: `STOP: domain helper failed: java.io.IOException:
scratch beneath /tmp or S2, or not a directory: .../owner`.

The second command keeps an owner freshly made under this worktree's
build directory, with the same store/denial above and `--tmp`; exit 2,
W0.404973 s: `STOP: domain helper failed: java.io.IOException: read
denial overlaps a directory write grant: .../store`. Full logs/timings
are J7-tmp-owner.* and J7-tmp-denial.*. The unchanged helper checksum is
`a62cf7408f23c8aede0c6f9275150b97fc7d69c79c035b69d8fd032eab47a487`.

This is a line that cannot run as the amendment says, so the task's
stop rule applies. The Needs-a-human entry asks the architect to specify
the helper owner, store/denial and DomainProbe roots, including the
`--tmp` case, consistently with item 9. No alternate directory class,
helper exemption or rule change chosen. Stopped before J1/J5/J4/J6/J7
implementation; all later J10 work and acceptance remain pending. No
R2 byte, helper/test/code/build/gate/governance change, gate, Done or
review request. Required checkpoint T0 and normal commit hook follow.

Final checkpoint foreground `make t0` PASS W4.2/180 s, C/f4.9/240 CPU s,
Q4/f1.00, every row ok; full table in j10-S-resume/stop-t0.log. Its Gradle
row is memoized, not a module measurement. Normal install handling may
restore the marker/copy as the second note says; no S row rerun, marker
manipulated by hand, host-load wait or hook bypass. The normal commit
hook runs again for this record.

## J10 continuation from 59fa8d5a: tracer, classes and roots (2026-10-14)

W's answer is the person's yes (2026-10-13, about 22:14), through the
operator. STATUS records the answer exactly; the architect records it
in docs/decisions.md at the next architect step. No plan or decision byte
is changed here. R2 is still after J10's first part, so no R2 byte has
been written.

Built in f2's permitted paths:

- J1: mode read from the kernel's TracerPid; delegation without another
  filter or trace request; CREATE_NEW/NOFOLLOW regular record at the
  helper's exec stop; helper-pid acknowledgement before the target;
  fork/vfork/clone membership, exec identity changes and exact owner-row
  comparison; end after the last tree member, carrying the helper exit.
- The record is trace/2. Besides unchanged open-row fields it has helper,
  delegate, delegate-member, delegate-remove, delegate-start and end
  rows. Membership observations let the checker reconstruct the owner's
  rows for each tree and compare the complete ordered lists, including
  repetitions, rather than accept a subset. These fields are builder
  choices within J1; the final item-19 decision entry remains pending.
- J5: getdents (78) and getdents64 (217) join the x86-64 seccomp calls.
  Their descriptor's path is taken at entry. Their results are byte
  counts, never interpreted as returned descriptors. The listing kind
  is directories, preserving item 14's existing table and verdicts.
- J1's named cases: the existing syscall/worker/refusal and proc-context
  cases in direct and owner-wrapped forms; three delegation levels;
  a grandchild that outlives its helper; the minimal non-acknowledging
  owner, or under T the kernel's errno-1 refusal plus the owner's ack.
  Every case reads its own JVM's TracerPid; none skips. J5's case records
  both listing calls and verifies the non-listing walk.
- J4: source resource reads require the copy task's Gradle input/root
  and output rows, a classpath-bound output with the same relative path,
  and identical bytes. No resource path is listed in the classifier.
  O_PATH handles and directories opened without a listing are printed
  apart as N2. Q7's PATH probes, toolchain home and user configuration
  are printed separately by kind as N1.
- T's module cases are stand-ins: T4's same read without/with a mutation
  directory input; listed versus unlisted undeclared directories;
  declared directory listing; copied resource with matching/mismatching
  bytes or no copy model; O_PATH versus its later read; a store refusal.
  They read only mutation's declared sources and their private inputs.
- J6: the lint argument vector runs against a stand-in root; the eager
  and lazy command comparisons remain. LeanBuildTest copies main's six
  declared parts by path, never walking lean/ itself, and its builds and
  assertions pass without another declared part.
- J7: each of the four domain cases has one new /var/tmp/domain-module-*
  directory containing every root and classes. The driver receives its
  probe child. One FileStore assertion is added per case. The --tmp run
  keeps its denial. NativeDomain, DomainProbe and DomainLines are unchanged.
  T admits that prefix, /var and /var/tmp's ancestor listings, and removes
  the old checkout/build/domain-module-* exemption. Other /var/tmp reads
  remain red.

NativeDomain SHA-256 a62cf7408f23c8aede0c6f9275150b97fc7d69c79c035b69d8fd032eab47a487;
DomainProbe 784535aab365837c329bac74b1d0906d2997f7d994bbb224e484f6c3946fe581;
DomainLines 3ce5b96392c86833c1fb4a9448f282017d17208917927ef172c6c285f3652ab9.

### Measurement and the minimal tracer's thread identity

The first development forced invocation failed in the newly built minimal
non-acknowledging tracer, after its 60-second existing case limit. Its log
is module-first-failed.log; Gradle wall 3m8s, no CPU measurement. The parent
waited for the spawned process leader, but a Java helper calls ptrace from
its Java main thread, a distinct Linux tid. The production tracer already
uses wait4(-1, __WALL) for the first stop; the minimal tracer now does too,
then tracks the exec tid/leader change. Direct measurement now stops with
owner-did-not-acknowledge (exit 2), as the case requires. No limit raised.

The subsequent exact I6 measurement is two foreground commands:

```
./gradlew :frontend:cli:installDist --console=plain
./gradlew :frontend:cli:gateTest --rerun :frontend:cli:test --rerun --console=plain
```

Exit 0, 358 fast and 16 gate-tagged, no failure/error/skip. W129.121684154 s,
C187.069344 raw container CPU s (cpu.stat delta, not a tier budget reading).
Tracer cases: 7, W6.441 JUnit s; classifier cases: 3. Logs/timings and
under-T XML are in m5-mutdeep-f2-domain-data/j10-trace/.

### Base T: forced tests pass; J2's final comparison cannot read the records

One foreground mutation/test-reads.sh run, the exact I4 Gradle invocation,
with scratch /var/tmp/m5-f2-j10-dev/T.V6H3kIjA. Gradle exits 0, every test
passes under the owner (358 + 16, zero skips/failures/errors). T exits 2:

```
STOP: T: java.nio.file.NoSuchFileException: /tmp/catalog-structure-18329409309999893606/owner/env/tmp/trace-24830715-c53a-45d5-9776-7c6be156183f.tsv
T command exit: 0; T exit: 2
```

W141.019555209 s; C203.361153 raw container CPU s. The owner has its end
row and 243,943 lines. It names 40 delegated record paths. All 40 are gone:
RunCatalog.structuralChecks deletes its whole scratch in finally, and
JUnit deletes the tracer cases' TempDirs. Thus J2's post-run equality/end
check cannot read a single one of the records it is required to check.
The inner cases' own checks passed while their records existed.

This is a required stop before T1/R2. STATUS asks the architect to specify
the record lifetime/evidence mechanism. No owner archive, retained-copy
rule, end-stop attestation, cleanup suppression or weaker comparison is
chosen. The raw owner trace and model/log are compressed in j10-trace/;
T's exit, exact missing path and raw timings are retained uncompressed.

A Java-only diagnostic calls the existing model/row classifier after the
strict verification stopped T; it is explicitly no T verdict. It finds
19 bound-copy rows, 190 N2 handles, 323 N2 unlisted-directory opens, 171
scratch rows; J8's classes: 5,040 real-store rows, 164 checkout-bin exec
probes and two working-directory-relative probes. It also finds five
checkout-root rows (three opens and two getdents64), all from the existing
negative launcher case java --class-path . RunCatalog.java --self-test.
The Java source launcher lists its classpath before the runner rejects it.
As J10 requires for f2's own undeclared listing, that case now runs in its
existing private stand-in directory, instead of root; its four classpath
plants and every assertion remain. The repair's under-T remeasurement
waits with base T/T1 for the lifetime answer. The copy-output model also
now records declared Copy/Sync output directories even when not yet made.

Final exact I6 forced verification and required T0 follow for these last
changes. No further J10 implementation, R2/build-file/hashed/M/trusted/
fixture/gate-script/governance change, acceptance, gate, Done or review
request. Items 15–19 and the ordered acceptance remain pending. No push.

Final exact I6 verification PASS, after the launch-case repair and all
semantic code changes: 358 fast + 16 gate-tagged, zero failures/errors/skips;
W125.419016666 s, C179.414831 raw container CPU s. Final tracer/classifier
XML and module-final.log/.time retained. A later indentation-only cleanup
in LeanBuildTest changes no code or line locations. Foreground make t0
PASS W4.9/180 s, C/f6.0/240 CPU s, Q4/f1.00; full table checkpoint-t0.log.
Its memoized Gradle row is not a reported module measurement. No host-load
wait, hook bypass or gate. The normal hook runs on the complete checkpoint.

## V1, V2 and V4 continuation; base T's retained-copy reads (2026-10-14)

Continuation from `9071b659`, before any R2 byte. The four amendments,
four notes and the decisions recording R2/form (1)/W were read. The
builder claim is in STATUS. This checkpoint is **not Done**.

Built in mutation/ and frontend/cli/src/test only:

- `trace/3` appends a `type` field: `directory`, `regular-file`, `other`,
  `absent`. The owner reads BasicFileAttributes through the returned
  descriptor at the exit stop; a listing's descriptor at entry; otherwise
  the real path at the exit/exec stop. NoSuchFileException means absent;
  another read failure stops the tracer. T and TraceKinds use that field,
  including refused calls, and do not stat a row's path for its kind.
  Q2's unchanged resource byte comparison still reads both files; its
  source type now comes from the row rather than a later stat.
- Each delegated record is opened CREATE_NEW/NOFOLLOW through one
  FileChannel with READ and WRITE. Its BufferedWriter uses that channel.
  After the last membership removal, the owner writes and flushes the end
  row, reads positionally from byte zero through that channel, and writes
  the bytes to a CREATE_NEW copy in a new directory beside its own record.
  A `delegate-copy` row names helper, copy URI, byte count and SHA-256.
  The record closes afterwards. Nested copy metadata is also written
  into the enclosing delegated records that name the delegation, so their
  own exact comparisons can consume their copies. When several trees end
  at one process exit, their records close from the innermost out.
- TraceRecord checks every marker's unique copy row after its last
  membership, no orphan copy, the count and digest, header/helper/end,
  and the complete ordered owner rows against copy rows, repetitions
  included. A mismatch names the delegation and the first differing
  row position, including both sides. Before row classification it also
  checks all traced open/openat/openat2/creat rows after each marker:
  access mode read, no create/truncate/append, never creat. A write open
  names its full row and is a stop.
- Both existing cleanups are unchanged. V3 has no code.

Named cases:

- Six new fast MutationTraceRecordTest cases: removal of the original
  with read-only opens; a dropped copy row with a recomputed digest and
  first-position diagnostic; a changed copy byte; a missing copy row or
  orphan copy; no end row; a write open named and stopped. These are
  stand-in module cases, not plants on the checkout.
- J1's three-level case compares each retained copy with its still-live
  original as well as the exact owner-row comparison, at every level.
- A built-tracer case opens a directory and removes it, and opens a
  regular file and replaces its path with a directory. Both judges use
  the recorded types: the former is T's N2/item 14's directories, and
  the latter is red at its place. The case's stand-in files are private.

### Measurements

Evidence: `m5-mutdeep-f2-domain-data/j10-V/`. Every CLI module measurement
is I6's installDist followed by gateTest --rerun and test --rerun.

The first development invocation was terminated during the gate-tagged
portion, before fast tests, to restart it with a private ACHATES_CACHE.
It has no reported module result. The first standalone launcher attempt
found `/usr/bin/time` absent before launching achates; bash's builtin
`time` measures the actual subsequent run. No Python, limit change, fixture
edit or plant occurred.

The completed I6 measurement has BUILD SUCCESSFUL in 2m26s: **365 fast +
16 gate-tagged, zero failures/errors/skips**. Its store is the private path
in module-store. The container CPU sample envelope is 211.180700 s; the
wall sample envelope is 204.508913 s, deliberately including the interval
until the post-run sample was read. These are not tier budget readings or
precise Gradle wall time. The Gradle wall time is the printed 2m26s.

Standalone `bin/achates mutate --self-test`, ACHATES_NO_REBUILD=1, a new
private store and no ACHATES_CACHE_BELOW: **PASS**, exit 0,
W15.978/U40.653/S2.133 s (bash time). Every traced check passes.

One foreground base T, using I4's exact Gradle invocation and a new
private store, parent `/var/tmp/m5-f2-v-T.MeovzwKW`:

- Gradle exit 0, BUILD SUCCESSFUL in 2m38s; all **365 + 16** tests pass,
  including the standalone/delegated self-test and J1/V1/V4 cases.
- T exit **1**, W162.269 s, C233.293149 raw container CPU s. The owner's
  record has 251,994 lines / 307,161,362 bytes.
- **41 delegations and 41 measured copies**, 4,557,049 copied bytes.
  T verifies every copy's digest, completeness and exact rows. The
  earlier missing-record stop is gone. No write open fails V2.
- J8's classes: 3,706 red-store rows (the private session store), 164
  checkout-bin probes, two working-directory probes. This also records
  T5/T6's before-R2 halves. The earlier launcher-case checkout listing
  does not recur.
- **24 further red-other rows**, all reads of three retained copies:
  helper 56864: 12 opens; 56828: 8; 56792: 4. Their paths are beneath
  `/var/tmp/m5-f2-v-T.MeovzwKW/T.UmG9rV5D/opens.tsv.copies-4285315898627415119/`.
  They are J1's three-level case's verifyDelegations and copy/original
  comparisons, running in the worker's tree. They are not writes.

The complete trace and Gradle model/log are gzip records; all copies are
in base-T-copies.tgz, with their original copy rows and artifact SHA-256s.
The scratch itself is retained. base-T-copy-red.tsv keeps all 24 rows.

### Mandatory stop, before T1/V2's actual plant/R2

J2 requires base T before R2 to be red **only** in J8's classes. The
fourth note's copies make the module's live comparison read the owner's
scratch. I4's scratch is the tests' own roots; the third note explicitly
keeps anything else beneath /var/tmp red. These retained-copy reads are
neither J8 nor a named scratch root, so T correctly marks them red-other.
The fourth note does not name how a check's reads of T's copies fit I4.

The precise question is in STATUS under Needs a human. Possible readings
for the architect to decide: T's own parent is /tmp (already I4's N1,
whereas /var/tmp is required only of K(d) and the pass), or a rule for
reads of the exact measured copy paths named by T's owner record. No
extra prefix, path list, classifier exception, moved parent/retry or
weaker comparison was chosen after this result. The user's stop rule
applies to an unaddressed case or a line that does not run as specified.

Pending: T1, V2's actual append plant, R2's isolated commit and K(b)'s
literal/cases, J3's dump options, S10, post-R2 base T/T1-T8/W1, item 14's
completion, items 15-19 and all ordered acceptance/gate/review work.
No build file, hashed nest, M, trusted path, fixture, governance file,
gate script or promise changed. No plant committed or push. Required
make t0 and the ordinary hook follow on the whole checkpoint.

Required foreground `make t0` PASS on this checkpoint: W4.8/180 s,
C/f5.9/240 CPU s, Q4/f1.00. Its complete printed table is retained in
checkpoint-t0.log and docs/runs/M5.md. Its reused Gradle row is not a
module measurement. No host-load wait or hook bypass. The normal hook
runs after this final recording.

## O1–O4 continuation and V4 attributes-read stop (2026-10-14)

O1–O4 and their named cases are built at `83367aae`, including nested
reader selection by the case's TracerPid, owner-only copy metadata,
marker-scoped membership and evidence directories denied before place
rules. Full record: `m5-mutdeep-f2-o.md`; evidence: `j10-O/`.

Forced I6 passes 371 fast + 16 gate-tagged tests, no failures/errors/skips;
standalone self-test passes. Development base T verifies 41 retained
copies, finds no worker open beneath T's scratch and reds J8's classes
alone (3,706 store rows, 166 checkout probes). Component and hook T0 pass.

STOPPED, not Done: one final base T on `83367aae` stops during gateTest
with `AccessDeniedException: /proc/66365/fd/3`. The 125,773-line trace is
incomplete, and T correctly exits 2 (`trace has no end row`). Its last
completed rows identify RunCommandTest's timed/terminated stand-in;
its failed event is not recorded, so no cause or target is claimed.
W48.305 s, raw container C68.512420 s. Exact question under STATUS,
Needs a human; raw data and digests in `j10-O/final-base/`.

No retry, classification relaxation, fallback type, longer timeout,
changed test or plant. Next after the architect answers: final base T,
T1/V2/O1, then R2 and J10, items 15–19 and ordered acceptance. No build
file/hashed/M/trusted/fixture/governance/gate-script change, acceptance,
gate, Done/review request or push. Final required T0 and hook follow.

Final foreground T0 PASS W4.2/180 s, C/f4.9/240 CPU s, Q4/f1.00;
complete table retained in final-base/checkpoint-t0.log and docs/runs/M5.md.
Artifact SHA-256s verified; ordinary hook follows, no bypass/load wait.
