# M6-S2, part 2: the hand-off's evidence (architect, 2026-10-24, lane T)

Read-only collections for decision "M6-S2, the hand-off". Tree: `main` `f959d0f1e` (`Merge M6-F1b`) plus M6-S2's part 1 (`73f5e69cb`), clean. Nothing timed, no gate (the brief: part 1's gate is the branch's, the merge gate runs every step).

## 1. `plan/M6.md`, "Done when", item 2, read against M6-F1b

M6-T7's record (`docs/runs/M6.md`, "M6-T7 — the milestone's record", section 2, item 2: "Not met") lists the constructs with no source fixture under `tests/fixtures/{java,kotlin}`. M6-F1b's table ("M6-F1b — the triage step", "Constructs of plan/M6.md's tasks and the files that hold them") names 30 files for them, merged at `f959d0f1e` after its fourth gate (`be9f428ae`: `total ok`, wall 596.0 of 600, judged 1752.3 of 2400 CPU s, no step red). Each of the 30 exists as a source file and has its IR golden:

```
for f in <the 30 stems of the table>; do
  ls tests/fixtures/$f.* ; ls tests/fixtures/expected/ir/*/$f.ir.json
done        # 30 sources, 30 goldens (javac/ecj/kotlinc as each header says), none missing
```

Every stem of M6-T7's list is in the table (`KtUnsignedTypes`, `KtUnsignedAdd`, `KtUnsignedDivRem`, `KtUnsignedCompare`, `KtUnsignedConv`, `JdkUnsignedInt`, `JdkUnsignedLong`, `KtElvis`, `KtSafeCall`, `KtNullableOption`, `KtDefaultArgs`, `KtCompanion`, `KtCompanionConst`, `KtDataClass`, `KtDataCopy`, `KtDataComponents`, `KtSealedInductive`, `KtSealedWhen`, `KtSealedWhenElse`, `KtObjectSingleton`, `ObjInstanceofSealed`; group B as `ObjSealedParam`, `ObjSealedResult`, `ObjSealedField` with Kotlin twins). Catalog rows still `planned`: 4 (`TrickyMultiAssign` M1, `KtBitOps` M1, `KtIntLongConv` M1, `PitUshrByte` M3), none of M6. The `UnsignedKt` K rows now have callers in goldens: `grep -rl 'UnsignedKt' tests/fixtures/expected/ir` lists `kotlinc/kotlin/tricky/KtUnsignedConv` (`kotlin.UnsignedKt#uintToDouble(I)D`), `KtUnsignedInRange`, `KtUnsignedForRange`, `kotlin/pitfall/PitCharUnsigned`; Lean modules also for `KtUnsignedTypes` and `KtUnsignedMul`.

## 2. The coverage rule under the two tokens (the reading that stops the token)

`plan/coverage.toml`'s `[M6]` table (javac, ecj) asks `rule:object-methods@reject`; only kotlinc's `kotlin/spec/KtDataClass` carries `rule:object-methods`. Measured on this tree's `build/fixtures` (part 1's gate built it):

```
bin/achates coverage                      # token M6: exit 0
  2 requirement(s) of M6's tables still missing; listed, not failed (a milestone's own requirements, like its goldens, come while it runs):
  pending construct rule:object-methods@reject (javac)
  pending construct rule:object-methods@reject (ecj)
coverage M6: ok (2 of M6's own listed above as pending)

bin/achates coverage --milestone M7       # the token as M7: exit 1
  802 requirement(s) ..., including 138 conformance operation(s): 800 of 802 met
missing construct rule:object-methods@reject (javac)
missing construct rule:object-methods@reject (ecj)
coverage M7: 2 requirement(s) missing (the test writer's: file them under Findings, write no fixture)
```

`scripts/gate.sh` runs this step ("coverage rule (achates coverage)", a memo step beside the fixture steps) and `ops/merge` runs every step, so a `**Milestone:** M7` line makes the merge gate red until a javac/ECJ part covers it. The Java fixtures that touch `Object`'s three methods are not that part: `java/ownership/OwnRecordEquals`, `OwnRecordToString`, `OwnKtDataClassEquals` (records; `INVOKEDYNAMIC`, `rule:records`), `OwnIdentityObjectHash` (a call of `Object.hashCode`; `IDENTITY`), `OwnRecordValue` (ACCEPT). No manifest under `expected/manifest/javac` or `ecj` holds `OBJECT_METHOD`; `grep -rln 'boolean equals(Object\|int hashCode()\|String toString()' tests/fixtures/java` finds no hand-written instance override. The construct is M6-T3a's KD4 (`plan/M6-tasks.md`, "KD4"; `docs/ownership.md` 6, `object-methods`): a class's own instance `equals(Ljava/lang/Object;)Z`, `hashCode()I` or `toString()Ljava/lang/String;`, read by name, descriptor and the `static` flag.

## 3. Task 4 and M6-D1

`git log --first-parent --format='%h %s' main`: `a0cedd030 Merge M6-T4e` (the activation), `c67119fbb Merge M6-T2f`, `4c852829f Merge M6-T7`, `f959d0f1e Merge M6-F1b`. No branch or merge `M6-D1`: its condition (M6-T4c or M6-T4e still open on Day 67) did not arise.

## 4. M6-G9's condition

`frontend/own` changed in M6: `d4c290b15 Merge M6-T1b`, `325f3d9a2 Merge M6-T1e`, `2e6307c69 Merge M6-T4b` on `main`'s first-parent line. So M6-S2 places no `mutate --only` line; C2's step 2 measures the entry at deep with `own` among its targets (the table "Tasks: C1's gaps", M6-G9).

## 5. The brief's attributions, read against the files

- "(M6-T5's review, O2)": the stale `compare(II)I` cell is `docs/reviews/M6-T2f.md`, O2 (round 1, line 161: the catalog "still says 'none (task 2; not linked)'"); `docs/reviews/M6-T5.md` has no O2.
- "M6-T2f's reviewer O1 (no golden held a K caller)": that is `docs/reviews/M6-T2f.md`'s O3 (line 163, M6-T2c's O1 read for K); its O1 is `jvm-run`'s object inputs.
- "docs/ir-spec.md 7.3's node-boundary row, which M6-T4e's round 2 observed as stale": `docs/reviews/M6-T4e.md`, lines 1194 to 1195: the row "A call selecting a method declared on a node before v4" is "qualified the same way ('before v4'), or removed, with M6-T4e's text", for builder-trusted or the person.
- "docs/reviews/M6-T2d-f1.md, O7, O8, O9": O7 at line 529 (KS4's function, `LibraryExceptions.modeled` through `World.jdkClass`, asks the renderer's system loader; `--limit-modules=java.se` changes the render), O8 at line 766 (`JvmVerifier.link` decides whether its JVM stands for the pinned one by `ConstantExtraction.permitted` over the input arguments plus the verifier canaries; a main jar's `Add-Exports` manifest attribute links what a class path refuses), O9 at line 976 (the child's "pinned JVM's own java" holds by `checkedTool`'s whole-home hash, not by the version check `LinkProcess`'s javadoc names; `RendererArguments`' javadoc still says the link runs in this JVM).
