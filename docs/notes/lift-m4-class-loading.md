# M4-T1c round 4: class loading at `new`

Builder-trusted, 2026-10-06. Scope: finding 11 of the round-3 review,
plus its two text remarks. The review set stays unedited.

## Reading and probe

- [JVMS 6.5 `new`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.new)
  resolves the named class before allocation. A caller that verifies can still
  fail at this resolution; `new C; pop` need not make its verifier load `C`.
- [JVMS 5.3.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3.5)
  checks the class format and version and loads the superclass and interfaces.
  These checks catch malformed or inaccessible hierarchies that ASM can parse.
- [Lookup.findVirtual](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#findVirtual(java.lang.Class,java.lang.String,java.lang.invoke.MethodType))
  resolves a virtual member. The pinned HotSpot probe in
  `build/m4t1c-r4/LinkProbe.java` loaded a class with an invalid, unused method
  using `Class.forName(..., false, scratch)`, then resolved its inherited
  `getClass()Ljava/lang/Class;`. Loading alone succeeded; the lookup failed
  with an `IllegalAccessException` whose cause was `VerifyError`. The handle
  needs no declared constructor and is never invoked. This behavior needs the
  verifier's existing startup canary, including a check for initialization.
- [JVMS 4.10.1.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2)
  treats interfaces as `Object` for verification. L12's frame wording and
  section 1's interface-typed value wording must reflect that (A12).

## Merge integration

`main` at `24323088` adds the `m4-leaf` example. This branch's
`ObjectsExamplesTest` still expected five examples and 22 compared methods.
The merge increases those exact totals to six and 24: the new example's two
field-read methods get the same byte-for-byte comparison as the others.
Rule 4's subclass records remain M4-T2a's work, as the task plan states.
The four spec conflicts combine main's writable-class conditions with this
branch's previously reviewed constructor and accessibility conditions.

Before completing the merge, the first `make t0` exhausted its unchanged
60-second budget while Gradle was running (60.6 seconds total):

| step | result | seconds | budget |
|---|---|---:|---:|
| content hash of the checkout | ok | 1.4 | - |
| gradle test (tag fast) | OVER BUDGET | 57.9 | 57.8 |
| lake build AchatesExec | ok | 0.1 | 58.4 |

The ordinary Gradle build then exposed the two stale example-count assertions;
no comparison was loosened. The totals increase with the added example.

The next `t0`, after that correction, completed Gradle, lint/build/list, all
goldens and Lean, then exhausted its budget at smoke diff (60.3 seconds total;
goldens took 41.7 seconds, smoke had only 2.8 seconds left). The same smoke
command run directly passed: 8,169 methods, 413,049 rows, no mismatch, all
results memoized. The merge commit's normal hook then passed `t0` in 27.2
seconds. Merge commit: `a45724d0`; no hook bypass or budget change.

## Implementation and checks

`JvmVerifier.loadable` uses the same scratch loader as `require`. Loading and
resolving inherited `getClass()` verifies the allocation class without running
its code and without requiring a constructor. Both the failed class's methods
and the caller's bytecode can parse with ASM; the JVM remains the judge of
loading and linking. Lookup failures (including wrapped linkage errors) are
false; a failed JVM startup canary still fails the tool. The canary checks this
lookup on a fresh invalid holder and checks a valid holder for initialization.

`Refusal.newClasses` checks the two accepted allocation forms before analysis
and translation, including a modeled exception dropped by `pop` before or
after its constructor. It adds `UNSUPPORTED_INSN:new` at the allocation's
offset and line, in the existing reason order. Allocations already refused
by step 1 keep their reasons. A refused caller has no body, so its allocation
class contributes no record to the document; duplicate fields therefore cannot
reach the validator as a lifted class record.

`ClassLoadingTest` compares the JVM's allocation errors with the refusal for
duplicate fields, invalid unused bytecode and a future version, checks a
modeled exception dropped before or after its constructor, and checks that a
valid class with no constructor lifts without running its initializer. Its
execution control actually initializes that class, so the property observation
is checked in both directions.

The foreground, unedited `tests/fixtures/review/M4-T1c/run.sh .` passed:
**95 ok, 0 FAIL**, wall 11.463 seconds, user 7.057, system 0.605. All seventeen
finding-11 failures are gone. `LoadDup` and `LoadVerify` each produce a valid
document with one refusal and no class records. Every earlier pin stays equal.
The missing finding documents remain for the reviewer to pin; no `--write`
was run and the review set's diff from `9138510a` is empty.

The task's acceptance command,
`./gradlew :frontend:lift:test :frontend:structure:test :frontend:lift:deepTest --console=plain`,
passed in **355.121 seconds** (`build/m4t1c-r4/acceptance.log`, ignored).
Fast: lift 401 tests, structure 304 tests, zero failures or errors;
`ClassLoadingTest`'s six cases passed. Deep: `RandomBranchTest` two cases,
59.350 seconds; `RandomProgramTest` two cases, 292.712 seconds, all passed.
These are the test report's elapsed times, not CPU readings; Gradle's daemon
is not a child counted by the command wrapper's CPU reading. No count changed.


## The single foreground gate

`make gate` once, on the round-4 working tree over `a45724d0`:
**FAILED at 459.6 seconds of 600**, exit 2 (wrapper wall 459.850 seconds).
Log: `build/m4t1c-r4/gate.log`, ignored. The failure was the M3-T12 static
comparison of test literals: the new test's private initializer-observation
key, `achates.lift.classloading.good`, added an `achates.*` literal to its
pinned set. Every other finished step passed; the pool cancelled M2-T2a,
M3-T3c, conformance and determinism. The golden step, evidence and remaining
review sets had not run. The targeted M4-T1c set passed separately above.

The private key is now `m4t1c.classloading.good`, distinguished from the
`achates.*` test-location inputs. It is still written by the control's
initializer and observed before lifting, after lifting and after execution.
No fixture or pin changed. The **exact failed literal comparison**, using the
review set's grep expression and its unchanged expected file, passes after
the correction (`build/m4t1c-r4/test-literals.txt`). M3-T12's other probes had
passed in the gate. `./gradlew test :frontend:cli:installDist --console=plain`
then passed in **49.522 seconds**, including all six class-loading cases.
Production code is unchanged since the passing acceptance and targeted review
runs. The gate was not rerun, as the person asked for one run.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.4    598.0      0.4
achates fixtures lint                        ok                  1.4    596.9      0.9
achates fixtures build                       ok                  4.0    595.4      2.4
achates fixtures list                        ok                  1.6    591.3      1.0
no forbidden keyword in AchatesExec          ok                  0.0    589.4      0.0
mutation runner self-test                    ok                  8.1    589.3      3.9
make check-promise                           ok                  0.0    581.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.4      0.0
review fixtures: M3-T12                      FAILED (1)        127.9    281.4     25.0
gradle build                                 ok                151.8    596.9      0.9
review fixtures: M0-T5                       ok                 54.5    457.2     22.9     1.00     22.9   523/52654ms
review fixtures: M1-S1                       ok                 79.5    335.5     37.9     1.00     37.9   562/61840ms
review fixtures: M1-T6                       ok                122.7    287.4     51.3     1.00     51.3 1059/144560ms
review fixtures: M2-T1a                      ok                 94.7    382.6     30.3     1.00     30.3   603/67592ms
review fixtures: M2-T1e                      ok                 98.3    255.6     44.7     1.04     42.9  870/125290ms
review fixtures: M2-T2a                      cancelled             -        -        -
review fixtures: M2-T2b                      ok                 61.8    444.9     29.1     1.00     29.1   596/60712ms
review fixtures: M2-T3b                      ok                 71.8    353.4     43.1     1.00     43.1   451/49339ms
review fixtures: M3-R2                       ok                125.9    402.5     38.6     1.00     38.6   884/96057ms
review fixtures: M3-T3c                      cancelled             -        -        -
review fixtures: M3-T4a                      ok                103.0    456.9     37.2     1.00     37.2   917/96262ms
build of generated code                      ok                 48.1    457.4     21.3
conformance --profile quick                  cancelled             -        -        -
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                 73.1    408.9     30.0
coverage rule (achates coverage)             ok                  7.4    589.4      1.5
licenses of the public fixtures (achates licenses check) ok                  0.9    589.4      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    142.8  took   4.6  cpu   1.9  factor 1.00
  at    167.3  took   4.4  cpu   2.0  factor 1.00
  at    191.7  took   4.0  cpu   1.9  factor 1.00
  at    215.8  took   4.3  cpu   1.9  factor 1.00
  at    240.3  took   5.8  cpu   1.9  factor 1.00
  at    266.1  took   7.2  cpu   2.0  factor 1.00
  at    293.4  took   9.0  cpu   2.0  factor 1.03
  at    322.3  took   5.3  cpu   1.9  factor 1.00
  at    347.6  took   5.2  cpu   2.0  factor 1.04
  at    372.8  took  17.1  cpu   4.8  factor 2.42
  at    410.0  took  13.9  cpu   5.7  factor 2.91
  at    443.9  took   9.8  cpu   2.5  factor 1.28
total                                        FAILED            459.6    600.0
```


## Final inner loop

`make t0` passed in **13.6 seconds** on the final code and test tree, after
the review/status update (`build/m4t1c-r4/final-t0.log`, ignored).

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (tag fast)                       ok                  0.9     58.2      0.7
install the achates command                  ok                  0.2     56.9      0.3
achates fixtures lint                        ok                  0.5     56.6      0.8
achates fixtures build (--affected)          ok                  1.4     56.0      2.4
achates fixtures list                        ok                  0.7     54.5      1.0
golden IR and Lean of the fixtures (--affected) ok                  1.9     53.7      3.0
lake build AchatesExec                       ok                  0.1     58.7      0.0
achates diff --affected --profile smoke      ok                  5.2     51.7      7.1
total                                        ok                 13.6     60.0
```
