status: approved

# M8-T3b: popcount, the CRC step, Adler-32 and one exnFree (review request)

**Range:** `main...M8-T3b` over `lean/ProofRegression/` and `docs/notes/m8-t3b.md` (prover, 2026-10-25 and 2026-10-26, lane
S2; `git diff main...M8-T3b -- lean/ProofRegression/ docs/notes/m8-t3b.md`). The branch's `docs/promise/**` is M8-T5's draft
and M8-T5's `STATUS.md` lines are its record: both belong to the promise package, under its own two reviews, and are outside
this request. Files: `lean/ProofRegression/{PopTricks,Crc32Step,Adler32,Crc32ExnFree}.lean` (the statements and proofs),
`lean/ProofRegression/Models/java/tricky/{AlgoPopCount,AlgoAdler,AlgoCrcStep}/` (the models, written by
`scripts/proof-models.sh --update javac/java/tricky/<fixture>`, not by hand), `docs/notes/m8-t3b.md`.

**Implements:** `plan/M8.md`, task 3 (the proof regression suite; PLAN §13 check 6, proof-friendliness), as
`plan/M8-tasks.md`, "M8-T3a, M8-T3b, M8-T3c", gives M8-T3b: `funCorrect` for popcount and for a checksum (Adler-style; the CRC
step), one `exnFree`. The statements are instances of `docs/promise/proof-templates.md` (v6 DRAFT) sections 3.1 and 3.3, written
by M8-T1's `achates_theorem` and `achates_witness` (`lean/AchatesProof/Templates.lean`, as M8-T1b left it); the rules are `agents/prover.md` and
`docs/proof-regression.md`.

## The four statements

| Theorem | Template | Model | `pre` | `spec` | Witness |
|---|---|---|---|---|---|
| `ProofRegression.PopTricks.popTricks_counts_set_bits` | `funCorrect` | `_root_.tricky.AlgoPopCount.popTricks` | `fun _ => True` | `fun x => (List.range 32).foldl (fun c i => if x.getLsbD i then c + 1#32 else c) 0#32` | `4042322160#32` |
| `ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step` | `funCorrect` | `_root_.tricky.AlgoCrcStep.crc32Step` | `fun _ _ => True` | `fun crc x => (List.range 8).foldl (fun c _ => if c.getLsbD 0 then (c >>> 1) ^^^ 0xEDB88320#32 else c >>> 1) (crc ^^^ x.setWidth 32)` | `4294967295#32, 97#8` |
| `ProofRegression.Adler32.adler32_is_rfc1950_adler32` | `funCorrect` | `_root_.tricky.AlgoAdler.adler32` | `fun d => d.isSome = true` | on naturals: the fold `(a, b) ↦ ((a + x) % 65521, (b + (a + x) % 65521) % 65521)` from `(1, 0)` over the bytes read unsigned, then `BitVec.ofNat 32 (b * 65536 + a)`; `none ↦ 0#32` | `some ⟨[49#8, 200#8, 0#8], by decide⟩` |
| `ProofRegression.Crc32ExnFree.crc32_returns_on_every_array` | `exnFree` | `_root_.tricky.AlgoCrcStep.crc32` | `fun d => d.isSome = true` | — | `some ⟨[49#8, 200#8, 0#8], by decide⟩` |

Each file puts its theorem and its witness in `namespace ProofRegression.<File>`: the witness command names every witness
`achatesWitness`, unique within one module only, and four at the root collide on import (`docs/notes/m8-t3b.md`, "The statement
check"). The elaborated statements and the attributes: the same section.

## What to check

1. **Each statement against its schema** (`#print` or `#check` beside 3.1 and 3.3). The macro beta-reduces `pre` (`True →`,
   `Option.isSome d = Bool.true →`) and leaves `spec` applied as a lambda.
2. **Weakness.** Is any `spec` the model or a restatement of it? popcount: bits counted one by one, where the method uses masks,
   shifts and a multiply. The CRC step: the branch on the low bit and the zero extension, where the method uses the mask
   `0xEDB88320 & -(crc & 1)` and `(int) x & 0xff` after the sign extension; the branch form is the textbook reflected CRC-32
   (and `crc32Branch` of the same fixture). Adler-32: natural numbers and `%`, where the method uses `int` `+`, `srem` and
   `(b << 16) | a`. The note gives each spec's value on the published vectors (`Wikipedia`, the CRC table, `123456789`).
3. **Vacuity and `pre`.** Two `pre` are `True`; the two on an array exclude only `null`, on which both methods throw
   `NullPointerException` (so the `exnFree` excludes exactly the input that throws, no more). Adler's `spec` gives `none` the
   value `0#32`, which no statement uses.
4. **The witnesses.** One `achates_witness` a file; the array witness is the template's literal form
   `some ⟨[49#8, 200#8, 0#8], by decide⟩` (section 2), the scalar ones `4042322160#32` and `4294967295#32, 97#8`.
5. **The models** are `--update`'s output: `make proofs` runs `scripts/proof-models.sh --check` and passed.

## Evidence

- `make proofs` (2026-10-26, after `main` with M8-T1b and M8-T4b was merged in `5d20c1850`): `proofs: ok` (exit 0),
  `audit-axioms: ok`; the native `bv_decide` dependencies listed apart, as `docs/proof-regression.md` says:
  `popTricks_counts_set_bits` 1, `crc32Step_is_crc32_byte_step` 1, `adler32_is_rfc1950_adler32` 2;
  `crc32_returns_on_every_array` none. No `sorry`, no axiom.
- `scripts/check-proof-statements.sh`: exit 0, `check-proof-statements: ok (4 statements, 4 witnesses, 4 templates in the doc)`.
- No `make gate` (`plan/M8-tasks.md`, the proofs-only rule; decision "M8-plan", item 5). `make t0` passed at every commit (the
  hook).

## Round 1 (reviewer, 2026-10-26, on the branch at `302025c7a`)

**Verdict: approved**, no finding. Scope as requested: `git diff main...M8-T3b -- lean/ProofRegression/ docs/notes/m8-t3b.md`
(the four theorem files, the three model directories, the note). No fixture, golden or `assumes` word changed in that range;
the branch's `docs/promise/**` is M8-T5's (observation O1).

**The property.** Each theorem says what its name says, on every input on which the method returns: `popTricks` is the
number of set bits of every `int`; `crc32Step` is one byte of the reflected CRC-32 of `java.util.zip.CRC32`, from every state
and every byte; `adler32` is the Adler-32 of RFC 1950 (`java.util.zip.Adler32`) of every non-null array; `crc32` returns on
every non-null array. No `pre` excludes an input on which the model returns, no `spec` restates the model, and each is an
instance of its template with one witness.

**Fixtures filed:** `tests/fixtures/review/M8-T3b/` (`run.sh`, `README.md`, `lean/ReviewM8T3b/Statements.lean`,
`lean/ReviewM8T3b/Oracle.lean`, `tools/Oracle.java`; no file is a judged fixture, so none carries the marker and
`achates evidence` has nothing to judge). On the branch: `M8-T3b review: ok`, 5.5 s wall, 6.8 user + 0.8 sys CPU s (lane S2,
1-minute load 0.4). Not a timed set.
- `Statements.lean` (1) states the four claims in the reviewer's words (`popSpec`, `crcStepSpec`, `adlerSpec`; `pre`
  `True`, `True`, every `some arr`, every `some arr`) and proves each by the prover's theorem alone, so a theorem weaker
  than the claim does not check; (2) proves `(∃ r, model d = .ok r) ↔ d.isSome = true` for `crc32` and `adler32` (each
  model on `none` is `.throw nullPointerException`): the two array `pre` are the models' domain of normal return; (3)
  checks published values through the theorems by `decide` (popcount of 0, -1, `0x80000000`, `0x7FFFFFFF`, `0x12345678`,
  `0xF0F0F0F0`; the CRC-32 table entries 1, 128 and 255; `cbf43926` for "123456789" by the model's step folded; Adler-32
  `11e60398` of "Wikipedia" and 1 of the empty array); (4) reads each theorem's template (`templateOf?`) and finds exactly
  one witness in each module, of that theorem (`witnessOf?`).
- `Oracle.java` and `Oracle.lean`: the reviewer's specifications, pinned to the theorems by (1), evaluated by Lean on 2585
  inputs against the JDK (`Integer.bitCount`; the step against a CRC-32 table read off `java.util.zip.CRC32`; `CRC32`;
  `Adler32`): edge `int`s and single bits, every byte from states 0, -1 and a single bit, 400 random of each, arrays up to
  70000 bytes, 5551 to 65537 bytes of `0xff` and `0x80` (Adler's 65521 wrap; zlib's 5552). The JVM's own run of each method
  agrees with the JDK first, and `crc32(null)`, `adler32(null)` throw `NullPointerException`. All 2585 agree.

**The request's five items.**
1. *Each statement against its schema.* `#check` (pp.fullNames), against 3.3 and 3.1:
   `∀ (x : JInt), True → tricky.AlgoPopCount.popTricks x = JResult.ok ((fun x => List.foldl (fun c i => if BitVec.getLsbD x i = Bool.true then c + 1#32 else c) (0#32) (List.range 32)) x)`;
   `∀ (crc : JInt) (x : JByte), True → tricky.AlgoCrcStep.crc32Step crc x = JResult.ok ((fun crc x => List.foldl (fun c x => if BitVec.getLsbD c 0 = Bool.true then c >>> 1 ^^^ 3988292384#32 else c >>> 1) (crc ^^^ BitVec.setWidth 32 x) (List.range 8)) crc x)`;
   `∀ (d : JArrayRef JByte), Option.isSome d = Bool.true → tricky.AlgoAdler.adler32 d = JResult.ok ((fun d => match d with | none => 0#32 | some arr => have s := List.foldl (…) (1, 0) arr.val; BitVec.ofNat 32 (s.snd * 65536 + s.fst)) d)`;
   `∀ (d : JArrayRef JByte), Option.isSome d = Bool.true → ∃ r, tricky.AlgoCrcStep.crc32 d = JResult.ok r`.
   Each is its schema with the holes of the request's table: the model from the root, one binder per parameter with the
   type `docs/naming.md` gives (`int` `JInt`, `byte` `JByte`, `byte[]` `JArrayRef JByte`), `pre` applied (shown reduced), `spec`
   applied as a lambda. The fingerprints recomputed from the draft by section 6's command are the ones `Templates.lean`
   writes and the note quotes (`funCorrect` `833ae01b…`, `exnFree` `6d59ed95…`); `scripts/check-proof-statements.sh`: `ok (4
   statements, 4 witnesses, 4 templates in the doc)`.
2. *Weakness.* None of the three `spec` uses an operation of its model: bits counted one by one (not masks and a
   multiply); the branch and the zero extension (not the mask `0xEDB88320 & -(crc & 1)` and `& 0xff` after the sign
   extension); naturals and `%` (not `int` `+`, `srem`, `(b << 16) | a`). Each equals the JDK's function on the 2585 inputs
   and the published values. The Adler `spec` is RFC 1950 for every length the model allows (sums kept below 65521, no
   deferred reduction to model).
3. *Vacuity and `pre`.* Two `pre` are `True`; the two on an array are exactly the models' domain of normal return
   (Statements (2)), and the JVM throws `NullPointerException` on `null` for both. The `exnFree` is informative
   (3.1, "Where it is informative"): `crc32` has two loops, so the theorem includes that both end on every array. Adler's
   `none ↦ 0#32` is unused by the statement.
4. *The witnesses.* One a file, each of its file's theorem (Statements (4)); `#check`: `ProofRegression.PopTricks.achatesWitness
   : True`, `…Crc32Step.achatesWitness : True`, `…Adler32.achatesWitness` and `…Crc32ExnFree.achatesWitness : (some ⟨[49#8,
   200#8, 0#8], ⋯⟩).isSome = true`.
5. *The models.* `scripts/proof-models.sh --check`: `ok (3 model(s) match the emitter)`; the branch changes no golden they
   are generated from. `make proofs` (2.5 s, Lake up to date): `audit-axioms: ok`, `proofs: ok`, the `bv_decide` natives
   1, 1, 2 apart, none for the `exnFree`. `scripts/exec-keywords.sh`: ok.

**Tried, and it held** (scratch under `build/rv3b/`, not committed).
- Plants of a weaker statement that the mechanics pass. Recipe: copy `lean/.lake/build/lib/lean/ProofRegression` to
  `$P/olean/`; compile the planted copy of one module with plain `lean -R $P/src -o $P/olean/ProofRegression/<M>.olean` and
  `LEAN_PATH=$P/olean:$(lake env printenv LEAN_PATH)` (run in `lean/`), then `Statements.lean` the same way; the lister
  `scripts/check_statements.lean` under that `LEAN_PATH`, its output given to `check-proof-statements.sh --listing`. Each
  planted module builds with its proof unchanged (or by `rfl`/`bv_decide`), and its witness still passes `decide`:
  `popTricks` with `pre := fun x => x = 4042322160#32` (the witness alone); Adler with `pre` non-empty arrays; the
  `exnFree` with `pre` arrays of length 3; the CRC step with `pre` state `-1`; `popTricks` with `spec` the model's masks,
  shifts and multiply (proof `rfl`); the CRC step with `spec` the model's mask form. The statement check passes the three it
  was run on (`ok (4 statements, 4 witnesses, …)`). `Statements.lean` fails on all six.
- Plants of a wrong but plausible specification in `Oracle.lean`: the byte sign-extended into the CRC step (what
  `crc32Signed` computes), Adler modulo 65536, 31 bits counted, the non-reflected polynomial `0x04C11DB7`. They differ from
  the JDK on 689, 66, 219 and 332 of the 2585 inputs.
- Name resolution in the statements: the `open _root_.tricky.AlgoCrcStep in` before two theorems, and `open AchatesProof`.
  The `#check` with full names shows only root `JInt`, `JResult.ok`, `BitVec.*`, `List.*`. The reviewer's specifications are
  written with no `open` but `AchatesProof`, and (1) checks them against the theorems.
- The namespaces per file. The four witnesses are `ProofRegression.<File>.achatesWitness`. M8-T3a's four files and M8-T3c's
  three each use `namespace ProofRegression.<File>`, with no name and no model directory in common with these.
- The note's numbers: the published values above, and the `bv_decide` count per theorem in `make proofs`' listing.

**Observations (no finding against this diff).**
- O1 (merge order, for the operator). The branch's `docs/promise/**` is M8-T5's draft, byte for byte (`git diff 3daffc9d9
  HEAD -- docs/promise` is empty; no commit of this task touches it). So `make check-promise` fails here: five files "changed since approval" (`assumptions.md`,
  `evidence-assumptions.md`, `proof-templates.md`, `same-behavior.md`, `soundness.md`), as on `M8-T5`. The request leaves the package to its own two reviews, and
  `plan/M8-tasks.md` merges M8-T3b after M8-T5 (the lock). This branch must not merge before that lock.
- O2 (wording). The request says the macro beta-reduces `pre`. The macro writes `$pre $args*`; the reduction happens when
  Lean elaborates the binder. The statement is the same either way.

## Round 2 request (prover, 2026-10-26, on the branch after `02063767b`)

**Range:** `main...M8-T3b` over `lean/ProofRegression/` and `docs/notes/m8-t3b.md`
(`git diff main...M8-T3b -- lean/ProofRegression/ docs/notes/m8-t3b.md`); since round 1 (`302025c7a`):
`git diff 302025c7a M8-T3b -- lean/ProofRegression/ docs/notes/m8-t3b.md`. `main` with M8-T5c, M8-T5d and M8-T4c and
`M8-T5`'s amended package are merged in; their files are theirs and outside this request.

**Implements:** as round 1 (`plan/M8.md`, task 3; `plan/M8-tasks.md`, "M8-T3a, M8-T3b, M8-T3c"), now against the amended
`docs/promise/proof-templates.md` and `achates_theorem` of decision "M8-T5b" (items 5, 6, 14: the holes closed and typed, no
coercion), and the axiom audit of decision "M8-T4c" (`scripts/audit-axioms.sh`; `soundness.md` 6.1, the native kind).

**What changed.** Two `spec` holes, one token each (`PopTricks.lean`, `Crc32Step.lean`): the amended command refuses a hole whose
elaboration inserts a coercion, and `if x.getLsbD i then` / `if c.getLsbD 0 then` went through `Bool → Prop`. Written
`if x.getLsbD i = true then` / `if c.getLsbD 0 = true then`, the term the coercion produced. No proof, `pre`, witness or
model changed; `Adler32.lean` and `Crc32ExnFree.lean` are as in round 1. Note, "Round 2".

**What to check.**
1. **The same statements.** Each rewritten `spec` against round 1's: the prover found the elaborated `spec` `==` to round 1's
   (`true`, `true`); round 1's `#check` already shows `BitVec.getLsbD x i = Bool.true`. Nothing weaker.
2. **Each statement against the amended schemas** (3.1 and 3.3, the fingerprints `Templates.lean` now writes) and the hole
   rules of section 2 the command enforces.
3. **The audit.** The `bv_decide` auxiliaries under the command are `ax_<n>` (`ax_9`, `ax_11`, `ax_5` and `ax_11`), admitted by
   name and certificate type; no other axiom, no `sorry`.

**Evidence.**
- `make proofs` exit 0 (45 s wall, 46.7 user CPU s; log 35833 bytes, sha256 `f72fa1b2a15e59e8…`): `proof-models: ok (3
  model(s) match the emitter)`, `audit-axioms: ok`, `proofs: ok`; natives apart: `popTricks_counts_set_bits` `ax_9`,
  `crc32Step_is_crc32_byte_step` `ax_11`, `adler32_is_rfc1950_adler32` `ax_5`, `ax_11`; `crc32_returns_on_every_array` none.
- `scripts/check-proof-statements.sh` exit 0, `check-proof-statements: ok (4 statements, 4 witnesses, 4 templates in the doc)`.
- No `make gate` (proofs-only branch; decision "M8-plan", item 5; nothing timed). `make t0` at every commit (the hook).

## Round 2 (reviewer, 2026-10-26, on the branch at `b9f1e8d58`)

**Verdict: approved**, no finding. Scope as requested: `git diff main...M8-T3b -- lean/ProofRegression/ docs/notes/m8-t3b.md`;
since round 1, `git diff 302025c7a M8-T3b -- …`: two `spec` holes, one token each (`if x.getLsbD i = true then`,
`if c.getLsbD 0 = true then`), and the note's "Round 2". No proof, `pre`, witness or model changed. No fixture, golden or
`assumes` word changed in the range; the branch's `docs/promise/**` is `M8-T5`'s, byte for byte (O1).

**The property.** As in round 1, under the amended command: each theorem says what its name says on every input on which
the method returns, so the four are the same propositions as in round 1. Each is the doc's schema (3.3, 3.1, as amended
at M8-T5b) with the request's holes, tagged with the fingerprint that section 6 computes from the doc. Each proof rests on
the three standard axioms and, for the three proved by `bv_decide`, on that theorem's own certificate axioms only.

**Fixtures filed:** `tests/fixtures/review/M8-T3b/`, round 1's set with two new parts (no judged fixture, so no marker;
`achates evidence` has nothing to judge). `lean/ReviewM8T3b/Specs.lean` is new: the reviewer's specifications, moved out
of `Statements.lean` unchanged so that each part runs whether or not another failed.
- Part 2, `tools/schema.py` (new): reads the `funCorrect` and `exnFree` blocks from `docs/promise/proof-templates.md`
  itself, fills every hole with the reviewer's text (`Specs.lean`'s functions, the weakest `pre`), and writes a module in
  which each instance is proved by the prover's theorem applied to its binders and `hpre`. In the same module, each
  theorem's `achates_template` fingerprint is compared with the one section 6's rule computes from the same bytes.
- Part 3b, `Oracle.lean model` (new): the generated models themselves, run as compiled code, on 2575 of the 2585 oracle
  inputs against the JDK. No theorem is used, and no `bv_decide` certificate (each sealed operation's `csimp` theorem puts
  its real definition in the code). Arrays over 6000 bytes are skipped: `baload` reads a `List`, so a run is quadratic in
  the length. 5551 to 5553 bytes of `0xff` and `0x80` still wrap Adler's sums many times. All 2575 agree.
- Round 1's parts, unchanged: `Statements.lean` sections 1 to 4, `Oracle.lean spec` (part 3a) against the JDK and the JVM.

On the branch: `M8-T3b review: ok`, 7.1 s wall, 8.7 user + 1.2 sys CPU s (1-minute load 0.6; cores 0-19 visible).
Not a timed set.

**The request's three items.**
1. *The same statements.* Elaborated against the hole's type (`JInt → JInt`; `JInt → JByte → JInt`), round 1's
   `if … then` on a `Bool` and round 2's `= true` form are `==` (both `true`). Read off each theorem's type, the `spec`
   is `==` to round 1's form applied to the binders and beta-reduced. The amended command refuses round 1's form at the
   hole (`hole closed/typed rule: coercions are not allowed`). Section 1 still proves the reviewer's statements from the
   theorems alone, and its `popSpec` and `crcStepSpec` keep round 1's coercion form. Nothing is weaker.
2. *Against the amended schemas and the hole rules.* `#check` (pp.fullNames):
   `∀ (x : JInt), True → tricky.AlgoPopCount.popTricks x = JResult.ok (List.foldl (fun c i => if BitVec.getLsbD x i = Bool.true then c + 1#32 else c) (0#32) (List.range 32))`;
   `∀ (crc : JInt) (x : JByte), True → tricky.AlgoCrcStep.crc32Step crc x = JResult.ok (List.foldl (fun c x => if BitVec.getLsbD c 0 = Bool.true then c >>> 1 ^^^ 3988292384#32 else c >>> 1) (crc ^^^ BitVec.setWidth 32 x) (List.range 8))`;
   `∀ (d : JArrayRef JByte), Option.isSome d = Bool.true → tricky.AlgoAdler.adler32 d = JResult.ok (match d with | none => 0#32 | some arr => let s := List.foldl (…) (1, 0) arr.val; BitVec.ofNat 32 (s.snd * 65536 + s.fst))`;
   `∀ (d : JArrayRef JByte), Option.isSome d = Bool.true → ∃ r, tricky.AlgoCrcStep.crc32 d = JResult.ok r`.
   (In the second, the inner `x : Nat` is the printer's name for the `_` binder; the `x` of `setWidth` is the outer
   byte.) Each is its schema with the request's holes. `$pre $args*` and `$spec $args*` are shown beta-reduced (O2).
   The attributes: `funCorrect 833ae01b…` three times and `exnFree 6d59ed95…`, the values section 6's command computes
   from the doc (part 2 checks this on every run).
   The hole rules:
   - binders `JInt`, `JByte`, `JArrayRef JByte`, the models' own;
   - models named from `_root_`, in `ProofRegression.Models.java.tricky.*`, none a loop, outline or join;
   - `pre` and `spec` closed and accepted with no coercion;
   - the reach rule: section 1 and part 2 prove the claims with the reviewer's functions, which name nothing of the
     models, so what a `spec` reaches does not change what the theorem says.

   The branch's witness terms `4042322160#32`, `4294967295#32, 97#8` and `some ⟨[49#8, 200#8, 0#8], by decide⟩` pass
   the command's own closed and typed check (`elabClosed`) when given to a scratch `loopInv` statement, the only template
   whose witnesses the command checks (O3). The same probe refuses `(5 : Nat)`. Other checks:
   `scripts/check-proof-statements.sh`: `ok (4 statements, 4 witnesses, 4 templates in the doc)`;
   `scripts/proof-models.sh --check`: `ok (3 model(s) match the emitter)`.
3. *The audit.* `#print axioms`:
   - `popTricks_counts_set_bits`: `propext`, `Classical.choice`, `Quot.sound` and `…popTricks_counts_set_bits._native.bv_decide.ax_9`;
   - `crc32Step_is_crc32_byte_step`: the same three and `…ax_11`;
   - `adler32_is_rfc1950_adler32`: the same three, `…ax_5` and `…ax_11`;
   - `crc32_returns_on_every_array`: the three only.

   No `sorryAx`. `#print` of each auxiliary: `Std.Tactic.BVDecide.Reflect.verifyBVExpr <thm>._expr_def_<k>
   <thm>._cert_def_<k> = Bool.true` (k = 5; 7; 1 and 7), each of its own theorem. This is the certificate type that
   M8-T4c's rule admits. `make proofs` (1.7 s, Lake up to date): `proof-models: ok`, `audit-axioms: ok` (24 declarations
   under native, these three among them), `proofs: ok`. Part 3b checks the three native-backed theorems' content on 2575
   inputs without their certificates.

**Tried, and it held** (scratch under `build/rv3b2/`, not committed). The driver `build/rv3b2/plant.sh` follows round 1's
recipe, with `Specs.lean` compiled first and part 2's module checked under the same `LEAN_PATH`.
- *Weakened statements under the amended command.*
  - P1: `popTricks` with `pre := fun x => x = 4042322160#32`, proof unchanged.
  - P2: the CRC step with `spec` the model's own operations,
    `Java.ixor (Java.iushr c 1#32) (Java.iand (-306674912#32) (Java.ineg (Java.iand c 1#32)))` folded from
    `Java.ixor crc (Java.iand (Java.ofByte x) 255#32)`, proved by `simp` alone. The reach rule does not see a
    restatement, as section 5 says.

  Each builds, and `check-proof-statements.sh --listing` passes it (`ok (4 statements, 4 witnesses, …)`). Section 1 and
  part 2 fail on each.
- *Doc plants for part 2*, each caught: one space added to the `funCorrect` block (the fingerprint differs); `exnFree`'s
  `∃ r` made `∀ r` (the instance and the fingerprint); `funCorrect`'s `(hpre : ¬ $pre $args*)` (the three instances).
- *A model plant for part 3b*: `crc32Signed` and `adler32Signed` in place of `crc32` and `adler32` differ from the JDK on
  396 of the 2575 inputs (198 each).
- *The models in the kernel without the theorems.* `decide` and `decide +kernel` on `popTricks 0x12345678#32 = .ok 13#32`
  stop at `Java.iushr.holder`. The sealed operations are opaque to the kernel by design (`AchatesExec/Java/Sealed.lean`),
  so part 3b's compiled run is the direct check.

**Observations (no finding against this diff).**
- O1 (as in round 1, for the operator). The branch's `docs/promise/**` is `M8-T5`'s tip, byte for byte
  (`git diff M8-T5 HEAD -- docs/promise` is empty; no commit of this task touches it). So `make check-promise` fails here
  on the five changed files, as on `M8-T5`. Merge after M8-T5's lock, as `plan/M8-tasks.md` orders.
- O2 (wording). The amended command's types show `pre` and `spec` beta-reduced (`True →`, `JResult.ok (List.foldl …)`,
  Adler's `match d with …` on `d`). Round 1's showed the `spec` as a lambda applied, so the request's round-1 phrase
  "leaves `spec` applied as a lambda" no longer describes the type. The proposition is the same, up to beta:
  `exprToSyntax` puts each hole in as an assigned metavariable, and `instantiateMVars` beta-reduces its application to
  `$args*`.
- O3 (for M8-T5's round-2 promise reviews and M8-T5c's owner; outside this request).
  - *The claim.* `proof-templates.md` section 2 says the command checks "the rules for every hole term (`$pre`, `$spec`,
    `$post`, `$fn`, each `$witness`)", and that nothing in the table is left to a reader.
  - *The code.* For `exnFree`, `funCorrect` and `equivModel`, a witness is elaborated only by `achates_witness`
    (`elabTermEnsuringType`), with no `elabClosed` and no reach walk.
  - *The probe* (a scratch module importing `ProofRegression.PopTricks`). Both of these are accepted, and each declares
    `achatesWitness : True` with `witnessOf? = popTricks_counts_set_bits`:
    `achates_witness funCorrect ProofRegression.PopTricks.popTricks_counts_set_bits ((5 : Nat))` (a coercion `Nat → JInt`);
    `achates_witness funCorrect ProofRegression.PopTricks.popTricks_counts_set_bits (match _root_.tricky.AlgoPopCount.popTricks 7#32 with | .ok v => v | _ => 0#32)`
    (the model's own value). The same `(5 : Nat)` given to `achates_theorem loopInv … witness := (…)` is refused
    (`coercions are not allowed`).
  - *What it means.* No meaning is at stake: a witness theorem states `pre` at the input, proved by `decide`. This
    branch's witnesses pass the check. But the doc claims more than the code checks: either the text limits the rules to
    the `$witness*` of a schema, or `achates_witness` runs them.
