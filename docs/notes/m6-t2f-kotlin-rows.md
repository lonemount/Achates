# M6-T2f: the seven Kotlin external rows

Builder-trusted, 2026-10-22, lane S1 (cpuset 12-15, 7 GiB).
Base: `dae958042` (main when the task started). Claim: `31ddda02a`.

## Preconditions and scope

`git log --first-parent main` contains the promise-v4 merge `d862988a3`,
the J-row pipeline merge `dae958042`, and the class-path merge `84b6139d4`.
The person's approval `2bc50bf26` is an ancestor of main. The promise's
soundness section 5 covers the library externals and their code identity;
no promise, assumption vocabulary or same-behavior rule changes here.

The seven models in `lean/AchatesExec/Jdk/Kotlin.lean`, their sealed proofs,
and all seven operations in `lean/Conformance/Main.lean` and
`frontend/conformance` already exist on main (`8d770ecd0` supplied the runtime models;
`52b2fceff` supplied the conformance operations). This branch does not change the runtime,
so it does not trigger the conditional once-only recomputation of every
runtime result. If a later change does, that step belongs on lane T at
12 GB with nothing beside it, never in this S1 session.

No group-U fixture file or U+K catalog row exists on main. The sole waiting
line naming this task is `tests/fixtures/review/M6-T2f/`; that directory
has no tracked file yet. The task's waiting line is retained for triage's
later activation. No source fixture or reviewer file is edited here.

## Spec and API inspection

Read the Java SE 21 JVMS directly:

- [6.5 invokestatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokestatic):
  resolution precedes invocation; a static call creates the callee frame
  using the argument values. It does not narrow an int to a B/S parameter.
- [6.5 ireturn](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ireturn):
  B/S returns are narrowed at the return boundary. The caller reads the
  sign-extended int access value. This requires `Java.ofByte`/`ofShort`
  after a narrow external model returns its descriptor-width bits.
- [6.5 baload](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.baload),
  [saload](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.saload),
  [i2b](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.i2b),
  and [i2s](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.i2s):
  these producers yield signed, in-range int access values.
- [5.4.3.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3):
  JVM method resolution can search superclasses. KU2 deliberately admits
  only the exact owner declaring a table row; an inherited owner spelling
  gains no row.

Read the main texts: IR 2.6, 3.2.3, L19, 7.1, 7.2 KU1-KU5 and 10g;
ownership 3, 5.2/5.3 and 8; naming's unsigned boundaries and external rows;
the merged promise's soundness 5 and platform assumptions. N6 is IR KU2's
three narrow producers, not an unsigned-name inference.

The row table adds only the seven exact K roots. `uintCompare` lists its
modeled `Intrinsics.compare(II)I` dependency. The `compare(JJ)I` edge of
`ulongCompare` has no admitted model and remains unknown as a direct call;
it is not a manifest external. A method record continues to take precedence.

The link additionally requires a platform owner, which `World.platform`
defines from JDK/library origin, never from the package name. CP/P2k have
already checked the class path. Thus a missing owner or an analysed class
named `kotlin.jvm.internal.Intrinsics` cannot acquire a library model when
closure discovery is disabled. With closure it is analysed normally.

`CallRanges` already implements 3.2.3 over the translated block form,
including narrow parameter copies, casts, array reads and narrow call
results. No range rule changes. Tests exercise B and S separately, all
three N6 producers, repeated constructor calls, raw int parameters and
out-of-range constants. Validator tests keep wrong argument counts under
3.3/V-CALL-1, as the existing J-row reviewer test does; dispatch/type errors
use V-JDK-1 and narrow-range failures V-JDK-2, including dead arms.

## Reviewer hand-off inventory

Searches (from the repository root):

```
git grep -n -E 'UNKNOWN_EXTERNAL.*(constructor-impl|Intrinsics#compare|UnsignedKt#(uintCompare|ulongCompare))' -- tests/fixtures/review
git grep -l -e 'kotlin.UInt' -e 'kotlin/UInt' -e 'UnsignedKt' -- tests/fixtures/review
```

K-row refusals/policy pins to bring to the text before round 1:

- `review/M6-T2a`: `expected/probes.txt` achates lines (six K-dependent
  methods), `expected/reading.md`, and the text-dependent `expected/text.txt`.
  Its earlier J-row re-pin and `tools/Rows2a.java` must remain.
- `review/M6-T2c`: K refusals in `expected/verdicts.txt` and `run.sh`,
  including the validator edit labeling a now-admitted K target invalid.
- `review/M6-T5`: `expected/calls5.tsv`, `compareII`; `compareJJ` stays refused.
- `review/M6-T6`: `tools/reasons6.py` lists K refusals as inherited until
  this task lands; read that policy with its Kotlin generator probes.

The broad search also names metadata-only probes in `review/M6-T1a`,
`M6-T1b`, `M6-T1c`, `M6-F6`, runtime/conformance checks in `M3-D2spike` and
`M6-T2b`, and closure/source checks in `M6-T2d`. In `M6-T1c/act1c.txt` the
constructor refusal is the user's NV value class, not any K root, so it
must remain unchanged. `review/M3-T1a` pins the unlisted UByteArray size
accessor; it must remain unknown.

The previous pipeline review also names the independent row consumers:
`review/M1-S1/tools/Reemit.java` (used by Reemit2/3/4 in `M2-T6a`, `M3-T4a`,
`M4-T4a`), `M3-T3c/tools/Manifests3c.java`, `M5-T2c/tools/Review2c.java`,
`M6-F1`/`F2`/`F4`/`F5` scan tools and `M2-T1a/tools/Spec2.java`.
No member is removed. Their M5 tables stay separate; if triage finds a K
caller in a golden they consume, the reviewer must add K beside that table
from the text. None is silently accepted by a name-pattern fallback.

## Validation

Initial foreground root command:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: PASS, no
MutationNativeTraceTest stop. Before the claim, `make t0`: PASS (wall 15.1 s,
judged 19.2/240 CPU s); claim hook: PASS (wall 11.4 s, judged 14.6/240 CPU s).

Focused lift/IR/emitter tests: PASS before the broader run. The first
broader run stopped on a new assertion that incorrectly expected V-JDK-1
for an argument-count error; the correction follows 3.3/V-CALL-1 and the
existing J-row reviewer test, with no validator change.

Mutation patches: all 112 apply on the base and on the implementation.
An intermediate placement interrupted the context (not deleted lines) of
`emit-jdk-copyof-writes-back-source`, `lift-jdk-link-interface-methodref`,
`lift-jdk-link-unlisted-same-class`, and `lift-jdk-range-fill-linked`.
The added checks were moved outside those hunks. All 112 now pass
`git apply --check`; no patch refresh or changed deleted line is needed.

Full module acceptance, fixture/golden checks, R6 and final hook results
will be recorded below. Gate, affected deep, reviewer step, dry run and
activation remain for their designated later sessions.

### Module acceptance

`./gradlew -q :frontend:ir:test :frontend:lift:test :frontend:kotlin:test :frontend:own:test :frontend:emit:test :frontend:cli:installDist`: PASS, exit 0.

- ir:test: 186 tests, 0 failures/errors, 0 skipped, summed JUnit wall 14.799 s
- lift:test: 815 tests, 0 failures/errors, 0 skipped, summed JUnit wall 46.304 s
- lift:gateTest: 27 tests, 0 failures/errors, 0 skipped, summed JUnit wall 38.495 s
- kotlin:test: 10 tests, 0 failures/errors, 0 skipped, summed JUnit wall 0.207 s
- kotlin:gateTest: 5 tests, 0 failures/errors, 0 skipped, summed JUnit wall 0.286 s
- own:test: 475 tests, 0 failures/errors, 0 skipped, summed JUnit wall 11.400 s
- emit:test: 130 tests, 0 failures/errors, 0 skipped, summed JUnit wall 71.680 s
- emit:gateTest: 5 tests, 0 failures/errors, 0 skipped, summed JUnit wall 66.899 s

Final added-source checks: focused `KotlinRowsTest` (6 cases, including
kotlinc's three producers and ULong loop) and emitter `JdkCallsTest` (5)
PASS, no failures/errors/skips.

`bin/achates fixtures build --out build/fixtures`: PASS, 2,118 builds,
1,923 compile memo hits, 0 compiled, 0 errors/deferred/waiting/skipped
compilers; wall 3.518 s, user 8.172 s, system 0.944 s.
`bin/achates fixtures golden`: PASS, 2,031/2,031 IR documents and manifests
and 10,451/10,451 Lean modules in 2,031 packages equal; no missing or changed
golden. Wall 15.469 s, user 52.552 s, system 3.650 s.
All goldens retain their bytes, consistent with the absent group-U files.
The initial timing wrapper named an unavailable `/usr/bin/time` and exited
127 before invoking the tool; the actual runs above used Bash's `time`.

### R6 planting

`bin/achates mutate --check-planting --one-per-path --tier quick`: PASS, exit 0, all nine selected plants ok. Four runtime/rewrite plants are caught; five Java patches apply, compile, and change their dumps (the expected planting result, not a claim that a suite killed them). Wall 329.423 s, user 755.390 s, system 81.165 s.

```text
mutation-snapshot	b0c1d41a85a0a1c451c8e9052d161cf6550819db9e4d52f010dbc0bb6f8a9cd5
planting rt-ishl-mask6 (replace-def, runtime)
planting rt-ishl-mask6                            ok: step=apply/build/suite:smoke status=caught:  (11.5 s)
planting ir-break-outer (ir-rewrite, structure)
planting ir-break-outer                           ok: step=rewrite/diff:smoke status=caught: 144 (61.4 s)
planting lean-exit-tag-swap (lean-rewrite, emit)
planting lean-exit-tag-swap                       ok: step=rewrite/diff:smoke status=caught: 6 (48.8 s)
planting lift-drop-check-index (java-patch, lift)
planting lift-drop-check-index                    ok: step=apply/compile/dump status=survived: applies, compiles, changed 693 (15.5 s)
planting own-off-alias-store-params-borrowed (java-patch, own)
planting own-off-alias-store-params-borrowed      ok: step=apply/compile/dump status=survived: applies, compiles, changed 17 (21.8 s)
planting emit-tuple-drop-this (java-patch, emit)
planting emit-tuple-drop-this                     ok: step=apply/compile/dump status=survived: applies, compiles, changed 117 (22.7 s)
planting rt-jdk-abs-i-saturate (replace-def, jdk)
planting rt-jdk-abs-i-saturate                    ok: step=apply/build/suite:smoke status=caught:  (11.0 s)
planting ir-reader-long-const-wraps-32 (java-patch, ir)
planting ir-reader-long-const-wraps-32            ok: step=apply/compile/dump status=survived: applies, compiles, changed 141 (22.3 s)
planting kotlin-nullable-fact-dropped-return (java-patch, kotlin)
planting kotlin-nullable-fact-dropped-return      ok: step=apply/compile/dump status=survived: applies, compiles, changed 1 (21.9 s)

real	5m29.423s
user	12m35.390s
sys	1m21.165s
```

### Final pre-commit root validation

After the final STATUS.md edit, foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: PASS, exit 0,
wall 314.517 s. No MutationNativeTraceTest stop. Bash reports launcher-only
user/system time (Gradle's daemon is outside that figure); no total CPU
claim is inferred from it. This rechecks the full fast-test selection
following the last focused additions.

Final standalone `make t0`: PASS, exit 0. All 4,221 affected smoke methods
pass (190,569 rows, all memoized), no mismatch, timeout, crash or error;
2,031 IR/manifests and 10,451 Lean modules equal; AchatesExec builds.
No MutationNativeTraceTest stop. The normal commit hook runs t0 again.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.6        -        -
gradle test (excluding deep, gate)           ok                  0.7    173.4      0.5
install the achates command                  ok                  0.4    171.7      0.5
achates fixtures lint                        ok                  0.6    171.3      0.9
achates fixtures build (--affected)          ok                  2.0    170.7      4.0
achates fixtures list                        ok                  0.9    168.6      1.2
golden IR and Lean of the fixtures (--affected) ok                  2.6    167.6      4.7
lake build AchatesExec                       ok                  0.1    175.9      0.0
achates diff --affected --profile smoke      ok                 13.6    165.0     35.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -     10.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.71
total ok wall=29.3 budget=60 limit=180.0 C=58.4 f=1.71 judged=34.0 Q=4/1 S=240.0
```
