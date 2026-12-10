# M6-P1-f1: round-2 F1, census by output API

Builder, 2026-10-14. Starting head `d25228ab`; lane S, cpuset 12–15,
untimed. This repairs the census test. The runtime remains the version
reviewed at `b41dd0fd`; parts 1–6 approval and both limited-review verdicts
remain in `docs/reviews/M6-P1-f1.md`.

The governing statement is FR3, `git show M6-P1:plan/M6-tasks.md`, part 7b:
a main source of any of jvmrun, conformance, diff or verify reads a child's
output only through the construction. Part 7's merge note (d) expressly
allows LeanRunClient, whose reply is framed. PLAN §9.4 and §10.3 apply.

## Enumeration and named roles

`OutputConstructionTest` parses all Java sources in the four declared
Gradle input directories, including new files. It uses the pinned JDK's
`JavacTask.parse` and `TreePathScanner`, without attribution, compilation
or executing a product class. This recognizes Java syntax, Unicode escapes,
comments, string literals, qualified names, lambdas and method references;
missing/unparseable input fails. The review harness still calls the same
census test method, compiling its one source file against the installed jars.

The inventory is by API, applied to every source, before exemptions:

| API family | Permission |
|---|---|
| Process `getInputStream`, `getErrorStream`, `inputReader`, `errorReader` (including charset overloads) | Only the named raw reader or diagnostic drain below; deferred method references fail closed. |
| ProcessBuilder `redirectOutput`, `redirectError` | Only a direct DISCARD or INHERIT constant; their explicit static imports are recognized. A File, Path, `toFile()`, Redirect variable, getter, or any other target fails closed. Declarations that shadow a constant or its qualifying type/package are refused; foreign type imports cannot grant this exception. |
| ProcessBuilder `redirectErrorStream` | False is harmless; true is confined to the named Lean whole-output methods. A computed value or deferred reference fails closed. |
| Redirect `to(File)`, `appendTo(File)` | Rejected, including calls through variables, bare static calls and references. These one-argument signatures cannot be confused with the existing two-argument ObjectValues.to(Datum, ValueType). |
| ChildLines | Only the Lean branch of BatchProcess.attempt, whose first statement must dispatch a JVM to attemptJvm. |
| ChildOutput | Only Harness.capture, buildRunner, runVectors, Fingerprints.capture, and its own read/drain implementation. |
| EvidenceChannel, EvidenceFrames | Construction references only in the worker's two-argument constructor, BatchProcess.attemptJvm, EvidenceChannel.connect, WorkerMain.main and JvmBatch.main as appropriate. The worker's two uninitialized channel/frame fields only declare storage. |
| SocketChannel, ServerSocketChannel, Socket, ServerSocket, Channels | The only raw socket construction is ServerSocketChannel.open in EvidenceChannel's constructor, with its two uninitialized socket fields. Other acquisitions/adapters are refused. Raw reads in EvidenceChannel are confined to connect's handshake and drainDiagnostics; adding a different reader method is refused. |

Type imports acquire no bytes and are ignored. Static imports of reader
members and redirect factories are rejected, so an unqualified call cannot
hide their origin. Unqualified Process accessor calls are rejected too.
The two existing non-Process getInputStream calls retain narrow exceptions:
HeapMonitor.computeCodeHash's `jar.getInputStream(e)` and
Hashes.jarContents' `zip.getInputStream(e)`; both take an entry argument,
whereas Process.getInputStream has none.

Every exception names a method and its direct declaring class, never an
entire file. Extra overloads of an exempt nonconstructor method fail closed. Raw reads in
ChildLines are confined to its constructor; ChildOutput's to drain. The
EvidenceChannel.connect exceptions are narrower still: stdout and stderr
must be direct arguments of `drainDiagnostics`, in `drains.add(...)`.
A read before that drain, or a helper added to that file, is rejected.
BatchProcess's stderr belongs only to its named drain thread in the Lean
attempt. LeanRunClient.request's stdout belongs to its reader thread and
stderr to its drain thread (the plan's merge note (d), and reviewer L1).
The socket frame reader remains the route used by Worker.pump and
BatchProcess.attemptJvm; its bytes originate in EvidenceChannel.connect,
not a Process standard stream. Child-end frames are in frontend/value,
the explicit FR3 placement that the earlier census documents.

The API-family regression tests exercise accessors, overloaded readers,
method references, split/commented calls, Unicode spellings, both redirect
channels, File/Path/Redirect targets, factories and deferred factories,
stream merging and reader classes in every module. They also verify direct
DISCARD/INHERIT and false merging, ignore string/comment examples, and
reject readers added to other methods of construction files or to an
additional overload, raw socket factories/adapters, a raw socket read in a
different construction method, and a shadowed redirect constant. API-family
rejections assert the policy diagnostic, not merely any parser failure.
These are syntax-policy checks, not product execution.

## Acceptance on lane S

The unchanged reviewer whole set:

```sh
bash tests/fixtures/review/M6-P1-f1-p7/run.sh .
```

**PASS, exit 0: 40 ok, 0 failed.** C- and L1 pass; all compiled C0–C13
plants are caught. The worker, batch and held/killed reply checks pass.
Every achates/JvmRunner probe uses that script's scratch store. Complete
output: `m6-p1-f1-data/census-class/reviewer.log`. Untimed acceptance,
not a review cap record.

Full module acceptance (fresh tasks; gate-tagged cases included):

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/census-class/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:diff:test :frontend:cli:test \
  :frontend:value:test --rerun-tasks --console=plain
```

**PASS, exit 0: 950 tests, no failures/errors/skips**, all 116 tasks executed
in Gradle's 3m23s. Normal/gate counts: verify 105/1, jvmrun 177/8,
conformance 209/4, diff 58/0, CLI 303/37, value 48/0. The two added census
regressions account for the increase from 948. These are the same module
acceptance inputs and profiles, not a raised generated-input count. The
five named modules total 902; value adds 48. All 50 gate-tagged tests ran.
Output: `m6-p1-f1-data/census-class/acceptance.log` and
`acceptance-summary.txt` (JUnit XML totals read immediately after the run).

The final scan also includes the construction's raw socket APIs and rejects
a local File named DISCARD shadowing its static import, with regressions in
the existing API-family/scope tests. Incremental module commands (no
`--rerun-tasks`) recheck each final scanner change while retaining passing
tests of unchanged production code. The unchanged reviewer whole set is
also rerun against the final scanner.

Final incremental module acceptance **PASS, exit 0**, Gradle 1m34s:
4 tasks executed (test compilation/check, normal tests and gate tests),
112 up to date. Final JUnit totals remain **950 tests, no failures/errors/
skips**, including the three census tests and all 50 gate-tagged cases.
`final-acceptance.log` and `final-acceptance-summary.txt` retain the results.
The preceding constant-check increment also passed (1m35s, 4 executed /
112 up to date), retained in `constant-acceptance.log`.

Final unchanged reviewer whole set **PASS, exit 0: 40 ok, 0 failed** on
the final scanner, including C-, C0–C13 and L1. Complete output:
`m6-p1-f1-data/census-class/final-reviewer.log`. This is still an untimed
lane-S acceptance run, not a cap record.

## Lane-T hand-off

This is lane S, so no gate, Done declaration or new review request here.
The person's task instruction and plan/M6-tasks.md's Every task lane rule
require `M6-P1-f1 · ready for its gate on lane T` after acceptance, then a
commit and session end. The operator continues on lane T, runs one plain
foreground make gate, records its complete table in docs/runs/M6.md, moves
the task to Done, and requests limited review round 3. The plan explicitly
requires that gate for this test-only repair. No trusted-path change or
affected deep is required. Ordinary T0 and the normal hook use this
container's own unchanged `ACHATES_CACHE=/cache/achates`; no load wait or
hook bypass.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W9.9/180 s, C/f11.7/240 CPU s, Q4/1/f1.00. Complete output/table:
`m6-p1-f1-data/census-class/t0.log`. The normal commit hook enforces T0
again; the container's ACHATES_CACHE stays unchanged. No trusted/review-
trigger path differs from main on this branch, so this lane-S hand-off
does not modify the review request or run an affected deep.
