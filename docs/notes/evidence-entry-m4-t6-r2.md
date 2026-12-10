# M4-T6 round 2: entry sharing and static superclass boundaries

Review F1 follows PLAN §9.4 and M3-T6's entry discount: an overlap supplied by a
witness is not evidence that the judged activation created the rejected pattern.
`Probe` now checks the changed object's identity against each active judged
activation's entry sharing, including receiver reference fields and matrix
rows. An object reached twice by roots or reference edges, and all its tracked
descendants, suppress that activation's check (5) finding. The descendant
closure matters when a witness supplies one Box twice and the judged method
passes the two parameters' array fields to an innocent call: `reach` expands
the Box only once, but its array is already shared too. The closure is captured
at activation entry, so rebinding a field later cannot change that baseline.
Call tokens retain the identity sets of the judged activations already open
at call entry, before a new activation replaces its slot's baseline. Calls
remain on the token stack until attribution completes; recursive calls and the
witness-call exclusion keep their existing behavior. Keeping these baselines
in the token also preserves the reviewer's checks for incorrect attribution
to newly opened or inactive methods.

Inspecting `HeapMonitor.CallOverlap` showed that its `OwnState` already retains
the overlapping object and each cell's entry path. Its new `objectAtEntry`
query returns that original identity for a reported cell. Resolving the path
against current arguments would instead identify a replacement object after a
callee rebinds an ancestor. The query returns null for an unknown path, which
the evidence runner conservatively declines to credit.

For F2, `StaticState` walks only superclasses in the complete compiled fixture
class set. It still reads fields inherited from fixture classes, and includes
fixture enum constants and exception objects, without attempting access to
`Enum` or `Throwable` private fields or treating their caches as fixture state.
No module access flags or snapshot comparisons change.

Witness keys already hash the evidence runner and `HeapMonitor` code through
the CLI tool identity. Both repairs therefore invalidate old witness results
without a schema change. Regression tests exercise pre-existing object/row
aliases, aliases made by the activation, cell identity after an ancestor is
rebound, fixture inheritance, enum constants, records and fixture exception
fields. The reviewer fixtures remain unchanged.

`Diff.toolHash` also hashes the JVM runner and monitor code locations, and each
method key includes `HeapMonitor.codeHash()`. Thus the call-snapshot API addition
invalidates ordinary differential results even though their four checks are
unchanged. The two initial T0 attempts ran out of time in the freshly selected
8,169-method smoke check; that same command was completed in the foreground
before T0 was retried, keeping both budgets and input counts fixed.
