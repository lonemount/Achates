import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LineNumberNode;
import org.objectweb.asm.tree.LocalVariableNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.BasicVerifier;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.util.Printer;

/**
 * Reviewer's second lifter and structurer (M2-T1a review): docs/ir-spec.md sections 2.1 to 2.5, 6 (L1 to L20), 7 (with 7.1)
 * and 13, written from the text alone, for the int/long/boolean code of M2 with branches, switches, loops and static calls.
 * {@link #lift} gives the document (as the maps Spec2's canonical writer takes) for a set of entries of compiled classes.
 * Review evidence, not a tool: where this and the lifter's or the structurer's output differ, one of the two misreads the
 * spec, and the review says which. The M1-S1 reviewer's Relift (straight-line code) is the model for L1 to L13.
 */
public final class Relift2 {
    // ------------------------------------------------------------------ trees
    sealed interface E permits Const, Load, Un, Bin, Conv {}
    record Const(String type, String value) implements E {}
    record Load(String name) implements E {}
    record Un(String op, E arg) implements E {}
    record Bin(String op, E left, E right) implements E {}
    record Conv(String op, E arg) implements E {}

    record Reason(String code, String detail, Integer at, Integer line) {}
    record CallSite(String target, boolean idFits, int at, Integer line) {}

    /** The lifter's result for the entries: method records in id order (2.1, UTF-8 bytes). */
    /** Whether {@link #lift} reads E2 (from M5-T2c); off for the section-11 examples, which section 0 calls M2's extraction. */
    static boolean E2 = true;

    /**
     * E2 of docs/ir-spec.md 7.2 for a scalar row (Spec2.E2_SCALAR), read from the text (M5-T2c reviewer step): the call's target has no
     * record of the run, its id is string-equal to an admitted row, and the instruction names a Methodref, not an InterfaceMethodref
     * (L19 (a)); the rows are public members of public classes and have no narrow parameter, so (b) to (d) hold.
     */
    boolean e2(CallSite c, Set<String> recorded) {
        if (!E2 || recorded.contains(c.target()) || !Spec2.e2Row(c.target())) return false;   // M6-F1b reviewer step: M6's J rows, K's on a platform owner (KU2)
        for (AbstractInsnNode n : insns) if (n instanceof MethodInsnNode mi && n.getOpcode() == Opcodes.INVOKESTATIC && at.get(n) == c.at()) return !mi.itf;
        throw new IllegalStateException(id + ": no invokestatic at " + c.at());
    }

    public static Map<String, Object> lift(Map<String, byte[]> classes, List<String> ids, String compiler) {
        Map<String, Relift2> ms = new LinkedHashMap<>();
        for (String id : ids) {
            Relift2 r = new Relift2(classes, id, compiler);
            r.run();
            ms.put(id, r);
        }
        // 7.1: M* is the largest subset of S0 all of whose callees are in it, or (since M5-T2c) link to an admitted scalar JDK row by
        // E2 (7.2: no record of that id, a Methodref; the M5-T2c reviewer step)
        Set<String> good = new HashSet<>();
        for (Relift2 r : ms.values()) if (r.reasons.isEmpty()) good.add(r.id);
        boolean changed = true;
        while (changed) {
            changed = false;
            for (String id : new ArrayList<>(good)) {
                for (CallSite c : ms.get(id).calls) if (!good.contains(c.target()) && !ms.get(id).e2(c, ms.keySet())) { good.remove(id); changed = true; break; }
            }
        }
        List<Map<String, Object>> methods = new ArrayList<>();
        for (Relift2 r : ms.values()) {
            if (good.contains(r.id)) methods.add(r.record());
            else {
                List<Reason> rs = new ArrayList<>(r.reasons);
                for (CallSite c : r.calls) if (c.idFits() && !good.contains(c.target()) && !r.e2(c, ms.keySet())) rs.add(new Reason("UNKNOWN_EXTERNAL", c.target(), c.at(), c.line()));
                methods.add(r.refusedRecord(rs));
            }
        }
        methods.sort((a, b) -> compareUtf8((String) a.get("id"), (String) b.get("id")));
        Map<String, Object> doc = new LinkedHashMap<>();
        doc.put("schema", "achates-ir/0.1");
        doc.put("methods", methods);
        return doc;
    }

    static int compareUtf8(String a, String b) {
        return Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
    }

    // ------------------------------------------------------------------ one method

    final Map<String, byte[]> classes;
    final String id, compiler;
    final ClassNode cn;
    final MethodNode mn;
    final Map<Integer, LocalVariableNode[]> lvtBySlot = new HashMap<>();
    final Set<String> taken = new HashSet<>();
    final Map<String, String> typeOfLocal = new HashMap<>();
    final Map<Long, String> slotLocal = new HashMap<>();     // (slot, type) -> IR local
    final Map<Long, String> stackVar = new HashMap<>();      // (position, type) -> stack variable
    final List<Map<String, Object>> params = new ArrayList<>();
    final List<Map<String, Object>> locals = new ArrayList<>();   // in the order of creation (L11); reordered by 13.7
    final List<Reason> reasons = new ArrayList<>();
    final List<CallSite> calls = new ArrayList<>();
    Map<AbstractInsnNode, Integer> at, lines;
    AbstractInsnNode[] insns;          // opcode instructions in order
    Map<AbstractInsnNode, Integer> index = new HashMap<>();
    Frame<BasicValue>[] frames;        // per instruction index (ASM's analysis)
    boolean retZ;
    int temps = 0;
    // the current block's state
    List<Map<String, Object>> out;
    List<E> stack = new ArrayList<>();
    Integer line;
    // the block form
    List<Block> blocks = new ArrayList<>();
    List<Map<String, Object>> body;
    List<List<Map<String, Object>>> outlines;

    Relift2(Map<String, byte[]> classes, String id, String compiler) {
        this.classes = classes;
        this.id = id;
        this.compiler = compiler;
        String cls = id.substring(0, id.indexOf('#')).replace('.', '/');
        String rest = id.substring(id.indexOf('#') + 1);
        String name = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
        byte[] bytes = classes.get(cls);
        if (bytes == null) throw new IllegalStateException(id + ": no class " + cls);
        cn = new ClassNode();
        new ClassReader(bytes).accept(cn, 0);
        mn = cn.methods.stream().filter(x -> x.name.equals(name) && x.desc.equals(desc)).findFirst().orElseThrow(() -> new IllegalStateException(id + ": no such method"));
        if (mn.localVariables != null) for (LocalVariableNode v : mn.localVariables) {
            lvtBySlot.merge(v.index, new LocalVariableNode[] {v}, (o, n) -> { LocalVariableNode[] r = Arrays.copyOf(o, o.length + 1); r[o.length] = n[0]; return r; });
        }
    }

    void run() {
        at = offsets();
        lines = lineTable();
        List<AbstractInsnNode> list = new ArrayList<>();
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() >= 0) { index.put(n, list.size()); list.add(n); }
        insns = list.toArray(new AbstractInsnNode[0]);
        scan();                                    // step 1
        if (reasons.isEmpty()) unreachable();      // step 2
        if (reasons.isEmpty()) {                   // step 3
            try {
                translate();
                Structurer st = new Structurer(this);
                body = st.build();
                outlines = st.outline(body);
                st.number(body, outlines);
            } catch (Irreducible ir) {
                reasons.add(new Reason("IRREDUCIBLE_CFG", null, ir.at, ir.at < 0 ? null : lines.get(insnAt(ir.at))));
            } catch (BadEntry be) {
                reasons.addAll(be.reasons);
            }
        }
        sortReasons(reasons);
    }

    AbstractInsnNode insnAt(int offset) {
        for (AbstractInsnNode n : insns) if (at.get(n) == offset) return n;
        throw new IllegalStateException("no instruction at " + offset);
    }

    Map<String, Object> record() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", id);
        m.put("compiler", compiler);
        m.put("params", params);
        Map<String, Object> ret = new LinkedHashMap<>();
        ret.put("type", Type.getReturnType(mn.desc).getDescriptor());
        ret.put("nullable", Boolean.FALSE);
        ret.put("unsigned", Boolean.FALSE);
        m.put("ret", ret);
        // 13.7: locals in the order of the text (V-LOC-1)
        List<String> order = new ArrayList<>();
        textOrder(body, order);
        for (List<Map<String, Object>> o : outlines) textOrder(o, order);
        Map<String, Map<String, Object>> byName = new HashMap<>();
        for (Map<String, Object> l : locals) byName.put((String) l.get("name"), l);
        List<Map<String, Object>> sorted = new ArrayList<>();
        for (String n : order) if (byName.containsKey(n)) sorted.add(byName.remove(n));
        if (!byName.isEmpty()) throw new IllegalStateException(id + ": locals never assigned: " + byName.keySet());
        m.put("locals", sorted);
        m.put("body", body);
        if (!outlines.isEmpty()) {
            List<Object> outs = new ArrayList<>();
            for (int i = 0; i < outlines.size(); i++) {
                Map<String, Object> o = new LinkedHashMap<>();
                o.put("id", (long) i);
                o.put("body", outlines.get(i));
                outs.add(o);
            }
            m.put("outlines", outs);
        }
        return m;
    }

    static void textOrder(List<Map<String, Object>> arr, List<String> acc) {
        for (Map<String, Object> s : arr) {
            if (s.get("k").equals("assign")) { String l = (String) s.get("local"); if (!acc.contains(l)) acc.add(l); }
            for (List<Map<String, Object>> c : children(s)) textOrder(c, acc);
        }
    }

    Map<String, Object> refusedRecord(List<Reason> rs) {
        // a set, ordered by section 7
        List<Reason> set = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        for (Reason r : rs) if (seen.add(r.code() + "\0" + r.detail() + "\0" + r.at())) set.add(r);
        sortReasons(set);
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", id);
        m.put("compiler", compiler);
        List<Object> list = new ArrayList<>();
        for (Reason r : set) {
            Map<String, Object> x = new LinkedHashMap<>();
            x.put("code", r.code());
            if (r.detail() != null) x.put("detail", r.detail());
            if (r.at() != null) x.put("at", (long) r.at());
            if (r.line() != null) x.put("line", (long) r.line());
            list.add(x);
        }
        m.put("refused", list);
        return m;
    }

    static void sortReasons(List<Reason> rs) {
        rs.sort((x, y) -> {
            if ((x.at() == null) != (y.at() == null)) return x.at() == null ? -1 : 1;
            if (x.at() != null && !x.at().equals(y.at())) return Integer.compare(x.at(), y.at());
            int c = compareUtf8(x.code(), y.code());
            if (c != 0) return c;
            if ((x.detail() == null) != (y.detail() == null)) return x.detail() == null ? -1 : 1;
            return x.detail() == null ? 0 : compareUtf8(x.detail(), y.detail());
        });
    }

    // ------------------------------------------------------------------ section 7, steps 1 and 2

    static final Set<Integer> FLOAT_KIND = new HashSet<>(Arrays.asList(
            Opcodes.FCONST_0, Opcodes.FCONST_1, Opcodes.FCONST_2, Opcodes.DCONST_0, Opcodes.DCONST_1,
            Opcodes.FLOAD, Opcodes.DLOAD, Opcodes.FSTORE, Opcodes.DSTORE, Opcodes.FALOAD, Opcodes.DALOAD, Opcodes.FASTORE, Opcodes.DASTORE,
            Opcodes.FADD, Opcodes.DADD, Opcodes.FSUB, Opcodes.DSUB, Opcodes.FMUL, Opcodes.DMUL, Opcodes.FDIV, Opcodes.DDIV, Opcodes.FREM, Opcodes.DREM,
            Opcodes.FNEG, Opcodes.DNEG, Opcodes.I2F, Opcodes.I2D, Opcodes.L2F, Opcodes.L2D, Opcodes.F2I, Opcodes.F2L, Opcodes.F2D, Opcodes.D2I,
            Opcodes.D2L, Opcodes.D2F, Opcodes.FCMPL, Opcodes.FCMPG, Opcodes.DCMPL, Opcodes.DCMPG, Opcodes.FRETURN, Opcodes.DRETURN));
    static final Set<Integer> TRANSLATED = new HashSet<>(Arrays.asList(
            Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5,
            Opcodes.BIPUSH, Opcodes.SIPUSH, Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ISTORE, Opcodes.LSTORE,
            Opcodes.IINC, Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IDIV, Opcodes.IREM, Opcodes.IAND, Opcodes.IOR, Opcodes.IXOR,
            Opcodes.ISHL, Opcodes.ISHR, Opcodes.IUSHR, Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LAND,
            Opcodes.LOR, Opcodes.LXOR, Opcodes.LSHL, Opcodes.LSHR, Opcodes.LUSHR, Opcodes.INEG, Opcodes.LNEG, Opcodes.I2L, Opcodes.L2I,
            Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2, Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
            Opcodes.IRETURN, Opcodes.LRETURN,
            Opcodes.NOP, // M2-T2b (L21): no statement, no entry; an instruction like any other for the cut, the offsets and the lines
            // M2 (section 6's table, L14 to L20)
            Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
            Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE,
            Opcodes.LCMP, Opcodes.GOTO, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH, Opcodes.INVOKESTATIC));

    static String mnemonic(AbstractInsnNode n) { return Printer.OPCODES[n.getOpcode()].toLowerCase(java.util.Locale.ROOT); }

    void add(Reason r) {
        for (Reason x : reasons) if (x.code().equals(r.code()) && java.util.Objects.equals(x.detail(), r.detail()) && java.util.Objects.equals(x.at(), r.at())) return;
        reasons.add(r);
    }

    void scan() {
        List<Type> types = new ArrayList<>(Arrays.asList(Type.getArgumentTypes(mn.desc)));
        types.add(Type.getReturnType(mn.desc));
        for (Type t : types) {
            String d = t.getDescriptor();
            if (d.equals("F") || d.equals("D")) add(new Reason("FLOAT", d, null, null));
            else if (!d.equals("Z") && !d.equals("I") && !d.equals("J")) add(new Reason("UNSUPPORTED_TYPE", d, null, null));
        }
        if ((mn.access & Opcodes.ACC_STATIC) == 0) add(new Reason("UNSUPPORTED_TYPE", "L" + cn.name + ";", null, null));
        if ((mn.access & Opcodes.ACC_SYNCHRONIZED) != 0) add(new Reason("MONITOR", null, null, null));
        if (mn.tryCatchBlocks != null && !mn.tryCatchBlocks.isEmpty()) {
            LabelNode h = mn.tryCatchBlocks.get(0).handler;
            AbstractInsnNode hi = next(h);
            add(new Reason("EXCEPTION_HANDLER", null, at.get(hi), lines.get(hi)));
        }
        for (AbstractInsnNode n : insns) {
            int op = n.getOpcode();
            Integer a = at.get(n), l = lines.get(n);
            if (op == Opcodes.MONITORENTER || op == Opcodes.MONITOREXIT) add(new Reason("MONITOR", null, a, l));
            else if (op == Opcodes.INVOKEDYNAMIC) add(new Reason("INVOKEDYNAMIC", null, a, l));
            else if (FLOAT_KIND.contains(op)) add(new Reason("FLOAT", mnemonic(n), a, l));
            else if (op == Opcodes.LDC) {
                Object c = ((LdcInsnNode) n).cst;
                if (c instanceof Float || c instanceof Double) add(new Reason("FLOAT", "ldc", a, l));
                else if (!(c instanceof Integer) && !(c instanceof Long)) add(new Reason("UNSUPPORTED_INSN", "ldc", a, l));
            } else if (op == Opcodes.INVOKESTATIC) {
                MethodInsnNode mi = (MethodInsnNode) n;
                String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
                boolean fits = Spec2.Validator.idFits(target);
                boolean zParam = Arrays.stream(Type.getArgumentTypes(mi.desc)).anyMatch(t -> t.getDescriptor().equals("Z"));
                if (!fits || zParam) add(new Reason("UNSUPPORTED_INSN", "invokestatic", a, l));
                calls.add(new CallSite(target, fits, a, l));
            } else if (!TRANSLATED.contains(op)) add(new Reason("UNSUPPORTED_INSN", mnemonic(n), a, l));
        }
    }

    /** The first opcode instruction at or after a label. */
    static AbstractInsnNode next(AbstractInsnNode n) {
        while (n != null && n.getOpcode() < 0) n = n.getNext();
        return n;
    }

    List<AbstractInsnNode> successors(AbstractInsnNode n) {
        List<AbstractInsnNode> s = new ArrayList<>();
        int op = n.getOpcode();
        if (n instanceof JumpInsnNode j) { s.add(next(j.label)); if (op != Opcodes.GOTO && op != Opcodes.JSR) s.add(next(n.getNext())); }
        else if (n instanceof TableSwitchInsnNode t) { s.add(next(t.dflt)); for (LabelNode l : t.labels) s.add(next(l)); }
        else if (n instanceof LookupSwitchInsnNode t) { s.add(next(t.dflt)); for (LabelNode l : t.labels) s.add(next(l)); }
        else if (op == Opcodes.IRETURN || op == Opcodes.LRETURN || op == Opcodes.RETURN || op == Opcodes.ARETURN || op == Opcodes.ATHROW) { }
        else { AbstractInsnNode nx = next(n.getNext()); if (nx != null) s.add(nx); }
        return s;
    }

    void unreachable() {
        Set<AbstractInsnNode> seen = new HashSet<>();
        ArrayDeque<AbstractInsnNode> work = new ArrayDeque<>();
        if (insns.length == 0) return;
        work.push(insns[0]);
        while (!work.isEmpty()) {
            AbstractInsnNode n = work.pop();
            if (n == null || !seen.add(n)) continue;
            for (AbstractInsnNode s : successors(n)) work.push(s);
        }
        for (AbstractInsnNode n : insns) if (!seen.contains(n)) { add(new Reason("UNSUPPORTED_INSN", mnemonic(n), at.get(n), lines.get(n))); return; }
    }

    /** L10: the line of each instruction (the last LineNumberNode before it; 0 is no line). */
    Map<AbstractInsnNode, Integer> lineTable() {
        Map<AbstractInsnNode, Integer> m = new HashMap<>();
        Integer cur = null;
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) {
            if (n instanceof LineNumberNode ln) cur = ln.line == 0 ? null : ln.line;
            else if (n.getOpcode() >= 0 && cur != null) m.put(n, cur);
        }
        return m;
    }

    /** Bytecode offsets by instruction size (A4). Short forms as javac and ASM write them. */
    Map<AbstractInsnNode, Integer> offsets() {
        Map<AbstractInsnNode, Integer> m = new HashMap<>();
        int off = 0;
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) {
            m.put(n, off);
            off += size(n, off);
        }
        return m;
    }

    static int size(AbstractInsnNode n, int offset) {
        return switch (n) {
            case LabelNode l -> 0;
            case LineNumberNode l -> 0;
            case FrameNode f -> 0;
            case InsnNode i -> 1;
            case IntInsnNode i -> i.getOpcode() == Opcodes.SIPUSH ? 3 : 2;
            case VarInsnNode v -> v.getOpcode() == Opcodes.RET ? (v.var > 255 ? 4 : 2) : v.var <= 3 ? 1 : v.var > 255 ? 4 : 2;
            case TypeInsnNode t -> 3;
            case FieldInsnNode f -> 3;
            case MethodInsnNode mi -> mi.getOpcode() == Opcodes.INVOKEINTERFACE ? 5 : 3;
            case InvokeDynamicInsnNode d -> 5;
            case JumpInsnNode j -> 3;
            case LdcInsnNode l -> l.cst instanceof Long || l.cst instanceof Double ? 3 : 2;
            case IincInsnNode i -> i.var > 255 || i.incr < -128 || i.incr > 127 ? 6 : 3;
            case TableSwitchInsnNode t -> 1 + (3 - offset % 4) + 12 + 4 * (t.max - t.min + 1);
            case LookupSwitchInsnNode l -> 1 + (3 - offset % 4) + 8 + 8 * l.keys.size();
            case MultiANewArrayInsnNode a -> 4;
            default -> throw new IllegalStateException("instruction kind " + n.getClass());
        };
    }

    // ------------------------------------------------------------------ the block form (L14 to L20)

    static final class Irreducible extends Exception {
        final int at;
        Irreducible(int at) { super("IRREDUCIBLE_CFG at " + at, null, false, false); this.at = at; }
    }

    static final class BadEntry extends Exception {
        final List<Reason> reasons;
        BadEntry(Reason r) { this(List.of(r)); }
        BadEntry(List<Reason> rs) { super(rs.toString(), null, false, false); reasons = rs; }
    }

    sealed interface Term permits Exit, Goto, Branch, Switch {}
    record Exit() implements Term {}
    record Goto(int target) implements Term {}
    record Branch(Map<String, Object> cond, int taken, int fall, Integer line) implements Term {}
    record Switch(Map<String, Object> selector, int[] keys, int[] targets, int dflt, Integer line) implements Term {}

    static final class Block {
        int id;
        int offset = -1;                       // -1: the entry block of L14
        int first, last;                       // instruction indices (unused for the entry block)
        List<Map<String, Object>> stmts = new ArrayList<>();
        Term term;
    }

    void translate() throws BadEntry {
        Type[] ps = Type.getArgumentTypes(mn.desc);
        retZ = Type.getReturnType(mn.desc).getDescriptor().equals("Z");
        try {
            Analyzer<BasicValue> an = new Analyzer<>(new BasicVerifier());
            Frame<BasicValue>[] fs = an.analyze(cn.name, mn);
            frames = new Frame[insns.length];
            for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() >= 0) frames[index.get(n)] = fs[mn.instructions.indexOf(n)];
        } catch (Exception e) {
            throw new IllegalStateException(id + ": the analysis fails (L12, a failure of the tool): " + e);
        }
        // 2.5: parameters first
        LabelNode firstLabel = null;
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null && firstLabel == null; n = n.getNext()) if (n instanceof LabelNode l) firstLabel = l;
        int slot = 0;
        List<int[]> zCopies = new ArrayList<>();
        List<String> pnames = new ArrayList<>();
        for (int i = 0; i < ps.length; i++) {
            String t = ps[i].getDescriptor();
            String n = unique(sanitize(lvtName(slot, firstLabel, 0)));
            if (n == null) n = unique("p" + i);
            Map<String, Object> p = new LinkedHashMap<>();
            p.put("name", n); p.put("type", t); p.put("nullable", Boolean.FALSE); p.put("unsigned", Boolean.FALSE);
            params.add(p);
            pnames.add(n);
            if (t.equals("Z")) zCopies.add(new int[] {slot, i});
            else { slotLocal.put(key(slot, t), n); typeOfLocal.put(n, t); }
            slot += t.equals("J") ? 2 : 1;
        }
        // L14: leaders
        BitSet leader = new BitSet();
        leader.set(0);
        for (int i = 0; i < insns.length; i++) {
            AbstractInsnNode n = insns[i];
            int op = n.getOpcode();
            if (n instanceof JumpInsnNode j) { leader.set(index.get(next(j.label))); if (i + 1 < insns.length) leader.set(i + 1); }
            else if (n instanceof TableSwitchInsnNode t) { leader.set(index.get(next(t.dflt))); for (LabelNode l : t.labels) leader.set(index.get(next(l))); if (i + 1 < insns.length) leader.set(i + 1); }
            else if (n instanceof LookupSwitchInsnNode t) { leader.set(index.get(next(t.dflt))); for (LabelNode l : t.labels) leader.set(index.get(next(l))); if (i + 1 < insns.length) leader.set(i + 1); }
            else if (op == Opcodes.IRETURN || op == Opcodes.LRETURN) { if (i + 1 < insns.length) leader.set(i + 1); }
        }
        int[] blockOf = new int[insns.length + 1];
        Block entry = null;
        if (!zCopies.isEmpty()) {
            entry = new Block();
            entry.id = 0;
            blocks.add(entry);
            // L7: the copies, in parameter order, named like the parameter, no line
            line = null;
            for (int[] z : zCopies) {
                String copy = unique(pnames.get(z[1]));
                typeOfLocal.put(copy, "I");
                slotLocal.put(key(z[0], "I"), copy);
                local(copy, "I");
                entry.stmts.add(assign(copy, new Conv("ofBool", new Load(pnames.get(z[1]))), null));
            }
        }
        for (int i = 0; i < insns.length; i++) {
            if (leader.get(i)) {
                Block b = new Block();
                b.id = blocks.size();
                b.offset = at.get(insns[i]);
                b.first = i;
                blocks.add(b);
            }
            blocks.get(blocks.size() - 1).last = i;
            blockOf[i] = blocks.size() - 1;
        }
        blockOf[insns.length] = -1;
        if (entry != null) entry.term = new Goto(1);
        // L15 "Entry" and the stack-entry row of section 7: one reason for each block that is entered with an entry that is neither I
        // nor J, read from the frames alone; a refused method lists every reason (V-RSN-2), so every such block is listed, and none is
        // translated (M2-T1e round 2: the earlier form stopped at the first such block).
        List<Reason> unusable = new ArrayList<>();
        for (Block b : blocks) {
            if (b.offset < 0) continue;
            Frame<BasicValue> f0 = frames[b.first];
            if (f0 == null) throw new IllegalStateException(id + ": no frame for a reachable block at " + b.offset);
            for (int k = 0; k < f0.getStackSize(); k++) {
                if (kindOf(f0.getStack(k)) == null) { unusable.add(new Reason("UNSUPPORTED_INSN", mnemonic(insns[b.first]), b.offset, lines.get(insns[b.first]))); break; }
            }
        }
        if (!unusable.isEmpty()) throw new BadEntry(unusable);
        // the blocks, in order (2.5: names in the order of the walk)
        for (Block b : blocks) {
            if (b.offset < 0) continue;
            translateBlock(b, blockOf);
        }
    }

    static long key(int slot, String type) { return slot * 2L + (type.equals("J") ? 1 : 0); }

    String lvtName(int slot, LabelNode start, int unusedOffset) {
        LocalVariableNode[] vs = lvtBySlot.get(slot);
        if (vs == null || start == null) return null;
        for (LocalVariableNode v : vs) if (v.start == start) return v.name;
        return null;
    }

    /** 2.5 step 1 for a local: the entry for the slot that starts at the instruction after its first store. */
    String lvtNameAfter(AbstractInsnNode store, int slot) {
        AbstractInsnNode nx = store.getNext();
        while (nx instanceof LineNumberNode || nx instanceof FrameNode) nx = nx.getNext();
        return nx instanceof LabelNode l ? lvtName(slot, l, 0) : null;
    }

    static String sanitize(String s) {
        if (s == null) return null;
        StringBuilder sb = new StringBuilder();
        s.codePoints().forEach(c -> sb.append(c < 128 && (Character.isLetterOrDigit(c) || c == '_') ? (char) c : '_'));
        if (sb.isEmpty() || Character.isDigit(sb.charAt(0))) sb.insert(0, '_');
        return sb.toString();
    }

    String unique(String n) {
        if (n == null) return null;
        String r = n;
        for (int k = 1; !taken.add(r); k++) r = n + "_" + k;
        return r;
    }

    void local(String name, String type) {
        Map<String, Object> l = new LinkedHashMap<>();
        l.put("name", name); l.put("type", type);
        locals.add(l);
    }

    Map<String, Object> assign(String name, E v, Integer ln) {
        Map<String, Object> s = new LinkedHashMap<>();
        s.put("k", "assign"); s.put("local", name); s.put("value", json(v));
        if (ln != null) s.put("line", (long) ln);
        return s;
    }

    /** L15: the stack variable of a position and a type, created when first needed. */
    String stackVar(int pos, String type) {
        long k = pos * 2L + (type.equals("J") ? 1 : 0);
        String n = stackVar.get(k);
        if (n == null) {
            n = unique("s" + pos);
            stackVar.put(k, n);
            typeOfLocal.put(n, type);
            local(n, type);
        }
        return n;
    }

    static String kindOf(BasicValue v) {
        if (v == BasicValue.INT_VALUE) return "I";
        if (v == BasicValue.LONG_VALUE) return "J";
        return null;
    }

    void translateBlock(Block b, int[] blockOf) throws BadEntry {
        out = b.stmts;
        stack = new ArrayList<>();
        Frame<BasicValue> f0 = frames[b.first];
        if (f0 == null) throw new IllegalStateException(id + ": no frame for a reachable block at " + b.offset);
        for (int k = 0; k < f0.getStackSize(); k++) {
            String t = kindOf(f0.getStack(k));
            if (t == null) throw new BadEntry(new Reason("UNSUPPORTED_INSN", mnemonic(insns[b.first]), b.offset, lines.get(insns[b.first])));
            stack.add(new Load(stackVar(k, t)));
        }
        Term term = null;
        for (int i = b.first; i <= b.last; i++) {
            AbstractInsnNode n = insns[i];
            line = lines.get(n);
            int op = n.getOpcode();
            if (op == Opcodes.GOTO) { flush(List.of()); term = new Goto(blockOf[index.get(next(((JumpInsnNode) n).label))]); }
            else if (n instanceof JumpInsnNode j) term = branch(j, blockOf, i);
            else if (n instanceof TableSwitchInsnNode t) {
                E s = pop();
                E[] hold = {s};
                flush(List.<E[]>of(hold));
                int[] keys = new int[t.labels.size()], targets = new int[t.labels.size()];
                for (int k = 0; k < keys.length; k++) { keys[k] = t.min + k; targets[k] = blockOf[index.get(next(t.labels.get(k)))]; }
                term = new Switch(json(hold[0]), keys, targets, blockOf[index.get(next(t.dflt))], line);
            } else if (n instanceof LookupSwitchInsnNode t) {
                E s = pop();
                E[] hold = {s};
                flush(List.<E[]>of(hold));
                int[] keys = new int[t.labels.size()], targets = new int[t.labels.size()];
                for (int k = 0; k < keys.length; k++) { keys[k] = t.keys.get(k); targets[k] = blockOf[index.get(next(t.labels.get(k)))]; }
                term = new Switch(json(hold[0]), keys, targets, blockOf[index.get(next(t.dflt))], line);
            } else if (op == Opcodes.IRETURN || op == Opcodes.LRETURN) {
                E v = pop();
                if (retZ) { if (depth(v) == 64) v = store(v); v = new Conv("toBool", v); }
                Map<String, Object> r = new LinkedHashMap<>();
                r.put("k", "return"); r.put("value", json(v));
                if (line != null) r.put("line", (long) line);
                out.add(r);
                term = new Exit();
            } else if (op == Opcodes.INVOKESTATIC) {
                if (invoke((MethodInsnNode) n, i < b.last ? insns[i + 1] : null)) i++;
            } else step(n);
        }
        if (term == null) { flush(List.of()); term = new Goto(blockOf[b.last + 1]); }
        b.term = term;
    }

    static final Map<Integer, String> CMP = Map.ofEntries(
            Map.entry(Opcodes.IFEQ, "icmpeq"), Map.entry(Opcodes.IFNE, "icmpne"), Map.entry(Opcodes.IFLT, "icmplt"),
            Map.entry(Opcodes.IFGE, "icmpge"), Map.entry(Opcodes.IFGT, "icmpgt"), Map.entry(Opcodes.IFLE, "icmple"),
            Map.entry(Opcodes.IF_ICMPEQ, "icmpeq"), Map.entry(Opcodes.IF_ICMPNE, "icmpne"), Map.entry(Opcodes.IF_ICMPLT, "icmplt"),
            Map.entry(Opcodes.IF_ICMPGE, "icmpge"), Map.entry(Opcodes.IF_ICMPGT, "icmpgt"), Map.entry(Opcodes.IF_ICMPLE, "icmple"));

    /** L16: a conditional branch. */
    Term branch(JumpInsnNode j, int[] blockOf, int i) {
        int op = j.getOpcode();
        if (!CMP.containsKey(op)) throw new IllegalStateException(id + ": jump " + mnemonic(j) + " is not in section 6");
        E left, right;
        if (op >= Opcodes.IF_ICMPEQ) { right = pop(); left = pop(); }
        else { left = pop(); right = new Const("I", "0"); }
        if (depth(left) == 64) left = store(left);     // L13 on the cmp node, the left one first
        if (depth(right) == 64) right = store(right);
        E[] l = {left}, r = {right};
        flush(List.of(l, r));                            // L15, the operands counted as entries above the top
        Map<String, Object> cond = new LinkedHashMap<>();
        cond.put("k", "cmp"); cond.put("op", CMP.get(op)); cond.put("left", json(l[0])); cond.put("right", json(r[0]));
        return new Branch(cond, blockOf[index.get(next(j.label))], blockOf[i + 1], line);
    }

    /** L15: the flush; {@code hold} are the operands of the terminator, replaced in place when stored. */
    void flush(List<E[]> hold) {
        for (int i = 0; i < stack.size(); i++) {
            E e = stack.get(i);
            String name = stackVar(i, typeOf(e));
            if (e instanceof Load ld && ld.name().equals(name)) continue;
            for (int j = i + 1; j < stack.size(); j++) if (reads(stack.get(j), name)) stack.set(j, store(stack.get(j)));
            for (E[] h : hold) if (reads(h[0], name)) h[0] = store(h[0]);
            out.add(assign(name, e, line));
        }
        stack.clear();
    }

    /** L19: a static call; true when the next instruction is the pop that the statement form replaces. */
    boolean invoke(MethodInsnNode mi, AbstractInsnNode nextInsn) {
        String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
        Type[] ats = Type.getArgumentTypes(mi.desc);
        E[] args = new E[ats.length];
        for (int k = ats.length - 1; k >= 0; k--) args[k] = pop();
        for (int k = 0; k < args.length; k++) if (depth(args[k]) == 64) args[k] = store(args[k]);   // L13, left to right
        List<Object> argJson = new ArrayList<>();
        for (E a : args) argJson.add(json(a));
        Type ret = Type.getReturnType(mi.desc);
        if (ret.getSort() == Type.VOID) {
            // L19 "What is refused" (M2-T1e round 2): in the form of a caller that is not translated, a void callee leaves no entry and
            // the call is the statement alone. Such a method is never a document; the form only decides the structurer's verdict.
            Map<String, Object> s = new LinkedHashMap<>();
            s.put("k", "call"); s.put("target", target); s.put("args", argJson);
            if (line != null) s.put("line", (long) line);
            out.add(s);
            return false;
        }
        // The entry a result leaves is typed by its size (L19: a double is one entry of two words, a reference or a float one word);
        // the pop that the statement form replaces is the one of that size.
        String t = ret.getSize() == 2 ? "J" : "I";
        int popOp = ret.getSize() == 2 ? Opcodes.POP2 : Opcodes.POP;
        if (nextInsn != null && nextInsn.getOpcode() == popOp) {
            Map<String, Object> s = new LinkedHashMap<>();
            s.put("k", "call"); s.put("target", target); s.put("args", argJson);
            if (line != null) s.put("line", (long) line);
            out.add(s);
            return true;
        }
        String tmp = unique("t" + (++temps));
        typeOfLocal.put(tmp, t);
        local(tmp, t);
        Map<String, Object> call = new LinkedHashMap<>();
        call.put("k", "call"); call.put("target", target); call.put("args", argJson);
        Map<String, Object> s = new LinkedHashMap<>();
        s.put("k", "assign"); s.put("local", tmp); s.put("value", call);
        if (line != null) s.put("line", (long) line);
        out.add(s);
        stack.add(new Load(tmp));
        return false;
    }

    /** L3's and L13's store: assign(t, e) at the current instruction, and load t in its place. */
    E store(E e) {
        String t = unique("t" + (++temps));
        String ty = typeOf(e);
        typeOfLocal.put(t, ty);
        local(t, ty);
        out.add(assign(t, e, line));
        return new Load(t);
    }

    E pop() { return stack.remove(stack.size() - 1); }
    E peek(int fromTop) { return stack.get(stack.size() - 1 - fromTop); }
    int cat(E e) { return typeOf(e).equals("J") ? 2 : 1; }
    void push(E... es) { stack.addAll(Arrays.asList(es)); }

    void bound(int fromTop) {
        E e = peek(fromTop);
        if (nodes(e) > 256) stack.set(stack.size() - 1 - fromTop, store(e));
    }

    /** L1 to L13 for the straight-line instructions (after the M1-S1 reviewer's Relift). */
    void step(AbstractInsnNode n) {
        switch (n) {
            case InsnNode x when x.getOpcode() >= Opcodes.ICONST_M1 && x.getOpcode() <= Opcodes.ICONST_5 -> stack.add(new Const("I", Integer.toString(x.getOpcode() - Opcodes.ICONST_0)));
            case InsnNode x when x.getOpcode() == Opcodes.LCONST_0 || x.getOpcode() == Opcodes.LCONST_1 -> stack.add(new Const("J", Integer.toString(x.getOpcode() - Opcodes.LCONST_0)));
            case IntInsnNode x -> stack.add(new Const("I", Integer.toString(x.operand)));
            case LdcInsnNode x -> stack.add(x.cst instanceof Long l ? new Const("J", l.toString()) : new Const("I", x.cst.toString()));
            case VarInsnNode v when v.getOpcode() == Opcodes.ILOAD || v.getOpcode() == Opcodes.LLOAD -> {
                String type = v.getOpcode() == Opcodes.LLOAD ? "J" : "I";
                String name = slotLocal.get(key(v.var, type));
                if (name == null) {
                    // a load before the first store of its slot in the walk (2.5: the local is named from the entry after its first store)
                    AbstractInsnNode firstStore = null;
                    for (AbstractInsnNode s : insns) if (s instanceof VarInsnNode sv && sv.var == v.var && sv.getOpcode() == (type.equals("J") ? Opcodes.LSTORE : Opcodes.ISTORE)) { firstStore = s; break; }
                    name = unique(sanitize(firstStore == null ? null : lvtNameAfter(firstStore, v.var)));
                    if (name == null) name = unique("l" + v.var);
                    slotLocal.put(key(v.var, type), name);
                    typeOfLocal.put(name, type);
                    local(name, type);
                }
                stack.add(new Load(name));
            }
            case VarInsnNode v when v.getOpcode() == Opcodes.ISTORE || v.getOpcode() == Opcodes.LSTORE -> {
                String type = v.getOpcode() == Opcodes.LSTORE ? "J" : "I";
                E value = pop();
                String name = slotLocal.get(key(v.var, type));
                if (name != null) freshness(name);
                else {
                    name = unique(sanitize(lvtNameAfter(v, v.var)));
                    if (name == null) name = unique("l" + v.var);
                    slotLocal.put(key(v.var, type), name);
                    typeOfLocal.put(name, type);
                    local(name, type);
                }
                out.add(assign(name, value, line));
            }
            case IincInsnNode x -> {
                String name = slotLocal.get(key(x.var, "I"));
                if (name == null) {
                    // an iinc before the first store of its slot in the walk (2.5 as M2-T1d worded it: "the first load, store or iinc";
                    // the M2-T1d review's IincBeforeStore.asm): named like a load before the store
                    AbstractInsnNode firstStore = null;
                    for (AbstractInsnNode s : insns) if (s instanceof VarInsnNode sv && sv.var == x.var && sv.getOpcode() == Opcodes.ISTORE) { firstStore = s; break; }
                    name = unique(sanitize(firstStore == null ? null : lvtNameAfter(firstStore, x.var)));
                    if (name == null) name = unique("l" + x.var);
                    slotLocal.put(key(x.var, "I"), name);
                    typeOfLocal.put(name, "I");
                    local(name, "I");
                }
                freshness(name);
                out.add(assign(name, new Bin("iadd", new Load(name), new Const("I", Integer.toString(x.incr))), line));
            }
            case InsnNode x when x.getOpcode() == Opcodes.INEG || x.getOpcode() == Opcodes.LNEG -> {
                E a = pop();
                if (depth(a) == 64) a = store(a);
                stack.add(new Un(mnemonic(x), a));
            }
            case InsnNode x when x.getOpcode() == Opcodes.I2L || x.getOpcode() == Opcodes.L2I -> {
                E a = pop();
                if (depth(a) == 64) a = store(a);
                stack.add(new Conv(mnemonic(x), a));
            }
            case InsnNode x when x.getOpcode() == Opcodes.LCMP -> {
                E right = pop(), left = pop();
                if (depth(left) == 64) left = store(left);
                if (depth(right) == 64) right = store(right);
                stack.add(new Bin("lcmp", left, right));
            }
            case InsnNode x when x.getOpcode() >= Opcodes.IADD && x.getOpcode() <= Opcodes.LXOR && x.getOpcode() != Opcodes.INEG && x.getOpcode() != Opcodes.LNEG
                    && !FLOAT_KIND.contains(x.getOpcode()) -> {
                E right = pop(), left = pop();
                if (depth(left) == 64) left = store(left);
                if (depth(right) == 64) right = store(right);
                int op = x.getOpcode();
                if (op == Opcodes.IDIV || op == Opcodes.IREM || op == Opcodes.LDIV || op == Opcodes.LREM) {
                    Map<String, Object> c = new LinkedHashMap<>();
                    c.put("k", "check.divisor"); c.put("divisor", json(right));
                    if (line != null) c.put("line", (long) line);
                    out.add(c);
                }
                stack.add(new Bin(mnemonic(x), left, right));
            }
            case InsnNode x when x.getOpcode() == Opcodes.NOP -> { }   // L21 (M2-T2b): nothing; `line` was set for a flush that follows it
            case InsnNode x when x.getOpcode() == Opcodes.POP -> pop();
            case InsnNode x when x.getOpcode() == Opcodes.POP2 -> { if (cat(pop()) == 1) pop(); }
            case InsnNode x when x.getOpcode() == Opcodes.DUP -> { bound(0); stack.add(peek(0)); }
            case InsnNode x when x.getOpcode() == Opcodes.DUP_X1 -> { bound(0); E v1 = pop(), v2 = pop(); push(v1, v2, v1); }
            case InsnNode x when x.getOpcode() == Opcodes.DUP_X2 -> {
                bound(0); E v1 = pop(), v2 = pop();
                if (cat(v2) == 2) push(v1, v2, v1); else { E v3 = pop(); push(v1, v3, v2, v1); }
            }
            case InsnNode x when x.getOpcode() == Opcodes.DUP2 -> {
                if (cat(peek(0)) == 2) { bound(0); stack.add(peek(0)); }
                else { bound(0); bound(1); E v1 = pop(), v2 = pop(); push(v2, v1, v2, v1); }
            }
            case InsnNode x when x.getOpcode() == Opcodes.DUP2_X1 -> {
                if (cat(peek(0)) == 2) { bound(0); E v1 = pop(), v2 = pop(); push(v1, v2, v1); }
                else { bound(0); bound(1); E v1 = pop(), v2 = pop(), v3 = pop(); push(v2, v1, v3, v2, v1); }
            }
            case InsnNode x when x.getOpcode() == Opcodes.DUP2_X2 -> {
                if (cat(peek(0)) == 2) {
                    bound(0); E v1 = pop(), v2 = pop();
                    if (cat(v2) == 2) push(v1, v2, v1); else { E v3 = pop(); push(v1, v3, v2, v1); }
                } else {
                    bound(0); bound(1); E v1 = pop(), v2 = pop(), v3 = pop();
                    if (cat(v3) == 2) push(v2, v1, v3, v2, v1); else { E v4 = pop(); push(v2, v1, v4, v3, v2, v1); }
                }
            }
            case InsnNode x when x.getOpcode() == Opcodes.SWAP -> { E v1 = pop(), v2 = pop(); push(v1, v2); }
            default -> throw new IllegalStateException(id + ": instruction not in section 6: " + mnemonic(n));
        }
    }

    /** L3: every entry that reads the local about to be assigned is stored first, from the bottom of the stack to the top. */
    void freshness(String name) {
        for (int k = 0; k < stack.size(); k++) if (reads(stack.get(k), name)) stack.set(k, store(stack.get(k)));
    }

    String typeOf(E e) {
        return switch (e) {
            case Const c -> c.type();
            case Load l -> typeOfLocal.get(l.name());
            case Un u -> u.op().equals("lneg") ? "J" : "I";
            case Conv c -> c.op().equals("i2l") ? "J" : "I";
            case Bin b -> b.op().equals("lcmp") ? "I" : b.op().startsWith("l") ? "J" : "I";
        };
    }

    static int depth(E e) {
        return switch (e) {
            case Const c -> 1;
            case Load l -> 1;
            case Un u -> 1 + depth(u.arg());
            case Conv c -> 1 + depth(c.arg());
            case Bin b -> 1 + Math.max(depth(b.left()), depth(b.right()));
        };
    }

    static int nodes(E e) {
        return switch (e) {
            case Const c -> 1;
            case Load l -> 1;
            case Un u -> 1 + nodes(u.arg());
            case Conv c -> 1 + nodes(c.arg());
            case Bin b -> 1 + nodes(b.left()) + nodes(b.right());
        };
    }

    static boolean reads(E e, String name) {
        return switch (e) {
            case Const c -> false;
            case Load l -> l.name().equals(name);
            case Un u -> reads(u.arg(), name);
            case Conv c -> reads(c.arg(), name);
            case Bin b -> reads(b.left(), name) || reads(b.right(), name);
        };
    }

    static Map<String, Object> json(E e) {
        Map<String, Object> m = new LinkedHashMap<>();
        switch (e) {
            case Const c -> { m.put("k", "const"); m.put("type", c.type()); m.put("value", c.value()); }
            case Load l -> { m.put("k", "load"); Map<String, Object> p = new LinkedHashMap<>(); p.put("k", "local"); p.put("name", l.name()); m.put("place", p); }
            case Un u -> { m.put("k", "unop"); m.put("op", u.op()); m.put("arg", json(u.arg())); }
            case Conv c -> { m.put("k", "conv"); m.put("op", c.op()); m.put("arg", json(c.arg())); }
            case Bin b -> { m.put("k", "binop"); m.put("op", b.op()); m.put("left", json(b.left())); m.put("right", json(b.right())); }
        }
        return m;
    }

    @SuppressWarnings("unchecked")
    static List<List<Map<String, Object>>> children(Map<String, Object> s) {
        List<List<Map<String, Object>>> r = new ArrayList<>();
        switch ((String) s.get("k")) {
            case "if" -> { r.add((List<Map<String, Object>>) s.get("then")); r.add((List<Map<String, Object>>) s.get("else")); }
            case "loop", "block" -> r.add((List<Map<String, Object>>) s.get("body"));
            case "switch" -> {
                for (Object c : (List<Object>) s.get("cases")) r.add((List<Map<String, Object>>) ((Map<String, Object>) c).get("body"));
                r.add((List<Map<String, Object>>) s.get("default"));
            }
            default -> { }
        }
        return r;
    }

    // ------------------------------------------------------------------ section 13

    /** A symbolic label, numbered at the end (13.7). */
    static final class Sym {}

    static final class Structurer {
        final Relift2 lifter;
        final List<Block> blocks;
        final int n;
        int[][] arms;                 // the arms of each live block after threading (13.1), with multiplicity
        int[][] succ;                 // distinct successors, ascending
        List<Integer>[] preds;
        BitSet live = new BitSet();
        int[] rpo;
        int[] order;
        int[] idom;
        final Map<Integer, BitSet> loops = new TreeMap<>();      // header -> blocks of its natural loop
        final Map<Integer, Integer> parent = new HashMap<>();   // header -> parent header or -1
        final Map<Integer, Region> regions = new HashMap<>();
        final Set<Integer> generated = new HashSet<>();

        Structurer(Relift2 lifter) throws Irreducible {
            this.lifter = lifter;
            this.blocks = lifter.blocks;
            this.n = blocks.size();
            thread();
            analyse();
        }

        // ---- 13.1: jump threading, arms

        boolean trivial(Block b) { return b.stmts.isEmpty() && b.term instanceof Goto; }

        int resolve(int t) {
            int x = t;
            Set<Integer> seen = new HashSet<>();
            while (trivial(blocks.get(x)) && seen.add(x)) x = ((Goto) blocks.get(x).term).target();
            return x;
        }

        @SuppressWarnings("unchecked")
        void thread() {
            int[] to = new int[n];
            for (int i = 0; i < n; i++) to[i] = resolve(i);
            for (Block b : blocks) {
                b.term = switch (b.term) {
                    case Goto g -> new Goto(to[g.target()]);
                    case Branch br -> new Branch(br.cond(), to[br.taken()], to[br.fall()], br.line());
                    case Switch sw -> {
                        int[] ts = new int[sw.targets().length];
                        for (int i = 0; i < ts.length; i++) ts[i] = to[sw.targets()[i]];
                        yield new Switch(sw.selector(), sw.keys(), ts, to[sw.dflt()], sw.line());
                    }
                    case Exit e -> e;
                };
            }
            ArrayDeque<Integer> work = new ArrayDeque<>();
            work.push(0);
            while (!work.isEmpty()) {
                int x = work.pop();
                if (live.get(x)) continue;
                live.set(x);
                for (int y : armsOf(blocks.get(x))) work.push(y);
            }
            arms = new int[n][];
            succ = new int[n][];
            preds = new List[n];
            for (int i = 0; i < n; i++) preds[i] = new ArrayList<>();
            for (Block b : blocks) {
                arms[b.id] = live.get(b.id) ? armsOf(b) : new int[0];
                succ[b.id] = Arrays.stream(arms[b.id]).distinct().sorted().toArray();
                for (int s : succ[b.id]) preds[s].add(b.id);
            }
        }

        record Group(List<Integer> keys, int target) {}

        /** The groups of a switch (13.1): keys by target, without those that go where the default goes; ascending. */
        static List<Group> groups(Switch sw) {
            Map<Integer, List<Integer>> byTarget = new HashMap<>();
            for (int i = 0; i < sw.keys().length; i++) {
                if (sw.targets()[i] == sw.dflt()) continue;
                byTarget.computeIfAbsent(sw.targets()[i], t -> new ArrayList<>()).add(sw.keys()[i]);
            }
            List<Group> gs = new ArrayList<>();
            for (var e : byTarget.entrySet()) { List<Integer> ks = new ArrayList<>(e.getValue()); ks.sort(Comparator.naturalOrder()); gs.add(new Group(ks, e.getKey())); }
            gs.sort(Comparator.comparing(g -> g.keys().get(0)));
            return gs;
        }

        static int[] armsOf(Block b) {
            return switch (b.term) {
                case Exit e -> new int[0];
                case Goto g -> new int[] {g.target()};
                case Branch br -> new int[] {br.taken(), br.fall()};
                case Switch sw -> {
                    List<Group> gs = groups(sw);
                    int[] r = new int[gs.size() + 1];
                    for (int i = 0; i < gs.size(); i++) r[i] = gs.get(i).target();
                    r[gs.size()] = sw.dflt();
                    yield r;
                }
            };
        }

        // ---- 13.2: order, dominators, reducibility, loops

        void analyse() throws Irreducible {
            // depth-first search from block 0, successors ascending
            int[] post = new int[n];
            boolean[] seen = new boolean[n];
            int[] it = new int[n];
            int[] st = new int[n + 1];
            int sp = 0, count = 0;
            st[sp++] = 0; seen[0] = true;
            while (sp > 0) {
                int u = st[sp - 1];
                if (it[u] < succ[u].length) { int v = succ[u][it[u]++]; if (!seen[v]) { seen[v] = true; st[sp++] = v; } }
                else { post[count++] = u; sp--; }
            }
            order = new int[count];
            rpo = new int[n];
            Arrays.fill(rpo, Integer.MAX_VALUE);
            for (int i = 0; i < count; i++) { order[i] = post[count - 1 - i]; rpo[order[i]] = i; }
            // dominators
            idom = new int[n];
            Arrays.fill(idom, -1);
            idom[0] = 0;
            boolean changed = true;
            while (changed) {
                changed = false;
                for (int i = 1; i < order.length; i++) {
                    int b = order[i], ni = -1;
                    for (int p : preds[b]) { if (idom[p] == -1) continue; ni = ni == -1 ? p : intersect(ni, p); }
                    if (idom[b] != ni) { idom[b] = ni; changed = true; }
                }
            }
            // retreating edges that are not back edges
            int bad = Integer.MAX_VALUE;
            Map<Integer, List<Integer>> backSources = new TreeMap<>();
            for (int u = live.nextSetBit(0); u >= 0; u = live.nextSetBit(u + 1)) {
                for (int v : succ[u]) {
                    if (rpo[v] <= rpo[u]) {
                        if (dominates(v, u)) backSources.computeIfAbsent(v, k -> new ArrayList<>()).add(u);
                        else bad = Math.min(bad, v);
                    }
                }
            }
            if (bad != Integer.MAX_VALUE) throw new Irreducible(blocks.get(bad).offset);
            for (var e : backSources.entrySet()) {
                int h = e.getKey();
                BitSet m = new BitSet(n);
                m.set(h);
                ArrayDeque<Integer> work = new ArrayDeque<>();
                for (int u : e.getValue()) if (!m.get(u)) { m.set(u); work.push(u); }
                while (!work.isEmpty()) { int x = work.pop(); for (int p : preds[x]) if (!m.get(p)) { m.set(p); work.push(p); } }
                loops.put(h, m);
            }
            for (int h : loops.keySet()) {
                int best = -1;
                for (int g : loops.keySet()) if (g != h && loops.get(g).get(h) && (best == -1 || loops.get(g).cardinality() < loops.get(best).cardinality())) best = g;
                parent.put(h, best);
            }
        }

        int intersect(int a, int b) {
            while (a != b) {
                while (rpo[a] > rpo[b]) a = idom[a];
                while (rpo[b] > rpo[a]) b = idom[b];
            }
            return a;
        }

        boolean dominates(int a, int b) {
            for (int x = b; ; x = idom[x]) { if (x == a) return true; if (x == 0) return false; }
        }

        // ---- 13.3: regions and units

        final class Region {
            final int head;                                   // -1: the method region
            final BitSet nodes;
            final Set<Integer> loopUnits = new TreeSet<>();   // headers of the loops whose parent is this region's loop
            final Map<Integer, Integer> unitOf = new HashMap<>();
            final Map<Integer, Integer> indeg = new HashMap<>();
            final Map<Integer, Set<Integer>> unitPreds = new HashMap<>();
            final Map<Integer, Integer> idomU = new HashMap<>();
            final Map<Integer, List<Integer>> children = new HashMap<>();
            final int entry;

            Region(int head) {
                this.head = head;
                nodes = head == -1 ? (BitSet) live.clone() : loops.get(head);
                for (int h : loops.keySet()) if (h != head && parent.get(h) == head) loopUnits.add(h);
                for (int x = nodes.nextSetBit(0); x >= 0; x = nodes.nextSetBit(x + 1)) {
                    int u = x;
                    for (int g : loopUnits) if (loops.get(g).get(x)) u = g;
                    unitOf.put(x, u);
                }
                Map<Integer, Set<Integer>> loopTargets = new HashMap<>();
                for (int x = nodes.nextSetBit(0); x >= 0; x = nodes.nextSetBit(x + 1)) {
                    int ux = unitOf.get(x);
                    for (int y : arms[x]) {
                        if (!nodes.get(y)) continue;                 // leaves the region
                        if (y == head) continue;                     // a continue
                        int uy = unitOf.get(y);
                        if (uy == ux) continue;
                        if (loopUnits.contains(ux)) loopTargets.computeIfAbsent(ux, k -> new TreeSet<>()).add(uy);   // one edge per target
                        else { indeg.merge(uy, 1, Integer::sum); unitPreds.computeIfAbsent(uy, k -> new TreeSet<>()).add(ux); }
                    }
                }
                for (var e : loopTargets.entrySet()) for (int uy : e.getValue()) { indeg.merge(uy, 1, Integer::sum); unitPreds.computeIfAbsent(uy, k -> new TreeSet<>()).add(e.getKey()); }
                List<Integer> units = new ArrayList<>(new TreeSet<>(unitOf.values()));
                units.sort(Comparator.comparingInt(u -> rpo[u]));
                entry = head == -1 ? unitOf.get(0) : head;
                if (units.get(0) != entry) throw new IllegalStateException("the head is not first in rpo");
                idomU.put(entry, entry);
                for (int u : units) {
                    if (u == entry) continue;
                    int ni = -1;
                    for (int p : unitPreds.getOrDefault(u, Set.of())) {
                        if (!idomU.containsKey(p)) throw new IllegalStateException("the region graph is not in topological order");
                        ni = ni == -1 ? p : intersectU(ni, p);
                    }
                    idomU.put(u, ni);
                }
                for (int u : units) if (u != entry) children.computeIfAbsent(idomU.get(u), k -> new ArrayList<>()).add(u);
            }

            int intersectU(int a, int b) {
                while (a != b) {
                    while (rpo[a] > rpo[b]) a = idomU.get(a);
                    while (rpo[b] > rpo[a]) b = idomU.get(b);
                }
                return a;
            }

            boolean labeled(int u) { return indeg.getOrDefault(u, 0) >= 2 || loopUnits.contains(idomU.get(u)); }

            List<Integer> labeledChildren(int u) {
                List<Integer> cs = new ArrayList<>();
                for (int c : children.getOrDefault(u, List.of())) if (labeled(c)) cs.add(c);
                cs.sort(Comparator.comparingInt((Integer c) -> rpo[c]).reversed());
                return cs;
            }
        }

        Region region(int head) { return regions.computeIfAbsent(head, Region::new); }

        // ---- 13.4: construction

        enum Kind { BLOCK_END, LOOP_EXIT, LOOP_CONTINUE }
        record Ctx(Kind kind, int block, Sym label, Ctx next) {}

        static Ctx lookup(Ctx c, int block) {
            for (Ctx x = c; x != null; x = x.next()) if (x.block() == block) return x;
            return null;
        }

        List<Map<String, Object>> build() {
            Region r = region(-1);
            return gen(r.unitOf.get(0), r, null, -1);
        }

        List<Map<String, Object>> gen(int u, Region r, Ctx ctx, int k) { return within(u, r.labeledChildren(u), r, ctx, k); }

        List<Map<String, Object>> within(int u, List<Integer> cs, Region r, Ctx ctx, int k) {
            boolean loopUnit = r.loopUnits.contains(u);
            int m = cs.size();
            if (m >= 2 || (m == 1 && !loopUnit)) {
                int c1 = cs.get(0);
                Sym l = new Sym();
                List<Map<String, Object>> body = within(u, cs.subList(1, m), r, new Ctx(Kind.BLOCK_END, c1, l, ctx), c1);
                List<Map<String, Object>> res = new ArrayList<>();
                if (breaksTo(body, l)) res.add(stmt("block", l, body)); else res.addAll(body);
                res.addAll(gen(c1, r, ctx, k));
                return res;
            }
            if (m == 1) {
                int c1 = cs.get(0);
                Sym l = new Sym();
                List<Map<String, Object>> res = new ArrayList<>();
                res.add(loopStmt(u, new Ctx(Kind.LOOP_EXIT, c1, l, ctx), l));
                res.addAll(gen(c1, r, ctx, k));
                return res;
            }
            if (loopUnit) {
                Sym l = new Sym();
                List<Map<String, Object>> res = new ArrayList<>();
                res.add(loopStmt(u, ctx, l));
                return res;
            }
            return code(u, r, ctx, k);
        }

        Map<String, Object> stmt(String kind, Sym l, List<Map<String, Object>> body) {
            Map<String, Object> s = new LinkedHashMap<>();
            s.put("k", kind); s.put("id", l); s.put("body", body);
            return s;
        }

        Map<String, Object> loopStmt(int h, Ctx ctx, Sym l) {
            Region rh = region(h);
            return stmt("loop", l, gen(h, rh, new Ctx(Kind.LOOP_CONTINUE, h, l, ctx), h));
        }

        List<Map<String, Object>> code(int bid, Region r, Ctx ctx, int k) {
            if (!generated.add(bid)) throw new IllegalStateException("block " + bid + " generated twice");
            Block b = blocks.get(bid);
            List<Map<String, Object>> out = new ArrayList<>(b.stmts);
            switch (b.term) {
                case Exit e -> { }
                case Goto g -> out.addAll(doBranch(g.target(), r, ctx, k));
                case Branch br -> out.addAll(mkIf(br.cond(), doBranch(br.taken(), r, ctx, k), doBranch(br.fall(), r, ctx, k), br.line()));
                case Switch sw -> {
                    List<Object> cases = new ArrayList<>();
                    for (Group g : groups(sw)) {
                        List<Object> keys = new ArrayList<>();
                        for (int key : g.keys()) keys.add(Integer.toString(key));
                        Map<String, Object> c = new LinkedHashMap<>();
                        c.put("keys", keys); c.put("body", doBranch(g.target(), r, ctx, k));
                        cases.add(c);
                    }
                    Map<String, Object> s = new LinkedHashMap<>();
                    s.put("k", "switch"); s.put("selector", sw.selector()); s.put("cases", cases); s.put("default", doBranch(sw.dflt(), r, ctx, k));
                    if (sw.line() != null) s.put("line", (long) sw.line());
                    out.add(s);
                }
            }
            return out;
        }

        List<Map<String, Object>> doBranch(int y, Region r, Ctx ctx, int k) {
            if (y == k) return new ArrayList<>();
            Ctx e = lookup(ctx, y);
            if (e != null) {
                Map<String, Object> s = new LinkedHashMap<>();
                s.put("k", e.kind() == Kind.LOOP_CONTINUE ? "continue" : "break");
                s.put("target", e.label());
                return new ArrayList<>(List.of(s));
            }
            Integer u = r.unitOf.get(y);
            if (u == null || u != y) throw new IllegalStateException("a branch to " + y + " which is no unit of its region (unit " + u + ")");
            if (r.labeled(u)) throw new IllegalStateException("a branch to the labeled unit " + y + " with no label in scope");
            return gen(u, r, ctx, k);
        }

        // ---- 13.5: the if

        static final Map<String, String> NEG = Map.of("icmpeq", "icmpne", "icmpne", "icmpeq", "icmplt", "icmpge", "icmpge", "icmplt", "icmpgt", "icmple", "icmple", "icmpgt");

        List<Map<String, Object>> mkIf(Map<String, Object> c, List<Map<String, Object>> a, List<Map<String, Object>> e, Integer line) {
            List<Map<String, Object>> res = new ArrayList<>();
            if (a.isEmpty() && e.isEmpty()) { res.add(ifStmt(c, a, e, line)); return res; }                       // 1
            if (a.isEmpty()) { res.add(ifStmt(negate(c), e, new ArrayList<>(), line)); return res; }           // 2
            if (e.isEmpty()) { res.add(ifStmt(c, a, e, line)); return res; }                                    // 3
            boolean ca = completes(a), ce = completes(e);
            if (!ca && !ce) {                                                                                   // 4
                if (size(e) < size(a)) { res.add(ifStmt(negate(c), e, new ArrayList<>(), line)); res.addAll(a); }
                else { res.add(ifStmt(c, a, new ArrayList<>(), line)); res.addAll(e); }
                return res;
            }
            if (!ca) { res.add(ifStmt(c, a, new ArrayList<>(), line)); res.addAll(e); return res; }           // 5
            if (!ce) { res.add(ifStmt(negate(c), e, new ArrayList<>(), line)); res.addAll(a); return res; }   // 6
            res.add(ifStmt(c, a, e, line));                                                                     // 7
            return res;
        }

        Map<String, Object> ifStmt(Map<String, Object> c, List<Map<String, Object>> a, List<Map<String, Object>> e, Integer line) {
            Map<String, Object> s = new LinkedHashMap<>();
            s.put("k", "if"); s.put("cond", c); s.put("then", a); s.put("else", e);
            if (line != null) s.put("line", (long) line);
            return s;
        }

        static Map<String, Object> negate(Map<String, Object> c) {
            Map<String, Object> r = new LinkedHashMap<>();
            r.put("k", "cmp"); r.put("op", NEG.get((String) c.get("op"))); r.put("left", c.get("left")); r.put("right", c.get("right"));
            return r;
        }

        static int size(List<Map<String, Object>> arr) {
            int s = 0;
            for (Map<String, Object> x : arr) { s++; for (List<Map<String, Object>> c : children(x)) s += size(c); }
            return s;
        }

        // ---- 3.3: can complete normally (before outlining, on symbolic labels)

        static boolean completes(List<Map<String, Object>> arr) { return arr.isEmpty() || completes(arr.get(arr.size() - 1)); }

        @SuppressWarnings("unchecked")
        static boolean completes(Map<String, Object> s) {
            switch ((String) s.get("k")) {
                case "break", "continue", "return" -> { return false; }
                case "if" -> { return completes((List<Map<String, Object>>) s.get("then")) || completes((List<Map<String, Object>>) s.get("else")); }
                case "switch" -> {
                    for (Object c : (List<Object>) s.get("cases")) if (completes((List<Map<String, Object>>) ((Map<String, Object>) c).get("body"))) return true;
                    return completes((List<Map<String, Object>>) s.get("default"));
                }
                case "loop" -> { return breaksTo((List<Map<String, Object>>) s.get("body"), s.get("id")); }
                case "block" -> { return completes((List<Map<String, Object>>) s.get("body")) || breaksTo((List<Map<String, Object>>) s.get("body"), s.get("id")); }
                default -> { return true; }
            }
        }

        static boolean breaksTo(List<Map<String, Object>> arr, Object label) {
            for (Map<String, Object> s : arr) {
                if (s.get("k").equals("break") && s.get("target") == label) return true;
                for (List<Map<String, Object>> c : children(s)) if (breaksTo(c, label)) return true;
            }
            return false;
        }

        // ---- 13.6: outlining

        static final int LEVELS = 32;

        List<List<Map<String, Object>>> outline(List<Map<String, Object>> body) {
            List<List<Map<String, Object>>> roots = new ArrayList<>(), outs = new ArrayList<>();
            roots.add(body);
            for (int r = 0; r < roots.size(); r++) cut(roots.get(r), 1, outs, roots);
            return outs;
        }

        void cut(List<Map<String, Object>> arr, int level, List<List<Map<String, Object>>> outs, List<List<Map<String, Object>>> roots) {
            for (Map<String, Object> s : arr) {
                for (List<Map<String, Object>> child : children(s)) {
                    if (level == LEVELS - 1 && !child.isEmpty() && height(child) >= 2) {
                        List<Map<String, Object>> moved = new ArrayList<>(child);
                        child.clear();
                        Map<String, Object> o = new LinkedHashMap<>();
                        o.put("k", "outlined"); o.put("outline", (long) outs.size());
                        child.add(o);
                        outs.add(moved);
                        roots.add(moved);
                    } else cut(child, level + 1, outs, roots);
                }
            }
        }

        static int height(List<Map<String, Object>> arr) {
            int h = 0;
            for (Map<String, Object> s : arr) {
                int hs = 1;
                for (List<Map<String, Object>> c : children(s)) if (!c.isEmpty()) hs = Math.max(hs, 1 + height(c));
                h = Math.max(h, hs);
            }
            return h;
        }

        // ---- 13.7: the labels

        void number(List<Map<String, Object>> body, List<List<Map<String, Object>>> outs) {
            Map<Sym, Long> map = new IdentityHashMap<>();
            long[] next = {0};
            List<List<Map<String, Object>>> roots = new ArrayList<>();
            roots.add(body);
            roots.addAll(outs);
            for (List<Map<String, Object>> r : roots) assignLabels(r, map, next);
            for (List<Map<String, Object>> r : roots) replaceLabels(r, map);
        }

        void assignLabels(List<Map<String, Object>> arr, Map<Sym, Long> map, long[] next) {
            for (Map<String, Object> s : arr) {
                String k = (String) s.get("k");
                if (k.equals("loop") || k.equals("block")) map.put((Sym) s.get("id"), next[0]++);
                for (List<Map<String, Object>> c : children(s)) assignLabels(c, map, next);
            }
        }

        void replaceLabels(List<Map<String, Object>> arr, Map<Sym, Long> map) {
            for (Map<String, Object> s : arr) {
                String k = (String) s.get("k");
                if (k.equals("loop") || k.equals("block")) s.put("id", map.get((Sym) s.get("id")));
                else if (k.equals("break") || k.equals("continue")) {
                    Long v = map.get((Sym) s.get("target"));
                    if (v == null) throw new IllegalStateException("a label that was not numbered");
                    s.put("target", v);
                }
                for (List<Map<String, Object>> c : children(s)) replaceLabels(c, map);
            }
        }
    }

    // ------------------------------------------------------------------ entries and compilation (fixture-format sections 4 and 8)

    /** The judged methods of the primary class: every static method but constructors, clinit, synthetic and bridge ones. */
    public static List<String> entries(Map<String, byte[]> classes, String primaryInternal) {
        ClassNode cn = new ClassNode();
        byte[] bytes = classes.get(primaryInternal);
        if (bytes == null) throw new IllegalStateException("no primary class " + primaryInternal + " among " + new TreeMap<>(classes).keySet());
        new ClassReader(bytes).accept(cn, ClassReader.SKIP_CODE);
        List<String> ids = new ArrayList<>();
        for (MethodNode m : cn.methods) {
            if (m.name.startsWith("<") || (m.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0) continue;
            if ((m.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0) continue;
            ids.add(cn.name.replace('/', '.') + "#" + m.name + m.desc);
        }
        return ids;
    }

    /** Compiles one fixture alone (`javac -g --release 21 -proc:none`) and returns its classes by internal name. */
    public static Map<String, byte[]> compile(Path src, Path dir) throws Exception {
        Files.createDirectories(dir);
        var javac = javax.tools.ToolProvider.getSystemJavaCompiler();
        java.io.ByteArrayOutputStream err = new java.io.ByteArrayOutputStream();
        int rc = javac.run(null, err, err, "-g", "--release", "21", "-proc:none", "-encoding", "UTF-8", "-d", dir.toString(), src.toString());
        if (rc != 0) throw new IllegalStateException("javac failed on " + src + ":\n" + err.toString(StandardCharsets.UTF_8));
        Map<String, byte[]> out = new HashMap<>();
        try (var s = Files.walk(dir)) {
            for (Path p : (Iterable<Path>) s.filter(p -> p.toString().endsWith(".class"))::iterator) {
                String rel = dir.relativize(p).toString().replace(java.io.File.separatorChar, '/');
                out.put(rel.substring(0, rel.length() - 6), Files.readAllBytes(p));
            }
        }
        return out;
    }
}
