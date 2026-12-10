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
 * SCRATCH, M2-T1a: a literal lifter of docs/ir-spec.md section 6 (L1 to L13 and the M2 rules L14 on) that stops at the block
 * form (section 13.1). Expressions are JSON maps. Written to check the spec, not to be kept.
 */
final class BlockLifter {
    static final int N = 64;
    static final int MAX_COPY = 256;

    record Reason(String code, String detail, Integer at, Integer line) {}

    record Call(String target, int at, int line, boolean zParam, boolean idFits) {}

    static final class Entry {
        final Object expr;
        final char type;
        final Set<String> reads;
        final int nodes;
        final int depth;

        Entry(Object expr, char type, Set<String> reads, int nodes, int depth) {
            this.expr = expr;
            this.type = type;
            this.reads = reads;
            this.nodes = nodes;
            this.depth = depth;
        }

        int words() {
            return type == 'J' ? 2 : 1;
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
        char ret;
        List<Map<String, Object>> locals = new ArrayList<>(); // creation order
        List<Block> blocks = new ArrayList<>();
    }

    // ---------------------------------------------------------------- scan: reasons of section 7

    static List<Reason> ownReasons(ClassNode cn, MethodNode mn, Code code, List<Call> calls) {
        TreeSet<Reason> reasons = new TreeSet<>(BlockLifter::compare);
        for (Type t : Type.getArgumentTypes(mn.desc)) {
            typeReason(reasons, t);
        }
        typeReason(reasons, Type.getReturnType(mn.desc));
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
            } else if (op == Opcodes.INVOKESTATIC) {
                MethodInsnNode mi = (MethodInsnNode) insn;
                String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
                boolean fits = idFits(mi.owner, mi.name, mi.desc);
                boolean z = false;
                for (Type t : Type.getArgumentTypes(mi.desc)) {
                    if (t.getSort() == Type.BOOLEAN) {
                        z = true;
                    }
                }
                if (!fits || z) {
                    reasons.add(new Reason("UNSUPPORTED_INSN", "invokestatic", at, line));
                }
                calls.add(new Call(target, at, code.line[i], z, fits));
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

    private static void typeReason(TreeSet<Reason> reasons, Type t) {
        switch (t.getSort()) {
            case Type.BOOLEAN, Type.INT, Type.LONG -> { }
            case Type.FLOAT -> reasons.add(new Reason("FLOAT", "F", null, null));
            case Type.DOUBLE -> reasons.add(new Reason("FLOAT", "D", null, null));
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
                        Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE -> true;
                default -> false;
            };
        }
        if (insn instanceof TableSwitchInsnNode || insn instanceof LookupSwitchInsnNode) {
            return true;
        }
        return switch (op) {
            case Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3,
                    Opcodes.ICONST_4, Opcodes.ICONST_5, Opcodes.LCONST_0, Opcodes.LCONST_1,
                    Opcodes.BIPUSH, Opcodes.SIPUSH,
                    Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.IINC,
                    Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2,
                    Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
                    Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB, Opcodes.IMUL, Opcodes.LMUL,
                    Opcodes.IDIV, Opcodes.LDIV, Opcodes.IREM, Opcodes.LREM, Opcodes.INEG, Opcodes.LNEG,
                    Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR, Opcodes.IUSHR, Opcodes.LUSHR,
                    Opcodes.IAND, Opcodes.LAND, Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR,
                    Opcodes.I2L, Opcodes.L2I, Opcodes.LCMP, Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.INVOKESTATIC -> true;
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
    private List<Object> zCopies;
    private int temporaries;
    private int currentLine;
    private char returnType;

    private BlockLifter(String id, MethodNode mn, Code code, Frame<BasicValue>[] frames) {
        this.id = id;
        this.mn = mn;
        this.code = code;
        this.frames = frames;
    }

    static Result lift(String id, MethodNode mn, Code code, Frame<BasicValue>[] frames) throws LiftFailure {
        BlockLifter b = new BlockLifter(id, mn, code, frames);
        b.run();
        return b.res;
    }

    private void run() throws LiftFailure {
        res.id = id;
        signature();
        // L14: leaders; the entry block (L7) comes first when there is a Z parameter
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
            } else if (op == Opcodes.IRETURN || op == Opcodes.LRETURN) {
                leader[i + 1] = true;
            }
        }
        int base = zCopies.isEmpty() ? 0 : 1;
        int[] blockOf = new int[code.size() + 1];
        java.util.Arrays.fill(blockOf, -1);
        if (base == 1) {
            Block e = new Block();
            e.id = 0;
            e.first = -1;
            e.last = -1;
            e.offset = 0;
            e.stmts.addAll(zCopies);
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

    private void signature() throws LiftFailure {
        Type[] args = Type.getArgumentTypes(mn.desc);
        List<int[]> booleans = new ArrayList<>();
        zCopies = new ArrayList<>();
        int slot = 0;
        for (int i = 0; i < args.length; i++) {
            char type = tchar(args[i]);
            String name = names.fresh(parameterBase(slot, i));
            res.params.add(o("name", name, "type", String.valueOf(type), "nullable", false, "unsigned", false));
            if (type == 'Z') {
                booleans.add(new int[] {slot, i});
            } else {
                variables.put(slot + ":" + type, name);
            }
            slot += args[i].getSize();
        }
        returnType = tchar(Type.getReturnType(mn.desc));
        res.ret = returnType;
        for (int[] z : booleans) {
            String parameter = (String) Json.m(res.params.get(z[1])).get("name");
            String copy = names.fresh(parameter);
            res.locals.add(o("name", copy, "type", "I"));
            variables.put(z[0] + ":I", copy);
            zCopies.add(o("k", "assign", "local", copy, "value", o("k", "conv", "op", "ofBool", "arg", load(parameter))));
        }
    }

    private static char tchar(Type t) throws LiftFailure {
        return switch (t.getSort()) {
            case Type.BOOLEAN -> 'Z';
            case Type.INT -> 'I';
            case Type.LONG -> 'J';
            default -> throw new LiftFailure("?", "type " + t.getDescriptor());
        };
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

    // ---- expressions

    static Object konst(char type, String v) {
        return o("k", "const", "type", String.valueOf(type), "value", v);
    }

    static Object load(String name) {
        return o("k", "load", "place", o("k", "local", "name", name));
    }

    private static Entry econst(char type, String v) {
        return new Entry(konst(type, v), type, Set.of(), 1, 1);
    }

    private static Entry eload(String name, char type) {
        return new Entry(load(name), type, Set.of(name), 1, 1);
    }

    private Object assign(String local, Object value) {
        return o("k", "assign", "local", local, "value", value, "line", line());
    }

    private Long line() {
        return currentLine == 0 ? null : (long) currentLine;
    }

    // ---- one block

    private void translateBlock(Block b, int[] blockOf) throws LiftFailure {
        out = b.stmts;
        stack = new ArrayList<>();
        Frame<BasicValue> f0 = frames[code.listIndex[b.first]];
        for (int k = 0; k < f0.getStackSize(); k++) {
            char t = TypeAnalysis.valueKind(f0.getStack(k));
            if (t != 'I' && t != 'J') {
                throw new LiftFailure(id, "a stack entry of no usable type at a join");
            }
            stack.add(eload(stackVar(k, t), t));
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
                giveBack(i, 'I');
                term = new Exit();
            } else if (op == Opcodes.LRETURN) {
                giveBack(i, 'J');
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
    private String stackVar(int pos, char type) {
        String key = pos + ":" + type;
        String name = stackVars.get(key);
        if (name == null) {
            name = names.fresh("s" + pos);
            stackVars.put(key, name);
            res.locals.add(o("name", name, "type", String.valueOf(type)));
        }
        return name;
    }

    /** L15: the flush; {@code hold} are operands of the terminator that the stores must not disturb (replaced in place). */
    private void flush(List<Entry[]> hold) {
        for (int i = 0; i < stack.size(); i++) {
            Entry e = stack.get(i);
            String name = stackVar(i, e.type);
            if (isLoadOf(e, name)) {
                continue;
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
            out.add(assign(name, e.expr));
        }
        stack.clear();
    }

    private static boolean isLoadOf(Entry e, String name) {
        Map<String, Object> m = Json.m(e.expr);
        return "load".equals(m.get("k")) && name.equals(Json.m(m.get("place")).get("name"));
    }

    // ---- terminators

    private static final Map<Integer, String> CMP = Map.ofEntries(
            Map.entry(Opcodes.IFEQ, "icmpeq"), Map.entry(Opcodes.IFNE, "icmpne"), Map.entry(Opcodes.IFLT, "icmplt"),
            Map.entry(Opcodes.IFGE, "icmpge"), Map.entry(Opcodes.IFGT, "icmpgt"), Map.entry(Opcodes.IFLE, "icmple"),
            Map.entry(Opcodes.IF_ICMPEQ, "icmpeq"), Map.entry(Opcodes.IF_ICMPNE, "icmpne"), Map.entry(Opcodes.IF_ICMPLT, "icmplt"),
            Map.entry(Opcodes.IF_ICMPGE, "icmpge"), Map.entry(Opcodes.IF_ICMPGT, "icmpgt"), Map.entry(Opcodes.IF_ICMPLE, "icmple"));

    private Term branch(int i, JumpInsnNode j, int[] blockOf) throws LiftFailure {
        int op = j.getOpcode();
        Entry right;
        Entry left;
        if (op >= Opcodes.IF_ICMPEQ && op <= Opcodes.IF_ICMPLE) {
            right = pop(i, 'I');
            left = pop(i, 'I');
        } else {
            left = pop(i, 'I');
            right = econst('I', "0");
        }
        left = bounded(left); // L13: the cmp node is built over popped entries
        right = bounded(right);
        Entry[] l = {left};
        Entry[] r = {right};
        flush(List.of(l, r));
        Map<String, Object> cond = o("k", "cmp", "op", CMP.get(op), "left", l[0].expr, "right", r[0].expr);
        return new Branch(cond, blockOf[code.position(j.label)], blockOf[i + 1], line());
    }

    private Term tableSwitch(int i, TableSwitchInsnNode ts, int[] blockOf) throws LiftFailure {
        Entry[] s = {pop(i, 'I')};
        flush(List.<Entry[]>of(s));
        List<Integer> keys = new ArrayList<>();
        List<Integer> targets = new ArrayList<>();
        for (int k = 0; k < ts.labels.size(); k++) {
            keys.add(ts.min + k);
            targets.add(blockOf[code.position(ts.labels.get(k))]);
        }
        return new Switch(s[0].expr, keys, targets, blockOf[code.position(ts.dflt)], line());
    }

    private Term lookupSwitch(int i, LookupSwitchInsnNode ls, int[] blockOf) throws LiftFailure {
        Entry[] s = {pop(i, 'I')};
        flush(List.<Entry[]>of(s));
        List<Integer> keys = new ArrayList<>(ls.keys);
        List<Integer> targets = new ArrayList<>();
        for (LabelNode l : ls.labels) {
            targets.add(blockOf[code.position(l)]);
        }
        return new Switch(s[0].expr, keys, targets, blockOf[code.position(ls.dflt)], line());
    }

    // ---- calls (L19)

    /** @return true when the next instruction is the pop that this call's statement form replaces. */
    private boolean invoke(int i, MethodInsnNode mi, Block b) throws LiftFailure {
        String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
        Type[] argTypes = Type.getArgumentTypes(mi.desc);
        Type ret = Type.getReturnType(mi.desc);
        List<Entry> args = new ArrayList<>();
        for (int k = argTypes.length - 1; k >= 0; k--) {
            args.add(0, pop(i, tchar(argTypes[k])));
        }
        List<Object> argExprs = new ArrayList<>();
        for (int k = 0; k < args.size(); k++) {
            args.set(k, bounded(args.get(k))); // L13: the call node counts one level; left to right
            argExprs.add(args.get(k).expr);
        }
        char rt = tchar(ret) == 'Z' ? 'I' : tchar(ret);
        boolean popNext = i < b.last && code.insns[i + 1].getOpcode() == (rt == 'J' ? Opcodes.POP2 : Opcodes.POP);
        if (popNext) {
            out.add(o("k", "call", "target", target, "args", argExprs, "line", line()));
            return true;
        }
        String t = names.fresh("t" + (++temporaries));
        res.locals.add(o("name", t, "type", String.valueOf(rt)));
        out.add(assign(t, o("k", "call", "target", target, "args", argExprs)));
        stack.add(eload(t, rt));
        return false;
    }

    // ---- straight-line instructions (L1 to L13)

    private void step(int i, AbstractInsnNode insn) throws LiftFailure {
        int op = insn.getOpcode();
        switch (op) {
            case Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5 ->
                    stack.add(econst('I', Integer.toString(op - Opcodes.ICONST_0)));
            case Opcodes.LCONST_0, Opcodes.LCONST_1 -> stack.add(econst('J', Integer.toString(op - Opcodes.LCONST_0)));
            case Opcodes.BIPUSH, Opcodes.SIPUSH -> stack.add(econst('I', Integer.toString(((IntInsnNode) insn).operand)));
            case Opcodes.LDC -> {
                Object cst = ((LdcInsnNode) insn).cst;
                stack.add(cst instanceof Integer v ? econst('I', v.toString()) : econst('J', cst.toString()));
            }
            case Opcodes.ILOAD -> loadSlot(i, ((VarInsnNode) insn).var, 'I');
            case Opcodes.LLOAD -> loadSlot(i, ((VarInsnNode) insn).var, 'J');
            case Opcodes.ISTORE -> store(i, ((VarInsnNode) insn).var, 'I');
            case Opcodes.LSTORE -> store(i, ((VarInsnNode) insn).var, 'J');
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
            case Opcodes.IADD -> binary(i, "iadd", 'I', 'I', 'I');
            case Opcodes.ISUB -> binary(i, "isub", 'I', 'I', 'I');
            case Opcodes.IMUL -> binary(i, "imul", 'I', 'I', 'I');
            case Opcodes.IDIV -> binary(i, "idiv", 'I', 'I', 'I');
            case Opcodes.IREM -> binary(i, "irem", 'I', 'I', 'I');
            case Opcodes.IAND -> binary(i, "iand", 'I', 'I', 'I');
            case Opcodes.IOR -> binary(i, "ior", 'I', 'I', 'I');
            case Opcodes.IXOR -> binary(i, "ixor", 'I', 'I', 'I');
            case Opcodes.ISHL -> binary(i, "ishl", 'I', 'I', 'I');
            case Opcodes.ISHR -> binary(i, "ishr", 'I', 'I', 'I');
            case Opcodes.IUSHR -> binary(i, "iushr", 'I', 'I', 'I');
            case Opcodes.LADD -> binary(i, "ladd", 'J', 'J', 'J');
            case Opcodes.LSUB -> binary(i, "lsub", 'J', 'J', 'J');
            case Opcodes.LMUL -> binary(i, "lmul", 'J', 'J', 'J');
            case Opcodes.LDIV -> binary(i, "ldiv", 'J', 'J', 'J');
            case Opcodes.LREM -> binary(i, "lrem", 'J', 'J', 'J');
            case Opcodes.LAND -> binary(i, "land", 'J', 'J', 'J');
            case Opcodes.LOR -> binary(i, "lor", 'J', 'J', 'J');
            case Opcodes.LXOR -> binary(i, "lxor", 'J', 'J', 'J');
            case Opcodes.LSHL -> binary(i, "lshl", 'J', 'I', 'J');
            case Opcodes.LSHR -> binary(i, "lshr", 'J', 'I', 'J');
            case Opcodes.LUSHR -> binary(i, "lushr", 'J', 'I', 'J');
            case Opcodes.LCMP -> binary(i, "lcmp", 'J', 'J', 'I');
            case Opcodes.INEG -> unary(i, "unop", "ineg", 'I', 'I');
            case Opcodes.LNEG -> unary(i, "unop", "lneg", 'J', 'J');
            case Opcodes.I2L -> unary(i, "conv", "i2l", 'I', 'J');
            case Opcodes.L2I -> unary(i, "conv", "l2i", 'J', 'I');
            default -> throw new LiftFailure(id, "untranslatable " + Refusal.mnemonic(op));
        }
    }

    private void loadSlot(int i, int slot, char type) throws LiftFailure {
        String name = variables.get(slot + ":" + type);
        if (name == null) {
            throw new LiftFailure(id, "load of slot " + slot + " as " + type + " that nothing gave");
        }
        stack.add(eload(name, type));
    }

    private void store(int i, int slot, char type) throws LiftFailure {
        Entry value = pop(i, type);
        String key = slot + ":" + type;
        String name = variables.get(key);
        if (name == null) {
            name = names.fresh(localBase(slot, i));
            variables.put(key, name);
            res.locals.add(o("name", name, "type", String.valueOf(type)));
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
        out.add(assign(name, o("k", "binop", "op", "iadd", "left", load(name), "right", konst('I', Integer.toString(insn.incr)))));
    }

    private void binary(int i, String op, char lt, char rt, char result) throws LiftFailure {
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

    private void unary(int i, String kind, String op, char arg, char result) throws LiftFailure {
        Entry a = bounded(pop(i, arg));
        stack.add(new Entry(o("k", kind, "op", op, "arg", a.expr), result, a.reads, 1 + a.nodes, 1 + a.depth));
    }

    private void giveBack(int i, char type) throws LiftFailure {
        Entry value = pop(i, type);
        Object result;
        if (type == 'I' && returnType == 'Z') {
            result = o("k", "conv", "op", "toBool", "arg", bounded(value).expr);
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
            if (stack.get(k).nodes > MAX_COPY) {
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
        res.locals.add(o("name", temporary, "type", String.valueOf(e.type)));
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

    private Entry pop(int i, char type) throws LiftFailure {
        if (stack.isEmpty()) {
            throw new LiftFailure(id, "empty stack at " + code.offset[i]);
        }
        Entry e = stack.remove(stack.size() - 1);
        if (e.type != type) {
            throw new LiftFailure(id, "type mismatch at " + code.offset[i] + ": wanted " + type + " have " + e.type);
        }
        return e;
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
