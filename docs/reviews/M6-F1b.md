status: approved

diff: main...M6-F1b

Requested next step: the reviewer's F1 follow-up on the narrow-call repair
after `17ff39691`. Overall M6-F1b remains in progress; the lane-T gate and
final Done handoff belong to triage after the reviewer step. No gate ran
on lane S1, as instructed for this repair session.

The external-call emitter binds a used narrow result once as fresh `bN`,
then converts it into its IR local. A fast module test requires successive
UByte and UShort calls to use `b1` and `b2` with their matching conversions.
Exactly five kotlinc `Funs.lean` goldens change, only the 18 corresponding
binding/conversion pairs. Main's existing goldens remain byte for byte.

Implemented sections:

- PLAN.md §6.3, Lean output conventions, and §8, conversions/JDK models.
- docs/naming.md, "Objects, calls and exceptions (M4)", "Calls" case 2;
  "JDK models (M5)", "Calls and imports"; and "Unsigned boundaries and
  external rows (M6)".

Validation: required foreground root Gradle command passed; all 2,088
IR documents/manifests and 10,743 Lean modules match in the full golden
check; emitter module tests passed (138 tests, no failures/errors/skips).
Foreground `make t0` passed (`total ok`, W59.2 s, judged115.4/240 CPU s).
The new regression failed before the repair. Details and timings:
[m6-f1b-narrow-call-bindings.md](../notes/m6-f1b-narrow-call-bindings.md).

Superseded: the supplemental finding was answered (reviewer re-cut, builder
installed `mutation/patches/emit-jdk-fill-narrow-no-conversion.patch` at
`eb177dd2b`; review/M5-F3b passes).

## Round 1 request (triage, 2026-10-24)

Triage's gate on lane T (head `be9f428ae`, fourth run) is green: `total ok`,
wall 596.0 / budget 600 / limit 1800, C1752.3, f1.00, judged 1752.3 / 2400
(`docs/runs/M6.md`, "fourth gate"; `docs/runs/M6-F1b-gate4.log.gz`). The three
earlier red gates were reviewer sets lagging the new goldens (M3-T4a, M5-F3b,
M6-T2f, then M6-T3a's census pin); each is answered and recorded.

Files for review (`git diff --name-only main...M6-F1b`):

- Product: `frontend/emit/.../Translator.java` (narrow-call binding, F1's
  repair `be08993ef`), `JdkCallsTest.java`, the patch above.
- Fixtures (test writer): 37 files in `tests/fixtures/{java,kotlin}` (the
  unsigned, sealed, data-class, nullable, companion, default-arg groups of
  M6-F1b) and `tests/fixtures/CATALOG.md` rows for them.
- Goldens (`tests/fixtures/expected`): 360 new files, `main...M6-F1b`: 44 IR
  documents, 44 manifests, 228 Lean modules, plus evidence results; 44
  `Funs.lean` among them; the five F1-repaired kotlinc `Funs.lean` goldens
  were regenerated, 18 binding/conversion pairs.
- Evidence: `evidence --all` 684 of 684 methods pass in the first gate and
  `evidence --all` ok in the fourth; 573 differential results read.
- Texts the fixture headers come from: `plan/M6.md` (tasks M6-T2a unsigned,
  M6-T3a data classes, sealed classes, nullable and companion), `docs/naming.md`
  ("Calls" case 2; "Unsigned boundaries and external rows (M6)"),
  `docs/ownership.md` 6 (KD4), `docs/ir-spec.md`; PLAN.md §6.3 and §8.

Triage did not regenerate goldens in this step and changed no product code.

## Round 1 (reviewer, 2026-10-24): approved, no finding

Head `4904aee3a` (triage's line "M6-F1b · gate green on lane T; review round 1 next" committed, first line `status:
requested`). Lane S1 (cores 12-15), nothing timed, no gate. Read: this request and the text sections it names
(`docs/naming.md` "Calls" case 2, "The numbers of the temporaries", "Calls and imports", "Unsigned boundaries and external
rows (M6)"; `docs/ir-spec.md` 3.2.4, 6.1's L34 to L36 additions, L38.1/L38.2/L38.5, section 7 and 7.1; `docs/ownership.md` 3,
4, 5.0, 5.1, 8; `docs/promise/assumptions.md` 1 and 4; `docs/fixture-format.md` 4, 6.1, 6.2), the test writer's CATALOG notes
and `git diff main...M6-F1b`.

**Property.** Each of the 37 files' headers (verdict, reasons, evidence kinds) is what the texts give for its class files under
each compiler; every golden (IR, manifest, Lean) and evidence result of the 44 builds says the same; each file holds the
construct its row names; no existing golden or result moved. And F1's repair: a used narrow result of a JDK row is bound once
to a fresh `bN` (one counter per method over all its functions, skipping a variable's spelling) and then converted into its
local, `let bN ← model args; let x := Java.ofByte bN` (`ofShort`).

**Filed:** `tests/fixtures/review/M6-F1b/` (`run.sh`, README; W17 s, C28 s alone; `bash scripts/gate.sh --prove-reads
M6-F1b` passes with only what `reads` declares). All four checks pass on the branch:

1. `tools/headers1b.py`: the manifest, evidence and Lean goldens of the 44 builds against their headers by the format's own
   rules (parts and the implicit entry of section 4, selectors by `javap`, 3.2, 6.1, the promise's words, `ir_sha256`): 684
   judged methods, equal to `evidence --all`'s count; 17 plants caught.
2. `tools/scan1b.py`: 377 method records of the 21 builds of the 18 files it covers (the unsigned group but
   `KtUnsignedRangeOutside`, `KtElvis`, `KtSafeCall`, `KtDataComponents`), derived from `javap` by section 7's steps 1, 2 and
   4, 7.1's closure, 7.2's 43 rows, 3.2.4's test and L34's platform resolution, equal to the manifests' lifter reasons; 41
   plants caught.
3. `tools/assumes1b.py`: `assumes` and `hazards` of all 621 accepted entries of the 44 builds, derived from their IR goldens
   by `assumptions.md` 4 and ownership 8 (order included), equal to the manifests'; 10 plants caught.
4. `probes/Probes1b.kt` through the CLI in a scratch root: seven functions put the fresh `bN` next to a parameter or local
   spelled `b1` (`b2`), parameters `b1` and `b2` (`b3`), a document call with a `Boolean` result (one counter: `b1`, `b2`), a
   loop (`loop0` `b1`, the method `b2`), two calls in one expression and a dropped result (`let _ ←`); every line as the text
   gives it (`expected/probes1b.txt`, read line by line in the README); 2 plants caught (the pre-repair in-place form, a
   binder that takes the parameter's `b1`).

**Tried, and it held (no fixture of its own beyond the checks):**

- The six headers that the test writer changed after the first `evidence` run, each against the text: `Seg.copy$default`'s
  `AMBIGUOUS_PATH` (ownership 4 "Join"/"Uses": `Ref((P(1))) ⊔ Ref((P(0), .a))` at a call argument); the four `KtDataCopy`
  callers that pass `null` for an omitted `Pt`, `NULL_ELEMENTS` alone (5.0's argument row and 5.1 rule 1; section 8
  "Callees": a method outside S has exactly its own reasons); `loopCopy`'s `AMBIGUOUS_PATH` (parameter path and fresh root at
  the loop head). Plants 8 and 9 of check 1 are two of them.
- My first derivation spelled `KtUnsignedRangeOutside`'s `UNKNOWN_EXTERNAL` details with the instruction's owner
  (`UIntRange#getFirst-…`); the manifests name the declaring class (`UIntProgression#getFirst-…`). 7.1 makes the callee of an
  `invokevirtual` "the one method that L34 finds", resolution's `m`: the golden is right, and scan1b resolves now.
- `KtUnsignedRangeOutside`'s seven step-3 records (type rows `UNSUPPORTED_INSN:checkcast`/`aload` beside step 4's
  `UNKNOWN_EXTERNAL`, steps 1 and 2 having found nothing), by section 7's steps.
- `KtCompanion` and `KtObjectSingleton` by L38.2's last paragraph and L38.5's order (descriptor before class clauses:
  `INSTANCE` is `UNSUPPORTED_TYPE`; a constant of an `object` whose `<clinit>` is outside the grammar is
  `CLINIT_SIDE_EFFECT`); `KtDataClass`'s `Tagged#hashCode` `OBJECT_METHOD` alone and `tagHash`'s checker `UNKNOWN_EXTERNAL`
  (line, no `at`).
- `Translator.java`: only the UByte and UShort constructor rows have a narrow result (`JdkModels`), and neither writes, so the
  new early return skips no write-back or kept root of any row today.
- No golden or result moved: `git diff --name-status --diff-filter=MDR main...M6-F1b -- tests/fixtures/expected` is empty
  (360 added: 44 IR, 44 manifests, 228 Lean modules, 44 evidence results).

**Observations (no finding, no fixture; owners named):**

- O1 (architect; the test writer's item (b), confirmed): `docs/ir-spec.md` 7.3's row for a node parameter, result or field
  still says the checker's `UNSUPPORTED_TYPE`, which ownership 3.1 under promise v4 replaced; the files follow 3.1.
- O2 (architect; item (d), confirmed): `plan/coverage.toml` `[M6]` asks `rule:object-methods@reject` of javac and ECJ, and no
  Java file holds an `OBJECT_METHOD` part.
- O3 (builder-trusted, if a row is ever added): `jdkCall`'s narrow branch returns before the `writes` branch, so a future JDK
  row with a `Z`/`B`/`S`/`C` result that also writes would lose its write-back; no such row exists (case 3 would then apply).

