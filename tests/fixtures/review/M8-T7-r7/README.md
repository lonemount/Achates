# M8-T7, final promise second opinion, round 7

Run `tests/fixtures/review/M8-T7-r7/run.sh [<repo root>]`. No elapsed-time
assertion. These test the proof checks, not a JVM method; no bytecode fixture
marker or `achates evidence` selector applies.

F1: the gate must check the pinned build configuration before a Lake invocation
can execute it. `lakefile.lean` only reports a build error. The driver sources
the target's actual gate, calls `tier_gate`, and executes its first scheduled
always-build synchronously. It stops there. It does not claim to run a whole
gate. On main `36586939d`, the error `M8_T7_R7_CONFIG_EXECUTED` is printed;
`scripts/proofs.sh --root <same plant>` instead refuses the extra lakefile at
step 0 without executing it. The gate's earlier build and its proof step have
different protection.

F2: a regular `Hidden.lean`, ignored by a local `.gitignore`, is still a suite
module. After replacing `def innocent := 1` with `NoWitness.lean`, the real
`proofs_tree` key is unchanged (versions and installed-tool key held fixed).
The new tree listing hashes its kind and path, but its bytes are absent from
`MEMO_FILES`. A cached successful proof check can therefore stand for changed
source. The fixture fails on that equality; no shared memo cache is written.
In the full three-prover snapshot, the harmless ignored module passes
`make proofs`; its replacement is refused for want of a witness with exactly
the same proof key (`b4d90e07cad7724e7e0cc9151bd9643a6daaf35ec4dfc5ef9fc50e32122e92a1`
in that scratch tree). The key's absolute value depends on the other files;
its equality across this edit is the regression.

The regression against main's scripts reports exactly F1 and F2. The broader
unmodified snapshot (main + the three prover branches + the amended promise)
passes `make proofs`: 39 source files, nine regenerated models, twelve
statements and twelve witnesses, 24 verified and zero refused.
