# M5-mutdeep-f2: item 16's report, hit and store readers

Builder, 2026-10-14, after e82e59cd (item 15 complete as components).
These are readers for the following K steps, not a completed K(d) run.

KRows implements C12's report comparison fields. It recognizes the named
headers of differential method/unit tables and conformance tables; keeps
every count except the two time columns; records memoized flags without
comparing them; and keeps the differential totals without the memoized
count. Counts and header/totals placement are checked; an unknown report
line stops. A per-unit failure's detailed method rows use the existing
method-row form. Evidence's rows are its two named summaries, with zero
differ and zero fail required for a passing report. Row names retain
their blanks; only header/totals whitespace is normalized, as keys_rows
does. The native reports are read from their own printed columns.

Primary API readings: scripts/gate.sh keys_rows; frontend/diff's Report;
ConformanceCommand.report; EvidenceCommand's two summary writers. No
producer or gate code changes. Module stand-ins cover both table forms,
their time/memo fields, the additional counts, a name's blanks, unknown
headers/lines and inconsistent totals, plus conformance and evidence.

KReads reads the per-call read/result/unit protocol independently of the
CLI's own verdict. A result needs its flag (or an evidence result), an
open bracket, a below-layer read in that bracket and sub-store, and the
result's own SHA-256. A read matches at most one result. A below result
read outside an open bracket is red. Unit references and the closing
line's expected count must be complete; shared results may carry several
units, and a unit with no result is counted separately. The read protocol
permits an empty digest for an absent or nonsequential read (LayeredStore
newByteChannel/RecordedChannel); it never matches a result's digest.
K5 can inspect each result's and unit's read state, including the failing
versus limit-ended pair. Pass/control checks must require all read and
no error unit when the driver is connected.

KStores uses StoreWalk's whole store and named time-line rule. A changed
file is compared by line after exactly that normalization, never by a
timestamp. K4's fallback can excuse only an entry whose changed lines
are exactly the lines of that same entry in A-against-A. A new/missing
entry or changed kind cannot be excused as a changed line. The stand-ins
cover the named time line, a changed value, the same-entry/same-lines
case, a different line and a stray entry. Production report/protocol
APIs take BufferedReader and stream; literal String entry points are for
the module stand-ins. Comparison state is retained, never raw reports.

Case kinds (third note, item 6): all cases in MutationKResultsTest are
module stand-ins using declared mutation sources and private files. They
implement C12, P34's flag/bracket/sub-store/bytes/one-use attacks, shared
and no-result units, the missing-unit check, P35's failing/limit read-back
states and K4's written fallback. No real tree, git, install or fixture
is read. Each in-process compile has explicit absolute class/source/output
paths and no process is started by these new cases.

Foreground T0 passes twice: W125.4/C195.7, then W125.6/C195.8 after the
name-preservation review and K4 cases; f1/Q4/S240, every step ok. Complete
printed tables are retained in domain-data/k-results/ and docs/runs/M5.md.
These are T0 checks; no forced I6 measurement is claimed for this later
component. The ordinary hook follows with the unchanged session cache.
Next: connect the K1–K5d driver, its plants and the pass; then the remaining
cases/measurements and ordered acceptance. No gate, new T series or review.
