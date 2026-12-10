# Review fixtures: M8-T3b

Four theorems of the proof regression suite on branch `M8-T3b` (round 1 on `302025c7a`, round 2 on `b9f1e8d58`):
`lean/ProofRegression/PopTricks.lean` (`funCorrect`, `AlgoPopCount.popTricks(int)`), `Crc32Step.lean` (`funCorrect`,
`AlgoCrcStep.crc32Step(int, byte)`), `Adler32.lean` (`funCorrect`, `AlgoAdler.adler32(byte[])`) and `Crc32ExnFree.lean`
(`exnFree`, `AlgoCrcStep.crc32(byte[])`), instances of `docs/promise/proof-templates.md` (v6 DRAFT, as amended at M8-T5b)
3.3 and 3.1, written by the amended `achates_theorem` (`docs/reviews/M8-T3b.md`).

**Property.** Each theorem says what its name says, on every input on which the method returns: `popTricks` is the
number of set bits of every `int`; `crc32Step` is one byte of the reflected CRC-32 of `java.util.zip.CRC32`, from every
state; `adler32` is the Adler-32 of RFC 1950 (`java.util.zip.Adler32`) of every non-null array; `crc32` returns on every
non-null array. No `pre` excludes an input on which the model returns; no `spec` restates the model. Each is the doc's
schema with these holes and carries the fingerprint the doc gives that schema.

`run.sh [<repo root>]` builds the four modules (`lake build`), compiles `lean/ReviewM8T3b/Specs.lean` and
`Statements.lean` to oleans in a scratch directory, writes and checks the module of part 2, compiles the three fixtures
and `tools/Oracle.java` with `javac`, and compares. About 7 s, under 12 CPU s, no wall-clock limit (not a timed set).
Each part runs whether or not another failed. No file here is a judged fixture: none carries the marker.

| File | What it checks |
|---|---|
| `lean/ReviewM8T3b/Specs.lean` | the reviewer's specifications, written from the method names and the published definitions, with nothing of the models: `popSpec` (the 32 bits counted one by one), `crcStepSpec` (the byte read unsigned xored in, then eight shifts with the polynomial `0xEDB88320` taken in on a set low bit), `crc32Spec`, `adlerSpec` (RFC 1950 on naturals). |
| `lean/ReviewM8T3b/Statements.lean`, section 1 | the reviewer's four statements (`pre` `True`, `True`, every `some arr`, every `some arr`), each proved by the prover's theorem alone. A theorem whose elaborated type is not, up to unfolding, the statement here (a narrower `pre`, another `spec`, another model) does not check. |
| section 2 | `crc32 none` and `adler32 none` are `.throw nullPointerException`, so `(∃ r, model d = .ok r) ↔ d.isSome = true` for both: the two array `pre` are the models' domain of normal return. |
| section 3 | published values through the theorems, by `decide`: popcount of 0, -1, `0x80000000`, `0x7FFFFFFF`, `0x12345678`, `0xF0F0F0F0`; the CRC-32 table entries 1, 128, 255 from state 0; the check value `cbf43926` of "123456789" by the model's step folded; Adler-32 of "Wikipedia" (`11e60398`) and of the empty array (1). |
| section 4 | each theorem's template (`templateOf?`: `funCorrect` three times, `exnFree` once) and exactly one witness in its module, of that theorem (`witnessOf?`). |
| `tools/schema.py` (part 2, round 2) | reads the `funCorrect` and `exnFree` blocks from the doc itself (section 1's bytes), fills every hole with the reviewer's text (`Specs.lean`'s functions, the weakest `pre`), and writes a module in which each instance is proved by the prover's theorem applied to its binders and `hpre`; and in which each theorem's `achates_template` fingerprint is compared with the one section 6's rule computes from the same bytes. A hole of the doc the reviewer did not fill, or a filled one the doc lacks, stops the script. |
| `tools/Oracle.java`, `lean/ReviewM8T3b/Oracle.lean` (part 3) | 2585 inputs (edge `int`s, every byte from states 0, -1 and a single bit, 400 random of each, arrays up to 70000 bytes, 5551 to 65537 bytes of `0xff` and `0x80` for Adler's 65521 wrap), against `Integer.bitCount`, a CRC-32 table read off `java.util.zip.CRC32` (`(s >>> 8) ^ T[(s ^ x) & 0xff]`), `CRC32` and `Adler32`, after the JVM's own `popTricks`, `crc32Step`, `crc32` and `adler32` agree with the JDK, and `crc32(null)`, `adler32(null)` throw `NullPointerException`. (a) `spec`: the reviewer's specifications, evaluated by Lean. (b) `model` (round 2): the generated models themselves, run as compiled code (each sealed operation's `csimp` theorem puts its real definition in the code), with no theorem and no `bv_decide` certificate: the theorems' content on 2575 inputs apart from the native axioms they rest on. Arrays over 6000 bytes are skipped there (`baload` reads a `List`, so a run is quadratic in the length); 5551 to 5553 bytes still wrap Adler's sums many times. |

**Plants** (scratch copies, not committed; the recipe in `docs/reviews/M8-T3b.md`). Round 1: a planted module of the
branch that builds and passes `scripts/check-proof-statements.sh` (`ok (4 statements, 4 witnesses, …)`) with `pre`
narrowed to the witness alone (`popTricks`, `x = 4042322160#32`), to non-empty arrays (Adler), to arrays of length 3
(`exnFree`), or to the state `-1` (the CRC step), or with a `spec` that restates the model (popTricks' masks, proved by
`rfl`; the CRC step's mask form), fails section 1. A specification evaluated in `Oracle.lean` with the byte
sign-extended, Adler modulo 65536, 31 bits counted, or the non-reflected polynomial `0x04C11DB7`, differs from the JDK on
689, 66, 219 and 332 of the 2585 inputs. Round 2, under the amended command: `popTricks` with `pre` the witness alone,
and the CRC step with `spec` the model's mask form and sign extension (proved by `simp` alone), each build and pass the
statement check, and each fails section 1 and part 2. The doc with one space added to the `funCorrect` block, with
`exnFree`'s `∃ r` made `∀ r`, or with `funCorrect`'s `hpre` negated, fails part 2 (the fingerprint; the type and the
fingerprint; the three instances). The model run with `crc32Signed` and `adler32Signed` in place of the two array
methods differs from the JDK on 396 of the 2575 inputs.
