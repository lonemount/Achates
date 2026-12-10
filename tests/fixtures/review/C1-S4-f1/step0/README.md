# C1-S4-f1, step 0 — check (5) at a JDK call (reviewer, 2026-10-18)

Probes of the form of C1-S4-f1 (decision "C1-S5, second pass", item 2), run before its builder on branch `C1-S5`. Not a gate set:
no `run.sh`, and no file here carries the `// achates-fixture` marker (`probe.sh` adds it to the copies it makes in a scratch root).
The verdict is `docs/reviews/C1-S4-f1.md` ("Step 0"): **approved (round 1)**, observations O1 to O4.

**The property.** Check (5), opened at every `invokestatic`, `invokevirtual` and `invokeinterface` of a judged activation whose
named owner the JVM reports defined by the boot or the platform loader, with today's token, comparison and forest condition,
reports a finding only for an array or checker-owned object under two or more of the call's reference arguments whose own cells
changed during the call; the differential never opens it; no code, kind or row changes.

| File | What |
|---|---|
| `probe.sh <repo> <scratch dir>` | makes a scratch root, copies `probes/*.java` as fixtures, `fixtures build`, `achates evidence --all --verbose`, `javap` of `Inherit` |
| `probes/Rows.java` | `viaMove` (a fixture call, the index witness: pass [5] today), `direct` (the JDK call: no finding today, the gap), `shiftVar` (the equal-path row: ACCEPTED), `both` (an allowed equal-path copy beside the rejected call) |
| `probes/Shared.java` | the forest condition: rows made one object before the call give no finding |
| `probes/Inherit.java` | `b.add(x)` on a fixture subclass of `ArrayList` (owner the fixture class), `l.forEach(lambda)` (a platform owner calling back) |
| `probes/Unused.java` | today's check (5) at a fixture call the checker allows: `twice(x)` = `put(x, x)` is ACCEPTED and credited [5] |
| `tools/Token5.java` | the form's token by hand: `HeapMonitor.callEntry`, a JDK call, `after()`, eight cases |
| `records/evidence.txt` | the run's verdict and `monitor` lines (javac and ECJ) |
| `records/token5.txt` | Token5's output |
| `records/inherit-javap.txt` | the named owners of `Inherit`'s call sites |

**To run again:** `tests/fixtures/review/C1-S4-f1/step0/probe.sh . build/<fresh dir>` (the installed CLI; about two seconds), and
`javac -cp 'frontend/cli/build/install/achates/lib/*' -d <dir> tools/Token5.java && java -cp 'frontend/cli/build/install/achates/lib/*:<dir>' Token5`.
