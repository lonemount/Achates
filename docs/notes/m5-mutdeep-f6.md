# M5-mutdeep-f6 checkpoint

Implements decision "M5-mutdeep-f2, round 6's form", items 4(d), 8 and 9,
read from branch M5-mutdeep-f2 at `24d99e6f`, on main `ef648c1a`
(f4 and f5 merged).
The operator reserved the host for f7's timed slot and then C1's deep run:
this session performs scoped checks and T0, commits a checkpoint, and runs
neither the gate nor a catalog/deep measurement. The gate and Done line
belong to the continuation.

## Readings of the current APIs

- `frontend/diff/.../Report.java` prints an error's note as
  `<method> (<unit>): error: <note>`. `MethodResult.ERROR` means the run
  could not be made; a timeout or crash input row is `FAIL`. The shared
  suite reader counts distinct L1 method/unit details against the summary's
  error count. Bare L1 text, duplicate details and missing details cannot
  establish that every error came from the code.
- `MutationRows` has no return/post-state type metadata. `Json.parse`
  identifies top-level timeout/fail members; `ValueCodec.decodeOutcome`
  validates those outcome kinds without needing those types. Defined
  outcomes keep oracle detection, and unreadable/both-timeout/both-diverge
  keep error detection. The tests use `Sides.TIMEOUT_LINE` and
  `ValueCodec.encodeOutcome`, including every fail code, on either side
  in differential and conformance records.
- `EvidenceCommand` prints one failed-method line per judged failure;
  `why` joins manifest problems and failed checks with semicolons. Its
  `--show` truncation is `... <count> more`. The runner requests
  `Integer.MAX_VALUE`, rejects truncation and requires distinct printed
  failures to match the summary. This also rejects resolver failures
  without a complete failed-method report and expected-result differences
  with no failed method.
- `EvidenceJudge` writes missing differential results, differential
  statuses, missing witnesses, unknown evidence kinds and witness failures.
  `MonitorRun` adds `could not run`, `did not finish`, `interrupted`,
  `threw`, and an incomplete observed fixture call. The last form is
  `a fixture call did not complete through an observed return or exception
  handler`; it is included alongside the decision's named forms because
  no completed activation establishes a code failure there. Mixed oracle
  and harness failures are harness errors. Each form has a stand-in check.
- `Resolver.witnesses` reports an absent class, no static method, several
  static methods, or an invalid descriptor as `witness '<id>' ...`.
  `EvidenceJudge` puts these messages directly into failed witness checks,
  with `(none)` for a missing monitor witness. They are harness failures
  too, as are separate reason-coded resolver lines beside another method's
  oracle failure. An evidence L1 catch has error detection rather than
  being labeled a heap violation by the word `diff+monitor`.
- `URLClassLoader` with the platform loader as parent excludes the source
  launcher's classes. `Class.forName(name, false, loader)` does not run the
  inspected class's initializer. The self-test's install contains a
  `RunCatalog` exception with a failing initializer: it must resolve from
  the jar despite the identically named source-launched class; a type found
  only in the launch must not resolve. Existing private-exception checks
  remain in place.

## Validation

Claim `9574d333`: foreground nice-19 T0 passes, W53.3/180 s,
C/f57.0/240 CPU s; its normal commit hook passes, W9.5 s,
C/f10.5/240 CPU s. No hook bypass or host-load wait.

The final scoped Gradle command passes in 1m45s:
`nice -n 19 ./gradlew :frontend:cli:test --tests 'achates.cli.MutationRowsTest' --tests 'achates.cli.MutateCommandTest' --console=plain`.
MutationRowsTest is 5/5 and MutateCommandTest 7/7, with no skipped tests.
That command also runs CLI's module-level gateTest: 14/14 pass. This is
not `make gate`. The installed route,
`time nice -n 19 bin/achates mutate --self-test`, passes on the final code:
W29.823 s, process user27.352 s and system1.000 s. These process timings
are not a tier/container CPU measurement.

The first scoped run found a duplicate local variable in the added
self-test, corrected before any commit; the passing second run was
followed by final review's resolver-form and L1-detection additions and
the final passing command above. An attempted `/usr/bin/time` wrapper was
unavailable and started no test; the shell's built-in `time` was used.
No gate or deep measurement was run, and no host-load wait or resource
change was made. The task stays under Tasks in progress until the
operator's gate continuation. T0 and commit-hook results are recorded in
`docs/runs/M5.md`.

Implementation T0 first hit its wall limit in the Gradle test step:
W180.4 s, judged CPU157.7/240 s, f1.00, Q4/1, reported host load11.75.
The immediate retry passes: W78.6/180 s, judged CPU168.2/240 s,
f1.00, Q4/1, every step ok. Both tables are retained in the run record.
No load wait, hook bypass or change to a test/budget/limit was made.

## Direct-driver compatibility

The `--deep` branches of reviewer sets M3-T18, M4-F4 and M5-F3a still use
direct source launch without an explicit class path. Those invocations
now need their own empty directory passed via `--class-path`, or the CLI
route. Their gate portions do not execute those lines. No reviewer fixture
was edited by this builder; a reviewer can refresh the deep drivers.

## Gate continuation

2026-10-11: checkpoint `06cdd54b` stands. Main `62c3d22a` merges at
`a3bd8e3c`, retaining f7's DEEP_MUTATION switch. Rule 5's STATUS comparison
finds no stale task lines restored by the union driver. The required
foreground Gradle command passes; the merge hook's T0 passes,
W9.0/180 s, C/f10.7/240 CPU s, Q4/1, f1.00.

One foreground `make gate` in the operator's reserved four-core slot
passes, exit 0: W619.6/1800 s, C/f1861.5/2400 CPU s, Q4/1, f1.00.
All 105 checks and 83 review sets pass (65 fresh, 18 memoized), no cap
failure, cancellation or wall-limit termination. The complete table,
probe readings and result summaries are in `docs/runs/M5.md`,
"M5-mutdeep-f6 — completion after main 62c3d22a". The checkpoint's scoped
acceptance stands, and the gate's mutation self-test also passes.
STATUS moves f6 to Done; the normal completion hook enforces T0 again.
No extra tier, deep/catalog measurement, host-load wait, cap/resource
change or push. No review-triggering path changed.
