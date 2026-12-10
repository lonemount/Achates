# M5-mutdeep-f2: Б2/Б3 validation; stop at K5a's aggregate row

Builder, 2026-10-16 to 2026-10-17. Б2 is committed at ab7b3b2d and Б3
at d8380e45, each separately with its cases. Б1 and Б4 stand. This is a
stop record, not completion or a review request. No product code changed
after d8380e45, and no stopped line or series was resumed.

## The stop and its source

The first full K(d), on d8380e45, ends with exit 2 at K5a line 2:

```text
INCONCLUSIVE: K(d): K5a own K5 result reached its limit: diff javac/review/M5-mutdeep-f2-K5/K5Plant /var/tmp/m5-f2-b23-K.uV1XsF4x/K/K5a/line-2; repeat once with --rerun
```

This is **my Б2(c) reader defect**, not an observed unplanted limit or a
host failure. K5's listed differential prints unit rows and failed-method
details. The kept stdout has:

```text
line 3:  2 methods, 0 pass, 61 rows, 59 mismatch, 1 timeout; unit javac/review/M5-mutdeep-f2-K5/K5Plant
line 19: wrong(II)I: fail, 60 rows, 58 mismatch, 0 timeouts
line 20: slow()I: fail, 1 row, 1 mismatch, 1 timeout
line 129: 4223 methods in 16 units: 4113 pass, 110 fail, 0 not modeled, 0 errors; 190630 rows, 1616 mismatches
line 130: 0 JVM timeouts, 1 model timeout, 0 crashes
```

The unit's one timeout is the same intended S timeout as the slow method's
one timeout. There is no additional limit. KRows keeps both forms in its
report map (KRows.java:94): the unit by its name, and failed-method details
with `detail:`. K5.unplantedFailure at lines 86–92 iterates that map and
exempts only names matching S's method and N55's W method. It then treats
the aggregate unit row as another result and raises Inconclusive. The new
module case in B2Cases constructed method rows and did not cover this
unit-plus-details input. Both the guard and its case are mine.

Б2(c) requires S's limit to remain `six`'s, and W's limit to remain N55's.
A blind repeat would meet the same report shape; this is not N47's own
resource limit. No --rerun was taken. The named amendments do not specify
how my reader should account unit aggregates alongside their details;
repairing it changes a guard, outside the operator's narrow standing
clarification on an own script's missing argument/path/initialization/wiring
with no guard or comparison change. The task's instruction to stop when a
line does not run as required therefore applies. The architect needs to
name the aggregate/detail reading and its cases, preserving detection of
unplanted limits/crashes and N55, and specify the subsequent acceptance
sequence/count. No row is skipped or comparison weakened here.

K5a's fixture build and conformance completed. Its differential returned
1 with the expected planted failures and sole intended limit; the reader
stopped before `six`. K5a's evidence, K5b–K5d, G1/gate, acceptance T0/route
comparison and the new review request remain unrun. The old five step-4
acceptance runs remain records and were not run again. Ψ4 was not built.

## Ordered validation that passed on d8380e45

- Standalone `bin/achates mutate --self-test`: exit 0, W16.392/C43.948.
- Exact forced I6: installDist, then gateTest --rerun and test --rerun;
  exit 0, 496 fast tests in 69 suites and 17 gate tests in 8 suites,
  zero failures/errors/skips/fills. Envelope W270.256/C267.972.
- New base T alone, with Z1's new empty store and no lower: Gradle 0,
  T 0; equal task models, 9 worker roots, 0 red, T-fill 0. T-unknown 3
  is informational by Ψ3. Z4 removed=0/added=0/expected=0. The whole
  297317-line record's compressed digest and all 67 delegated copies
  verify. W265.237/C242.008 is a measurement, not a tier budget claim.
- Traced K(a), K(b), K(c) shape and keep: all exit 0, zero differences
  and zero red; 38 jars each side and the three keep methods unchanged.
- Review reproducers: `race literal` all ok, plain stops 0 of 20 and
  five exact `0 openat -13 unnamed`; `RACE_TRACED=1 ... race` all ok,
  plain and traced each 0 of 20; `domline2.sh` PASS (read=44 vs read=45).
- Repaired MutationAcceptance once on the two retained b633dea5 lift
  reports: two verdicts and all attempt lines equal.
- First full K(d): K0 through K4 pass, then the K5a stop above. K0's
  first-step cases and all 24 route/tree/date listings pass, both trees'
  listings compare equal, date freshness and families pass; all 28 listing
  digests (24 route plus 4 case listings) verify. F is 56 kinds/12 fixtures;
  Λ_R 58 rows, 14 non-mutant word lists, 9 A word lists; Λ_W 15. Both
  whole-fixture preparations have 3591 equal files and empty stores.
  K1 smoke: 4353 methods/197544 rows, deep: 4353/18386544; conformance
  125 operations, all pass with no timeout/crash. K2's S-AB equals S-A.
  K3 shows every required result read (diff 4353, evidence 148), upper
  empty and lower unchanged. K4 equals A with no second A run needed.
  No code-cache fill record exists in this K(d) record.

## Record and timings

`docs/notes/m5-mutdeep-f2-domain-data/b23-acceptance-stop/` retains the
self-test, I6 log/XML, base T's complete compressed trace and verified
copies, model/readings/store listings/XML, original drivers, traced K(a–c)
records/build logs, reproducers, jobs comparison, heads, source digests,
clocks and cgroup counters, and K0's digest verification. The full K(d)
record is `K-d-m5-f2-b23-K.uV1XsF4x/` beside it, with all raw line streams,
reports, masked readings, listings, walks and command/per-step timing tables.
Private scratch remains /var/tmp/m5-f2-b23-K.uV1XsF4x. The wrapper's full
K envelope is W8436.860/C10129.1; start load 2.01/1.38/1.25, end load
5.91/5.17/4.54; four cores, 24 GiB. This is not a tier.

K-times.tsv is copied verbatim into docs/runs/M5.md. All earlier records
stand on their own commits. No gate, deep tier, acceptance-line repeat,
main merge, fixture edit, guard change, new review request or push follows
this stop. STATUS keeps the task in progress and records the exact need.
The stop-record foreground T0 and normal hook are recorded separately.

The six stderr files above 10 MiB are kept as `.gz`, with their decoded
SHA-256 values in streams-uncompressed.sha256, compressed digests in
streams-compressed.sha256, and successful byte verification recorded.
K5a's raw report and stderr remain plain at the paths cited above. No
record byte is discarded, and all 28 listing digests still verify.

Stop-record foreground T0 PASS: W6.5/C6.9/f1.00/Q4/share240. Its Gradle
row is memoized; it is not a forced I6 measurement. The complete printed
table follows in docs/runs/M5.md. The normal pre-commit hook follows.
