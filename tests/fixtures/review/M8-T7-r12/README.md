# M8-T7 round 12: the scanner's worker route

Adapted at round 13 to `docs/promise/proof-templates.md` sections 1 and 5.
The former universal wrapper-route sentence now names the scanner's direct
worker start as an exception. Its executable, script, root, environment and
checkout must remain the parent's; the census does not establish that rule.
The package explicitly assigns that reading to the reviewer.

Run `bash tests/fixtures/review/M8-T7-r12/run.sh [<repo root>]`. The driver
builds the library, copies the actual wrapper and scanner under `build/`,
and adds log messages. `CHECK_ROUTE` observes the wrapper's preflight;
`SCANNER_WORKER` observes the unchanged direct spawn. Parent and child log
their executable, current directory, `LEAN_SYSROOT`, `LEAN_PATH` and `PATH`.
The driver requires equal contexts and a nonempty inherited `LEAN_SYSROOT`.
It also pins the complete spawn record, including the same script and root
arguments and the absence of a separate environment or working directory.
One inert definition is scanned. The census reads the original scanner at
its real code-tree path in a scratch repository.

Expected: one wrapper check, one direct worker, a successful scan, equal
contexts, and a successful census. The final line is:

```text
PASS: stated scanner-worker exception retains parent context; census does not check the route
```

Before this adaptation the set exits 1 on main `adbc50cc4`, with
`FAIL F1: a scanner worker starts Lean directly, outside scripts/lake.sh`.
That assertion tested the sentence round 13 replaced. It is withdrawn;
the observed direct start remains a positive control for the stated limit.
This adaptation does not claim that main's scanner or census enforces the
worker invariant. The review set checks this specific implementation.

The probe's only added effect is logging process state. It adds no file IO
or process start. The driver prepares files and captures output, and the
original scanner starts its original worker. There are no timed assertions.
These are checker-tooling fixtures; `docs/fixture-format.md` section 1 has
no JVM `achates evidence` kind for them. Drivers carry no fixture marker.
Repair owners: M8-T5b for the package (resolved), the builder for the
matching main header (resolved), the reviewer for this adaptation.
