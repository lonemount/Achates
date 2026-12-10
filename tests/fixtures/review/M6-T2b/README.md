# Review set M6-T2b: the fourteen unsigned external models

Round 1 of the review of M6-T2b (`docs/reviews/M6-T2b.md`): the sealed models of KU1's fourteen rows in
`lean/AchatesExec/Jdk/Integer.lean`, `Long.lean` and the new `Kotlin.lean` (namespace `Jdk.Kotlin`).

**The property.** On every input of its row, each model gives the pinned JVM's outcome for that exact row: the result's bits at the
row's result width, a comparison of exactly −1, 0 or 1, and for a zero divisor `java.lang.ArithmeticException` with its superclass
chain (`docs/ir-spec.md` section 4, "Unsigned flags and external calls (M6)"; PLAN D11). That holds for the compiled code a generated
package runs (the `csimp` substitution) and for the definition the kernel and a proof read (`.real`, the body of `_def`). Each model
meets section 4's table on every input, and the fourteen have exactly the names, conformance ops and types of `docs/naming.md`,
"Unsigned boundaries and external rows (M6)". The Kotlin rows are those of the pinned kotlin-stdlib 2.4.20, the jar the CLI's install
ships and Achates reads as the platform jar.

`run.sh [--deep] [<root>]` runs six checks (its header says each); about 20 CPU s alone, one JVM at a time. `--deep` (`make deep`):
the cases at five times the random count with a second seed (416,414 cases) and the kernel on every case, about 105 CPU s.

| File | What it is |
|---|---|
| `tools/Rows2b.java` | The cases (edge pairs, every bit with its neighbours, random and exact-division pairs, every byte and short) and the JVM's answers: the seven `java.lang` rows and `Intrinsics.compare`/`UnsignedKt` by `invokestatic`, the four `constructor-impl` rows by constant method handles; `where` prints each Kotlin class's code source |
| `tools/Run2b.lean` | The same cases answered by the public models; 31 planted wrong readings, each counted against the model on its op's cases |
| `tools/Kernel2b.lean` | `Kernel.isDefEq` of each `.real` application with the JVM's answer as a term (the class and chain written from the JVM's printout) |
| `tools/types2b.py` | naming.md's M6 table: its conformance ops (the cases' op names) and `#review_type` lines; `--plant <model>:widen|result` |
| `tools/Meaning2b.lean` | Fourteen theorems: each `.real` is its row of section 4 on every input (`u_w` as `toNat`, `s_w` as `toInt`) |
| `reads` | What the gate keys the set on: `lean`, `docs/naming.md` and the CLI's install (the stdlib jar) |

No file here carries the fixture marker: nothing is judged by `achates evidence`.

**What round 1 found.** No finding: all 112,351 gate cases (416,414 deep) agree with the JVM interpreted, under C1 and under C2
(where the six `Integer`/`Long` divide, remainder and compare rows are C2 intrinsics and the Kotlin rows inline), with the compiled
models and with the kernel on the definitions; every planted wrong reading is caught.
