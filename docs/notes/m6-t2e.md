# M6-T2e — conformance for the unsigned models

Date: 2026-10-21. Role: builder. Lane: L2 (cores 9,11).

## Scope

M6-T2b modeled all fourteen rows named by M6-T2a: the seven J rows and the
seven K rows. The conformance runner now exposes every one of them. No K row
is left for M6-T2f.

The M6-F3 cases were read from that branch with `git show` and, for the
acceptance runs, extracted read-only below ignored `build/m6-t2e-f3/`. No
fixture on this branch was edited. Every case named an operation supplied by
the texts; there is no missing operation or unresolved owner to route back to
M6-T2a or M6-F3.

| operation | JVM call | wire |
| --- | --- | --- |
| `jdk_integer_divide_unsigned` | `java/lang/Integer.divideUnsigned` | `(II)I` |
| `jdk_integer_remainder_unsigned` | `java/lang/Integer.remainderUnsigned` | `(II)I` |
| `jdk_integer_compare_unsigned` | `java/lang/Integer.compareUnsigned` | `(II)I` |
| `jdk_integer_to_unsigned_long` | `java/lang/Integer.toUnsignedLong` | `(I)J` |
| `jdk_long_divide_unsigned` | `java/lang/Long.divideUnsigned` | `(JJ)J` |
| `jdk_long_remainder_unsigned` | `java/lang/Long.remainderUnsigned` | `(JJ)J` |
| `jdk_long_compare_unsigned` | `java/lang/Long.compareUnsigned` | `(JJ)I` |
| `kotlin_uint_constructor` | `kotlin/UInt.constructor-impl` | `(I)I` |
| `kotlin_ulong_constructor` | `kotlin/ULong.constructor-impl` | `(J)J` |
| `kotlin_ubyte_constructor` | `kotlin/UByte.constructor-impl` | `(B)B` |
| `kotlin_ushort_constructor` | `kotlin/UShort.constructor-impl` | `(S)S` |
| `kotlin_intrinsics_compare_i` | `kotlin/jvm/internal/Intrinsics.compare` | `(II)I` |
| `kotlin_uint_compare` | `kotlin/UnsignedKt.uintCompare` | `(II)I` |
| `kotlin_ulong_compare` | `kotlin/UnsignedKt.ulongCompare` | `(JJ)I` |

The JVM side emits those direct `invokestatic` calls. Kotlin's pinned standard
library is on the evidence child class path and contributes to the evidence
identity. The Lean dispatcher names the corresponding sealed definitions in
`AchatesExec/Jdk`. The external rows run in both interpreted and compiled JVM
modes.

## Model tests

`PlantedBugTest.everyUnsignedModelOutputIsChecked` first runs the correct model
for all fourteen operations and requires `PASS`. It then changes each
operation's Lean result expression to zero, one operation at a time, and
requires the runner to report the planted mismatch. Thus each new operation
has both the positive model check and a wrong-model-output check.

Commands run in the foreground:

- `./gradlew -q -Pachates.t0=true :frontend:conformance:test`: pass, including
  the new registration, bytecode-owner, compiled-call, child-class-path and
  case-reader checks.
- `./gradlew -q :frontend:conformance:deepTest --tests achates.conformance.PlantedBugTest.everyUnsignedModelOutputIsChecked`:
  1 test, 0 failures, 9.3 seconds.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0 after
  the build-file edit; no M6-flake3 stop.

## M6-F3 acceptance cases

For each row, the command was
`bin/achates conformance --cases build/m6-t2e-f3/conformance/cases --ops OP --profile quick`.
Every command exited 0, with no mismatch, timeout, crash or not-run row:

| operation | rows passed |
| --- | ---: |
| `jdk_integer_divide_unsigned` | 1,887 |
| `jdk_integer_remainder_unsigned` | 1,887 |
| `jdk_integer_compare_unsigned` | 1,904 |
| `jdk_integer_to_unsigned_long` | 819 |
| `jdk_long_divide_unsigned` | 1,974 |
| `jdk_long_remainder_unsigned` | 1,973 |
| `jdk_long_compare_unsigned` | 1,980 |
| `kotlin_uint_constructor` | 819 |
| `kotlin_ulong_constructor` | 821 |
| `kotlin_ubyte_constructor` | 256 |
| `kotlin_ushort_constructor` | 807 |
| `kotlin_intrinsics_compare_i` | 1,904 |
| `kotlin_uint_compare` | 1,904 |
| `kotlin_ulong_compare` | 1,980 |

The gate's quick conformance step was also run alone as
`bin/achates conformance --ops all --profile quick`: 125 operations ran, zero
failed, and the value-vector check passed. It reported the fourteen unsigned
operations as having no case file on this branch, as expected because M6-F3
merges after M6-T2e; the F3-backed per-operation runs above exercise those
cases before that merge.

## T0 record

The first three `make t0` attempts reached the 180-second wall limit while the
affected smoke differential was still making progress on the busy host. Their
end loads were 6.22, 5.16 and 5.06, and the differential used 275.5, 327.2 and
308.8 CPU seconds respectively. They were rerun, never bypassed. The exact
affected workload was then allowed to finish in the foreground:

```
bin/achates diff --affected --method all --profile smoke
14340 method(s) in 1372 unit(s): 14340 pass, 0 fail, 0 not modeled, 0 error(s);
686033 row(s), 0 mismatch(es); 5843 memoized
```

The required unchanged `make t0` then passed in 38.3 seconds; the implementation
commit's hook passed it again in 37.9 seconds. Both reported 14,340 methods,
686,033 rows, zero mismatches, zero timeouts, zero crashes and 14,340 memoized
methods.

No `make gate` was run: this task is on lane L2 and its brief reserves the gate
for lane T.
