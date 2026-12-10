# M4-T15a round 2: object descriptors use internal class names

Read on 2026-10-06:
- [JVMS §4.2.1, Binary Class and Interface Names](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.1): class-file names replace binary-name separators with `/`; their components are unqualified names.
- [JVMS §4.2.2, Unqualified Names](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.2): a component cannot contain `.`, `;`, `[` or `/`.
- [JVMS §4.3.2, Field Descriptors](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.3.2): an object descriptor surrounds an internal class name with `L` and `;`.

Consequently `Lp/A;` can describe `p.A`, but `Lp.A;` and mixed forms such as `Lp.q/A;` are invalid. Converting slashes to dots before checking the spelling loses that distinction. Both `ValueType.read` and `ClassTable.own` must reject dots before that conversion. The class table itself continues to use binary names with dots, as `docs/value-format.md` sections 2, 5 and 11 require.

A field with an invalid descriptor makes its class not codable; the table's existing fixed-point calculation must also refuse any class that holds it. The signature then fails with `unsupported-type` before reading a value line. No value-format version, promise vocabulary or comparison changes are needed.

Validation before the role hand-off: the unchanged `tests/fixtures/review/M4-T15a/run.sh` reproduces the seven reported dotted-descriptor failures. Its pins, object assertions, 12,000 random lines, depth checks and 386 existing vectors pass. Baseline `make t0` passes in 5.0 seconds. No `make gate` has run in this session because the codec repair cannot be applied under the active builder-trusted allowlist; the review stays rejected round 1.

## Builder continuation (2026-10-06)

The person resumed this repair under builder. Both readers now reject a dot before converting an internal name to a binary name. The existing fixed-point calculation propagates the field refusal without changing its rules. Two `ObjectCodecTest` regressions check valid slashed names and dotted table names, invalid dotted and mixed descriptors, and a holder declared before the invalid class so the refusal must propagate.

Acceptance passes all 48 module tests in 10.2 s. The unedited review set passes in 5.6 s, including all seven formerly failing verdicts. The single foreground gate is not green (602.9 s, plus `M1-T6` OVER CAP despite every assertion passing); the fresh quick differential passes all 8,169 methods, zero mismatches. Full table, unfinished steps and T0's initial and first-hook budget failures: `docs/runs/M4.md`, "M4-T15a round 2". The person permits the normal commit-hook retry once the one-minute load falls below 8. No gate rerun, fixture change or trusted source change in this continuation. The repair is requested for round 2 review, with the gate blocker still under Tasks in progress.

After waiting for one-minute load 7.59, the unchanged commit hook passed T0 in 58.2 s (8,169 smoke methods pass, 413,049 rows, zero mismatches/errors), and committed the repair as `9e467585`, `Role: builder`.
