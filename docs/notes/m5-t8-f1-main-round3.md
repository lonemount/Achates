# M5-T8-f1: main after round-3 approval (2026-10-10)

Merged main `0eab4e85` into the approved branch after `fdb244a5` and the
architect's plan port `87506c62`. Merge commit: `b1bf83ee`; separate STATUS-only
cleanup: `a4be0573`. Only `docs/testing.md` conflicted. Its deep-tier table row
combines the branch's `scripts/deep-verdict.sh <all modules>` with main's
`./gradlew -q deepTest` command that the wrapper runs, and keeps main's whole
mutation route and affected-route skip. Every other line of both versions of
the document is retained. Main's M5-mutdeep-f1 section-7 guidance and this
branch's selection, recorder and judge text remain intact. `scripts/gate.sh`
merged automatically; its affected-mutation skip and deep-verdict integration
are both present. No executable source or fixture was edited during this session.

Rule 5: the foreground short-test/install Gradle command passed before the
merge commit (319.658 s wall). The comparison of STATUS against main found no
nonblank deleted line restored by the union driver. A separate STATUS-only
commit removes surplus spacing and the now-resolved M3-T12/F1 blocker lines;
their historical failure records remain. Both commits have passing standalone
T0 checks and passing hooks, with no bypass.

The requested checks each ran alone in the foreground, at nice 10 to preserve
the host deep run's priority. The complete gate table and timings are in
`docs/runs/M5.md`, "M5-T8-f1: main after round-3 approval".

- Full self-test: 242 passing check lines, 3 failed timing-bearing assertions,
  exit 1, 1252.987 s wall. The assertions are concurrent background steps
  (less than 2.8 s), queue failure response (less than 10 s), and early failure
  reporting (less than 10 s). The conjunctions also check behavior; their
  output does not retain which subpredicate failed. The deep judge's 23 checks
  and affected mutation skip checks pass. Observed host load reached 75.12;
  first two failures were observed at 59.53 and 65.54. No retry or test change.
- M5-T8-f1 review: 22 checks, 0 failures, 7.766 s wall.
- M3-T12 review: all checks pass, 7 tasks, 12 roots, 15 Gradle runs,
  215.987 s wall. Keys agree across checkout paths, including deep record paths.
- Acceptance T0: pass, W 30.6 s, judged CPU 12.2/120.0 s, f 1.01.
- One gate: actual failure, not a counting gate. `:frontend:emit:gateTest`
  fails `ConstantsRunTest.everyWidthDimensionsAndTheExtractionBoundBuildAndRun(Path)` on
  its unchanged 300-second Lake-build limit. No other test failed. The tier
  ends at W 609.6 s, judged CPU 340.6/1200.0 s, f 1.00, Q 200000/100000,
  make exit 2; neither a set cap nor the 1800-second tier limit ended it.

Gate host load: 13.31 at start, sampled peak 26.33, 13.50 at end. The Lake
timeout falls between the 14:41:08 and 14:42:08 readings (24.60 and 23.80).
The constants elaborator was progressing: sampled process CPU 26, 43, 53,
61 seconds before it ended. All CLI gate tests report zero failures. The
gate stops before conformance, differential and the review queue run; their
results are not established by this gate. The exact failing XML says
`timeout after 300 s: [lake, build]`.

Per the task instruction, stop after recording this timed build failure under
load. No gate retry, code change, fixture change or limit change. The merge is
committed, but no MERGED-MAIN completion marker is justified and ops/finish
still needs a counting acceptance gate and its green operator merge gate.
