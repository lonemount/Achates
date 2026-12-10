# M5-T2-f1, the bound on the analyses' work: the evidence

Architect, 2026-10-10, branch `M5-T1-f1` at `7064ae7d` (the lifter is `main`'s, `12848534`; the branch changes no code). The evidence for decision "M5-T2-f1, the bound (J7)" and for J7 in `plan/M5-tasks.md`, "M5-T2-f1", after round 1 of its step 0 found F1 (`docs/reviews/M5-T1-f1.md`, "Step 0, M5-T2-f1"). Every number here is from the runs below.

## 1. The program

`m5-t2-f1-bound/Work2f1.java` is a measurement, not a check, and not the lifter.
- `--corpus <name> <jar|dir|jrt>...` reads every class file (one index, the first class of a name; `jrt` is the running JDK's image) with `EXPAND_FRAMES`, as the lifter reads. For every method with code it gives:
  - **N**, the nodes of the instruction list (instructions, labels, line numbers, frames);
  - **L** = max_locals + max_stack;
  - **V** = (N + 1)(L + 1);
  - and a model's meter. **A** counts the values that ASM's `Analyzer` touches: a frame made, copied or merged counts its size, and an instruction executed counts 1. A `Frame` subclass and `Analyzer.newFrame` count them, under an interpreter with the lifter's merge rule (`TypeAnalysis.mergeTypes`, `isSubTypeOf` true). **H** counts the classes visited by the hierarchy walks that `crossCheck` asks (each class-typed entry of each frame against the analysis) and that L36 asks at a `checkcast`. Each walk is `World.assignable`'s: a breadth-first walk with a seen set and no memo.
  - Methods with `jsr` or `ret` are left out and counted. "Step 3's" are the others with no exception table and no monitor, which step 1 does not refuse for those reasons.
- `--mode null --chain <l>...` builds the **slot-chain shape** (section 3) and runs `main`'s `TypeAnalysis.analyze` and `crossCheck` by reflection on a fresh thread of 64 MiB: their thread CPU, and the model's A for the same method. `--verdict <l>` runs `main`'s `Lifter.liftBlocks` on it.
- `--slots <n> <locals>` is the reviewer's slots shape, through `main`'s `analyze`: CPU, and the heap held by its frames after a collection.

Runs, from the root (`L=frontend/cli/build/install/achates/lib`; every JVM `-XX:ActiveProcessorCount=1 -XX:+UseSerialGC`, `-Xmx2g` to `-Xmx4g`). The host has 4 cores, and its 1-minute load was 9 to 35 during the runs (other sessions).
```
javac -nowarn -cp "$L/*" -d $W docs/notes/m5-t2-f1-bound/Work2f1.java
java -cp "$L/*:$W" Work2f1 --corpus record-<c> build/fixtures/<c> $L/kotlin-stdlib-2.4.20.jar   # c: assembler, ecj, javac, kotlinc
java -cp "$L/*:$W" Work2f1 --corpus stdlib $L/kotlin-stdlib-2.4.20.jar
java -cp "$L/*:$W" Work2f1 --corpus libs $L/*.jar                                            # 7 CPU s
java -cp "$L/*:$W" Work2f1 --corpus gradle $(find /cache/gradle -name '*.jar' | sort)         # 12 CPU s
java -cp "$L/*:$W" Work2f1 --corpus jdk jrt                                                   # 6 CPU s
java -cp "$L/*:$W" Work2f1 [--mode str|arr|null] --chain 64 128 256 512 1024 2048           # chain.txt
java -cp "$L/*:$W" Work2f1 --mode {str,arr,null} --verdict 256; --mode null --verdict 1024     # chain.txt
java -cp "$L/*:$W" Work2f1 --slots 4000 512; --slots 65000 512; --slots 16000 2048            # slots.txt
```
`build/fixtures` is the fixtures' build output of 2026-10-09 (3,117 class files). Each compiler's directory is its own corpus, with the standard library beside it, so the record's maxima of A and V are partly the standard library's (`DurationKt`).

## 2. Real code (`record-*.txt`, `stdlib.txt`, `libs.txt`, `gradle.txt`, `jdk.txt`)

The methods step 3 can meet (no `jsr`, `ret`, exception table or monitor):

| Corpus | Methods (step 3's) | Max V | Max A | Max A / V | Max passes | Max H |
|---|---:|---:|---:|---:|---:|---:|
| The record, javac (with the standard library) | 15,662 | 426,825 (`spec/LocalsWide#wideLong`) | 850,739 | 3.78 | 1.30 | 128 |
| The record, ECJ, kotlinc, assembler | 15,301; 13,646; 10,657 | 426,825; 63,440; 63,440 | 850,739; 170,743; 170,743 | 3.78 | 1.30 | 128 |
| The tool's 38 jars | 272,985 | 606,228 (`JsIrAstDeserializer#readStatement`) | 4,002,766 | 20.35 | 7.18 | 3,677 |
| The 392 jars of the Gradle cache | 870,686 | 583,361 (`Ed25519ScalarOps#multiplyAndAdd`) | 3,909,661 | 15.86 | 7.05 | 3,752 |
| The JDK's image | 201,963 | 2,551,200 (`TimeZoneNames_ja#getContents`) | 5,085,678 | 12.44 | 3.77 | 2,350 |

"Passes" is the number of instructions executed over N. With exception tables and monitors, which step 1 refuses and step 3 never meets, A / V reaches 127.91 and A reaches 74,441,885 (`LightTreeRawFirDeclarationBuilder#convertClass` of the tool's jars). The largest L is 264 (Gradle) and the largest N 35,760 (Gradle, a `<clinit>`). Of about 1.41 million methods that step 3 can meet (the standard library counted again with each record corpus), none has V above 2,551,200, A above 5,085,678, or H above 3,752. 82 methods of the Gradle cache, 39 of the tool's jars and one of the record have `jsr` or `ret`; ASM rejects 3 of the record's (the assembler's invalid code).

A static bound on the fixpoint's work would refuse real code. Each value of each frame can change at most h times, where h is the height of the merge rule: `null`, then an array of 255 dimensions, then one fewer dimension of `Object` at a time, then `Object`, then the value that is not a reference, so h ≤ 259. Each change can cost a pass. So the static bound is about (N + 1)(L + 1)(L·h + 1). For `readStatement` of the tool's jars (N 4,123, L 146) that is about 2.3 × 10^10, where its real A is 4.0 × 10^6. The fixpoint's real work is known only by running it.

## 3. The third shape: a chain of locals (`chain.txt`)

`static int m(int[] p0)`. Before a loop, every other local of l is `aconst_null`. Then `loop:`, with a frame that types every local `int[]`, holds `aload (l-2); astore (l-1); … ; aload 0; astore 1; aload 0; ifnonnull loop; iconst_1; ireturn`. The analysis's merge at `loop:` turns one more local from `null` into `int[]` on each pass: l − 1 passes over 2l instructions with a frame of l + 1 values. Steps 1 and 2 let it through and `main` lifts it (`--verdict`: l 256, 0.84 CPU s; l 1,024, 25.5 CPU s, `Lifted`).

| l | code | N | V | A (model) | passes | `main`'s analyze + crossCheck |
|---:|---:|---:|---:|---:|---:|---:|
| 256 | 1,781 bytes | 1,026 | 264,966 | 6.8 × 10^7 | 128 | 0.91 CPU s |
| 512 | 5,107 | 2,050 | 1,054,214 | 5.4 × 10^8 | 256 | 4.08 |
| 1,024 | 11,763 | 4,098 | 4,205,574 | 4.3 × 10^9 | 512 | 30.3 |
| 2,048 | 25,075 | 8,194 | 16,799,750 | 3.4 × 10^10 | 1,024 | 263.8 |

The work grows as l³: about 8 times for each doubling. `main` spends 7 to 13 ns per unit of A. The code is 12.2 bytes per local past 255, so the format's 65,535 bytes hold l ≈ 5,350: about 6 × 10^11 units and over an hour of CPU for one method that `main` lifts. Variants: with `Integer` and `String` locals steps 1 and 2 refuse it (`UNSUPPORTED_TYPE`) and no analysis runs; with `int[]` and `long[]` the merge is `Object`, and step 3's type rows refuse it (`UNSUPPORTED_INSN:aload`) after the analysis has run (0.34 CPU s at l 256).

This is neither of F1's two shapes. F1's frames are F × E × H (the class path's H), and its slots are N × L (memory). This one is N × L × L, from the fixpoint's passes, with no class path. A bound on V alone leaves it: at V ≤ 2^25 the chain reaches l ≈ 2,900, about 10^11 units, some 750 CPU s.

## 4. Memory (`slots.txt`)

`main`'s frames of one analysis hold 4.0 to 4.1 bytes per value of V when the values are shared (the slots shape, every local the same value): 8 MiB at V 2.1 × 10^6, 126 MiB at V 3.3 × 10^7 (16,000 instructions, 2,049 locals), 131 MiB at V 3.3 × 10^7 (65,000, 513). The analysis took 0.05 to 0.08 CPU s there. The interpreter makes a new value for a reference type at each instruction and merge (`SimpleVerifier.newValue`), so a frame of distinct values holds at most one 16-byte object more per value: about 20 bytes per value of V.

## 5. The numbers chosen (decision "M5-T2-f1, the bound (J7)")

| Limit | Value | Real code's largest | Margin | At the limit |
|---|---:|---:|---:|---|
| V_L, on V(m) before the first analysis | 2^25 = 33,554,432 | 2,551,200 (JDK image); 606,228 (tool's jars) | 13; 55 | frames of one analysis: 131 MiB of shared values, at most about 640 MiB of distinct ones |
| M_A, values and instructions of the analyses | 2^30 = 1,073,741,824 | 5,085,678 (the model's L1 alone) | 211 | about 8 to 14 CPU s on `main` at 7 to 13 ns per unit |
| M_H, classes their walks visit | 2^24 = 16,777,216 | 3,752 | 4,470 | about 1.3 CPU s at 80 ns per class (the reviewer's calibration) |

On F1's and the chain's shapes:
- the slots shape at the format's bound has V ≈ 4.3 × 10^9, 128 times V_L: a failure of the tool before any frame is made;
- the frames shape walks 2.0 × 10^9 classes at the bound, 120 times M_H: a failure of the tool at the walk that passes 2^24;
- the chain passes M_A between l = 512 (5.4 × 10^8) and l = 1,024 (4.3 × 10^9), after about 8 CPU s.

The lifter's meter counts three analyses where the model counts one: L1's analysis, the type rows' exception walk and L38's flow (J6), each an `Analyzer` over the same frames. So its real maxima are up to about three times the model's, and the margin of M_A is about 70. The builder measures the real meter over the same corpora (J7, "Measured by the builder").
