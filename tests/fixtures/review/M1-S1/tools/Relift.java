import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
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
import org.objectweb.asm.util.Printer;

/**
 * Reviewer's second lifter (M1-S1): docs/ir-spec.md sections 2.1-2.5, 6 (L1-L13) and 7, written from the spec alone, for the
 * straight-line int/long/boolean code javac writes. {@link #lift} gives the document (as the maps Canon's canonical writer
 * takes) for a set of entries of compiled classes. It is review evidence, not a tool: where it and the lifter's golden differ,
 * one of the two misreads the spec, and the review says which.
 */
public final class Relift {
    /** The compiler the documents name and {@link #compile} runs: {@code javac} (default) or {@code ecj} (M2-S1 review). */
    public static String compiler = "javac";

    /** A lifted method's expression tree. */
    sealed interface E permits Const, Load, Un, Bin, Conv {}
    record Const(String type, String value) implements E {}
    record Load(String name) implements E {}
    record Un(String op, E arg) implements E {}
    record Bin(String op, E left, E right) implements E {}
    record Conv(String op, E arg) implements E {}

    record Reason(String code, String detail, Integer at, Integer line) {}

    /** The lifter's result for a set of entries: method records (lifted or refused) in id order (2.1, code points). */
    public static Map<String, Object> lift(Map<String, byte[]> classes, List<String> ids) {
        List<Map<String, Object>> methods = new ArrayList<>();
        for (String id : ids) methods.add(new Relift(classes, id).run());
        methods.sort((a, b) -> compareCodePoints((String) a.get("id"), (String) b.get("id")));
        Map<String, Object> doc = new LinkedHashMap<>();
        doc.put("schema", "achates-ir/0.1");
        doc.put("methods", methods);
        return doc;
    }

    static int compareCodePoints(String a, String b) {
        int[] x = a.codePoints().toArray(), y = b.codePoints().toArray();
        return Arrays.compare(x, y);
    }

    // ------------------------------------------------------------------ one method

    final String id;
    final ClassNode cn;
    final MethodNode mn;
    final Map<Integer, LocalVariableNode[]> lvtBySlot = new HashMap<>();
    final Set<String> taken = new HashSet<>();
    final Map<String, String> typeOfLocal = new HashMap<>();
    final Map<Long, String> slotLocal = new HashMap<>();   // (slot, type) -> IR local
    final List<Map<String, Object>> params = new ArrayList<>();
    final List<Map<String, Object>> locals = new ArrayList<>();
    final List<Map<String, Object>> body = new ArrayList<>();
    final List<E> stack = new ArrayList<>();
    Integer line = null;
    int temps = 0;
    boolean retZ;

    Relift(Map<String, byte[]> classes, String id) {
        this.id = id;
        String cls = id.substring(0, id.indexOf('#')).replace('.', '/');
        String rest = id.substring(id.indexOf('#') + 1);
        String name = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
        byte[] bytes = classes.get(cls);
        if (bytes == null) throw new IllegalStateException(id + ": no class " + cls);
        cn = new ClassNode();
        new ClassReader(bytes).accept(cn, 0);
        mn = cn.methods.stream().filter(m -> m.name.equals(name) && m.desc.equals(desc)).findFirst()
                .orElseThrow(() -> new IllegalStateException(id + ": no such method"));
        if (mn.localVariables != null) for (LocalVariableNode v : mn.localVariables) {
            lvtBySlot.merge(v.index, new LocalVariableNode[] {v}, (o, n) -> { LocalVariableNode[] r = Arrays.copyOf(o, o.length + 1); r[o.length] = n[0]; return r; });
        }
    }

    Map<String, Object> run() {
        List<Reason> reasons = refusal();
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", id);
        m.put("compiler", compiler);
        if (!reasons.isEmpty()) {
            List<Object> rs = new ArrayList<>();
            for (Reason r : reasons) rs.add(json(r));
            m.put("refused", rs);
            return m;
        }
        translate();
        m.put("params", params);
        Map<String, Object> ret = new LinkedHashMap<>();
        ret.put("type", Type.getReturnType(mn.desc).getDescriptor());
        ret.put("nullable", Boolean.FALSE);
        ret.put("unsigned", Boolean.FALSE);
        m.put("ret", ret);
        m.put("locals", locals);
        m.put("body", body);
        return m;
    }

    /** A reason as a record of the document (section 7). */
    static Map<String, Object> json(Reason r) {
        Map<String, Object> x = new LinkedHashMap<>();
        x.put("code", r.code());
        if (r.detail() != null) x.put("detail", r.detail());
        if (r.at() != null) x.put("at", (long) r.at());
        if (r.line() != null) x.put("line", (long) r.line());
        return x;
    }

    /** The offsets of the method's {@code invokestatic} instructions: each is a reason of this M1 reader; the M2 lifter refuses only those of L19's row. */
    Set<Long> callOffsets() {
        Set<Long> s = new HashSet<>();
        Map<AbstractInsnNode, Integer> at = offsets();
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() == Opcodes.INVOKESTATIC) s.add((long) at.get(n));
        return s;
    }

    /**
     * Section 7 step 2 (L14) on the whole instruction set, for the M1-S1 judge's reading of a method the M2 lifter owns: the reason
     * the unreachable row gives, {@code UNSUPPORTED_INSN:<mnemonic>} of the lowest-offset instruction no path from the first reaches,
     * or null when every instruction is reached. Paths follow fall-through, the targets of branches, {@code goto} and the switches;
     * nothing follows a return, {@code athrow} or {@code ret} (exception handlers are a step 1 reason and are not followed; {@code jsr}
     * and {@code ret} are step 1 reasons too). {@link #refusal()} keeps M1's reading (straight-line code: the instruction after a return).
     */
    Reason unreachable() {
        Set<AbstractInsnNode> seen = new HashSet<>();
        Deque<AbstractInsnNode> todo = new ArrayDeque<>();
        java.util.function.Consumer<AbstractInsnNode> add = n -> { if (n != null) todo.push(n); };
        add.accept(mn.instructions.getFirst());
        while (!todo.isEmpty()) {
            AbstractInsnNode n = todo.pop();
            while (n != null && n.getOpcode() < 0) n = n.getNext();   // labels, line numbers and frames are not instructions
            if (n == null || !seen.add(n)) continue;
            int op = n.getOpcode();
            switch (n) {
                case JumpInsnNode j -> { add.accept(j.label); if (op != Opcodes.GOTO && op != Opcodes.JSR) add.accept(n.getNext()); }
                case TableSwitchInsnNode t -> { add.accept(t.dflt); t.labels.forEach(add); }
                case LookupSwitchInsnNode l -> { add.accept(l.dflt); l.labels.forEach(add); }
                default -> { if (!(op >= Opcodes.IRETURN && op <= Opcodes.RETURN) && op != Opcodes.ATHROW && op != Opcodes.RET) add.accept(n.getNext()); }
            }
        }
        Map<AbstractInsnNode, Integer> at = offsets(), lines = lines();
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext())
            if (n.getOpcode() >= 0 && !seen.contains(n)) return new Reason("UNSUPPORTED_INSN", mnemonic(n), at.get(n), lines.get(n));
        return null;
    }

    // ------------------------------------------------------------------ section 7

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
            Opcodes.IRETURN, Opcodes.LRETURN));

    static String mnemonic(AbstractInsnNode n) { return Printer.OPCODES[n.getOpcode()].toLowerCase(java.util.Locale.ROOT); }

    List<Reason> refusal() {
        Set<String> seen = new HashSet<>();
        List<Reason> rs = new ArrayList<>();
        java.util.function.Consumer<Reason> add = r -> { if (seen.add(r.code() + "\u0000" + r.detail() + "\u0000" + r.at())) rs.add(r); };
        List<Type> types = new ArrayList<>(Arrays.asList(Type.getArgumentTypes(mn.desc)));
        types.add(Type.getReturnType(mn.desc));
        for (Type t : types) {
            String d = t.getDescriptor();
            if (d.equals("F") || d.equals("D")) add.accept(new Reason("FLOAT", d, null, null));
            else if (!d.equals("Z") && !d.equals("I") && !d.equals("J")) add.accept(new Reason("UNSUPPORTED_TYPE", d, null, null));
        }
        if ((mn.access & Opcodes.ACC_STATIC) == 0) add.accept(new Reason("UNSUPPORTED_TYPE", "L" + cn.name + ";", null, null));
        if ((mn.access & Opcodes.ACC_SYNCHRONIZED) != 0) add.accept(new Reason("MONITOR", null, null, null));
        Map<AbstractInsnNode, Integer> at = offsets();
        Map<AbstractInsnNode, Integer> lines = lines();
        if (mn.tryCatchBlocks != null && !mn.tryCatchBlocks.isEmpty()) {
            LabelNode h = mn.tryCatchBlocks.get(0).handler;
            add.accept(new Reason("EXCEPTION_HANDLER", null, at.get(h), lines.get(h)));
        }
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) {
            int op = n.getOpcode();
            if (op < 0) continue;
            Integer a = at.get(n), l = lines.get(n);
            if (op == Opcodes.MONITORENTER || op == Opcodes.MONITOREXIT) add.accept(new Reason("MONITOR", null, a, l));
            else if (op == Opcodes.INVOKEDYNAMIC) add.accept(new Reason("INVOKEDYNAMIC", null, a, l));
            else if (FLOAT_KIND.contains(op)) add.accept(new Reason("FLOAT", mnemonic(n), a, l));
            else if (op == Opcodes.LDC) {
                Object c = ((LdcInsnNode) n).cst;
                if (c instanceof Float || c instanceof Double) add.accept(new Reason("FLOAT", "ldc", a, l));
                else if (!(c instanceof Integer) && !(c instanceof Long)) add.accept(new Reason("UNSUPPORTED_INSN", "ldc", a, l));
            } else if (!TRANSLATED.contains(op)) add.accept(new Reason("UNSUPPORTED_INSN", mnemonic(n), a, l));
        }
        if (rs.isEmpty()) {
            boolean returned = false;
            for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) {
                int op = n.getOpcode();
                if (op < 0) continue;
                if (returned) { add.accept(new Reason("UNSUPPORTED_INSN", mnemonic(n), at.get(n), lines.get(n))); break; }
                if (op == Opcodes.IRETURN || op == Opcodes.LRETURN) returned = true;
            }
        }
        rs.sort((x, y) -> {
            if ((x.at() == null) != (y.at() == null)) return x.at() == null ? -1 : 1;
            if (x.at() != null && !x.at().equals(y.at())) return Integer.compare(x.at(), y.at());
            int c = compareCodePoints(x.code(), y.code());
            if (c != 0) return c;
            if ((x.detail() == null) != (y.detail() == null)) return x.detail() == null ? -1 : 1;
            return x.detail() == null ? 0 : compareCodePoints(x.detail(), y.detail());
        });
        return rs;
    }

    /** L10: the line of each instruction and label (the last LineNumberNode before it; 0 is no line). */
    Map<AbstractInsnNode, Integer> lines() {
        Map<AbstractInsnNode, Integer> m = new HashMap<>();
        Integer cur = null;
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) {
            if (n instanceof LineNumberNode ln) cur = ln.line == 0 ? null : ln.line;
            else if (cur != null) m.put(n, cur);
        }
        // a label's line is that of the instruction at its offset (the handler's first instruction)
        Integer pending = null;
        for (AbstractInsnNode n = mn.instructions.getLast(); n != null; n = n.getPrevious()) {
            if (n.getOpcode() >= 0) pending = m.get(n);
            else if (n instanceof LabelNode && pending != null) m.put(n, pending);
        }
        return m;
    }

    /** M4-T2a step-5 fourth sweep: the instruction at a bytecode offset ({@link #offsets()}), or null. */
    AbstractInsnNode insnAt(int offset) {
        Map<AbstractInsnNode, Integer> at = offsets();
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() >= 0 && at.get(n) == offset) return n;
        return null;
    }

    /** M4-T2a step-5 fourth sweep: the labels where a block of L14 starts: the targets of branches, {@code goto} and the switches, and the handlers. */
    Set<LabelNode> blockLabels() {
        Set<LabelNode> s = new HashSet<>();
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) {
            if (n instanceof JumpInsnNode j) s.add(j.label);
            else if (n instanceof TableSwitchInsnNode t) { s.add(t.dflt); s.addAll(t.labels); }
            else if (n instanceof LookupSwitchInsnNode l) { s.add(l.dflt); s.addAll(l.labels); }
        }
        if (mn.tryCatchBlocks != null) for (var t : mn.tryCatchBlocks) s.add(t.handler);
        return s;
    }

    /** Bytecode offsets by instruction size (the tree API has none, ir-spec A4). javac's short forms are assumed. */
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
            case JumpInsnNode j -> (j.getOpcode() == Opcodes.GOTO || j.getOpcode() == Opcodes.JSR) && false ? 5 : 3;
            case LdcInsnNode l -> l.cst instanceof Long || l.cst instanceof Double ? 3 : 2;   // ldc_w (index > 255) is not told apart: small pools only
            case IincInsnNode i -> i.var > 255 || i.incr < -128 || i.incr > 127 ? 6 : 3;
            case TableSwitchInsnNode t -> 1 + (3 - offset % 4) + 12 + 4 * (t.max - t.min + 1);
            case LookupSwitchInsnNode l -> 1 + (3 - offset % 4) + 8 + 8 * l.keys.size();
            case MultiANewArrayInsnNode a -> 4;
            default -> throw new IllegalStateException("instruction kind " + n.getClass());
        };
    }

    // ------------------------------------------------------------------ section 6

    void translate() {
        Type[] ps = Type.getArgumentTypes(mn.desc);
        retZ = Type.getReturnType(mn.desc).getDescriptor().equals("Z");
        LabelNode first = null;
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null && first == null; n = n.getNext()) if (n instanceof LabelNode l) first = l;
        // 2.5: parameters first
        int slot = 0;
        List<int[]> zCopies = new ArrayList<>();
        List<String> pnames = new ArrayList<>();
        for (int i = 0; i < ps.length; i++) {
            String t = ps[i].getDescriptor();
            String n = unique(sanitize(lvtName(slot, first).orElse("p" + i)));
            Map<String, Object> p = new LinkedHashMap<>();
            p.put("name", n); p.put("type", t); p.put("nullable", Boolean.FALSE); p.put("unsigned", Boolean.FALSE);
            params.add(p);
            pnames.add(n);
            if (t.equals("Z")) zCopies.add(new int[] {slot, i});
            else { slotLocal.put(key(slot, t), n); typeOfLocal.put(n, t); }
            slot += t.equals("J") ? 2 : 1;
        }
        // L7: the copies, in parameter order, named like the parameter, no line
        for (int[] z : zCopies) {
            String copy = unique(pnames.get(z[1]));
            typeOfLocal.put(copy, "I");
            slotLocal.put(key(z[0], "I"), copy);
            local(copy, "I");
            body.add(assign(copy, new Conv("ofBool", new Load(pnames.get(z[1]))), null));
        }
        for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) step(n);
    }

    static long key(int slot, String type) { return slot * 2L + (type.equals("J") ? 1 : 0); }

    Optional<String> lvtName(int slot, LabelNode start) {
        LocalVariableNode[] vs = lvtBySlot.get(slot);
        if (vs == null) return Optional.empty();
        for (LocalVariableNode v : vs) if (v.start == start) return Optional.of(v.name);
        return Optional.empty();
    }

    /** 2.5 step 1 for a local: the entry for the slot that starts at the instruction after its first store. */
    Optional<String> lvtNameAfter(AbstractInsnNode store, int slot) {
        AbstractInsnNode next = store.getNext();
        while (next instanceof LineNumberNode || next instanceof FrameNode) next = next.getNext();
        return next instanceof LabelNode l ? lvtName(slot, l) : Optional.empty();
    }

    static String sanitize(String s) {
        StringBuilder sb = new StringBuilder();
        s.codePoints().forEach(c -> sb.append(c < 128 && (Character.isLetterOrDigit(c) || c == '_') ? (char) c : '_'));
        if (sb.isEmpty() || Character.isDigit(sb.charAt(0))) sb.insert(0, '_');
        return sb.toString();
    }

    String unique(String n) {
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

    /** L3's and L13's store: assign(t, e) at the current instruction, and load t in its place. */
    E store(E e) {
        String t = unique("t" + (++temps));
        String ty = typeOf(e);
        typeOfLocal.put(t, ty);
        local(t, ty);
        body.add(assign(t, e, line));
        return new Load(t);
    }

    E pop() { return stack.remove(stack.size() - 1); }
    E peek(int fromTop) { return stack.get(stack.size() - 1 - fromTop); }
    int cat(E e) { return typeOf(e).equals("J") ? 2 : 1; }

    /** Before a dup copies an entry of more than 256 nodes (L3), the entry is stored and the load copied. */
    void bound(int fromTop) {
        E e = peek(fromTop);
        if (nodes(e) > 256) stack.set(stack.size() - 1 - fromTop, store(e));
    }

    void step(AbstractInsnNode n) {
        switch (n) {
            case LabelNode l -> {}
            case FrameNode f -> {}
            case LineNumberNode ln -> line = ln.line == 0 ? null : ln.line;
            case InsnNode x when x.getOpcode() >= Opcodes.ICONST_M1 && x.getOpcode() <= Opcodes.ICONST_5 -> stack.add(new Const("I", Integer.toString(x.getOpcode() - Opcodes.ICONST_0)));
            case InsnNode x when x.getOpcode() == Opcodes.LCONST_0 || x.getOpcode() == Opcodes.LCONST_1 -> stack.add(new Const("J", Integer.toString(x.getOpcode() - Opcodes.LCONST_0)));
            case IntInsnNode x -> stack.add(new Const("I", Integer.toString(x.operand)));
            case LdcInsnNode x -> stack.add(x.cst instanceof Long l ? new Const("J", l.toString()) : new Const("I", x.cst.toString()));
            case VarInsnNode v when v.getOpcode() == Opcodes.ILOAD || v.getOpcode() == Opcodes.LLOAD -> {
                String name = slotLocal.get(key(v.var, v.getOpcode() == Opcodes.LLOAD ? "J" : "I"));
                if (name == null) throw new IllegalStateException(id + ": load of slot " + v.var + " that holds nothing (does not verify)");
                stack.add(new Load(name));
            }
            case VarInsnNode v when v.getOpcode() == Opcodes.ISTORE || v.getOpcode() == Opcodes.LSTORE -> {
                String type = v.getOpcode() == Opcodes.LSTORE ? "J" : "I";
                E value = pop();
                String name = slotLocal.get(key(v.var, type));
                if (name != null) freshness(name);
                else {
                    name = unique(sanitize(lvtNameAfter(v, v.var).orElse("l" + v.var)));
                    slotLocal.put(key(v.var, type), name);
                    typeOfLocal.put(name, type);
                    local(name, type);
                }
                body.add(assign(name, value, line));
            }
            case IincInsnNode x -> {
                String name = slotLocal.get(key(x.var, "I"));
                if (name == null) throw new IllegalStateException(id + ": iinc of slot " + x.var + " that holds nothing");
                freshness(name);
                body.add(assign(name, new Bin("iadd", new Load(name), new Const("I", Integer.toString(x.incr))), line));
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
                    body.add(c);
                }
                stack.add(new Bin(mnemonic(x), left, right));
            }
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
            case InsnNode x when x.getOpcode() == Opcodes.IRETURN || x.getOpcode() == Opcodes.LRETURN -> {
                E v = pop();
                if (retZ) { if (depth(v) == 64) v = store(v); v = new Conv("toBool", v); }
                Map<String, Object> r = new LinkedHashMap<>();
                r.put("k", "return"); r.put("value", json(v));
                if (line != null) r.put("line", (long) line);
                body.add(r);
            }
            default -> throw new IllegalStateException(id + ": instruction not in section 6: " + mnemonic(n));
        }
    }

    void push(E... es) { stack.addAll(Arrays.asList(es)); }

    /** L3: every entry that reads the local about to be assigned is stored first, from the bottom of the stack to the top. */
    void freshness(String name) {
        for (int k = 0; k < stack.size(); k++) if (reads(stack.get(k), name)) stack.set(k, store(stack.get(k)));
    }

    // ------------------------------------------------------------------ trees

    String typeOf(E e) {
        return switch (e) {
            case Const c -> c.type();
            case Load l -> typeOfLocal.get(l.name());
            case Un u -> u.op().equals("lneg") ? "J" : "I";
            case Conv c -> c.op().equals("i2l") ? "J" : "I";
            case Bin b -> b.op().startsWith("l") ? "J" : "I";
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

    // ------------------------------------------------------------------ entries of a fixture (docs/fixture-format.md 4 and 8)

    /** The judged methods: the header's `method:` selectors, else every method of the primary class but constructors, clinit, synthetic and bridge ones. */
    public static List<String> entries(Map<String, byte[]> classes, String primaryInternal, List<String> selectors) {
        ClassNode cn = new ClassNode();
        byte[] bytes = classes.get(primaryInternal);
        if (bytes == null) throw new IllegalStateException("no primary class " + primaryInternal + " among " + new TreeMap<>(classes).keySet());
        new ClassReader(bytes).accept(cn, ClassReader.SKIP_CODE);
        List<String> ids = new ArrayList<>();
        if (selectors.isEmpty()) {
            for (MethodNode m : cn.methods) {
                if (m.name.startsWith("<") || (m.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0) continue;
                if ((m.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0) continue;
                ids.add(cn.name.replace('/', '.') + "#" + m.name + m.desc);
            }
            return ids;
        }
        String pkg = primaryInternal.contains("/") ? primaryInternal.substring(0, primaryInternal.lastIndexOf('/') + 1) : "";
        for (String sel : selectors) {
            String clsInternal = primaryInternal, rest = sel;
            if (sel.contains("#")) {
                String c = sel.substring(0, sel.indexOf('#'));
                clsInternal = c.contains(".") ? c.replace('.', '/') : pkg + c;
                rest = sel.substring(sel.indexOf('#') + 1);
            }
            String name = rest.contains("(") ? rest.substring(0, rest.indexOf('(')) : rest;
            String desc = rest.contains("(") ? rest.substring(rest.indexOf('(')) : null;
            ClassNode c = new ClassNode();
            byte[] b = classes.get(clsInternal);
            if (b == null) throw new IllegalStateException("selector " + sel + ": no class " + clsInternal);
            new ClassReader(b).accept(c, ClassReader.SKIP_CODE);
            List<MethodNode> hits = new ArrayList<>();
            for (MethodNode m : c.methods) if (m.name.equals(name) && (desc == null || m.desc.equals(desc))) hits.add(m);
            if (hits.size() != 1) throw new IllegalStateException("selector " + sel + " matches " + hits.size() + " methods");
            ids.add(c.name.replace('/', '.') + "#" + hits.get(0).name + hits.get(0).desc);
        }
        return ids;
    }

    /**
     * Compiles one fixture alone with {@link #compiler} and returns its classes by internal name: `javac -g --release 21
     * -proc:none -encoding UTF-8`, or ECJ's BatchCompiler (on the class path) with the flags of docs/fixture-format.md section 5
     * (`--release 21 -g -proc:none -encoding UTF-8 -nowarn -Xemacs`), found by reflection so that the tools compile without it.
     */
    public static Map<String, byte[]> compile(Path src, Path dir) throws Exception {
        Files.createDirectories(dir);
        java.io.ByteArrayOutputStream err = new java.io.ByteArrayOutputStream();
        if (compiler.equals("ecj")) {
            Class<?> batch = Class.forName("org.eclipse.jdt.core.compiler.batch.BatchCompiler");
            Class<?> progress = Class.forName("org.eclipse.jdt.core.compiler.CompilationProgress");
            java.lang.reflect.Method m = batch.getMethod("compile", String[].class, java.io.PrintWriter.class, java.io.PrintWriter.class, progress);
            String[] args = {"--release", "21", "-g", "-proc:none", "-encoding", "UTF-8", "-nowarn", "-Xemacs", "-d", dir.toString(), src.toString()};
            java.io.PrintWriter w = new java.io.PrintWriter(err, true, StandardCharsets.UTF_8);
            boolean ok = (Boolean) m.invoke(null, args, w, w, null);
            w.flush();
            if (!ok) throw new IllegalStateException("ecj failed on " + src + ":\n" + err.toString(StandardCharsets.UTF_8));
        } else if (compiler.equals("javac")) {
            var javac = javax.tools.ToolProvider.getSystemJavaCompiler();
            int rc = javac.run(null, err, err, "-g", "--release", "21", "-proc:none", "-encoding", "UTF-8", "-d", dir.toString(), src.toString());
            if (rc != 0) throw new IllegalStateException("javac failed on " + src + ":\n" + err.toString(StandardCharsets.UTF_8));
        } else throw new IllegalStateException("no compiler " + compiler + " in this judge");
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
