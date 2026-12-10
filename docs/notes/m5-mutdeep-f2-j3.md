# M5-mutdeep-f2: J3's dump cost repair (builder, 2026-10-14)

Continues R2 at 4b46bf20, implementing J8 (e). FixturesCommand.Dump
accepts --generated, --gen-seed and --gen-chunk. It constructs the
selection with GeneratedDump.defaults (the differential's parsed defaults)
and overrides only supplied values. GeneratedDump's existing selection
overload writes it. Defaults, RunCatalog's dump word lists, every hashed
nest and M remain unchanged. No build-file change in this component.

FixturesCommandTest's two dump tests select three programs in chunks
of two; the repeat names the same selection. No assertion is removed.
These are the named module command cases on their own private stand-in
fixtures. GeneratedDumpTest retains its three-program/chunk-two check of
every emitted module and manifest against the differential's chunks.
No case outside the note is added.

Forced I6 PASS 420 fast + 16 gate-tagged, zero errors/failures/skips:
installDist, then gateTest --rerun and test --rerun, --console=plain,
new empty invocation store /var/tmp/m5-f2-j3-module/store and no lower
layer. Each Test JVM has R2's freshly emptied private store. Whole wall
150.772 s, bash child CPU 1.437 user + 0.140 system s (daemon excluded);
cgroup interval retained as a whole-container CPU envelope.
FixturesCommandTest's eight cases PASS in 3.616 s (21.631 s at R2,
with the same private-store form). GeneratedDumpTest and MutateCommandTest
also PASS. Both complete Gradle logs, samples, counts and XML retained
in j10-J3/module. This is a measurement, not ordered acceptance.

Next S10's four N0 runs on this committed component, then the new
post-R2 Z1–Z4 series (base, T1–T8, W1), item 14 completion, items 15–19
and acceptance. No acceptance, gate, Done or review request yet.

Container CPU envelope: 224.367717 s. Foreground component T0 PASS
W36.2/C49.6/S240, Q4/f1.00; full table in component-t0.log and
M5.md. This tier check is not a further forced module measurement.
Normal hook follows with the container's store unchanged.

## S10 on f7a613c8, N0 and Z5

The four filtered binding runs use :frontend:cli:test --tests
achates.cli.MutationDomainTest --console=plain throughout, no t0 property;
gateTest also runs unfiltered. They measure Gradle's binding, and are not
reported CLI module measurements. Head and initial clean status recorded.
bin/plant-S10 is absent at baseline/restoration; one comment line added
for the plant, executable bit set, its SHA-256 recorded, never committed.
The planted command adds --no-build-cache (Z5). Every build succeeds.

| run | wall s | bash user/system s | gateTest | test |
|---|---:|---|---|---|
| first | 42.712 | 0.686 / 0.050 | executed | executed |
| repeat | 0.399 | 0.592 / 0.046 | UP-TO-DATE | UP-TO-DATE |
| planted | 42.227 | 0.666 / 0.048 | executed | executed |
| restored | 0.520 | 0.611 / 0.063 | FROM-CACHE | FROM-CACHE |

All outcomes are the tasks' own Gradle lines, retained alongside the
whole logs, timings and cgroup envelopes in j10-J3/S10. Restored status
empty; absent baseline marker equals the restored one. This completes
the development S10 row; acceptance step 1b runs S1–S10 again in order.
Next the post-R2 base/T1–T8/W1 series on a new committed tree.
