package achates.lift;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.SourceInterpreter;
import org.objectweb.asm.tree.analysis.SourceValue;

/**
 * What an {@code invokespecial} of an {@code <init>} is ({@code docs/ir-spec.md} L33 and L35), decided from the instruction, the caller and the
 * class files and the origin of the receiver on the stack, so that the scan of step 1 and the translator say the same: the sorting of a
 * constructor call is one function.
 *
 * <p>There are four kinds. {@link Kind#NOOP}: {@code java/lang/Object.<init>()V} or {@code java/lang/Record.<init>()V} called on {@code this}
 * by a constructor of an object class (they have no state, so the call has no statement), the instruction naming a {@code Methodref}: with
 * {@code itf} the JVM throws {@code IncompatibleClassChangeError} (L19 (a)), and the call is one with no model. {@link Kind#EXCEPTION}: a modeled constructor of a
 * modeled exception class, which the caller can call (L35: the class declares it, and the class and the constructor are accessible to the
 * caller as L33 says), and which initializes an exception entry and has no statement. {@link Kind#CALL}: any other constructor whose id fits
 * 2.2: the statement {@code call} when the callee is a method of the run (7.1, L33), else a callee with no model ({@code UNKNOWN_EXTERNAL},
 * which is {@link Closure}'s); that holds for the constructor of an exception class that is not modeled or linked, whose receiver stays an
 * uninitialized exception entry. {@link Kind#REFUSED}: a constructor whose id does not fit 2.2: {@code UNSUPPORTED_INSN:invokespecial}.
 */
final class Constructors {
    private Constructors() {}

    enum Kind {
        NOOP,
        DELEGATION,
        EXCEPTION,
        CALL,
        REFUSED
    }

    /**
     * The constructors of a modeled exception class that L35 models, as called from a method of the class {@code caller}: {@code ()V} and
     * {@code (Ljava/lang/String;)V}, declared by the class (the twelve predefined classes declare both, public) and linked as L33 says for the
     * constructor of an object class (the JVM throws {@code NoSuchMethodError} when the class the instruction names does not declare the
     * constructor, {@code IllegalAccessError} when the class or the constructor is not accessible to the caller, and
     * {@code IncompatibleClassChangeError} when the instruction names an {@code InterfaceMethodref}, {@code itf}, of a class: L19 (a)).
     */
    static boolean modeledException(World world, ClassNode caller, String owner, String desc, boolean itf) throws LiftFailure {
        if (itf || (!desc.equals("()V") && !desc.equals("(Ljava/lang/String;)V")) || !world.modeledException(owner)) {
            return false; // a modeled exception class is never an interface, so the flag is never the right one
        }
        if (World.predefined(owner)) {
            return true;
        }
        for (MethodNode mn : world.known(owner).node().methods) {
            if (mn.name.equals("<init>") && mn.desc.equals(desc)) {
                return Linking.linkedConstructor(caller, world.known(owner).node(), mn, false);
            }
        }
        return false;
    }

    /** True for an {@code invokespecial} of a method named {@code <init>}. */
    static boolean isConstructorCall(AbstractInsnNode insn) {
        return insn.getOpcode() == Opcodes.INVOKESPECIAL && insn instanceof MethodInsnNode m && m.name.equals("<init>");
    }

    /**
     * The kind of the constructor call at instruction {@code i}. {@code leader} is the leaders of the method (L14: the instruction before a
     * leader is in another block).
     */
    static Kind classify(World world, ClassNode cn, MethodNode mn, Code code, boolean[] leader, int i) throws LiftFailure {
        MethodInsnNode call = (MethodInsnNode) code.insns[i];
        if ((call.owner.equals(World.OBJECT) || call.owner.equals(World.RECORD)) && !call.itf && call.desc.equals("()V")
                && thisReceiver(world, cn, mn, code, leader, i) && world.objectClass(cn.name)) {
            return Kind.NOOP;
        }
        if (modeledException(world, cn, call.owner, call.desc, call.itf)) {
            return Kind.EXCEPTION;
        }
        if (world.objects() && world.trees().node(call.owner) && thisReceiver(world, cn, mn, code, leader, i)
                && world.delegations().call(World.binary(cn.name) + "#" + mn.name + mn.desc, cn, call)) {
            return Kind.DELEGATION;
        }
        return Calls.callee(call).isPresent() ? Kind.CALL : Kind.REFUSED;
    }

    /**
     * Whether the receiver of the {@code invokespecial} at {@code i} is the stack entry {@code load this} of L30/L33. Origins follow the
     * stack operations, not instruction adjacency. A local copy is a load of that other local, and a value carried into a block is a load
     * of its stack variable (L15); neither is {@code load this}. Slot-0 stores alone do not erase this proof (L30/L33).
     */
    static boolean thisReceiver(World world, ClassNode cn, MethodNode mn, Code code, boolean[] leader, int i) throws LiftFailure {
        if (code.constructorThisReceivers == null) {
            code.constructorThisReceivers = thisReceivers(world, cn, mn, code, leader);
        }
        return code.constructorThisReceivers.contains(i);
    }

    private static Set<Integer> thisReceivers(World world, ClassNode cn, MethodNode mn, Code code, boolean[] leader) throws LiftFailure {
        if (!mn.name.equals("<init>") || (mn.access & Opcodes.ACC_STATIC) != 0) {
            return Set.of();
        }
        boolean storesZero = false;
        for (AbstractInsnNode insn : code.insns) {
            if (insn instanceof VarInsnNode v && v.getOpcode() == Opcodes.ASTORE && v.var == 0) { storesZero = true; }
        }
        ConstructorLocals locals = storesZero ? new ConstructorLocals(cn, mn, code, leader, world) : null;
        Set<Integer> found = new HashSet<>();
        record Receiver(int call, int load, SourceValue value) {}
        List<Receiver> receivers = new ArrayList<>();
        ReceiverFrame frame = new ReceiverFrame(code.size(), locals);
        StackOrigins origins = new StackOrigins(locals);
        for (int i = 0; i < code.size(); i++) {
            if (locals != null) { locals.begin(i); }
            if (leader[i]) { frame.clearStack(); } // L15: incoming entries are stack-variable loads, never load this
            if (!stackDescriptor(code.insns[i])) {
                // Step 1 can refuse a descriptor that ASM's stack operations cannot read. It is no origin proof, not a tool failure.
                // Keep earlier receivers; a later aload 0 can establish a new proof without interpreting this instruction.
                frame.clearStack();
                if (locals != null) { locals.finish(i, List.of()); }
                continue;
            }
            int arguments = isConstructorCall(code.insns[i])
                    ? java.util.Arrays.stream(Type.getArgumentTypes(((MethodInsnNode) code.insns[i]).desc)).mapToInt(Type::getSize).sum() : -1;
            if (arguments >= 0 && frame.getStackSize() > arguments) {
                SourceValue receiver = frame.getStack(frame.getStackSize() - arguments - 1);
                if (receiver.insns.size() == 1) {
                    AbstractInsnNode source = receiver.insns.iterator().next();
                    if (source instanceof VarInsnNode v && v.getOpcode() == Opcodes.ALOAD && v.var == 0) {
                        receivers.add(new Receiver(i, code.position(source), receiver));
                    }
                }
            }
            try {
                frame.executeWords(code.insns[i], origins);
            } catch (AnalyzerException | RuntimeException | AssertionError e) {
                if (!TypeAnalysis.decidedAnalysis(e)) {
                    throw LiftFailure.internal(cn.name.replace('/', '.') + "#" + mn.name + mn.desc, "internal error reading constructor receivers: " + e, e);
                }
                frame.incomplete = true; // no proof survives an invalid stack operation; the regular rows/analysis judge the method
            }
            if (frame.incomplete) {
                frame.clearStack();
                frame.incomplete = false;
            }
            if (locals != null && locals.ends(i)) {
                List<SourceValue> stack = new ArrayList<>();
                for (int j = 0; j < frame.getStackSize(); j++) { stack.add(frame.getStack(j)); }
                locals.finish(i, stack);
            }
        }
        if (locals == null) {
            for (Receiver receiver : receivers) { found.add(receiver.call); }
        } else {
            locals.connect();
            int[] assignments = new int[code.size() + 1];
            for (int i = 0; i < code.size(); i++) {
                assignments[i + 1] = assignments[i] + (locals.materializes(i) ? 1 : 0);
            }
            for (Receiver receiver : receivers) {
                if (locals.isThis(receiver.value) && assignments[receiver.call] == assignments[receiver.load]) { found.add(receiver.call); }
            }
        }
        return Set.copyOf(found);
    }

    /** Validate every descriptor consumed by Frame/SourceInterpreter before asking ASM for its stack effect. */
    private static boolean stackDescriptor(AbstractInsnNode insn) {
        if (insn instanceof MethodInsnNode call) { return StackDescriptors.method(call.desc); }
        if (insn instanceof InvokeDynamicInsnNode call) { return StackDescriptors.method(call.desc); }
        if (insn instanceof FieldInsnNode field) { return StackDescriptors.field(field.desc); }
        if (insn instanceof LdcInsnNode ldc && ldc.cst instanceof ConstantDynamic constant) {
            return StackDescriptors.field(constant.getDescriptor());
        }
        return true;
    }

    /**
     * A block-local proof on words, with no type analysis of a refused caller. L2's nine stack instructions have the same word
     * permutation in every category form: use ASM's all-category-1 form on these words. A two-word result is two unknown words;
     * other instructions consume words according to their opcode/descriptor. Only aload 0 supplies a proven one-word origin.
     * Missing words stand for L15's incoming stack variables, never this, and do not erase the known words above them. The regular
     * verifier/analysis and translator still check categories and the receiver expression before any model is written.
     */
    private static final class ReceiverFrame extends Frame<SourceValue> implements Opcodes {
        private static final SourceValue UNKNOWN = new SourceValue(1);
        private static final SourceValue WIDE = new SourceValue(2);
        private static final Type[] NO_ARGUMENTS = new Type[0];
        private Type[] arguments = NO_ARGUMENTS;
        private int widePops;
        private int popped;
        boolean incomplete;
        // This is one linear walk, not a verifier: even a refused method may exceed the JVM's max_stack. Complete stack effects
        // add at most two words. Six spare words cover dup2_x2's pushes after synthetic incoming words are popped.
        // Code.read bounds instructionCount by code_length <= 65,535; F1's bound is independent of max_stack.
        private final ConstructorLocals locals;
        ReceiverFrame(int instructionCount, ConstructorLocals locals) { super(0, 2 * instructionCount + 6); this.locals = locals; }
        @Override public SourceValue getLocal(int index) { return locals == null ? UNKNOWN : locals.local(index); }
        @Override public void setLocal(int index, SourceValue value) { if (locals != null) { locals.store(index, value); } }

        void executeWords(AbstractInsnNode insn, StackOrigins origins) throws AnalyzerException {
            arguments = insn instanceof MethodInsnNode call ? Type.getArgumentTypes(call.desc)
                    : insn instanceof InvokeDynamicInsnNode call ? Type.getArgumentTypes(call.desc) : NO_ARGUMENTS;
            popped = 0;
            // Bits name two-word operands in Frame.execute's pop order (top first). All unlisted operands are one word.
            widePops = switch (insn.getOpcode()) {
                case LSTORE, DSTORE, LNEG, DNEG, L2I, L2F, L2D, D2I, D2L, D2F, LRETURN, DRETURN,
                        LASTORE, DASTORE -> 1;
                case LADD, DADD, LSUB, DSUB, LMUL, DMUL, LDIV, DDIV, LREM, DREM, LAND, LOR, LXOR,
                        LCMP, DCMPL, DCMPG -> 3;
                case LSHL, LSHR, LUSHR -> 2; // int shift distance, then long value
                case PUTSTATIC, PUTFIELD -> Type.getType(((FieldInsnNode) insn).desc).getSize() == 2 ? 1 : 0;
                default -> 0;
            };
            super.execute(insn, origins);
        }

        @Override public SourceValue pop() {
            int width = popped < arguments.length ? arguments[arguments.length - 1 - popped].getSize()
                    : popped < 2 && (widePops & (1 << popped)) != 0 ? 2 : 1;
            popped++;
            SourceValue word = popWord();
            if (width == 1) { return word; }
            popWord();
            return WIDE;
        }

        private SourceValue popWord() { return getStackSize() == 0 ? locals == null ? UNKNOWN : locals.incoming() : super.pop(); }

        @Override public void push(SourceValue value) {
            if (value.getSize() == 2) {
                super.push(UNKNOWN);
                super.push(UNKNOWN);
            } else {
                super.push(value);
            }
        }
    }

    /** Loads start new IR expressions; dup/swap move the existing expression, and an admitted checkcast is no statement (L36). */
    private static final class StackOrigins extends SourceInterpreter {
        private final ConstructorLocals locals;
        StackOrigins(ConstructorLocals locals) { super(Opcodes.ASM9); this.locals = locals; }

        @Override public SourceValue newOperation(AbstractInsnNode insn) {
            SourceValue value = super.newOperation(insn);
            return locals == null ? value : locals.produced(insn, value);
        }

        @Override public SourceValue binaryOperation(AbstractInsnNode insn, SourceValue left, SourceValue right) {
            SourceValue value = super.binaryOperation(insn, left, right);
            return locals == null ? value : insn.getOpcode() == Opcodes.AALOAD ? locals.element(left, value) : locals.produced(insn, value);
        }

        @Override public SourceValue naryOperation(AbstractInsnNode insn, List<? extends SourceValue> values) {
            SourceValue value = super.naryOperation(insn, values);
            return locals == null ? value : locals.produced(insn, value);
        }

        @Override public SourceValue copyOperation(AbstractInsnNode insn, SourceValue value) {
            if (insn instanceof VarInsnNode) {
                int size = insn.getOpcode() == Opcodes.LLOAD || insn.getOpcode() == Opcodes.DLOAD ? 2 : 1;
                SourceValue expression = new SourceValue(size, insn);
                return locals == null ? expression : locals.copy(value, expression);
            }
            return value;
        }

        @Override public SourceValue unaryOperation(AbstractInsnNode insn, SourceValue value) {
            if (insn.getOpcode() == Opcodes.CHECKCAST) { return value; }
            SourceValue expression = super.unaryOperation(insn, value);
            return locals == null ? expression : locals.produced(insn, expression);
        }
    }
}
