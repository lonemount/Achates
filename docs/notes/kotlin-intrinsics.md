# Kotlin JVM Intrinsics catalog — M6-T5

Evidence gathered on 2026-10-13 at `80ba0287` (claim only; fixture and trusted trees of `9ad4c4a1`), on lane S, cpuset 16–19, quota four cores. Authority: `plan/M6-tasks.md`, KI1–KI3; PLAN §3, §6, §7 and §8; `docs/ir-spec.md` L29 and 7.1; `docs/ownership.md` sections 4–6; `docs/promise/assumptions.md` sections 2–3. This catalog records the current rules. Any additional admission belongs to the nullable design text and its review.

## 1. Scope and reproducible census

The pinned `kotlin-stdlib-2.4.20.jar` contains **46 methods** in `kotlin/jvm/internal/Intrinsics.class`: the private constructor, public methods, private helpers and the package-private helper, with every overload separate. No method is inferred from a name or from API documentation. The nested `Intrinsics$Kotlin` class and inherited `Object` methods are outside this one class's method table.

- Jar SHA256: `2226de463d309d4a5500a481320b3dea515a6981dcae1def531fbc158884e25f`.
- Class SHA256: `e058fcae003bbd8cccf1bdd0c23c7ec7a2a28d4574792416b410257bcd823488`.
- [Census.java](kotlin-intrinsics/Census.java) reads the jar entry directly, then visits all built fixture classes with the pinned ASM 9.10.1. It retains code and line numbers and skips frames only. It counts invocation instructions, including those in constructors, generated methods, unselected methods and refused fixtures. These are bytecode sites, not executed calls or an acceptance census.
- [methods.tsv](kotlin-intrinsics/methods.tsv) contains every declared method, its access, its actual visible/invisible `SinceKotlin` annotation (or `none`) and per-compiler site counts. [sites.tsv](kotlin-intrinsics/sites.tsv) retains every site, caller, class file, source line when present, opcode and opcode index (zero-based among real instructions). [fixture-inventory.tsv](kotlin-intrinsics/fixture-inventory.tsv) identifies every scanned file by relative path and SHA256.
- [census.txt](kotlin-intrinsics/census.txt) is the command's complete summary. [Intrinsics.javap.txt](kotlin-intrinsics/Intrinsics.javap.txt) keeps the independent disassembly of the pinned class, including access and annotations.

Run from this worktree's root. Historical downloads go into `build/`; the fixture command explicitly disables memo reads and writes. Do not use a cached fixture build for this census.

```sh
mkdir -p build/m6-t5
TIMEFORMAT='wall %R s; user %U s; system %S s'
{ time bin/achates fixtures build --no-cache --out build/fixtures > build/m6-t5/fixture-build.txt 2>&1; } 2> build/m6-t5/fixture-build.time
python3 docs/notes/kotlin-intrinsics/fetch-history.py > build/m6-t5/history-sources.tsv
java -cp frontend/cli/build/install/achates/lib/asm-9.10.1.jar:frontend/cli/build/install/achates/lib/asm-tree-9.10.1.jar \
  docs/notes/kotlin-intrinsics/Census.java \
  frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar \
  build/fixtures build/m6-t5/census \
  build/m6-t5/history/kotlin-runtime-1.0.0.jar \
  build/m6-t5/history/kotlin-runtime-1.0.7.jar \
  build/m6-t5/history/kotlin-stdlib-1.1.0.jar \
  build/m6-t5/history/kotlin-stdlib-1.3.50.jar \
  build/m6-t5/history/kotlin-stdlib-1.3.60.jar \
  build/m6-t5/history/kotlin-stdlib-1.3.61.jar \
  build/m6-t5/history/kotlin-stdlib-1.3.70.jar \
  build/m6-t5/history/kotlin-stdlib-1.3.72.jar \
  build/m6-t5/history/kotlin-stdlib-1.4.0.jar > build/m6-t5/census.txt
javap -classpath frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar -c -p -v \
  kotlin.jvm.internal.Intrinsics > build/m6-t5/Intrinsics.javap.txt
python3 docs/notes/kotlin-intrinsics/check.py frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
```

The captured census used `docs/notes/kotlin-intrinsics` as its output directory; the reproduction above writes scratch output under `build/`. Compare the resulting TSVs and summary with the retained evidence. [fixture-build.txt](kotlin-intrinsics/fixture-build.txt) and [fixture-build.time](kotlin-intrinsics/fixture-build.time) retain the uncached build's full output and timing: **1,884 built, zero deferred/waiting/skipped/errors, token M5**, wall 69.897 s, user 224.781 s, system 5.580 s. The catalog does not activate M6 fixtures or judge a tier on the slow lane.

There are **3,138 class files**: 733 kotlinc, 1,134 javac, 1,072 ECJ, 199 assembler. They contain **1,305 direct invocation sites** whose symbolic owner is `Intrinsics`: 1,297 kotlinc, eight assembler, none javac or ECJ. Five descriptors occur in kotlinc output; the assembler adds the two-argument `checkNotNull` and one nonexistent descriptor. Counts identify the symbolic owner; they do not establish the platform origin or link of an invocation. L29 still checks origin and the exact descriptor.

## 2. Classification and standing conditions

**Modeled** means L29's exact three `invokestatic` signatures in the pinned platform class translate to `check.nonnull`. The IR and emitted model keep the NPE check. The ownership checker treats a check of an established non-null `Ref` as a no-op under `nonnull(p)` or its field proof; that is a property of the value at the check. Metadata alone does not justify dropping a check. No row is an additional **no-op under assumptions** admission: the counts are three modeled, zero additional no-ops, 41 rejected and one owned by task 2, plus one row adopted by M6-T1a's text (next paragraph).

**Adopted by M6-T1a's text** (KI3: a row that should become a no-op is a proposal for that text, which decides, and the catalog records the text's outcome) is the one row `checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V`. `docs/ir-spec.md` L29 on branch `M6-T1a` (approved at its text round, `docs/reviews/M6-T1a.md`) says: "M6 adds one exact row: `kotlin/jvm/internal/Intrinsics.checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V`, whose pinned bytecode has the same null/NPE and non-null/no-effect behaviour (the catalog on branch `M6-T5`). It is `check.nonnull` of the first argument; its message is popped as the text entry below. No other catalog proposal is adopted." The pinned bytecode is `aload_0; ifnonnull; aload_1; invokestatic throwJavaNpe(String)V; return`, and `throwJavaNpe(String)` allocates `java.lang.NullPointerException` ([Intrinsics.javap.txt](kotlin-intrinsics/Intrinsics.javap.txt)). M6-T1c lifts it; on `main` until then a call of it is an ordinary call, `UNKNOWN_EXTERNAL`. As a `check.nonnull` row it relies on standing conditions 1 and 2 like the three modeled rows. The catalog itself changes no rule.

KI1, as amended by decision "M6-T2a-r1", assigns `compare(II)I` to **KU1's K row (task 2)**. This catalog retains its descriptor, census and historical evidence but classifies nothing of it. Until that task's activation links it, its ordinary-call refusal is `UNKNOWN_EXTERNAL`. `compare(JJ)I` remains this catalog's rejected row: being an edge of `UnsignedKt.ulongCompare`'s closure grants it no model. Every `UnsignedKt` method belongs to task 2 and is outside this class's method table.

**R** in the table means an ordinary platform call without a model, `UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#<name><descriptor>` (L29, L19 and 7.1). It records the missing-model rule, not a claim that this is the caller's only or first refusal: string operands outside L29, unsupported parameter/result types, inaccessible members, float instructions or other constructs can independently refuse a caller. A private helper and the private constructor are listed for completeness; their presence grants no access or model. An analysed user class with this owner name is an ordinary analysed class, never this intrinsic admission.

For the three modeled calls and the adopted row, **standing condition 1** ensures the named class resolves, and **standing condition 2** ensures member resolution and pinned behaviour. Availability of a method in an old jar satisfies neither condition by itself. `nonnull(p)` is a separate manifest assumption, not standing condition 1 or 2. A rejected row has **none (rejected)**: no accepted-call interpretation relies on its library behaviour. Were that call admitted, the class and member conditions would need to be considered. Nothing in this note changes the promise's vocabulary or meaning.

`K`, `J`, `E`, `A` below are kotlinc, javac, ECJ and assembler. The M7 column counts direct bytecode call sites in the seven pinned libraries (M7-T8, 2026-10-24). `C` is lets-plot-commons 4.11.0, `D` is lets-plot-datamodel 4.11.0; `J5=0` means zero in each of commons-codec 1.23.0, commons-lang3 3.21.0, joda-time 2.15.0, commons-numbers-core 1.3 and commons-numbers-fraction 1.3. `0 (all seven)` is an observed zero in every library. The effect column is read from the pinned disassembly; it explains why a name does not imply a no-op. The oldest-release source labels are defined in section 4.

## 3. Every declared method

| Method and JVM descriptor | Access | Seen in built fixtures | Seen in M7 libraries | Class | Standing condition relied on | Oldest stable stdlib distribution (source) | Pinned effect |
|---|---|---|---|---|---|---|---|
| `<init>()V` | private instance | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Private constructor; calls `Object.<init>`. |
| `stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Builds text; appends the object through `StringBuilder`. |
| `checkNotNull(Ljava/lang/Object;)V` | public static | K=43, A=2 | C=87, D=102; J5=0 | modeled (`check.nonnull`, L29) | 1 (class); 2 (resolution, behaviour) | 1.0.0 (H0; runtime jar) | Returns for non-null; otherwise throws Java NPE. |
| `checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V` | public static | A=1 | C=29, D=9; J5=0 | adopted by M6-T1a's text (`check.nonnull`, L29's M6 row; M6-T1c lifts it; `UNKNOWN_EXTERNAL` on `main` until then) | 1 (class); 2 (resolution, behaviour) | 1.0.0 (H0; runtime jar) | Returns for non-null; otherwise throws Java NPE. |
| `throwNpe()V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `kotlin.KotlinNullPointerException`. |
| `throwNpe(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `kotlin.KotlinNullPointerException`. |
| `throwJavaNpe()V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.3.60 (H36; annotated "1.4") | Always throws `java.lang.NullPointerException`. |
| `throwJavaNpe(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.3.60 (H36; annotated "1.4") | Always throws `java.lang.NullPointerException`. |
| `throwUninitializedProperty(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `kotlin.UninitializedPropertyAccessException`. |
| `throwUninitializedPropertyAccessException(Ljava/lang/String;)V` | public static | K=2 | C=1, D=0; J5=0 | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `kotlin.UninitializedPropertyAccessException`. |
| `throwAssert()V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.AssertionError`. |
| `throwAssert(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.AssertionError`. |
| `throwIllegalArgument()V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.IllegalArgumentException`. |
| `throwIllegalArgument(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.IllegalArgumentException`. |
| `throwIllegalState()V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.IllegalStateException`. |
| `throwIllegalState(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.IllegalStateException`. |
| `checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Null throws `IllegalStateException`. |
| `checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V` | public static | K=17, A=1 | C=52, D=17; J5=0 | modeled (`check.nonnull`, L29) | 1 (class); 2 (resolution, behaviour) | 1.0.0 (H0; runtime jar) | Returns for non-null; otherwise throws Java NPE. |
| `checkReturnedValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Null throws `IllegalStateException`. |
| `checkReturnedValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Null throws `IllegalStateException`. |
| `checkFieldIsNotNull(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Null throws `IllegalStateException`. |
| `checkFieldIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Null throws `IllegalStateException`. |
| `checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Null throws `IllegalArgumentException`. |
| `checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V` | public static | K=1233, A=3 | C=1150, D=472; J5=0 | modeled (`check.nonnull`, L29) | 1 (class); 2 (resolution, behaviour) | 1.0.0 (H0; runtime jar) | Returns for non-null; otherwise throws Java NPE with caller text. |
| `throwParameterIsNullIAE(Ljava/lang/String;)V` | private static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.4.0 (H4; private helper) | Always throws `java.lang.IllegalArgumentException`. |
| `throwParameterIsNullNPE(Ljava/lang/String;)V` | private static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.4.0 (H4; private helper) | Always throws `java.lang.NullPointerException`. |
| `createParameterIsNullExceptionMessage(Ljava/lang/String;)Ljava/lang/String;` | private static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.4.0 (H4; private helper) | Reads the current thread stack and builds caller text. |
| `compare(JJ)I` | public static | none on record | C=1, D=0; J5=0 | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Signed comparison returning -1, 0, or 1. |
| `compare(II)I` | public static | none on record | C=3, D=0; J5=0 | KU1's K row (task 2) | 1 (class); 2 (resolution, behaviour); linked by M6-T2f (`c67119fbb`) | 1.0.0 (H0; runtime jar) | Signed comparison returning -1, 0, or 1. |
| `areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z` | public static | K=2 | C=96, D=16; J5=0 | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Null-aware equality; the Object overload can dispatch `equals`. |
| `areEqual(Ljava/lang/Double;Ljava/lang/Double;)Z` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.1.0 (H1; `@SinceKotlin("1.1")`) | Null-aware primitive floating equality; unboxes wrappers. |
| `areEqual(Ljava/lang/Double;D)Z` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.1.0 (H1; `@SinceKotlin("1.1")`) | Null-aware primitive floating equality; unboxes wrappers. |
| `areEqual(DLjava/lang/Double;)Z` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.1.0 (H1; `@SinceKotlin("1.1")`) | Null-aware primitive floating equality; unboxes wrappers. |
| `areEqual(Ljava/lang/Float;Ljava/lang/Float;)Z` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.1.0 (H1; `@SinceKotlin("1.1")`) | Null-aware primitive floating equality; unboxes wrappers. |
| `areEqual(Ljava/lang/Float;F)Z` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.1.0 (H1; `@SinceKotlin("1.1")`) | Null-aware primitive floating equality; unboxes wrappers. |
| `areEqual(FLjava/lang/Float;)Z` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.1.0 (H1; `@SinceKotlin("1.1")`) | Null-aware primitive floating equality; unboxes wrappers. |
| `throwUndefinedForReified()V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.UnsupportedOperationException`. |
| `throwUndefinedForReified(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Always throws `java.lang.UnsupportedOperationException`. |
| `reifiedOperationMarker(ILjava/lang/String;)V` | public static | none on record | C=2, D=0; J5=0 | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Calls the throwing reification helper; never a no-op. |
| `reifiedOperationMarker(ILjava/lang/String;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Calls the throwing reification helper; never a no-op. |
| `needClassReification()V` | public static | none on record | C=2, D=0; J5=0 | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Calls the throwing reification helper; never a no-op. |
| `needClassReification(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Calls the throwing reification helper; never a no-op. |
| `checkHasClass(Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Loads a named class with `Class.forName`; may throw `ClassNotFoundException`. |
| `checkHasClass(Ljava/lang/String;Ljava/lang/String;)V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Loads a named class with `Class.forName`; may throw `ClassNotFoundException`. |
| `sanitizeStackTrace(Ljava/lang/Throwable;)Ljava/lang/Throwable;` | private static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Reads and replaces the throwable stack trace. |
| `sanitizeStackTrace(Ljava/lang/Throwable;Ljava/lang/String;)Ljava/lang/Throwable;` | package static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) | 1.0.0 (H0; runtime jar) | Reads and replaces the throwable stack trace. |

The five kotlinc descriptors are the three modeled checks, `areEqual(Object,Object)Z` in `kotlin/spec/UnsupStringSwitch` (two sites), and `throwUninitializedPropertyAccessException(String)V` in `kotlin/ownership/OwnKtLateinit` and `review/M4/KRejects` (one site each). The assembler-only two-argument `checkNotNull` site is `review/M3-T1c/Refusals`, method `checkNotNullTwoArgs`. These examples can be located without truncation in `sites.tsv`.

One assembler site in `review/M3-T1c/Refusals`, `ldcOtherDescriptor`, names **`checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)Z`**, absent from the pinned method table. It is counted in the total of 1,305 and kept in `sites.tsv`, but it is not a fictitious 47th declared-method row. Under L29 it is an ordinary call, not `check.nonnull`; it has no platform model (`UNKNOWN_EXTERNAL`), and its adjacent String can also fail L29's text-entry rule. The six valid descriptors' table counts sum to **1,304**.

## 4. Historical availability and its sources

Here “oldest” means the oldest stable Kotlin release's **JVM stdlib distribution** containing this exact declaration, starting at 1.0.0; pre-1.0 experimental runtimes are not surveyed. Before 1.1, these runtime declarations reside in the separate `kotlin-runtime` artifact, which accompanies `kotlin-stdlib`. The 1.0.0 `kotlin-stdlib` jar alone has no `Intrinsics.class`; its runtime jar supplies it. From 1.1.0 the class is in `kotlin-stdlib`. The table does not promise compatibility with any historical runtime.

[history.tsv](kotlin-intrinsics/history.tsv) retains the declared methods, annotations, access and jar/class SHA256 for each inspected release. [history-sources.tsv](kotlin-intrinsics/history-sources.tsv) lists the actual Maven Central URLs and SHA256 of every downloaded jar and source jar. [fetch-history.py](kotlin-intrinsics/fetch-history.py) reproduces those downloads into `build/m6-t5/history`; no downloaded jar is checked into this branch. Sources are JetBrains' published artifacts, not a third-party API summary:

- **H0:** [kotlin-runtime 1.0.0](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-runtime/1.0.0/kotlin-runtime-1.0.0.jar) and its [source jar](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-runtime/1.0.0/kotlin-runtime-1.0.0-sources.jar), entry `kotlin/jvm/internal/Intrinsics.java`: 36 methods, including 35 declarations retained by the pin and the subsequently replaced `throwParameterIsNullException(String)V`. Presence in this first stable runtime establishes the table's baseline; a missing `SinceKotlin` annotation alone does not.
- **H1:** [kotlin-stdlib 1.1.0](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/1.1.0/kotlin-stdlib-1.1.0.jar) and its [source jar](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/1.1.0/kotlin-stdlib-1.1.0-sources.jar): 42 methods. All six boxed/primitive floating `areEqual` overloads bear `@SinceKotlin("1.1")` in both the historical and pinned class, and are absent from H0 and the last 1.0 runtime, [1.0.7](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-runtime/1.0.7/kotlin-runtime-1.0.7.jar) (36 methods, retained in `history.tsv`).
- **H36:** [kotlin-stdlib 1.3.60](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/1.3.60/kotlin-stdlib-1.3.60.jar) and its [source jar](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/1.3.60/kotlin-stdlib-1.3.60-sources.jar): 44 methods. Both `throwJavaNpe` overloads are physically present here and absent in 1.3.50, despite carrying `@SinceKotlin("1.4")`. Annotation version and physical availability differ. The release list places 1.3.60 immediately after stable 1.3.50; 1.3.61, 1.3.70 and 1.3.72 also retain them.
- **H4:** [kotlin-stdlib 1.4.0](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/1.4.0/kotlin-stdlib-1.4.0.jar) and its [source jar](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/1.4.0/kotlin-stdlib-1.4.0-sources.jar): 46 methods. The three private helpers `throwParameterIsNullIAE`, `throwParameterIsNullNPE` and `createParameterIsNullExceptionMessage` appear here, replacing `throwParameterIsNullException`; they are absent in the inspected 1.3 releases through 1.3.72. The [1.4 release notes](https://kotlinlang.org/docs/whatsnew14.html#unified-exception-type-for-null-checks) describe the compiler's switch to Java NPE for runtime checks. That language/compiler change does not date every runtime declaration.

The introducing source changes were also inspected: [a7c8fdcbe2e2](https://github.com/JetBrains/kotlin/commit/a7c8fdcbe2e260e5265aaf5121c5987206a676c9) (2019-07-26) adds the two `throwJavaNpe` declarations and their "1.4" annotations; [2baddb029c48](https://github.com/JetBrains/kotlin/commit/2baddb029c48bd0cb6d7af024162a488de185d34) (2019-08-06) changes the already-existing `checkNotNullParameter` null branch from IAE to NPE; [3ca0f8a56985](https://github.com/JetBrains/kotlin/commit/3ca0f8a56985571b1d3ad29d5f2e8b128e68a51e) (2020-01-20) introduces H4's three private helper names. Those patches independently distinguish adding a declaration from changing its behaviour. They are published source history, not additional fixture runs.

### A factual correction for the architect

`docs/promise/assumptions.md` section 3, standing condition 2's resolution example, and `plan/M6.md`'s “Carried from M3-T9d” say a stdlib older than 1.4 lacks `checkNotNullParameter`. **That absence claim is false for the inspected releases**: H0 and H1 already declare the exact `(Object,String)V` method. This does not make an old runtime conform to the pinned behaviour condition. H0's `checkNotNull` throws `kotlin.KotlinNullPointerException` on null, its `checkNotNullExpressionValue` throws `IllegalStateException`, and its `checkNotNullParameter` throws `IllegalArgumentException`; the pin throws `java.lang.NullPointerException` for all three. From 1.3.60 on (1.3.60, 1.3.61, 1.3.70 and 1.3.72 share one `Intrinsics.class`, SHA256 `3695bb5b…`), all three pinned-name checks throw `java.lang.NullPointerException`: `checkNotNull(Object)` through `throwJavaNpe()`, and `checkNotNullExpressionValue` and `checkNotNullParameter` each with `new java/lang/NullPointerException` (1.3.60's source: `throw sanitizeStackTrace(new NullPointerException(paramName))`). What keeps the older classes in those releases are the legacy names, `checkExpressionValueIsNotNull` (`IllegalStateException`) and `checkParameterIsNotNull` (`IllegalArgumentException`, through `throwParameterIsNullException`), which no pinned kotlinc writes. So the three pinned-name declarations throw the pinned class (message aside) two releases before the compiler switch the 1.4 notes describe; 1.3.50 and earlier throw the older classes from them, as H0 does. The exact method signatures and historical bodies, not an assumed version cutoff, decide resolution and behaviour separately.

The finding is recorded under “Needs a human” in `STATUS.md`. The promise package and lock are untouched. Correcting that example is the architect's/human's work; cataloging the bytes is complete independently of it.

## 5. What this inspection learned, and proposals

The [ASM ClassReader reference](https://asm.ow2.io/javadoc/org/objectweb/asm/ClassReader.html) describes a visitor over each declared method and instruction; the pinned 9.10.1 source was also inspected for `accept` and `SKIP_FRAMES`. Skipping frames preserves `Code` and line-number visits. The catalog therefore includes non-public declarations and dead or unselected call sites. The independent acceptance reader follows [JVMS §4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1), §4.4–§4.6: `methods_count` counts the actual class-file method table, with `method_info` supplying name and descriptor. It reads that table directly rather than recounting generated Markdown or trusting an ASM count alone.

The overload `checkNotNull(Object,String)V` was this catalog's one **text proposal**: the pinned bytecode tests null and throws Java NPE, whose message is outside the comparison, much like the admitted one-argument overload. M6-T1a's text decided it (KI3): L29's M6 row adopts the exact descriptor as `check.nonnull` of the first argument, with its `ldc` message popped as a text entry the way `checkNotNullParameter`'s is, and recognition of owner, name, descriptor and class-file origin as for the other three; M6-T1c lifts it. The table records that outcome (section 2). No other row was proposed and the text adopts no other. Legacy null checks keep their distinct exception classes and stay rejected; matching a name prefix is unsound.

`reifiedOperationMarker` and `needClassReification` call `throwUndefinedForReified` unconditionally; they are not empty markers. `areEqual(Object,Object)` can call user `equals`; it is not an identity or primitive-equality model. `throwAssert` throws an `Error`, excluded from modeled exceptions. Neither `lateinit` nor an unreachable-looking helper acquires a no-op admission from this catalog. The ordinary-call refusals remain as the current texts specify.

## 6. Lane-S acceptance and hand-off (completed)

[check.py](kotlin-intrinsics/check.py) compares the note with the live jar's raw method table and the saved census: all exact descriptors once, eight filled columns, access, per-compiler counts, M7 library counts, L29 classifications, standing-condition cells and oldest inspected stable release. It also checks the pinned class SHA256. The original checkpoint's output is kept in [acceptance.txt](kotlin-intrinsics/acceptance.txt).

The accepted count is **46 class-file methods = 46 catalog rows**, with all columns filled. No gate ran on lane S. That step ended under “Tasks in progress” as **M6-T5 · ready for its gate on lane T**; the completed lane-T step is recorded below. The catalog is read with the nullable design text's review; no trusted source, fixture, golden, promise or store result is changed by this catalog.

The documented census command was reproduced into `build/m6-t5/census`: all four TSVs (`methods`, `sites`, `fixture-inventory`, `history`) and the full summary are byte identical to the retained evidence. The fixture build was not repeated. `make t0` passed before the claim and catalog commits, and the normal hook enforces it again on the lane-S hand-off commit.

## 7. Lane-T acceptance and gate (2026-10-13)

On catalog head `7132b752`, the documented `check.py` command passed again: **46 declared methods = 46 complete rows**, three modeled, zero additional no-ops, 43 rejected. One foreground `make gate` on cpuset **0,2,4,6**, quota four cores, 7 GiB, in the operator-confirmed gap between runs: **PASS, exit 0**, wall **114.1/1800 s**, raw and judged CPU **324.6/2400.0 s**, factor **1.00**, Q **4/1**. All **109 check rows / 86 review sets** ok (50 nonmemoized, 59 memoized); no cap failure, cancellation or wall-limit end. The gate was not repeated.

The [gate record](m6-t5-gate.md) retains the complete table and probe readings and links the full output; its companion patch supplies the run record for triage's `docs/runs/M6.md`. At that checkpoint the task was Done on this branch, with [review requested](../reviews/M6-T5.md) on `main...M6-T5`; the merge then waited for C1's close (phase C). The historical availability correction remains with the architect/person under “Needs a human”.

## 8. After the merge of main (2026-10-18)

`main` at `01e9ae53` (the M6 switch) is merged in `58a96a73`. C1 has closed and the milestone token is M6. The amended KI1 gives the exact `compare(II)I` row to task 2; the row and acceptance check now enforce that ownership while keeping `compare(JJ)I` rejected. No admission changes. The retained fixture census remains the dated, uncached 2026-10-13 record above; it is not a census of M6's later fixtures.

Post-merge checks and the completed lane-T gate on `9a9a4078` are recorded in [m6-t5-continuation.md](m6-t5-continuation.md): acceptance 46/46 complete rows; one foreground `make gate` PASS, exit 0, W160.0 s, C/f382.0 of 2,400 CPU s, all 113 check rows ok. The earlier gate's 43 rejected rows describe its original checkpoint; the current table has 41 rejected rows, one adopted by M6-T1a's text and one assigned to task 2.

## 9. Review round 1 (2026-10-18): the two findings repaired

`docs/reviews/M6-T5.md`, round 1, rejected on `9c05b4df`. **F1:** the row `checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V` recorded "rejected" and section 5 called it a proposal that "stays rejected here", while M6-T1a's approved text had adopted that exact row into L29 citing this catalog; by KI3 the catalog records the text's outcome. The row, sections 2, 5 and 8 and the counts now do (3 modeled, 1 adopted by the text, 1 task 2's, 41 rejected); [check.py](kotlin-intrinsics/check.py) expects the adopted row's cells and prints `text-adopted=1`. **F2:** section 4 said that in 1.3.60/1.3.72 the expression and parameter checks still used the older exception classes. Read again on the 1.3.60 and 1.3.72 class files (`javap -c -p` on the jars `history-sources.tsv` names): `checkNotNullParameter` and `checkNotNullExpressionValue` each allocate `java/lang/NullPointerException` there, `checkNotNull(Object)` calls `throwJavaNpe()`, and only `checkExpressionValueIsNotNull` and `checkParameterIsNotNull` keep `IllegalStateException` and `IllegalArgumentException`. Section 4 now says so. No admission, trusted source, fixture, golden or promise file changed.

## 10. M7 library census and KU1 activation (M7-T8, 2026-10-24)

The seven [retained census files](kotlin-intrinsics/m7/) come from M7-T2's merged `achates eval-corpus` (`ecf3ace93`, Merge M7-T2). Its first-run note explicitly left `docs/runs/M7-scan/` uncommitted for M7-T3, so M7-T8 regenerated the census using that command and the seven hash-checked jars of `realworld/libs.toml`:

```sh
scripts/fetch-corpus-jars.sh
bin/achates eval-corpus --libs realworld/libs.toml --profile quick --no-diff \
  --scan-dir build/m7-t8-scan --report build/m7-t8-census.md
# Retained byte for byte: build/m7-t8-scan/intrinsics-*.txt
python3 docs/notes/kotlin-intrinsics/check.py \
  frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
python3 docs/notes/m7-t8-census-javap.py
```

The files name the jar and SHA-256, all 46 exact descriptors (zeros included), the number of class files, the counting rule and the total. Dependencies are on the scan's class path but their sites are counted only in their own library. The scope is the invocation instructions whose symbolic owner is `kotlin/jvm/internal/Intrinsics`, in all own class files outside `META-INF/`, including constructors, generated methods, refused methods and dead code; these are bytecode sites, not executed calls or admitted calls. Section 1's disassembly and method-table census define the descriptors; M7-T2's ASM visitor counts sites.

[m7-t8-census-javap.py](m7-t8-census-javap.py) independently disassembles every own class with the pinned `javap -c -p`, counts each invocation with that symbolic owner, and compares every descriptor and each class count with the retained ASM census. All seven libraries match (6.053 s wall); the raw disassemblies remain under `build/m7-t8-javap/`.

There are **2,039 sites**: **1,423** in lets-plot-commons and **616** in lets-plot-datamodel; each of the five Java libraries has zero. Ten descriptors occur. The three originally modeled checks account for 1,880 sites (92.2%); including the two-argument `checkNotNull` adopted by M6-T1a gives 1,918 (94.1%). The remaining 121 sites include 112 Object `areEqual`, 3 `compare(II)I`, 1 `compare(JJ)I`, 1 uninitialized-property throw and 4 reification helpers. Classification and acceptance still follow the exact platform row; a count alone supplies neither.

The `compare(II)I` standing-condition cell now records KU1's activation by `Merge M6-T2f` (`c67119fbb`): conditions 1 (class) and 2 (resolution and behaviour), as for its linked K row in `docs/naming.md`. `compare(JJ)I` remains rejected. The historical fixture census and the dated checkpoints above remain as recorded.
