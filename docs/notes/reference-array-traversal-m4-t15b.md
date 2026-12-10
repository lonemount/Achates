# M4-T15b round 3: reference traversal and empty input footprints

Round-2 findings F2 and F3 expose costs outside the called method in
`HeapMonitor`. Reference reachability needs only arrays and checker-owned
objects (PLAN 7 and 9.2; `docs/testing.md` 2.2); scalar and immutable value
inputs have empty footprints.

For a reference array, `referenceCells` tests each element with `tracked`
before allocating a cell or its path. Nulls, value objects and objects of
untracked classes cannot lead to a footprint child. Retained children keep
their original array indices and order, including duplicate references, so
forest, static-independence and freshness checks retain the same identities
and diagnostic paths. Primitive arrays remain leaves in reference traversal.

`inputViolations` builds the input footprint before traversing statics. If
that footprint is empty, it returns an empty finding list without reading
statics or changing the earlier-input identity map. Otherwise it runs the
same static-independence and earlier-input freshness checks. The ordinary
monitor still snapshots statics even for scalar inputs, since a method can
return a reference that was reachable from a static at entry.

Snapshots and differences still read every cell for rule 4, and call-overlap
check (5) retains all of its own element snapshots. No rule, comparison,
fixture, input count, timeout or budget changes. The worker-code hash already
includes `HeapMonitor` bytecode, invalidating JVM and differential results.

Validation and timings: `docs/runs/M4.md`, "M4-T15b round 3".
