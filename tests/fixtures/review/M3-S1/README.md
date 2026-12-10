# Reviewer fixtures for M3-S1

M3-S1 (triage) switched the milestone line of `STATUS.md` to M3 and committed the 12 goldens that `review/M2-T6a/EmitShapes.java`
lacked: `tests/fixtures/expected/{ir,lean}/{javac,ecj}/review/M2-T6a/EmitShapes*` (2 IR documents, 10 Lean modules, all new
files; no golden changed). The review is `docs/reviews/M3-S1.md`.

**Property.** Each of the 12 goldens is exactly what the documents give for its compiler's class files of `EmitShapes.java`:
the IR is the document `docs/ir-spec.md` prescribes for the judged methods of the header and their closure, canonical and valid,
with the header's verdicts, and its outcome under section 4 is the JVM's on those class files; the Lean is the text
`docs/naming.md` prescribes for that document, byte for byte, in the `partial_fixpoint` form the goldens have before M3-T11. And the
switch left no fixture of an earlier milestone without goldens.

| File | Role |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). About 15 s of wall and 18 CPU s alone on the gate's C1 JVMs (22 when `lean/.lake` has no object files of the Achates modules yet); `--deep` runs the same checks with the JVM's default flags. (1) Every review fixture of milestone M1 or M2 has an IR document and five Lean modules under each compiler its header lists (75 pairs), and every golden under `expected/*/review/` belongs to a review fixture that lists its compiler (no stray). (2) The 12 goldens under the M2-T6a review's judge (`../M2-T6a/tools`: `M2Goldens` over `Linked.second`, Spec2 and `Reemit2`): IR = the second reading byte for byte, canonical, valid, the records of 7.1's run set, the header's verdicts, section 4 against the JVM with 300 inputs a method under the header's bounds (2,170 runs); Lean = the second emitter's text. (3) The relation between the compilers' goldens, pinned in `expected/`. (4) Nine planted errors in copies of the goldens, each reported (below). (5) The committed Lean of each compiler, as a Lake package against `lean/`: builds with no warning, the fixpoint check of M2-T3a counts its 16 `partial_fixpoint` functions, the executable's registry lists the header's 11 methods. |
| `expected/ecj-vs-javac.ir.diff` | The lines by which the ECJ IR document differs from javac's once the `compiler` field is renamed: only `recUnit`, where ECJ drops the dead local `s` and the two stores of the `if`'s arms (`docs/notes/compilers.md`: a dead store is dropped). `Types`, `Consts`, `Bridge`, `Main` are identical between the compilers. |
| `expected/ecj-vs-javac.funs.diff` | The lines by which ECJ's `Funs.lean` differs from javac's once the compiler in each function's comment is renamed: the two `let s :=` lines of `recUnit`, nothing else. |

**M3-S1fix** (reviewer, 2026-10-03). Check 5 failed now and then in the merge gates of branches that do not touch this set
(a missing `Bridge.olean`, a bus error in clang compiling `Bridge`). The cause was one line of `run.sh`: `local c="$1" d="$tmp/lake-$c"`
expands `$c` before `local` assigns it, so `d` took the script-global `c` left by the last `for c in javac ecj` loop, and both
packages were copied into and built in `$tmp/lake-ecj` by two Lake processes at once. Since then each compiler's package has its
own directory and the two build one after the other (the first also compiles the Achates modules' objects into `lean/.lake/build/ir`
when `lake build AchatesExec AchatesProof` left none). Until the fix, the "javac" line of check 5 reported the package of whichever
copy won; the javac goldens now build as a package on their own. Details: `docs/reviews/M3-S1.md`, "M3-S1fix".

**The planted errors** (check 4; one per copy of a golden, judged under its compiler alone): the parameter `review_` written
`review` (a name that Lean reads in its own way); the `long` dummy `0#64` written `7#64`; the `Unit` parameter of `recUnit.join1`
named; the dropped call `let _ ← seven ()` bound to a name; the `toBool 0#32` of `anyOdd`'s normal exit written `1#32` (ecj); the
`compiler` field written `ecj` in javac's document; the constant `dummyLong` returns from its loop written `8` (the second reading
and the JVM both report it: the JVM at every `n` above 7); ECJ's document and modules replaced by a copy of javac's with the
compiler renamed (its document is reported; the Lean of a consistent copy is not, because the second emitter reads the document);
ECJ's `Funs.lean` alone replaced by javac's (reported by the text).

```
tests/fixtures/review/M3-S1/run.sh [--deep] [<repo root>]
```

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). The golden loops ask for seven modules; check 1's plant now misses 8 goldens (the IR and seven modules), was 6; `lakepkg` has naming.md's roots and its fixpoint check the six modules `main` builds. Run alone on the branch: exit 0.
