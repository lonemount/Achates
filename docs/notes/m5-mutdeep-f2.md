# M5-mutdeep-f2 step 1 implementation and record

Builder, 2026-10-15. The authority is the consolidated step-1 section of
plan/M5-tasks.md, its four amendments, twenty notes and the person's
answers on R2, form (1) and W. The earlier component records stand. This
entry continues 8c96a691. The new ordered acceptance on `7734f74a` passes
step 1b, traced K(a)–K(c) and full K0, then stops at K1's whole-fixture
coverage reader after its selected-F build. The precise observation and
architect boundary are in `m5-mutdeep-f2-k1-coverage-stop.md`. No gate,
review request or Done claim is made here.

## What the programs read and write

`mutation/key-check.sh` is K(d)'s two-argument driver (merge base, new empty
scratch beneath /var/tmp), with optional `--rerun` for the one permitted
inconclusive rerun. KRun connects K0 to KSteps and K5. Form (1) alone is
built. A's supported R lines come from its installed picocli model,
hidden options included, through CliModel. K4 runs K1's word lists; K2
compares every row A produced. K5 uses KPlants' one shared plant in private
archive trees. No checkout fixture is planted.

The driver's records are docs/notes/m5-mutdeep-f2-domain-data/K-d-<scratch-name>/.
It copies the masked route/tree/date listings and their SHA256SUMS before
any scratch cleanup, and keeps each line's stdout, stderr and parsed rows,
whole-store walks, layouts, comparisons, hit counts, commands and cgroup
CPU/wall measurements. K0's successful traces are streamed, judged and
removed one at a time; a stopped trace is compressed and retained. The
denied store is the session's ACHATES_CACHE, never a step's private store.

`mutation/overlay-pass.sh` takes fresh /var/tmp scratch and the acceptance
word list. KPass uses RunCatalog.freezeInputs and frozenRoot, and the same
listedRunCommands function as --list-commands. Its listing reads the
snapshot; it does not install a launcher into the cold control root.
Only control/shared rows run in the pass. Its first check, KeyPrecheck,
calls RuntimeKey.of and Hashes.leanSources, requires DiffUnits.config's
execHash, and constructs Harness and EvidenceJudge. This helper is
compiled beside an explicit install and is never an entry in the CLI jar.
The missing whole-tree differential profile is found from the gate's
declaration and runs on the real store before the pass, outside its
read-only domain. Every pass command keeps its listed words and gets the
lower through the environment. The subsequent mutation invocation uses
an empty verdict memo. RunCatalog emits mutation-snapshot with its frozen
digest; the pass requires its own digest to be the same. Records are
docs/notes/m5-mutdeep-f2-domain-data/pass-<scratch-name>/.

MutationAcceptance reads the native JSON report, requires exactly the
selected IDs caught, and compares the jobs-2/jobs-1 statuses and complete
attempt lists. RouteComparison reads the real runs' own printed tables,
leaves out only rows whose result is accounting, checks retained listing
digests, and keeps both compared sets. It reads C1's table from main's
docs/runs/C1-deep-3.log; it never reconstructs a removed tier record.

## Environment and protocol declarations

E_L contains PATH=/usr/local/bin:/usr/bin:/bin and the caller's LANG/LC_*
only. The launcher uses a new private directory, one absolute empty class
path and an exact source digest. E_G adds GIT_CONFIG_NOSYSTEM=1 and
GIT_CONFIG_GLOBAL=/dev/null. Every git start names its working directory,
gc.auto=0 and maintenance.auto=false.

E_D is built for one owner and store: PATH is the pinned toolchain's bin,
the chosen JDK's bin, /usr/local/bin, /usr/bin and /bin; JAVA_HOME is that
JDK; ELAN_HOME, HOME, XDG_CACHE_HOME, XDG_CONFIG_HOME and TMPDIR are the
owner's env/{elan,home,cache,config,tmp}; GIT_CEILING_DIRECTORIES is the
owner; ACHATES_CACHE is its store; ACHATES_NO_REBUILD=1; LANG/LC_* are the
caller’s locale. No other inherited name is admitted. The pass adds only
ACHATES_CACHE_BELOW. Gate W lines also use the tier's own short_jvm
JAVA_OPTS where listed. K0's private git copies use their own HOME,
TMPDIR and empty listing store. The module workers' R2 private parent is
emptied at execution, with store and working directory both inside it.

Declarations remain under mutation/: brackets.tsv, nests.txt,
reflective-sites.tsv and gate-suite-lines.tsv. Bracket identities, target
bindings and flags are those of brackets.tsv, checked against class files;
none is a resource added to the CLI jar. The hit records are mutation-read
(bracket, open, path, layer, SHA-256), mutation-hit (result ID, bracket,
sub-store, identity, flag, serialized SHA-256), and mutation-unit (suite,
identity, status, result IDs). KReads independently consumes them, matches
each read at most once, and checks units against mutation-close's count.
The trace table is RunCatalog.traceAllowed. Its rules and trace/6 types
are the preceding components' records, including Ψ's object identity;
this continuation changes no trace rule or table. Ψ4 remains the person's.

The listing's suite-worker count and the execution's now use one function,
suiteJobs(). The actual execution was already one worker per suite; the
--jobs-2 listing had passed outer mutant parallelism to its builders.
Item 1's same-command requirement now holds there too. No command builder,
catalog entry, suite profile or actual worker count changes. Previous
default-jobs K0/R listings and K5's fixed jobs-1 lines are unchanged.

## K5 under Σ

The new real-tree case is /var/tmp/m5-f2-K5-sigma.BL8UcYBz. A and B were
built by C13's restore/build/copy/restore/build/copy sequence; the CLI
sources were restored before the case. Every target command ran in item
9's ABI-6 domain. The container's ACHATES_CACHE stayed unchanged.

Only K5d's differential lost --stop-at-first-mismatch, through
RunCatalog.diffCommand with no mutantDiff. K5a--c's lines, K5d's other
two lines, the six-result guard, the hit rule, walks and comparisons are
the archived attempt's, independently validated here rather than taken
as a passing base. The exact measured driver and its checked digests are
retained in domain-data/k5-sigma/. The final formatter decodes words
before masking; PrintSigma reads the same run's records to display them,
without starting any suite again. sigma.tsv is Σ2's complete record.

K5a and K5b show all six required outcomes. K5b's rows and fresh store
equal A's under K4's named normalization; no A-again fallback runs.
K5c adds no entry. K5d's three lines exit 1 as the plant requires:

| line | shown read | not read | wall s | container CPU s |
|---|---:|---:|---:|---:|
| conformance | 1 | 1 | 12.461 | 12.757903 |
| differential | 4,222 | 1 | 17.766 | 23.675959 |
| evidence | 2 | 2 | 32.755 | 13.507438 |

All six planted rows pass. W's operation and method and the thrower are
shown read. S's operation and method each time out again and are not read;
the sleeper again does not finish in 20 s and is not read. The upper's
walk is empty; the lower is unchanged. The differential's own row for S
is present, rather than evidence's different profile standing in for it.
Whole case: wall 443.345 s, user 711.860 s, sys 44.487 s, cgroup CPU
759.832866 s. Per-phase measurements and full native records are kept.

## Case kinds and API readings

MutationKDriverTest and KRuleCases are module stand-ins (third note,
item 6). They read declared mutation/case/install inputs and private
reports. The actual six-result guard rejects a computed failing result
and a read limit-ended result in each suite. The same cases hold Σ1's
words and K3's stop. The pass's own judge rejects a computed result,
requires its records, makes a first own limit inconclusive and a rerun's
limit red. P42's leftover-store, sibling scratch, stale-record and three
writer conditions are stand-ins in the case's surroundings; the judge
reads only its own reports. KeyPrecheck's own throw stops. Every domain
context's roots share one file store beneath one new domain-module-* root.

MutationKeepOutcomesTest's cases are module stand-ins using the real
Harness, Diff and EvidenceJudge keep paths: conformance failure kept and
read, limit/crash not kept; differential error/crash/limit not kept; a
throwing or unloadable witness kept and read; a passing result without a
key leaves K4's stores different. The slower conformance case is tagged
gate; existing gate tags stay. MutationKeepShapeTest adds B8's changed
keep constant, red in M's run instructions. MutationGateListingTest adds
P37's printed-table case, including a long step name, a missing real row
and the exact accounting exclusion. Real gate/fixture/tree cases remain
K(d)'s own first steps, outside Gradle.

API inspection found two setup details. NativeDomain's class needs a
preview-enabled helper JVM; Gradle's ordinary worker cannot load it.
The new rule cases therefore run in a child with --enable-preview and
--enable-native-access=ALL-UNNAMED. In-process JavaCompiler.run does not
expand a class-path wildcard, unlike the javac launcher. The precheck's
module compile now lists the install's jar paths explicitly, sorted.
The two failed development forced runs are retained, including their
native initialization failures; no assertion or keep rule was changed.
Hashes.leanSources is package-private; KeyPrecheck invokes that exact
method reflectively, while its package permits the direct DiffUnits.config
call. It changes no hashed byte. Every new compile names absolute class,
source and output paths, and every new ProcessBuilder names its directory.

Validation and ordered acceptance records follow in docs/runs/M5.md.
No T series is repeated before acceptance step 1b.

## Remaining item 16 limit paths

The first acceptance baseline T on implementation commit 759049f4 passed:
W271.153/user229.561/sys26.470/container CPU258.448 s, 9 worker roots,
zero red opens, 67 measured delegated copies, both Gradle tasks successful.
Complete trace, copies, models/log, XML, start/end listings and digests are
retained in domain-data/accept-T-pre-N55/. No T plant ran in that attempt.

Reading the remaining item 16 paths found N55 missing before K5's comparison.
K5 now reads a timeout on W's operation/method or on the intended throwing
witness before its unchanged six-result guard: inconclusive first, red on
its flagged rerun. S's intended limit stays expected. The fixture build
has no result to classify. A module stand-in plants each of these three
limits, checks both dispositions and keeps the intended-S case passing.
No assertion, guard, hit rule, expected row or command changes. The pass's
seed line also reads its own limits/crashes before checking its exit,
records its counts, and the pass's red rerun exits 1 (E1), never 2.
The existing pass stand-in continues to check both limit dispositions.
A new forced I6 and T0 precede this component commit; the T plant series
starts again from a fresh baseline on that commit, with no commit between
its runs. The first passing baseline is a record, not that new series.

## Acceptance checkpoint: ψ1 observation stop

Current source commits: 759049f4 (Σ/full driver/cases), a192b314 (remaining
approved limit paths), 0e7a85af (own comparison-input wiring only). The fresh
one-commit T series on 0e7a85af passes base and exact T1–T3. T4's forced run
fails existing ψ1 gone's required at-least-one-unknown observation: all 200
marker opens are regular-file, with correct paths/descriptors. Complete
trace/copies, zero red T rows, Gradle1/T2. No comparison is reached for T4.
No retry, raised count, assertion/guard/comparison/tracer change, later
plant or later acceptance is performed. T4 is fully restored. The precise
blocker, source reading and resume point are
`docs/notes/m5-mutdeep-f2-psi-observation-stop.md` and STATUS.md's newest
Tasks in progress/Needs a human entries. Complete curated evidence is
in domain-data/accept-psi-stop/. No gate, Done or review request is made.

The restored-tree foreground T0 passes W4.5/C5.3/f1.00/Q4/S240.0, with
its complete printed table in docs/runs/M5.md. This is a tier check,
not another reported module-test measurement. The normal hook follows;
no source swap, cache override or bypass.

## Ж measurement and fresh short patch check

The twentieth note's measurement-only change is 6eb2a013. PhaseCosts
uses the vendor word captured by run.sh before env -i. Its no-follow
whole-home listing includes relative path, kind, size, mode, modification
and change times, omitting only the vendor's top-level entries and their
descendants. Each listing prints the vendor and omitted names. The helper
compares both lists and passes its closing line only after S6 equal.

Private-copy plants (ж0)–(ж8) use the helper's actual home/sameHome methods
with the note's stand-in JVM in place of MC2. Every prescribed outcome
passes, including the deep-file and mode changes that the earlier helper
missed. An invalid vendor exits 2. These are external measurement cases,
not Gradle tests or new checkout inputs; their process and compile paths
are explicit (Θ1/Θ2). The earlier helpers remain historical records.

The fresh whole helper at /var/tmp/m5-f2-zh-costs.dpgFWrU0 uses its own
new store. Both MC2 calls pass all unchanged comparisons and key checks:
runtime/rewrite W967.976716/C3622.959388; Java-patch
W531.463607/C1971.659987. S6 equal: 189 entries; codex omits .codex alone.
Whole helper W1598.183/C5877.837161. Container CPU includes a short
compile-only preflight of the later external step-2 driver during MC2;
no other Achates or Gradle run ran beside it.

The subsequent short table-C check starts fresh at
/var/tmp/m5-f2-zh-patches.VWjF0Hpr with a new store. The catalog's first
Java patch per component applies, compiles and changes its dump:
lift-drop-check-index (633), own-off-alias-store-params-borrowed (17),
emit-tuple-drop-this (111), ir-reader-long-const-wraps-32 (141).
Exit 0, W116.397/C371.971578. It does not resume the cancelled old run.

Records, helper sources, native outputs, home lists and verified digests
are in domain-data/zh-checkpoint. Native closing-record streams are
compressed losslessly with raw SHA-256 checks; their empty final fields
are preserved. The session's store remains /cache/achates. Δ's existing
forced I6 and self-test are acceptance step 1's records; the new step-1b
series follows from its start. No gate or review request yet.
