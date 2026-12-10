# Bytecode offsets, lines and names in the ASM tree API (M1-T1a)

What was checked before `docs/ir-spec.md` (sections 2.5, 6 L10, 7, and open item A4) relied on it. ASM 9.7 (the copy inside the Gradle 8.10 distribution; the pinned 9.10.1 is not in the cache yet, so re-run the two probes below when `frontend/lift` first resolves it). JDK Temurin 21.0.12.1.

## Offsets of instructions

- A class read with `new ClassReader(bytes).accept(classNode, 0)` gives a `MethodNode` whose `instructions` list holds `LabelNode`, `LineNumberNode`, `FrameNode` and the real instructions. **`LabelNode.getLabel().getOffset()` throws `IllegalStateException`** for every label of such a class ("Label offset position has not been resolved yet"). Real instructions carry no offset at all: the tree API has no field for it.
- So `at` in a refusal record (`docs/ir-spec.md` section 7, the offset `javap -c` prints) cannot be read from ASM. The lifter must compute it: walk the Code attribute's bytes with a table of instruction lengths (fixed for every opcode except `tableswitch`, `lookupswitch`, which pad to a multiple of 4, and `wide`), and pair the *n*-th real instruction of the list with the *n*-th instruction of the walk. The walk is also a cheap cross-check on ASM: the count and the opcodes must agree, and the offsets of the `LineNumberTable` and `LocalVariableTable` entries (which the labels in the list stand for) must land on instruction starts.
- Reproduce: read `p.A` compiled with `javac -g`, print each node of one method; every `LabelNode` gives the exception, the instructions give only opcodes. (Probe: a 30-line Java program against `asm-9.7.jar` and `asm-tree-9.7.jar`.)

## Line numbers

- The tree API turns each `LineNumberTable` entry into a label followed by a `LineNumberNode`. Checked on a class assembled with `ClassWriter` that has two entries at one offset (`line 10: 0`, `line 20: 0`) and a later smaller one (`line 5: 1`): the list reads `label, line 10, line 20, iload, label, line 5, ireturn`. So entries at one offset stay in table order, the last one before an instruction is the later entry, and lines need not increase along the code. `docs/ir-spec.md` L10 ("the last `LineNumberNode` before that instruction") therefore gives the line `20` for the `iload` and `5` for the `ireturn`, the same as the JVMS reading (the entry with the greatest `start_pc` not above the offset, ties to the later entry).
- `javap -c -l` prints the table in class-file order, so it agrees.

## Names from the LocalVariableTable

- A local's LocalVariableTable range starts at the instruction **after** its first store, not at the store. In `int y; int z = y = x + 1;` (`istore_1` at 4, `istore_2` at 5) `javap -l` gives `y` slot 1 from offset 5 and `z` slot 2 from offset 6; a parameter's entry starts at 0. That is why `docs/ir-spec.md` section 2.5 looks up "the entry for the slot that starts at the instruction after its first store".
- The descriptor in the entry is the source type: a `boolean` local has `Z` there while the slot holds an `int` (D10), so the lookup ignores the descriptor.
- A class compiled without `-g` has no table at all, and the fallback names (`p<i>`, `l<slot>`) apply.
