# Reviewer fixtures: M12-T10b (L33's early stores in `frontend/lift`)

Run: `tests/fixtures/review/M12-T10b/run.sh [<repo root>]` (the gate runs it; `reads`: `cli`). About 15 CPU s, no wall-clock limit.

**The property** (`docs/ir-spec.md` L33 "Early stores (M12)", section 7's step-4 row; `docs/notes/m12-t1.md` sections 14 and 15
as M12-T1's step 0 approved them): for every object class `C` of a run, every constructor of `C` in the run is refused with one
`CTOR_EARLY_STORE:<id>` (`detail` required, `at` absent, V-RSN-2's order) for each constructor of `C` in its class file, lifted
or not, refused or not, reachable or not, whose code holds a `putfield` naming `C` and a field of array or class type and an
`invokespecial` of `C.<init>`, on any receivers, in any order; and the rule refuses nothing its words do not reach. Then no
accepted constructor is entered by the JVM with a field of array or class type already set (JVMS 4.10.1.9), and the callers of
the refused ones leave `M*` by the closure.

| File | What |
|---|---|
| `tools/Gen.java` | ASM: writes the classes of `rv/` (versions 61, 52, 49). Required by the plan: `Pair`, `Box` (M12-T1 round 4), `A52`, `A49`, `B52` (round 5). Added: `Out` (storing constructor outside the run), `Kinds` (interface, `Object`, `[L…;`, `[[I` fields; a `long` stored early adds nothing), `Names` (ids that differ only in characters a detail replaces: one reason; UTF-8 order with U+E000 and U+1F600), `Dead` (store and `this()` unreachable, v49), `Jsr49` (the store in a `jsr` subroutine before `this()`, v49; the old verifier takes it), `AfterRef` (reference stored after `this()` only: refused by the words' "any order"), and the controls `Scalar`, `Cap`, `Split`, `Other`, `After`, `Factory` (lifted) |
| `tools/p/Self.java` | javac 21: M12-T1 round 6's `Self` (O8): both constructors refused, `len` by the closure |
| `tools/p/Chain.java`, `tools/p/Outer.java` | javac 21 controls: delegation and an inner class's `this$0` before `super()` (lifted) |
| `tools/Witness.java` | the pinned JVM under `-Xverify:all`: every class verifies; `BoxUse.len(3) = 3` and `Jsr49(new int[4]).a.length = 4`, where a model of the delegated constructor that starts from the default object gives 1 and 0 |
| `tools/expect.py` → `expected/verdicts.json` | the expectations, written from L33's words (not from the tool) |
| `tools/judge.py` | one run's IR document and manifest against `expected/verdicts.json` |
| `tools/mutate.py` | `validate-ir` mutations of the reason (an `at`: V-RSN-4; no `detail`: V-RSN-3; empty or U+0085: V-RSN-1) and two planted documents the judge must fail on |

Round 1 (2026-10-30, on `93fa37ef4`): every check passes; no finding. `docs/reviews/M12-T10b.md` has the verdict and what was tried.
