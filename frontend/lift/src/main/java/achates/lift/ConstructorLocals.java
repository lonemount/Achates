package achates.lift;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.analysis.SourceValue;

/**
 * The reference definitions that can reach a slot-0 load (L1, L30), attached to the existing one-pass word scan. A definition
 * is a descriptor/class label, a local or incoming-word reference, or an array-element reference. Joins connect definitions;
 * queries walk that immutable graph. No instruction is executed again and no fixpoint over method values is run (L12).
 * Expression origins remain separate: an incoming word and a load of another local never become load this (L15).
 */
final class ConstructorLocals implements Opcodes {
    static final Type UNKNOWN = Type.VOID_TYPE;

    static final class Origin {
        final Type type;
        boolean element;
        final List<Origin> inputs = new ArrayList<>();
        Origin(Type type) { this.type = type; }
        void add(Origin input) { inputs.add(input); }
    }

    static final class Value extends SourceValue {
        final Origin origin;
        Value(SourceValue value, Origin origin) { super(value.size, value.insns); this.origin = origin; }
    }

    private record Write(int at, Origin value) {}
    private record Range(int first, int end) {}
    private record RangeLocal(Range range, int slot) {}
    private record Handler(Block target, Range range, Type caught) {}
    private static final class Block {
        final int first;
        int last;
        int popped;
        long visited;
        final List<Block> predecessors = new ArrayList<>();
        final List<Block> successors = new ArrayList<>();
        final Set<Range> exceptions = new LinkedHashSet<>();
        final List<Type> catches = new ArrayList<>();
        final Map<Integer, Origin> localInputs = new HashMap<>();
        final Map<Integer, Origin> stackInputs = new HashMap<>();
        final Map<Integer, Origin> locals = new HashMap<>();
        final Map<Integer, List<Write>> writes = new HashMap<>();
        List<Origin> stack = List.of();
        Block(int first) { this.first = first; }
    }
    private record Input(Block block, int index, boolean stack, Origin origin) {}

    private final Code code;
    private final Type receiver;
    private final World world;
    private final boolean[] reachable;
    private final Block[] at;
    private final List<Block> blocks = new ArrayList<>();
    private final Map<Origin, Type> answers = new HashMap<>();
    private final Map<RangeLocal, Origin> exceptionOrigins = new HashMap<>();
    private final ArrayDeque<Input> inputs = new ArrayDeque<>();
    private final Map<Integer, Origin> parameters = new HashMap<>();
    private final Map<Integer, Origin> stores = new HashMap<>();
    private final List<Origin> slotZero = new ArrayList<>();
    private final Origin unknown;
    private Block block;
    private int instruction;
    private long visit;

    ConstructorLocals(ClassNode cn, MethodNode mn, Code code, boolean[] leaders, World world) throws LiftFailure {
        this.code = code;
        this.receiver = Type.getObjectType(cn.name);
        this.world = world;
        String id = cn.name.replace('/', '.') + "#" + mn.name + mn.desc;
        reachable = new boolean[code.size()];
        unknown = leaf(UNKNOWN);
        parameters.put(0, leaf(receiver));
        int slot = 1;
        for (Type type : StackDescriptors.method(mn.desc) ? Type.getArgumentTypes(mn.desc) : new Type[0]) {
            parameters.put(slot, leaf(reference(type)));
            slot += type.getSize();
        }
        boolean[] cuts = leaders.clone();
        for (var handler : mn.tryCatchBlocks) {
            int target = code.position(handler.handler);
            if (target < code.size()) { cuts[target] = true; }
        }
        at = new Block[code.size()];
        for (int i = 0; i < code.size(); i++) {
            if (cuts[i]) { block = new Block(i); blocks.add(block); }
            at[i] = block;
            block.last = i;
        }
        for (Block b : blocks) {
            int[] next = Flow.endsBlock(code.insns[b.last]) ? Flow.successors(id, code, b.last)
                    : b.last + 1 < code.size() ? new int[] {b.last + 1} : new int[0];
            for (int successor : next) {
                at[successor].predecessors.add(b);
                b.successors.add(at[successor]);
            }
        }
        int base = 1;
        while (base < code.size()) { base *= 2; }
        Map<Integer, List<Block>> handlers = new HashMap<>();
        List<Handler> entries = new ArrayList<>();
        for (var handler : mn.tryCatchBlocks) {
            int position = code.position(handler.handler);
            if (position == code.size()) { continue; } // No handler instruction; step 1 already refuses the exception table.
            Block target = at[position];
            int first = code.position(handler.start), end = code.position(handler.end);
            entries.add(new Handler(target, new Range(first, end),
                    objectType(handler.type == null ? "java/lang/Throwable" : handler.type)));
            // Register intervals, without expanding exception-table entries into an instruction-by-handler matrix.
            for (int left = first + base, right = end + base; left < right; left /= 2, right /= 2) {
                if ((left & 1) != 0) { handlers.computeIfAbsent(left++, ignored -> new ArrayList<>()).add(target); }
                if ((right & 1) != 0) { handlers.computeIfAbsent(--right, ignored -> new ArrayList<>()).add(target); }
            }
        }
        ArrayDeque<Block> todo = new ArrayDeque<>();
        Set<Block> seen = new HashSet<>();
        todo.add(blocks.getFirst());
        while (!todo.isEmpty()) {
            Block b = todo.remove();
            if (!seen.add(b)) { continue; }
            for (int i = b.first; i <= b.last; i++) {
                reachable[i] = true;
                for (int node = i + base; node > 0; node /= 2) {
                    List<Block> targets = handlers.remove(node);
                    if (targets != null) { todo.addAll(targets); }
                }
            }
            todo.addAll(b.successors);
        }
        // Only reachable instructions supply exception edges, including the handler's incoming stack type/height.
        int[] reached = new int[code.size() + 1];
        for (int i = 0; i < code.size(); i++) { reached[i + 1] = reached[i] + (reachable[i] ? 1 : 0); }
        for (Handler entry : entries) {
            Range range = entry.range;
            if (range.first < range.end && reached[range.end] > reached[range.first]) {
                entry.target.exceptions.add(range);
                entry.target.catches.add(entry.caught);
            }
        }
        for (Block b : blocks) {
            b.predecessors.removeIf(p -> !reachable[p.first]);
            if (!reachable[b.first]) { b.successors.clear(); }
        }
    }

    private static Type objectType(String name) {
        String descriptor = name.startsWith("[") ? name : "L" + name + ";";
        return StackDescriptors.field(descriptor) ? Type.getType(descriptor) : UNKNOWN;
    }
    private static Type reference(Type type) {
        return type.getSort() == Type.OBJECT || type.getSort() == Type.ARRAY ? type : UNKNOWN;
    }
    Origin leaf(Type type) { return new Origin(type); }
    private Origin phi() { return leaf(null); }
    static Origin origin(SourceValue value, Origin unknown) { return value instanceof Value v ? v.origin : unknown; }
    private Origin input(Block b, int index, boolean stack) {
        // Section 7 still scans dead instructions. Their block-local expressions start from L30's parameters, with no
        // dataflow definition or phi: neither a dead predecessor nor a dead handler range can supply an input.
        if (!reachable[b.first]) { return stack ? unknown : parameters.getOrDefault(index, unknown); }
        Map<Integer, Origin> map = stack ? b.stackInputs : b.localInputs;
        Origin value = map.get(index);
        if (value == null) {
            value = phi(); map.put(index, value); inputs.add(new Input(b, index, stack, value));
        }
        return value;
    }
    private Origin local(Block b, int slot) { Origin value = b.locals.get(slot); return value == null ? input(b, slot, false) : value; }
    SourceValue local(int slot) { return new Value(new SourceValue(1), local(block, slot)); }
    void store(int slot, SourceValue value) {
        Origin node = origin(value, unknown);
        block.locals.put(slot, node);
        // Keep the block-local L3 freshness check even in dead code; publish definitions to the graph only on live code.
        if (reachable[instruction]) { block.writes.computeIfAbsent(slot, ignored -> new ArrayList<>()).add(new Write(instruction, node)); }
        if (slot == 0 && code.insns[instruction].getOpcode() == ASTORE) { stores.put(instruction, node); }
    }
    SourceValue incoming() { return new Value(new SourceValue(1), input(block, block.popped++, true)); }
    void begin(int i) {
        instruction = i;
        block = at[i];
        if (reachable[i]) { slotZero.add(local(block, 0)); }
    }
    boolean ends(int i) { return at[i].last == i; }
    void finish(int i, List<SourceValue> stack) {
        if (reachable[i] && at[i].last == i) { block.stack = stack.stream().map(v -> origin(v, unknown)).toList(); }
    }
    SourceValue copy(SourceValue value, SourceValue expression) {
        return new Value(expression, origin(value, unknown));
    }
    SourceValue produced(AbstractInsnNode insn, SourceValue value) {
        Type type = UNKNOWN;
        int op = insn.getOpcode();
        if (op == ACONST_NULL) { type = TypeAnalysis.NULL_TYPE; }
        else if (insn instanceof LdcInsnNode ldc && ldc.cst instanceof ConstantDynamic c) { type = reference(Type.getType(c.getDescriptor())); }
        else if (insn instanceof FieldInsnNode field) { type = reference(Type.getType(field.desc)); }
        else if (insn instanceof MethodInsnNode call) { type = reference(Type.getReturnType(call.desc)); }
        else if (insn instanceof InvokeDynamicInsnNode call) { type = reference(Type.getReturnType(call.desc)); }
        else if (insn instanceof MultiANewArrayInsnNode array && StackDescriptors.field(array.desc)) { type = reference(Type.getType(array.desc)); }
        else if (insn instanceof TypeInsnNode t && op == NEW) { type = objectType(t.desc); }
        else if (insn instanceof TypeInsnNode t && op == ANEWARRAY) {
            Type component = objectType(t.desc);
            String descriptor = "[" + component.getDescriptor();
            if (component != UNKNOWN && StackDescriptors.field(descriptor)) { type = Type.getType(descriptor); }
        }
        else if (insn instanceof IntInsnNode n && op == NEWARRAY) {
            type = Type.getType("[" + switch (n.operand) {
                case T_BOOLEAN -> "Z"; case T_BYTE -> "B"; case T_CHAR -> "C"; case T_SHORT -> "S";
                case T_INT -> "I"; case T_LONG -> "J"; case T_FLOAT -> "F"; case T_DOUBLE -> "D"; default -> "Ljava/lang/Object;";
            });
        }
        return new Value(value, leaf(type));
    }
    SourceValue element(SourceValue array, SourceValue expression) {
        Origin node = phi(); node.element = true; node.add(origin(array, unknown));
        return new Value(expression, node);
    }
    private Origin outgoingLocal(Block b, int slot) {
        // A chain with no definition needs no phi per (block, slot). Only joins and actual definitions enter the graph.
        long stamp = ++visit;
        while (true) {
            Origin value = b.locals.get(slot);
            if (value != null) { return value; }
            if (b.first == 0) { return parameters.getOrDefault(slot, unknown); }
            if (!b.exceptions.isEmpty() || b.predecessors.size() != 1) { return input(b, slot, false); }
            if (b.visited == stamp) { return unknown; } // a source-free cycle supplies no proof
            b.visited = stamp;
            b = b.predecessors.getFirst();
        }
    }
    private Origin before(int i, int slot) {
        Block b = at[i];
        List<Write> writes = b.writes.getOrDefault(slot, List.of());
        for (int j = writes.size() - 1; j >= 0; j--) { if (writes.get(j).at < i) { return writes.get(j).value; } }
        return input(b, slot, false);
    }

    private boolean consistentHeights() {
        Map<Block, Integer> heights = new HashMap<>();
        ArrayDeque<Block> todo = new ArrayDeque<>();
        heights.put(blocks.getFirst(), 0); todo.add(blocks.getFirst());
        for (Block b : blocks) {
            if (reachable[b.first] && !b.catches.isEmpty()) {
                Integer old = heights.putIfAbsent(b, 1);
                if (old != null && old != 1) { return false; }
                if (old == null) { todo.add(b); }
            }
        }
        while (!todo.isEmpty()) {
            Block b = todo.remove();
            int start = heights.get(b);
            if (start < b.popped) { return false; }
            int end = start - b.popped + b.stack.size();
            for (Block next : b.successors) {
                Integer old = heights.putIfAbsent(next, end);
                if (old != null && old != end) { return false; }
                if (old == null) { todo.add(next); }
            }
        }
        return true;
    }

    void connect() {
        boolean heights = consistentHeights();
        while (!inputs.isEmpty()) {
            Input in = inputs.remove(); Block b = in.block;
            if (in.stack) {
                // No expression proof is carried across this edge; only a local's later slot/type identity needs the value's type.
                if (!heights || in.index > 2 * code.size() + 6) { in.origin.add(unknown); continue; }
                if (b.first == 0) { in.origin.add(unknown); }
                for (Type caught : b.catches) { in.origin.add(leaf(in.index == 0 ? caught : UNKNOWN)); }
                for (Block p : b.predecessors) {
                    if (!reachable[p.first]) { continue; }
                    int index = p.stack.size() - 1 - in.index;
                    in.origin.add(index >= 0 ? p.stack.get(index) : input(p, -index - 1 + p.popped, true));
                }
            } else {
                if (b.first == 0) { in.origin.add(parameters.getOrDefault(in.index, unknown)); }
                for (Block p : b.predecessors) { if (reachable[p.first]) { in.origin.add(outgoingLocal(p, in.index)); } }
                for (Range range : b.exceptions) {
                    RangeLocal key = new RangeLocal(range, in.index);
                    Origin origins = exceptionOrigins.get(key);
                    if (origins == null) {
                        origins = phi(); exceptionOrigins.put(key, origins);
                        Set<Origin> values = new LinkedHashSet<>();
                        for (int i = range.first; i < range.end; i++) { if (reachable[i]) { values.add(before(i, in.index)); } }
                        for (Origin value : values) { origins.add(value); }
                    }
                    in.origin.add(origins);
                }
            }
            if (in.origin.inputs.isEmpty()) { in.origin.add(unknown); }
        }
    }

    private Type referenceType(Origin origin) {
        if (origin.type != null) { return origin.type; }
        Type cached = answers.get(origin);
        if (cached != null) { return cached; }
        // Immutable value definitions, queried by graph reachability. No type/value fixpoint or repeated instruction execution.
        record Read(Origin origin, int elements) {}
        Set<Read> seen = new HashSet<>();
        ArrayDeque<Read> todo = new ArrayDeque<>();
        todo.add(new Read(origin, 0));
        Type result = null;
        while (!todo.isEmpty()) {
            Read read = todo.remove();
            if (!seen.add(read)) { continue; }
            Origin node = read.origin;
            if (read.elements > 255) { result = UNKNOWN; break; } // no JVM array has more dimensions
            if (node.type != null) {
                Type type = node.type;
                if (read.elements > 0 && !TypeAnalysis.NULL_TYPE.equals(type)) {
                    type = type.getSort() == Type.ARRAY && type.getDimensions() >= read.elements
                            ? reference(Type.getType(type.getDescriptor().substring(read.elements))) : UNKNOWN;
                }
                result = result == null ? type : merge(result, type);
                if (UNKNOWN.equals(result)) { break; }
            } else {
                for (Origin input : node.inputs) { todo.add(new Read(input, read.elements + (node.element ? 1 : 0))); }
            }
        }
        result = result == null ? UNKNOWN : result;
        answers.put(origin, result);
        return result;
    }
    private static Type merge(Type a, Type b) {
        if (a.equals(b)) { return a; }
        if (a.equals(UNKNOWN) || b.equals(UNKNOWN)) { return UNKNOWN; }
        return TypeAnalysis.mergeTypes(a, b);
    }
    boolean isThis(SourceValue value) { return receiver.equals(referenceType(origin(value, unknown))); }
    boolean materializes(int i) throws LiftFailure {
        Origin stored = stores.get(i);
        if (stored == null) { return false; }
        Type storedType = referenceType(stored);
        if (receiver.equals(storedType)) { return true; }
        if (!TypeAnalysis.NULL_TYPE.equals(storedType)) { return false; }
        // L22: a null store assigns this only when it is the slot's one IR reference type.
        for (Origin value : slotZero) {
            Type type = referenceType(value);
            if (!receiver.equals(type)) {
                var kind = TypeAnalysis.kind(type, world);
                if (kind.isArray() || kind.isClass()) { return false; }
            }
        }
        return true;
    }
}
