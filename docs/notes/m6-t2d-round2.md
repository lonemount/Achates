# M6-T2d round-1 repairs

Builder, 2026-10-20, lane S1 (cpuset 12–15, quota four cores), from
`92d4f9d92`. The controlling findings are F1–F4 in
`docs/reviews/M6-T2d.md`. KU1's fourteen descriptors and KU3 were read
from `M6-T2a:docs/ir-spec.md` 7.2, with that branch's step-0 review and
the task's prior note `docs/notes/m6-unsigned-closure.md`.

The seven J and seven K candidates, their closures, G's grammar and the
byte comparison stay unchanged. These repairs concern the review census
and class-file access. No review set, fixture or trusted path is edited.

- F1: `ModelRoots.reach()` explicitly includes the seven K rows, L29's
  four exact signatures, and nine declared L35 constructors of KS4's
  five modeled Kotlin exception classes. The four classes in `kotlin/`
  declare both `()V` and `(Ljava/lang/String;)V`;
  `kotlin/io/ReadAfterEOFException` declares only the latter. No name
  pattern admits another method. At the pin the reach is twenty roots,
  104 methods, 24 classes, 23 initialized classes, 32 image targets,
  26 image overrides and 17 constants; dynamic sites and reflective
  loaders remain zero. The pinned module assertions follow this census.
- F2: `JdkImage.header()` ignores `NestHost` and `NestMembers` when the
  class-file major version is below 55 (JVMS 4.7, as the review states).
  Such a class is its own nest. The existing access test now checks the
  same private static call at versions 52 and 55: rejected, then admitted.
- F3: an `ldc` of `CONSTANT_Dynamic` contributes a dynamic site to both
  the reach's `invokedynamic` census and the initializer facts. The fact
  identifies its name and descriptor; the renderer never executes the
  bootstrap. The existing synthetic reach test now covers both a dynamic
  constant and an `invokedynamic` site.
- F4: after resolving a method, the reach checks its declaring owner
  for `ClassLoader.loadClass`, retaining the spelled owner in the fact.
  The symbolic and resolved checks insert into the same set, so a call
  spelled `ClassLoader` is counted once. The synthetic test now includes
  `SecureClassLoader.loadClass(String)` as well as `Class.forName`.

The architect's text still needs the F1 wording correction recorded in
the review: N12/KU3 and the unsigned text's 7.2 should say twenty roots
(seven K, four L29, nine constructors), 104 methods and 24 classes at the
pin. Choosing whether future constructor roots follow the five named
classes or KS4's rule remains the architect's. This builder implements
the review's explicit twenty pinned calls and does not edit those paths.

Validation follows below. No gate runs on S1, per the person's instruction;
the standalone sets are untimed lane checks, not a lane-T gate record.

## Lane checks

1. Module acceptance:
   `./gradlew -q :frontend:jdkclosure:test :frontend:cli:test --tests '*JdkClosure*' :frontend:cli:installDist`
   passed. The closure module's 29 fast tests and two gate-tagged image
   tests pass; the CLI's three closure tests and its convention-selected
   gate tests pass. The first attempt found an additional eleven-root
   assertion in `ClosureListingTest`; it was updated to twenty and this
   final attempt passed. Gradle's checkout lock serialized the attempts.
2. Two fresh `jdk-closure` renders compare byte for byte;
   `jdk-closure --check` passes with 49 roots. Reading the listing diff:
   only `reach` facts change. The 49 verdicts (43 admitted, six blocked),
   all G closures and all jar/initializer facts retain their bytes.
   Scratch renders: `build/m6-t2d-round2-{first,second}.txt`.
3. `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/M6-T2d/run.sh` alone:
   exit 0, **160 ok, 0 FAIL**, wall 14.03 s, user 18.48 s, system 2.52 s.
   All finding checks now pass; the count falls from round 1's 161 to
   160 because `plant nest52` now stops in both readers and the unchanged
   set conditionally skips its reach comparison when the render stops
   (`Probe6d.java`, `plants()`). The other checks remain present and pass.
   Scratch output: `build/m6-t2d-round2-review6.log`.
4. Then `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/M5-T2d/run.sh`
   alone: exit 0, **568 ok, 0 FAIL**, wall 4.88 s, user 5.97 s, system
   0.48 s. Scratch output: `build/m6-t2d-round2-review5.log`.

The review sets and their comparisons have no edits. No deep tier or gate
ran on this lane. The required foreground root command and commit T0
results follow.

5. Required foreground root command before the repair commit:
   `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
   exit 0, wall 311.47 s. No test failure, including no known trace stop;
   the sampled `MutationNativeTraceTest` wait progressed to later tests.
   Scratch output: `build/m6-t2d-round2-root.log`.
6. Explicit `make t0` before the repair commit passed: wall 15.3 s,
   C 17.8 CPU s, f 1.00, judged 17.8 of 240 CPU s, Q 4/1. Every row ok,
   no limit end. Scratch table: `build/m6-t2d-round2-t0.log`.

Repairs F1–F4 are committed together in `57b40d48a`. Its hook's `make t0`
passed: wall 11.9 s, C 14.8 CPU s, f 1.00, judged 14.8 of 240 CPU s,
Q 4/1, every row ok, no limit end. Scratch output:
`build/m6-t2d-round2-repair-commit.log`. The next commit requests round 2
with that mapping and retains round 1. STATUS keeps the task in progress,
ready for its gate on lane T; no gate or Done line on S1.

The required foreground root command ran once more after the final STATUS
edit and before the round-2 request commit: **exit 0**, wall 299.27 s,
no test failure or known trace stop. Scratch output:
`build/m6-t2d-round2-final-root.log`. The original round-1 request/review
below the inserted request was compared with `92d4f9d92` and is byte-equal.
Final explicit `make t0`: **PASS**, wall 11.2 s, C 13.2 CPU s, f 1.00,
judged 13.2 of 240 CPU s, Q 4/1, every row ok, no limit end. Scratch
table: `build/m6-t2d-round2-final-t0.log`.
