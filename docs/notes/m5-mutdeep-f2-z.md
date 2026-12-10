# M5-mutdeep-f2: ninth-note comparison continuation (builder, 2026-10-14)

Continues 08aba3bb, before R2. The ninth note to the fourth amendment
and decision “M5-mutdeep-f2, step 1, two traced runs and the state the
first leaves” govern these runs. The earlier Y/X/U/H/V/O records stand.

`mutation/CompareTestReads.java` is the single Z1–Z4 comparison.
Its seven positional inputs are base T result, base start listing,
base end listing, planted T result, planted start listing, planted end
listing, and expected rows. Results may be gzip compressed. It compares
all RED classes as sets of class, call, flags, refused/opened, real URI.
Process, worker, order and command columns are read but are not J2's
comparison columns. A malformed result or listing stops with exit 2;
a nonempty start or differing series store roots also stops.

`--list STORE OUTPUT` records a listing with a store-listing/1 header
naming the root, followed by lstat kind and URI-encoded relative path.
The walker follows no link and lists every entry beneath the root.
OUTPUT is created new. This records the initial listing and, immediately
after each run, the end listing; listing does not modify the store.

For each run independently, a successful store row establishes a made
component. The first component absent from that run's end listing,
whose parent is held or is the root, becomes `<temporary>` in every
row beneath it. Descendant components and all comparison columns stay.
A refused-only name and an entry held at the end keep their names.
There is no pairing of one run's temporary names with another's.

Expected rows have the five comparison columns, with a file URI in
the last column. A plant's printed process number can instead name
`process<TAB>PID<TAB>red-class`: every row of that process is expected
in that class, using the entire run's projection. Literal process and
descriptor numbers in exact rows remain literal. Expected rows are
written from the plant's output before comparison, never from its trace.
Exit 1 names removed rows, unexpected additions and missing expectations;
exit 0 requires no removed row and exactly the expected additions.

`MutationCompareTestReadsTest` implements (z1)–(z7), as module cases
of the rule alone on private stand-ins (third note, item 6). Its only
checkout input is the declared mutation/CompareTestReads.java source.
The seven cases check cold temporary projection, a held drawn name,
a held keyed miss/hit, an inner temporary preserved, nonempty start
and CLI exit 2, exact/missing/extra/removed expected rows, and a literal
process number matching the printout. The process expectation uses the
same literal case. No fixture, hashed nest, M, build file or tracer rule
changes in this component.

Forced private-store I6 measurement, standalone self-test, foreground
T0 and ordinary hook are recorded below before the component commit.
Then base T and T1 run on the committed component, with one series'
store path beneath /var/tmp, no lower layer, old stores renamed aside
and start/end listings recorded. No commit occurs between series runs.
No acceptance, gate, Done or review request is claimed at this point.

## Component measurements

Forced I6 PASS: 413 fast + 16 gate-tagged tests, no failures, errors or
skips. The command is installDist followed by gateTest --rerun and
test --rerun, under ACHATES_CACHE=/var/tmp/m5-f2-z-module/store, initially
empty, and ACHATES_CACHE_BELOW unset. Whole forced command wall 166.387 s.
Gradle used its daemon; bash's child CPU (0.827 user + 0.085 system s)
does not include that daemon, and no cgroup interval was captured for
this run, so no isolated module CPU cost is claimed. The commands,
counts and comparison/MutateCommandTest XML are in j10-Z/module/.
The last small source edits were completed before the cases executed;
all seven comparison cases pass on the final component.

Standalone self-test PASS: wall 16.659 s, bash child CPU 41.653 user +
2.264 system s. Its new scratch store is /var/tmp/m5-f2-z-self/store,
with no lower layer. Both streams and the timings are in j10-Z/self/.
This is a development measurement, not the ordered acceptance.

Component foreground T0 PASS W109.9/C167.2/S240, Q4/f1.00; all steps
finished. Wall exceeds 60 s but judged CPU is within its share. Whole
printed output is in j10-Z/component-t0.log and docs/runs/M5.md. The
normal commit hook follows, with this container's ACHATES_CACHE unchanged.

## Clean-tree pre-R2 series on 7374400c

Series: /var/tmp/m5-f2-z-T.rRRfoVoJ. Base T, T1, V2 and O1 run on that
one commit, with no commit between runs. ACHATES_CACHE is the series'
store path and ACHATES_CACHE_BELOW is unset for each. Before T1, V2 and
O1, the previous store is renamed to store.base, store.T1 and store.V2,
respectively, and a new empty store is made at the same path. Each start
listing has only its header. Each end listing is made immediately after
T returns, before any subsequent reading, rename or cleanup of the store.
The last store remains at store; the renamed stores remain as evidence.
Every plant is restored after its run; every captured restored status is
empty. Only the plant source digests, output and traces are committed;
prepared plant sources remain in private scratch.

| run | Gradle | T | wall s | bash user s | bash system s | cgroup CPU envelope s | comparison |
|---|---:|---:|---:|---:|---:|---:|---|
| base | 0 | 1 | 181.575 | 234.763 | 26.071 | 261.397324 | before-R2 J8 classes only |
| T1 | 0 | 1 | 179.526 | 229.788 | 26.071 | 258.885267 | Z4 exit 0: 0 removed, 1 added, 1 expected |
| V2 | 0 | 2 | 178.618 | 232.726 | 25.313 | 259.511959 | required record append refusal |
| O1 | 0 | 1 | 182.448 | 237.398 | 26.404 | 264.351053 | Z4 exit 1: 18 removed, 23 added, 5 expected |

CPU envelopes are whole-container samples, including this session's
small preparation/read-only commands; they are not isolated JVM costs.
These are forced I4/I6 measurements, not acceptance or budgeted tiers.

Base T's record has its end row, all 59 retained copies verify, the two
Gradle models agree, and its red counts are 3,706 store + 166 checkout.
There is no red-T-own, red-unnamed or red-other. This records T5/T6's
before-R2 halves. T1 likewise has 59 copies verified and equal models.
After each run's own Z2 projection, base has 1,643 rows, T1 1,644; exactly
the expected docs/testing.md read-only open is added, with none removed.
Its expectation was written from the fixed path before the comparison.

V2 delegates /usr/bin/true through NativeTrace, then appends one line
to the delegated record. T exits 2 naming the record, owner position
295298 and the openat with flags 1025. Gradle passes, and the owner's
record is complete; no set comparison is claimed for this stop plant.

O1 is a fast test outside MutationNativeTraceTest. Its private stand-in
delegates /usr/bin/true, reads the --record argument of its own TracerPid's
cmdline, lists the record directory and copies directory using native
openat/getdents64, then opens the first copy read-only. It prints tgid,
tid, descriptors, paths and started process numbers. Its five distinct
expected rows are printed from those actual calls, never from a trace;
expected.tsv is written from that output before comparison (repeated
listing calls collapse only as J2's set already does). All five are
present and each is red-T-own. T counts seven such raw rows; 60 copies
verify and both models agree.

## Mandatory stop: O1's extra shard differences

The built comparison prints:

    Z4: base=1643 plant=1648 removed=18 added=23 expected=5

There are 18 removed and 18 unexpected added store rows, all openat,
flags 193, opened, for spec/F00.class through spec/F17.class. Every row's
.tmp component has been replaced by <temporary>, exactly as Z2 says.
The remaining difference is its held shard parent, not another temporary.
For example:

    removed: compile/0e/<temporary>/spec/F17.class
    added:   compile/76/<temporary>/spec/F17.class

Both corresponding end listings hold their shard directories and keyed
entries. The expected O1 rows are all present; there is no missing
expectation. This is an extra difference, so the ninth note's Z4 requires
a stop to the architect, never a rerun or a row dropped.

Read-only diagnosis, no new achates/Gradle/tracer run:

- PackPlanTest.fixturesOfADirectoryShareAPackageUpToTheChunkAndEachGoldenBlockIsInIt
  makes the eighteen F00–F17 stand-ins from a two-entry Map.of("inc", …,
  "dbl", …). Its fixture helper writes methods by methods.forEach, without
  ordering (PackPlanTest.java:107; call at :143).
- CompileCache.key hashes the source file name and bytes, compiler/version,
  flags and compile class path. Its store writes a temporary beneath the
  first two hex digits of that key, then moves it into its keyed entry.
  No CompileCache byte was changed.
- javap of the retained F17 class files shows inc then dbl in base, dbl
  then inc in O1. The two class files and javap outputs are retained in
  O1/. Base F17's key is
  0e3abbd20ed79dc7d194db723cd48869a7efb100d7f2ca25cdef63dd78ccc64d;
  O1 F17's is
  7651f0c13edf44d7813566b737ed5c6dd090c887b7ebbbcefbc9f4c7448691c5.
- javap of this JDK's ImmutableCollections and MapNIterator shows SALT32L
  and REVERSE chosen at class initialization (including System.nanoTime
  when CDS supplies no seed), and used by the map's iterator. The local
  JDK source archive was absent; the bytecode readings are retained.

Together these readings explain the shard changes as the private
stand-in's method order changing with the JVM's immutable-map iteration.
No execution-time map-order instrumentation was added. This is a fresh
value that reaches source bytes and then a held key prefix; Z2 names only
the made-and-removed component, leaving that held prefix unchanged.
Sorting PackPlanTest's stand-in methods would change a case not named by
the nine notes; masking a held shard would widen Z2. Neither is done.
The exact question is under Needs a human: name the repair/procedure for
this class, or identify the approved sentence already deciding it.

Stopped before Y's T plant, R2/private-empty-store MutateCommandTest,
J3/S10/post-R2 T1–T8/W1, item 14 completion, items 15–19 and the ordered
acceptance/gate/route comparison/review. No gate, acceptance, Done or
review request is claimed. Prepared Y sources were never installed or
run. No plant is committed; git status is clean after O1's restore.
Full start/end listings, results, complete records, measured copies,
printed expectations, comparison, timings, statuses and hashes are in
j10-Z/{base,T1,V2,O1}/. The ordinary foreground T0 and hook follow on the
restored tree with the container's ACHATES_CACHE unchanged.

Stopped-checkpoint foreground T0 PASS W4.6/C5.1/S240, Q4/f1.00.
Its full printed output is in checkpoint-t0.log and docs/runs/M5.md;
this memoized tier check is not another reported CLI module run.
Evidence SHA-256s are checked before the ordinary checkpoint hook.
