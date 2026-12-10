# review/M5-T2-f1: step 0 of M5-T2-f1 (the lifter's analyses on a stack of their own) — round 1 (J1 to J6, CF5) and round 2 (J7); the diff's round 1 (F1, O1)

The reviewer's probes of the architect's design for M5-T2-f1, before any code, in M5-T1-f1's step-0 session. The record is
`docs/reviews/M5-T1-f1.md`, "Step 0, M5-T2-f1" (round 1) and "Step 0, M5-T2-f1, round 2" (J7 and the three words).

**The property** (the design's first sentence). What the lifter writes is a function of the bytes it reads and of the pinned JVM. The
JVM's resources and state are not inputs.

**How.** `tools/Probe2f1.java` (round 1) generates its class files with ASM and runs main's lifter from the CLI's install by
reflection (`Lifter.liftBlocks`, and `TypeAnalysis.analyze` with `crossCheck` for the timings), each on a fresh thread of a stated
size. `tools/Bound2f1.java` (round 2) reuses Probe2f1's helpers for J7. `run.sh [--deep] [--update] [<repo root>]`: the round-1 JVMs
(the first part, three stack modes, the oom part), then round 2's `--order`, `--chain 64 128 256` and `--vjar`, one JVM at a time. The
first part's output, with its `[CPU …]` brackets taken out, equals `expected/probes.txt` (24 lines); round 2's order+chain output,
likewise, equals `expected/round2.txt` (9 lines). The CPU brackets (wide buckets of a ratio to the first row), the stack part (sizes
the JIT moves) and the `--vjar` numbers (a property: V_L is ≥ 50× the jar's largest V) are checked, not pinned. 32 checks, about 20
CPU s. `--deep` adds the chain of 10,000 calls (about 25 CPU s). No file carries the fixture marker.

## Round 2 (J7: the bound on the analyses' work and memory)

`tools/Bound2f1.java`. J7 bounds a method's analyses by `V(m) = (N + 1)(L + 1)` (≤ 2^25), a work count `A` (≤ 2^30) and a class-path
walk count `H` (≤ 2^24), each "a function of the method's bytes, the class path and the pinned ASM ... never a memo, a cache, another
method or the run's order." The probes:

| part | what it shows |
|---|---|
| `--order` | three methods whose step-3 outcome rests on World's shared caches (two `checkcast`s that walk a hierarchy, one that cannot throw and lifts, one that can and is refused `UNSUPPORTED_INSN`, beside a plain lift), lifted alone, in id order and reversed: each method's outcome is the **same** in all three. The outcome is a function of the method's own bytes, not the run's order or another method (round 1's F1 against N_L was the opposite, a per-class count). |
| `--chain l…` | J7's third family member (the bound's note §3): `static int m(int[])` with l locals whose fixpoint runs ~l passes, work ~ N·L·L ~ l³ with no class path. `V = (N+1)(L+1)` read before any analysis stays tiny (1/127 of V_L at l = 256) while the CPU grows ≥ 4× a doubling: **V does not bound this; A does.** main lifts each (V matches the note: l 256 → 264,966). |
| `--vjar jar` | `V` over every method of a jar of the tool's own code: the largest is ~549× under V_L (`lift`), independent of the note's Work2f1. Real code is far from the limit. |

## The finding

| | What | The lines |
|---|---|---|
| F1 | Step 3's analysis can be made superlinear on a method that steps 1 and 2 accept (no `jsr`, `ret` or exception table): step 0's "also". `crossCheck` compares each StackMapTable frame with the analysis, and for each class-typed local that the frame names as a superclass it asks `World.assignable`, a walk of the hierarchy with no memo: F frames x E locals x H classes. ASM's `Analyzer` keeps a frame of max_locals + max_stack values for each of n instructions: n x max_locals. Each grows linearly in each factor, and main lifts the method. | `Frames F …, E …, H …` (the walks counted, main's verdict `lifted`, CPU about 2 times the first row's when one factor doubles, under half with no walk); `At the format's bound` (2,010,941,475 classes walked for one method at 21,845 frames, 255 parameters and a chain of 360); `Slots n …, max_locals …` (likewise; 4,294,901,760 values, 15 GiB, at the bound). |

## The notes (lines of the output, and the record)

- **T2-N1.** Element values nested 20,000 deep: main overflows on a thread of 1 MiB and lifts on 256 MiB, in each of four places ASM
  reads by recursion: the class's `RuntimeInvisibleAnnotations`, a method's `AnnotationDefault`, an instruction's
  `RuntimeInvisibleTypeAnnotations` inside `Code`, and the superclass's annotations (a class of the class path that the run reads).
  CF5 closes it if its "any annotation attribute" covers the last three; at N_J (1,024) each lifts on both.
- **T2-N3.** A class whose static initializer overflowed once: its next use in the same JVM throws `NoClassDefFoundError` over
  `ExceptionInInitializerError`, with no `VirtualMachineError` in the chain (JDK 17 and later keep the error's name in a message).
  JVM state that outlives the tool's failure, in a JVM that goes on after it (a test worker).

## Brought to the change (M5-T2-f1's reviewer step before round 1, 2026-10-19)

From this step the CLI's install is the branch's lifter (J1 to J7, CF5, CF6), and "main" in the output names the lifter under test.
Each line that moved, moved to what the text says (`docs/reviews/M5-T2-f1.md`, "Step before round 1"):

| Line | On main (step 0's pin) | On the branch, by the text |
|---|---|---|
| `Nested 20000 deep in the <four places>` | overflows on 1 MiB, lifts on 256 MiB | `a failure of the tool (CF5: element_value nesting exceeds N_J = 1024)` on both threads: ir-spec 2.6 CF5 stops the class file before ASM reads it, and L41 J1 makes the caller's thread no input. Pinned with the rule's words. |
| `== stack (<mode>)`, both shapes | 1 to 2 MiB, by the mode (J3's margin) | `128 KiB (lifted)` in every mode: L41 J1, the lifter's own thread of S. `run.sh` checks exactly 128 KiB, so a lifter that ran on the caller's thread again would fail it. |
| `Slots n 4000, max_locals 8000` on `-Xmx64m` | `throws OutOfMemoryError` | `a failure of the tool (OutOfMemoryError)`: L41 J4, a LiftFailure with the error as its cause, no document. (V(m) is under V_L here, so the heap, not J7, ends it.) |

Unchanged: F1's frames and slots shapes lift with the same CPU ratios (their H and A are far under M_H and M_A), N_J lifts on both
threads, the chain of 1,000, T2-N3 (a JVM fact), round 2's `--order`, `--chain` and `--vjar` (515× on the branch's jar).

## What held (also lines of the output)

- **J3's margin.** The smallest thread of 128 KiB to 32 MiB on which main completes the longest chain of switch defaults that
  65,535 bytes hold (5,461, ASM's `findSubroutine`) and element values nested to N_J (`readElementValue`): at most 2 MiB in each of
  `-Xint`, the default after a warm-up, and C1 alone, against S/8 = 32 MiB. The compiled modes needed more than `-Xint` (2 MiB
  against 1 MiB for the switches): J3's three modes are needed.
- **J2 (c).** 7.1's closure over a chain of 1,000 calls lifts on 256 KiB (10,000 on 512 KiB with `--deep`).
- **J4.** The slots shape on a heap too small for its frames (`-Xmx64m`): main's lifter throws `OutOfMemoryError`, no document.

## The diff's round 1 (reviewer, 2026-10-20): `tools/Dims2f1.java`, `expected/round1.txt`

The record is `docs/reviews/M5-T2-f1.md`, "Round 1". The pin is written from the text (the property), not from the run; a line that
differs is the finding. `run.sh` runs `Dims2f1 --dims 255 6000` in a JVM of `-Xmx32m` under the default compiler and again under
`-Xint`, then `--statics2`; the `[<n> ms]` brackets are taken out before the diff. About 10 CPU s more (7 of them the `-Xint` run
thrashing to its `OutOfMemoryError` on the branch; under a second once the repair is in).

| line | what it shows |
|---|---|
| `Dims n (<mode>, -Xmx32m)` | **F1.** `static int m(int)`: `newarray int; checkcast [^n I; checkcast [^n J` on one path (L36 asks `arrayAssignable` of the two, n levels), `newarray int; checkcast [^n I` on the other, both in local 1, merged at the join (`mergeTypes`, n levels). A `checkcast`'s `CONSTANT_Class` name is a Utf8 of up to 65,535 bytes, and nothing before step 3 reads its dimensions (CF1 to CF6 do not; step 1 translates `checkcast`; `MethodIds` refuses more than 255 only in the entry's own id; the JVM's `ClassFormatError` comes at L12, after the rows), so J2's audit's bound "(a) 255 dimensions" for the two is not one the analysis thread sees: the bound is 65,534. Each level copies the descriptor (`elementOf`: `Type.getType(array.getDescriptor().substring(1))`; `mergeTypes` twice), so the recursion's frames hold about n² bytes of strings where the mode keeps dead locals (the interpreter's oop maps take every reference local as live; C1's and C2's are liveness-based), and the work (uncounted in A: a merge counts the frame's size) is quadratic. By the text the outcome is the same refusal at every n in every mode on every heap that holds the run: the type row `UNSUPPORTED_INSN:checkcast`, three times. On the branch, `Dims 6000 (-Xint, -Xmx32m)` is `a failure of the tool (OutOfMemoryError)` (J4's failure, no document) where the default compiler gives the refusal in 0.2 s. The measurements at other sizes (16,384: `-Xint` fails on 64m and 256m, completes on 2g in 169 s; the bound 65,534: the default compiler 32 s and C1 68 s give the refusal on 2g, `-Xint` fails on 2g after 755 s) are in the review's record. |
| `Statics2 p.W#m(I)I` | **O1 (J6).** `getstatic A; getstatic A; if_acmpne L; getstatic A; iconst_0; iconst_1; iastore; L: return 1` over an extracted table `static final int[] A = {1, 2, 3}`: L37's `IDENTITY` (a type row) and L38's `STATIC_ARRAY_WRITE` beside each other at step 3, as section 7 says ("beside them L38's row"). Before J6 the step-1 row alone was listed and the analysis was not asked. Not a finding; pinned so that the order and the pair stay. |

## The diff's round 2 (reviewer, 2026-10-20, after F1's repair `49f8f4fd`): `tools/Dims2f1.java` (new modes), `tools/Diff2f1.java`, `expected/round2b.txt`

The record is `docs/reviews/M5-T2-f1.md`, "Round 2". The repair compares dimension counts and leaves (`arrayAssignable`,
`mergeTypes`, `interfaceElement`, and the verifier's `newValue`, which builds ASM's array value with one count): no copy and no
frame per dimension. `run.sh` runs the lines below one JVM at a time (`-XX:ActiveProcessorCount=1 -XX:+UseSerialGC`); the `[<n> ms]`
brackets are taken out before the diff with `expected/round2b.txt`. About 12 CPU s more. `--call <d>` and `--field <d>` (a callee's
parameter and return type, a static field's type, past 255 dimensions) are modes of `Dims2f1` for the record, not run by `run.sh`:
each is refused at step 1 or by a call row (`UNSUPPORTED_INSN`, `MUTABLE_STATIC`), so the analysis never sees those descriptors.

| line | what it shows |
|---|---|
| `Dims 65534 (<mode>, -Xmx32m)` | **F1 repaired, at the reader's bound.** F1's shape with a `CONSTANT_Class` name of 65,535 bytes (`[^65534 I`), under `-Xint` and the default compiler on `-Xmx32m`: the refusal in both (the text: L41, the mode and the heap are not inputs). On the branch before the repair, `-Xint` on 2g took 755 s to an `OutOfMemoryError`. `run.sh` also checks the `-Xint` line alone. |
| `Aaloads 16384 x 2048 (<mode>, <heap>)`, `Casts 16384 x 2048 (the default compiler, <heap>)` | **O1 (measured; the parity is the property).** A chain of k values whose types are distinct arrays of about d dimensions (`aaload` strips one dimension per value; `checkcast`s alternating `[^d I` and `[^d J` make a new value each): ASM's `Analyzer` keeps one frame per instruction, so the analysis holds about k × d bytes of descriptor strings, in every mode (the frames are the heap's, not a stack's). On `-Xmx24m` the tool's failure with the `OutOfMemoryError` as its cause (J4), on `-Xmx256m` the refusal; `run.sh` checks that `Aaloads` has one outcome in both modes on one heap. The cast chain's `-Xint` runs are measured in the record (13.5 s to the same failure on 24m, 45 s to the same refusal on 256m), not run here: a 16 KiB char loop interpreted is about 100 times slower. At the format's bound (65,534 dimensions, 21,843 casts or 32,763 `aaload`s) the frames hold about 1.4 GiB: the refusal on 2g and on the CLI's default heap (1.75 GiB, C1: 83 s and 12 s), the tool's failure on 1g, in every mode that finished. The decision "M5-T2-f1, the bound (J7)" item 4 reckons "at most about 20 bytes per value": an array value is its descriptor, up to 65,535 bytes. |
| `Descend 1024 (<mode>, -Xmx32m)` | **O2.** A loop whose body `aaload`s local 1, a `[^d I`: the join at the head merges `[^k …` with `[^(k-1) …` to `[^(k-1) Object`, one dimension per pass of the fixpoint, so the analysis runs about d passes (each counted in A) and ends when the join reaches `Object` and ASM's `aaload` operand check throws its `AssertionError`: L41 J4, "an `AssertionError` that ASM throws by `throw`" is L12's failure of the tool (the class is one HotSpot rejects: a `CONSTANT_Class` name over 255 dimensions is a `ClassFormatError`). The same in both modes. The work is about d² (d passes over a d-byte descriptor): at the bound 200 s under the default compiler (A about 10⁶, far under M_A), hours under `-Xint`; time, never an outcome (J5, J7). |
| `small dimensions (85 types): …`, `large dimensions (52 types): …` | **O4.** `Diff2f1` runs the repaired `TypeAnalysis.castCannotThrow` (through `arrayAssignable`) and `mergeTypes` against a transcription of the formulation before the repair (`main`'s recursion, one `[` per level, the one L12 and L36 describe) on every pair of 85 types (17 leaves: primitives, `null`, `Object`, `Cloneable`, `Serializable`, `String`, generated classes `p/A`, `p/B extends p/A`, interfaces `p/I`, `p/J extends p/I`, `p/C implements p/I`, `p/D extends p/C`, a package-private `q/Q`, an unknown `p/Nope`; 0 to 4 dimensions) from two callers (`p/X`, `q/Y`: accessibility), and on 52 types at 255, 256 and 1,000 dimensions: 0 disagreements. Written in package `achates.lift` (package-private access, as the builder's `Stack.java`), compiled against the install's jars. |

## Sizes (C2-T1zc, reviewer, 2026-11-22)

**The instruction.** The person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test cases are closer to real life code and don't go too extreme which wastes resources". Decision "C2-T1zb" makes it a rule (every generated test input within the sizes real code reaches; a boundary or guard that no input within those sizes reaches is tested at the smallest shape past them that reaches it) and names this set's frames and work shapes for a cut by its reviewer where a shape is larger than its boundary needs. No comparison, rule of a result or verdict changed.

**What changed.** Round 2's chain (`Bound2f1 --chain`, J7's third family member: a method of l locals whose analysis runs about l passes) runs at 64, 128 and 140 locals; it ran at 64, 128 and 256. It reaches no bound at any of them (1/127 of V_L at 256), and 140 locals are the most a real method has. `expected/round2.txt`'s third chain line is written from the tool's formula for l = 140 (N = 4l + 2 = 562, L = 141, V = 563 × 142 = 79,946, V_L / V = 420, l - 1 passes). The purpose is kept: the line of each l says the method is lifted and how far V is from V_L.

**What stays above the envelope, and why.** The set's property is that the JVM's stack, heap and compiler are not inputs of the lifter, and each shape below is about the thread, the heap or a bound of the reader, which no method of real size reaches:
- `Slots` (2,000 and 4,000 `nop`s, `max_locals` 4,000 and 8,000): ASM's frames of 8 and 16 million values, the smallest of the ladder whose CPU can be compared at twice the instructions and twice the locals (F1), and 32 million values, the first of the ladder that passes the heap of `-Xmx64m` (J4; 16 million values are 61 MiB);
- `DeepDefaults` (5,461 `lookupswitch` defaults, 10,922 instructions): the deepest chain 65,535 bytes of code hold, the format's own limit, on the smallest thread (J1);
- element values nested 1,024 deep (N_J, the reader's bound) and 20,000 deep (past it, deep enough that a thread of 1 MiB would not hold ASM's recursion without the bound);
- `Dims2f1`: 255, 6,000 and 65,534 dimensions (the JVM's limit, round 1's finding, the reader's bound), and chains of 2,048 values of 16,384 dimensions (about 34 MB of frames: the tool's failure on `-Xmx24m`, the refusal on `-Xmx256m`).

The chains of 1,000 and (`--deep`) 10,000 calls are a document's methods, which the rule does not count as a size.

