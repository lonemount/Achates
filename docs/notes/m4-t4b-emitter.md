# M4-T4b: emitter and bridge inspection

## Names

`docs/naming.md`, Names / Overloads, is the approved specification from
M4-T4a. The suffix preserves the raw JVM parameter and return descriptors,
including arrays, class names, narrow types and `V`. Quoting and forbidden-word
spelling apply to the whole final component. Constructors count as `new`,
including collisions with a bytecode method named `new`. Both independent
implementations now use that rule; unit tests compare their spellings.

## Lean structures

Inspected the [Lean reference, inductive types and structures](https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/).
A structure has one constructor and Lean generates projections and recursors.
The approved `#T` namespace and `#` field components keep these generated names
apart from application methods. Updates use Lean's structure update syntax;
the generated projection/update lambdas contain only their own binders.
The pinned toolchain's builds remain the executable check of this syntax.

## Implementation checkpoint

The M4 entry guard is removed. `Types` contains the structures selected by the
checker's exported classifications, and `Bridge` their `Fmt.obj` codecs. A module
test supplies a checked final-shaped class under a `class` record and proves the
emission is identical; no record-kind check decides a structure or codec.
The four re-emitters and M3-D2spike still require the reviewer step from
plan/M4-tasks.md before round 1.

## JVM defaults and field write-back

Inspected [JVMS 21, new](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.new): allocation initializes instance fields to defaults, and construction is completed by an initialization method. The receiver passed to a constructor therefore starts at the zero object when allocated and keeps the object so far for a constructor-chain call.

`Java.putfield` returns a structure value, and `Java.getfield` accepts an optional structure. Upward replacement wraps each new parent in `Option.some`, just as array replacement does. Call write-back reads only down to the last parent, then updates its last slot and ascends. An earlier write-back can have changed that root; result-local assignment follows all write-backs so indices still read the call-time locals.

## Checkpoint validation (2026-10-06)

The normal Gradle `test` plus CLI install passes (147 tasks; final run 86 s).
All 992 IR documents, 992 manifests and 4,960 Lean modules match the active
goldens. The first path-store refactor changed two `Assigned/Funs.lean`
temporary names; reserving the operation temporary at every store restored
both without changing any golden. The complete affected smoke command passes:
1,305 methods in 15 generated units, 76,992 rows, zero mismatches, timeouts,
not-modeled methods or errors. The first t0 attempts exhausted their 60-second
budget at Gradle or the smoke step; the standalone commands completed with the
same inputs and settings. No time budget or input count was changed.

Call independence was checked against ownership 5.1 rule 3(b), and the
implementation at `MethodAnalysis.independent`: overlapping written argument
trees are rejected even when their individual written fields differ. Whole-tree
write-back therefore cannot erase a permitted overlapping write-back. Arguments
that share a root at different sibling paths reread that root for each write-back.

The installed Lean source `Init/Data/List/Basic.lean`, `List.lookup`, was also
inspected: association lookup returns the first matching key. Object codecs
must use unique field names and look up members by name to accept arbitrary
JSON member order. The bridge uses unique schema names and decodes object members in declaration
order. Unknown members precede missing fields, and both precede field values.
Its generic reconstruction theorem requires inverted child codecs, distinct
names, lookup of each original field, and setters covering every field.
`Ty.toType (.obj ..)` is `Empty`: only generated `Fmt.obj` knows the actual
structure type. Existing primitive/array round-trip proofs remain valid.

## Bridge and model verification

All six M4 specification examples build in one generated package; exactly 23
methods are accepted (8 object methods, 5 dispatch methods, 3 throws and 7
methods with general descriptors). Their 138 comparison rows agree with the
JVM, with whole written objects in post-state and constructor receivers omitted
from inputs. The rows satisfy `nonnull(p)` (`docs/ownership.md` initial state,
`docs/promise/assumptions.md` §2); a null receiver of a method with no dereference
is outside that claim and cannot be used to demand an extra invocation check in
the emitter. Null object decoding is checked independently by bridge proofs.
The model tests use the existing value codec and small reflection helpers. For
these specification classes only, the helper runs a side-effect-free constructor
then sets every field from the input; this is test setup, not the production
constructor-bypass harness of M4-T15b.

All 66 M4 value vectors pass in `BridgeM4Vectors`: the generator resolves the
vector class table to explicit schemas. Cyclic table entries are unfolded to
the JSON reader's fixed bound; generated checker-admitted classes are acyclic.
Unsupported signatures become an uncodable object-array schema and test
refusal before JSON parsing. This checks the value reader/writer and schema
validation, not a runtime class-table descriptor parser. The primitive-only
descriptor API still refuses objects without a table.

Writer bounds were checked against `ValueCodec.writeValue/writeValues` and
`Json.value`: depth starts at zero for the line object, the return is at depth 1
and post elements at depth 2, and depth 32 is permitted. Thus return values have
32 remaining levels including their final scalar/null, post values 31.

## CLI constructor read-back and pending harness work

The checkout's `frontend/cli/RunCommand` calls `MethodId.parse` and
`ValueCodec.decodeInput` without a class table; `frontend/jvmrun/MethodId` parses
object descriptors through the primitive-only API. Ordinary object signatures
therefore need M4-T15b's integration, outside builder-trusted's paths.
Constructors with primitive declared parameters already pass this parser:
`<init>(II)V` has no object in its raw descriptor. The generated bridge returns
the constructed object, as value-format section 5 requires. `RunCommand` copies
the executable's outcome lines rather than decoding them against `V`.

`ObjectsRunTest` runs the CLI's real `Main.commandLine()` with the generated
executable and constructor inputs, checks exact canonical output bytes, then
reads the object result with Java `ValueCodec` and its class table. This tests
M4-T4b's required `achates run` read-back without changing the CLI or harness.
The example package also checks every accepted method directly through the
same registry protocol, including object parameters, receiver post-state and
object returns. No active golden or verdict fixture was edited.

## Object checkpoint acceptance

`./gradlew :frontend:emit:test :frontend:own:test --console=plain` passes in
124 seconds. The full normal Gradle test and CLI install also pass (56 seconds,
147 tasks). The hand-written path package builds and runs: a call writing two
sibling `box.left.w[0]` / `box.right.w[0]` rows keeps both changes, every narrow
field read/write uses the declared width, and a class-typed null local is typed
explicitly. Runtime-name tests cover all 87 sealed operations and every M4
example. `lake build AchatesProof` passes (39 jobs). Return/post depth boundary
checks also pass in `BridgeM4`.

The final active goldens are unchanged: 992 IR documents, 992 manifests,
4,960 Lean modules, zero differences or missing outputs. No golden was rewritten.
The first object-checkpoint t0 run was budget-only: content hash 1.1 s,
Gradle cancelled at 58.3 s, runtime build ok at 0.1 s, total 60.5/60 s.
The same standalone Gradle command completed successfully before the retry.

CLI dependency probe (exit 2, before any executable call):

```
bin/achates run --lean-exe /bin/false --method 'p.A#make(I)Lp/A;' --inputs /tmp/m4-t4b-cli-input.ndjson
achates run: unsupported-type: class p.A is not read in achates-value/0.1: the class is not in the table
```

This uses a valid one-line integer input, and proves `MethodId.parse` rejects
the object return before it checks the executable. M4-T15b still needs to supply class tables for ordinary object signatures and
instance receivers. The primitive-parameter constructor uses the CLI already
available, as described above.

The second object-checkpoint t0 was budget-only at smoke: every preceding
step passed (hash 1.5 s, Gradle 1.2, install 0.6, lint 1.0, fixture build 2.8,
list 1.1, goldens 3.2, runtime 0.2). Smoke was cancelled at 46.5 s of its
46.4 s remainder; total 60.1/60 s. A runtime bridge change invalidates the
whole-runtime memo key before M4-T10, selecting all 8,169 methods in 864 units.
The exact smoke command is therefore completing standalone before another
budget-compliant t0, with unchanged settings and input counts.


Final module acceptance after adding the actual CLI constructor check passes in
77 s (89 Gradle tasks). Its two canonical constructor results are exact and
both read as typed object outcomes with the Java class table. The final smoke
command completes in 656.4 s: 8,169 methods, 864 units, 413,049 rows, all pass,
zero mismatches, timeouts, unmodeled methods or errors; 126 units memoized.
It used the original smoke settings and count, not a larger budget in t0.
The standalone rebuild populated the unchanged memo mechanism.


The implementation t0 passes in 25.2/60 s after the standalone smoke rebuild:

| Step | Result | Wall seconds |
| --- | --- | ---: |
| Content hash | ok | 1.4 |
| Gradle fast tests | ok | 2.3 |
| CLI install | ok | 0.5 |
| Fixture lint/build/list | ok | 0.9 / 2.0 / 1.2 |
| Active goldens | ok | 4.8 |
| AchatesExec | ok | 0.2 |
| Affected smoke | ok, 8,169 memoized passes | 10.0 |

No check or comparison was bypassed. The normal commit hook runs t0 again.


## Gate and deep scope

The implementation is committed as `a10902cd`; its normal hook t0 passes in
30.1/60 s. `make gate` is run once. `AFFECTED=1 make deep` is run once with the
same profiles and input counts. Plan/M4-tasks.md line 64 reserves the 9,999
program generator for M4-genrun1/2 and says to record it as not run.
The current deep runner has no task-scope switch for that final generator.
Its `ACHATES_CLI` override points to a temporary wrapper that executes the real
CLI for every command except precisely the `--no-fixtures --generated 9999`
launch. If reached, that excluded launch exits 125 and prints NOT RUN, so the
table cannot claim a generator pass. No repository runner, hook, budget, input
count or comparison is changed. The generator step is recorded as not run.

Run tables live in this note: `docs/runs/**` is outside builder-trusted's path
allowlist. The review request links this record.


### Gate result: reviewer fixture handoff required

`make gate` once at `a10902cd`: **FAILED, 470.0/600 s**, not a budget or cap
failure. `review/M4-T2b` alone failed on two stale pins: its driver expects
`EMIT c01_use_mk STOP ... M4-T4b`, whereas the emitter now writes the accepted
call; and `expected/probes.txt` expects `d08_this_chain UNNAMED ... type V`,
whereas full raw constructor descriptors are now named. Its 197 ownership
expectations have zero differences, all 180 accepted probe methods and 1,485
accepted random methods agree with its JVM value model, and all four plants
are seen. Neither the driver nor its pin was edited.

The reviewer must derive the new guard and constructor naming expectations
from the M4-T4a text in `tests/fixtures/review/M4-T2b/tools/judge2b.py` and
`expected/probes.txt`, in addition to the task's required four re-emitters and
M3-D2spike step. Those paths are outside builder-trusted's allowlist. Therefore
M4-T4b remains in progress, with review requested; it is not a Done line.
Gate was not rerun.

Explicit cancellations: M3-T3c, M4-T3a and quick differential. The rest of the
queued reviews, whole-golden/role steps, quick conformance and evidence had not
completed or started before the failed set stopped the queue. Standalone active
goldens and smoke had already passed; these do not stand in for the canceled
quick differential or evidence.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.4        -        -
install the achates command                  ok                  0.5    596.4      0.4
achates fixtures lint                        ok                  1.6    594.5      0.8
achates fixtures build                       ok                  3.7    592.8      2.4
achates fixtures list                        ok                  1.5    589.1      1.2
no forbidden keyword in AchatesExec          ok                  0.0    587.4      0.0
mutation runner self-test                    ok                  4.9    587.3      3.7
make check-promise                           ok                  0.4    582.3      0.0
lake build AchatesExec AchatesProof conformance ok                  1.3    597.5      0.7
review fixtures: M4-T2b                      FAILED (1)         94.9    230.4     33.4
gradle build                                 ok                 10.1    594.5      0.7
review fixtures: M0-T6                       ok                 72.1    470.2     23.3     1.00     23.3    153/7524ms
review fixtures: M3-R2                       ok                166.0    336.0     39.5     1.00     39.5   883/98996ms
review fixtures: M3-T11                      ok                 47.9    195.3     17.9     1.00     17.9   367/25521ms
review fixtures: M3-T12                      ok                133.2    469.9     17.0     1.00     17.0   488/49612ms
review fixtures: M3-T3c                      cancelled             -        -        -
review fixtures: M3-T4a                      ok                197.8    397.7     38.5     1.00     38.5 1034/134163ms
review fixtures: M4-T3a                      cancelled             -        -        -
build of generated code                      ok                275.4    471.0    144.6
determinism check (extract, lean twice, cmp) ok                239.4    470.6     85.9
diff --profile quick, fixtures + generated   cancelled             -        -        -
coverage rule (achates coverage)             ok                  4.3    587.5      1.5
licenses of the public fixtures (achates licenses check) ok                  1.0    587.4      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    129.8  took   6.1  cpu   2.0  factor 1.00
  at    155.8  took   3.9  cpu   1.8  factor 1.00
  at    179.7  took   8.7  cpu   2.0  factor 1.00
  at    209.1  took  12.3  cpu   2.0  factor 1.03
  at    241.4  took   6.2  cpu   1.9  factor 1.00
  at    267.6  took   8.1  cpu   2.0  factor 1.01
  at    295.7  took  12.3  cpu   1.9  factor 1.00
  at    328.5  took  13.3  cpu   2.1  factor 1.08
  at    361.9  took   5.8  cpu   1.9  factor 1.00
  at    387.8  took   7.7  cpu   1.9  factor 1.00
  at    415.5  took   3.9  cpu   1.9  factor 1.00
  at    439.4  took   4.1  cpu   1.9  factor 1.00
total                                        FAILED            470.0    600.0
make: *** [Makefile:21: gate] Error 1
```


### Affected deep result: array-overload review pins

`AFFECTED=1 make deep` once at `a10902cd` (with only the explicit generator launch
exclusion described above): **FAILED, 313.3 s**, in the gate prefix at
`review/M3-T3b`. No affected Gradle deep tests, deep conformance or deep
differential started. Generator at scale: **not run**, not reached; the wrapper
was never called for its excluded launch. The invocation was not rerun.

`Overload.java` is a document newly admitted by the required full descriptor
suffix, which includes arrays and `V`. Its header explicitly anticipates the
refusal pin changing to three entries when suffix spelling is implemented.
Both `expected/javac/Overload.own.txt` and `expected/ecj/Overload.own.txt` still
pin DOCUMENT REFUSED for `[`. `tools/Judge.java` also compares the names as
plain identifiers (`review.Overload.f_[I_I`), whereas the naming text requires
quoting the component containing `[`: `review.Overload.«f_[I_I»` and
`review.Overload.«f_[[I_I»`. The 72 model runs for each compiler have zero
divergence. Other expectation files are equal, random checks and plants pass.
The reviewer must derive these spelling/admission updates independently. No
reviewer expected file, fixture or driver was edited by the builder.

Explicitly canceled: M1-T6, M3-T16b, M4-T2b and the quick differential. The rest
of the queued review sets and gate checks did not finish or start. M3-D2spike
passed in this run; its task-specific extension is still required before
M4-T4b round 1.

```
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.4     none      0.5
achates fixtures lint                        ok                  1.1     none      1.6
achates fixtures build                       ok                  2.6     none      4.3
achates fixtures list                        ok                  1.7     none      2.4
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  4.3     none      3.9
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.3     none      0.0
review fixtures: M3-T3b                      FAILED (1)        144.7     none     37.8
review fixtures: M1-T6                       cancelled             -        -        -
review fixtures: M3-D2spike                  ok                119.1     none     36.5     1.00     36.5   764/79189ms
review fixtures: M3-T16b                     cancelled             -        -        -
review fixtures: M4-T2b                      cancelled             -        -        -
review fixtures: M4-T3a                      ok                 74.5     none     25.2     1.00     25.2   458/44707ms
build of generated code                      ok                 59.3     none     39.1
determinism check (extract, lean twice, cmp) ok                211.4     none    138.0
diff --profile quick, fixtures + generated   cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.7     none      3.2
licenses of the public fixtures (achates licenses check) ok                  0.8     none      0.5
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     80.9  took   5.5  cpu   1.9  factor 1.00
  at    106.5  took   5.4  cpu   2.0  factor 1.00
  at    131.9  took   5.1  cpu   2.0  factor 1.00
  at    157.1  took   5.6  cpu   2.0  factor 1.02
  at    182.7  took  15.1  cpu   2.0  factor 1.02
  at    217.8  took  12.9  cpu   2.0  factor 1.03
  at    250.8  took  11.6  cpu   2.0  factor 1.02
  at    282.4  took   5.6  cpu   2.0  factor 1.01
total                                        FAILED            313.3     none
make: *** [Makefile:23: deep] Error 1
```

The final handoff t0 passes in 11.1/60 seconds (only status, note and review
request changed; the affected differential reports no changed result). Its
normal commit hook must pass again. No gate or deep invocation was rerun,
and M4-T4b remains under Tasks in progress with the exact reviewer continuation.
