package achates.lift;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.LineNumberNode;
import org.objectweb.asm.tree.LocalVariableNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TryCatchBlockNode;

/**
 * One method's instructions with what ASM's tree API does not give: the bytecode offset of each instruction
 * ({@code docs/ir-spec.md} A4, {@code docs/notes/ir-offsets.md}), and its source line.
 *
 * <p>The offsets come from a walk over the bytes of the Code attribute, read from the class file by this class and not
 * through ASM. The walk is also a check on ASM: the instructions it finds must be, one for one and in order, the
 * instructions of ASM's list, and the offsets in the LineNumberTable, in the exception table and in the
 * LocalVariableTable must fall on instruction starts and agree with the positions of ASM's labels. Any disagreement is
 * a {@link LiftFailure}, never a guess.
 */
final class Code {
    /** The real instructions, in order: ASM's list without labels, line numbers and frames. */
    final AbstractInsnNode[] insns;
    /** The index of each real instruction in {@code MethodNode.instructions}. */
    final int[] listIndex;
    /** The bytecode offset of each real instruction, as {@code javap -c} prints it. */
    final int[] offset;
    /** Raw opcodes and ldc pool tags, before ASM erases wide and the ldc encoding (L38.3). */
    final int[] rawOpcode;
    final int[] poolTag;
    /** The source line of each real instruction (the greatest LineNumberTable entry not above its offset); 0 for none. */
    final int[] line;
    /** {@code handler_pc} of the first exception-table entry in class-file order; -1 when the table is empty. */
    final int handlerPc;

    /** Lazily shared by the scan, callee discovery and translation (L30/L33), for these exact instructions. */
    java.util.Set<Integer> constructorThisReceivers;

    private final IdentityHashMap<AbstractInsnNode, Integer> position;

    private Code(AbstractInsnNode[] insns, int[] listIndex, int[] offset, int[] rawOpcode, int[] poolTag, int[] line, int handlerPc, IdentityHashMap<AbstractInsnNode, Integer> position) {
        this.insns = insns;
        this.listIndex = listIndex;
        this.offset = offset;
        this.rawOpcode = rawOpcode;
        this.poolTag = poolTag;
        this.line = line;
        this.handlerPc = handlerPc;
        this.position = position;
    }

    int size() {
        return insns.length;
    }

    /**
     * The number of real instructions before {@code node} in the list, which for a label is the index of the real
     * instruction it stands before (and the instruction count for a label at the end); -1 when the node is not in the
     * list (a label that ASM made for a table entry that does not start an instruction).
     */
    int position(AbstractInsnNode node) {
        Integer p = position.get(node);
        return p == null ? -1 : p;
    }

    /** The instruction index whose offset is {@code pc}, or -1. */
    int indexAtOffset(int pc) {
        int lo = 0;
        int hi = offset.length - 1;
        while (lo <= hi) {
            int mid = (lo + hi) >>> 1;
            if (offset[mid] < pc) {
                lo = mid + 1;
            } else if (offset[mid] > pc) {
                hi = mid - 1;
            } else {
                return mid;
            }
        }
        return -1;
    }

    /** Reads {@code mn} of the class file {@code classFile} (the bytes {@code mn} was read from) twice and compares. */
    static Code read(String id, byte[] classFile, MethodNode mn) throws LiftFailure {
        return read(id, classFile, mn, true);
    }

    /**
     * L38.3's instruction reader. It compares the raw instruction stream with ASM, but takes no verdict from
     * debug tables, frames or Code multiplicity. ASM selects the last Code attribute; L38.4 asks the JVM whether
     * that class can be defined. This view supplies no source lines and must not be used for ordinary lifting.
     */
    static Code readInitializer(String id, byte[] classFile, MethodNode mn) throws LiftFailure {
        return read(id, classFile, mn, false);
    }

    private static Code read(String id, byte[] classFile, MethodNode mn, boolean metadata) throws LiftFailure {
        try {
            return readChecked(id, classFile, mn, metadata);
        } catch (CutShort e) {
            throw new LiftFailure(id, "the Code attribute is cut short or its lengths are inconsistent", e);
        } catch (IndexOutOfBoundsException e) {
            throw LiftFailure.internal(id, "the Code attribute is cut short or its lengths are inconsistent", e);
        }
    }

    // ---- the class file, JVMS 4.1, 4.7.3 ----

    private static Code readChecked(String id, byte[] b, MethodNode mn, boolean metadata) throws LiftFailure {
        ClassReader cr = ClassFiles.reader(id, b);
        char[] buf = new char[cr.getMaxStringLength()];

        // Find method_info: header is the offset of access_flags, then this_class, super_class, interfaces_count.
        int p = cr.header + 6;
        p += 2 + 2 * cr.readUnsignedShort(p);
        int fields = cr.readUnsignedShort(p);
        p += 2;
        for (int i = 0; i < fields; i++) {
            p = skipAttributes(cr, p + 6, b.length);
        }
        int methods = cr.readUnsignedShort(p);
        p += 2;
        int matches = 0;
        int codeAttributes = 0;
        int code = -1;
        for (int i = 0; i < methods; i++) {
            boolean mine = cr.readUTF8(p + 2, buf).equals(mn.name) && cr.readUTF8(p + 4, buf).equals(mn.desc);
            if (mine) {
                matches++;
            }
            int a = p + 6;
            int count = cr.readUnsignedShort(a);
            a += 2;
            for (int k = 0; k < count; k++) {
                if (mine && cr.readUTF8(a, buf).equals("Code")) {
                    codeAttributes++;
                    code = a + 6;
                }
                a = nextAttribute(cr, a, b.length);
            }
            p = a;
        }
        if (matches != 1 || codeAttributes == 0 || metadata && codeAttributes != 1) {
            throw new LiftFailure(id, "the class file has " + matches + " methods of this name and descriptor, with " + codeAttributes + " Code attributes; expected one of each");
        }

        // Code_attribute: max_stack, max_locals, code_length, code, exception_table, attributes.
        long codeLengthLong = cr.readInt(code + 4) & 0xFFFFFFFFL;
        if (codeLengthLong < 1 || codeLengthLong > 65535) {
            throw new LiftFailure(id, "code_length " + codeLengthLong + " is outside 1..65535");
        }
        int codeLength = (int) codeLengthLong;
        int codeStart = code + 8;
        int exceptionTable = codeStart + codeLength;
        int exceptionCount = cr.readUnsignedShort(exceptionTable);
        int attrs = exceptionTable + 2 + 8 * exceptionCount;

        // The instructions of the walk: offsets and raw opcodes.
        List<int[]> walk = new ArrayList<>();
        for (int pc = 0; pc < codeLength; ) {
            int op = b[codeStart + pc] & 0xFF;
            int len = length(id, b, codeStart, pc, codeLength);
            if ((long) pc + len > codeLength) {
                throw new LiftFailure(id, "the instruction at offset " + pc + " runs past the end of the code");
            }
            walk.add(new int[] {pc, rawToTree(b, codeStart, pc, op)});
            pc += len;
        }

        // ASM's list.
        List<AbstractInsnNode> real = new ArrayList<>();
        List<Integer> indices = new ArrayList<>();
        IdentityHashMap<AbstractInsnNode, Integer> position = new IdentityHashMap<>();
        for (int li = 0; li < mn.instructions.size(); li++) {
            AbstractInsnNode n = mn.instructions.get(li);
            position.put(n, real.size());
            if (n.getOpcode() >= 0) {
                real.add(n);
                indices.add(li);
            }
        }
        if (real.size() != walk.size()) {
            throw new LiftFailure(id, "ASM reads " + real.size() + " instructions and the Code attribute has " + walk.size());
        }
        AbstractInsnNode[] insns = real.toArray(new AbstractInsnNode[0]);
        int n = insns.length;
        int[] listIndex = new int[n];
        int[] offset = new int[n];
        int[] rawOpcode = new int[n];
        int[] poolTag = new int[n];
        for (int i = 0; i < n; i++) {
            listIndex[i] = indices.get(i);
            offset[i] = walk.get(i)[0];
            rawOpcode[i] = b[codeStart + offset[i]] & 0xff;
            if (rawOpcode[i] >= 0x12 && rawOpcode[i] <= 0x14) {
                int operand = codeStart + offset[i] + 1;
                int cp = rawOpcode[i] == 0x12 ? b[operand] & 0xff : cr.readUnsignedShort(operand);
                if (cp < 0 || cp >= cr.getItemCount()) {
                    throw new CutShort("Index " + cp + " out of bounds for length " + cr.getItemCount());
                }
                int item = cr.getItem(cp);
                if (item == 0) {
                    throw new LiftFailure(id, "ldc refers to an absent constant-pool entry");
                }
                poolTag[i] = b[item - 1] & 0xff;
            }
            if (insns[i].getOpcode() != walk.get(i)[1]) {
                throw new LiftFailure(id, "at offset " + offset[i] + " ASM reads opcode " + insns[i].getOpcode() + " and the Code attribute has " + walk.get(i)[1]);
            }
        }

        if (!metadata) {
            // The grammar asks only whether there are handlers, not whether their metadata agrees with ASM.
            int handlerPc = exceptionCount == 0 ? -1 : cr.readUnsignedShort(exceptionTable + 6);
            return new Code(insns, listIndex, offset, rawOpcode, poolTag, new int[n], handlerPc, position);
        }

        // The exception table against ASM's try-catch blocks (same order), by offset.
        if (mn.tryCatchBlocks.size() != exceptionCount) {
            throw new LiftFailure(id, "ASM reads " + mn.tryCatchBlocks.size() + " exception handlers and the exception table has " + exceptionCount);
        }
        for (int k = 0; k < exceptionCount; k++) {
            int e = exceptionTable + 2 + 8 * k;
            TryCatchBlockNode tc = mn.tryCatchBlocks.get(k);
            same(id, "exception table entry " + k + " start_pc", offsetOfLabel(id, position.get(tc.start), offset, codeLength), cr.readUnsignedShort(e));
            same(id, "exception table entry " + k + " end_pc", offsetOfLabel(id, position.get(tc.end), offset, codeLength), cr.readUnsignedShort(e + 2));
            same(id, "exception table entry " + k + " handler_pc", offsetOfLabel(id, position.get(tc.handler), offset, codeLength), cr.readUnsignedShort(e + 4));
        }
        int handlerPc = exceptionCount == 0 ? -1 : cr.readUnsignedShort(exceptionTable + 2 + 4);
        if (handlerPc >= 0 && indexOf(offset, handlerPc) < 0) {
            throw new LiftFailure(id, "handler_pc " + handlerPc + " is not the start of an instruction");
        }

        // The LocalVariableTable: every range starts and ends at an instruction (ASM's label is in the list).
        if (mn.localVariables != null) {
            for (LocalVariableNode lv : mn.localVariables) {
                if (position.get(lv.start) == null || position.get(lv.end) == null) {
                    throw new LiftFailure(id, "the LocalVariableTable entry for '" + lv.name + "' (slot " + lv.index + ") starts or ends inside an instruction");
                }
            }
        }

        // Lines, from the table entries in class-file order, and from ASM's LineNumberNodes; the two must agree.
        List<int[]> table = new ArrayList<>();
        int attrCount = cr.readUnsignedShort(attrs);
        int a = attrs + 2;
        for (int k = 0; k < attrCount; k++) {
            if (cr.readUTF8(a, buf).equals("LineNumberTable")) {
                requireBytes(b, a + 6, 2);
                int entries = cr.readUnsignedShort(a + 6);
                for (int j = 0; j < entries; j++) {
                    requireBytes(b, a + 8 + 4 * j, 2);
                    int pc = cr.readUnsignedShort(a + 8 + 4 * j);
                    requireBytes(b, a + 10 + 4 * j, 2);
                    int line = cr.readUnsignedShort(a + 10 + 4 * j);
                    if (indexOf(offset, pc) < 0) {
                        throw new LiftFailure(id, "the LineNumberTable has an entry at offset " + pc + ", which is not the start of an instruction");
                    }
                    table.add(new int[] {pc, line});
                }
            }
            a = nextAttribute(cr, a, b.length);
        }
        table.sort((x, y) -> Integer.compare(x[0], y[0])); // stable: entries at one offset keep table order
        int[] line = new int[n];
        int t = 0;
        int current = 0;
        for (int i = 0; i < n; i++) {
            while (t < table.size() && table.get(t)[0] <= offset[i]) {
                current = table.get(t)[1];
                t++;
            }
            line[i] = current;
        }
        int asmLine = 0;
        int next = 0;
        for (int li = 0; li < mn.instructions.size(); li++) {
            AbstractInsnNode node = mn.instructions.get(li);
            if (node instanceof LineNumberNode ln) {
                asmLine = ln.line;
            } else if (node.getOpcode() >= 0) {
                if (line[next] != asmLine) {
                    throw new LiftFailure(id, "at offset " + offset[next] + " the LineNumberTable gives line " + line[next] + " and ASM's line numbers give " + asmLine);
                }
                next++;
            }
        }
        return new Code(insns, listIndex, offset, rawOpcode, poolTag, line, handlerPc, position);
    }

    private static void same(String id, String what, int fromAsm, int fromBytes) throws LiftFailure {
        if (fromAsm != fromBytes) {
            throw new LiftFailure(id, what + " is " + fromBytes + " in the class file and ASM's label stands at " + fromAsm);
        }
    }

    /** The offset that a label stands for: the offset of the instruction it precedes, or code_length at the end. */
    private static int offsetOfLabel(String id, Integer pos, int[] offset, int codeLength) throws LiftFailure {
        if (pos == null) {
            throw new LiftFailure(id, "an exception-table label is not in ASM's instruction list");
        }
        return pos == offset.length ? codeLength : offset[pos];
    }

    private static int indexOf(int[] sorted, int value) {
        return java.util.Arrays.binarySearch(sorted, value);
    }

    private static final class CutShort extends IndexOutOfBoundsException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        CutShort(String message) { super(message); }
    }

    private static void requireBytes(byte[] bytes, int at, int count) {
        if (at < 0 || at > bytes.length - count) {
            int missing = at < 0 ? at : Math.max(at, bytes.length);
            throw new CutShort("Index " + missing + " out of bounds for length " + bytes.length);
        }
    }

    private static int nextAttribute(ClassReader cr, int attribute, int limit) {
        long end = attribute + 6L + (cr.readInt(attribute + 2) & 0xFFFFFFFFL);
        if (end > limit) {
            throw new CutShort("attribute of length " + (cr.readInt(attribute + 2) & 0xFFFFFFFFL) + " runs past the end of the class file");
        }
        return (int) end;
    }

    /** The offset after the attributes that start at {@code p} (attributes_count, then the attributes). */
    private static int skipAttributes(ClassReader cr, int p, int limit) {
        int count = cr.readUnsignedShort(p);
        int a = p + 2;
        for (int i = 0; i < count; i++) {
            a = nextAttribute(cr, a, limit);
        }
        return a;
    }

    // ---- instruction lengths, JVMS 6.5 ----

    /** Fixed lengths by opcode; 0 for a variable length (tableswitch, lookupswitch, wide), -1 for an opcode no class file has. */
    private static final int[] LENGTH = new int[256];

    static {
        java.util.Arrays.fill(LENGTH, -1);
        fill(0, 15, 1); // nop .. dconst_1
        LENGTH[0x10] = 2; // bipush
        LENGTH[0x11] = 3; // sipush
        LENGTH[0x12] = 2; // ldc
        LENGTH[0x13] = 3; // ldc_w
        LENGTH[0x14] = 3; // ldc2_w
        fill(0x15, 0x19, 2); // iload .. aload
        fill(0x1a, 0x35, 1); // iload_0 .. saload
        fill(0x36, 0x3a, 2); // istore .. astore
        fill(0x3b, 0x83, 1); // istore_0 .. lxor
        LENGTH[0x84] = 3; // iinc
        fill(0x85, 0x98, 1); // i2l .. dcmpg
        fill(0x99, 0xa8, 3); // ifeq .. jsr
        LENGTH[0xa9] = 2; // ret
        LENGTH[0xaa] = 0; // tableswitch
        LENGTH[0xab] = 0; // lookupswitch
        fill(0xac, 0xb1, 1); // ireturn .. return
        fill(0xb2, 0xb8, 3); // getstatic .. invokestatic
        LENGTH[0xb9] = 5; // invokeinterface
        LENGTH[0xba] = 5; // invokedynamic
        LENGTH[0xbb] = 3; // new
        LENGTH[0xbc] = 2; // newarray
        LENGTH[0xbd] = 3; // anewarray
        LENGTH[0xbe] = 1; // arraylength
        LENGTH[0xbf] = 1; // athrow
        LENGTH[0xc0] = 3; // checkcast
        LENGTH[0xc1] = 3; // instanceof
        LENGTH[0xc2] = 1; // monitorenter
        LENGTH[0xc3] = 1; // monitorexit
        LENGTH[0xc4] = 0; // wide
        LENGTH[0xc5] = 4; // multianewarray
        LENGTH[0xc6] = 3; // ifnull
        LENGTH[0xc7] = 3; // ifnonnull
        LENGTH[0xc8] = 5; // goto_w
        LENGTH[0xc9] = 5; // jsr_w
    }

    private static void fill(int from, int to, int length) {
        for (int op = from; op <= to; op++) {
            LENGTH[op] = length;
        }
    }

    private static int length(String id, byte[] b, int base, int pc, int codeLength) throws LiftFailure {
        int op = b[base + pc] & 0xFF;
        int len = LENGTH[op];
        if (len < 0) {
            throw new LiftFailure(id, "opcode " + op + " at offset " + pc + " does not occur in a class file");
        }
        if (len > 0) {
            return len;
        }
        if (op == 0xc4) { // wide: iinc takes two more operand bytes than the others
            if (pc + 1 >= codeLength) {
                throw new LiftFailure(id, "wide at offset " + pc + " is the last byte of the code");
            }
            int inner = b[base + pc + 1] & 0xFF;
            if (inner == 0x84) {
                return 6;
            }
            if ((inner >= 0x15 && inner <= 0x19) || (inner >= 0x36 && inner <= 0x3a) || inner == 0xa9) {
                return 4;
            }
            throw new LiftFailure(id, "wide at offset " + pc + " is followed by opcode " + inner);
        }
        int pad = (4 - (pc + 1) % 4) % 4; // alignment is relative to the start of the code
        int at = base + pc + 1 + pad;
        if (pc + 1 + pad + (op == 0xaa ? 12 : 8) > codeLength) {
            throw new LiftFailure(id, "the switch at offset " + pc + " is cut short");
        }
        if (op == 0xaa) { // tableswitch: default, low, high, then high-low+1 offsets
            long low = s4(b, at + 4);
            long high = s4(b, at + 8);
            if (high < low) {
                throw new LiftFailure(id, "the tableswitch at offset " + pc + " has high < low");
            }
            return (int) Math.min(Integer.MAX_VALUE, 1 + pad + 12 + 4 * (high - low + 1));
        }
        long pairs = s4(b, at + 4); // lookupswitch: default, npairs, then npairs of (match, offset)
        if (pairs < 0) {
            throw new LiftFailure(id, "the lookupswitch at offset " + pc + " has a negative npairs");
        }
        return (int) Math.min(Integer.MAX_VALUE, 1 + pad + 8 + 8 * pairs);
    }

    private static int s4(byte[] b, int at) {
        return (b[at] & 0xFF) << 24 | (b[at + 1] & 0xFF) << 16 | (b[at + 2] & 0xFF) << 8 | (b[at + 3] & 0xFF);
    }

    /**
     * The opcode that ASM's tree API reports for the instruction at {@code pc}, whose raw opcode is {@code op}: ASM reads
     * {@code iload_0} as {@code iload 0}, {@code ldc_w} and {@code ldc2_w} as {@code ldc}, {@code goto_w} as {@code goto}
     * and {@code jsr_w} as {@code jsr}, and a {@code wide} instruction as the instruction it widens.
     */
    private static int rawToTree(byte[] b, int base, int pc, int op) {
        if (op >= 0x1a && op <= 0x2d) {
            return 0x15 + (op - 0x1a) / 4; // iload_n .. aload_n
        }
        if (op >= 0x3b && op <= 0x4e) {
            return 0x36 + (op - 0x3b) / 4; // istore_n .. astore_n
        }
        return switch (op) {
            case 0x13, 0x14 -> 0x12;
            case 0xc8 -> 0xa7;
            case 0xc9 -> 0xa8;
            case 0xc4 -> b[base + pc + 1] & 0xFF;
            default -> op;
        };
    }
}
