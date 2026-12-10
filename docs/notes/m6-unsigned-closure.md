# M6-T2d: unsigned closure listing

The task implements KU1–KU3 and N12 of `plan/M6-tasks.md`, on the
final text of M6-T2a (`docs/ir-spec.md` 7.2 on that branch). E3's G is
unchanged. This is an evidence renderer; no model or pipeline rule activates.

## Inputs and resolution

`ModelRoots.all()` now holds the 42 image roots: M5's 35 plus KU1's seven
J rows. `ModelRoots.kotlin()` holds the seven exact K descriptors;
`ModelRoots.reach()` holds the seven K rows, the four L29 calls and KS4's
nine declared constructors of five modeled classes (round-1 F1 repaired;
`docs/notes/m6-t2d-round2.md`). None admits another overload by pattern.

`JdkImage.withKotlin(Path)` reads the image first, then the root entries of
the given jar. Reading a class uses ASM without defining or initializing it.
The jar is snapshotted from the bytes hashed, so parsing and its digest
refer to the same bytes. `jdk-closure` selects the installed standard
library through `Compilers.kotlinStdlib()`, and checks its manifest's
`Implementation-Version` against `[kotlin].kotlinc` in `versions.toml`.
The listing pins all jar bytes, not that version label alone.

The unnamed jar's calls into image classes require unqualified exported
packages. Access within the jar still uses class/member access, package,
protected-superclass and validated nest rules (nest attributes only from
class-file version 55). A missing class, method or
reach edge stops the render. A jar class never overrides an image class.

## Facts and the two walks

The canonical UTF-8 listing is `achates-jdk-closure/3`, one sorted fact per
LF-terminated line. Root indices are the sorted union of both root sets.
The earlier root/method/clone/initialize/verdict facts keep their meanings.
G still follows static Methodref edges only; initializer bodies never join
that closure, and blocked methods never truncate its static edges.

Additional facts:

- `kotlin-sha256`, manifest `Class-Path`, `Multi-Release` and implementation
  version; root packages, one per line; versioned class entries, identifying
  module descriptors by their access flag and major version; counts of
  root classes, packages, versioned entries, duplicate entry names and
  path/name disagreements. Non-class resources do not become packages.
  Duplicates, wrong names and unreadable class files stop rendering.
- `kotlin-initializer <row> <class>`: whether `<clinit>` exists and its
  counts of string/class `ldc` and dynamic sites (`invokedynamic` and
  dynamic constants share the `invokedynamic` count). Includes the companion
  classes that the root's initialization code can initialize, as well as
  G's initialization metadata. These facts never change G's verdict.
- `reach root|method|class|image|image-override|constant|invokedynamic|reflective-loader`
  plus one count line. This separate review walk implements the
  over-approximation of the reviewer's `Reach2a.java` on M6-T2a: resolved
  calls, jar dispatch overrides, initialization, and callbacks to jar
  overrides of image methods. Image methods are counted but not expanded;
  P2 closes the image. Reflective sites use the same named families as
  that probe: `Class.forName/newInstance`, `ClassLoader.loadClass`,
  `ServiceLoader`, reflective constructors/methods and `MethodHandle*`.
  A dynamic site, including an `ldc` of a dynamic constant, is reported;
  its bootstrap is never executed. Reflective loaders are matched by
  spelled owner and resolved declaring owner.

At the pinned jar, its manifest is version 2.4.20, `Multi-Release: true`,
with no `Class-Path`. There are 994 root classes in 47 packages, and one
versioned module descriptor, with no duplicates or wrong names. All seven
K rows are `public static`. Their initializer facts have zero string/class
`ldc` and zero `invokedynamic`, companions included.

All fourteen added roots are admitted. The combined listing has 49 roots,
43 admitted and six blocked: M5's same six range-fill rows, each reaching
`Arrays.rangeCheck(III)V`'s `new IllegalArgumentException` at instruction 4.
No rule was relaxed to obtain those results.

The twenty-root reach after round-1 F1's repair has 104 methods,
24 jar classes, 23 initialized classes, 32 image targets, 26 image-method
overrides, 17 string/class constants, zero dynamic sites and zero reflective
loaders. Constants are escaped so even a changed pin's control characters
cannot turn one fact into several lines.

## Gate and review hand-off

The row is `JDK/Kotlin model closure (49 roots)`. Its memo key includes the
actual installed Kotlin jar bytes alongside `lib/modules` and the existing
checkout/tool inputs. The install precedes this key in the gate. Missing
or ambiguous installed jars fail key construction. The gate self-test
plants changes under unchanged version labels for both inputs, and checks
missing and ambiguous jar inputs. `docs/testing.md` section 7 has the row.

At the original hand-off, `tests/fixtures/review/M5-T2d` explicitly expected
`ModelRoots.all()` to equal 35 roots and its independent reader emitted
format 2. The planned reviewer step was to update those expectations and
compare format 3 and the added rows/facts against E3 before the lane-T
gate. The builder has not edited or hidden that set.
The reviewer completed that step in `92d4f9d92`, alongside the new
`review/M6-T2d` set and its four findings. The comparison remains
byte-exact. Each of the six blocked rows keeps
its cause above; no newly added row was dropped.

No `make gate` runs on this lane, per the person's session instruction.
Validation commands and outcomes are recorded below once complete.

## Validation on lane S (2026-10-19)

- Before the claim commit, the required foreground root command,
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, passed.
  The explicit `make t0` and claim hook's `make t0` both passed (12.7 s
  and 10.1 s wall respectively).
- Module acceptance with `:frontend:jdkclosure:test`, the CLI's closure
  tests and `:frontend:cli:installDist` passed. The convention also ran the
  CLI's gate-tagged module tests; these passed, without running a tier.
- `bash scripts/gate.sh --self-test` exited 1. All five closure-key checks
  passed: changed image bytes, changed jar bytes, missing jar, ambiguous
  jars and missing image. Its only two failing checks were the existing
  probe-flag/one-CPU-mask checks: `taskset` reported `Invalid argument`.
  This is the slow-lane mask issue already tracked in STATUS: this
  container allows CPUs 12–15 (quota 4), while that test uses its fixed
  mask. No affinity, budget, probe or expected result was changed. The
  whole self-test was not rerun. Scratch log: `build/m6-t2d-gate-self-test.log`.
- The final required foreground root Gradle command passed (exit 0),
  including the final constant-kind collision regression and companion
  initializer facts. The jdkclosure module has 29 fast tests (23 existing
  grammar/resolution tests and 6 Kotlin tests), all green; its 2 gate-tagged
  image tests passed in module acceptance. CLI version-pin and limited
  boot-layer tests passed as well.
- Two fresh `bin/achates jdk-closure` renders compared equal with `cmp`.
  Their reviewed bytes became `docs/jdk-model-closure.txt`; a subsequent
  `bin/achates jdk-closure --check` passed: `49 roots (42 JDK, 7 Kotlin)`.
  Scratch renders: `build/m6-t2d-final1.txt`, `build/m6-t2d-final2.txt`.
- The first implementation `make t0` reached its wall limit while Gradle's
  CLI tests were still making progress, after the renders refreshed the
  install. `frontend/cli/build.gradle.kts` declares the installed
  distribution as a Test input; its changed install stamp invalidated the
  earlier warm-up. This is the lane's specified progress-at-limit retry,
  not an outside-task test failure. The foreground root command must run
  after that final install refresh, before retrying T0. No input was
  hidden, stamp edited, budget raised or hook bypassed. Its table:

```text
Note: Recompile with -Xlint:preview for details.
== gradle test (excluding deep, gate)

tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.4        -        -
lake build AchatesExec                       ok                  0.1    176.5      0.0
gradle test (excluding deep, gate)           OVER LIMIT        174.7    174.7      0.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.73
total FAILED, wall-clock limit wall=180.3 limit=180 C=292.1 f=1.73 judged=168.4 Q=4/1 S=240.0 tier=t0 host-load=7.09
make: *** [Makefile:20: t0] Error 1
```
- The required foreground root Gradle warm-up after that final install
  refresh passed (exit 0). No further `bin/achates` invocation or install
  refresh was made before the T0 retry.
- T0 retry passed (exit 0): wall 11.6 s, C 14.8 CPU s, f 1.71,
  judged 8.6 of 240 CPU s, Q 4/1. Every step passed; no limit ended a
  step. Scratch table: `build/m6-t2d-t0-retry.log`. The task stays in
  progress for the reviewer step and the lane-T gate.
