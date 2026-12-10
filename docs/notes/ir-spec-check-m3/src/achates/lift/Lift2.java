package achates.lift;

import static achates.lift.Json.o;
import static org.objectweb.asm.Opcodes.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LocalVariableNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.util.Printer;

/**
 * SCRATCH, M3-T1a (second reading): a lifter written from the TEXT of docs/ir-spec.md sections 2.5, 5, 6 and 7 alone, to be
 * compared with BlockLifter. It stops at the block form (13.1) exactly as BlockLifter does, and uses the same nested types
 * (BlockLifter.Reason, Call, Block, Result and the terminators) because they are the shape that Structurer reads.
 *
 * <p>Entry points: {@link #ownReasons} (steps 1 and 2 of section 7 and the calls of the method), {@link #typeReasons} (the type
 * rows of step 3) and {@link #lift} (L1 to L29: the block form).
 */
final class Lift2 {
    private Lift2() {}

    static final int N = 64; // L13
    static final int MAX_COPY = 256; // L3
    static final String INTRINSICS = "kotlin/jvm/internal/Intrinsics";
    static final String DESC_PARAM = "(Ljava/lang/Object;Ljava/lang/String;)V";

    // =========================================================================================================
    // reasons

    static String mnemonic(int op) {
        return Printer.OPCODES[op].toLowerCase(Locale.ROOT);
    }

    static BlockLifter.Reason at(String code, String detail, Code c, int i) {
        return new BlockLifter.Reason(code, detail, c.offset[i], c.line[i] == 0 ? null : c.line[i]);
    }

    static BlockLifter.Reason bare(String code, String detail) {
        return new BlockLifter.Reason(code, detail, null, null);
    }

    /** V-RSN-2: no offset first, then by offset, ties by code and then detail (UTF-8 bytes, an absent detail first). */
    static int compare(BlockLifter.Reason a, BlockLifter.Reason b) {
        if ((a.at() == null) != (b.at() == null)) {
            return a.at() == null ? -1 : 1;
        }
        if (a.at() != null && !a.at().equals(b.at())) {
            return Integer.compare(a.at(), b.at());
        }
        int c = MethodIds.compareUtf8(a.code(), b.code());
        if (c != 0) {
            return c;
        }
        if ((a.detail() == null) != (b.detail() == null)) {
            return a.detail() == null ? -1 : 1;
        }
        return a.detail() == null ? 0 : MethodIds.compareUtf8(a.detail(), b.detail());
    }

    static TreeSet<BlockLifter.Reason> newSet() {
        return new TreeSet<>(Lift2::compare);
    }

    // =========================================================================================================
    // blocks (L14)

    /** The leaders of L14, by instruction index. */
    static boolean[] leaders(Code code) {
        int n = code.size();
        boolean[] lead = new boolean[n];
        if (n == 0) {
            return lead;
        }
        lead[0] = true;
        for (int i = 0; i < n; i++) {
            AbstractInsnNode in = code.insns[i];
            int op = in.getOpcode();
            boolean after = false;
            if (in instanceof JumpInsnNode j) {
                lead[code.position(j.label)] = true;
                after = true;
            } else if (in instanceof TableSwitchInsnNode ts) {
                for (LabelNode l : ts.labels) {
                    lead[code.position(l)] = true;
                }
                lead[code.position(ts.dflt)] = true;
                after = true;
            } else if (in instanceof LookupSwitchInsnNode ls) {
                for (LabelNode l : ls.labels) {
                    lead[code.position(l)] = true;
                }
                lead[code.position(ls.dflt)] = true;
                after = true;
            } else if (op == IRETURN || op == LRETURN || op == ARETURN || op == RETURN) {
                after = true;
            }
            if (after && i + 1 < n) {
                lead[i + 1] = true;
            }
        }
        return lead;
    }

    /** The instructions that can run after instruction i (for the search of step 2). */
    static List<Integer> flowSucc(Code code, int i) {
        AbstractInsnNode in = code.insns[i];
        int op = in.getOpcode();
        int n = code.size();
        List<Integer> out = new ArrayList<>();
        if (in instanceof JumpInsnNode j) {
            out.add(code.position(j.label));
            if (op != GOTO && i + 1 < n) {
                out.add(i + 1);
            }
        } else if (in instanceof TableSwitchInsnNode ts) {
            for (LabelNode l : ts.labels) {
                out.add(code.position(l));
            }
            out.add(code.position(ts.dflt));
        } else if (in instanceof LookupSwitchInsnNode ls) {
            for (LabelNode l : ls.labels) {
                out.add(code.position(l));
            }
            out.add(code.position(ls.dflt));
        } else if (op == IRETURN || op == LRETURN || op == ARETURN || op == RETURN || op == FRETURN || op == DRETURN || op == ATHROW) {
            // none
        } else if (i + 1 < n) {
            out.add(i + 1);
        }
        return out;
    }

    // =========================================================================================================
    // step 1 and 2: the scan

    static boolean isIntrinsic(MethodInsnNode mi) {
        if (mi.getOpcode() != INVOKESTATIC || !mi.owner.equals(INTRINSICS)) {
            return false;
        }
        return switch (mi.name) {
            case "checkNotNullParameter", "checkNotNullExpressionValue" -> mi.desc.equals(DESC_PARAM);
            case "checkNotNull" -> mi.desc.equals("(Ljava/lang/Object;)V");
            default -> false;
        };
    }

    /** L29: an ldc of a String is a text entry when the next instruction, in the same block, is a call that takes the text. */
    static boolean textLdc(Code code, boolean[] lead, int i) {
        if (i + 1 >= code.size() || lead[i + 1]) {
            return false;
        }
        if (code.insns[i + 1] instanceof MethodInsnNode mi && isIntrinsic(mi)) {
            return mi.name.equals("checkNotNullParameter") || mi.name.equals("checkNotNullExpressionValue");
        }
        return false;
    }

    static boolean floatKind(AbstractInsnNode in) {
        return switch (in.getOpcode()) {
            case FCONST_0, FCONST_1, FCONST_2, DCONST_0, DCONST_1, FLOAD, DLOAD, FSTORE, DSTORE, FALOAD, DALOAD, FASTORE, DASTORE,
                    FADD, DADD, FSUB, DSUB, FMUL, DMUL, FDIV, DDIV, FREM, DREM, FNEG, DNEG,
                    I2F, I2D, L2F, L2D, F2I, F2L, F2D, D2I, D2L, D2F, FCMPL, FCMPG, DCMPL, DCMPG, FRETURN, DRETURN -> true;
            case LDC -> ((LdcInsnNode) in).cst instanceof Float || ((LdcInsnNode) in).cst instanceof Double;
            default -> false;
        };
    }

    static final boolean[] TRANSLATED = new boolean[256];

    static {
        int[] ops = {NOP, ACONST_NULL, ICONST_M1, ICONST_0, ICONST_1, ICONST_2, ICONST_3, ICONST_4, ICONST_5, LCONST_0, LCONST_1, BIPUSH, SIPUSH,
            LDC, ILOAD, LLOAD, ALOAD, ISTORE, LSTORE, ASTORE, IINC, IALOAD, LALOAD, AALOAD, BALOAD, CALOAD, SALOAD, IASTORE, LASTORE, AASTORE,
            BASTORE, CASTORE, SASTORE, POP, POP2, DUP, DUP_X1, DUP_X2, DUP2, DUP2_X1, DUP2_X2, SWAP,
            IADD, LADD, ISUB, LSUB, IMUL, LMUL, IDIV, LDIV, IREM, LREM, INEG, LNEG, ISHL, LSHL, ISHR, LSHR, IUSHR, LUSHR, IAND, LAND, IOR, LOR,
            IXOR, LXOR, I2L, L2I, I2B, I2C, I2S, LCMP, IFEQ, IFNE, IFLT, IFGE, IFGT, IFLE, IF_ICMPEQ, IF_ICMPNE, IF_ICMPLT, IF_ICMPGE, IF_ICMPGT,
            IF_ICMPLE, GOTO, TABLESWITCH, LOOKUPSWITCH, IRETURN, LRETURN, ARETURN, RETURN, INVOKESTATIC, NEWARRAY, ARRAYLENGTH, MULTIANEWARRAY,
            IFNULL, IFNONNULL};
        for (int op : ops) {
            TRANSLATED[op] = true;
        }
    }

    static boolean primitiveLeaf(char c) {
        return "ZBSCIJ".indexOf(c) >= 0;
    }

    private static void typeRow(Set<BlockLifter.Reason> rs, Type t) {
        switch (t.getSort()) {
            case Type.BOOLEAN, Type.BYTE, Type.SHORT, Type.CHAR, Type.INT, Type.LONG, Type.VOID -> { }
            case Type.FLOAT -> rs.add(bare("FLOAT", "F"));
            case Type.DOUBLE -> rs.add(bare("FLOAT", "D"));
            case Type.ARRAY -> {
                Type leaf = t.getElementType();
                if (leaf.getSort() == Type.FLOAT || leaf.getSort() == Type.DOUBLE) {
                    rs.add(bare("FLOAT", t.getDescriptor()));
                } else if (!primitiveLeaf(leaf.getDescriptor().charAt(0)) || leaf.getSort() == Type.OBJECT) {
                    rs.add(bare("UNSUPPORTED_TYPE", t.getDescriptor()));
                }
            }
            default -> rs.add(bare("UNSUPPORTED_TYPE", t.getDescriptor()));
        }
    }

    static String pkg(String internal) {
        int k = internal.lastIndexOf('/');
        return k < 0 ? "" : internal.substring(0, k);
    }

    /** L19, Linking, and the first bullet of The callee: does the callee have a model for this call (the closure aside)? */
    static boolean modelable(ClassNode caller, MethodInsnNode mi, Map<String, ClassNode> cp) {
        ClassNode owner = cp.get(mi.owner);
        if (owner == null) {
            return false;
        }
        MethodNode callee = null;
        for (MethodNode m : owner.methods) {
            if (m.name.equals(mi.name) && m.desc.equals(mi.desc)) {
                callee = m;
            }
        }
        if (callee == null || (callee.access & ACC_STATIC) == 0 || (callee.access & (ACC_ABSTRACT | ACC_NATIVE)) != 0) {
            return false;
        }
        for (Type t : Type.getArgumentTypes(mi.desc)) {
            if (t.getSort() != Type.INT && t.getSort() != Type.LONG && t.getSort() != Type.BOOLEAN) {
                return false;
            }
        }
        int rs = Type.getReturnType(mi.desc).getSort();
        if (rs != Type.INT && rs != Type.LONG && rs != Type.BOOLEAN) {
            return false;
        }
        // linking, the strict form
        if (mi.itf != ((owner.access & ACC_INTERFACE) != 0)) {
            return false;
        }
        boolean samePkg = pkg(owner.name).equals(pkg(caller.name));
        if ((owner.access & ACC_PUBLIC) == 0 && !samePkg) {
            return false;
        }
        if ((callee.access & ACC_PUBLIC) != 0) {
            return true;
        }
        if ((callee.access & ACC_PRIVATE) != 0) {
            return owner.name.equals(caller.name);
        }
        return samePkg; // protected, or no access flag
    }

    static String calleeId(MethodInsnNode mi) {
        return mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
    }

    /**
     * Steps 1 and 2 of section 7 for one method, and the calls the method makes (every invokestatic that is not one of the
     * three Kotlin functions of L29), in code order. {@code cp} maps the internal names of the classes of the run to their nodes.
     */
    static List<BlockLifter.Reason> ownReasons(ClassNode cn, MethodNode mn, Code code, List<BlockLifter.Call> calls, Map<String, ClassNode> cp) {
        TreeSet<BlockLifter.Reason> rs = newSet();
        for (Type t : Type.getArgumentTypes(mn.desc)) {
            typeRow(rs, t);
        }
        typeRow(rs, Type.getReturnType(mn.desc));
        if ((mn.access & ACC_STATIC) == 0) {
            rs.add(bare("UNSUPPORTED_TYPE", "L" + cn.name + ";"));
        }
        if ((mn.access & ACC_SYNCHRONIZED) != 0) {
            rs.add(bare("MONITOR", null));
        }
        if (code.handlerPc >= 0) {
            int h = code.indexAtOffset(code.handlerPc);
            rs.add(at("EXCEPTION_HANDLER", null, code, h));
        }
        boolean[] lead = leaders(code);
        for (int i = 0; i < code.size(); i++) {
            AbstractInsnNode in = code.insns[i];
            int op = in.getOpcode();
            if (op == MONITORENTER || op == MONITOREXIT) {
                rs.add(at("MONITOR", null, code, i));
            } else if (op == INVOKEDYNAMIC) {
                rs.add(at("INVOKEDYNAMIC", null, code, i));
            } else if (floatKind(in)) {
                rs.add(at("FLOAT", mnemonic(op), code, i));
            } else if (op == NEWARRAY) {
                int atype = ((IntInsnNode) in).operand;
                if (atype == T_FLOAT || atype == T_DOUBLE) {
                    rs.add(at("FLOAT", "newarray", code, i));
                }
            } else if (op == ANEWARRAY) {
                rs.add(at("NULL_ELEMENTS", null, code, i));
            } else if (op == MULTIANEWARRAY) {
                MultiANewArrayInsnNode mm = (MultiANewArrayInsnNode) in;
                Type arr = Type.getType(mm.desc);
                if (mm.dims < arr.getDimensions()) {
                    rs.add(at("NULL_ELEMENTS", null, code, i));
                }
                int leaf = arr.getElementType().getSort();
                if (leaf == Type.FLOAT || leaf == Type.DOUBLE) {
                    rs.add(at("FLOAT", "multianewarray", code, i));
                } else if (leaf == Type.OBJECT) {
                    rs.add(at("UNSUPPORTED_TYPE", mm.desc, code, i));
                }
            } else if (op == LDC) {
                Object cst = ((LdcInsnNode) in).cst;
                if (cst instanceof String) {
                    if (!textLdc(code, lead, i)) {
                        rs.add(at("UNSUPPORTED_INSN", "ldc", code, i));
                    }
                } else if (!(cst instanceof Integer) && !(cst instanceof Long)) {
                    rs.add(at("UNSUPPORTED_INSN", "ldc", code, i));
                }
            } else if (op == INVOKESTATIC) {
                MethodInsnNode mi = (MethodInsnNode) in;
                if (isIntrinsic(mi)) {
                    continue;
                }
                String target = calleeId(mi);
                boolean fits = MethodIds.parse(target).isPresent() && !mi.name.equals("<init>") && !mi.name.equals("<clinit>");
                boolean z = false;
                for (Type t : Type.getArgumentTypes(mi.desc)) {
                    z |= t.getSort() == Type.BOOLEAN;
                }
                if (!fits || z) {
                    rs.add(at("UNSUPPORTED_INSN", "invokestatic", code, i));
                }
                calls.add(new BlockLifter.Call(target, code.offset[i], code.line[i], z, fits, modelable(cn, mi, cp)));
            } else if (!TRANSLATED[op]) {
                rs.add(at("UNSUPPORTED_INSN", mnemonic(op), code, i));
            }
        }
        if (rs.isEmpty() && code.size() > 0) {
            boolean[] seen = new boolean[code.size()];
            ArrayList<Integer> work = new ArrayList<>();
            work.add(0);
            seen[0] = true;
            while (!work.isEmpty()) {
                int i = work.remove(work.size() - 1);
                for (int s : flowSucc(code, i)) {
                    if (!seen[s]) {
                        seen[s] = true;
                        work.add(s);
                    }
                }
            }
            for (int i = 0; i < code.size(); i++) {
                if (!seen[i]) {
                    rs.add(at("UNSUPPORTED_INSN", mnemonic(code.insns[i].getOpcode()), code, i));
                    break;
                }
            }
        }
        return new ArrayList<>(rs);
    }

    // =========================================================================================================
    // the analysis: kinds

    static Frame<BasicValue> frameAt(Code code, Frame<BasicValue>[] frames, int i) {
        return frames[code.listIndex[i]];
    }

    static String kind(BasicValue v) {
        return RefAnalysis.kind(v);
    }

    static boolean isArr(String kind) {
        return kind.startsWith("[");
    }

    /** The array types (primitive arrays) that the slot has at some instruction of the method. */
    static Map<Integer, TreeSet<String>> slotArrays(Code code, Frame<BasicValue>[] frames) {
        Map<Integer, TreeSet<String>> out = new HashMap<>();
        for (int i = 0; i < code.size(); i++) {
            Frame<BasicValue> f = frameAt(code, frames, i);
            if (f == null) {
                continue;
            }
            for (int k = 0; k < f.getLocals(); k++) {
                String kd = kind(f.getLocal(k));
                if (isArr(kd)) {
                    out.computeIfAbsent(k, x -> new TreeSet<>()).add(kd);
                }
            }
        }
        return out;
    }

    /** The first instruction of each block, ascending. */
    static int[] starts(boolean[] lead) {
        int c = 0;
        for (boolean b : lead) {
            if (b) {
                c++;
            }
        }
        int[] s = new int[c];
        c = 0;
        for (int i = 0; i < lead.length; i++) {
            if (lead[i]) {
                s[c++] = i;
            }
        }
        return s;
    }

    /** The first instructions of the blocks that follow the block that ends at {@code last}, in the order of its terminator. */
    static List<Integer> successors(Code code, int last) {
        AbstractInsnNode in = code.insns[last];
        int op = in.getOpcode();
        List<Integer> out = new ArrayList<>();
        if (op == IRETURN || op == LRETURN || op == ARETURN || op == RETURN) {
            return out;
        }
        if (in instanceof JumpInsnNode j) {
            out.add(code.position(j.label));
            if (op != GOTO) {
                out.add(last + 1);
            }
        } else if (in instanceof TableSwitchInsnNode ts) {
            for (LabelNode l : ts.labels) {
                out.add(code.position(l));
            }
            out.add(code.position(ts.dflt));
        } else if (in instanceof LookupSwitchInsnNode ls) {
            for (LabelNode l : ls.labels) {
                out.add(code.position(l));
            }
            out.add(code.position(ls.dflt));
        } else {
            out.add(last + 1);
        }
        return out;
    }

    // =========================================================================================================
    // step 3: the type rows

    /** Set LIFT2_COMPAT_FLUSH to report the flush row as BlockLifter does (only the first one, and only when no other type row fired): see lift2-findings.md. */
    static final boolean COMPAT_FLUSH = System.getenv("LIFT2_COMPAT_FLUSH") != null;

    static List<BlockLifter.Reason> typeReasons(ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames) throws LiftFailure {
        TreeSet<BlockLifter.Reason> rs = newSet();
        TreeSet<BlockLifter.Reason> flushRows = newSet();
        boolean[] lead = leaders(code);
        int[] starts = starts(lead);
        Map<Integer, TreeSet<String>> arrays = slotArrays(code, frames);
        RefAnalysis.Verifier verifier = new RefAnalysis.Verifier(Type.getObjectType(cn.name));
        for (int b = 0; b < starts.length; b++) {
            int first = starts[b];
            int last = b + 1 < starts.length ? starts[b + 1] - 1 : code.size() - 1;
            // a block entered with a stack entry that is none of I, J, an array, null
            Frame<BasicValue> f = frameAt(code, frames, first);
            for (int p = 0; p < f.getStackSize(); p++) {
                String kd = kind(f.getStack(p));
                if (!kd.equals("I") && !kd.equals("J") && !kd.equals("null") && !isArr(kd)) {
                    rs.add(at("UNSUPPORTED_INSN", mnemonic(code.insns[first].getOpcode()), code, first));
                }
            }
            for (int i = first; i <= last; i++) {
                AbstractInsnNode in = code.insns[i];
                int op = in.getOpcode();
                Frame<BasicValue> fi = frameAt(code, frames, i);
                if (op == ALOAD) {
                    String kd = kind(fi.getLocal(((VarInsnNode) in).var));
                    if (!kd.equals("null") && !isArr(kd)) {
                        rs.add(at("UNSUPPORTED_INSN", "aload", code, i));
                    }
                } else if (op == AALOAD) {
                    if (kind(fi.getStack(fi.getStackSize() - 2)).equals("null")) {
                        rs.add(at("UNSUPPORTED_INSN", "aaload", code, i));
                    }
                } else if (op == AASTORE) {
                    String arrayKd = kind(fi.getStack(fi.getStackSize() - 3));
                    String valueKd = kind(fi.getStack(fi.getStackSize() - 1));
                    // the text of L24 and 7 (after this reading): a value that is not of the element type is refused too (ArrayStoreException)
                    if (arrayKd.equals("null") || (isArr(arrayKd) && !valueKd.equals("null") && !valueKd.equals(arrayKd.substring(1)))
                            || (arrayKd.equals("other") && !valueKd.equals("null"))) {
                        rs.add(at("UNSUPPORTED_INSN", "aastore", code, i));
                    }
                } else if (op == ASTORE) {
                    TreeSet<String> ts = arrays.get(((VarInsnNode) in).var);
                    if (kind(fi.getStack(fi.getStackSize() - 1)).equals("null") && ts != null && ts.size() >= 2) {
                        rs.add(at("UNSUPPORTED_INSN", "astore", code, i));
                    }
                }
            }
            // a block that ends with a null on its stack, whose successors give two different array types for it
            int lop = code.insns[last].getOpcode();
            if (lop != IRETURN && lop != LRETURN && lop != ARETURN && lop != RETURN) {
                Frame<BasicValue> post = new Frame<>(frameAt(code, frames, last));
                try {
                    post.execute(code.insns[last], verifier);
                } catch (AnalyzerException e) {
                    throw new LiftFailure(mn.name, "cannot execute the last instruction of a block: " + e.getMessage(), e);
                }
                List<Integer> succ = successors(code, last);
                for (int p = 0; p < post.getStackSize(); p++) {
                    if (!kind(post.getStack(p)).equals("null")) {
                        continue;
                    }
                    Set<String> types = new HashSet<>();
                    for (int s : succ) {
                        String kd = kind(frameAt(code, frames, s).getStack(p));
                        if (isArr(kd)) {
                            types.add(kd);
                        }
                    }
                    if (types.size() >= 2) {
                        flushRows.add(at("UNSUPPORTED_INSN", mnemonic(lop), code, last));
                    }
                }
            }
        }
        if (!COMPAT_FLUSH) {
            rs.addAll(flushRows);
        } else if (rs.isEmpty() && !flushRows.isEmpty()) {
            rs.add(flushRows.first());
        }
        return new ArrayList<>(rs);
    }

    // =========================================================================================================
    // the block form

    /** An IR local (a parameter, a local of a pair (slot, type), a stack variable or a temporary). */
    static final class Local {
        final String name;
        final String type;
        final String key;

        Local(String name, String type, String key) {
            this.name = name;
            this.type = type;
            this.key = key;
        }
    }

    /** An entry of the abstract stack (L2). Types: I, J, an array descriptor, "null" (L22), "text" (L29), and for the calls that have no model F, D, other. */
    static final class E {
        final Map<String, Object> expr;
        final String type;
        final Set<Local> reads;
        final int nodes;
        final int depth;
        final Local load;

        E(Map<String, Object> expr, String type, Set<Local> reads, int nodes, int depth, Local load) {
            this.expr = expr;
            this.type = type;
            this.reads = reads;
            this.nodes = nodes;
            this.depth = depth;
            this.load = load;
        }

        boolean isNull() {
            return type.equals("null");
        }

        int words() {
            return type.equals("J") || type.equals("D") ? 2 : 1;
        }
    }

    static BlockLifter.Result lift(String id, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames) {
        return new Ctx(id, cn, mn, code, frames).run();
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> copyTree(Map<String, Object> m) {
        Map<String, Object> out = new java.util.LinkedHashMap<>();
        for (var e : m.entrySet()) {
            out.put(e.getKey(), copyAny(e.getValue()));
        }
        return out;
    }

    @SuppressWarnings("unchecked")
    static Object copyAny(Object v) {
        if (v instanceof Map<?, ?> mm) {
            return copyTree((Map<String, Object>) mm);
        }
        if (v instanceof List<?> l) {
            List<Object> out = new ArrayList<>();
            for (Object x : l) {
                out.add(copyAny(x));
            }
            return out;
        }
        return v;
    }

    private static final class Ctx {
        final String id;
        final ClassNode cn;
        final MethodNode mn;
        final Code code;
        final Frame<BasicValue>[] frames;
        final int n;
        final boolean[] lead;
        final int[] starts;
        final int[] blockId; // by instruction index, at a leader
        final Names names = new Names();
        final Map<String, Local> locals = new HashMap<>();
        final BlockLifter.Result res = new BlockLifter.Result();
        final Map<Integer, TreeSet<String>> arrays;
        final Map<String, Integer> firstStore = new HashMap<>();
        final Type[] argTypes;
        final Type retType;
        int temps;
        int base; // 1 when there is an entry block
        BlockLifter.Block cur;
        List<E> stack;

        Ctx(String id, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames) {
            this.id = id;
            this.cn = cn;
            this.mn = mn;
            this.code = code;
            this.frames = frames;
            this.n = code.size();
            this.lead = leaders(code);
            this.starts = Lift2.starts(lead);
            this.blockId = new int[n];
            this.arrays = slotArrays(code, frames);
            this.argTypes = Type.getArgumentTypes(mn.desc);
            this.retType = Type.getReturnType(mn.desc);
        }

        // ---- small helpers

        Frame<BasicValue> fr(int i) {
            return frameAt(code, frames, i);
        }

        Long lineOf(int i) {
            return code.line[i] == 0 ? null : (long) code.line[i];
        }

        void emit(Map<String, Object> s) {
            cur.stmts.add(s);
        }

        static String slotKey(int slot, String type) {
            return "v" + slot + ":" + type;
        }

        Local newLocal(String key, String base, String type, boolean listed) {
            Local l = new Local(names.fresh(base), type, key);
            locals.put(key, l);
            if (listed) {
                res.locals.add(o("name", l.name, "type", type));
            }
            return l;
        }

        Local temp(String type) {
            temps++;
            Local l = new Local(names.fresh("t" + temps), type, "t" + temps);
            res.locals.add(o("name", l.name, "type", type));
            return l;
        }

        Local stackVar(int pos, String type) {
            String key = "s" + pos + ":" + type;
            Local l = locals.get(key);
            return l != null ? l : newLocal(key, "s" + pos, type, true);
        }

        /** The local of the pair (slot, type): created, and named, when it is first needed. */
        Local slotLocal(int slot, String type) {
            String key = slotKey(slot, type);
            Local l = locals.get(key);
            if (l != null) {
                return l;
            }
            String base = "l" + slot;
            Integer st = firstStore.get(key);
            if (st != null && mn.localVariables != null) {
                for (LocalVariableNode lv : mn.localVariables) {
                    if (lv.index == slot && code.position(lv.start) == st + 1) {
                        base = lv.name;
                        break;
                    }
                }
            }
            return newLocal(key, base, type, true);
        }

        static Map<String, Object> place(Local l) {
            return o("k", "local", "name", l.name);
        }

        static Map<String, Object> loadExpr(Local l) {
            return o("k", "load", "place", place(l));
        }

        E loadE(Local l, String type) {
            return new E(loadExpr(l), type, new HashSet<>(Set.of(l)), 1, 1, l);
        }

        E constE(String type, String value) {
            return new E(o("k", "const", "type", type, "value", value), type, new HashSet<>(), 1, 1, null);
        }

        E nullE() {
            return new E(null, "null", new HashSet<>(), 1, 0, null);
        }

        E textE() {
            return new E(null, "text", new HashSet<>(), 1, 0, null);
        }

        /** The expression of an entry; a null entry becomes the constant of the array type that its consumer gives. */
        Map<String, Object> ex(E e, String nullType) {
            if (e.isNull()) {
                return o("k", "const", "type", nullType, "value", "null");
            }
            if (e.expr == null) {
                return o("k", "const", "type", "[I", "value", "null"); // a text entry in a call that is not translated
            }
            return e.expr;
        }

        Map<String, Object> assign(Local l, Map<String, Object> value, Long line) {
            return o("k", "assign", "local", l.name, "value", value, "line", line);
        }

        void push(E e) {
            stack.add(e);
        }

        E pop() {
            return stack.remove(stack.size() - 1);
        }

        // ---- L3: freshness

        /** Before an assignment to x: every entry above index {@code from} (and then every operand) that reads x is stored first. */
        void protect(Local x, int from, List<E> ops, Long line) {
            for (int j = from; j < stack.size(); j++) {
                E e = stack.get(j);
                if (e.reads.contains(x)) {
                    Local t = temp(e.type);
                    emit(assign(t, e.expr, line));
                    stack.set(j, loadE(t, e.type));
                }
            }
            if (ops != null) {
                for (int j = 0; j < ops.size(); j++) {
                    E e = ops.get(j);
                    if (e.reads.contains(x)) {
                        Local t = temp(e.type);
                        emit(assign(t, e.expr, line));
                        ops.set(j, loadE(t, e.type));
                    }
                }
            }
        }

        // ---- L13: depth

        E storeIfDeep(E e, Long line) {
            if (e.depth >= N) {
                Local t = temp(e.type);
                emit(assign(t, e.expr, line));
                return loadE(t, e.type);
            }
            return e;
        }

        E bin(String op, E l, E r, String type) {
            Set<Local> reads = new HashSet<>(l.reads);
            reads.addAll(r.reads);
            return new E(o("k", "binop", "op", op, "left", l.expr, "right", r.expr), type, reads, 1 + l.nodes + r.nodes, 1 + Math.max(l.depth, r.depth), null);
        }

        E un(String k, String op, E a, String type) {
            return new E(o("k", k, "op", op, "arg", a.expr), type, new HashSet<>(a.reads), 1 + a.nodes, 1 + a.depth, null);
        }

        // ---- the walk

        BlockLifter.Result run() {
            res.id = id;
            res.ret = retType.getDescriptor();
            // parameters first (2.5, step 1: base; then sanitize and make unique)
            int slot = 0;
            List<Object[]> copies = new ArrayList<>(); // {slot, param local name, descriptor}
            for (int pi = 0; pi < argTypes.length; pi++) {
                String d = argTypes[pi].getDescriptor();
                String base = "p" + pi;
                if (mn.localVariables != null) {
                    for (LocalVariableNode lv : mn.localVariables) {
                        if (lv.index == slot && code.position(lv.start) == 0) {
                            base = lv.name;
                            break;
                        }
                    }
                }
                String name = names.fresh(base);
                res.params.add(o("name", name, "type", d, "nullable", false, "unsigned", false));
                if (d.equals("Z") || d.equals("B") || d.equals("S") || d.equals("C")) {
                    copies.add(new Object[] {slot, name, d});
                } else {
                    locals.put(slotKey(slot, d), new Local(name, d, slotKey(slot, d)));
                }
                slot += argTypes[pi].getSize();
            }
            // firstStore: the lowest-offset store of each pair (slot, type)
            for (int i = 0; i < n; i++) {
                AbstractInsnNode in = code.insns[i];
                int op = in.getOpcode();
                if (op == ISTORE) {
                    firstStore.putIfAbsent(slotKey(((VarInsnNode) in).var, "I"), i);
                } else if (op == LSTORE) {
                    firstStore.putIfAbsent(slotKey(((VarInsnNode) in).var, "J"), i);
                } else if (op == ASTORE) {
                    int var = ((VarInsnNode) in).var;
                    Frame<BasicValue> f = fr(i);
                    String kd = kind(f.getStack(f.getStackSize() - 1));
                    if (isArr(kd)) {
                        firstStore.putIfAbsent(slotKey(var, kd), i);
                    } else if (kd.equals("null")) {
                        TreeSet<String> ts = arrays.get(var);
                        if (ts != null && ts.size() == 1) {
                            firstStore.putIfAbsent(slotKey(var, ts.first()), i);
                        }
                    }
                }
            }
            // blocks: numbering (L14)
            base = copies.isEmpty() ? 0 : 1;
            for (int b = 0; b < starts.length; b++) {
                blockId[starts[b]] = base + b;
            }
            if (!copies.isEmpty()) {
                BlockLifter.Block eb = new BlockLifter.Block();
                eb.id = 0;
                eb.first = 0;
                eb.last = -1;
                eb.offset = 0;
                res.blocks.add(eb);
                cur = eb;
                for (Object[] c : copies) {
                    int s = (Integer) c[0];
                    String pname = (String) c[1];
                    String d = (String) c[2];
                    String of = switch (d) {
                        case "Z" -> "ofBool";
                        case "B" -> "ofByte";
                        case "S" -> "ofShort";
                        default -> "ofChar";
                    };
                    Local t = newLocal(slotKey(s, "I"), pname, "I", true);
                    emit(assign(t, o("k", "conv", "op", of, "arg", o("k", "load", "place", o("k", "local", "name", pname))), null));
                }
                eb.term = new BlockLifter.Goto(base);
            }
            for (int b = 0; b < starts.length; b++) {
                liftBlock(b);
            }
            return res;
        }

        void liftBlock(int b) {
            int first = starts[b];
            int last = b + 1 < starts.length ? starts[b + 1] - 1 : n - 1;
            BlockLifter.Block blk = new BlockLifter.Block();
            blk.id = base + b;
            blk.first = first;
            blk.last = last;
            blk.offset = code.offset[first];
            res.blocks.add(blk);
            cur = blk;
            stack = new ArrayList<>();
            Frame<BasicValue> f0 = fr(first);
            for (int p = 0; p < f0.getStackSize(); p++) {
                String kd = kind(f0.getStack(p));
                if (kd.equals("null")) {
                    push(nullE());
                } else if (kd.equals("I") || kd.equals("J") || isArr(kd)) {
                    push(loadE(stackVar(p, kd), kd));
                } else {
                    throw new IllegalStateException(id + ": entry type " + kd + " at block " + blk.id);
                }
            }
            int i = first;
            while (i <= last) {
                i += step(i, last);
            }
            if (blk.term == null) {
                // goes on into the next block
                flush(new ArrayList<>(), last, successors(code, last));
                blk.term = new BlockLifter.Goto(blockId[last + 1]);
            }
        }

        // ---- L15: the flush

        void flush(List<E> ops, int last, List<Integer> succ) {
            Long line = lineOf(last);
            for (int i = 0; i < stack.size(); i++) {
                E e = stack.get(i);
                if (e.isNull()) {
                    String t = null;
                    for (int s : succ) {
                        String kd = kind(fr(s).getStack(i));
                        if (isArr(kd)) {
                            if (t != null && !t.equals(kd)) {
                                throw new IllegalStateException(id + ": two array types for a null in a flush");
                            }
                            t = kd;
                        }
                    }
                    if (t == null) {
                        continue;
                    }
                    Local sv = stackVar(i, t);
                    protect(sv, i + 1, ops, line);
                    emit(assign(sv, o("k", "const", "type", t, "value", "null"), line));
                } else {
                    if (e.load != null && e.load.key.equals("s" + i + ":" + e.type)) {
                        continue;
                    }
                    Local sv = stackVar(i, e.type);
                    protect(sv, i + 1, ops, line);
                    emit(assign(sv, e.expr, line));
                }
            }
        }

        // ---- one instruction; returns the number of instructions it consumed

        int step(int i, int last) {
            AbstractInsnNode in = code.insns[i];
            int op = in.getOpcode();
            Long line = lineOf(i);
            switch (op) {
                case NOP -> { }
                case ACONST_NULL -> push(nullE());
                case ICONST_M1, ICONST_0, ICONST_1, ICONST_2, ICONST_3, ICONST_4, ICONST_5 -> push(constE("I", Integer.toString(op - ICONST_0)));
                case LCONST_0, LCONST_1 -> push(constE("J", Integer.toString(op - LCONST_0)));
                case BIPUSH, SIPUSH -> push(constE("I", Integer.toString(((IntInsnNode) in).operand)));
                case LDC -> {
                    Object cst = ((LdcInsnNode) in).cst;
                    if (cst instanceof Integer v) {
                        push(constE("I", Integer.toString(v)));
                    } else if (cst instanceof Long v) {
                        push(constE("J", Long.toString(v)));
                    } else {
                        push(textE());
                    }
                }
                case ILOAD -> push(loadE(slotLocal(((VarInsnNode) in).var, "I"), "I"));
                case LLOAD -> push(loadE(slotLocal(((VarInsnNode) in).var, "J"), "J"));
                case ALOAD -> {
                    String kd = kind(fr(i).getLocal(((VarInsnNode) in).var));
                    if (kd.equals("null")) {
                        push(nullE());
                    } else {
                        push(loadE(slotLocal(((VarInsnNode) in).var, kd), kd));
                    }
                }
                case ISTORE, LSTORE -> {
                    String t = op == ISTORE ? "I" : "J";
                    E e = pop();
                    Local x = slotLocal(((VarInsnNode) in).var, t);
                    protect(x, 0, null, line);
                    emit(assign(x, e.expr, line));
                }
                case ASTORE -> astore(i, ((VarInsnNode) in).var, line);
                case IINC -> {
                    IincInsnNode ii = (IincInsnNode) in;
                    Local x = slotLocal(ii.var, "I");
                    protect(x, 0, null, line);
                    emit(assign(x, o("k", "binop", "op", "iadd", "left", loadExpr(x), "right", o("k", "const", "type", "I", "value", Integer.toString(ii.incr))), line));
                }
                case POP -> pop();
                case POP2 -> {
                    E t = pop();
                    if (t.words() == 1) {
                        pop();
                    }
                }
                case SWAP -> {
                    E a = pop();
                    E b = pop();
                    push(a);
                    push(b);
                }
                case DUP, DUP_X1, DUP_X2, DUP2, DUP2_X1, DUP2_X2 -> dup(op, line);
                case IADD, ISUB, IMUL, IAND, IOR, IXOR, ISHL, ISHR, IUSHR -> binary(op, "I", false, line);
                case LADD, LSUB, LMUL, LAND, LOR, LXOR, LSHL, LSHR, LUSHR -> binary(op, "J", false, line);
                case IDIV, IREM -> binary(op, "I", true, line);
                case LDIV, LREM -> binary(op, "J", true, line);
                case LCMP -> binary(op, "I", false, line);
                case INEG -> unary(op, "unop", "I", line);
                case LNEG -> unary(op, "unop", "J", line);
                case I2L -> unary(op, "conv", "J", line);
                case L2I, I2B, I2S, I2C -> unary(op, "conv", "I", line);
                case IALOAD, LALOAD, AALOAD, BALOAD, CALOAD, SALOAD -> arrayRead(op, line);
                case IASTORE, LASTORE, AASTORE, BASTORE, CASTORE, SASTORE -> arrayWrite(op, line);
                case ARRAYLENGTH -> {
                    E a = pop();
                    Local al = arrayLocal(a, "[I", line);
                    emit(o("k", "check.nonnull", "place", place(al), "line", line));
                    push(new E(o("k", "alen", "array", place(al)), "I", new HashSet<>(Set.of(al)), 1, 1, null));
                }
                case NEWARRAY -> {
                    String t = switch (((IntInsnNode) in).operand) {
                        case T_BOOLEAN -> "[Z";
                        case T_CHAR -> "[C";
                        case T_BYTE -> "[B";
                        case T_SHORT -> "[S";
                        case T_INT -> "[I";
                        case T_LONG -> "[J";
                        default -> throw new IllegalStateException("float array");
                    };
                    newarray(t, line);
                }
                case MULTIANEWARRAY -> {
                    MultiANewArrayInsnNode mm = (MultiANewArrayInsnNode) in;
                    if (mm.dims == 1) {
                        newarray(mm.desc, line);
                    } else {
                        E[] cs = new E[mm.dims];
                        for (int k = mm.dims - 1; k >= 0; k--) {
                            cs[k] = pop();
                        }
                        for (int k = 0; k < cs.length; k++) {
                            cs[k] = storeIfDeep(cs[k], line);
                        }
                        List<Object> lengths = new ArrayList<>();
                        for (E c : cs) {
                            emit(o("k", "check.newsize", "length", c.expr, "line", line));
                            lengths.add(c.expr);
                        }
                        Local t = temp(mm.desc);
                        emit(assign(t, o("k", "multianewarray", "type", mm.desc, "lengths", lengths), line));
                        push(loadE(t, mm.desc));
                    }
                }
                case INVOKESTATIC -> {
                    return invoke(i, last, (MethodInsnNode) in, line);
                }
                case IRETURN -> {
                    E v = pop();
                    String conv = switch (retType.getDescriptor()) {
                        case "Z" -> "toBool";
                        case "B" -> "toByte";
                        case "S" -> "toShort";
                        case "C" -> "toChar";
                        default -> null;
                    };
                    Map<String, Object> value;
                    if (conv != null) {
                        v = storeIfDeep(v, line);
                        value = o("k", "conv", "op", conv, "arg", v.expr);
                    } else {
                        value = v.expr;
                    }
                    emit(o("k", "return", "value", value, "line", line));
                    cur.term = new BlockLifter.Exit();
                }
                case LRETURN -> {
                    E v = pop();
                    emit(o("k", "return", "value", v.expr, "line", line));
                    cur.term = new BlockLifter.Exit();
                }
                case ARETURN -> {
                    E v = pop();
                    emit(o("k", "return", "value", ex(v, retType.getDescriptor()), "line", line));
                    cur.term = new BlockLifter.Exit();
                }
                case RETURN -> {
                    emit(o("k", "return", "line", line));
                    cur.term = new BlockLifter.Exit();
                }
                case GOTO -> {
                    flush(new ArrayList<>(), i, successors(code, i));
                    cur.term = new BlockLifter.Goto(blockId[code.position(((JumpInsnNode) in).label)]);
                }
                case IFEQ, IFNE, IFLT, IFGE, IFGT, IFLE, IF_ICMPEQ, IF_ICMPNE, IF_ICMPLT, IF_ICMPGE, IF_ICMPGT, IF_ICMPLE -> {
                    List<E> ops = new ArrayList<>();
                    if (op >= IF_ICMPEQ) {
                        E b = pop();
                        E a = pop();
                        ops.add(a);
                        ops.add(b);
                    } else {
                        ops.add(pop());
                        ops.add(constE("I", "0"));
                    }
                    ops.set(0, storeIfDeep(ops.get(0), line));
                    ops.set(1, storeIfDeep(ops.get(1), line));
                    flush(ops, i, successors(code, i));
                    String name = mnemonic(op);
                    String cmp = "icmp" + name.substring(name.length() - 2);
                    Map<String, Object> cond = o("k", "cmp", "op", cmp, "left", ops.get(0).expr, "right", ops.get(1).expr);
                    cur.term = new BlockLifter.Branch(cond, blockId[code.position(((JumpInsnNode) in).label)], blockId[i + 1], line);
                }
                case IFNULL, IFNONNULL -> {
                    List<E> ops = new ArrayList<>();
                    ops.add(pop());
                    flush(ops, i, successors(code, i));
                    Map<String, Object> cond = o("k", "nullcmp", "op", op == IFNULL ? "isnull" : "notnull", "arg", ex(ops.get(0), "[I"));
                    cur.term = new BlockLifter.Branch(cond, blockId[code.position(((JumpInsnNode) in).label)], blockId[i + 1], line);
                }
                case TABLESWITCH, LOOKUPSWITCH -> {
                    List<E> ops = new ArrayList<>();
                    ops.add(pop());
                    flush(ops, i, successors(code, i));
                    List<Integer> keys = new ArrayList<>();
                    List<Integer> targets = new ArrayList<>();
                    int dflt;
                    if (in instanceof TableSwitchInsnNode ts) {
                        for (int k = ts.min; k <= ts.max; k++) {
                            keys.add(k);
                            targets.add(blockId[code.position(ts.labels.get(k - ts.min))]);
                        }
                        dflt = blockId[code.position(ts.dflt)];
                    } else {
                        LookupSwitchInsnNode ls = (LookupSwitchInsnNode) in;
                        List<Integer> idx = new ArrayList<>();
                        for (int k = 0; k < ls.keys.size(); k++) {
                            idx.add(k);
                        }
                        idx.sort((x, y) -> Integer.compare(ls.keys.get(x), ls.keys.get(y)));
                        for (int k : idx) {
                            keys.add(ls.keys.get(k));
                            targets.add(blockId[code.position(ls.labels.get(k))]);
                        }
                        dflt = blockId[code.position(ls.dflt)];
                    }
                    cur.term = new BlockLifter.Switch(ex(ops.get(0), "I"), keys, targets, dflt, line);
                }
                default -> throw new IllegalStateException(id + ": no rule for " + mnemonic(op));
            }
            return 1;
        }

        void astore(int i, int var, Long line) {
            E e = pop();
            String t;
            Map<String, Object> value;
            if (e.isNull()) {
                TreeSet<String> ts = arrays.get(var);
                if (ts == null || ts.isEmpty()) {
                    return; // no local would be read (L22)
                }
                if (ts.size() > 1) {
                    throw new IllegalStateException(id + ": null into a slot of two array types");
                }
                t = ts.first();
                value = o("k", "const", "type", t, "value", "null");
            } else if (isArr(e.type)) {
                t = e.type;
                value = e.expr;
            } else {
                return; // another reference: nothing the IR can hold
            }
            Local x = slotLocal(var, t);
            protect(x, 0, null, line);
            emit(assign(x, value, line));
        }

        // ---- L2: the stack instructions

        E copy(E e) {
            if (e.expr == null) {
                return new E(null, e.type, new HashSet<>(), e.nodes, e.depth, null);
            }
            return new E(copyTree(e.expr), e.type, new HashSet<>(e.reads), e.nodes, e.depth, e.load);
        }

        /** L3, last paragraph: an entry of more than 256 nodes is stored before it is copied. */
        void bigToTemp(int idx, Long line) {
            E e = stack.get(idx);
            if (e.nodes > MAX_COPY) {
                Local t = temp(e.type);
                emit(assign(t, e.expr, line));
                stack.set(idx, loadE(t, e.type));
            }
        }

        void dup(int op, Long line) {
            int sz = stack.size();
            E v1 = stack.get(sz - 1);
            // the entries that the instruction copies, bottom to top
            switch (op) {
                case DUP, DUP_X1, DUP_X2 -> bigToTemp(sz - 1, line);
                default -> {
                    if (v1.words() == 2) {
                        bigToTemp(sz - 1, line);
                    } else {
                        bigToTemp(sz - 2, line);
                        bigToTemp(sz - 1, line);
                    }
                }
            }
            switch (op) {
                case DUP -> push(copy(stack.get(stack.size() - 1)));
                case DUP_X1 -> {
                    E a = pop();
                    E b = pop();
                    push(copy(a));
                    push(b);
                    push(a);
                }
                case DUP_X2 -> {
                    E a = pop();
                    E b = pop();
                    if (b.words() == 2) {
                        push(copy(a));
                        push(b);
                        push(a);
                    } else {
                        E c = pop();
                        push(copy(a));
                        push(c);
                        push(b);
                        push(a);
                    }
                }
                case DUP2 -> {
                    E a = pop();
                    if (a.words() == 2) {
                        push(a);
                        push(copy(a));
                    } else {
                        E b = pop();
                        push(b);
                        push(a);
                        push(copy(b));
                        push(copy(a));
                    }
                }
                case DUP2_X1 -> {
                    E a = pop();
                    if (a.words() == 2) {
                        E b = pop();
                        push(copy(a));
                        push(b);
                        push(a);
                    } else {
                        E b = pop();
                        E c = pop();
                        push(copy(b));
                        push(copy(a));
                        push(c);
                        push(b);
                        push(a);
                    }
                }
                case DUP2_X2 -> {
                    E a = pop();
                    if (a.words() == 2) {
                        E b = pop();
                        if (b.words() == 2) {
                            push(copy(a));
                            push(b);
                            push(a);
                        } else {
                            E c = pop();
                            push(copy(a));
                            push(c);
                            push(b);
                            push(a);
                        }
                    } else {
                        E b = pop();
                        E c = pop();
                        if (c.words() == 2) {
                            push(copy(b));
                            push(copy(a));
                            push(c);
                            push(b);
                            push(a);
                        } else {
                            E d = pop();
                            push(copy(b));
                            push(copy(a));
                            push(d);
                            push(c);
                            push(b);
                            push(a);
                        }
                    }
                }
                default -> throw new IllegalStateException();
            }
        }

        // ---- arithmetic (L4, L13)

        void binary(int op, String type, boolean div, Long line) {
            E r = pop();
            E l = pop();
            l = storeIfDeep(l, line);
            r = storeIfDeep(r, line);
            if (div) {
                emit(o("k", "check.divisor", "divisor", r.expr, "line", line));
            }
            push(bin(mnemonic(op), l, r, type));
        }

        void unary(int op, String k, String type, Long line) {
            E a = pop();
            a = storeIfDeep(a, line);
            push(un(k, mnemonic(op), a, type));
        }

        // ---- arrays (L22 to L26)

        /** The local of an array entry; a null entry first gets a temporary that holds the constant (L22). */
        Local arrayLocal(E a, String nullType, Long line) {
            if (a.isNull()) {
                Local t = temp(nullType);
                emit(assign(t, o("k", "const", "type", nullType, "value", "null"), line));
                return t;
            }
            if (a.load == null) {
                throw new IllegalStateException(id + ": an array entry that is not a load");
            }
            return a.load;
        }

        static String access(String arrayType) {
            String el = arrayType.substring(1);
            if (el.equals("J")) {
                return "J";
            }
            if (el.startsWith("[")) {
                return el;
            }
            return "I";
        }

        void arrayRead(int op, Long line) {
            E idx = pop();
            E arr = pop();
            idx = storeIfDeep(idx, line);
            String nullType = switch (op) {
                case IALOAD -> "[I";
                case LALOAD -> "[J";
                case BALOAD -> "[B";
                case CALOAD -> "[C";
                case SALOAD -> "[S";
                default -> arr.isNull() ? null : "[I";
            };
            if (nullType == null) {
                throw new IllegalStateException(id + ": aaload of a null");
            }
            Local a = arrayLocal(arr, nullType, line);
            emit(o("k", "check.nonnull", "place", place(a), "line", line));
            emit(o("k", "check.index", "array", place(a), "index", idx.expr, "line", line));
            String t = access(a.type);
            Local tmp = temp(t);
            emit(assign(tmp, o("k", "load", "place", o("k", "elem", "array", place(a), "index", idx.expr)), line));
            push(loadE(tmp, t));
        }

        void arrayWrite(int op, Long line) {
            E v = pop();
            E idx = pop();
            E arr = pop();
            String nullType = switch (op) {
                case IASTORE -> "[I";
                case LASTORE -> "[J";
                case BASTORE -> "[B";
                case CASTORE -> "[C";
                case SASTORE -> "[S";
                default -> arr.isNull() ? null : "[I";
            };
            if (nullType == null) {
                throw new IllegalStateException(id + ": aastore into a null");
            }
            Local a = arrayLocal(arr, nullType, line);
            emit(o("k", "check.nonnull", "place", place(a), "line", line));
            emit(o("k", "check.index", "array", place(a), "index", idx.expr, "line", line));
            Map<String, Object> value = ex(v, a.type.substring(1));
            emit(o("k", "store", "place", o("k", "elem", "array", place(a), "index", idx.expr), "value", value, "line", line));
        }

        void newarray(String type, Long line) {
            E c = pop();
            c = storeIfDeep(c, line);
            emit(o("k", "check.newsize", "length", c.expr, "line", line));
            Local t = temp(type);
            emit(assign(t, o("k", "newarray", "type", type, "length", c.expr), line));
            push(loadE(t, type));
        }

        // ---- L19 and L29: static calls

        String entryType(Type t) {
            return switch (t.getSort()) {
                case Type.BOOLEAN, Type.BYTE, Type.SHORT, Type.CHAR, Type.INT -> "I";
                case Type.LONG -> "J";
                case Type.FLOAT -> "F";
                case Type.DOUBLE -> "D";
                case Type.ARRAY -> RefAnalysis.primitiveArray(t.getDescriptor()) ? t.getDescriptor() : "other";
                default -> "other";
            };
        }

        int invoke(int i, int last, MethodInsnNode mi, Long line) {
            if (isIntrinsic(mi)) {
                if (!mi.name.equals("checkNotNull")) {
                    pop(); // the text entry
                }
                E a = pop();
                Local al = arrayLocal(a, "[I", line);
                emit(o("k", "check.nonnull", "place", place(al), "line", line));
                return 1;
            }
            Type[] ps = Type.getArgumentTypes(mi.desc);
            E[] args = new E[ps.length];
            for (int k = ps.length - 1; k >= 0; k--) {
                args[k] = pop();
            }
            for (int k = 0; k < args.length; k++) {
                args[k] = storeIfDeep(args[k], line);
            }
            List<Object> as = new ArrayList<>();
            for (E a : args) {
                as.add(ex(a, "[I"));
            }
            Type r = Type.getReturnType(mi.desc);
            if (r.getSort() == Type.VOID) {
                emit(o("k", "call", "target", calleeId(mi), "args", as, "line", line));
                return 1;
            }
            String rt = entryType(r);
            int words = rt.equals("J") || rt.equals("D") ? 2 : 1;
            boolean sameBlock = i + 1 < n && !lead[i + 1];
            if (sameBlock && ((code.insns[i + 1].getOpcode() == POP && words == 1) || (code.insns[i + 1].getOpcode() == POP2 && words == 2))) {
                emit(o("k", "call", "target", calleeId(mi), "args", as, "line", line));
                return 2;
            }
            Local t = temp(rt);
            emit(assign(t, o("k", "call", "target", calleeId(mi), "args", as), line));
            push(loadE(t, rt));
            return 1;
        }
    }
}
