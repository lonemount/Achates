package achates.lift;

import static achates.lift.Json.o;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.*;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * SCRATCH, M3-T1a: a literal lifter of docs/ir-spec.md section 6 (L1 to L29) that stops at the block form (section 13.1).
 * Expressions are JSON maps. Written to check the spec, not to be kept. Entry types are strings: "I", "J", an array descriptor,
 * "null" for a null entry (L22) and "text" for a text entry (L29).
 */
final class BlockLifter {
    static final int N = 64;
    static final int MAX_COPY = 256;

    record Reason(String code, String detail, Integer at, Integer line) {}

    record Call(String target, int at, int line, boolean zParam, boolean idFits, boolean modelable) {}

    /** A refusal found during translation (a type row of step 3 that needs the entries). */
    static final class Refuse extends Exception {
        final Reason reason;

        Refuse(Reason reason) {
            super(reason.toString());
            this.reason = reason;
        }
    }

    static final class Entry {
        final Object expr;
        final String type;
        final Set<String> reads;
        final int nodes;
        final int depth;

        Entry(Object expr, String type, Set<String> reads, int nodes, int depth) {
            this.expr = expr;
            this.type = type;
            this.reads = reads;
            this.nodes = nodes;
            this.depth = depth;
        }

        boolean isNull() {
            return type.equals("null");
        }

        boolean isText() {
            return type.equals("text");
        }

        int words() {
            return type.equals("J") || type.equals("D") ? 2 : 1;
        }
    }

    sealed interface Term permits Goto, Branch, Switch, Exit {}

    record Goto(int target) implements Term {}

    /** taken = the target of the instruction, fall = the next block. */
    record Branch(Map<String, Object> cond, int taken, int fall, Long line) implements Term {}

    record Switch(Object selector, List<Integer> keys, List<Integer> targets, int dflt, Long line) implements Term {}

    record Exit() implements Term {}

    static final class Block {
        int id;
        int first;
        int last; // inclusive instruction indexes
        int offset;
        List<Object> stmts = new ArrayList<>();
        Term term;
    }

    static final class Result {
        String id;
        List<Object> params = new ArrayList<>();
        String ret;
        List<Map<String, Object>> locals = new ArrayList<>(); // creation order
        List<Block> blocks = new ArrayList<>();
    }

    // ---------------------------------------------------------------- scan: reasons of section 7 (steps 1 and 4's calls)

    static final String INTRINSICS = "kotlin/jvm/internal/Intrinsics";

    /** The three Kotlin functions of L29, with their descriptors and no others. */
    static boolean intrinsic(MethodInsnNode mi) {
        return mi.getOpcode() == Opcodes.INVOKESTATIC && mi.owner.equals(INTRINSICS)
                && ((mi.name.equals("checkNotNullParameter") && mi.desc.equals("(Ljava/lang/Object;Ljava/lang/String;)V"))
                || (mi.name.equals("checkNotNullExpressionValue") && mi.desc.equals("(Ljava/lang/Object;Ljava/lang/String;)V"))
                || (mi.name.equals("checkNotNull") && mi.desc.equals("(Ljava/lang/Object;)V")));
    }

    /** An {@code ldc} of a String whose next instruction is an intrinsic call that takes a message (L29). */
    static boolean textLdc(Code code, int i) {
        AbstractInsnNode insn = code.insns[i];
        if (!(insn instanceof LdcInsnNode l) || !(l.cst instanceof String) || i + 1 >= code.size() || leaders(code)[i + 1]) {
            return false; // the call must be in the same block as the ldc: a jump target between them starts a block
        }
        return code.insns[i + 1] instanceof MethodInsnNode mi && intrinsic(mi) && mi.desc.contains("Ljava/lang/String;");
    }

    static List<Reason> ownReasons(ClassNode cn, MethodNode mn, Code code, List<Call> calls) {
        TreeSet<Reason> reasons = new TreeSet<>(BlockLifter::compare);
        for (Type t : Type.getArgumentTypes(mn.desc)) {
            typeReason(reasons, t, false);
        }
        typeReason(reasons, Type.getReturnType(mn.desc), true);
        if ((mn.access & Opcodes.ACC_STATIC) == 0) {
            reasons.add(new Reason("UNSUPPORTED_TYPE", "L" + cn.name + ";", null, null));
        }
        if ((mn.access & Opcodes.ACC_SYNCHRONIZED) != 0) {
            reasons.add(new Reason("MONITOR", null, null, null));
        }
        if (code.handlerPc >= 0) {
            int at = code.indexAtOffset(code.handlerPc);
            reasons.add(new Reason("EXCEPTION_HANDLER", null, code.handlerPc, nz(code.line[at])));
        }
        for (int i = 0; i < code.size(); i++) {
            AbstractInsnNode insn = code.insns[i];
            int op = insn.getOpcode();
            int at = code.offset[i];
            Integer line = nz(code.line[i]);
            if (op == Opcodes.MONITORENTER || op == Opcodes.MONITOREXIT) {
                reasons.add(new Reason("MONITOR", null, at, line));
            } else if (op == Opcodes.INVOKEDYNAMIC) {
                reasons.add(new Reason("INVOKEDYNAMIC", null, at, line));
            } else if (floatKind(insn)) {
                reasons.add(new Reason("FLOAT", Refusal.mnemonic(op), at, line));
            } else if (op == Opcodes.NEWARRAY && (((IntInsnNode) insn).operand == Opcodes.T_FLOAT || ((IntInsnNode) insn).operand == Opcodes.T_DOUBLE)) {
                reasons.add(new Reason("FLOAT", "newarray", at, line));
            } else if (op == Opcodes.ANEWARRAY) {
                reasons.add(new Reason("NULL_ELEMENTS", null, at, line));
            } else if (op == Opcodes.MULTIANEWARRAY) {
                MultiANewArrayInsnNode mm = (MultiANewArrayInsnNode) insn;
                Type t = Type.getType(mm.desc);
                Type leaf = t.getElementType();
                if (leaf.getSort() == Type.FLOAT || leaf.getSort() == Type.DOUBLE) {
                    reasons.add(new Reason("FLOAT", "multianewarray", at, line));
                } else if (leaf.getSort() == Type.OBJECT) {
                    reasons.add(new Reason("UNSUPPORTED_TYPE", mm.desc, at, line));
                }
                if (mm.dims < t.getDimensions()) {
                    reasons.add(new Reason("NULL_ELEMENTS", null, at, line));
                }
            } else if (op == Opcodes.INVOKESTATIC) {
                MethodInsnNode mi = (MethodInsnNode) insn;
                if (intrinsic(mi)) {
                    continue; // L29: not a call of the run
                }
                String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
                boolean initName = mi.name.equals("<init>") || mi.name.equals("<clinit>");
                boolean fits = idFits(mi.owner, mi.name, mi.desc) && !initName; // L19: such a callee is not a call: step 1 refuses it, step 4 says nothing
                boolean z = false;
                boolean modelable = true;
                for (Type t : Type.getArgumentTypes(mi.desc)) {
                    if (t.getSort() == Type.BOOLEAN) {
                        z = true;
                    }
                    if (t.getSort() != Type.INT && t.getSort() != Type.LONG && t.getSort() != Type.BOOLEAN) {
                        modelable = false;
                    }
                }
                int rs = Type.getReturnType(mi.desc).getSort();
                if (rs != Type.INT && rs != Type.LONG && rs != Type.BOOLEAN) {
                    modelable = false;
                }
                if (!fits || z) {
                    reasons.add(new Reason("UNSUPPORTED_INSN", "invokestatic", at, line));
                }
                calls.add(new Call(target, at, code.line[i], z, fits, modelable));
            } else if (insn instanceof LdcInsnNode l && l.cst instanceof String) {
                if (!textLdc(code, i)) {
                    reasons.add(new Reason("UNSUPPORTED_INSN", "ldc", at, line));
                }
            } else if (!translatable(insn)) {
                reasons.add(new Reason("UNSUPPORTED_INSN", Refusal.mnemonic(op), at, line));
            }
        }
        if (reasons.isEmpty()) {
            boolean[] seen = reachable(code);
            for (int i = 0; i < code.size(); i++) {
                if (!seen[i]) {
                    reasons.add(new Reason("UNSUPPORTED_INSN", Refusal.mnemonic(code.insns[i].getOpcode()), code.offset[i], nz(code.line[i])));
                    break;
                }
            }
        }
        return new ArrayList<>(reasons);
    }

    static boolean idFits(String owner, String name, String desc) {
        return MethodIds.parse(owner.replace('/', '.') + "#" + name + desc).isPresent();
    }

    private static Integer nz(int line) {
        return line == 0 ? null : line;
    }

    private static void typeReason(TreeSet<Reason> reasons, Type t, boolean isReturn) {
        switch (t.getSort()) {
            case Type.BOOLEAN, Type.BYTE, Type.CHAR, Type.SHORT, Type.INT, Type.LONG -> { }
            case Type.VOID -> {
                if (!isReturn) {
                    reasons.add(new Reason("UNSUPPORTED_TYPE", "V", null, null));
                }
            }
            case Type.FLOAT -> reasons.add(new Reason("FLOAT", "F", null, null));
            case Type.DOUBLE -> reasons.add(new Reason("FLOAT", "D", null, null));
            case Type.ARRAY -> {
                int leaf = t.getElementType().getSort();
                if (leaf == Type.FLOAT || leaf == Type.DOUBLE) {
                    reasons.add(new Reason("FLOAT", t.getDescriptor(), null, null));
                } else if (leaf == Type.OBJECT) {
                    reasons.add(new Reason("UNSUPPORTED_TYPE", t.getDescriptor(), null, null));
                }
            }
            default -> reasons.add(new Reason("UNSUPPORTED_TYPE", t.getDescriptor(), null, null));
        }
    }

    static int compare(Reason a, Reason b) {
        if ((a.at() != null) != (b.at() != null)) {
            return a.at() != null ? 1 : -1;
        }
        if (a.at() != null && !a.at().equals(b.at())) {
            return Integer.compare(a.at(), b.at());
        }
        int c = MethodIds.compareUtf8(a.code(), b.code());
        if (c != 0) {
            return c;
        }
        if ((a.detail() != null) != (b.detail() != null)) {
            return a.detail() != null ? 1 : -1;
        }
        return a.detail() != null ? MethodIds.compareUtf8(a.detail(), b.detail()) : 0;
    }

    private static boolean floatKind(AbstractInsnNode insn) {
        return switch (insn.getOpcode()) {
            case Opcodes.FCONST_0, Opcodes.FCONST_1, Opcodes.FCONST_2, Opcodes.DCONST_0, Opcodes.DCONST_1,
                    Opcodes.FLOAD, Opcodes.DLOAD, Opcodes.FSTORE, Opcodes.DSTORE,
                    Opcodes.FALOAD, Opcodes.DALOAD, Opcodes.FASTORE, Opcodes.DASTORE,
                    Opcodes.FADD, Opcodes.DADD, Opcodes.FSUB, Opcodes.DSUB, Opcodes.FMUL, Opcodes.DMUL,
                    Opcodes.FDIV, Opcodes.DDIV, Opcodes.FREM, Opcodes.DREM, Opcodes.FNEG, Opcodes.DNEG,
                    Opcodes.I2F, Opcodes.I2D, Opcodes.L2F, Opcodes.L2D, Opcodes.F2I, Opcodes.F2L, Opcodes.F2D,
                    Opcodes.D2I, Opcodes.D2L, Opcodes.D2F, Opcodes.FCMPL, Opcodes.FCMPG, Opcodes.DCMPL, Opcodes.DCMPG,
                    Opcodes.FRETURN, Opcodes.DRETURN -> true;
            case Opcodes.LDC -> {
                Object cst = ((LdcInsnNode) insn).cst;
                yield cst instanceof Float || cst instanceof Double;
            }
            default -> false;
        };
    }

    static boolean translatable(AbstractInsnNode insn) {
        int op = insn.getOpcode();
        if (insn instanceof JumpInsnNode) {
            return switch (op) {
                case Opcodes.GOTO, Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
                        Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE,
                        Opcodes.IFNULL, Opcodes.IFNONNULL -> true;
                default -> false;
            };
        }
        if (insn instanceof TableSwitchInsnNode || insn instanceof LookupSwitchInsnNode) {
            return true;
        }
        if (insn instanceof MultiANewArrayInsnNode) {
            return true;
        }
        return switch (op) {
            case Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3,
                    Opcodes.ICONST_4, Opcodes.ICONST_5, Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.ACONST_NULL,
                    Opcodes.BIPUSH, Opcodes.SIPUSH,
                    Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE, Opcodes.IINC,
                    Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2,
                    Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
                    Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB, Opcodes.IMUL, Opcodes.LMUL,
                    Opcodes.IDIV, Opcodes.LDIV, Opcodes.IREM, Opcodes.LREM, Opcodes.INEG, Opcodes.LNEG,
                    Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR, Opcodes.IUSHR, Opcodes.LUSHR,
                    Opcodes.IAND, Opcodes.LAND, Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR,
                    Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2S, Opcodes.I2C, Opcodes.LCMP,
                    Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.ARETURN, Opcodes.RETURN, Opcodes.INVOKESTATIC,
                    Opcodes.NEWARRAY, Opcodes.ARRAYLENGTH,
                    Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.AALOAD,
                    Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE,
                    Opcodes.NOP -> true;
            case Opcodes.LDC -> {
                Object cst = ((LdcInsnNode) insn).cst;
                yield cst instanceof Integer || cst instanceof Long;
            }
            default -> false;
        };
    }

    /** Instruction-level successors (section 13.1: the edges of the control-flow graph). */
    static int[] successors(Code code, int i) {
        AbstractInsnNode insn = code.insns[i];
        int op = insn.getOpcode();
        if (insn instanceof JumpInsnNode j) {
            int t = code.position(j.label);
            return op == Opcodes.GOTO ? new int[] {t} : new int[] {t, i + 1};
        }
        if (insn instanceof TableSwitchInsnNode ts) {
            int[] r = new int[ts.labels.size() + 1];
            for (int k = 0; k < ts.labels.size(); k++) {
                r[k] = code.position(ts.labels.get(k));
            }
            r[r.length - 1] = code.position(ts.dflt);
            return r;
        }
        if (insn instanceof LookupSwitchInsnNode ls) {
            int[] r = new int[ls.labels.size() + 1];
            for (int k = 0; k < ls.labels.size(); k++) {
                r[k] = code.position(ls.labels.get(k));
            }
            r[r.length - 1] = code.position(ls.dflt);
            return r;
        }
        if (op == Opcodes.IRETURN || op == Opcodes.LRETURN || op == Opcodes.RETURN || op == Opcodes.ARETURN || op == Opcodes.ATHROW
                || op == Opcodes.FRETURN || op == Opcodes.DRETURN) {
            return new int[0];
        }
        return i + 1 < code.size() ? new int[] {i + 1} : new int[0];
    }

    static boolean[] reachable(Code code) {
        boolean[] seen = new boolean[code.size()];
        java.util.ArrayDeque<Integer> work = new java.util.ArrayDeque<>();
        work.push(0);
        while (!work.isEmpty()) {
            int i = work.pop();
            if (seen[i]) {
                continue;
            }
            seen[i] = true;
            for (int s : successors(code, i)) {
                work.push(s);
            }
        }
        return seen;
    }

    static boolean[] leaders(Code code) {
        boolean[] leader = new boolean[code.size() + 1];
        leader[0] = true;
        for (int i = 0; i < code.size(); i++) {
            AbstractInsnNode insn = code.insns[i];
            int op = insn.getOpcode();
            if (insn instanceof JumpInsnNode || insn instanceof TableSwitchInsnNode || insn instanceof LookupSwitchInsnNode) {
                for (int s : successors(code, i)) {
                    leader[s] = true;
                }
                leader[i + 1] = true;
            } else if (op == Opcodes.IRETURN || op == Opcodes.LRETURN || op == Opcodes.ARETURN || op == Opcodes.RETURN) {
                leader[i + 1] = true;
            }
        }
        return leader;
    }

    // ---------------------------------------------------------------- the type rows of step 3 (section 7)

    static Frame<BasicValue> frameAt(Frame<BasicValue>[] frames, Code code, int i) {
        return frames[code.listIndex[i]];
    }

    /** The array types that slot {@code k} has at some instruction (L22). */
    static Set<String> arrayTypesOfSlot(Frame<BasicValue>[] frames, Code code, int k) {
        Set<String> r = new java.util.TreeSet<>();
        for (int i = 0; i < code.size(); i++) {
            Frame<BasicValue> f = frameAt(frames, code, i);
            if (f != null && k < f.getLocals()) {
                String kind = RefAnalysis.kind(f.getLocal(k));
                if (RefAnalysis.isArray(kind)) {
                    r.add(kind);
                }
            }
        }
        return r;
    }

    static List<Reason> typeReasons(ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames) {
        TreeSet<Reason> reasons = new TreeSet<>(BlockLifter::compare);
        boolean[] leader = leaders(code);
        for (int i = 0; i < code.size(); i++) {
            Frame<BasicValue> f = frameAt(frames, code, i);
            if (f == null) {
                continue;
            }
            AbstractInsnNode insn = code.insns[i];
            int op = insn.getOpcode();
            String mnemonic = Refusal.mnemonic(op);
            Integer line = nz(code.line[i]);
            if (leader[i]) {
                for (int k = 0; k < f.getStackSize(); k++) {
                    String kind = RefAnalysis.kind(f.getStack(k));
                    if (!(kind.equals("I") || kind.equals("J") || kind.equals("null") || RefAnalysis.isArray(kind))) {
                        reasons.add(new Reason("UNSUPPORTED_INSN", mnemonic, code.offset[i], line));
                    }
                }
            }
            switch (op) {
                case Opcodes.ALOAD -> {
                    String kind = RefAnalysis.kind(f.getLocal(((VarInsnNode) insn).var));
                    if (kind.equals("other")) {
                        reasons.add(new Reason("UNSUPPORTED_INSN", "aload", code.offset[i], line));
                    }
                }
                case Opcodes.AALOAD -> {
                    if (RefAnalysis.kind(f.getStack(f.getStackSize() - 2)).equals("null")) {
                        reasons.add(new Reason("UNSUPPORTED_INSN", "aaload", code.offset[i], line));
                    }
                }
                case Opcodes.AASTORE -> {
                    String arrayKind = RefAnalysis.kind(f.getStack(f.getStackSize() - 3));
                    String valueKind = RefAnalysis.kind(f.getStack(f.getStackSize() - 1));
                    if (arrayKind.equals("null")
                            || (RefAnalysis.isArray(arrayKind) && !valueKind.equals("null") && !valueKind.equals(arrayKind.substring(1)))
                            || (arrayKind.equals("other") && !valueKind.equals("null"))) {
                        reasons.add(new Reason("UNSUPPORTED_INSN", "aastore", code.offset[i], line));
                    }
                }
                case Opcodes.ASTORE -> {
                    if (RefAnalysis.kind(f.getStack(f.getStackSize() - 1)).equals("null")
                            && arrayTypesOfSlot(frames, code, ((VarInsnNode) insn).var).size() >= 2) {
                        reasons.add(new Reason("UNSUPPORTED_INSN", "astore", code.offset[i], line));
                    }
                }
                default -> { }
            }
        }
        // L15: a block that ends with a null on its stack whose successors give two array types for it
        RefAnalysis.Verifier verifier = new RefAnalysis.Verifier(Type.getObjectType(cn.name));
        for (int i = 0; i < code.size(); i++) {
            boolean endsBlock = i + 1 >= code.size() || leader[i + 1];
            Frame<BasicValue> f = frameAt(frames, code, i);
            int[] succ = successors(code, i);
            if (!endsBlock || f == null || succ.length == 0) {
                continue;
            }
            Frame<BasicValue> post = new Frame<>(f);
            try {
                post.execute(code.insns[i], verifier);
            } catch (org.objectweb.asm.tree.analysis.AnalyzerException e) {
                throw new IllegalStateException(e);
            }
            for (int k = 0; k < post.getStackSize(); k++) {
                if (!RefAnalysis.kind(post.getStack(k)).equals("null")) {
                    continue;
                }
                Set<String> types = new java.util.TreeSet<>();
                for (int sc : succ) {
                    Frame<BasicValue> sf = frames[code.listIndex[sc]];
                    if (sf != null && k < sf.getStackSize() && RefAnalysis.isArray(RefAnalysis.kind(sf.getStack(k)))) {
                        types.add(RefAnalysis.kind(sf.getStack(k)));
                    }
                }
                if (types.size() > 1) {
                    reasons.add(new Reason("UNSUPPORTED_INSN", Refusal.mnemonic(code.insns[i].getOpcode()), code.offset[i], nz(code.line[i])));
                }
            }
        }
        return new ArrayList<>(reasons);
    }

    // ---------------------------------------------------------------- translation

    private final String id;
    private final MethodNode mn;
    private final Code code;
    private final Frame<BasicValue>[] frames;
    private final Names names = new Names();
    private final Result res = new Result();
    private final Map<String, String> variables = new HashMap<>(); // slot:type -> name
    private final Map<String, String> stackVars = new HashMap<>(); // pos:type -> name
    private List<Entry> stack = new ArrayList<>();
    private List<Object> out; // statements of the current block
    private List<Object> copies;
    private int temporaries;
    private int currentLine;
    private String returnType;
    private Block current;

    private BlockLifter(String id, MethodNode mn, Code code, Frame<BasicValue>[] frames) {
        this.id = id;
        this.mn = mn;
        this.code = code;
        this.frames = frames;
    }

    static Result lift(String id, MethodNode mn, Code code, Frame<BasicValue>[] frames) throws LiftFailure, Refuse {
        BlockLifter b = new BlockLifter(id, mn, code, frames);
        b.run();
        return b.res;
    }

    private void run() throws LiftFailure, Refuse {
        res.id = id;
        signature();
        boolean[] leader = leaders(code);
        int base = copies.isEmpty() ? 0 : 1;
        int[] blockOf = new int[code.size() + 1];
        java.util.Arrays.fill(blockOf, -1);
        if (base == 1) {
            Block e = new Block();
            e.id = 0;
            e.first = -1;
            e.last = -1;
            e.offset = 0;
            e.stmts.addAll(copies);
            e.term = new Goto(1);
            res.blocks.add(e);
        }
        for (int i = 0; i < code.size(); ) {
            Block b = new Block();
            b.first = i;
            int j = i;
            while (j + 1 < code.size() && !leader[j + 1]) {
                j++;
            }
            b.last = j;
            b.offset = code.offset[i];
            b.id = res.blocks.size();
            for (int k = i; k <= j; k++) {
                blockOf[k] = b.id;
            }
            res.blocks.add(b);
            i = j + 1;
        }
        boolean[] seen = reachable(code);
        for (int i = 0; i < code.size(); i++) {
            if (!seen[i]) {
                throw new LiftFailure(id, "an unreachable instruction reached the translator");
            }
        }
        for (Block b : res.blocks) {
            if (b.first >= 0) {
                translateBlock(b, blockOf);
            }
        }
    }

    private static final Map<Integer, String> OF = Map.of(Type.BOOLEAN, "ofBool", Type.BYTE, "ofByte", Type.SHORT, "ofShort", Type.CHAR, "ofChar");
    private static final Map<Integer, String> TO = Map.of(Type.BOOLEAN, "toBool", Type.BYTE, "toByte", Type.SHORT, "toShort", Type.CHAR, "toChar");

    private void signature() throws LiftFailure {
        Type[] args = Type.getArgumentTypes(mn.desc);
        List<int[]> narrow = new ArrayList<>();
        copies = new ArrayList<>();
        int slot = 0;
        for (int i = 0; i < args.length; i++) {
            String type = args[i].getDescriptor();
            String name = names.fresh(parameterBase(slot, i));
            res.params.add(o("name", name, "type", type, "nullable", false, "unsigned", false));
            if (OF.containsKey(args[i].getSort())) {
                narrow.add(new int[] {slot, i, args[i].getSort()});
            } else {
                variables.put(slot + ":" + type, name);
            }
            slot += args[i].getSize();
        }
        returnType = Type.getReturnType(mn.desc).getDescriptor();
        res.ret = returnType;
        for (int[] z : narrow) {
            String parameter = (String) Json.m(res.params.get(z[1])).get("name");
            String copy = names.fresh(parameter);
            res.locals.add(o("name", copy, "type", "I"));
            variables.put(z[0] + ":I", copy);
            copies.add(o("k", "assign", "local", copy, "value", o("k", "conv", "op", OF.get(z[2]), "arg", load(parameter))));
        }
    }

    private String parameterBase(int slot, int index) {
        if (mn.localVariables != null) {
            for (LocalVariableNode lv : mn.localVariables) {
                if (lv.index == slot && code.position(lv.start) == 0) {
                    return lv.name;
                }
            }
        }
        return "p" + index;
    }

    private String localBase(int slot, int store) {
        if (mn.localVariables != null) {
            for (LocalVariableNode lv : mn.localVariables) {
                if (lv.index == slot && code.position(lv.start) == store + 1) {
                    return lv.name;
                }
            }
        }
        return "l" + slot;
    }

    /** 2.5: the index of the lowest-offset store of the pair (slot, type), or -1. An astore of a null counts when L22 writes a statement for it. */
    private int lowestStore(int slot, String type) {
        for (int i = 0; i < code.size(); i++) {
            AbstractInsnNode insn = code.insns[i];
            if (!(insn instanceof VarInsnNode v) || v.var != slot) {
                continue;
            }
            Frame<BasicValue> f = frames[code.listIndex[i]];
            if (f == null) {
                continue;
            }
            if (insn.getOpcode() == Opcodes.ISTORE && type.equals("I")) {
                return i;
            }
            if (insn.getOpcode() == Opcodes.LSTORE && type.equals("J")) {
                return i;
            }
            if (insn.getOpcode() == Opcodes.ASTORE) {
                String kind = RefAnalysis.kind(f.getStack(f.getStackSize() - 1));
                if (kind.equals(type)) {
                    return i;
                }
                if (kind.equals("null")) {
                    Set<String> types = arrayTypesOfSlot(frames, code, slot);
                    if (types.size() == 1 && types.contains(type)) {
                        return i;
                    }
                }
            }
        }
        return -1;
    }

    // ---- expressions

    static Object konst(String type, String v) {
        return o("k", "const", "type", type, "value", v);
    }

    static Object load(String name) {
        return o("k", "load", "place", o("k", "local", "name", name));
    }

    private static Entry econst(String type, String v) {
        return new Entry(konst(type, v), type, Set.of(), 1, 1);
    }

    private static Entry eload(String name, String type) {
        return new Entry(load(name), type, Set.of(name), 1, 1);
    }

    private static Entry nullEntry() {
        return new Entry(null, "null", Set.of(), 1, 1);
    }

    /** L22: a null entry becomes the constant of the type that its consumer gives. */
    private static Entry typed(Entry e, String type) {
        return e.isNull() ? new Entry(konst(type, "null"), type, Set.of(), 1, 1) : e;
    }

    private Object assign(String local, Object value) {
        return o("k", "assign", "local", local, "value", value, "line", line());
    }

    private Long line() {
        return currentLine == 0 ? null : (long) currentLine;
    }

    // ---- one block

    private void translateBlock(Block b, int[] blockOf) throws LiftFailure, Refuse {
        out = b.stmts;
        current = b;
        stack = new ArrayList<>();
        Frame<BasicValue> f0 = frames[code.listIndex[b.first]];
        for (int k = 0; k < f0.getStackSize(); k++) {
            String t = RefAnalysis.kind(f0.getStack(k));
            if (t.equals("I") || t.equals("J") || RefAnalysis.isArray(t)) {
                stack.add(eload(stackVar(k, t), t));
            } else if (t.equals("null")) {
                stack.add(nullEntry());
            } else {
                throw new LiftFailure(id, "a stack entry of no usable type at a join");
            }
        }
        Term term = null;
        for (int i = b.first; i <= b.last; i++) {
            currentLine = code.line[i];
            AbstractInsnNode insn = code.insns[i];
            int op = insn.getOpcode();
            if (op == Opcodes.GOTO) {
                term = new Goto(blockOf[code.position(((JumpInsnNode) insn).label)]);
            } else if (insn instanceof JumpInsnNode j) {
                term = branch(i, j, blockOf);
            } else if (insn instanceof TableSwitchInsnNode ts) {
                term = tableSwitch(i, ts, blockOf);
            } else if (insn instanceof LookupSwitchInsnNode ls) {
                term = lookupSwitch(i, ls, blockOf);
            } else if (op == Opcodes.IRETURN) {
                giveBack(i, "I");
                term = new Exit();
            } else if (op == Opcodes.LRETURN) {
                giveBack(i, "J");
                term = new Exit();
            } else if (op == Opcodes.ARETURN) {
                Entry e = typed(popRef(i), returnType);
                expect(i, e, returnType);
                out.add(o("k", "return", "value", e.expr, "line", line()));
                term = new Exit();
            } else if (op == Opcodes.RETURN) {
                out.add(o("k", "return", "line", line()));
                term = new Exit();
            } else if (op == Opcodes.INVOKESTATIC) {
                if (invoke(i, (MethodInsnNode) insn, b)) {
                    i++;
                }
            } else {
                step(i, insn);
            }
        }
        if (term == null) {
            flush(List.of());
            term = new Goto(blockOf[b.last + 1]);
        } else if (term instanceof Goto) {
            flush(List.of());
        }
        b.term = term;
    }

    /** L15: the stack variable for a position and a type. */
    private String stackVar(int pos, String type) {
        String key = pos + ":" + type;
        String name = stackVars.get(key);
        if (name == null) {
            name = names.fresh("s" + pos);
            stackVars.put(key, name);
            res.locals.add(o("name", name, "type", type));
        }
        return name;
    }

    /** L15: the flush; {@code hold} are operands of the terminator that the stores must not disturb (replaced in place). */
    private void flush(List<Entry[]> hold) throws Refuse {
        for (int i = 0; i < stack.size(); i++) {
            Entry e = stack.get(i);
            if (e.isText()) {
                throw new IllegalStateException("a text entry reached a flush");
            }
            String name;
            Entry value = e;
            if (e.isNull()) {
                Set<String> types = new java.util.TreeSet<>();
                for (int s : BlockLifter.successors(code, current.last)) {
                    Frame<BasicValue> f = frames[code.listIndex[s]];
                    if (f != null && i < f.getStackSize()) {
                        String kind = RefAnalysis.kind(f.getStack(i));
                        if (RefAnalysis.isArray(kind)) {
                            types.add(kind);
                        }
                    }
                }
                if (types.size() > 1) {
                    throw new IllegalStateException("a null at the end of a block whose successors disagree reached the translator");
                }
                if (types.isEmpty()) {
                    continue;
                }
                String t = types.iterator().next();
                name = stackVar(i, t);
                value = typed(e, t);
            } else {
                name = stackVar(i, e.type);
                if (isLoadOf(e, name)) {
                    continue;
                }
            }
            for (int j = i + 1; j < stack.size(); j++) {
                if (stack.get(j).reads.contains(name)) {
                    stack.set(j, storeToTemporary(stack.get(j)));
                }
            }
            for (Entry[] h : hold) {
                if (h[0].reads.contains(name)) {
                    h[0] = storeToTemporary(h[0]);
                }
            }
            out.add(assign(name, value.expr));
        }
        stack.clear();
    }

    private static boolean isLoadOf(Entry e, String name) {
        if (e.expr == null) {
            return false;
        }
        Map<String, Object> m = Json.m(e.expr);
        return "load".equals(m.get("k")) && name.equals(Json.m(m.get("place")).get("name"));
    }

    // ---- terminators

    private static final Map<Integer, String> CMP = Map.ofEntries(
            Map.entry(Opcodes.IFEQ, "icmpeq"), Map.entry(Opcodes.IFNE, "icmpne"), Map.entry(Opcodes.IFLT, "icmplt"),
            Map.entry(Opcodes.IFGE, "icmpge"), Map.entry(Opcodes.IFGT, "icmpgt"), Map.entry(Opcodes.IFLE, "icmple"),
            Map.entry(Opcodes.IF_ICMPEQ, "icmpeq"), Map.entry(Opcodes.IF_ICMPNE, "icmpne"), Map.entry(Opcodes.IF_ICMPLT, "icmplt"),
            Map.entry(Opcodes.IF_ICMPGE, "icmpge"), Map.entry(Opcodes.IF_ICMPGT, "icmpgt"), Map.entry(Opcodes.IF_ICMPLE, "icmple"));

    private Term branch(int i, JumpInsnNode j, int[] blockOf) throws LiftFailure, Refuse {
        int op = j.getOpcode();
        if (op == Opcodes.IFNULL || op == Opcodes.IFNONNULL) {
            Entry[] a = {typed(popRef(i), "[I")};
            flush(List.<Entry[]>of(a));
            Map<String, Object> cond = o("k", "nullcmp", "op", op == Opcodes.IFNULL ? "isnull" : "notnull", "arg", a[0].expr);
            return new Branch(cond, blockOf[code.position(j.label)], blockOf[i + 1], line());
        }
        Entry right;
        Entry left;
        if (op >= Opcodes.IF_ICMPEQ && op <= Opcodes.IF_ICMPLE) {
            right = pop(i, "I");
            left = pop(i, "I");
        } else {
            left = pop(i, "I");
            right = econst("I", "0");
        }
        left = bounded(left); // L13: the cmp node is built over popped entries
        right = bounded(right);
        Entry[] l = {left};
        Entry[] r = {right};
        flush(List.of(l, r));
        Map<String, Object> cond = o("k", "cmp", "op", CMP.get(op), "left", l[0].expr, "right", r[0].expr);
        return new Branch(cond, blockOf[code.position(j.label)], blockOf[i + 1], line());
    }

    private Term tableSwitch(int i, TableSwitchInsnNode ts, int[] blockOf) throws LiftFailure, Refuse {
        Entry[] s = {pop(i, "I")};
        flush(List.<Entry[]>of(s));
        List<Integer> keys = new ArrayList<>();
        List<Integer> targets = new ArrayList<>();
        for (int k = 0; k < ts.labels.size(); k++) {
            keys.add(ts.min + k);
            targets.add(blockOf[code.position(ts.labels.get(k))]);
        }
        return new Switch(s[0].expr, keys, targets, blockOf[code.position(ts.dflt)], line());
    }

    private Term lookupSwitch(int i, LookupSwitchInsnNode ls, int[] blockOf) throws LiftFailure, Refuse {
        Entry[] s = {pop(i, "I")};
        flush(List.<Entry[]>of(s));
        List<Integer> keys = new ArrayList<>(ls.keys);
        List<Integer> targets = new ArrayList<>();
        for (LabelNode l : ls.labels) {
            targets.add(blockOf[code.position(l)]);
        }
        return new Switch(s[0].expr, keys, targets, blockOf[code.position(ls.dflt)], line());
    }

    // ---- calls (L19, L29)

    /** @return true when the next instruction is the pop that this call's statement form replaces. */
    private boolean invoke(int i, MethodInsnNode mi, Block b) throws LiftFailure {
        if (intrinsic(mi)) {
            if (mi.desc.contains("Ljava/lang/String;")) {
                Entry text = stack.remove(stack.size() - 1);
                if (!text.isText()) {
                    throw new LiftFailure(id, "the message of an intrinsic is not a text entry");
                }
            }
            Entry a = popRef(i);
            String name = baseLocal(a, "[I");
            out.add(o("k", "check.nonnull", "place", o("k", "local", "name", name), "line", line()));
            return false;
        }
        String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
        Type[] argTypes = Type.getArgumentTypes(mi.desc);
        Type ret = Type.getReturnType(mi.desc);
        boolean modelable = true;
        for (Type t : argTypes) {
            if (t.getSort() != Type.INT && t.getSort() != Type.LONG && t.getSort() != Type.BOOLEAN) {
                modelable = false;
            }
        }
        int rsort = ret.getSort();
        if (rsort != Type.INT && rsort != Type.LONG && rsort != Type.BOOLEAN) {
            modelable = false;
        }
        List<Entry> args = new ArrayList<>();
        for (int k = argTypes.length - 1; k >= 0; k--) {
            if (modelable) {
                args.add(0, pop(i, argTypes[k].getSort() == Type.LONG ? "J" : "I"));
            } else {
                args.add(0, stack.remove(stack.size() - 1)); // L19: the form that is only asked about: one entry for each parameter
            }
        }
        List<Object> argExprs = new ArrayList<>();
        for (int k = 0; k < args.size(); k++) {
            if (modelable) {
                args.set(k, bounded(args.get(k))); // L13: the call node counts one level; left to right
            }
            argExprs.add(args.get(k).expr);
        }
        boolean wide = rsort == Type.LONG || rsort == Type.DOUBLE;
        boolean popNext = rsort != Type.VOID && i < b.last && code.insns[i + 1].getOpcode() == (wide ? Opcodes.POP2 : Opcodes.POP);
        if (popNext) {
            out.add(o("k", "call", "target", target, "args", argExprs, "line", line()));
            return true;
        }
        if (rsort == Type.VOID) {
            out.add(o("k", "call", "target", target, "args", argExprs, "line", line()));
            return false;
        }
        String rt = switch (rsort) {
            case Type.LONG -> "J";
            case Type.INT, Type.BOOLEAN, Type.BYTE, Type.SHORT, Type.CHAR -> "I";
            case Type.FLOAT -> "F";
            case Type.DOUBLE -> "D";
            case Type.ARRAY -> RefAnalysis.primitiveArray(ret.getDescriptor()) ? ret.getDescriptor() : "other";
            default -> "other";
        };
        String t = names.fresh("t" + (++temporaries));
        res.locals.add(o("name", t, "type", rt));
        out.add(assign(t, o("k", "call", "target", target, "args", argExprs)));
        stack.add(eload(t, rt));
        return false;
    }

    // ---- straight-line instructions (L1 to L13, L22 to L28)

    private void step(int i, AbstractInsnNode insn) throws LiftFailure {
        int op = insn.getOpcode();
        switch (op) {
            case Opcodes.NOP -> { }
            case Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5 ->
                    stack.add(econst("I", Integer.toString(op - Opcodes.ICONST_0)));
            case Opcodes.LCONST_0, Opcodes.LCONST_1 -> stack.add(econst("J", Integer.toString(op - Opcodes.LCONST_0)));
            case Opcodes.ACONST_NULL -> stack.add(nullEntry());
            case Opcodes.BIPUSH, Opcodes.SIPUSH -> stack.add(econst("I", Integer.toString(((IntInsnNode) insn).operand)));
            case Opcodes.LDC -> {
                Object cst = ((LdcInsnNode) insn).cst;
                if (cst instanceof String) {
                    stack.add(new Entry(null, "text", Set.of(), 1, 1));
                } else {
                    stack.add(cst instanceof Integer v ? econst("I", v.toString()) : econst("J", cst.toString()));
                }
            }
            case Opcodes.ILOAD -> loadSlot(i, ((VarInsnNode) insn).var, "I");
            case Opcodes.LLOAD -> loadSlot(i, ((VarInsnNode) insn).var, "J");
            case Opcodes.ALOAD -> {
                int slot = ((VarInsnNode) insn).var;
                String kind = RefAnalysis.kind(frames[code.listIndex[i]].getLocal(slot));
                if (kind.equals("null")) {
                    stack.add(nullEntry());
                } else {
                    loadSlot(i, slot, kind);
                }
            }
            case Opcodes.ISTORE -> store(i, ((VarInsnNode) insn).var, "I");
            case Opcodes.LSTORE -> store(i, ((VarInsnNode) insn).var, "J");
            case Opcodes.ASTORE -> astore(i, ((VarInsnNode) insn).var);
            case Opcodes.IINC -> increment(i, (IincInsnNode) insn);
            case Opcodes.POP -> remove(i, 1);
            case Opcodes.POP2 -> remove(i, 2);
            case Opcodes.DUP -> duplicate(i, 1, 0);
            case Opcodes.DUP_X1 -> duplicate(i, 1, 1);
            case Opcodes.DUP_X2 -> duplicate(i, 1, 2);
            case Opcodes.DUP2 -> duplicate(i, 2, 0);
            case Opcodes.DUP2_X1 -> duplicate(i, 2, 1);
            case Opcodes.DUP2_X2 -> duplicate(i, 2, 2);
            case Opcodes.SWAP -> swap(i);
            case Opcodes.IADD -> binary(i, "iadd", "I", "I", "I");
            case Opcodes.ISUB -> binary(i, "isub", "I", "I", "I");
            case Opcodes.IMUL -> binary(i, "imul", "I", "I", "I");
            case Opcodes.IDIV -> binary(i, "idiv", "I", "I", "I");
            case Opcodes.IREM -> binary(i, "irem", "I", "I", "I");
            case Opcodes.IAND -> binary(i, "iand", "I", "I", "I");
            case Opcodes.IOR -> binary(i, "ior", "I", "I", "I");
            case Opcodes.IXOR -> binary(i, "ixor", "I", "I", "I");
            case Opcodes.ISHL -> binary(i, "ishl", "I", "I", "I");
            case Opcodes.ISHR -> binary(i, "ishr", "I", "I", "I");
            case Opcodes.IUSHR -> binary(i, "iushr", "I", "I", "I");
            case Opcodes.LADD -> binary(i, "ladd", "J", "J", "J");
            case Opcodes.LSUB -> binary(i, "lsub", "J", "J", "J");
            case Opcodes.LMUL -> binary(i, "lmul", "J", "J", "J");
            case Opcodes.LDIV -> binary(i, "ldiv", "J", "J", "J");
            case Opcodes.LREM -> binary(i, "lrem", "J", "J", "J");
            case Opcodes.LAND -> binary(i, "land", "J", "J", "J");
            case Opcodes.LOR -> binary(i, "lor", "J", "J", "J");
            case Opcodes.LXOR -> binary(i, "lxor", "J", "J", "J");
            case Opcodes.LSHL -> binary(i, "lshl", "J", "I", "J");
            case Opcodes.LSHR -> binary(i, "lshr", "J", "I", "J");
            case Opcodes.LUSHR -> binary(i, "lushr", "J", "I", "J");
            case Opcodes.LCMP -> binary(i, "lcmp", "J", "J", "I");
            case Opcodes.INEG -> unary(i, "unop", "ineg", "I", "I");
            case Opcodes.LNEG -> unary(i, "unop", "lneg", "J", "J");
            case Opcodes.I2L -> unary(i, "conv", "i2l", "I", "J");
            case Opcodes.L2I -> unary(i, "conv", "l2i", "J", "I");
            case Opcodes.I2B -> unary(i, "conv", "i2b", "I", "I");
            case Opcodes.I2S -> unary(i, "conv", "i2s", "I", "I");
            case Opcodes.I2C -> unary(i, "conv", "i2c", "I", "I");
            case Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.AALOAD -> arrayRead(i, op);
            case Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE -> arrayWrite(i, op);
            case Opcodes.ARRAYLENGTH -> {
                Entry a = popRef(i);
                String name = baseLocal(a, "[I");
                out.add(o("k", "check.nonnull", "place", o("k", "local", "name", name), "line", line()));
                stack.add(new Entry(o("k", "alen", "array", o("k", "local", "name", name)), "I", Set.of(name), 1, 1));
            }
            case Opcodes.NEWARRAY -> {
                int atype = ((IntInsnNode) insn).operand;
                String type = switch (atype) {
                    case Opcodes.T_BOOLEAN -> "[Z";
                    case Opcodes.T_CHAR -> "[C";
                    case Opcodes.T_BYTE -> "[B";
                    case Opcodes.T_SHORT -> "[S";
                    case Opcodes.T_INT -> "[I";
                    case Opcodes.T_LONG -> "[J";
                    default -> throw new LiftFailure(id, "newarray of float or double reached the translator");
                };
                Entry n = bounded(pop(i, "I")); // L13: the node holds the count
                out.add(o("k", "check.newsize", "length", n.expr, "line", line()));
                String t = names.fresh("t" + (++temporaries));
                res.locals.add(o("name", t, "type", type));
                out.add(assign(t, o("k", "newarray", "type", type, "length", n.expr)));
                stack.add(eload(t, type));
            }
            case Opcodes.MULTIANEWARRAY -> {
                MultiANewArrayInsnNode mm = (MultiANewArrayInsnNode) insn;
                if (mm.dims == 1) { // L26: one count is a newarray
                    Entry n = bounded(pop(i, "I"));
                    out.add(o("k", "check.newsize", "length", n.expr, "line", line()));
                    String t = names.fresh("t" + (++temporaries));
                    res.locals.add(o("name", t, "type", mm.desc));
                    out.add(assign(t, o("k", "newarray", "type", mm.desc, "length", n.expr)));
                    stack.add(eload(t, mm.desc));
                    return;
                }
                Entry[] counts = new Entry[mm.dims];
                for (int k = mm.dims - 1; k >= 0; k--) {
                    counts[k] = pop(i, "I");
                }
                for (int k = 0; k < counts.length; k++) {
                    counts[k] = bounded(counts[k]); // L13: left to right
                }
                List<Object> lengths = new ArrayList<>();
                for (Entry c : counts) {
                    out.add(o("k", "check.newsize", "length", c.expr, "line", line()));
                    lengths.add(c.expr);
                }
                String t = names.fresh("t" + (++temporaries));
                res.locals.add(o("name", t, "type", mm.desc));
                out.add(assign(t, o("k", "multianewarray", "type", mm.desc, "lengths", lengths)));
                stack.add(eload(t, mm.desc));
            }
            default -> throw new LiftFailure(id, "untranslatable " + Refusal.mnemonic(op));
        }
    }

    /** The element type that an array type gives to a read: I, J or the row type (3.1). */
    static String access(String arrayType) {
        String el = arrayType.substring(1);
        return el.equals("J") ? "J" : el.startsWith("[") ? el : "I";
    }

    /** L22: the local of the array that an array instruction checks and reads: a null entry gets a temporary of the type of the instruction. */
    private String baseLocal(Entry a, String nullType) {
        if (a.isNull()) {
            String t = names.fresh("t" + (++temporaries));
            res.locals.add(o("name", t, "type", nullType));
            out.add(assign(t, konst(nullType, "null")));
            return t;
        }
        Map<String, Object> m = Json.m(a.expr);
        if (!"load".equals(m.get("k"))) {
            throw new IllegalStateException("an array entry that is not a load: " + a.expr);
        }
        return (String) Json.m(m.get("place")).get("name");
    }

    private void arrayRead(int i, int op) throws LiftFailure {
        Entry idx = bounded(pop(i, "I")); // L13: the heap read counts one level above its index
        Entry a = popRef(i);
        String nullType = switch (op) {
            case Opcodes.IALOAD -> "[I";
            case Opcodes.LALOAD -> "[J";
            case Opcodes.BALOAD -> "[B";
            case Opcodes.CALOAD -> "[C";
            case Opcodes.SALOAD -> "[S";
            default -> null; // aaload: a null array was refused by step 3
        };
        if (a.isNull() && nullType == null) {
            throw new IllegalStateException("aaload of a null array reached the translator");
        }
        String aType = a.isNull() ? nullType : a.type;
        String name = baseLocal(a, nullType);
        out.add(o("k", "check.nonnull", "place", o("k", "local", "name", name), "line", line()));
        out.add(o("k", "check.index", "array", o("k", "local", "name", name), "index", idx.expr, "line", line()));
        String rt = access(aType);
        String t = names.fresh("t" + (++temporaries));
        res.locals.add(o("name", t, "type", rt));
        out.add(assign(t, o("k", "load", "place", o("k", "elem", "array", o("k", "local", "name", name), "index", idx.expr))));
        stack.add(eload(t, rt));
    }

    private void arrayWrite(int i, int op) throws LiftFailure {
        Entry v = op == Opcodes.AASTORE ? popRef(i) : pop(i, op == Opcodes.LASTORE ? "J" : "I");
        Entry idx = pop(i, "I");
        Entry a = popRef(i);
        String nullType = switch (op) {
            case Opcodes.IASTORE -> "[I";
            case Opcodes.LASTORE -> "[J";
            case Opcodes.BASTORE -> "[B";
            case Opcodes.CASTORE -> "[C";
            case Opcodes.SASTORE -> "[S";
            default -> "[[I"; // not reached for a null array: step 3 refused it
        };
        String aType = a.isNull() ? nullType : a.type;
        String name = baseLocal(a, nullType);
        if (op == Opcodes.AASTORE) {
            v = typed(v, aType.substring(1));
        }
        out.add(o("k", "check.nonnull", "place", o("k", "local", "name", name), "line", line()));
        out.add(o("k", "check.index", "array", o("k", "local", "name", name), "index", idx.expr, "line", line()));
        out.add(o("k", "store", "place", o("k", "elem", "array", o("k", "local", "name", name), "index", idx.expr), "value", v.expr, "line", line()));
    }

    private void loadSlot(int i, int slot, String type) throws LiftFailure {
        String name = variables.get(slot + ":" + type);
        if (name == null) {
            // 2.5: a local is needed at the first load, store or iinc of its pair that the walk meets, and a jump can go round the lowest store
            int low = lowestStore(slot, type);
            if (low < 0) {
                throw new LiftFailure(id, "load of slot " + slot + " as " + type + " that nothing gave");
            }
            name = names.fresh(localBase(slot, low));
            variables.put(slot + ":" + type, name);
            res.locals.add(o("name", name, "type", type));
        }
        stack.add(eload(name, type));
    }

    private void store(int i, int slot, String type) throws LiftFailure {
        Entry value = pop(i, type);
        String key = slot + ":" + type;
        String name = variables.get(key);
        if (name == null) {
            name = names.fresh(localBase(slot, lowestStore(slot, type) >= 0 ? lowestStore(slot, type) : i));
            variables.put(key, name);
            res.locals.add(o("name", name, "type", type));
        } else {
            materializeReading(name);
        }
        out.add(assign(name, value.expr));
    }

    /** L22. */
    private void astore(int i, int slot) throws LiftFailure {
        if (!stack.isEmpty() && (stack.get(stack.size() - 1).type.equals("other") || stack.get(stack.size() - 1).type.equals("F"))) {
            stack.remove(stack.size() - 1); // the form that is only asked about: an opaque result is stored nowhere
            return;
        }
        Entry value = popRef(i);
        String type;
        if (value.isNull()) {
            Set<String> types = arrayTypesOfSlot(frames, code, slot);
            if (types.isEmpty()) {
                return; // no statement: nothing reads the slot as an array
            }
            if (types.size() > 1) {
                throw new LiftFailure(id, "astore of null into a slot with several array types reached the translator");
            }
            type = types.iterator().next();
            value = typed(value, type);
        } else {
            type = value.type;
        }
        String key = slot + ":" + type;
        String name = variables.get(key);
        if (name == null) {
            name = names.fresh(localBase(slot, lowestStore(slot, type) >= 0 ? lowestStore(slot, type) : i));
            variables.put(key, name);
            res.locals.add(o("name", name, "type", type));
        } else {
            materializeReading(name);
        }
        out.add(assign(name, value.expr));
    }

    private void increment(int i, IincInsnNode insn) throws LiftFailure {
        String name = variables.get(insn.var + ":I");
        if (name == null) {
            throw new LiftFailure(id, "iinc of a slot without int");
        }
        materializeReading(name);
        out.add(assign(name, o("k", "binop", "op", "iadd", "left", load(name), "right", konst("I", Integer.toString(insn.incr)))));
    }

    private void binary(int i, String op, String lt, String rt, String result) throws LiftFailure {
        Entry right = pop(i, rt);
        Entry left = pop(i, lt);
        left = bounded(left);
        right = bounded(right);
        if (op.equals("idiv") || op.equals("irem") || op.equals("ldiv") || op.equals("lrem")) {
            out.add(o("k", "check.divisor", "divisor", right.expr, "line", line()));
        }
        int depth = 1 + Math.max(left.depth, right.depth);
        stack.add(new Entry(o("k", "binop", "op", op, "left", left.expr, "right", right.expr), result, union(left.reads, right.reads),
                1 + left.nodes + right.nodes, depth));
    }

    private void unary(int i, String kind, String op, String arg, String result) throws LiftFailure {
        Entry a = bounded(pop(i, arg));
        stack.add(new Entry(o("k", kind, "op", op, "arg", a.expr), result, a.reads, 1 + a.nodes, 1 + a.depth));
    }

    private void giveBack(int i, String type) throws LiftFailure {
        Entry value = pop(i, type);
        Object result;
        Type rt = Type.getReturnType(mn.desc);
        if (type.equals("I") && TO.containsKey(rt.getSort())) {
            result = o("k", "conv", "op", TO.get(rt.getSort()), "arg", bounded(value).expr);
        } else {
            result = value.expr;
        }
        out.add(o("k", "return", "value", result, "line", line()));
    }

    private void remove(int i, int words) throws LiftFailure {
        int top = stack.size();
        int from = groupStart(i, top, words);
        stack.subList(from, top).clear();
    }

    private void duplicate(int i, int copyWords, int belowWords) throws LiftFailure {
        int top = stack.size();
        int from = groupStart(i, top, copyWords);
        int at = groupStart(i, from, belowWords);
        for (int k = from; k < top; k++) {
            if (stack.get(k).nodes > MAX_COPY && !stack.get(k).isNull() && !stack.get(k).isText()) {
                stack.set(k, storeToTemporary(stack.get(k)));
            }
        }
        stack.addAll(at, new ArrayList<>(stack.subList(from, top)));
    }

    private void swap(int i) throws LiftFailure {
        int top = stack.size();
        int from = groupStart(i, top, 1);
        int below = groupStart(i, from, 1);
        Entry upper = stack.get(from);
        stack.set(from, stack.get(below));
        stack.set(below, upper);
    }

    private int groupStart(int i, int end, int words) throws LiftFailure {
        int start = end;
        int w = 0;
        while (w < words) {
            if (start == 0) {
                throw new LiftFailure(id, "stack underflow");
            }
            start--;
            w += stack.get(start).words();
        }
        if (w != words) {
            throw new LiftFailure(id, "long straddles");
        }
        return start;
    }

    private Entry storeToTemporary(Entry e) {
        String temporary = names.fresh("t" + (++temporaries));
        res.locals.add(o("name", temporary, "type", e.type));
        out.add(assign(temporary, e.expr));
        return eload(temporary, e.type);
    }

    private Entry bounded(Entry e) {
        return e.depth >= N ? storeToTemporary(e) : e;
    }

    private void materializeReading(String name) {
        for (int k = 0; k < stack.size(); k++) {
            if (stack.get(k).reads.contains(name)) {
                stack.set(k, storeToTemporary(stack.get(k)));
            }
        }
    }

    private Entry pop(int i, String type) throws LiftFailure {
        if (stack.isEmpty()) {
            throw new LiftFailure(id, "empty stack at " + code.offset[i]);
        }
        Entry e = stack.remove(stack.size() - 1);
        expect(i, e, type);
        return e;
    }

    private Entry popRef(int i) throws LiftFailure {
        if (stack.isEmpty()) {
            throw new LiftFailure(id, "empty stack at " + code.offset[i]);
        }
        Entry e = stack.remove(stack.size() - 1);
        if (!(e.isNull() || RefAnalysis.isArray(e.type))) {
            throw new LiftFailure(id, "type mismatch at " + code.offset[i] + ": wanted a reference, have " + e.type);
        }
        return e;
    }

    private void expect(int i, Entry e, String type) throws LiftFailure {
        if (!e.type.equals(type)) {
            throw new LiftFailure(id, "type mismatch at " + code.offset[i] + ": wanted " + type + " have " + e.type);
        }
    }

    private static Set<String> union(Set<String> a, Set<String> b) {
        if (a.isEmpty()) {
            return b;
        }
        if (b.isEmpty()) {
            return a;
        }
        Set<String> u = new HashSet<>(a);
        u.addAll(b);
        return u;
    }
}
