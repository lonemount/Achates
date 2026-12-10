# M8-T3b: four theorems of the proof regression suite (prover, lane S2, 2026-10-25)

Branch `M8-T3b` from M8-T5's `3daffc9d9`, `main` merged in `15ab260df` and again, with M8-T1b and M8-T4b, in `5d20c1850`
(no conflict either time). Models by
`scripts/proof-models.sh --update javac/java/tricky/{AlgoPopCount,AlgoAdler,AlgoCrcStep}`, never edited.

## The theorems

| File | Theorem | Template | Target | `pre` | Witness | Native |
|---|---|---|---|---|---|---|
| `lean/ProofRegression/PopTricks.lean` | `ProofRegression.PopTricks.popTricks_counts_set_bits` | `funCorrect` | `AlgoPopCount.popTricks(int)` | `True` | `4042322160#32` (`0xF0F0F0F0`) | `bv_decide`, 1 |
| `lean/ProofRegression/Crc32Step.lean` | `ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step` | `funCorrect` | `AlgoCrcStep.crc32Step(int, byte)` | `True` | `4294967295#32, 97#8` | `bv_decide`, 1 |
| `lean/ProofRegression/Adler32.lean` | `ProofRegression.Adler32.adler32_is_rfc1950_adler32` | `funCorrect` | `AlgoAdler.adler32(byte[])` | `d.isSome = true` | `some ⟨[49#8, 200#8, 0#8], by decide⟩` | `bv_decide`, 2 |
| `lean/ProofRegression/Crc32ExnFree.lean` | `ProofRegression.Crc32ExnFree.crc32_returns_on_every_array` | `exnFree` | `AlgoCrcStep.crc32(byte[])` | `d.isSome = true` | `some ⟨[49#8, 200#8, 0#8], by decide⟩` | none |

The specifications, each a total function with no operation of the model:
- popcount: `(List.range 32).foldl (fun c i => if x.getLsbD i then c + 1#32 else c) 0#32`, the bits counted one by one (the
  method uses the masks `0x55555555`, `0x33333333`, `0x0F0F0F0F` and the multiply by `0x01010101`);
- the CRC step: the byte zero-extended and xored in, then eight times `if c.getLsbD 0 then (c >>> 1) ^^^ 0xEDB88320 else c >>> 1`
  (the method: the sign extension of the byte, `& 0xff`, and the mask `0xEDB88320 & -(crc & 1)`);
- Adler-32: on naturals, `arr.val.foldl (fun s x => ((s.1 + x.toNat) % 65521, (s.2 + (s.1 + x.toNat) % 65521) % 65521)) (1, 0)`,
  then `BitVec.ofNat 32 (s.2 * 65536 + s.1)`; `none` gives `0#32`, which `pre` excludes (the method throws
  `NullPointerException` there).

The specifications give the published values (`#eval` on the three spec functions, copied by hand into a scratch file under
`build/`; not committed): Adler-32 of `Wikipedia` is `11e60398`; the CRC step from state 0 on byte 1 is `77073096` and on byte
255 is `2d02ef8d` (the entries 1 and 255 of the CRC-32 table); the CRC-32 of `123456789` by the step (start `~0`, final `~`) is
`cbf43926`, the check value; popcount of `0xF0F0F0F0`, 0 and -1 is 16, 0 and 32.

## The statement check (after M8-T1b and M8-T4b, 2026-10-26)

On 2026-10-25 `scripts/check-proof-statements.sh` exited 2 here: `AchatesProof.templateOf?` and `AchatesProof.witnessOf?` were
not defined, and `achates_witness` wrote an `example`, whose attribute does not persist (`STATUS.md`, "Blockers",
"M8-T3b → M8-T1"). M8-T1b defines both and writes a named theorem `achatesWitness` (a fresh name from `mkUnusedBaseName`)
tagged `@[achates_witness_of <theorem>]`. After `main` was merged in `5d20c1850`:

- `make proofs` first **failed** at its third step: `print_axioms: cannot import: import ProofRegression.Crc32Step failed,
  environment already contains 'achatesWitness' from ProofRegression.Adler32`. `mkUnusedBaseName` looks only at the module
  being elaborated, so four modules that each declare a witness at the root all name it `achatesWitness`, and the import of
  all four collides. The cure in the four files: each puts its theorem and witness in a namespace of its own,
  `namespace ProofRegression.<File>` … `end` (no statement changed; the theorems' full names gain the prefix). Any prover's
  second file at the root meets the same (`STATUS.md`, "Findings").
- The two array witnesses are now the template's literal form `some ⟨[49#8, 200#8, 0#8], by decide⟩` (section 2), which
  M8-T1b's round trip accepts; the old `some (JArray.filled 3 200#8)` is gone.
- Then `make proofs`: `proofs: ok`, exit 0, `audit-axioms: ok`, the `bv_decide` natives 1, 1, 2, 0 as before; and
  `scripts/check-proof-statements.sh`: exit 0, `check-proof-statements: ok (4 statements, 4 witnesses, 4 templates in the
  doc)`, about 7 s (lane S2, nothing timed).

The attributes as read on 2026-10-25 from the compiled modules (before the namespaces; `#eval` of
`AchatesProof.Templates.templateAttr.getParam?`): `funCorrect` with fingerprint
`833ae01b89fa4d084862292f8d582fa5efb7e1be00e41272fe6dac8fc6d971de` on the three `funCorrect` theorems and `exnFree` with
`6d59ed958ba5694dafa5ded95d9f6acd62c8ae7dcde2bd8158f2fda940899b55` on `crc32_returns_on_every_array`, the fingerprints the
check computes from `docs/promise/proof-templates.md`; the check now compares them itself. The elaborated statements
(`#check`): `∀ (x : JInt), True → tricky.AlgoPopCount.popTricks x = JResult.ok ((fun x => …) x)`, and the same shape for the
others; `exnFree`'s is `∀ (d : JArrayRef JByte), Option.isSome d = Bool.true → ∃ r, tricky.AlgoCrcStep.crc32 d = JResult.ok r`.

## What the proofs use (for the next prover)

- **A straight-line method:** `unfold` the model, `simp only [List.range, List.range.loop, List.foldl]` to unroll a fold over a
  literal range, `congr 1`, `simp only [java_bv]`, `bv_decide` (32-bit multiply included: about 2 s).
- **A loop with a constant bound** (`for (k = 0; k < 8; k++)`): after `dsimp only` (the model's `let`s are `have`s),
  `repeat (rw [m.loop0.eq_1]; simp only [Java.icmpge_def, Java.iadd_def, BitVec.reduceAdd, BitVec.reduceSLE, Bool.false_eq_true, ↓reduceIte])`
  unrolls every turn and the exit.
- **A loop over an array** (`for (i = 0; i < d.length; i++)`): `obtain _ | arr := d` (the `none` case closes from `pre`), then
  a `have` by induction on `n = arr.nElems - i.toNat` for every state and `i` with `i.toNat ≤ arr.nElems`. The test
  `icmpge i (ofNat nElems)` is `decide (nElems ≤ i.toNat)` from `BitVec.sle_eq_decide` and `AchatesProof.BV.toInt_eq_toNat`
  (both below 2^31, `AchatesProof.Array.length_lt`); the load is `AchatesProof.Array.baload_ok`; `Java.checkIndex_def` with
  the bound; `i + 1` by `AchatesProof.BV.iadd_toNat`; the list step by `List.drop_eq_getElem_cons` and `List.foldl_cons`.
  `AchatesProof.Array` is not imported by `import AchatesProof`; a file imports it.
- **`irem` by a positive constant of a nonnegative value:** `simp only [BitVec.srem, hm, hy]` with `v.msb = false`
  (`BitVec.msb_eq_false_iff_two_mul_lt`) and `(65521#32).msb = false` (`decide`), then `BitVec.toNat_umod`.
- **`bv_decide` inside a long proof** failed once with `unknown free variable` when the context held the array, the
  induction's facts and the hypothesis `hpre`; stated first, as a `∀` with `clear hpre` (and the other `have`s), it closes.
- **An array witness** is `some ⟨[…], by decide⟩` since M8-T1b; before it the witness command's round trip refused that form
  (`Invalid ⟨...⟩ notation`), and a closed term with no proof inside (`some (JArray.filled 3 200#8)`) was the way round.
- **One namespace per file** (`namespace ProofRegression.<File>`): every witness is a theorem named `achatesWitness` in the
  current namespace, unique within one module only.

No goal stuck, so `bin/achates counterexample` was not run; no lemma request; no template wrong.

## Round 2 (session 2, 2026-10-26: `main` with M8-T5c and M8-T5d, then `M8-T5`'s amended templates)

- **A `Bool` condition is a coercion.** The amended `achates_theorem` refuses a hole term whose elaboration inserts a coercion
  (`hole closed/typed rule: coercions are not allowed`; `Templates.lean`, `elabClosed`, which looks for `CoeExpansionTrace` in the
  hole's info trees). `if b then … else …` with `b : Bool` elaborates through `Bool → Prop`, so both bit-walking `spec`s were
  refused. Written as `if b = true then`, the term the coercion produced, the elaborated `spec` is the same `Expr`
  (`==` on the two elaborations, with the hole's expected type `JInt → JByte → JInt` for the CRC step: both `true`). The error
  points at the hole's first token. `fun _ => True` and `fun d => d.isSome = true` pass.
- **`bv_decide`'s auxiliary under the command is named `ax_<n>`.** The command elaborates the proof itself (`Term.withDeclName`,
  then `addDecl`) instead of going through a `theorem` command, and Lean names `bv_decide`'s certificate axiom
  `<thm>._native.bv_decide.ax_<n>` (here `ax_5`, `ax_9`, `ax_11`) instead of `ax_<n>_<n>` (`ax_1_5`, inside a `theorem`);
  `#print` shows `Std.Tactic.BVDecide.Reflect.verifyBVExpr <thm>._expr_def_<k> <thm>._cert_def_<k> = true`. The axiom audit's
  native rule matches only the second form, so `make proofs` refuses the three theorems proved with `bv_decide` (`STATUS.md`,
  "Blockers", "M8-T3b → the axiom audit"). A suite file cannot hold a helper `theorem` (the statement check refuses one without the
  attribute), so the auxiliary cannot be moved into one.
- Runs: the root Gradle command, warm, 5 s, exit 0; `make proofs` exit 2 at the audit, everything before it ok (`lake build`,
  `proof-models: ok`); `scripts/check-proof-statements.sh` exit 0, `ok (4 statements, 4 witnesses, 4 templates in the doc)`.
- **Answered by M8-T4c** (on `main`, `38b38fd0c`, decision "M8-T4c"): `scripts/audit-axioms.sh` admits a `bv_decide`
  auxiliary by its name in either form (`ax_<n>` or `ax_<n>_<n>`) together with its certificate type. `main` merged at
  `02063767b`, no conflict; no proof or statement changed. `make proofs` exit 0 (45 s wall, 46.7 user CPU s, Lake mostly
  up to date; log 35833 bytes, sha256 `f72fa1b2…`): `proof-models: ok (3 model(s) match the emitter)`, `audit-axioms: ok`,
  `proofs: ok`; the natives listed apart, `popTricks_counts_set_bits` `ax_9`, `crc32Step_is_crc32_byte_step` `ax_11`,
  `adler32_is_rfc1950_adler32` `ax_5` and `ax_11`, `crc32_returns_on_every_array` none. `scripts/check-proof-statements.sh`
  exit 0, `ok (4 statements, 4 witnesses, 4 templates in the doc)`.
