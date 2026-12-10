# M5-T4 checkpoint gate at its wall-clock limit

2026-10-09, builder, committed source `9ad72148`, one foreground `make gate`.

The gate ended at W 1805.1 s against its unchanged 1800-s limit. Its final line was:

```
total FAILED, wall-clock limit wall=1805.1 limit=1800 C=unavailable f=unavailable Q=unavailable S=unavailable tier=gate
```

Exit 2. Before that line, cleanup printed repeated `scripts/gate.sh: trap: line 2` / `line 523: unexpected EOF while looking for matching ')'`. No official final table was emitted. The supervisor's temporary directory was removed; the background-step directory survived. No instrumentation file was changed, and this is recorded for the operator/architect to route. The gate was not rerun.

The recovered table in `docs/runs/M5.md` comes from the queue and background step `.name` files, slots keyed by the first 16 hexadecimal digits of SHA-256 of the step name (`bg_slot`), `.hit`, `.done`, `.cpu`, `.start`, `.end` and `.cap`. The stored wall time is `.done`'s microseconds; CPU is `.cpu`'s milliseconds. A capped step's factor uses the minimum stored probe factor (column 5, in thousandths) whose reading overlaps its start/end, as the gate does. There was no completed review over its cap. These are recovered observations, not an official final tier judgement; summing child-process CPU rows cannot reconstruct whole-container CPU, which includes the Gradle daemon.

The limit ended four started steps, each with stored return code 124: determinism; review/M2-T1d, M3-T3c, M5-T2a. All other completed return codes are zero. Seventeen queue slots have memoized-pass markers. The exact unstarted steps are in the recovered table; evidence, golden check, JDK closure, roles and near-miss among them. Conformance did complete: 125 operations, zero failures. Differential did complete: 11,509 methods, 2,368,665 rows, zero mismatches/errors, all comparisons memoized.

Host load was 20.60 at invocation, reached 44.25 during the pool, was 23.85 at elapsed 1717 s and 23.78 at elapsed 1784 s. At the latter snapshot, the started slots were determinism, M5-T2a, M3-T3c and M2-T1d. M3-T3c advanced from its initial golden-digest stage at 1717 s to step 5's CLI checks at 1784 s; M2-T1d had successfully checked eight expected documents and was moving through fixtures and examples; M5-T2a had only recently started (38.8 s recorded at cutoff). Determinism prints no interim per-package progress; it used 34.6 CPU seconds during 185.3 s, but no finer record establishes its progress near the cutoff. There is no claim of a green tier or a reconstructed aggregate CPU/share.

The gate's generated programs were m4. M5-T4's generator acceptance is green, but the final m5 differential remains blocked on M5-T1d/M5-T2c. See `docs/notes/m5-t4-generator.md` for the exact continuation.
