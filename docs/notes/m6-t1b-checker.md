# M6-T1b: the checker's two carried fixes

The rules are the approved text on main: `docs/ownership.md` section 3 (the
value-format class-name requirement) and section 7 (sanitized reason details),
with `docs/ir-spec.md` section 7's character definition. No assumption word,
same-behavior rule, IR flag producer or fixture is changed.

## Class names

Inspected `docs/value-format.md` sections 5 and 7 and the codec's
`Outcome.Threw.isClassName`: each binary-name segment is an ASCII identifier,
`[A-Za-z_$][A-Za-z0-9_$]*`, with single dots between segments. It uses a linear
character scan, without recursive regex matching. The checker applies that
same language in `TypeClasses.plain`, before either fixed-point rule can add
the class. Therefore both an invalidly named class and any class whose fields
depend on it stay open. The ordinary type rule supplies
`UNSUPPORTED_TYPE:<descriptor>` without line information. The name restriction
on fields remains the separate M7 item from the approved text.

Module tests exercise the M5-F4 shape directly: a final class named
`spec.module-info` with a final int field, and a getfield reader. Previously it
could be a value class although the codec could not encode an instance; the
reader now reports `UNSUPPORTED_TYPE:Lspec/module-info;`. A containing class
also remains open. Classification tests cover final/leaf classes, invalid name
segments, Unicode, and ordinary nested/underscore/dollar names.

## Details

Inspected `frontend/lift/Refusal.detail`: copied strings replace each ISO
control code point and each unpaired UTF-16 code unit with U+FFFD, preserve
valid surrogate pairs, then compare the sanitized bytes. `Reasons.of` is the
checker's existing constructor for generated details; its string overload now
performs that spelling before the reason reaches the ordered set. Reasons
copied from an already validated refused IR record retain their existing
spelling. No method id, callee list or lookup key is rewritten.

The module regression constructs two refused callees whose names contain
U+0085 and U+0086 and calls both on one source line. The caller gets one
`UNKNOWN_EXTERNAL` detail with U+FFFD, because the sanitized details coincide;
the manifest still holds both distinct callee ids. Other tests cover the full
ISO control range, lone surrogates, and a preserved supplementary character.

## Lane-T handoff

The reviewer's prerequisite step owns the pins in `review/M5-T2a` and the
M5-F4 reproduction, as M6-T1b's brief says. This branch changes none of those
files. The independent value-format-name fixture remains requested in
ownership 6.2; the module regression covers it meanwhile. Any affected
goldens and evidence are checked on lane T, with R6, R12, the gate and affected
deep. The new Gradle module is discovered by the existing settings file; no
gate step or testing-table command was added or changed.

## Continuation on lane S, 2026-10-19

The person's continuation instruction authorized the item 11 root command
once after the previous session's outside-task stop. In the foreground,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exited 0 in
417.140 s. All 516 CLI tests passed, including all 59 native-trace tests; the
`readlink /proc/65449/cwd errno=11` flake did not recur. The quiet log is
`build/m6-t1b-item11-continuation.log`. No tracer or test was changed to obtain
the result. The planned repair by construction is M6-S1-f3, outside this task.

Explicit `make t0` then passed, exit 0: wall 87.8 s, CPU 78.4 s, probe factor
1.72, judged 45.5 of 240 CPU s. All 1,903 IR documents and manifests and 9,830
Lean modules matched their goldens, the runtime built, and the affected smoke
differential passed. Log: `build/m6-t1b-checker-t0.log`. These are lane-S checks;
R12, R6, the gate and affected deep still belong to lane T.

The checker commit is `8be33d37`. Its normal hook's `make t0` passed: wall
22.3 s, CPU 41.1 s, factor 1.90, judged 21.5 of 240 CPU s. The smoke
differential checked 4,221 methods / 190,569 rows with no mismatches, timeouts
or crashes (`build/m6-t1b-checker-commit.log`).

After that commit, `./gradlew -q :frontend:kotlin:test :frontend:own:test`
exited 0 in 0.643 s, up to date. Its reports contain 15 Kotlin tests (10 ordinary
and five integration tests tagged gate) and 423 ownership tests, zero failures,
errors or skips (`build/m6-t1b-module-acceptance.log`). The task is ready for its
gate on lane T. The reviewer's prerequisite step, R12, R6, the gate, affected
deep, Done transition and review request remain for that continuation.
