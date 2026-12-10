# M5-mutdeep-f2: T comparison input wiring

Builder, 2026-10-15. Own script wiring defect, under the operator's standing
clarification. Fifteenth note, Ψ3, says: "each judge prints the count of
`unknown` rows apart, on a line that no comparison reads", naming
`T-unknown <n>` for T. The earlier series driver instead supplied T's
entire result stream directly to CompareTestReads. That unchanged reader
correctly stops on a line outside its input grammar. No comparison or
unknown-row classification is changed to accept it.

Native runs on a192b314: baseline Gradle0/T0, 9 roots, zero red;
T1 Gradle0/T1, 9 roots, its one expected read of docs/testing.md.
The initial comparison stops on baseline's `T-unknown 13`. The repaired
script supplies a separate comparison input view omitting only lines
matching `^T-unknown [0-9]+$`. Malformed or other lines remain for the
reader to reject. The original result and a diff of the view are kept;
every RED row, all other counters and the final row are byte-for-byte
native. No field, projection, expectation or comparison code changes.

The same base/T1 records then give:

    Z4: base=0 plant=1 removed=0 added=1 expected=1

The expectation is the plant's JUnit stdout, never the trace. Complete
records, copies, XML, native results, views, diffs and checked digests are
in domain-data/T-view-wiring/. CompareTestReads.java SHA-256 is unchanged:
35736b58713d29cc90557c241cdaed99670356c3506050184c7f4717e292e46a.
No suite is rerun for that diagnosis. T2–T8/W1 and every S row have not
started. The repaired driver is retained there as run-series.sh. After
this small separate repair commit the acceptance starts a fresh series
from base on one commit, as Z1 requires; the two runs here stay records.
