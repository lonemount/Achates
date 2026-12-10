# M6-F1b: F1 narrow external call bindings

Builder-trusted, lane S1 (cores 12–15). Starting HEAD: `17ff39691`;
the reviewer handoff in STATUS.md was committed and the tree was clean.

## Text and implementation

`docs/naming.md`, "Calls (M4)" case 2, requires a narrow call result
to bind `bN` before conversion into the caller's local. "Calls and imports"
reuses those forms for external models. "Unsigned boundaries and external
rows (M6)" preserves descriptor-width B/S results and the ordinary signed
int access conversion, with one fallible call.

Inspected [JVMS 21 §6.5 ireturn](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ireturn):
B/S return values are converted as by i2b/i2s before reaching the caller's
operand stack. The existing `Java.ofByte` and `Java.ofShort` sign extension
therefore stays. Runtime definitions inspected: `AchatesExec/Jdk/Kotlin.lean`
and `AchatesExec/Java/Conv.lean`. No runtime, acceptance rule, assumption or
promise changes.

The external-call emitter now uses `scope.fresh("b")` for a used narrow
result and converts that binding into the caller's local. It does this
after evaluating the arguments. Other external call paths keep their
existing bindings and write-backs. A supplemental `git apply --check` of
the seven Translator mutation patches found a context-only refresh needed
for `emit-jdk-fill-narrow-no-conversion.patch`: its trailing context expects
the write-model branch immediately after the argument loop. Its changed
line is untouched; the other six patches apply. Mutation patches are
outside builder-trusted's allowlist; this is recorded for the next owner.

The new fast module test calls UByte and UShort consecutively, requires
`b1`/`b2` with their matching conversions, and counts one invocation of
each row. Before the repair it failed on the missing `b1` binding
(75.953 s wall); the emitted text showed the old local rebinding.

## Validation

- Required root command, once in the foreground:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  exit 0, 306.869 s wall, no M6-flake3 occurrence.
- `ACHATES_CACHE="$PWD/build/m6-f1b-repair/cache" bin/achates fixtures golden --update`
  with exactly `tests/fixtures/kotlin/tricky/KtUnsigned{Add,Conv,ForRange,Mul,Shift}.kt`
  expanded to five arguments: exit 0, 3.032 s wall. Five documents and
  manifests, 27 modules examined; only the five `Funs.lean` files changed.
  Line-by-line comparison with starting HEAD proves every edit is one of
  the 18 call/conversion binding pairs: Add 3, Conv 9, ForRange 1, Mul 2,
  Shift 3; 11 UByte calls and 7 UShort calls.
- With the same scratch cache, `bin/achates fixtures golden` (the default
  check, no update): exit 0, 15.165 s wall. All 2,088 IR documents,
  2,088 manifests and 10,743 Lean modules equal, zero missing or failures.
  This covers the rest of the goldens as well. `git diff --raw main --
  tests/fixtures/expected` contains only the same 360 additions before and
  after this repair: every golden already on main is unchanged.
- `./gradlew -q :frontend:emit:test`: exit 0, 70.595 s wall;
  138 tests, zero failures/errors/skips, including the new regression and
  existing Lean build/run checks of signed B/S access results.

- Foreground `make t0`: PASS (`total ok`), wall 59.2 s of limit 180,
  C115.4 s, f1.00, judged115.4/240 CPU s; all steps ok, no M6-flake3
  occurrence. The ordinary commit hook enforces another `make t0`.

Logs are under
`build/m6-f1b-repair/`. No gate on S1; triage runs it on lane T after the
reviewer's next step. Overall M6-F1b remains in progress. The mutation
patch context refresh above also remains for its owner before that gate.
