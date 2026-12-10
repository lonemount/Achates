# M6-F6b builder step (item 4): the four `lift` patches

Date: 2026-10-23. Lane L1 (cores 8,10, nproc 2). Head before the step: `f084a01f6` (the test writer's restore); the count literal is `879d7ddc4` (122). Decision "M3-mutkinds", item 5: the patches are written from the four entries' `bug` and `spec` alone; no entry was edited, no trusted source was changed (the four edits were made in scratch copies under `/tmp` and cut into patches there).

## The four patches

Each is a unified diff of one file of `frontend/lift/src/main/java/achates/lift/`, adds and removes no file, and passes `git apply --check` at the root and review/M3-T18's checks 1 to 3 (`patches.py`: entries and patches match, shape, strict apply). Check 4 (the pin) fails for these four and no other, as it must until the reviewer pins them: "no pin ... the patch has not been reviewed".

| Entry | File | The change (deleted lines are the whole of it unless said) |
|---|---|---|
| `lift-kd2-marker-ctor-body-unchecked` | `ConstantGrammar.java`, `companion` | The loop over C's two `<init>` no longer reads their code: the handler test, `Code.readInitializer`, the five-instruction test and the two `call.owner` tests go (10 lines). A constructor is told apart by its descriptor alone (`()V` once, `(Lkotlin/jvm/internal/DefaultConstructorMarker;)V` once), so C's flags, superclass, interfaces, fields, `<clinit>` and "exactly two `<init>`" are still tested, as the entry says. 2 lines added, 10 deleted. |
| `lift-kd3-marker-slot-read-allowed` | `Markers.java`, `method` | The "never loaded" clause of L40 goes: the slot's computation and the loop over the method's instructions that returns false on a `VarInsnNode` (loads and stores, with the two-slot forms at `s-1`) or an `IincInsnNode` on the marker's slot. The flags, the `$default` name or the constructor form and the type of the last parameter are still tested. 9 lines deleted. `Markers.method` is the only recogniser of a marker method (`Refusal` and `Translator` call it; `Calls`, `Lifter` and `Translator` call `Markers.target`, which calls it; `ConstantGrammar` reads only the constructor descriptor `Markers.CONSTRUCTOR`). |
| `lift-ks1-final-check-dropped` | `ClosedTrees.java`, constructor | `} else if ((cn.access & Opcodes.ACC_FINAL) == 0) closed = false;` becomes `}`: clause (d). A class named by a node's `PermittedSubclasses` that is neither final nor a candidate is a variant now. 1 line added (the brace), 1 deleted. |
| `lift-ks3-cast-without-must-analysis` | `TypeRows.java`, the `if (narrowing)` block | `found.addAll(TreeNarrowings.reasons(candidate, code, world));` is deleted. `treeNarrowing` (same tree, strictly below, accessible) still decides that a narrowing is written, and the translation that the analysis would have read is still made; only the must-analysis of KS3.3 is no longer asked. 1 line deleted. `TreeNarrowings.reasons` has no other caller. |

The hunks carry no function context (`diff -u`, not `git diff`), as `lift-const-d2-interface-holder-allowed.patch` does; the header is `diff --git`, `---`, `+++`, with no `index` line.

## The commands (all foreground, exit codes read)

1. `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0, 3 m 57 s (the count literal 122 holds: `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` passes). No M6-flake3 stop.
2. **R6** `bin/achates mutate --check-planting --one-per-path --tier quick`: exit 0, 3 m 46 s, nine paths, all `ok`. R6 takes the first entry of each `(kind, component)`, so it does not reach the four new ids (`lift-drop-check-index` is the `lift` path); the planting of the four is the next line.
3. `bin/achates mutate --check-planting --tier quick --only <the four ids>`: exit 0, 1 m 43 s.
   - `lift-ks3-cast-without-must-analysis`: `ok`, applies, compiles, **changed 3**.
   - `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed`, `lift-ks1-final-check-dropped`: **`not applicable`**, applies, compiles, **changed 0**. Not a failure (decision "M3-mutkinds", item 4).
4. `bin/achates mutate --check-patches --with-waiting --only <the four ids>` (the fixtures that wait counted too): the same, 0, 0, 0 and 3. So no fixture of this tree, waiting or active, reaches KD2, KD3 or KS1. There is none because the near-misses that the entries' `caught_by` name are "planned" (M6-F4's part 2: a companion with each of KD2's conditions broken, a `$default` that reads its marker, a hierarchy with an open listed class), and the `KtSealed*`, `KtCompanion*` and `KtDefaultArgs` fixtures are not on the tree (`find tests/fixtures -iname '*sealed*'` gives none). That is the test writer's gap, planned, and not a defect of a patch.
5. `bin/achates mutate --self-test`: exit 0, 24 s, `RunCatalog self-test: all checks pass`. (`--self-test --list-commands`, which prints `mutation-control-lines`, is the Gradle test's form; it passes in command 1 and asserts `dump` 122 at quick and at deep.)

The logs are `docs/runs/M6-F6b-planting.log`.

## Does each patch plant its bug? Probes outside the repository

The harness keeps no mutant CLI after `--check-planting`; `--check-patches --keep --scratch /tmp/f6b/scratch` does (`m/<id>/install/bin/achates`). With those four mutant installs and the control (`frontend/cli/build/install/achates/bin/achates`), two probe families were run through `extract --closure` and `check` and the manifests compared. Nothing of this is committed except this note; the reviewer's set (item 5) reads each patch against its entry and pins it.

- **KD2 and KD3: the classes of `tests/fixtures/review/M6-T3b/tools/Gen3b.java`** (compiled and run with the install's ASM, unchanged; the entries of `tests/fixtures/review/M6-T3b/entries.txt`).
  - *KD2.* Of the 20 companion variants `r3b.G1`..`G20`, exactly two change, both from `REJECTED CLINIT_SIDE_EFFECT` to `ACCEPTED`: `G7` (a `nop` in C's `()V`) and `G8` (C's marker constructor calls `Object`'s instead of its own `()V`). Every other variant (the ones that break a condition the patch keeps: not final, a field, a `<clinit>`, a third constructor, a superinterface, major 50, a private constructor, the five instructions of D's side) reads as the control. The two are the entry's "a longer or different body is run by extraction".
  - *KD3.* The marker methods that read the marker's slot become marker methods: `M#callLs`, `M#callLw` and `M#callSt` (callers of `ls$default`, `lw$default`, `st$default`, which read or store at `s` or `s-1`) go from `REJECTED UNKNOWN_EXTERNAL` to `ACCEPTED`; `M#rd$default(IILjava/lang/Object;)I` goes from `REJECTED UNSUPPORTED_TYPE:Ljava/lang/Object;` to `REJECTED UNSUPPORTED_INSN:aload` (it is lifted as a marker method with no local, and the `aload` of its marker has nothing to read), and so does `Box#<init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V`. That is the entry's "its parameter has `kind: marker` and no local, and the instruction that reads it has nothing to read".
- **KS1 and KS3: a 12-line program** (javac, default package): `sealed abstract class S permits A, B` with `final A`, `final B`; `sealed abstract class T permits TA, TB` with `final TA` and `non-sealed class TB`; `Probe.ks1(T)` is `t instanceof TA`, `ks3Bare(S)` is `(A) s`, `ks3Tested(S)` is `if (s instanceof A) return (A) s;`, `ks3OneRoute` casts after a test that holds on one route.
  - *Control:* `ks1` is `REJECTED UNSUPPORTED_INSN:instanceof` (T is open), `ks3Bare` and `ks3OneRoute` are `REJECTED UNSUPPORTED_INSN:checkcast`, `ks3Tested` is `REJECTED UNSUPPORTED_TYPE:LS;` (no `checkcast` reason: the test dominates the cast; the plant's `extract` stops before any manifest, so the probe does not show this method under the plant).
  - *`lift-ks1-final-check-dropped`:* `extract` exits 2, "the lifted document is invalid (a bug of the lifter): V-SEAL-4 ... the listed record is marked or final": T is closed and marked, and its listed `TB` is neither `final` nor a candidate. That is the validator catching the plant, as the entry's `caught_by` says.
  - *`lift-ks3-cast-without-must-analysis`:* `extract` exits 2 with V-NARROW-1 "the must-analysis does not prove A for p0" on `ks3Bare`: the narrowing is written without being proved, and the validator (10f) refuses it.

So each patch has its stated effect on an input that reaches it. For KD2, KD3 and KS1 that input is not a fixture yet.

## What this leaves

- **The test writer (a gap, already planned):** `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed` and `lift-ks1-final-check-dropped` are `not applicable` at quick, with waiting fixtures counted: no fixture of the tree changes the dump. `STATUS.md`, "Failures under triage". No entry was edited. review/M3-T18's `--deep` step takes `java-patch` entries absent from `expected/check-patches.tsv` to print `changed > 0`, so by that reading these three fail it until M6-F4's part 2 lands or the reviewer pins them as `not applicable`; I did not run `--deep`.
- **The reviewer (item 5):** each patch against its entry; the pins (`expected/changed-lines.sha256` and `expected/patches.tsv`, in a set of the reviewer's, with `PIN_SETS` in `patches.py` extended). The counts for the pins, from `patches.py`: KD2 2 added, 10 deleted; KD3 0 and 9; KS1 1 and 1; KS3 0 and 1.
- **Item 6 (builder, lane T):** `main` merged if it moved, R6 again if it did, one gate, the Done line.
