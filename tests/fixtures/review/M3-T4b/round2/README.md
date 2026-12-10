# M3-T4b, round 2: the drivers of the second opinion on the activation commit

Round 2 of `docs/reviews/M3-T4b.md` confirms the goldens and evidence results that `b4ce432` adds for the 460 newly active
(fixture, compiler) pairs. Besides the product's own compare (`bin/achates fixtures golden`, `evidence --all`, `fixtures lint`)
and the header re-derivation written in the review, these scripts run the two reviewer judges that read the text on their own
over the source of every new pair, and compare their output with the committed goldens:

| file | what |
|---|---|
| `env.sh` | the class path of the `M3-T1c` and `M3-T3b` sets (the product jars of the CLI install, the ASM jars, ECJ, the Kotlin stdlib) and the two kits compiled once into `kit1c/` and `kit3b/` under `$R2_OUT` (default `build/review-probes/r2`): `javac -cp "$cp" -d kit1c <kit>/*.java review/M3-T1c/tools/Judge.java`, `javac -cp "$cp" -d kit3b <kit>/*.java <own>/*.java review/M3-T3b/tools/*.java` |
| `run-all.sh` | the `M3-T1c` judge (`judge1c`: the product lifter without the closure beside the kit's two lifters, the kit's interpreter against the JVM, the product emitter) and the `M3-T3b` judge (`judge3b`: the product checker on the kit's documents, `OwnModel` against the JVM, the manifest members computed again) over `tests/fixtures/{java,kotlin}/{ownership,pitfall,spec,tricky}` and the review sets with fixtures, one JVM at a time, output under `o1c/<compiler>/<group>/` and `o3b/<compiler>/<group>/`. The `3b` batches of the pitfall, spec and tricky groups stop on the kit model's `OutOfMemoryError` or run for ten minutes on one method (`new int[n]` on the model's inputs, no `bound:` read): kill them and use the per-file runner |
| `run-3b-perfile.sh <group>...` | the `M3-T3b` judge one file at a time, `-Xmx1g`, only the files of `pairs.json`; `timeout 60` a JVM in `run-rest.sh`'s form |
| `cmp1c.py` | each `o1c` document against `tests/fixtures/expected/ir/<compiler>/<key>.ir.json`: byte for byte, or the golden adds closure records only, or the judge adds the driver's `run` (a witness is no entry, `docs/fixture-format.md` sections 4 and 8); anything else is printed |
| `cmp3b.py` | each `o3b/<Name>.own.txt` line against the manifest golden: verdict, reasons (code, detail, line), `lean`, `reads`, `writes`, `returns.kind`, `callees`, `assumes`, `hazards`; the judge's problem lines classified (the kit's gaps below, `OTHER` printed) |
| `pairs.json` | the 460 pairs of `b4ce432` (`git diff --name-only --diff-filter=A b4ce432^ b4ce432 -- tests/fixtures/expected/ir`) |

Not in the gate: about 40 CPU minutes (the in-process kotlinc of the kit costs 3 to 5 s a file). Run from the repository root:
`bash tests/fixtures/review/M3-T4b/round2/run-all.sh`, then `python3 tests/fixtures/review/M3-T4b/round2/cmp1c.py` and `cmp3b.py`.

Result on `4b76580` (the review has the numbers): 449 IR goldens byte for byte, 9 differ by the driver only, 2 by the closure
(the stdlib record of `review/M3-T1a/Intrinsics.kt`, the L29 class of `review/M3-T1c/Refusals.asm`); 2,826 `ACCEPT` manifest
entries and 344 `REJECT` ones equal to the golden's, 0 off.

The kit's gaps, which the comparers classify and which are not findings on the goldens: the value model is `int` and `int[]`
only (narrowing `i2b`/`i2s`/`i2c`, `char` and `boolean` results, `long`, `byte` and multi-dimensional results differ or crash);
the prototype's keyword list lacks `at` and `prefix` (both in `lean-reserved.txt`); the `M3-T3b` judge reports a lifter
refusal where the header says `REJECT` (the product's manifest carries the lifter's reasons: `cmp3b.py` compares the codes);
the judge's header parser reads no `-*` selector; Lift2 fails on `tricky/SwitchDense` (M2) and the kit's kotlinc writes
`StringBuilder` code for `UnsupStringConcat` (M2); `review/M3-T3b/Overload` and `PlainNest` have no header and their
refusals are that set's pins.
