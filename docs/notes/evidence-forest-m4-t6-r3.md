# M4-T6 round 3: a forest at activation entry for check (5)

Review F3 shows why an identity set of shared objects at activation entry is
insufficient. A method can move a fresh row into a matrix supplied twice by the
witness, then pass the two parameters' rows to a writer. The new row overlaps
only because of the witness's alias, yet its identity is absent from that set.
The same issue applies to owned fields, nested objects, receivers and
constructor arguments.

The repair takes option (a) of the review's round-2 scratch repairs. `Probe`
credits check (5) only to judged activations whose tracked input graph was a
forest at entry. Its existing entry-sharing set is empty exactly when the
reference-root/edge identity walk found no repeated tracked object. A nonempty
set now suppresses every check (5) finding for that activation. This is a
conservative attribution requirement, not a change to the monitor's cell
comparison or to the ownership checker. Witnesses must start with inputs
satisfying the ownership entry conditions before showing a rejected call.

Each call token still captures the baselines of activations active at its entry,
so a called judged method cannot overwrite its caller's attribution baseline.
The snapshot's `objectAtEntry` query still rejects an unknown finding path and
preserves the identity after a callee rebinds an ancestor. Checks (1) to (4),
static snapshots and paired results keep their existing behavior. Owned/value
classification still determines what the walk follows; review note N6 remains
for the trusted M4-T2a activation to confirm once class records reach the CLI.

The added regression compiles independent Java witnesses in scratch space. A
helper moves a fresh row into a repeated matrix, and another method moves a
fresh array into a repeated owned object: neither can supply check (5).
Controls with distinct input graphs deliberately pass the new descendant twice
to a writer and still supply check (5). A deliberately aliasing call entered
with shared inputs is also refused, documenting the conservative boundary.
The unchanged reviewer set covers deeper graphs, the receiver and constructors.

The evidence witness key already hashes the runner code through its tool
identity, so this correction invalidates prior witness results without a
protocol or schema change. No fixture, trusted code, promise or governance file
is edited.
