package achates.lift;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.SimpleVerifier;

/**
 * The types of locals and stack slots at each instruction (PLAN 3.3): ASM's {@code Analyzer} over a {@code SimpleVerifier} that
 * never loads a class, cross-checked against the StackMapTable wherever a frame exists ({@code docs/ir-spec.md} L1, L12).
 *
 * <p>This is a second reading and not the first: the JVM's own verifier has accepted the class before a method is translated
 * ({@link JvmVerifier}), except that the type rows of section 7 are asked before it is (L12: a method that a row refuses is
 * refused on a class that HotSpot rejects too), so the analysis can meet a class that HotSpot rejects. What it throws then, an
 * {@link AnalyzerException}, an {@link AssertionError} of ASM's own operand checks or a {@link RuntimeException}, is a
 * {@link LiftFailure}: the failure of the tool that L12 names, never a refusal. Only step 3 runs this analysis: a method that
 * steps 1 or 2 refuse has no analysis types, including for E2(3)'s arraycopy link.
 *
 * <p>From M3 the analysis tells references apart by their types ({@link Kind}): {@code null}, a primitive array (its type) and
 * another reference. A class is never loaded for this (the classes of the run are compared by name only, which is all that an
 * entry of another reference is asked): the verdict on a method does not depend on the class path of the tool, and a class of the
 * run that is named like a class of the tool is not the tool's.
 *
 * <p>From M4 ({@link World#objects()}) a value of an object class has the kind {@link Sort#CLASS} with its class type (L30), and a
 * {@code checkcast} that cannot throw leaves the operand's type as it is (L36); the frames are compared with the class files as L12
 * says. In the world of M3 every class is {@link Sort#OTHER} and nothing else changes.
 */
final class TypeAnalysis {
    private TypeAnalysis() {}

    /** The type that ASM gives the value of {@code aconst_null}. */
    static final Type NULL_TYPE = Type.getObjectType("null");

    private static final Type OBJECT = Type.getObjectType("java/lang/Object");

    /** What the IR tells apart among the values of the analysis (L22). */
    enum Sort {
        /** Nothing is known: a local that was never assigned, or whose paths disagree. */
        UNSET,
        INT,
        FLOAT,
        LONG,
        DOUBLE,
        /** The reference that only {@code null} can be. */
        NULL,
        /** An array whose leaf is {@code Z}, {@code B}, {@code S}, {@code C}, {@code I} or {@code J}: {@link Kind#array()} is its type. */
        ARRAY,
        /** An object class (2.6, L30), from M4: {@link Kind#clazz()} is its type. */
        CLASS,
        /** Any other reference: a class that is no object class, an array of classes, what two different types merge to. */
        OTHER,
        /** A return address ({@code jsr}), which no row of the IR holds. */
        OTHER_VALUE
    }

    /**
     * The kind of a value of the analysis. {@code array} is present exactly for {@link Sort#ARRAY} and {@code clazz} exactly for
     * {@link Sort#CLASS}.
     */
    record Kind(Sort sort, Ir.ArrayType array, Ir.ClassType clazz) {
        static final Kind UNSET = new Kind(Sort.UNSET, null, null);
        static final Kind INT = new Kind(Sort.INT, null, null);
        static final Kind FLOAT = new Kind(Sort.FLOAT, null, null);
        static final Kind LONG = new Kind(Sort.LONG, null, null);
        static final Kind DOUBLE = new Kind(Sort.DOUBLE, null, null);
        static final Kind NULL = new Kind(Sort.NULL, null, null);
        static final Kind OTHER = new Kind(Sort.OTHER, null, null);

        static Kind of(Ir.ArrayType t) {
            return new Kind(Sort.ARRAY, t, null);
        }

        static Kind of(Ir.ClassType t) {
            return new Kind(Sort.CLASS, null, t);
        }

        boolean isArray() {
            return sort == Sort.ARRAY;
        }

        boolean isClass() {
            return sort == Sort.CLASS;
        }

        boolean isReference() {
            return sort == Sort.NULL || sort == Sort.ARRAY || sort == Sort.CLASS || sort == Sort.OTHER;
        }

        /** The IR type of a value of an array or class kind; null for any other. */
        Ir.Type type() {
            return sort == Sort.ARRAY ? array : sort == Sort.CLASS ? clazz : null;
        }

        /** The words the value takes on the stack and in the locals: 2 for a {@code long} and a {@code double}. */
        int words() {
            return sort == Sort.LONG || sort == Sort.DOUBLE ? 2 : 1;
        }

        @Override
        public String toString() {
            return sort == Sort.ARRAY ? array.descriptor() : sort == Sort.CLASS ? clazz.descriptor() : sort.name().toLowerCase(java.util.Locale.ROOT);
        }
    }

    /** A failure of the world (a class file that cannot be read) inside ASM's analysis, which cannot throw a checked exception of its own. */
    private static final class WorldFailure extends RuntimeException {
        private static final long serialVersionUID = 1L;
        final transient LiftFailure failure;

        WorldFailure(LiftFailure failure) {
            super(failure);
            this.failure = failure;
        }
    }

    /**
     * A verifier that compares references by what L12 says and loads nothing. It checks nothing about the assignability of
     * references (HotSpot did), and merges them by {@link #mergeTypes}.
     */
    static final class Verifier extends SimpleVerifier {
        private final World world;
        private final String caller;

        Verifier(Type owner, World world) {
            super(Opcodes.ASM9, owner, null, null, false);
            this.world = world;
            this.caller = owner.getInternalName();
        }

        /**
         * ASM's array value, with its leaf normalization unchanged. SimpleVerifier 9.10.1 calls getDimensions() in the condition
         * of its bracket-writing loop, scanning the whole prefix per dimension. Count once and build once instead (J2, F1).
         */
        @Override
        public BasicValue newValue(Type type) {
            if (type == null || type.getSort() != Type.ARRAY) {
                return super.newValue(type);
            }
            Type leaf = type.getElementType();
            switch (leaf.getSort()) {
                case Type.BOOLEAN, Type.CHAR, Type.BYTE, Type.SHORT:
                    return new BasicValue(type); // SimpleVerifier preserves these array leaves rather than widening to int
                default:
                    BasicValue element = super.newValue(leaf);
                    return new BasicValue(Type.getType("[".repeat(type.getDimensions()) + element.getType().getDescriptor()));
            }
        }

        @Override
        protected boolean isSubTypeOf(BasicValue value, BasicValue expected) {
            return true;
        }

        @Override
        public BasicValue merge(BasicValue v, BasicValue w) {
            if (v.equals(w)) {
                return v;
            }
            if (!v.isReference() || !w.isReference()) {
                return BasicValue.UNINITIALIZED_VALUE;
            }
            Type a = v.getType(), b = w.getType();
            if (world.objects() && a.getSort() == Type.OBJECT && b.getSort() == Type.OBJECT) {
                try {
                    String common = world.trees().join(world, a.getInternalName(), b.getInternalName());
                    if (common != null) return newValue(Type.getObjectType(common));
                } catch (LiftFailure failure) { throw new WorldFailure(failure); }
            }
            return newValue(mergeTypes(a, b));
        }

        /**
         * L36: a {@code checkcast} that cannot throw leaves the operand with the type that it has (the cast keeps the object, and the
         * later instructions are lifted by the type of the operand); any other keeps ASM's rule (the cast type). Only in the world of M4.
         */
        @Override
        public BasicValue unaryOperation(AbstractInsnNode insn, BasicValue value) throws AnalyzerException {
            if (insn.getOpcode() == Opcodes.CHECKCAST && world.objects()) {
                try {
                    if (castCannotThrow(world, caller, value.getType(), ((TypeInsnNode) insn).desc)) {
                        return value;
                    }
                } catch (LiftFailure e) {
                    throw new WorldFailure(e);
                }
            }
            return super.unaryOperation(insn, value);
        }
    }

    /**
     * L36: whether {@code checkcast cast} of a value of the analysis type {@code from} cannot throw, by JVMS 6.5: {@code from} is
     * {@code null} (a null entry passes any cast), or assignable to {@code cast}. For a class type {@code c} that is: {@code cast} is
     * {@code c}, or a superclass of it, or an interface that {@code c} or one of its superclasses implements, in the class files of
     * the run (a class that the run did not read gives no answer, and the answer is no). For an array type {@code cast} is that type,
     * or {@code java/lang/Object}, {@code java/lang/Cloneable} or {@code java/io/Serializable}, or an array of references whose element
     * type is a supertype of the element type of {@code from} (an array of arrays is an array of {@code Object}). The class {@code cast}
     * (for an array, its element class) is also accessible to the class {@code caller} that holds the instruction: the JVM resolves it before it
     * compares, and throws {@code IllegalAccessError} for a class that is not public and is in another package (JVMS 5.4.3.1; a {@code null}
     * is not resolved, so it passes any cast). The verifier checks the class of a value that the analysis types with a class, and nothing of
     * one that it types with an interface (JVMS 4.10.1.2, A12: it takes the object for an {@code Object}), so when {@code from} is an interface,
     * or an array whose innermost element type is one, only a cast to {@code Object} (or, for an array, one that holds for every array of
     * references: {@code Object[]}, {@code Cloneable}, {@code Serializable}) cannot throw: not even a cast to {@code from} itself or to a
     * superinterface of it.
     */
    static boolean castCannotThrow(World world, String caller, Type from, String cast) throws LiftFailure {
        if (from == null) {
            return false;
        }
        if (from.equals(NULL_TYPE)) {
            return true;
        }
        Type target = cast.startsWith("[") ? Type.getType(cast).getElementType() : Type.getObjectType(cast);
        if (target.getSort() == Type.OBJECT && !target.getInternalName().equals(World.OBJECT) && !world.accessible(caller, target.getInternalName())) {
            return false;
        }
        if (cast.equals("java/lang/Object")) {
            return from.getSort() == Type.OBJECT || from.getSort() == Type.ARRAY;
        }
        if (from.getSort() == Type.ARRAY) {
            if (cast.equals("java/lang/Cloneable") || cast.equals("java/io/Serializable")) {
                return true;
            }
            return cast.startsWith("[") && arrayAssignable(world, from, Type.getObjectType(cast));
        }
        if (from.getSort() == Type.OBJECT && !cast.startsWith("[")) {
            return world.objectClass(from.getInternalName()) && !world.mayBeInterface(from.getInternalName())
                    && world.assignable(from.getInternalName(), cast) == World.Tri.YES;
        }
        return false;
    }

    /**
     * Whether the array type {@code from} is assignable to the array type {@code to} (JVMS 4.10.1.2): equal, or both of references
     * with an assignable element. Comparing dimension counts skips the common array prefix without building a type per dimension.
     * A cast's descriptor can reach the Utf8 length bound before the JVM checks its 255-dimension limit (L12).
     */
    private static boolean arrayAssignable(World world, Type from, Type to) throws LiftFailure {
        if (from.equals(to)) {
            return !interfaceElement(world, from); // an array of an interface can hold an array of any class (A12)
        }
        int fd = from.getDimensions();
        int td = to.getDimensions();
        if (fd < td) {
            return false; // the source leaf cannot be assigned to the target's remaining array type
        }
        Type te = to.getElementType();
        if (te.getSort() != Type.OBJECT) {
            return false;
        }
        if (fd > td) {
            // At the target leaf the source is still an array, whatever its own leaf is.
            String name = te.getInternalName();
            return name.equals("java/lang/Object") || name.equals("java/lang/Cloneable") || name.equals("java/io/Serializable");
        }
        Type fe = from.getElementType();
        if (fe.getSort() != Type.OBJECT) {
            return false;
        }
        if (te.getInternalName().equals("java/lang/Object")) {
            return true; // every reference leaf is assignable to Object, including an interface-typed value
        }
        return !world.mayBeInterface(fe.getInternalName()) && world.assignable(fe.getInternalName(), te.getInternalName()) == World.Tri.YES;
    }

    /** Whether the innermost element type of the array type {@code array} is a class that may be an interface ({@link World#mayBeInterface}). */
    private static boolean interfaceElement(World world, Type array) throws LiftFailure {
        Type element = array.getElementType();
        return element.getSort() == Type.OBJECT && world.mayBeInterface(element.getInternalName());
    }

    /**
     * L12's merge of two different reference types (JVMS 4.10.1.2, for the types the analysis tells apart): {@code null} and a
     * type give the type; two different array types whose element types are both references give an array of the merge of the
     * element types ({@code [[I} and {@code [[J} give {@code [Ljava/lang/Object;}, so that the analysis keeps an array an array,
     * which the operand checks of {@code arraylength} and {@code aaload} need); anything else different gives
     * {@code java/lang/Object}. For different arrays the common reference prefix has the smaller dimension count, less one if
     * the shallower type has a primitive leaf. The result is that many dimensions of Object, built once, with no recursion.
     */
    static Type mergeTypes(Type t, Type u) {
        if (t.equals(u)) {
            return t;
        }
        if (t.equals(NULL_TYPE)) {
            return u;
        }
        if (u.equals(NULL_TYPE)) {
            return t;
        }
        if (t.getSort() == Type.ARRAY && u.getSort() == Type.ARRAY) {
            int td = t.getDimensions();
            int ud = u.getDimensions();
            Type et = t.getElementType();
            Type eu = u.getElementType();
            int dimensions = Math.min(td, ud);
            if ((td == dimensions && et.getSort() != Type.OBJECT) || (ud == dimensions && eu.getSort() != Type.OBJECT)) {
                dimensions--;
            } else if (td == dimensions && et.equals(NULL_TYPE)) {
                return u; // preserve the null-type rule at the common prefix's leaf too
            } else if (ud == dimensions && eu.equals(NULL_TYPE)) {
                return t;
            }
            return dimensions == 0 ? OBJECT : Type.getType("[".repeat(dimensions) + OBJECT.getDescriptor());
        }
        return OBJECT;
    }

    /** {@link #analyze(String, ClassNode, MethodNode, World)} in the world of M3. */
    static Frame<BasicValue>[] analyze(String id, ClassNode cn, MethodNode mn) throws LiftFailure {
        return analyze(id, cn, mn, World.m3());
    }

    /** {@link #crossCheck(String, ClassNode, MethodNode, Frame[], World)} in the world of M3 (no class is compared, so the class is not asked). */
    static void crossCheck(String id, MethodNode mn, Frame<BasicValue>[] frames) throws LiftFailure {
        crossCheck(id, null, mn, frames, World.m3());
    }

    /** {@link #kind(BasicValue, World)} in the world of M3. */
    static Kind kind(BasicValue v) throws LiftFailure {
        return kind(v, World.m3());
    }

    /** {@link #kind(Type, World)} in the world of M3. */
    static Kind kind(Type t) throws LiftFailure {
        return kind(t, World.m3());
    }

    /** ASM wraps RuntimeExceptions too: only a chain made entirely of AnalyzerExceptions is a check. */
    static boolean decidedAnalysis(Throwable failure) {
        if (failure == null || JvmVerifier.hasVmFailure(failure)) { return false; }
        java.util.Set<Throwable> seen = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap<>());
        for (Throwable t = failure; t != null; t = t.getCause()) {
            if (!seen.add(t) || !(t instanceof AnalyzerException)) { return false; }
        }
        return failure != null;
    }

    /** The frame before each instruction of {@code mn}'s list ({@code null} for unreachable ones). Its work counts in the method's meter (J7). */
    static Frame<BasicValue>[] analyze(String id, ClassNode cn, MethodNode mn, World world) throws LiftFailure {
        Analyzer<BasicValue> analyzer = new Meter.MeteredAnalyzer<>(new Verifier(Type.getObjectType(cn.name), world), Meter.current());
        try {
            return analyzer.analyze(cn.name, mn);
        } catch (AnalyzerException | RuntimeException | AssertionError e) {
            LiftFailure limit = Meter.failure(e);
            if (limit != null) {
                throw limit; // J7: a count past its limit, wherever ASM caught it
            }
            java.util.Set<Throwable> seen = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap<>());
            for (Throwable t = e; t != null && seen.add(t); t = t.getCause()) {
                if (t instanceof WorldFailure w && (w.failure.internal() || !JvmVerifier.hasVmFailure(e))) {
                    throw w.failure;
                }
            }
            String message = "the method does not verify: " + e.getMessage();
            throw decidedAnalysis(e) ? new LiftFailure(id, message, e) : LiftFailure.internal(id, message, e);
        }
    }

    /** The kind of a value of the analysis. */
    static Kind kind(BasicValue v, World world) throws LiftFailure {
        if (v == null || v == BasicValue.UNINITIALIZED_VALUE || v.getType() == null) {
            return Kind.UNSET;
        }
        return kind(v.getType(), world);
    }

    /** The kind of a value of the type {@code t}: what the analysis holds for a parameter of that type, or for the result of a call. */
    static Kind kind(Type t, World world) throws LiftFailure {
        return switch (t.getSort()) {
            case Type.BOOLEAN, Type.BYTE, Type.CHAR, Type.SHORT, Type.INT -> Kind.INT;
            case Type.FLOAT -> Kind.FLOAT;
            case Type.LONG -> Kind.LONG;
            case Type.DOUBLE -> Kind.DOUBLE;
            case Type.ARRAY -> primitiveArray(t.getDescriptor()).map(Kind::of).orElse(Kind.OTHER);
            case Type.OBJECT -> t.equals(NULL_TYPE) ? Kind.NULL
                    : world.objectClass(t.getInternalName()) ? Kind.of(new Ir.ClassType(World.binary(t.getInternalName()))) : Kind.OTHER;
            default -> new Kind(Sort.OTHER_VALUE, null, null);
        };
    }

    /** The IR type of an array descriptor whose leaf is {@code Z}, {@code B}, {@code S}, {@code C}, {@code I} or {@code J}. */
    static Optional<Ir.ArrayType> primitiveArray(String descriptor) {
        return Ir.Type.of(descriptor).filter(t -> t instanceof Ir.ArrayType).map(t -> (Ir.ArrayType) t);
    }

    /**
     * Compares every {@link FrameNode} of {@code mn} (expanded frames, {@code ClassReader.EXPAND_FRAMES}) with the analysis' frame
     * at the same place (L12). The StackMapTable says what the compiler claims for the state at a branch target: a stack of
     * exactly these types and locals that are at least these (a {@code TOP} local claims nothing). So the stack must agree in
     * size, and each entry and each local the frame names must be one that the analysis' type is assignable to ({@link
     * #compatible}). {@code cn} is the method's class ({@code uninitializedThis}).
     */
    static void crossCheck(String id, ClassNode cn, MethodNode mn, Frame<BasicValue>[] frames, World world) throws LiftFailure {
        for (int i = 0; i < mn.instructions.size(); i++) {
            AbstractInsnNode node = mn.instructions.get(i);
            if (!(node instanceof FrameNode fn)) {
                continue;
            }
            if (fn.type != Opcodes.F_NEW) {
                throw new LiftFailure(id, "a StackMapTable frame was not expanded (type " + fn.type + "); read the class with EXPAND_FRAMES");
            }
            Frame<BasicValue> f = frames[i];
            if (f == null) {
                continue; // unreachable code: the analysis has no state there, and the StackMapTable must still have a frame
            }
            int slot = 0;
            for (Object local : fn.local == null ? List.of() : fn.local) {
                FrameType want = frameType(local, world);
                if (slot >= f.getLocals()) {
                    throw new LiftFailure(id, "the StackMapTable frame before list index " + i + " has more locals than the method's max_locals");
                }
                Kind got = kind(f.getLocal(slot), world);
                if (want.form != Form.TOP && !compatible(want, got, cn, world)) {
                    throw new LiftFailure(id, "the StackMapTable says local " + slot + " is " + want + " before list index " + i
                            + " and the analysis says " + got);
                }
                slot += want.form == Form.LONG || want.form == Form.DOUBLE ? 2 : 1;
            }
            List<Object> stack = fn.stack == null ? List.of() : fn.stack;
            if (stack.size() != f.getStackSize()) {
                throw new LiftFailure(id, "the StackMapTable says the stack holds " + stack.size() + " values before list index " + i
                        + " and the analysis says " + f.getStackSize());
            }
            for (int s = 0; s < stack.size(); s++) {
                FrameType want = frameType(stack.get(s), world);
                Kind got = kind(f.getStack(s), world);
                if (!compatible(want, got, cn, world)) {
                    throw new LiftFailure(id, "the StackMapTable says stack entry " + s + " is " + want + " before list index " + i
                            + " and the analysis says " + got);
                }
            }
        }
    }

    /** What a frame element says, as far as L12 compares it. */
    private enum Form {
        TOP,
        INT,
        FLOAT,
        LONG,
        DOUBLE,
        /** The tag {@code null}. */
        NULL,
        /** A primitive array: {@link FrameType#array}. */
        ARRAY,
        /** {@code Object}, {@code Cloneable} or {@code Serializable}: the three classes that every array is assignable to. */
        ANY_ARRAY_SUPERTYPE,
        /** An array of {@code Object}, {@code Cloneable} or {@code Serializable} of {@link FrameType#dimensions} dimensions. */
        ARRAY_OF_ANY_ARRAY_SUPERTYPE,
        /** Any other reference: a class, an array of classes, {@code uninitializedThis}, an uninitialized object. */
        OTHER,
        /** The world of M4: a class named {@link FrameType#className} (not {@code Object}, {@code Cloneable} or {@code Serializable}). */
        CLASS,
        /** The world of M4: the object that the {@code new} of the class {@link FrameType#className} made, not yet initialized (L31). */
        UNINIT_NEW,
        /** The world of M4: {@code uninitializedThis}, the receiver of a constructor before the constructor of its superclass or its own has run (L30). */
        UNINIT_THIS,
        UNKNOWN
    }

    private record FrameType(Form form, Ir.ArrayType array, int dimensions, String className) {
        static FrameType of(Form form) {
            return new FrameType(form, null, 0, null);
        }

        @Override
        public String toString() {
            return switch (form) {
                case ARRAY -> array.descriptor();
                case ARRAY_OF_ANY_ARRAY_SUPERTYPE -> "an array of " + dimensions + " dimensions of Object, Cloneable or Serializable";
                case ANY_ARRAY_SUPERTYPE -> "Object, Cloneable or Serializable";
                case CLASS -> className;
                case UNINIT_NEW -> "uninitialized(" + className + ")";
                default -> form.name().toLowerCase(java.util.Locale.ROOT);
            };
        }
    }

    /** The meaning of an element of a frame: {@link Opcodes#TOP} and the other tags, or the internal name of a class, or a label. */
    private static FrameType frameType(Object element, World world) {
        if (element instanceof Integer tag) {
            return FrameType.of(switch (tag) {
                case 0 -> Form.TOP; // Opcodes.TOP
                case 1 -> Form.INT; // Opcodes.INTEGER
                case 2 -> Form.FLOAT; // Opcodes.FLOAT
                case 3 -> Form.DOUBLE; // Opcodes.DOUBLE
                case 4 -> Form.LONG; // Opcodes.LONG
                case 5 -> Form.NULL; // Opcodes.NULL
                case 6 -> world.objects() ? Form.UNINIT_THIS : Form.OTHER; // Opcodes.UNINITIALIZED_THIS
                default -> Form.UNKNOWN;
            });
        }
        if (element instanceof String s) {
            if (s.startsWith("[")) {
                Optional<Ir.ArrayType> primitive = primitiveArray(s);
                if (primitive.isPresent()) {
                    return new FrameType(Form.ARRAY, primitive.get(), 0, null);
                }
                int dims = 0;
                while (dims < s.length() && s.charAt(dims) == '[') {
                    dims++;
                }
                String leaf = s.substring(dims);
                if (leaf.equals("Ljava/lang/Object;") || leaf.equals("Ljava/lang/Cloneable;") || leaf.equals("Ljava/io/Serializable;")) {
                    return new FrameType(Form.ARRAY_OF_ANY_ARRAY_SUPERTYPE, null, dims, null);
                }
                return FrameType.of(Form.OTHER);
            }
            if (s.equals("java/lang/Object") || s.equals("java/lang/Cloneable") || s.equals("java/io/Serializable")) {
                return FrameType.of(Form.ANY_ARRAY_SUPERTYPE);
            }
            return world.objects() ? new FrameType(Form.CLASS, null, 0, s) : FrameType.of(Form.OTHER);
        }
        if (element instanceof LabelNode label) {
            return world.objects() ? uninitialized(label) : FrameType.of(Form.OTHER); // an uninitialized object
        }
        return FrameType.of(Form.UNKNOWN);
    }

    /** {@code uninitialized(o)}: the class of the {@code new} that the label stands before (L12 at M4). */
    private static FrameType uninitialized(LabelNode label) {
        for (AbstractInsnNode n = label; n != null; n = n.getNext()) {
            if (n.getOpcode() >= 0) {
                return n.getOpcode() == Opcodes.NEW ? new FrameType(Form.UNINIT_NEW, null, 0, ((TypeInsnNode) n).desc) : FrameType.of(Form.UNKNOWN);
            }
        }
        return FrameType.of(Form.UNKNOWN);
    }

    /**
     * Frame type {@code want}, analysis kind {@code got}: is the frame's type one that the analysis' is assignable to (L12)? A frame may
     * say {@code [I} where the analysis knows {@code null} (javac writes the declared type of a variable in a frame, and the analysis
     * knows that only {@code null} was stored); it may say {@code Object}, {@code Cloneable} or {@code Serializable} for a reference
     * that is an array or a class, and an array of one of them for an array of arrays of more dimensions or for another reference
     * (JVMS 4.10.1.2: an array of arrays is assignable to an array of {@code Object}); against another reference it may say any reference
     * that is neither {@code null} nor a primitive array, whatever its name and its dimensions (an array of a class is compared as a
     * class is). In the world of M3 two classes are not compared: equal names are the same class and any two are "a class".
     *
     * <p>L12 at M4: a frame's {@code uninitialized(o)} is the class type of the {@code new} at {@code o}, its {@code uninitializedThis} the
     * class type of the method's own class; and a frame class {@code c'} against the analysis' class type {@code c} of an object class is
     * {@code c} itself, or a superclass of it, or an interface (the verifier takes an interface like {@code Object}, JVMS 4.10.1.2), or an
     * interface that {@code c} or one of its superclasses implements; a class that a class file of the run cannot answer for gives no answer, and
     * the check then says nothing (as in M3, it compares by name only).
     */
    private static boolean compatible(FrameType want, Kind got, ClassNode cn, World world) throws LiftFailure {
        switch (want.form) {
            case INT -> {
                return got.sort() == Sort.INT;
            }
            case FLOAT -> {
                return got.sort() == Sort.FLOAT;
            }
            case LONG -> {
                return got.sort() == Sort.LONG;
            }
            case DOUBLE -> {
                return got.sort() == Sort.DOUBLE;
            }
            case TOP, UNKNOWN -> {
                return false; // a local that the frame leaves TOP is not asked (crossCheck), and no stack entry is
            }
            case UNINIT_THIS -> {
                return world.objectClass(cn.name) ? got.isClass() && got.clazz().equals(new Ir.ClassType(World.binary(cn.name))) : got.sort() == Sort.OTHER;
            }
            case UNINIT_NEW -> {
                return world.objectClass(want.className)
                        ? got.isClass() && got.clazz().equals(new Ir.ClassType(World.binary(want.className))) : got.sort() == Sort.OTHER;
            }
            default -> { }
        }
        if (!got.isReference()) {
            return false;
        }
        return switch (want.form) {
            case ANY_ARRAY_SUPERTYPE -> true;
            case ARRAY_OF_ANY_ARRAY_SUPERTYPE -> got.sort() == Sort.NULL || got.sort() == Sort.OTHER
                    || (got.isArray() && got.array().dimensions() > want.dimensions);
            case NULL -> got.sort() == Sort.NULL;
            case ARRAY -> got.sort() == Sort.NULL || want.array.equals(got.array());
            case OTHER -> got.sort() == Sort.NULL || got.sort() == Sort.OTHER;
            case CLASS -> got.sort() == Sort.NULL || got.sort() == Sort.OTHER || (got.isClass() && classCompatible(want.className, got.clazz(), world));
            default -> false;
        };
    }

    /** A frame class {@code frame} against the object class {@code got}: the class itself, a superclass, an interface (any), or unanswerable. */
    private static boolean classCompatible(String frame, Ir.ClassType got, World world) throws LiftFailure {
        String own = World.internal(got.name());
        if (frame.equals(own)) {
            return true;
        }
        World.Known k = world.known(frame);
        if (k != null && (k.node().access & Opcodes.ACC_INTERFACE) != 0) {
            return true; // the verifier takes an interface type like Object (JVMS 4.10.1.2)
        }
        return world.assignable(own, frame) != World.Tri.NO;
    }
}
