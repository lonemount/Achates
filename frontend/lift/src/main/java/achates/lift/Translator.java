package achates.lift;

import achates.ir.Ir;
import achates.lift.TypeAnalysis.Kind;
import achates.lift.TypeAnalysis.Sort;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LocalVariableNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * Stack elimination for a method in the subset ({@code docs/ir-spec.md} section 6, rules L1 to L29). The operand stack
 * is a stack of pending expressions, each a pure tree; an instruction that has an effect or can throw emits a statement.
 * The statements come out in the order of the instructions, so the order of effects and checks is the JVM's (section 5).
 *
 * <p>Since M3 an entry is also a reference: the load of an array local, a <em>null entry</em> (L22: {@code aconst_null}, or an
 * {@code aload} of a slot that holds only {@code null}; it has no expression and no type until the instruction that consumes it
 * gives it one), or a <em>text entry</em> (L29: the {@code ldc} of the message of a Kotlin test for {@code null}). A heap read, an
 * allocation and an {@code arraylength} are written as L23 to L26 say: the read and the allocation are statements that give a
 * temporary, {@code arraylength} the pending expression {@code alen}.
 *
 * <p>There are two ways in. {@link #lift} translates a method of M1's straight-line subset into one body, as it always did.
 * {@link #liftBlocks} translates a method with control flow into the block form ({@link BlockForm}, L14 to L18): it cuts the
 * instructions into blocks, starts each with the stack the verifier's frame has there as stack variables (L15), translates
 * the block's instructions with the same rules, and ends it with a flush and a terminator. Nothing crosses a block but the
 * stack variables and the locals, so every rule of L1 to L13 holds inside a block as in a body.
 *
 * <p>Every instruction is first checked against the verifier's frame (the analysis of {@link TypeAnalysis}): the
 * translator's stack must have the analysis' size and kinds, and each slot a load reads must have the kind the load
 * expects. The translator takes its types from the opcodes (and, for a reference, from the type of the array local) and the
 * analysis confirms them; a disagreement is a {@link LiftFailure}. The cases that the lifter refuses and not fails, because the
 * IR cannot say them (a value of another reference, a {@code null} that no instruction gives a type), are the type rows of
 * section 7, step 3 ({@link TypeRows}), asked before a method gets here: what reaches the translator and meets one is a bug.
 *
 * <p>A static call (L19, M2-T1e) is the statement {@code call} when the next instruction of its block drops the result, and
 * otherwise {@code assign(t, call)} with a fresh temporary that stands for the result on the stack. The callee's model, and
 * whether the call is linked to it, are the closure's ({@link Closure}); here the arguments are popped, bounded (L13) and
 * ordered, as the order of effects (section 5, rule 5) requires.
 *
 * <p>A method that calls a callee that cannot have a model is not translated (L19), but section 7 step 3 still asks the structurer
 * about its blocks. {@link #shape} gives the block form for that question: the same translation, with each such call given the
 * stack effect of its descriptor alone (an entry for each parameter, a {@code long} or {@code double} being one entry of two words,
 * and one for a result that is not {@code void}) and the one statement that any call has, so that the blocks, the terminators and
 * which blocks have no statement (the trivial blocks of 13.1) are those the translation would give if the callee had a model. A
 * result is an entry of the type of its descriptor when the IR has that type ({@code int} and the narrow types as {@code I},
 * {@code long}, an array of a primitive type) and an <em>opaque</em> entry otherwise ({@code float}, a class, an array of
 * classes: one word; {@code double}: two), which an {@code astore} stores nowhere and any instruction that wants a reference takes
 * as a {@code null}, so that it writes the statements it would write. The form is never a document: its only use is the verdict
 * of the structurer on its graph.
 *
 * <p>From M4 ({@link World#objects()}) an entry can also be a class type, and the translator writes what L30 to L37 say: {@code this} and the
 * class types of object classes (L30), {@code new} (L31), {@code getfield} and {@code putfield} (L32), the constructors (L33: a {@code call}
 * with {@code dispatch} {@code exact}, or no statement), {@code athrow} of an <em>exception entry</em> (L35: {@code new} of a modeled exception
 * class pushes one, its constructor initializes it, {@code athrow} ends the block with {@code throw}), {@code checkcast} (L36: no statement) and
 * the comparison of a reference with {@code null} through {@code if_acmpeq} and {@code if_acmpne} (L37). The type rows ({@link TypeRows}) have
 * refused everything else that these instructions can be, so a case that is not one of these is a failure here.
 *
 * <p>No expression it writes is deeper than {@link Ir#MAX_EXPR_DEPTH} (3.4, L13): an instruction that builds a node over a
 * popped entry of that depth stores the entry to a temporary first. It stores and never refuses, whatever the depth the
 * bytecode builds.
 */
final class Translator {
    private final Map<Integer, Ir.Call> callsByOffset = new HashMap<>();
    private final Map<Ir.Assign, Integer> narrowingOffsets = new java.util.IdentityHashMap<>();

    /** Call nodes retain their bytecode offsets for L19(d), without changing the public block form. */
    record Translation(BlockForm.Method method, Map<Integer, Ir.Call> calls, Map<Ir.Assign, Integer> narrowings) {}

    static Translation translateBlocks(String id, Ir.Compiler compiler, ClassNode cn, MethodNode mn, Code code,
            Frame<BasicValue>[] frames, World world, boolean shape) throws LiftFailure {
        Translator translator = new Translator(id, compiler, cn, mn, code, frames, shape, world);
        BlockForm.Method method = translator.runBlocks();
        return new Translation(method, Map.copyOf(translator.callsByOffset), Map.copyOf(translator.narrowingOffsets));
    }

    /**
     * Section 7's independent type rows: a projection for KS3's must-analysis when another row has already refused the method.
     * It retains the ordinary lowering of representable tests, copies and assignments. Unsupported operands carry only their
     * analysis size/type; they establish no test fact. This form is never emitted, structured or used to admit a method.
     */
    static Translation typeRows(String id, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames, World world)
            throws LiftFailure {
        Translator translator = new Translator(id, Ir.Compiler.assembler, cn, mn, code, frames, true, world);
        translator.typeRows = true;
        return new Translation(translator.runBlocks(), Map.of(), Map.copyOf(translator.narrowingOffsets));
    }
    /**
     * A stack entry that {@code dup} would copy and whose tree has more nodes than this is first stored to a temporary, so
     * that a chain of {@code dup} and arithmetic cannot double the size of the output at every step (L3 allows
     * materializing earlier; {@code docs/notes/lift.md}). {@code javac} reaches it: {@code int z = y = e;} is
     * {@code <e>; dup; istore y; istore z} (the review's {@code CopyBound.java}). It counts nodes; L13 counts levels.
     */
    static final int MAX_COPY = 256;

    /** The value of the constant {@code null} of an array type (3.2). */
    private static final String NULL_VALUE = "null";

    /** The type a null entry gets from {@code ifnull}, {@code ifnonnull} and the Kotlin tests for {@code null} (L22, L27, L29). */
    private static final Ir.ArrayType NULL_TEST_TYPE = new Ir.ArrayType(Ir.Type.I);

    /** The IR local for a pair (slot, type): L1. */
    private record SlotKey(int slot, Ir.Type type) {}

    /** What a stack entry is: a value of an IR type, a null entry (L22), a text entry (L29), or, in a shape only, an opaque result. */
    private enum Form {
        VALUE,
        NULL,
        TEXT,
        OPAQUE,
        /** An exception entry (L35): no expression and no type; {@link Entry#exn}. */
        EXN
    }

    /** The state of an exception entry (L35): the class of its {@code new} and whether a modeled constructor has initialized it. Every copy of the entry shares it. */
    private static final class Exn {
        final String className;
        boolean initialized;

        Exn(String className) {
            this.className = className;
        }
    }

    /**
     * A pending entry: the tree, its type, the IR locals it reads, its number of nodes and its depth (3.4). A {@link Form#VALUE} and
     * an {@link Form#OPAQUE} one have an expression: the opaque one (a result of a call in a shape that the IR has no type for) is the
     * load of the temporary that the call assigned, of the type {@code I} or {@code J} of its size, as it was in M2. A null or a text
     * entry has neither expression nor type.
     */
    private record Entry(Form form, Ir.Expr expr, Ir.Type type, Set<String> reads, int nodes, int depth, Exn exn) {
        Entry(Form form, Ir.Expr expr, Ir.Type type, Set<String> reads, int nodes, int depth) {
            this(form, expr, type, reads, nodes, depth, null);
        }

        Entry(Ir.Expr expr, Ir.Type type, Set<String> reads, int nodes, int depth) {
            this(Form.VALUE, expr, type, reads, nodes, depth, null);
        }

        int words() {
            return type == Ir.Type.J ? 2 : 1;
        }

        boolean isValue() {
            return form == Form.VALUE;
        }

        /** A reference that is held by no local: it is made one by the instruction that consumes it (L22). */
        boolean isNullLike() {
            return form == Form.NULL || form == Form.OPAQUE;
        }

        static Entry constant(Ir.Type type, String value) {
            return new Entry(new Ir.Const(type, value), type, Set.of(), 1, 1);
        }

        static Entry load(String name, Ir.Type type) {
            return new Entry(new Ir.Load(new Ir.LocalPlace(name)), type, Set.of(name), 1, 1);
        }

        static Entry nullEntry() {
            return new Entry(Form.NULL, null, null, Set.of(), 1, 1);
        }

        static Entry text() {
            return new Entry(Form.TEXT, null, null, Set.of(), 1, 1);
        }

        static Entry exception(Exn exn) {
            return new Entry(Form.EXN, null, null, Set.of(), 1, 1, exn);
        }

        static Entry opaque(String temporary, int words) {
            Ir.Type size = words == 2 ? Ir.Type.J : Ir.Type.I;
            return new Entry(Form.OPAQUE, new Ir.Load(new Ir.LocalPlace(temporary)), size, Set.of(temporary), 1, 1);
        }
    }

    private final String id;
    private final Ir.Compiler compiler;
    private final ClassNode cn;
    private final MethodNode mn;
    private final Code code;
    private final Frame<BasicValue>[] frames;
    private final World world;
    /** Translating the shape of a method that is not translated ({@link #shape}): calls of any signature, kinds compared by size. */
    private final boolean shape;
    /** Diagnostic projection only; the ordinary translator still requires every type row to pass. */
    private boolean typeRows;

    private final Names names = new Names();
    /** The statements of the body (M1), or of the block being translated (the block form). */
    private List<Ir.Code> out = new ArrayList<>();
    private final List<Ir.Local> locals = new ArrayList<>();
    private final Map<SlotKey, String> variables = new HashMap<>();
    /** The stack variable of each pair (position, type): L15. */
    private final Map<SlotKey, String> stackVariables = new HashMap<>();
    /** The names of the stack variables, to tell the entries that read one from the others. */
    private final Set<String> stackNames = new HashSet<>();
    /** The index of the lowest-offset store of each pair (slot, type), including L30's injections: its first store (2.5). */
    private final Map<SlotKey, Integer> firstStore = new HashMap<>();
    private final List<Entry> stack = new ArrayList<>();
    private int temporaries;
    private int currentLine;
    /** The index of the last instruction of the block being translated: the flush of L15 reads the frames of its successors. */
    private int currentLast;
    private Ir.Type returnType;
    /** The array types and class types that each slot has at some instruction (L22): what a {@code null} stored to the slot is for. */
    private final Map<Integer, Set<Ir.Type>> slotReferences;
    /** The leaders of the method (L14), for the sorting of a constructor call ({@link Constructors}); null for the translation of M1's subset. */
    private boolean[] leaders;
    /** The name of the receiver, {@code this} (2.5), in an instance method. */
    private String receiverName;

    private Translator(String id, Ir.Compiler compiler, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames, boolean shape, World world)
            throws LiftFailure {
        this.shape = shape;
        this.id = id;
        this.compiler = compiler;
        this.cn = cn;
        this.mn = mn;
        this.code = code;
        this.frames = frames;
        this.world = world;
        this.slotReferences = TypeRows.slotReferences(code, frames, world);
        for (int i = 0; i < code.size(); i++) {
            int op = code.insns[i].getOpcode();
            int slot = code.insns[i] instanceof VarInsnNode v ? v.var : -1;
            if (op == Opcodes.ISTORE || op == Opcodes.LSTORE) {
                firstStore.putIfAbsent(new SlotKey(slot, op == Opcodes.ISTORE ? Ir.Type.I : Ir.Type.J), i);
            } else if (op == Opcodes.ASTORE) {
                Optional<Ir.Type> stored = storedReferenceType(i, slot);
                if (stored.isPresent()) {
                    for (Ir.Type type : referenceStoreTypes(slot, stored.get())) {
                        firstStore.putIfAbsent(new SlotKey(slot, type), i);
                    }
                }
            }
        }
    }

    /**
     * L1/L30: a reference store updates its own (slot, type) and every node type of that slot above it in the same tree.
     * The latter are ordinary injections (ownership 3.1), so a load after a join sees this store's value. Slot types are in
     * descriptor order; keep the stored type first. Naming and translation must read the same destinations.
     */
    private List<Ir.Type> referenceStoreTypes(int slot, Ir.Type stored) throws LiftFailure {
        List<Ir.Type> types = new ArrayList<>();
        types.add(stored);
        if (stored instanceof Ir.ClassType source) {
            ClosedTrees trees = world.trees();
            for (Ir.Type type : slotReferences.getOrDefault(slot, Set.of())) {
                if (type instanceof Ir.ClassType target && !type.equals(stored)
                        && trees.node(World.internal(target.name()))
                        && trees.below(world, World.internal(source.name()), World.internal(target.name()))) {
                    types.add(type);
                }
            }
        }
        return types;
    }

    /**
     * The array or class type of the local that the {@code astore} at instruction {@code i} assigns, when it assigns one (L22): the type of
     * the entry it stores, or, for a {@code null}, the one array or class type that the slot has in the method. A {@code null} stored to a
     * slot that has no such type, or an opaque result, stores nothing; a {@code null} into a slot with two or more such types is a
     * refusal ({@link TypeRows}) and so never reaches here with a value.
     */
    private Optional<Ir.Type> storedReferenceType(int i, int slot) throws LiftFailure {
        Frame<BasicValue> f = frames[code.listIndex[i]];
        if (f == null || f.getStackSize() == 0) {
            return Optional.empty();
        }
        Kind kind = TypeAnalysis.kind(f.getStack(f.getStackSize() - 1), world);
        if (kind.isArray() || kind.isClass()) {
            return Optional.of(kind.type());
        }
        Set<Ir.Type> types = slotReferences.get(slot);
        if (kind.sort() == Sort.NULL && types != null && types.size() == 1) {
            return Optional.of(types.iterator().next());
        }
        return Optional.empty();
    }

    /** Lifts a method of the subset of M1 that {@link Refusal#reasons} found nothing to refuse, and whose analysis is {@code frames}. */
    static Ir.Lifted lift(String id, Ir.Compiler compiler, MethodNode mn, Code code, Frame<BasicValue>[] frames) throws LiftFailure {
        return new Translator(id, compiler, null, mn, code, frames, false, World.m3()).run();
    }

    /** {@link #liftBlocks(String, Ir.Compiler, ClassNode, MethodNode, Code, Frame, World)} in the world of M3 (a static method, which needs no class). */
    static BlockForm.Method liftBlocks(String id, Ir.Compiler compiler, MethodNode mn, Code code, Frame<BasicValue>[] frames) throws LiftFailure {
        return liftBlocks(id, compiler, null, mn, code, frames, World.m3());
    }

    /** {@link #shape(String, Ir.Compiler, ClassNode, MethodNode, Code, Frame, World)} in the world of M3. */
    static BlockForm.Method shape(String id, Ir.Compiler compiler, MethodNode mn, Code code, Frame<BasicValue>[] frames) throws LiftFailure {
        return shape(id, compiler, null, mn, code, frames, World.m3());
    }

    /**
     * Lifts a method of the subset of the block form that {@link Refusal#reasons} found nothing to refuse, and whose analysis is
     * {@code frames}, into blocks (13.1). The caller has run the type rows of section 7 ({@link TypeRows}): a block that is entered with
     * a stack entry that the IR cannot hold is a {@link LiftFailure} here, never a refusal.
     */
    static BlockForm.Method liftBlocks(String id, Ir.Compiler compiler, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames, World world)
            throws LiftFailure {
        return new Translator(id, compiler, cn, mn, code, frames, false, world).runBlocks();
    }

    /**
     * The block form of a method that is not translated, for the structurer's verdict on its graph (section 7 step 3, L19): the
     * translation of {@link #liftBlocks} with each call of any callee given the stack effect of its descriptor (see the class
     * comment). A method that has no reason of steps 1 and 2, whose callees' ids fit 2.2 and are not {@code <init>} or
     * {@code <clinit>} and have no {@code boolean} parameter, and that the type rows ({@link TypeRows}) let through, gives a
     * {@link BlockForm.Lifted}; the statements of it are
     * not those of any document.
     */
    static BlockForm.Method shape(String id, Ir.Compiler compiler, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames, World world)
            throws LiftFailure {
        return new Translator(id, compiler, cn, mn, code, frames, true, world).runBlocks();
    }

    private Ir.Lifted run() throws LiftFailure {
        List<Ir.Param> params = signature();
        for (int i = 0; i < code.size(); i++) {
            currentLine = code.line[i];
            Frame<BasicValue> frame = frames[code.listIndex[i]];
            if (frame == null) {
                throw fail(i, "the instruction is unreachable in a method without branches");
            }
            checkStack(i, frame);
            step(i, code.insns[i], frame);
        }
        if (out.isEmpty() || !(out.get(out.size() - 1) instanceof Ir.Return)) {
            throw new LiftFailure(id, "the body does not end with a return");
        }
        return new Ir.Lifted(id, compiler, params, new Ir.Ret(returnType, false, false), locals, out);
    }

    // ---- the block form (L14 to L18) ----

    private BlockForm.Method runBlocks() throws LiftFailure {
        int n = code.size();
        boolean[] leader = Flow.leaders(id, code); // L14: the leaders
        leaders = leader;
        List<Ir.Param> params = signature(); // L7's copies and L30's entry injections, if any, are now in `out`
        List<Ir.Code> entryStatements = out;
        boolean entryBlock = !entryStatements.isEmpty();
        int base = entryBlock ? 1 : 0;
        int[] blockOf = new int[n + 1];
        List<int[]> ranges = new ArrayList<>(); // {first instruction, last instruction} of block base + k
        for (int i = 0; i < n; i++) {
            if (leader[i]) {
                ranges.add(new int[] {i, i});
            }
            ranges.get(ranges.size() - 1)[1] = i;
            blockOf[i] = base + ranges.size() - 1;
        }
        blockOf[n] = -1; // no block: a method that falls off its end does not verify

        // L15: the stack at the start of a block is the verifier's. A block entered with a stack entry of no type the IR has is a
        // refusal of step 3 (TypeRows), asked before the translator is: here it would be a bug.
        List<BlockForm.Block> blocks = new ArrayList<>();
        if (entryBlock) {
            blocks.add(new BlockForm.Block(0, code.offset[0], Optional.empty(), entryStatements, new BlockForm.Goto(1)));
        }
        for (int[] range : ranges) {
            blocks.add(translateBlock(blocks.size(), range[0], range[1], blockOf));
        }
        return new BlockForm.Lifted(id, compiler, params, new Ir.Ret(returnType, false, false), locals, blocks);
    }

    /** One block: the instructions {@code first} to {@code last}, a flush where the block goes on (L15), and the terminator. */
    private BlockForm.Block translateBlock(int number, int first, int last, int[] blockOf) throws LiftFailure {
        out = new ArrayList<>();
        stack.clear();
        currentLast = last;
        Frame<BasicValue> entry = frames[code.listIndex[first]];
        for (int k = 0; k < entry.getStackSize(); k++) {
            Kind kind = TypeAnalysis.kind(entry.getStack(k), world);
            switch (kind.sort()) {
                case INT -> stack.add(Entry.load(stackVariable(k, Ir.Type.I), Ir.Type.I));
                case LONG -> stack.add(Entry.load(stackVariable(k, Ir.Type.J), Ir.Type.J));
                case ARRAY -> stack.add(Entry.load(stackVariable(k, kind.array()), kind.array()));
                case CLASS -> stack.add(Entry.load(stackVariable(k, kind.clazz()), kind.clazz()));
                case NULL -> stack.add(Entry.nullEntry()); // every path into the block pushed null here: no variable (L15)
                default -> {
                    if (!typeRows) throw fail(first, "the block is entered with a stack entry of kind " + kind + ", which step 3 refuses");
                    stack.add(unknown(kind));
                }
            }
        }
        BlockForm.Terminator terminator = null;
        for (int i = first; i <= last; i++) {
            currentLine = code.line[i];
            Frame<BasicValue> frame = frames[code.listIndex[i]];
            if (frame == null) {
                throw fail(i, "the instruction is reachable by the control flow and the analysis does not reach it");
            }
            checkStack(i, frame);
            AbstractInsnNode insn = code.insns[i];
            int op = insn.getOpcode();
            if (Flow.endsBlock(insn) && i != last) {
                throw fail(i, "a jump, a switch or a return that does not end its block");
            }
            if (typeRows && diagnosticStep(i, insn, frame)) {
                if (op == Opcodes.ATHROW) terminator = new BlockForm.Exit();
                continue;
            }
            switch (op) {
                case Opcodes.GOTO -> {
                    flush(List.of());
                    terminator = new BlockForm.Goto(blockOf[Flow.target(id, code, i, ((JumpInsnNode) insn).label)]);
                }
                case Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
                        Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE ->
                        terminator = branch(i, (JumpInsnNode) insn, blockOf);
                case Opcodes.IFNULL, Opcodes.IFNONNULL -> terminator = nullBranch(i, (JumpInsnNode) insn, blockOf);
                case Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE -> terminator = identityBranch(i, (JumpInsnNode) insn, blockOf); // L37
                case Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH -> terminator = multiway(i, insn, blockOf);
                case Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.ARETURN, Opcodes.RETURN, Opcodes.ATHROW -> {
                    step(i, insn, frame); // L8, L20, L35: the return or throw statement ends the block; the entries below it are dropped
                    terminator = new BlockForm.Exit();
                }
                case Opcodes.INVOKESPECIAL, Opcodes.INVOKEVIRTUAL, Opcodes.INVOKEINTERFACE, Opcodes.INVOKESTATIC -> {
                    if (Calls.isIntrinsic(insn, world)) {
                        intrinsic(i, (MethodInsnNode) insn); // L29
                    } else if (Constructors.isConstructorCall(insn)) {
                        construct(i, (MethodInsnNode) insn);
                    } else if (call(i, (MethodInsnNode) insn, last)) {
                        i++; // the pop or pop2 after the call is part of it (L19)
                    }
                }
                default -> step(i, insn, frame);
            }
        }
        if (terminator == null) {
            // The block goes on into the next one (L14).
            if (blockOf[last + 1] < 0) {
                throw fail(last, "the code falls off its end");
            }
            flush(List.of());
            terminator = new BlockForm.Goto(blockOf[last + 1]);
        }
        Optional<Integer> line = code.line[first] == 0 ? Optional.empty() : Optional.of(code.line[first]);
        return new BlockForm.Block(number, code.offset[first], line, out, terminator);
    }

    /** The operations whose ordinary lowering assumes a type row has passed. No fabricated branch proves a tree fact. */
    private boolean diagnosticStep(int i, AbstractInsnNode insn, Frame<BasicValue> frame) throws LiftFailure {
        Meter.current().work(1);
        int op = insn.getOpcode();
        if (op == Opcodes.ALOAD) {
            Kind kind = TypeAnalysis.kind(frame.getLocal(((VarInsnNode) insn).var), world);
            if (!kind.isClass() && !kind.isArray() && kind.sort() != Sort.NULL) { stack.add(unknown(kind)); return true; }
        }
        if (op == Opcodes.ASTORE) {
            Entry value = stack.getLast();
            int slot = ((VarInsnNode) insn).var;
            Set<Ir.Type> types = slotReferences.getOrDefault(slot, Set.of());
            if (value.form == Form.OPAQUE || value.form == Form.TEXT || (value.form == Form.NULL && types.size() > 1)) {
                stack.removeLast();
                // A refused null store still overwrites the slot. Kill each representation, preserving pending reads by L3.
                for (Ir.Type type : types) {
                    firstStore.putIfAbsent(new SlotKey(slot, type), i);
                    String name = variable(i, slot, type, "a diagnostic store");
                    materializeReading(name);
                    out.add(new Ir.Assign(name, new Ir.Const(type, NULL_VALUE), line()));
                }
                return true;
            }
        }
        int consumed = -1;
        if (op == Opcodes.AALOAD) consumed = 2; // every reference heap read is a fresh binding, with no copy fact
        if (op == Opcodes.AASTORE) consumed = 3; // no local is assigned, even when this store could throw
        if (op == Opcodes.ATHROW) consumed = 1;
        if (op == Opcodes.NEW && world.newException(cn.name, ((TypeInsnNode) insn).desc)) consumed = 0;
        if (op == Opcodes.CHECKCAST) {
            Type from = frame.getStack(frame.getStackSize() - 1).getType();
            String target = ((TypeInsnNode) insn).desc;
            if (!TypeAnalysis.castCannotThrow(world, cn.name, from, target) && !TypeRows.treeNarrowing(world, cn.name, from, target)) consumed = 1;
        }
        if (op == Opcodes.INSTANCEOF) {
            Type from = frame.getStack(frame.getStackSize() - 1).getType();
            if (from.getSort() != Type.OBJECT || !world.trees().sameTree(from.getInternalName(), ((TypeInsnNode) insn).desc)) consumed = 1;
        }
        if (insn instanceof MethodInsnNode call && (Calls.isIntrinsic(insn, world) || Constructors.isConstructorCall(insn))) {
            consumed = Type.getArgumentTypes(call.desc).length + (op == Opcodes.INVOKESTATIC ? 0 : 1);
        }
        if (consumed < 0) return false;
        Entry castSource = op == Opcodes.CHECKCAST ? stack.getLast() : null;
        Frame<BasicValue> after = new Meter.MeteredFrame<>(Meter.current(), frame);
        try {
            after.execute(insn, new TypeAnalysis.Verifier(Type.getObjectType(cn.name), world));
        } catch (AnalyzerException | RuntimeException | AssertionError e) {
            LiftFailure limit = Meter.failure(e);
            if (limit != null) throw limit;
            String message = "at offset " + code.offset[i] + ": the type-row projection cannot execute the instruction: " + e.getMessage();
            throw TypeAnalysis.decidedAnalysis(e) ? new LiftFailure(id, message, e) : LiftFailure.internal(id, message, e);
        }
        stack.subList(stack.size() - consumed, stack.size()).clear();
        if (after.getStackSize() > stack.size()) {
            Kind result = TypeAnalysis.kind(after.getStack(after.getStackSize() - 1), world);
            if (castSource != null && castSource.isValue() && castSource.type.isReference() && (result.isClass() || result.isArray())) {
                // Even a refused cast preserves its reference on success. Keep existing copy facts, without proving its target.
                String name = names.fresh("t" + (++temporaries));
                locals.add(new Ir.Local(name, result.type()));
                out.add(new Ir.Assign(name, castSource.expr, line()));
                stack.add(Entry.load(name, result.type()));
            } else stack.add(unknown(result));
        }
        return true;
    }

    /** A fresh, fact-free binding. Scalars are loads, so an unknown result cannot be mistaken for a comparison constant. */
    private Entry unknown(Kind kind) {
        if (kind.sort() == Sort.NULL) return Entry.nullEntry();
        Ir.Type type = kind.isClass() || kind.isArray() ? kind.type() : kind.sort() == Sort.LONG || kind.sort() == Sort.DOUBLE ? Ir.Type.J : Ir.Type.I;
        String name = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(name, type));
        out.add(new Ir.Assign(name, new Ir.Const(type, type.isReference() ? NULL_VALUE : "0"), line()));
        return switch (kind.sort()) {
            case UNSET, OTHER_VALUE, OTHER, FLOAT, DOUBLE -> Entry.opaque(name, kind.words());
            default -> Entry.load(name, type);
        };
    }

    /** L16: {@code if<cond>} and {@code if_icmp<cond>}. L13 applies to the {@code cmp}, then the flush (L15) holds its operands. */
    private BlockForm.Terminator branch(int i, JumpInsnNode jump, int[] blockOf) throws LiftFailure {
        int op = jump.getOpcode();
        List<Entry> operands = new ArrayList<>();
        if (op >= Opcodes.IF_ICMPEQ && op <= Opcodes.IF_ICMPLE) {
            Entry right = pop(i, Ir.Type.I);
            Entry left = pop(i, Ir.Type.I);
            operands.add(left);
            operands.add(right);
        } else {
            operands.add(pop(i, Ir.Type.I));
            operands.add(Entry.constant(Ir.Type.I, "0"));
        }
        operands.set(0, bounded(operands.get(0))); // the left one first
        operands.set(1, bounded(operands.get(1)));
        flush(operands);
        Ir.CmpOp cmp = switch (op) {
            case Opcodes.IFEQ, Opcodes.IF_ICMPEQ -> Ir.CmpOp.icmpeq;
            case Opcodes.IFNE, Opcodes.IF_ICMPNE -> Ir.CmpOp.icmpne;
            case Opcodes.IFLT, Opcodes.IF_ICMPLT -> Ir.CmpOp.icmplt;
            case Opcodes.IFGE, Opcodes.IF_ICMPGE -> Ir.CmpOp.icmpge;
            case Opcodes.IFGT, Opcodes.IF_ICMPGT -> Ir.CmpOp.icmpgt;
            default -> Ir.CmpOp.icmple;
        };
        int taken = blockOf[Flow.target(id, code, i, jump.label)];
        int fall = blockOf[i + 1];
        if (fall < 0) {
            throw fail(i, "the code falls off its end");
        }
        return new BlockForm.Branch(new Ir.Cmp(cmp, operands.get(0).expr, operands.get(1).expr), taken, fall, line());
    }

    /**
     * L27: {@code ifnull} and {@code ifnonnull}. The argument is the popped array entry (a null entry gets the constant of type
     * {@code [I}, L22) and the flush (L15) holds it. No check: a test of a reference reads no object.
     */
    private BlockForm.Terminator nullBranch(int i, JumpInsnNode jump, int[] blockOf) throws LiftFailure {
        List<Entry> operands = new ArrayList<>();
        operands.add(typedNull(popReference(i), NULL_TEST_TYPE));
        flush(operands);
        Ir.NullOp test = jump.getOpcode() == Opcodes.IFNULL ? Ir.NullOp.isnull : Ir.NullOp.notnull;
        int taken = blockOf[Flow.target(id, code, i, jump.label)];
        int fall = blockOf[i + 1];
        if (fall < 0) {
            throw fail(i, "the code falls off its end");
        }
        return new BlockForm.Branch(new Ir.NullCmp(test, operands.get(0).expr), taken, fall, line());
    }

    /**
     * L37: {@code if_acmpeq} and {@code if_acmpne} pop {@code b} and then {@code a}. When one of them is a null entry the instruction is
     * {@code ifnull} or {@code ifnonnull} of the other, {@code x}: {@code if_acmpeq} gives {@code nullcmp(isnull, x)} and {@code if_acmpne}
     * {@code nullcmp(notnull, x)}, with the flush and the {@code line} of L27; when both are null, {@code x} is a null entry, typed {@code [I} as
     * L27 types it. Two references that are not null compare identity, which the type rows have refused ({@link TypeRows}).
     */
    private BlockForm.Terminator identityBranch(int i, JumpInsnNode jump, int[] blockOf) throws LiftFailure {
        Entry b = popReference(i);
        Entry a = popReference(i);
        Entry x;
        if (a.form == Form.NULL) {
            x = b;
        } else if (b.form == Form.NULL) {
            x = a;
        } else if (typeRows) {
            // Keep both graph edges. An identity condition gives KS3 no fact on either one.
            flush(new ArrayList<>());
            int taken = blockOf[Flow.target(id, code, i, jump.label)];
            return new BlockForm.Branch(new Ir.Cmp(Ir.CmpOp.icmpeq, new Ir.Const(Ir.Type.I, "0"), new Ir.Const(Ir.Type.I, "0")),
                    taken, blockOf[i + 1], line());
        } else {
            throw fail(i, "an identity comparison of two references that are not null reached the translator; it should have been refused");
        }
        List<Entry> operands = new ArrayList<>();
        operands.add(typedNull(x, NULL_TEST_TYPE));
        flush(operands);
        Ir.NullOp test = jump.getOpcode() == Opcodes.IF_ACMPEQ ? Ir.NullOp.isnull : Ir.NullOp.notnull;
        int taken = blockOf[Flow.target(id, code, i, jump.label)];
        int fall = blockOf[i + 1];
        if (fall < 0) {
            throw fail(i, "the code falls off its end");
        }
        return new BlockForm.Branch(new Ir.NullCmp(test, operands.get(0).expr), taken, fall, line());
    }

    /** L18: {@code tableswitch} and {@code lookupswitch}. The selector is the popped entry as it stands; the flush holds it. */
    private BlockForm.Terminator multiway(int i, AbstractInsnNode insn, int[] blockOf) throws LiftFailure {
        List<Entry> operands = new ArrayList<>();
        operands.add(pop(i, Ir.Type.I));
        flush(operands);
        List<BlockForm.Key> keys = new ArrayList<>();
        int dflt;
        if (insn instanceof TableSwitchInsnNode ts) {
            for (int k = 0; k < ts.labels.size(); k++) {
                keys.add(new BlockForm.Key(ts.min + k, blockOf[Flow.target(id, code, i, ts.labels.get(k))]));
            }
            dflt = blockOf[Flow.target(id, code, i, ts.dflt)];
        } else {
            LookupSwitchInsnNode ls = (LookupSwitchInsnNode) insn;
            for (int k = 0; k < ls.labels.size(); k++) {
                keys.add(new BlockForm.Key(ls.keys.get(k), blockOf[Flow.target(id, code, i, ls.labels.get(k))]));
            }
            dflt = blockOf[Flow.target(id, code, i, ls.dflt)];
        }
        for (int k = 1; k < keys.size(); k++) {
            if (keys.get(k - 1).key() >= keys.get(k).key()) {
                throw fail(i, "the keys of the switch are not in ascending order, or one is repeated");
            }
        }
        return new BlockForm.Switch(operands.get(0).expr, keys, dflt, line());
    }

    /** L15: the stack variable of a position and a type, created when a block first needs it. */
    private String stackVariable(int position, Ir.Type type) {
        SlotKey key = new SlotKey(position, type);
        String name = stackVariables.get(key);
        if (name == null) {
            name = names.fresh("s" + position);
            stackVariables.put(key, name);
            stackNames.add(name);
            locals.add(new Ir.Local(name, type));
        }
        return name;
    }

    /**
     * L15: the flush. The entries go to the stack variables of their positions, bottom to top; an entry that is already the load
     * of its own variable writes nothing. Otherwise L3 applies to {@code s_i}, with {@code operands} (the operands of the
     * terminator, which its statement reads after the flush) counted as entries above the top: each entry above {@code i} and
     * each operand that reads {@code s_i} is stored to a temporary first, from the bottom to the top and then the operands.
     *
     * <p>A null entry goes to the variable of the array or class type that the frames of the block's successors give for its position
     * (the constant {@code null} of that type); when none gives one it writes nothing, there being no variable.
     */
    private void flush(List<Entry> operands) throws LiftFailure {
        // The entries that read each stack variable, in order from the bottom: so that the flush does not search the whole stack for
        // every position (an entry that is stored meanwhile no longer reads it, which the test below sees).
        Map<String, List<Integer>> readers = new HashMap<>();
        for (int j = 0; j < stack.size(); j++) {
            for (String read : stack.get(j).reads) {
                if (stackNames.contains(read)) {
                    readers.computeIfAbsent(read, k -> new ArrayList<>()).add(j);
                }
            }
        }
        for (int i = 0; i < stack.size(); i++) {
            Entry e = stack.get(i);
            if (typeRows && e.form != Form.VALUE) {
                // Unsupported entries have no modeled value. A null that has several destinations must still kill all of them.
                if (e.form == Form.NULL) {
                    for (Ir.Type type : successorReferenceTypes(i)) {
                        flushValue(i, stackVariable(i, type), new Ir.Const(type, NULL_VALUE), readers, operands);
                    }
                }
                continue;
            }
            Ir.Type type;
            Ir.Expr value;
            switch (e.form) {
                case VALUE -> {
                    type = e.type;
                    value = e.expr;
                }
                case NULL -> {
                    Optional<Ir.Type> reference = successorReferenceType(i);
                    if (reference.isEmpty()) {
                        continue; // no successor gives the position an array or class type: it has no variable (L15)
                    }
                    type = reference.get();
                    value = new Ir.Const(type, NULL_VALUE);
                }
                default -> throw fail(currentLast, "a " + e.form + " entry reaches the flush of its block");
            }
            List<Ir.Type> destinations = List.of(type);
            if (type instanceof Ir.ClassType source) {
                Set<Ir.Type> joined = new LinkedHashSet<>();
                for (int successor : Flow.successors(id, code, currentLast)) {
                    Kind target = TypeAnalysis.kind(frames[code.listIndex[successor]].getStack(i), world);
                    if (target.isClass() && world.trees().below(world, World.internal(source.name()), World.internal(target.clazz().name()))) {
                        joined.add(target.type());
                    } else joined.add(type);
                }
                if (!joined.isEmpty()) destinations = List.copyOf(joined);
            }
            for (Ir.Type destination : destinations) {
                String name = stackVariable(i, destination);
                flushValue(i, name, value, readers, operands);
            }
        }
        stack.clear();
    }

    private void flushValue(int position, String name, Ir.Expr value, Map<String, List<Integer>> readers, List<Entry> operands) {
        if (value instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && p.name().equals(name)) return;
        for (int j : readers.getOrDefault(name, List.of())) {
            if (j > position && stack.get(j).reads.contains(name)) materialize(j);
        }
        for (int k = 0; k < operands.size(); k++) {
            if (operands.get(k).reads.contains(name)) operands.set(k, storeToTemporary(operands.get(k)));
        }
        out.add(new Ir.Assign(name, value, line()));
    }

    /**
     * L15: the array or class type that the frames of the successors of the block's last instruction give for stack position {@code position}
     * (a successor whose frame gives {@code null}, or another reference, has no variable and does not count). Two different types are
     * the refusal of step 3 ({@link TypeRows}) and never reach here.
     */
    private Optional<Ir.Type> successorReferenceType(int position) throws LiftFailure {
        Set<Ir.Type> types = successorReferenceTypes(position);
        if (types.size() > 1) {
            throw fail(currentLast, "the successors of the block give a null two array or class types, which step 3 refuses");
        }
        return types.stream().findFirst();
    }

    private Set<Ir.Type> successorReferenceTypes(int position) throws LiftFailure {
        Set<Ir.Type> types = new LinkedHashSet<>();
        for (int successor : Flow.successors(id, code, currentLast)) {
            Frame<BasicValue> f = frames[code.listIndex[successor]];
            if (f == null) {
                throw fail(currentLast, "a successor of the block is not reached by the analysis");
            }
            if (position < f.getStackSize()) {
                Kind kind = TypeAnalysis.kind(f.getStack(position), world);
                if (kind.isArray() || kind.isClass()) {
                    types.add(kind.type());
                }
            }
        }
        return types;
    }

    // ---- parameters, the boolean boundary (L7), names (2.5) ----

    private List<Ir.Param> signature() throws LiftFailure {
        Type[] args = Type.getArgumentTypes(mn.desc);
        List<Ir.Param> params = new ArrayList<>();
        List<int[]> narrow = new ArrayList<>(); // {slot, index in params}
        List<int[]> classes = new ArrayList<>(); // {slot, index in params}, receiver included
        int slot = 0;
        if ((mn.access & Opcodes.ACC_STATIC) == 0) {
            // 2.3, 2.5: the receiver of an instance method is the first parameter, named this, of the class of the method (L30); the
            // class is an object class, or the method was refused for its this
            if (!world.objects() || cn == null || !world.objectClass(cn.name)) {
                throw new LiftFailure(id, "an instance method of a class that is no object class reached the translator; it should have been refused");
            }
            Ir.Type type = new Ir.ClassType(World.binary(cn.name));
            String name = names.fresh("this");
            receiverName = name;
            params.add(new Ir.Param(name, type, false, false));
            variables.put(new SlotKey(0, type), name);
            classes.add(new int[] {0, 0});
            slot = 1;
        }
        boolean marker = world.objects() && Markers.method(mn);
        for (int i = 0; i < args.length; i++) {
            if (marker && i == args.length - 1) {
                params.add(new Ir.Param(names.fresh(parameterBase(slot, i)), new Ir.ClassType(World.binary(args[i].getInternalName())), false, false, true));
                slot += args[i].getSize();
                continue;
            }
            Ir.Type type = irType(args[i]);
            String name = names.fresh(parameterBase(slot, i));
            params.add(new Ir.Param(name, type, false, false));
            if (type instanceof Ir.Prim p && p.isNarrow()) {
                narrow.add(new int[] {slot, params.size() - 1});
            } else {
                variables.put(new SlotKey(slot, type), name);
                if (type instanceof Ir.ClassType) classes.add(new int[] {slot, params.size() - 1});
            }
            slot += args[i].getSize();
        }
        returnType = irType(Type.getReturnType(mn.desc));
        // L7: each Z, B, S or C parameter is copied to an int local, which stands for its slot; the copies come first, in order.
        for (int[] z : narrow) {
            Ir.Param parameter = params.get(z[1]);
            String copy = names.fresh(parameter.name());
            locals.add(new Ir.Local(copy, Ir.Type.I));
            variables.put(new SlotKey(z[0], Ir.Type.I), copy);
            out.add(new Ir.Assign(copy, new Ir.Conv(boundaryIn(parameter.type()), new Ir.Load(new Ir.LocalPlace(parameter.name()))), Optional.empty()));
        }
        // L1/L30 and ownership 3.1: the argument supplies every ancestor-node representation of its slot at entry.
        // After L7's copies, in the same once-only entry block, so a back edge to offset 0 cannot restore the argument.
        // 2.5: like an L7 copy, each pair first assigned here takes the parameter's name as its base.
        for (int[] c : classes) {
            Ir.Param parameter = params.get(c[1]);
            for (Ir.Type type : referenceStoreTypes(c[0], parameter.type())) {
                if (type.equals(parameter.type())) continue;
                String name = names.fresh(parameter.name());
                variables.put(new SlotKey(c[0], type), name);
                locals.add(new Ir.Local(name, type));
                out.add(new Ir.Assign(name, new Ir.Load(new Ir.LocalPlace(parameter.name())), Optional.empty()));
            }
        }
        return params;
    }

    /** The conversion at the entry of a parameter of the boundary type {@code t}: {@code ofBool}, {@code ofByte}, {@code ofShort} or {@code ofChar} (3.2.1). */
    private static Ir.ConvOp boundaryIn(Ir.Type t) {
        return t == Ir.Type.Z ? Ir.ConvOp.ofBool : t == Ir.Type.B ? Ir.ConvOp.ofByte : t == Ir.Type.S ? Ir.ConvOp.ofShort : Ir.ConvOp.ofChar;
    }

    /** The conversion at the return of a method whose return type is {@code t}: {@code toBool}, {@code toByte}, {@code toShort} or {@code toChar}; none for any other type. */
    private static Optional<Ir.ConvOp> boundaryOut(Ir.Type t) {
        if (t == Ir.Type.Z) {
            return Optional.of(Ir.ConvOp.toBool);
        }
        if (t == Ir.Type.B) {
            return Optional.of(Ir.ConvOp.toByte);
        }
        if (t == Ir.Type.S) {
            return Optional.of(Ir.ConvOp.toShort);
        }
        return t == Ir.Type.C ? Optional.of(Ir.ConvOp.toChar) : Optional.empty();
    }

    private Ir.Type irType(Type t) throws LiftFailure {
        return switch (t.getSort()) {
            case Type.OBJECT -> world.irType(t)
                    .orElseThrow(() -> new LiftFailure(id, "type " + t.getDescriptor() + " reached the translator; it should have been refused"));
            case Type.BOOLEAN -> Ir.Type.Z;
            case Type.BYTE -> Ir.Type.B;
            case Type.SHORT -> Ir.Type.S;
            case Type.CHAR -> Ir.Type.C;
            case Type.INT -> Ir.Type.I;
            case Type.LONG -> Ir.Type.J;
            case Type.VOID -> Ir.Type.V;
            case Type.ARRAY -> Ir.Type.of(t.getDescriptor())
                    .orElseThrow(() -> new LiftFailure(id, "type " + t.getDescriptor() + " reached the translator; it should have been refused"));
            default -> throw new LiftFailure(id, "type " + t.getDescriptor() + " reached the translator; it should have been refused");
        };
    }

    /** The debug name of the parameter in {@code slot} (the entry that starts at offset 0), else {@code p<index>}. */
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

    /**
     * The debug name of a local first stored by instruction {@code store} (the entry for its slot that starts at the
     * instruction after it, whatever its descriptor), else {@code l<slot>}.
     */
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

    // ---- one instruction ----

    private void step(int i, AbstractInsnNode insn, Frame<BasicValue> frame) throws LiftFailure {
        int op = insn.getOpcode();
        switch (op) {
            case Opcodes.NOP -> { } // L21: no entry, no statement; the block's cut and its lines are those of any instruction
            case Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5 ->
                    stack.add(Entry.constant(Ir.Type.I, Integer.toString(op - Opcodes.ICONST_0)));
            case Opcodes.LCONST_0, Opcodes.LCONST_1 -> stack.add(Entry.constant(Ir.Type.J, Integer.toString(op - Opcodes.LCONST_0)));
            case Opcodes.BIPUSH, Opcodes.SIPUSH -> stack.add(Entry.constant(Ir.Type.I, Integer.toString(((IntInsnNode) insn).operand)));
            case Opcodes.LDC -> {
                Object cst = ((LdcInsnNode) insn).cst;
                if (cst instanceof Integer v) {
                    stack.add(Entry.constant(Ir.Type.I, v.toString()));
                } else if (cst instanceof Long v) {
                    stack.add(Entry.constant(Ir.Type.J, v.toString()));
                } else if (cst instanceof String) {
                    stack.add(Entry.text()); // L29: the message of a Kotlin test for null; the call that follows pops it
                } else {
                    throw fail(i, "ldc of " + cst.getClass().getSimpleName() + " reached the translator; it should have been refused");
                }
            }
            case Opcodes.ACONST_NULL -> stack.add(Entry.nullEntry()); // L22
            case Opcodes.ILOAD -> load(i, ((VarInsnNode) insn).var, Ir.Type.I, frame);
            case Opcodes.LLOAD -> load(i, ((VarInsnNode) insn).var, Ir.Type.J, frame);
            case Opcodes.ALOAD -> loadReference(i, ((VarInsnNode) insn).var, frame);
            case Opcodes.ISTORE -> store(i, ((VarInsnNode) insn).var, Ir.Type.I);
            case Opcodes.LSTORE -> store(i, ((VarInsnNode) insn).var, Ir.Type.J);
            case Opcodes.ASTORE -> storeReference(i, ((VarInsnNode) insn).var);
            case Opcodes.IINC -> increment(i, (IincInsnNode) insn, frame);

            case Opcodes.POP -> remove(i, 1);
            case Opcodes.POP2 -> remove(i, 2);
            case Opcodes.DUP -> duplicate(i, 1, 0);
            case Opcodes.DUP_X1 -> duplicate(i, 1, 1);
            case Opcodes.DUP_X2 -> duplicate(i, 1, 2);
            case Opcodes.DUP2 -> duplicate(i, 2, 0);
            case Opcodes.DUP2_X1 -> duplicate(i, 2, 1);
            case Opcodes.DUP2_X2 -> duplicate(i, 2, 2);
            case Opcodes.SWAP -> swap(i);

            case Opcodes.IADD -> binary(i, Ir.BinOp.iadd);
            case Opcodes.ISUB -> binary(i, Ir.BinOp.isub);
            case Opcodes.IMUL -> binary(i, Ir.BinOp.imul);
            case Opcodes.IDIV -> binary(i, Ir.BinOp.idiv);
            case Opcodes.IREM -> binary(i, Ir.BinOp.irem);
            case Opcodes.IAND -> binary(i, Ir.BinOp.iand);
            case Opcodes.IOR -> binary(i, Ir.BinOp.ior);
            case Opcodes.IXOR -> binary(i, Ir.BinOp.ixor);
            case Opcodes.ISHL -> binary(i, Ir.BinOp.ishl);
            case Opcodes.ISHR -> binary(i, Ir.BinOp.ishr);
            case Opcodes.IUSHR -> binary(i, Ir.BinOp.iushr);
            case Opcodes.LADD -> binary(i, Ir.BinOp.ladd);
            case Opcodes.LSUB -> binary(i, Ir.BinOp.lsub);
            case Opcodes.LMUL -> binary(i, Ir.BinOp.lmul);
            case Opcodes.LDIV -> binary(i, Ir.BinOp.ldiv);
            case Opcodes.LREM -> binary(i, Ir.BinOp.lrem);
            case Opcodes.LAND -> binary(i, Ir.BinOp.land);
            case Opcodes.LOR -> binary(i, Ir.BinOp.lor);
            case Opcodes.LXOR -> binary(i, Ir.BinOp.lxor);
            case Opcodes.LSHL -> binary(i, Ir.BinOp.lshl);
            case Opcodes.LSHR -> binary(i, Ir.BinOp.lshr);
            case Opcodes.LUSHR -> binary(i, Ir.BinOp.lushr);
            case Opcodes.INEG -> unary(i, Ir.UnOp.ineg);
            case Opcodes.LNEG -> unary(i, Ir.UnOp.lneg);
            case Opcodes.I2L -> convert(i, Ir.ConvOp.i2l);
            case Opcodes.L2I -> convert(i, Ir.ConvOp.l2i);
            case Opcodes.I2B -> convert(i, Ir.ConvOp.i2b); // L28
            case Opcodes.I2S -> convert(i, Ir.ConvOp.i2s);
            case Opcodes.I2C -> convert(i, Ir.ConvOp.i2c);
            case Opcodes.LCMP -> binary(i, Ir.BinOp.lcmp);

            case Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.AALOAD -> arrayRead(i, op); // L23
            case Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE -> arrayWrite(i, op); // L24
            case Opcodes.ARRAYLENGTH -> arrayLength(i); // L25
            case Opcodes.NEWARRAY -> newArray(i, (IntInsnNode) insn); // L26
            case Opcodes.MULTIANEWARRAY -> multiNewArray(i, (MultiANewArrayInsnNode) insn);

            case Opcodes.NEW -> newObject(i, (TypeInsnNode) insn); // L31, L35
            case Opcodes.GETFIELD -> getField(i, (FieldInsnNode) insn); // L32
            case Opcodes.GETSTATIC -> getStatic(i, (FieldInsnNode) insn); // L38
            case Opcodes.PUTFIELD -> putField(i, (FieldInsnNode) insn);
            case Opcodes.CHECKCAST -> treeCast(i, (TypeInsnNode) insn);
            case Opcodes.INSTANCEOF -> {
                Entry arg = bounded(popReference(i));
                stack.add(new Entry(new Ir.Test(World.binary(((TypeInsnNode) insn).desc), arg.expr), Ir.Type.I,
                        arg.reads, arg.nodes + 1, arg.depth + 1));
            }
            case Opcodes.ATHROW -> throwException(i); // L35

            case Opcodes.IRETURN -> giveBack(i, Ir.Type.I);
            case Opcodes.LRETURN -> giveBack(i, Ir.Type.J);
            case Opcodes.ARETURN -> giveBackReference(i);
            case Opcodes.RETURN -> giveBackNothing(i);
            default -> throw fail(i, Refusal.mnemonic(op) + " reached the translator; it should have been refused");
        }
    }

    /**
     * L19: {@code invokestatic}. Pops one entry for each parameter (the last first), bounds each as L13 says (left to right), and
     * writes the statement at the position of the instruction: {@code call} when the next instruction of the block is the
     * {@code pop} of an {@code int} or {@code boolean} result or the {@code pop2} of a {@code long} one (that instruction is then
     * part of the call: the result is dropped, and the method returns true so that the caller skips it), and otherwise
     * {@code assign(t, call)} with a fresh temporary {@code t}, whose load is the entry that the call leaves. A {@code pop2} after
     * a call that returns an {@code int}, and a {@code pop} that a jump targets, are L2's instructions on that entry.
     *
     * <p>The arguments are the popped entries: pure trees, and L3 has stored every one that a later assignment would disturb. The
     * callee runs in a state of its own and changes none of the caller's locals, so the entries that stay on the stack (below
     * the arguments) read the same values after the call. The call is an effect that can throw, so no statement of an earlier
     * instruction follows it and none of a later one comes before it (section 5, rule 5).
     *
     * <p>In a {@linkplain #shape shape} the callee may have any signature that a call can name: an entry is popped for each
     * parameter and one pushed for a result that is not {@code void} (typed by size), and a call of a {@code void} callee is the
     * statement {@code call} and nothing else.
     */
    private boolean call(int i, MethodInsnNode insn, int last) throws LiftFailure {
        if (!Calls.translatable(insn, world) || (!world.objects() && !shape && !Calls.modelable(insn.desc))) {
            throw fail(i, "a call to " + insn.owner + "." + insn.name + insn.desc + " reached the translator; it should have been refused or left to the closure");
        }
        Type[] parameters = Type.getArgumentTypes(insn.desc);
        boolean marker = world.objects() && Markers.target(world, insn);
        if (marker) popReference(i); // L40: erased null; a failing call is translated only as a doomed shape.
        Entry[] args = new Entry[parameters.length - (marker ? 1 : 0)];
        for (int k = args.length - 1; k >= 0; k--) {
            args[k] = argument(i, parameters[k]);
        }
        List<Ir.Expr> values = new ArrayList<>();
        boolean instance = insn.getOpcode() != Opcodes.INVOKESTATIC;
        Dispatch.Result resolution = instance ? Dispatch.resolve(world, cn, insn) : null;
        if (instance) {
            RefLocal receiver = asReferenceLocal(i, popReference(i), new Ir.ClassType(World.binary(insn.owner)));
            out.add(new Ir.CheckNonNull(receiver.place(), line()));
            values.add(new Ir.Load(receiver.place()));
        }
        for (int k = 0; k < args.length; k++) {
            args[k] = bounded(args[k]); // L13: the call counts one level, so an argument of depth 64 is stored; the left one first
            values.add(args[k].form == Form.NULL ? new Ir.Const(world.irType(parameters[k]).orElse(NULL_TEST_TYPE), NULL_VALUE) : args[k].expr);
        }
        var row = world.objects() && !instance && !insn.itf ? achates.ir.JdkModels.lookup(World.binary(insn.owner) + "#" + insn.name + insn.desc) : null;
        if (row != null) {
            Ir.Type copyType = null;
            if (row.arraycopy()) {
                for (int k : List.of(0, 2)) {
                    if (!args[k].isNullLike() && achates.ir.JdkModels.primitiveArray(args[k].type)) {
                        copyType = args[k].type;
                        break;
                    }
                }
            }
            // Materialize all nulls before the checks; argument evaluation remains before the call instruction.
            List<Ir.LocalPlace> arrays = new ArrayList<>();
            for (int k = 0; k < args.length; k++) {
                Ir.Type type = row.arraycopy() && (k == 0 || k == 2) ? copyType : row.params().get(k);
                if (type instanceof Ir.ArrayType) {
                    RefLocal local = asReferenceLocal(i, args[k], type);
                    values.set(k, new Ir.Load(local.place()));
                    arrays.add(local.place());
                }
            }
            for (Ir.LocalPlace array : arrays) {
                out.add(new Ir.CheckNonNull(array, line()));
            }
        }
        String target = resolution != null && resolution.target() != null ? resolution.target().id()
                : World.binary(insn.owner) + "#" + insn.name + insn.desc;
        Ir.Call node = new Ir.Call(target, values, instance ? Optional.of(resolution.dispatch()) : Optional.empty());
        callsByOffset.put(code.offset[i], node);
        Type returned = Type.getReturnType(insn.desc);
        if (returned.getSort() == Type.VOID) { // a callee that returns nothing leaves no entry
            out.add(new Ir.CallStmt(node, line()));
            return false;
        }
        Optional<Ir.Type> result = resultType(returned);
        int words = returned.getSize();
        if (i + 1 <= last && code.insns[i + 1].getOpcode() == (words == 2 ? Opcodes.POP2 : Opcodes.POP)) {
            Frame<BasicValue> next = frames[code.listIndex[i + 1]];
            if (next == null || next.getStackSize() != stack.size() + 1
                    || !TypeAnalysis.kind(next.getStack(next.getStackSize() - 1), world).equals(TypeAnalysis.kind(returned, world))) {
                throw fail(i + 1, "the analysis does not have the result of the call on the stack before the instruction that drops it");
            }
            out.add(new Ir.CallStmt(node, line()));
            return true;
        }
        String temporary = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(temporary, result.orElse(words == 2 ? Ir.Type.J : Ir.Type.I)));
        out.add(new Ir.AssignCall(temporary, node, line()));
        stack.add(result.isPresent() ? Entry.load(temporary, result.get()) : Entry.opaque(temporary, words));
        return false;
    }

    /**
     * The popped entry for a parameter of a callee. A callee that has a model has {@code int}, {@code long} and {@code boolean}
     * parameters only. In a {@linkplain #shape shape} a parameter may be anything a descriptor can say, and the entry is any one of the
     * parameter's size that the analysis holds (a reference may be a null entry or an opaque result, which carry no value).
     */
    private Entry argument(int i, Type parameter) throws LiftFailure {
        if (!shape) {
            return parameter.getSort() == Type.ARRAY || parameter.getSort() == Type.OBJECT ? popReference(i) : pop(i, stackType(parameter));
        }
        return switch (parameter.getSort()) {
            case Type.ARRAY, Type.OBJECT -> popReference(i);
            case Type.FLOAT -> popOpaque(i, 1);
            case Type.DOUBLE -> popOpaque(i, 2);
            default -> pop(i, stackType(parameter));
        };
    }

    /**
     * The IR type of the entry that a call's result leaves: {@code I} for an {@code int}, a {@code boolean} and the narrow types,
     * {@code J}, the array type of a primitive array, the class type of an object class (M4); none for a {@code float}, a {@code double},
     * any other class and an array of classes, which are opaque (only in a shape: a callee with such a result has no model).
     */
    private Optional<Ir.Type> resultType(Type returned) throws LiftFailure {
        return switch (returned.getSort()) {
            case Type.BOOLEAN, Type.BYTE, Type.SHORT, Type.CHAR, Type.INT -> Optional.of(Ir.Type.I);
            case Type.LONG -> Optional.of(Ir.Type.J);
            case Type.ARRAY -> TypeAnalysis.primitiveArray(returned.getDescriptor()).map(t -> (Ir.Type) t);
            case Type.OBJECT -> world.irType(returned); // the class type of an object class (L19, L33: "the class type of an object class as its own type")
            default -> Optional.empty();
        };
    }

    /** The entry type of an {@code int}-like or {@code long} parameter: {@code J} for a {@code long}, else {@code I}. */
    private static Ir.Type stackType(Type t) {
        return t.getSize() == 2 ? Ir.Type.J : Ir.Type.I;
    }

    /** L1: the IR local for the slot; the analysis must agree that the slot holds that kind. */
    private void load(int i, int slot, Ir.Type type, Frame<BasicValue> frame) throws LiftFailure {
        String name = variable(i, slot, type, "a load of slot " + slot + " as " + type);
        checkSlot(i, slot, type, frame);
        stack.add(Entry.load(name, type));
    }

    /**
     * The IR local of the pair (slot, type) (L1), created when the translation first needs it: a parameter has it from the
     * start, as do its entry injections. Other pairs are named after the lowest-offset store (2.5), which a load can precede when a
     * jump goes round it. A pair that no parameter or store gives is a failure: the verifier has accepted the class, so the
     * slot must hold a value of that type.
     */
    private String variable(int i, int slot, Ir.Type type, String what) throws LiftFailure {
        SlotKey key = new SlotKey(slot, type);
        String name = variables.get(key);
        if (name == null) {
            Integer store = firstStore.get(key);
            if (store == null) {
                throw fail(i, what + ", which no parameter or store gave that type");
            }
            name = names.fresh(localBase(slot, store));
            variables.put(key, name);
            locals.add(new Ir.Local(name, type));
        }
        return name;
    }

    /** L3: entries that read the local are stored first; then the assignment. */
    private void store(int i, int slot, Ir.Type type) throws LiftFailure {
        Entry value = pop(i, type);
        boolean exists = variables.containsKey(new SlotKey(slot, type));
        String name = variable(i, slot, type, "a store to slot " + slot + " as " + type);
        if (exists) {
            materializeReading(name);
        } // else a first use: no pending entry can read a local that does not exist yet
        out.add(new Ir.Assign(name, value.expr, line()));
    }

    /** L6: {@code x := x + c}, after L3 for {@code x}. */
    private void increment(int i, IincInsnNode insn, Frame<BasicValue> frame) throws LiftFailure {
        String name = variable(i, insn.var, Ir.Type.I, "iinc of slot " + insn.var);
        checkSlot(i, insn.var, Ir.Type.I, frame);
        materializeReading(name);
        Ir.Expr sum = new Ir.Binop(Ir.BinOp.iadd, new Ir.Load(new Ir.LocalPlace(name)), new Ir.Const(Ir.Type.I, Integer.toString(insn.incr)));
        out.add(new Ir.Assign(name, sum, line()));
    }

    /**
     * L13, then L4. The operands of depth 64 are stored first, the left one first, before anything the instruction emits, so
     * before the check; the check tests the divisor as it now stands (a stored divisor is {@code load t}, which is also the
     * node's {@code right}, as V-DIV-1 needs). The division stays in the tree.
     */
    private void binary(int i, Ir.BinOp op) throws LiftFailure {
        Entry right = pop(i, op.right());
        Entry left = pop(i, op.left());
        left = bounded(left);
        right = bounded(right);
        if (op.needsDivisorCheck()) {
            out.add(new Ir.CheckDivisor(right.expr, line()));
        }
        int depth = 1 + Math.max(left.depth, right.depth);
        stack.add(new Entry(new Ir.Binop(op, left.expr, right.expr), op.result(), union(left.reads, right.reads), 1 + left.nodes + right.nodes, depth));
    }

    private void unary(int i, Ir.UnOp op) throws LiftFailure {
        Entry arg = bounded(pop(i, op.arg()));
        stack.add(new Entry(new Ir.Unop(op, arg.expr), op.result(), arg.reads, 1 + arg.nodes, 1 + arg.depth));
    }

    private void convert(int i, Ir.ConvOp op) throws LiftFailure {
        Entry arg = bounded(pop(i, op.arg()));
        stack.add(new Entry(new Ir.Conv(op, arg.expr), op.result(), arg.reads, 1 + arg.nodes, 1 + arg.depth));
    }

    /**
     * L7, L8: the value of an {@code ireturn} leaves through {@code toBool}, {@code toByte}, {@code toShort} or {@code toChar} in a method
     * that returns {@code Z}, {@code B}, {@code S} or {@code C}. L13 applies to that node: a value of depth 64 is stored first.
     */
    private void giveBack(int i, Ir.Type type) throws LiftFailure {
        Entry value = pop(i, type);
        Optional<Ir.ConvOp> narrowing = boundaryOut(returnType);
        Ir.Expr result;
        if (type == Ir.Type.I && narrowing.isPresent()) {
            result = new Ir.Conv(narrowing.get(), bounded(value).expr);
        } else if (type == returnType) {
            result = value.expr;
        } else {
            throw fail(i, "a return of " + type + " in a method that returns " + returnType);
        }
        out.add(new Ir.Return(result, line()));
    }

    /** L8: {@code areturn} returns the array or class entry, or a null entry typed as the return type (L22). */
    private void giveBackReference(int i) throws LiftFailure {
        if (!returnType.isReference()) {
            throw fail(i, "an areturn in a method that returns " + returnType);
        }
        Entry value = typedNull(popReference(i), returnType);
        if (!sameReference(returnType, value.type)) {
            throw fail(i, "a return of " + value.type + " in a method that returns " + returnType);
        }
        out.add(new Ir.Return(value.expr, line()));
    }

    /** L8: {@code return} gives a {@code return} with no value; the entries below it are dropped. */
    private void giveBackNothing(int i) throws LiftFailure {
        if (returnType != Ir.Type.V) {
            throw fail(i, "a return of nothing in a method that returns " + returnType);
        }
        out.add(new Ir.ReturnVoid(line()));
    }

    // ---- references, arrays and the Kotlin tests for null (L22 to L29) ----

    /**
     * L22: {@code aload}. A slot of a primitive array type or (L30) of the class type of an object class is the load of its local (L1); a slot
     * that holds only {@code null} gives a null entry and reads no local. Any other kind is a refusal of step 3 ({@link TypeRows}) and never gets here.
     */
    private void loadReference(int i, int slot, Frame<BasicValue> frame) throws LiftFailure {
        Kind kind = TypeAnalysis.kind(frame.getLocal(slot), world);
        switch (kind.sort()) {
            case NULL -> stack.add(Entry.nullEntry());
            case ARRAY, CLASS -> stack.add(Entry.load(variable(i, slot, kind.type(), "a load of slot " + slot + " as " + kind), kind.type()));
            default -> throw fail(i, "an aload of slot " + slot + ", which holds " + kind + " and which step 3 refuses");
        }
    }

    /**
     * L22, L3: {@code astore}. An array or class entry is assigned to the local of its type; a null entry to the one array or class type that
     * the slot has in the method, and when the slot has none, or the entry is an opaque result (a shape), it writes no statement.
     * L30 also assigns the slot's node-typed locals above the stored class, preserving pending reads by L3 at each assignment.
     */
    private void storeReference(int i, int slot) throws LiftFailure {
        Entry value = popReference(i);
        Optional<Ir.Type> type = storedReferenceType(i, slot);
        if (type.isEmpty()) {
            return; // L22: no instruction reads the local, so the IR has none
        }
        Entry typed = typedNull(value, type.get());
        if (!sameReference(type.get(), typed.type)) {
            throw fail(i, "an astore of " + typed.type + " into the local of " + type.get());
        }
        boolean exists = variables.containsKey(new SlotKey(slot, type.get()));
        String name = variable(i, slot, type.get(), "a store to slot " + slot + " as " + type.get());
        if (exists) {
            materializeReading(name);
        }
        out.add(new Ir.Assign(name, typed.expr, line()));
        for (Ir.Type destination : referenceStoreTypes(slot, type.get())) {
            if (destination.equals(type.get())) continue;
            String target = variable(i, slot, destination, "an injection into slot " + slot + " as " + destination);
            materializeReading(target);
            out.add(new Ir.Assign(target, new Ir.Load(new Ir.LocalPlace(name)), line()));
        }
    }

    /**
     * An entry that is a null entry or an opaque result made a value of {@code type}: the constant {@code null} of that type (L22). An
     * entry that is already a value is returned as it is. Used where the consumer needs no statement for it ({@code astore},
     * {@code areturn}, {@code aastore}, a null test, a call); {@link #asLocal} is the one for an array instruction.
     */
    private static Entry typedNull(Entry e, Ir.Type type) {
        return e.isNullLike() ? new Entry(new Ir.Const(type, NULL_VALUE), type, Set.of(), 1, 1) : e;
    }

    /**
     * Whether a value of the reference type {@code actual} can be given where {@code expected} is wanted: two array types must be equal,
     * and any class type goes where a class type is wanted (section 1: the IR does not compare classes; the verifier did, L12).
     */
    private static boolean sameReference(Ir.Type expected, Ir.Type actual) {
        return expected instanceof Ir.ClassType ? actual instanceof Ir.ClassType : expected.equals(actual);
    }

    /** The local that an array instruction uses as its array, and its array type. */
    private record ArrayRef(Ir.LocalPlace place, Ir.ArrayType type) {}

    /**
     * L22: the local that an array instruction uses as its array. An array entry is a load of a local, and that local; a null entry (or an
     * opaque result of a shape) gets {@code assign(t, const null)} with a fresh temporary {@code t} of the type {@code standIn},
     * so that the array of the checks and of the access is always a local (V-ELEM-1). {@code standIn} is read only for such an entry.
     */
    private ArrayRef asLocal(int i, Entry array, Ir.ArrayType standIn) throws LiftFailure {
        if (array.isNullLike()) {
            Ir.ArrayType type = standIn;
            String temporary = names.fresh("t" + (++temporaries));
            locals.add(new Ir.Local(temporary, type));
            out.add(new Ir.Assign(temporary, new Ir.Const(type, NULL_VALUE), line()));
            return new ArrayRef(new Ir.LocalPlace(temporary), type);
        }
        if (array.expr instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && array.type instanceof Ir.ArrayType type) {
            return new ArrayRef(p, type);
        }
        throw fail(i, "an array instruction on an entry that is not the load of a local of an array type");
    }

    /**
     * The array type that a null entry gets as the array of the instruction {@code op} (L22). An {@code aaload} or an {@code aastore} of a
     * null array is a refusal of step 3; of the opaque result of a shape (an array of a class) it has the stand-in {@code [[I}, whose
     * statements are those of the instruction.
     */
    private Ir.ArrayType standIn(int i, int op, Entry array) throws LiftFailure {
        return switch (op) {
            case Opcodes.IALOAD, Opcodes.IASTORE -> NULL_TEST_TYPE;
            case Opcodes.LALOAD, Opcodes.LASTORE -> new Ir.ArrayType(Ir.Type.J);
            case Opcodes.BALOAD, Opcodes.BASTORE -> new Ir.ArrayType(Ir.Type.B);
            case Opcodes.CALOAD, Opcodes.CASTORE -> new Ir.ArrayType(Ir.Type.C);
            case Opcodes.SALOAD, Opcodes.SASTORE -> new Ir.ArrayType(Ir.Type.S);
            case Opcodes.AALOAD, Opcodes.AASTORE -> {
                if (array.form != Form.OPAQUE) {
                    throw fail(i, Refusal.mnemonic(op) + " on a null, which step 3 refuses");
                }
                yield new Ir.ArrayType(NULL_TEST_TYPE);
            }
            default -> throw fail(i, Refusal.mnemonic(op) + " is no array instruction");
        };
    }

    /** Whether the array instruction {@code op} reads or writes an array of type {@code array} (JVMS 6.5; {@code baload} is for {@code [B} and {@code [Z}). */
    private static boolean fits(int op, Ir.ArrayType array) {
        Ir.Type element = array.element();
        return switch (op) {
            case Opcodes.IALOAD, Opcodes.IASTORE -> element == Ir.Type.I;
            case Opcodes.LALOAD, Opcodes.LASTORE -> element == Ir.Type.J;
            case Opcodes.BALOAD, Opcodes.BASTORE -> element == Ir.Type.B || element == Ir.Type.Z;
            case Opcodes.CALOAD, Opcodes.CASTORE -> element == Ir.Type.C;
            case Opcodes.SALOAD, Opcodes.SASTORE -> element == Ir.Type.S;
            default -> element instanceof Ir.ArrayType; // aaload, aastore
        };
    }

    /**
     * L23: {@code iaload} … {@code aaload}. L13 applies to the index (the read counts one level above it). At the position of the
     * instruction: {@code check.nonnull(a)}, {@code check.index(a, i)} and {@code assign(t, load elem(a, i))}, and the entry is
     * {@code load t}, of the type of the place (3.1). The type of the array decides how the element is read, not the instruction.
     *
     * <p>Only in a shape, an {@code aaload} of the opaque result of a call (an array of a class) is the same three statements over the
     * stand-in {@code [[I}, and leaves an opaque entry: its element is a class, which the IR has no type for.
     */
    private void arrayRead(int i, int op) throws LiftFailure {
        Entry index = bounded(pop(i, Ir.Type.I));
        Entry array = popReference(i);
        ArrayRef a = asLocal(i, array, array.isNullLike() ? standIn(i, op, array) : null);
        if (!fits(op, a.type())) {
            throw fail(i, Refusal.mnemonic(op) + " on an array of type " + a.type());
        }
        out.add(new Ir.CheckNonNull(a.place(), line()));
        out.add(new Ir.CheckIndex(a.place(), index.expr, line()));
        String temporary = names.fresh("t" + (++temporaries));
        boolean opaque = array.form == Form.OPAQUE;
        Ir.Type access = opaque ? Ir.Type.I : a.type().access();
        locals.add(new Ir.Local(temporary, access));
        out.add(new Ir.Assign(temporary, new Ir.Load(new Ir.ElemPlace(a.place(), index.expr)), line()));
        stack.add(opaque ? Entry.opaque(temporary, 1) : Entry.load(temporary, access));
    }

    /**
     * L24: {@code iastore} … {@code aastore}. The statements hold the value and the index as they stand (no L13 store: their depth is that of
     * the entry): {@code check.nonnull(a)}, {@code check.index(a, i)} and {@code store elem(a, i) := v}. The value of an {@code aastore} is
     * the row (a load of a local of the element type) or a null entry, typed as the element type (L22).
     */
    private void arrayWrite(int i, int op) throws LiftFailure {
        boolean reference = op == Opcodes.AASTORE;
        Entry value = reference ? popReference(i) : pop(i, op == Opcodes.LASTORE ? Ir.Type.J : Ir.Type.I);
        Entry index = pop(i, Ir.Type.I);
        Entry array = popReference(i);
        ArrayRef a = asLocal(i, array, array.isNullLike() ? standIn(i, op, array) : null);
        if (!fits(op, a.type())) {
            throw fail(i, Refusal.mnemonic(op) + " on an array of type " + a.type());
        }
        if (reference) {
            value = typedNull(value, (Ir.ArrayType) a.type().element());
            if (!a.type().element().equals(value.type)) {
                throw fail(i, "an aastore of " + value.type + " into an array of type " + a.type() + ", which step 3 refuses");
            }
        }
        out.add(new Ir.CheckNonNull(a.place(), line()));
        out.add(new Ir.CheckIndex(a.place(), index.expr, line()));
        out.add(new Ir.Store(new Ir.ElemPlace(a.place(), index.expr), value.expr, line()));
    }

    /** L25: {@code arraylength}: {@code check.nonnull(a)}, then the pending expression {@code alen(a)}, which reads the local {@code a} (L3). */
    private void arrayLength(int i) throws LiftFailure {
        Entry array = popReference(i);
        Ir.LocalPlace place = asLocal(i, array, NULL_TEST_TYPE).place();
        out.add(new Ir.CheckNonNull(place, line()));
        stack.add(new Entry(new Ir.Alen(place), Ir.Type.I, Set.of(place.name()), 1, 1));
    }

    /**
     * L26: {@code newarray}. The count is stored first when its depth is 64 (L13); then {@code check.newsize(n)} and
     * {@code assign(t, newarray(type, n))}, and the entry is {@code load t}.
     */
    private void newArray(int i, IntInsnNode insn) throws LiftFailure {
        Ir.Type element = switch (insn.operand) {
            case Opcodes.T_BOOLEAN -> Ir.Type.Z;
            case Opcodes.T_CHAR -> Ir.Type.C;
            case Opcodes.T_BYTE -> Ir.Type.B;
            case Opcodes.T_SHORT -> Ir.Type.S;
            case Opcodes.T_INT -> Ir.Type.I;
            case Opcodes.T_LONG -> Ir.Type.J;
            default -> throw fail(i, "newarray of a float or a double reached the translator; it should have been refused");
        };
        Entry count = bounded(pop(i, Ir.Type.I));
        allocate(new Ir.ArrayType(element), List.of(count), (type, counts) -> new Ir.NewArray(type, counts.get(0)));
    }

    /**
     * L26: {@code multianewarray D d}. One count is {@code newarray D}'s (the IR's {@code multianewarray} has two or more). Otherwise the
     * {@code d} counts are popped, the last on top, and L13 applies to each from the first to the last; one {@code check.newsize} each, in
     * order, then {@code assign(t, multianewarray(D, counts))}. Only a {@code d} that is the number of dimensions of {@code D} gets here.
     */
    private void multiNewArray(int i, MultiANewArrayInsnNode insn) throws LiftFailure {
        Ir.Type type = Ir.Type.of(insn.desc).filter(t -> t instanceof Ir.ArrayType a && a.dimensions() == insn.dims)
                .orElseThrow(() -> fail(i, "multianewarray " + insn.desc + " " + insn.dims + " reached the translator; it should have been refused"));
        Entry[] counts = new Entry[insn.dims];
        for (int k = counts.length - 1; k >= 0; k--) {
            counts[k] = pop(i, Ir.Type.I);
        }
        for (int k = 0; k < counts.length; k++) {
            counts[k] = bounded(counts[k]);
        }
        allocate((Ir.ArrayType) type, List.of(counts), (t, values) -> insn.dims == 1 ? new Ir.NewArray(t, values.get(0)) : new Ir.MultiNewArray(t, values));
    }

    /** One {@code check.newsize} for each count, in order, then the allocation into a fresh temporary, whose load is the entry. */
    private void allocate(Ir.ArrayType type, List<Entry> counts, java.util.function.BiFunction<Ir.ArrayType, List<Ir.Expr>, Ir.Expr> node) {
        List<Ir.Expr> values = new ArrayList<>();
        for (Entry count : counts) {
            out.add(new Ir.CheckNewSize(count.expr, line()));
            values.add(count.expr);
        }
        String temporary = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(temporary, type));
        out.add(new Ir.Assign(temporary, node.apply(type, values), line()));
        stack.add(Entry.load(temporary, type));
    }

    /**
     * L29: one of the four Kotlin signatures that test for {@code null}. It pops the text entry when it has one, and the array or class entry; it writes
     * {@code check.nonnull(a)} and nothing else (a null entry gets its temporary first, L22).
     */
    private void intrinsic(int i, MethodInsnNode insn) throws LiftFailure {
        if (Calls.takesText(insn)) {
            if (stack.isEmpty() || stack.get(stack.size() - 1).form != Form.TEXT) {
                throw fail(i, "the call needs the text entry of its message on the stack");
            }
            stack.remove(stack.size() - 1);
        }
        Entry array = popReference(i);
        out.add(new Ir.CheckNonNull(asReferenceLocal(i, array, NULL_TEST_TYPE).place(), line()));
    }

    // ---- objects (L30 to L37) ----

    /** The local that an instruction of objects uses as its object, and its type. */
    private record RefLocal(Ir.LocalPlace place, Ir.Type type) {}

    /**
     * L22, L32, L34: the local that a {@code getfield}, a {@code putfield}, a Kotlin test for {@code null} or a call uses as its object: an entry
     * that is the load of a local of an array or class type is that local; a null entry (or, in a shape, the opaque result of a call) gets
     * {@code assign(t, const null)} first, with a fresh temporary {@code t} of the type {@code standIn}, so that the place of the checks and
     * of the access is always a local (V-FIELD-1, V-ELEM-1).
     */
    private RefLocal asReferenceLocal(int i, Entry e, Ir.Type standIn) throws LiftFailure {
        if (e.isNullLike()) {
            String temporary = names.fresh("t" + (++temporaries));
            locals.add(new Ir.Local(temporary, standIn));
            out.add(new Ir.Assign(temporary, new Ir.Const(standIn, NULL_VALUE), line()));
            return new RefLocal(new Ir.LocalPlace(temporary), standIn);
        }
        if (e.isValue() && e.type.isReference() && e.expr instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
            return new RefLocal(p, e.type);
        }
        throw fail(i, "an instruction needs the load of a local of an array or class type and the stack holds " + describe(e));
    }

    /**
     * L31, L35: {@code new C}. An object class of kind {@code final} or {@code class} gives {@code assign(t, new C)} with a fresh temporary
     * {@code t} of its class type, at the instruction, and the entry is {@code load t}; a modeled exception class gives an exception entry and
     * no statement. Anything else is refused before ({@link Refusal}).
     */
    private void newObject(int i, TypeInsnNode insn) throws LiftFailure {
        String c = insn.desc;
        if (world.newException(cn.name, c)) {
            stack.add(Entry.exception(new Exn(c)));
            return;
        }
        if (!world.instantiable(c) || !world.accessible(cn.name, c)) {
            throw fail(i, "a new of " + c + " reached the translator; it should have been refused");
        }
        Ir.ClassType type = new Ir.ClassType(World.binary(c));
        String temporary = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(temporary, type));
        out.add(new Ir.Assign(temporary, new Ir.New(type.name()), line()));
        stack.add(Entry.load(temporary, type));
    }

    /** The class that declares the field of a {@code getfield} or {@code putfield} (L32), as the JVM resolves it; the instruction is linked, or it was refused. */
    private String declaringClass(int i, FieldInsnNode insn) throws LiftFailure {
        World.Resolution r = world.resolveField(insn.owner, insn.name, insn.desc);
        if (r.found().isEmpty()) {
            throw fail(i, "the field " + insn.owner + "." + insn.name + " reached the translator and cannot be resolved; it should have been refused");
        }
        return World.binary(r.found().get().declaring().name);
    }

    /** The type of a place of a field of type {@code desc} (3.1): {@code I} for {@code Z}, {@code B}, {@code S}, {@code C} and {@code I}, {@code J}, an array type or a class type. */
    private Ir.Type accessType(int i, String desc) throws LiftFailure {
        Type t = Type.getType(desc);
        return switch (t.getSort()) {
            case Type.BOOLEAN, Type.BYTE, Type.SHORT, Type.CHAR, Type.INT -> Ir.Type.I;
            case Type.LONG -> Ir.Type.J;
            case Type.ARRAY, Type.OBJECT -> world.irType(t)
                    .orElseThrow(() -> fail(i, "a field of type " + desc + " reached the translator; it should have been refused"));
            default -> throw fail(i, "a field of type " + desc + " reached the translator; it should have been refused");
        };
    }

    /**
     * L32: {@code getfield}. Pops the receiver and writes {@code check.nonnull(a)} and {@code assign(t, load field(a, C, name))}, with {@code C} the
     * class that declares the field and {@code t} a fresh temporary of the field's access type; the entry is {@code load t}. A null entry gets
     * its temporary first (L22), before the checks.
     */
    private void getField(int i, FieldInsnNode insn) throws LiftFailure {
        String declaring = declaringClass(i, insn);
        Ir.Type access = accessType(i, insn.desc);
        RefLocal receiver = asReferenceLocal(i, popReference(i), new Ir.ClassType(World.binary(insn.owner)));
        out.add(new Ir.CheckNonNull(receiver.place(), line()));
        String temporary = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(temporary, access));
        out.add(new Ir.Assign(temporary, new Ir.Load(new Ir.FieldPlace(receiver.place(), declaring, insn.name)), line()));
        stack.add(Entry.load(temporary, access));
    }

    /** L38: a read is materialized at its instruction, even if a later pop drops the value. */
    private void getStatic(int i, FieldInsnNode insn) throws LiftFailure {
        Ir.FieldKey key = ExtractedConstants.key(insn.owner, insn.name, insn.desc);
        String temporary = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(temporary, key.accessType()));
        out.add(new Ir.Assign(temporary, new Ir.Load(new Ir.StaticPlace(key)), line()));
        stack.add(Entry.load(temporary, key.accessType()));
    }

    /**
     * L32: {@code putfield}. Pops the value and then the receiver and writes {@code check.nonnull(a)} and {@code store field(a, C, name) := v}. The
     * value is held as it stands (the statement holds it, so its depth is that of the entry); a null entry is the constant {@code null} of the
     * field's type. The narrowing of the store is the meaning of the {@code store} for the type of the field (section 1): the lifter writes no
     * conversion of its own.
     */
    private void putField(int i, FieldInsnNode insn) throws LiftFailure {
        String declaring = declaringClass(i, insn);
        Ir.Type access = accessType(i, insn.desc);
        Entry value = access.isReference() ? typedNull(popReference(i), access) : pop(i, access);
        if (access.isReference() && !sameReference(access, value.type)) {
            throw fail(i, "a putfield of " + value.type + " into a field of type " + access);
        }
        RefLocal receiver = asReferenceLocal(i, popReference(i), new Ir.ClassType(World.binary(insn.owner)));
        out.add(new Ir.CheckNonNull(receiver.place(), line()));
        out.add(new Ir.Store(new Ir.FieldPlace(receiver.place(), declaring, insn.name), value.expr, line()));
    }

    /** L35: {@code athrow} of an initialized exception entry: the statement {@code throw} with the entry's class. */
    private void throwException(int i) throws LiftFailure {
        Entry e = popException(i);
        if (!e.exn.initialized) {
            throw fail(i, "an athrow of an exception that no modeled constructor has run on reached the translator; it should have been refused");
        }
        out.add(new Ir.Throw(World.binary(e.exn.className), line()));
    }

    private Entry popException(int i) throws LiftFailure {
        if (stack.isEmpty()) {
            throw fail(i, "the operand stack is empty where the instruction needs an exception");
        }
        Entry e = stack.remove(stack.size() - 1);
        if (e.form != Form.EXN) {
            throw fail(i, "the instruction needs an exception and the stack holds " + describe(e));
        }
        return e;
    }

    /**
     * L35: pops the message of a modeled constructor and drops it (an exception shows its class only). A {@code String} reaches the constructor of
     * a lifted method as a text entry (L29) or as a null entry (L22: {@code (String) null}, or a local that holds only {@code null}); in a shape the
     * result of a call that has no model is an opaque entry. A pure entry has no effect, so dropping it loses nothing.
     */
    private void popMessage(int i) throws LiftFailure {
        Form form = stack.isEmpty() ? null : stack.get(stack.size() - 1).form;
        if (form != Form.TEXT && form != Form.NULL && form != Form.OPAQUE) {
            throw fail(i, "the constructor needs the message (a text, a null or, in a shape, an opaque entry) on the stack");
        }
        stack.remove(stack.size() - 1);
    }

    /**
     * L33, L35: {@code invokespecial} of an {@code <init>}, sorted by {@link Constructors#classify}. A modeled constructor of an exception class
     * initializes the exception entry and drops its message (a text entry) and writes nothing; {@code Object.<init>} and {@code Record.<init>} on
     * {@code this} write nothing; any other is the statement {@code call(owner#<init>desc, [R, arguments…])} with {@code dispatch} {@code exact}, at
     * the position of the instruction, and nothing is pushed. The arguments are bounded left to right as L13 says (the receiver is a load: depth 1),
     * and the call needs no {@code check.nonnull}: its receiver is an object that a {@code new} made, or {@code this}.
     */
    private void construct(int i, MethodInsnNode insn) throws LiftFailure {
        Constructors.Kind kind = Constructors.classify(world, cn, mn, code, leaders, i);
        Type[] parameters = Type.getArgumentTypes(insn.desc);
        switch (kind) {
            case DELEGATION -> {
                // Dropping the entries preserves every statement already emitted while evaluating arguments.
                for (int k = 0; k < parameters.length; k++) stack.removeLast();
                Entry receiver = popReference(i);
                if (!(receiver.expr instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && p.name().equals(receiverName))) {
                    throw fail(i, "a delegation receiver is not load this");
                }
            }
            case EXCEPTION -> {
                if (parameters.length == 1) {
                    popMessage(i);
                }
                Entry receiver = popException(i);
                if (!receiver.exn.className.equals(insn.owner)) {
                    throw fail(i, "the constructor of " + insn.owner + " runs on an exception of " + receiver.exn.className);
                }
                receiver.exn.initialized = true; // every copy of the entry shares the state
            }
            case NOOP -> {
                Entry receiver = popReference(i);
                if (!(receiver.expr instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && p.name().equals(receiverName))) {
                    throw fail(i, "Object.<init> on a receiver that is not this reached the translator; it should have been a call with no model");
                }
            }
            case CALL -> {
                int below = stack.size() - 1 - parameters.length;
                if (below >= 0 && stack.get(below).form == Form.EXN) {
                    // A constructor of a modeled exception class that L35 does not model (another descriptor, one that the class does not declare, one
                    // that the caller cannot call): the callee has no model (UNKNOWN_EXTERNAL, 7.1), so the method is refused whatever is written
                    // here. An exception entry has no expression, so no statement is; the arguments (a text entry among them) are dropped with it.
                    stack.subList(below, stack.size()).clear();
                    return;
                }
                boolean marker = Markers.target(world, insn);
                if (marker) popReference(i);
                Entry[] args = new Entry[parameters.length - (marker ? 1 : 0)];
                for (int k = args.length - 1; k >= 0; k--) {
                    args[k] = argument(i, parameters[k]);
                }
                Entry receiver = popReference(i);
                if (receiver.isNullLike()) {
                    throw fail(i, "a constructor on a null entry");
                }
                List<Ir.Expr> values = new ArrayList<>();
                values.add(bounded(receiver).expr);
                for (int k = 0; k < args.length; k++) {
                    args[k] = bounded(args[k]); // L13: the call counts one level, so an argument of depth 64 is stored; the left one first
                    values.add(args[k].isNullLike() ? new Ir.Const(nullType(parameters[k]), NULL_VALUE) : args[k].expr);
                }
                String target = World.binary(insn.owner) + "#<init>" + insn.desc;
                Ir.Call node = new Ir.Call(target, values, Optional.of(Ir.Dispatch.exact));
                callsByOffset.put(code.offset[i], node);
                out.add(new Ir.CallStmt(node, line()));
            }
            default -> throw fail(i, "a constructor call that step 1 refuses reached the translator");
        }
    }

    /** The type that a null entry gets as the argument for a parameter of type {@code t} (L22): the array or class type of the parameter; in a shape only, any other gets {@code [I}. */
    private Ir.Type nullType(Type t) throws LiftFailure {
        return world.irType(t).filter(Ir.Type::isReference).orElse(NULL_TEST_TYPE);
    }

    // ---- the stack instructions (L2) ----

    /** {@code pop} (1 word) and {@code pop2} (2 words): drop the top entries that make up that many words. */
    private void remove(int i, int words) throws LiftFailure {
        int top = stack.size();
        int from = groupStart(i, top, words);
        stack.subList(from, top).clear();
    }

    /**
     * {@code dup} (1, 0), {@code dup_x1} (1, 1), {@code dup_x2} (1, 2), {@code dup2} (2, 0), {@code dup2_x1} (2, 1),
     * {@code dup2_x2} (2, 2): the top {@code copyWords} words are copied to below the {@code belowWords} words under
     * them. Words are what the JVMS forms speak of (a long is two), so one rule covers all the forms of each
     * instruction.
     */
    private void duplicate(int i, int copyWords, int belowWords) throws LiftFailure {
        int top = stack.size();
        int from = groupStart(i, top, copyWords);
        int at = groupStart(i, from, belowWords);
        for (int k = from; k < top; k++) {
            if (stack.get(k).nodes > MAX_COPY) {
                materialize(k);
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

    /** The index where the entries that make up {@code words} words end at {@code end}; the boundary must fall between entries. */
    private int groupStart(int i, int end, int words) throws LiftFailure {
        int start = end;
        int w = 0;
        while (w < words) {
            if (start == 0) {
                throw fail(i, "the stack has fewer than " + words + " words where the instruction needs them");
            }
            start--;
            w += stack.get(start).words();
        }
        if (w != words) {
            throw fail(i, "a long straddles the boundary of a stack instruction");
        }
        return start;
    }

    // ---- freshness (L3) ----

    /** L36: an upcast keeps the entry; a downward cast becomes a marked same-reference copy. */
    private void treeCast(int i, TypeInsnNode insn) throws LiftFailure {
        Type from = frames[code.listIndex[i]].getStack(frames[code.listIndex[i]].getStackSize() - 1).getType();
        if (TypeAnalysis.castCannotThrow(world, cn.name, from, insn.desc)) return;
        Entry arg = popReference(i);
        if (!(arg.expr instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace)) arg = storeToTemporary(arg);
        Ir.ClassType target = new Ir.ClassType(World.binary(insn.desc));
        String name = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(name, target));
        Ir.Assign assignment = new Ir.Assign(name, arg.expr, true, line());
        out.add(assignment);
        narrowingOffsets.put(assignment, code.offset[i]);
        stack.add(Entry.load(name, target));
    }

    /** Stores the entry to a new temporary (named and counted as L3's) and returns a load of it. */
    private Entry storeToTemporary(Entry e) {
        String temporary = names.fresh("t" + (++temporaries));
        locals.add(new Ir.Local(temporary, e.type));
        out.add(new Ir.Assign(temporary, e.expr, line()));
        return Entry.load(temporary, e.type);
    }

    /** Stores the entry at {@code index} to a new temporary and leaves a load of it in its place. */
    private void materialize(int index) {
        stack.set(index, storeToTemporary(stack.get(index)));
    }

    /**
     * L13: an entry of depth 64 that an instruction pops to build a node over it is stored first, so that the node has
     * depth at most 64 (3.4); any other entry is returned as it is. The stack holds no entry deeper than 64.
     */
    private Entry bounded(Entry e) {
        return e.depth >= Ir.MAX_EXPR_DEPTH ? storeToTemporary(e) : e;
    }

    /** Immediately before an assignment to {@code name}: every entry that reads it is stored, bottom of the stack first. */
    private void materializeReading(String name) {
        for (int k = 0; k < stack.size(); k++) {
            if (stack.get(k).reads.contains(name)) {
                materialize(k);
            }
        }
    }

    // ---- small helpers ----

    /** Pops a value of the type {@code I} or {@code J}. */
    private Entry pop(int i, Ir.Type type) throws LiftFailure {
        if (stack.isEmpty()) {
            throw fail(i, "the operand stack is empty where the instruction needs a value");
        }
        Entry e = stack.remove(stack.size() - 1);
        if (typeRows && e.form == Form.OPAQUE) return unknown(type == Ir.Type.J ? Kind.LONG : Kind.INT);
        if (!e.isValue() || !type.equals(e.type)) {
            throw fail(i, "the instruction needs " + type + " and the stack holds " + describe(e));
        }
        return e;
    }

    /**
     * Pops a reference: the load of an array or class local, a null entry (L22) or, in a shape, the opaque result of a call that has none of the
     * IR's types (one word). An exception entry or a text entry is no reference: the instructions that take them pop them by their own rule.
     */
    private Entry popReference(int i) throws LiftFailure {
        if (stack.isEmpty()) {
            throw fail(i, "the operand stack is empty where the instruction needs a reference");
        }
        Entry e = stack.remove(stack.size() - 1);
        boolean reference = e.form == Form.NULL || (e.form == Form.OPAQUE && e.words() == 1) || (e.isValue() && e.type.isReference());
        if (!reference) {
            throw fail(i, "the instruction needs a reference and the stack holds " + describe(e));
        }
        return e;
    }

    /** Pops the opaque result of a call (a shape only) of {@code words} words: a {@code float} or a {@code double}. */
    private Entry popOpaque(int i, int words) throws LiftFailure {
        if (stack.isEmpty()) {
            throw fail(i, "the operand stack is empty where the instruction needs a value");
        }
        Entry e = stack.remove(stack.size() - 1);
        if (e.form != Form.OPAQUE || e.words() != words) {
            throw fail(i, "the instruction needs a value of " + words + " words and the stack holds " + describe(e));
        }
        return e;
    }

    private static String describe(Entry e) {
        return e.isValue() ? String.valueOf(e.type) : e.form.name().toLowerCase(java.util.Locale.ROOT) + " entry";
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
        return Collections.unmodifiableSet(u);
    }

    private Optional<Integer> line() {
        return currentLine == 0 ? Optional.empty() : Optional.of(currentLine);
    }

    /** The translator's stack and the analysis' agree in size and kinds before each instruction. */
    private void checkStack(int i, Frame<BasicValue> frame) throws LiftFailure {
        if (frame.getStackSize() != stack.size()) {
            throw fail(i, "the analysis has " + frame.getStackSize() + " values on the stack and the translator has " + stack.size());
        }
        for (int k = 0; k < stack.size(); k++) {
            Kind kind = TypeAnalysis.kind(frame.getStack(k), world);
            boolean untyped = typeRows && stack.get(k).form == Form.OPAQUE && (kind.sort() == Sort.UNSET || kind.sort() == Sort.OTHER_VALUE);
            if (!untyped && !agrees(stack.get(k), kind)) {
                throw fail(i, "stack entry " + k + " is a " + describe(stack.get(k)) + " for the translator and " + kind + " for the analysis");
            }
        }
    }

    /**
     * Whether the analysis' kind is the one that the entry stands for: an {@code int}, a {@code long}, an array or a class of the entry's type, a
     * {@code null}, the {@code String} of a text entry and an exception (another reference), and for an opaque result of a shape what the callee's
     * descriptor gave (a {@code float} or another reference of one word, a {@code double} of two).
     */
    private static boolean agrees(Entry e, Kind kind) {
        return switch (e.form) {
            case VALUE -> e.type == Ir.Type.I ? kind.sort() == Sort.INT
                    : e.type == Ir.Type.J ? kind.sort() == Sort.LONG
                    : kind.isArray() ? kind.array().equals(e.type) : kind.isClass() && kind.clazz().equals(e.type);
            case NULL -> kind.sort() == Sort.NULL;
            case TEXT, EXN -> kind.sort() == Sort.OTHER;
            case OPAQUE -> e.words() == 2 ? kind.sort() == Sort.DOUBLE : kind.sort() == Sort.FLOAT || kind.sort() == Sort.OTHER;
        };
    }

    private void checkSlot(int i, int slot, Ir.Type type, Frame<BasicValue> frame) throws LiftFailure {
        Sort want = type == Ir.Type.J ? Sort.LONG : Sort.INT;
        if (TypeAnalysis.kind(frame.getLocal(slot), world).sort() != want) {
            throw fail(i, "slot " + slot + " is read as " + type + " and the analysis has another kind there");
        }
    }

    private LiftFailure fail(int i, String message) {
        return new LiftFailure(id, "at offset " + code.offset[i] + " (" + Refusal.mnemonic(code.insns[i].getOpcode()) + "): " + message);
    }
}
