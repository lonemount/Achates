# Reviewer fixtures for M2-S1

M2-S1 (triage) set `**Milestone:** M2` and committed the ECJ goldens of the 51 M1 fixtures that list `ecj` (`tests/fixtures/
expected/{ir,lean}/ecj/`: 51 IR documents, 255 Lean modules, commit `b79452a`). The review is `docs/reviews/M2-S1.md`.

**Property.** Each ECJ golden is what the documents give for ECJ's class file of the fixture: the IR is the document
`docs/ir-spec.md` sections 2, 6 and 7 prescribe for the bytecode ECJ 3.46.100 writes under the flags of `docs/fixture-format.md`
section 5 (canonical, section 9; valid, section 10; `compiler` is `ecj`), its outcome under section 4 is the JVM's on ECJ's class
files for every argument tuple, and the Lean is the text `docs/naming.md` ("Generated code") prescribes for that document.

| File | Role |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Five checks, about 10 s: the 51 goldens under the M1-S1 judge with `-Dgoldens.compiler=ecj`; no stray ECJ golden; the relation to javac's goldens (46 equal but for the `compiler` field, five differ, as `docs/notes/compilers.md` says); one planted error per golden in a scratch copy is reported; `EcjShapes.java` judged live under `javac` and `ecj`. `run.sh --deep` runs the same five checks on JVMs with their default flags (below). |
| `tools/Live.java` | The M1-S1 judge applied to what `achates extract`, `achates check` and `achates lean --manifest` write today (M3-T3c: the checker runs between the two, and lean takes only the manifest of its document) for a fixture without goldens, under one compiler. |
| `EcjShapes.java` | Fixture (`compilers: javac, ecj`, `milestone: M2`, `ACCEPT`, `diff+monitor`): the shapes ECJ writes inside M1's straight-line subset and javac does not. A dead quotient or remainder is popped (`pop`, `pop2`) rather than stored, in `int` and `long`, alone, twice, after a used store, overwritten, chained, and under `& 0`, `* 0`, `| 0`: every division keeps its `check.divisor` (L9), 16 in each variant. A `final` local constant is inlined, also as a divisor of `long` width and as the constant `0`. `a = a + 1`, `a - 1`, `+ 200`, `+ 70000` (`iinc`, wide `iinc`, `iadd`). `b & true`, `b & false`, `b \| true`, `b \| false`, `b ^ false` and a local of them; `a & 0`, `a \| 0`, `a ^ 0`, `a << 0` and the `long` forms. A dead constant store, a dead `long` constant store, an unused parameter, `x = y = e`, a chain of copies, `a++` in an expression, and slot reuse across `int` and `long` blocks whose LocalVariableTable ECJ orders differently. 27 of the 38 methods differ in IR between the two compilers; the 11 others are the same document under both. |

The M1-S1 judge was extended for this review, with its default behaviour unchanged (`../M1-S1/run.sh` and `../M1-S2/run.sh` pass as
before): `Relift.compiler` (the `compiler` field; `compile` runs ECJ's `BatchCompiler` by reflection with section 5's flags when it is
`ecj`), `Canon.classesOverride` (the JVM of section 4 runs the given class files instead of a javac compile of the source), and
`Goldens` reads `-Dgoldens.compiler` (the directory under `expected/`, the fixtures whose header lists that compiler).

`EcjShapes.java` has goldens since M2-T6a (triage, `tests/fixtures/expected/{ir,lean}/{javac,ecj}/review/M2-S1/EcjShapes*`), so the
gate's golden step and the M1-S1 judge cover it too; check 5 here still judges the tool's live output against the documents.

**In the gate and in `--deep` (M2-R2, 2026-10-02).** The set read 60.8 and 59.3 CPU seconds in M2-T6a's two loaded gates against
the cap of 60 (decision "M2-S2" item 6; the M2-R2 gate of the same day read it at 23.2 CPU s, and alone at host load 3 it is 25.7:
user + system seconds of the set's processes, bash `time`, as the gate's `cpu` column). Its parts alone, with the JVM's defaults:
the tools' `javac` 4.4, the judge of the 51 goldens 7.0, the judge of the four planted copies 2.4, the two live runs 4.1 and 4.0,
plus the shell's `cmp` and `grep` of checks 2 and 3. Nothing in the set is sampled (no random programs, inputs or seeds: the
goldens, the plants and the live fixture are each one pinned check), so no input count shrinks it. The one cut that drops
nothing: in the gate, every JVM of the set (the tools' `javac` through `-J`, the two judges, the two live runs and, through
`JAVA_OPTS`, the CLI they start) runs with the C1 compiler alone, the serial collector and no perf data, the flags the gate
already gives the CLI (`scripts/gate.sh`, `short_jvm`): the same five checks, the same `ok` lines, 16.0 CPU s alone (9.7 s of
wall) and 15.7 under two busy loops on the two-core quota; the planted errors of check 4 are reported under those flags too
(the check is part of the gate form). `run.sh --deep` (`make deep`) runs the five checks with the JVMs' default flags, the
tiered JIT that the JVM of `docs/fixture-format.md` section 4 ran with before M2-R2: 26.3 CPU s alone. No fixture, verdict,
golden or tool changed.

```
tests/fixtures/review/M2-S1/run.sh [--deep] [<repo root>]
```

**M4-T2a step-5 sixth attempt, finding A16 (reviewer, 2026-10-08).** Found in passing: `scripts/gate.sh --prove-reads M2-S1` (the deep tier)
failed 41 lines of check 2, "ECJ golden … has no fixture that lists ecj", for the ECJ goldens of review/M3-T1a, M3-T1c, M3-T3a, M3-T3b and
M3-T4b. Those came after `reads` was written, and their fixtures were not declared. `reads` now holds `path tests/fixtures/review`, as
review/M1-S1's does, and the proof passes. No check changed. The M1-S1 judge this set runs now gives section 4 the class files Relift
compiled. For ECJ it did already, so its output here is the same.
