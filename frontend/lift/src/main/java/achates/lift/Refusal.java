package achates.lift;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.TreeSet;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.util.Printer;

/**
 * Why a method is not lifted: the reasons of {@code docs/ir-spec.md} section 7, every one the lifter finds, in the
 * order of V-RSN-2. No reasons means the method is in the subset and {@link Translator} lifts it. This class and the
 * translator agree on the subset through {@link #translatable}: an instruction is refused exactly when the translator has
 * no rule for it.
 *
 * <p>There are two subsets. {@link Subset#M1} is the straight-line one of {@code Lifter.lift}, which keeps its reasons (and so
 * its bytes) until M2-T2c rewires the command line: a branch, a switch and {@code lcmp} are {@code UNSUPPORTED_INSN} there.
 * {@link Subset#BLOCKS} is the subset of {@code Lifter.liftBlocks} (section 6, L14 to L29): it adds them and the static call of
 * L19 (M2-T1e; the reasons of step 4 are {@link Closure}'s) and {@code nop} (L21, M2-T2b: no statement), and, since M3-T1c, the
 * arrays, the narrow types, the null tests and {@code void} (L22 to L29, section 7's rows for them), and its step 2 is a
 * reachability search over the control flow and not the instruction after the first return. {@code nop} is refused in
 * {@link Subset#M1} as a branch is: that subset is frozen with its bytes until M2-T2c, and an array, a narrow type or {@code void}
 * is refused in it as it always was.
 *
 * <p>The type rows of step 3 read the analysis and so are not here: {@link TypeRows}.
 *
 * <p>With a {@link World} of M4 ({@link World#objects()}), {@link Subset#BLOCKS} also has the rows of objects (section 7, L30 to L38): a
 * class type of an object class is a type, {@code this} is a receiver when the class is one, and {@code new}, {@code getfield},
 * {@code putfield}, {@code putstatic}, the constructors, {@code athrow}, {@code checkcast} and the identity comparisons are translated or carry
 * their rows. The calls of instance methods other than constructors are M4-T2a's and stay {@code UNSUPPORTED_INSN}.
 */
final class Refusal {
    private Refusal() {}

    /** The instructions a lifter translates: M1's straight line, or the block form's, which adds control flow (L14 to L18). */
    enum Subset {
        M1,
        BLOCKS
    }

    /** Every reason to refuse {@code mn} in the subset of M1; empty when the method is in it. */
    static List<Ir.Reason> reasons(ClassNode cn, MethodNode mn, Code code) {
        try {
            return reasons(cn, mn, code, Subset.M1);
        } catch (LiftFailure e) {
            throw new IllegalStateException(e); // the subset of M1 reads no jump target
        }
    }

    /** {@link #reasons(ClassNode, MethodNode, Code, Subset, World)} in the world of M3. */
    static List<Ir.Reason> reasons(ClassNode cn, MethodNode mn, Code code, Subset subset) throws LiftFailure {
        return reasons(cn, mn, code, subset, World.m3());
    }

    /**
     * Every reason to refuse {@code mn} in {@code subset}; empty when the method is in it.
     *
     * @throws LiftFailure a jump of a method in the subset that goes where no instruction starts (the class does not verify:
     *     step 2 follows the jumps), or a class file that a row needs and cannot read
     */
    static List<Ir.Reason> reasons(ClassNode cn, MethodNode mn, Code code, Subset subset, World world) throws LiftFailure {
        return unreachable(cn, mn, code, subset, scan(cn, mn, code, subset, world));
    }

    /** Step 1 only; L38's static-write flow is a row of step 3 (J6). */
    static List<Ir.Reason> scan(ClassNode cn, MethodNode mn, Code code, Subset subset, World world) throws LiftFailure {
        TreeSet<Ir.Reason> reasons = new TreeSet<>(Refusal::compare); // a set: one reason per (code, detail, at)

        Type[] parameters = Type.getArgumentTypes(mn.desc);
        boolean marker = world.objects() && Markers.method(mn);
        for (int i = 0; i < parameters.length - (marker ? 1 : 0); i++) {
            typeReason(reasons, parameters[i], subset, false, world);
        }
        typeReason(reasons, Type.getReturnType(mn.desc), subset, true, world);
        if ((mn.access & Opcodes.ACC_STATIC) == 0 && !(subset == Subset.BLOCKS && world.objectClass(cn.name))) {
            reasons.add(reason("UNSUPPORTED_TYPE", "L" + cn.name + ";", -1, 0));
        }
        if ((mn.access & Opcodes.ACC_SYNCHRONIZED) != 0) {
            reasons.add(reason("MONITOR", null, -1, 0));
        }
        if (code.handlerPc >= 0) {
            int at = code.indexAtOffset(code.handlerPc);
            reasons.add(reason("EXCEPTION_HANDLER", null, code.handlerPc, code.line[at]));
        }
        Leaders leaders = new Leaders(id(cn, mn), code); // computed when an ldc of a String or a constructor call is met (L29, L33)
        for (int i = 0; i < code.size(); i++) {
            AbstractInsnNode insn = code.insns[i];
            int op = insn.getOpcode();
            int at = code.offset[i];
            int line = code.line[i];
            if (op == Opcodes.MONITORENTER || op == Opcodes.MONITOREXIT) {
                reasons.add(reason("MONITOR", null, at, line));
            } else if (op == Opcodes.INVOKEDYNAMIC) {
                reasons.add(reason("INVOKEDYNAMIC", null, at, line));
            } else if (floatKind(insn)) {
                reasons.add(reason("FLOAT", mnemonic(op), at, line));
            } else if (subset == Subset.BLOCKS && arrayCreation(reasons, insn, at, line)) {
                continue; // the rows of the array allocations are written, or the instruction is translated
            } else if (subset == Subset.BLOCKS && insn instanceof LdcInsnNode ldc && ldc.cst instanceof String) {
                boolean[] leader = leaders.get();
                if (leader == null || !textEntry(code, leader, i, world)) {
                    reasons.add(reason("UNSUPPORTED_INSN", mnemonic(op), at, line));
                }
            } else if (subset == Subset.BLOCKS && world.objects() && objectInstruction(reasons, cn, mn, code, i, world, leaders)) {
                continue; // the rows of the instruction of objects are written, or it is translated
            } else if (!translatable(insn, subset)) {
                reasons.add(reason("UNSUPPORTED_INSN", mnemonic(op), at, line));
            }
        }
        return new ArrayList<>(reasons);
    }

    /** Step 2, after all of step 1, including the class and instruction links supplied by the lifter. */
    static List<Ir.Reason> unreachable(ClassNode cn, MethodNode mn, Code code, Subset subset, List<Ir.Reason> initial) throws LiftFailure {
        List<Ir.Reason> reasons = new ArrayList<>(initial);
        if (initial.isEmpty()) {
            // Only then (step 2): code that no path reaches. In M1, which has no jump, that is the instruction after the first
            // return (dead code, which only an assembler writes); with jumps it is the lowest-offset instruction that no path
            // from the first instruction reaches (L14), which can be one that the subset translates.
            if (subset == Subset.M1) {
                for (int i = 0; i + 1 < code.size(); i++) {
                    int op = code.insns[i].getOpcode();
                    if (op == Opcodes.IRETURN || op == Opcodes.LRETURN) {
                        reasons.add(reason("UNSUPPORTED_INSN", mnemonic(code.insns[i + 1].getOpcode()), code.offset[i + 1], code.line[i + 1]));
                        break;
                    }
                }
            } else {
                boolean[] seen = Flow.reachable(id(cn, mn), code);
                for (int i = 0; i < code.size(); i++) {
                    if (!seen[i]) {
                        reasons.add(reason("UNSUPPORTED_INSN", mnemonic(code.insns[i].getOpcode()), code.offset[i], code.line[i]));
                        break;
                    }
                }
            }
        }
        return List.copyOf(reasons);
    }

    private static String id(ClassNode cn, MethodNode mn) {
        return cn.name.replace('/', '.') + "#" + mn.name + mn.desc;
    }

    /**
     * The row for the type of a parameter or of the return (section 7). In {@link Subset#BLOCKS} {@code B}, {@code S} and {@code C}
     * are boundary types, an array of a primitive type is a type, and {@code V} is the return of a method that returns nothing; an
     * array whose leaf is {@code float} or {@code double} is {@code FLOAT:<descriptor>}, and a class or an array of classes is
     * {@code UNSUPPORTED_TYPE}. In {@link Subset#M1} none of them is: it keeps the reasons that it always gave.
     */
    private static void typeReason(TreeSet<Ir.Reason> reasons, Type t, Subset subset, boolean isReturn, World world) throws LiftFailure {
        switch (t.getSort()) {
            case Type.BOOLEAN, Type.INT, Type.LONG -> { }
            case Type.BYTE, Type.SHORT, Type.CHAR -> {
                if (subset == Subset.M1) {
                    reasons.add(reason("UNSUPPORTED_TYPE", t.getDescriptor(), -1, 0));
                }
            }
            case Type.VOID -> {
                if (subset == Subset.M1 || !isReturn) {
                    reasons.add(reason("UNSUPPORTED_TYPE", t.getDescriptor(), -1, 0));
                }
            }
            case Type.FLOAT -> reasons.add(reason("FLOAT", "F", -1, 0));
            case Type.DOUBLE -> reasons.add(reason("FLOAT", "D", -1, 0));
            case Type.ARRAY -> {
                int leaf = t.getElementType().getSort();
                if (subset == Subset.M1) {
                    reasons.add(reason("UNSUPPORTED_TYPE", t.getDescriptor(), -1, 0));
                } else if (leaf == Type.FLOAT || leaf == Type.DOUBLE) {
                    reasons.add(reason("FLOAT", t.getDescriptor(), -1, 0));
                } else if (leaf == Type.OBJECT) {
                    reasons.add(reason("UNSUPPORTED_TYPE", t.getDescriptor(), -1, 0));
                }
            }
            case Type.OBJECT -> {
                if (!(subset == Subset.BLOCKS && world.objectClass(t.getInternalName()))) {
                    reasons.add(reason("UNSUPPORTED_TYPE", t.getDescriptor(), -1, 0)); // a class that is no object class
                }
            }
            default -> reasons.add(reason("UNSUPPORTED_TYPE", t.getDescriptor(), -1, 0));
        }
    }

    /**
     * The rows of the array allocations (section 7; L26), for {@link Subset#BLOCKS}. Each fires on its own: {@code newarray} of
     * {@code float} or {@code double} is {@code FLOAT:newarray}; {@code anewarray} is {@code NULL_ELEMENTS}; a
     * {@code multianewarray} that gives fewer counts than its array type has dimensions is {@code NULL_ELEMENTS}, one whose leaf is
     * {@code float} or {@code double} is {@code FLOAT:multianewarray}, and one whose leaf is a class is {@code UNSUPPORTED_TYPE} with
     * the descriptor of its array type (so {@code multianewarray [[F 1} has two reasons).
     *
     * @return true when {@code insn} is one of the three allocations (its rows are written, and it is translated when none fired)
     */
    private static boolean arrayCreation(TreeSet<Ir.Reason> reasons, AbstractInsnNode insn, int at, int line) {
        switch (insn.getOpcode()) {
            case Opcodes.NEWARRAY -> {
                int atype = ((IntInsnNode) insn).operand;
                if (atype == Opcodes.T_FLOAT || atype == Opcodes.T_DOUBLE) {
                    reasons.add(reason("FLOAT", "newarray", at, line));
                }
                return true;
            }
            case Opcodes.ANEWARRAY -> {
                reasons.add(reason("NULL_ELEMENTS", null, at, line));
                return true;
            }
            case Opcodes.MULTIANEWARRAY -> {
                MultiANewArrayInsnNode multi = (MultiANewArrayInsnNode) insn;
                Type array = Type.getType(multi.desc);
                if (multi.dims < array.getDimensions()) {
                    reasons.add(reason("NULL_ELEMENTS", null, at, line));
                }
                int leaf = array.getElementType().getSort();
                if (leaf == Type.FLOAT || leaf == Type.DOUBLE) {
                    reasons.add(reason("FLOAT", "multianewarray", at, line));
                } else if (leaf == Type.OBJECT) {
                    reasons.add(reason("UNSUPPORTED_TYPE", multi.desc, at, line));
                }
                return true;
            }
            default -> {
                return false;
            }
        }
    }

    /** The leaders of the method, or null when a jump goes where no instruction starts (the class is malformed: step 2 and the analysis say so). */
    private static boolean[] textBlocks(String id, Code code) throws LiftFailure {
        try {
            return Flow.leaders(id, code);
        } catch (LiftFailure e) {
            if (e.internal()) { throw e; }
            return null;
        }
    }

    /**
     * L29: an {@code ldc} of a {@code String} is a text entry when the next instruction, in the same block (it is not the target of a
     * jump), is an {@code invokestatic} of {@code checkNotNullParameter}, {@code checkNotNullExpressionValue}, or the two-argument
     * {@code checkNotNull}. An {@code ldc} of
     * a {@code String} anywhere else is {@code UNSUPPORTED_INSN:ldc}.
     */
    static boolean textEntry(Code code, boolean[] leader, int i, World world) throws LiftFailure {
        if (i + 1 >= code.size() || leader[i + 1]) {
            return false;
        }
        AbstractInsnNode next = code.insns[i + 1];
        if (Calls.isIntrinsic(next, world) && Calls.takesText((MethodInsnNode) next)) {
            return true;
        }
        // M4 (L29, L35): the message of an exception, the argument of the constructor of an exception class that takes a String
        return world.objects() && Constructors.isConstructorCall(next) && ((MethodInsnNode) next).desc.equals("(Ljava/lang/String;)V")
                && world.throwable(((MethodInsnNode) next).owner) == World.Tri.YES;
    }

    /** The leaders of a method (L14), computed when a row first needs them: null when a jump goes where no instruction starts. */
    static final class Leaders {
        private final String id;
        private final Code code;
        private boolean[] value;
        private boolean known;

        Leaders(String id, Code code) {
            this.id = id;
            this.code = code;
        }

        boolean[] get() throws LiftFailure {
            if (!known) {
                known = true;
                value = textBlocks(id, code);
            }
            return value;
        }
    }

    /**
     * {@code UNSUPPORTED_INSN:<mnemonic>} at instruction {@code i}: the reason of a type row (section 7, step 3, {@link TypeRows}) and of
     * an instruction that the table of section 6 does not translate.
     */
    static Ir.Reason unsupported(Code code, int i) {
        return reason("UNSUPPORTED_INSN", mnemonic(code.insns[i].getOpcode()), code.offset[i], code.line[i]);
    }

    /** L37: {@code IDENTITY} at instruction {@code i}, an {@code if_acmpeq} or {@code if_acmpne} that compares the identity of two references. */
    static Ir.Reason identity(Code code, int i) {
        return reason("IDENTITY", null, code.offset[i], code.line[i]);
    }

    /** Step 4 (7.1): the callee of the call at {@code at} has no model. */
    static Ir.Reason unknownExternal(String callee, int at, int line) {
        return reason("UNKNOWN_EXTERNAL", callee, at, line);
    }

    /** The reasons as a set in the order of V-RSN-2: one for each (code, detail, offset). */
    static List<Ir.Reason> ordered(java.util.Collection<Ir.Reason> reasons) {
        TreeSet<Ir.Reason> set = new TreeSet<>(Refusal::compare);
        set.addAll(reasons);
        return new ArrayList<>(set);
    }


    /**
     * A string that the lifter copies from a class file into a {@code detail} (section 7): a descriptor, a class name, a callee's id. A
     * class file can write what a document cannot (an unpaired surrogate in its modified UTF-8, or a control character in a name that 2.2
     * allows), so each unpaired UTF-16 code unit and each ISO control character is replaced by U+FFFD: the method is refused with the same code,
     * and the document can be written (decision "M3-S2", item 10; the replacement of a control character extends that rule the same way, which
     * only changes how a reason is spelled).
     */
    static String detail(String copied) {
        StringBuilder out = null;
        for (int i = 0; i < copied.length(); ) {
            int cp = copied.codePointAt(i);
            int n = Character.charCount(cp);
            boolean bad = (cp >= 0xD800 && cp <= 0xDFFF) || Character.isISOControl(cp);
            if (bad && out == null) {
                out = new StringBuilder(copied.length()).append(copied, 0, i);
            }
            if (out != null) {
                if (bad) {
                    out.append('\uFFFD');
                } else {
                    out.appendCodePoint(cp);
                }
            }
            i += n;
        }
        return out == null ? copied : out.toString();
    }

    /**
     * The rows of the instructions of objects in the world of M4 (section 7; L31 to L38) that step 1 asks, for instruction {@code i}:
     * <ul>
     *   <li>{@code new}: a modeled exception class that is not abstract, or an object class of kind {@code final} or {@code class}, that the
     *       caller can access (public, or in its package), is translated (L31, L35); an analysed throwable class that is not modeled is
     *       {@code UNSUPPORTED_TYPE:L<class>;}; any other class (abstract, an interface, not accessible to the caller, a platform class that
     *       is not predefined, a class that was not read) is {@code UNSUPPORTED_INSN:new};
     *   <li>{@code getfield}, {@code putfield}: {@link #fieldRows};
     *   <li>{@code putstatic}: {@code UNSUPPORTED_INSN:putstatic} in {@code <clinit>}, else {@code MUTABLE_STATIC};
     *   <li>{@code getstatic}: L38's ordered constant stages, via {@link ExtractedConstants};
     *   <li>{@code invokespecial} of an {@code <init>}: translated unless the id of the callee does not fit 2.2 ({@code UNSUPPORTED_INSN:invokespecial});
     *       any other {@code invokespecial} is M4-T2a's and stays the generic row;
     *   <li>{@code athrow}, {@code checkcast}, {@code if_acmpeq}, {@code if_acmpne}: translated; the type rows of step 3 refuse the ones that
     *       the analysis does not show to be right ({@link TypeRows}).
     * </ul>
     *
     * @return true when the instruction is one of these (its rows are written, or it is translated); false for any other
     */
    private static boolean objectInstruction(TreeSet<Ir.Reason> reasons, ClassNode cn, MethodNode mn, Code code, int i, World world, Leaders leaders)
            throws LiftFailure {
        AbstractInsnNode insn = code.insns[i];
        int at = code.offset[i];
        int line = code.line[i];
        switch (insn.getOpcode()) {
            case Opcodes.GETSTATIC -> {
                for (ExtractedConstants.Refusal r : world.constants.reasons(cn, mn, (FieldInsnNode) insn)) {
                    reasons.add(reason(r.code(), r.detail(), at, line));
                }
                return true;
            }
            case Opcodes.NEW -> {
                String c = ((TypeInsnNode) insn).desc;
                if (world.newException(cn.name, c) || (world.instantiable(c) && world.accessible(cn.name, c))) {
                    return true; // L31, L35
                }
                if (world.analysedThrowable(c) && !world.modeledException(c)) {
                    reasons.add(reason("UNSUPPORTED_TYPE", "L" + c + ";", at, line));
                } else {
                    reasons.add(reason("UNSUPPORTED_INSN", "new", at, line)); // abstract, an interface, not accessible, a platform class, an array class
                }
                return true;
            }
            case Opcodes.GETFIELD, Opcodes.PUTFIELD -> {
                fieldRows(reasons, cn, mn, (FieldInsnNode) insn, insn.getOpcode() == Opcodes.PUTFIELD, at, line, world);
                return true;
            }
            case Opcodes.PUTSTATIC -> {
                reasons.add(mn.name.equals("<clinit>") ? reason("UNSUPPORTED_INSN", "putstatic", at, line) : reason("MUTABLE_STATIC", null, at, line));
                return true;
            }
            case Opcodes.INVOKESPECIAL -> {
                if (!Constructors.isConstructorCall(insn)) {
                    return callRows(reasons, cn, (MethodInsnNode) insn, at, line, world);
                }
                boolean[] leader = leaders.get();
                if (leader == null || Constructors.classify(world, cn, mn, code, leader, i) == Constructors.Kind.REFUSED) {
                    reasons.add(reason("UNSUPPORTED_INSN", "invokespecial", at, line));
                }
                return true;
            }
            case Opcodes.INVOKEVIRTUAL, Opcodes.INVOKEINTERFACE, Opcodes.INVOKESTATIC -> {
                if (Calls.isIntrinsic(insn, world)) {
                    return true;
                }
                return callRows(reasons, cn, (MethodInsnNode) insn, at, line, world);
            }
            case Opcodes.INSTANCEOF -> {
                String target = ((TypeInsnNode) insn).desc;
                if (!world.trees().sameTree(target, target) || !world.accessible(cn.name, target)) {
                    reasons.add(reason("UNSUPPORTED_INSN", "instanceof", at, line));
                }
                return true;
            }
            case Opcodes.ATHROW, Opcodes.CHECKCAST, Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE -> {
                return true;
            }
            default -> {
                return false;
            }
        }
    }

    private static boolean callRows(TreeSet<Ir.Reason> reasons, ClassNode caller, MethodInsnNode call, int at, int line, World world)
            throws LiftFailure {
        if (!Calls.translatable(call, world)) {
            reasons.add(reason("UNSUPPORTED_INSN", mnemonic(call.getOpcode()), at, line));
        } else if (Calls.identityHash(call)) {
            reasons.add(reason("IDENTITY", null, at, line));
        } else if (call.getOpcode() != Opcodes.INVOKESTATIC) {
            Dispatch.Result result = Dispatch.resolve(world, caller, call);
            if (result.identity()) {
                reasons.add(reason("IDENTITY", null, at, line));
            } else if (result.dynamicRecord()) {
                reasons.add(reason("INVOKEDYNAMIC", null, at, line));
            }
        }
        return true;
    }

    /**
     * L32: the rows of a {@code getfield} or {@code putfield}. A descriptor of {@code float} or {@code double}, or an array of them, is
     * {@code FLOAT:<descriptor>}; another type that the IR does not have (a class that is not an object class, an array of classes) is
     * {@code UNSUPPORTED_TYPE:<descriptor>}; and an instruction with an IR type that is not linked ({@link Linking#fieldLinked}) is
     * {@code UNSUPPORTED_INSN:getfield} or {@code :putfield}.
     */
    private static void fieldRows(TreeSet<Ir.Reason> reasons, ClassNode cn, MethodNode mn, FieldInsnNode f, boolean put, int at, int line, World world)
            throws LiftFailure {
        Type t = Type.getType(f.desc);
        int leaf = t.getSort() == Type.ARRAY ? t.getElementType().getSort() : t.getSort();
        if (leaf == Type.FLOAT || leaf == Type.DOUBLE) {
            reasons.add(reason("FLOAT", f.desc, at, line));
        } else if ((t.getSort() == Type.OBJECT && !world.objectClass(t.getInternalName())) || (t.getSort() == Type.ARRAY && leaf == Type.OBJECT)) {
            reasons.add(reason("UNSUPPORTED_TYPE", f.desc, at, line));
        } else if (!Linking.fieldLinked(world, cn, mn, f, put)) {
            reasons.add(reason("UNSUPPORTED_INSN", put ? "putfield" : "getfield", at, line));
        }
    }

    /**
     * L38's row, asked at step 3 beside the type rows (J6 of M5-T2-f1): {@code STATIC_ARRAY_WRITE} at each array store and
     * {@code putfield} whose array or object derives from a static ({@link Statics}), for a method that steps 1 and 2 let through and
     * whose analysis and its check have completed. A failure of the flow is then a disagreement of two readings of the same bytes:
     * the tool's, where it is caught (L12, J4).
     */
    static List<Ir.Reason> staticArrayWrites(ClassNode cn, MethodNode mn, Code code,
            java.util.function.BiFunction<String, MethodNode, Statics.Writes> staticFlow) throws LiftFailure {
        boolean any = false;
        for (AbstractInsnNode insn : code.insns) {
            any |= insn.getOpcode() == Opcodes.GETSTATIC;
        }
        if (!any) {
            return List.of(); // nothing derives from a static
        }
        Statics.Writes writes = staticFlow.apply(cn.name, mn);
        if (writes.failure() != null) {
            LiftFailure limit = Meter.failure(writes.failure());
            if (limit != null) {
                throw limit; // J7: the flow's count past its limit
            }
            throw LiftFailure.internal(id(cn, mn), "internal error: " + writes.failure(), writes.failure());
        }
        List<Ir.Reason> rows = new ArrayList<>();
        for (AbstractInsnNode write : writes.instructions()) {
            int i = code.position(write);
            if (i >= 0) {
                rows.add(reason("STATIC_ARRAY_WRITE", null, code.offset[i], code.line[i]));
            }
        }
        return rows;
    }

    /** {@code at < 0} for a reason without an offset, {@code line == 0} for one without a line. */
    private static Ir.Reason reason(String code, String detail, int at, int line) {
        return new Ir.Reason(
                code,
                Optional.ofNullable(detail).map(Refusal::detail),
                at < 0 ? Optional.empty() : Optional.of(at),
                at < 0 || line == 0 ? Optional.empty() : Optional.of(line));
    }

    /** Step 1's class row, including methods already refused by another row. */
    static List<Ir.Reason> classReason(ClassNode cn, MethodNode mn, List<Ir.Reason> initial, JvmVerifier verifier) throws LiftFailure {
        try {
            if (!verifier.verifierChoice(World.binary(cn.name))) { return initial; }
        } catch (VirtualMachineError failure) {
            throw LiftFailure.internal(id(cn, mn), "VM failure reading the verification closure: " + failure, failure);
        }
        List<Ir.Reason> reasons = new ArrayList<>(initial);
        reasons.add(new Ir.Reason("VERIFIER_CHOICE", Optional.empty(), Optional.empty(), Optional.empty()));
        return ordered(reasons);
    }

    private static void linkReason(TreeSet<Ir.Reason> reasons, String id, String owner, String op,
            int at, int line, JvmVerifier verifier) throws LiftFailure {
        if (verifier.link(World.binary(owner)).outcome() == JvmVerifier.Outcome.CHOICE) {
            reasons.add(reason("VERIFIER_CHOICE", null, at, line));
        } else if (!verifier.loadable(id, World.binary(owner))) {
            reasons.add(reason("UNSUPPORTED_INSN", op, at, line));
        }
    }

    /** L31/L35 allocation classes and L32 field owners, before analysis; each target has its own link. */
    static List<Ir.Reason> instructionClasses(ClassNode cn, MethodNode mn, Code code, List<Ir.Reason> initial, World world, JvmVerifier verifier)
            throws LiftFailure {
        TreeSet<Ir.Reason> reasons = new TreeSet<>(Refusal::compare);
        reasons.addAll(initial);
        for (int i = 0; i < code.size(); i++) {
            AbstractInsnNode insn = code.insns[i];
            if (insn.getOpcode() == Opcodes.NEW) {
                // An allocation already refused by step 1 keeps its reasons. Check both accepted forms, including an exception dropped by pop.
                String c = ((TypeInsnNode) insn).desc;
                if (world.newException(cn.name, c) || (world.instantiable(c) && world.accessible(cn.name, c))) {
                    linkReason(reasons, id(cn, mn), c, "new", code.offset[i], code.line[i], verifier);
                }
            } else if (insn.getOpcode() == Opcodes.GETFIELD || insn.getOpcode() == Opcodes.PUTFIELD) {
                FieldInsnNode f = (FieldInsnNode) insn;
                boolean put = insn.getOpcode() == Opcodes.PUTFIELD;
                TreeSet<Ir.Reason> fieldReasons = new TreeSet<>(Refusal::compare);
                fieldRows(fieldReasons, cn, mn, f, put, code.offset[i], code.line[i], world);
                // Keep the descriptor/access rows. Resolution loads the owner even for a null receiver, before the JVM's null check.
                if (fieldReasons.isEmpty()) {
                    linkReason(reasons, id(cn, mn), f.owner, put ? "putfield" : "getfield", code.offset[i], code.line[i], verifier);
                }
            }
        }
        return List.copyOf(reasons);
    }

    /** ASM's name for the (normalized) opcode, in lower case: {@code iload}, {@code ldc}, {@code iinc}. */
    static String mnemonic(int opcode) {
        return Printer.OPCODES[opcode].toLowerCase(Locale.ROOT);
    }

    /** The order of V-RSN-2: no offset first, then by offset, ties by code and then by detail (UTF-8 bytes, absent first). */
    private static int compare(Ir.Reason a, Ir.Reason b) {
        if (a.at().isPresent() != b.at().isPresent()) {
            return a.at().isPresent() ? 1 : -1;
        }
        if (a.at().isPresent() && !a.at().get().equals(b.at().get())) {
            return Integer.compare(a.at().get(), b.at().get());
        }
        int c = MethodIds.compareUtf8(a.code(), b.code());
        if (c != 0) {
            return c;
        }
        if (a.detail().isPresent() != b.detail().isPresent()) {
            return a.detail().isPresent() ? 1 : -1;
        }
        return a.detail().isPresent() ? MethodIds.compareUtf8(a.detail().get(), b.detail().get()) : 0;
    }

    /** The instructions of a float or double kind (section 7), which are reported as {@code FLOAT}. */
    private static boolean floatKind(AbstractInsnNode insn) {
        return switch (insn.getOpcode()) {
            case Opcodes.FCONST_0, Opcodes.FCONST_1, Opcodes.FCONST_2, Opcodes.DCONST_0, Opcodes.DCONST_1,
                    Opcodes.FLOAD, Opcodes.DLOAD, Opcodes.FSTORE, Opcodes.DSTORE,
                    Opcodes.FALOAD, Opcodes.DALOAD, Opcodes.FASTORE, Opcodes.DASTORE,
                    Opcodes.FADD, Opcodes.DADD, Opcodes.FSUB, Opcodes.DSUB, Opcodes.FMUL, Opcodes.DMUL,
                    Opcodes.FDIV, Opcodes.DDIV, Opcodes.FREM, Opcodes.DREM, Opcodes.FNEG, Opcodes.DNEG,
                    Opcodes.I2F, Opcodes.I2D, Opcodes.L2F, Opcodes.L2D, Opcodes.F2I, Opcodes.F2L, Opcodes.F2D,
                    Opcodes.D2I, Opcodes.D2L, Opcodes.D2F,
                    Opcodes.FCMPL, Opcodes.FCMPG, Opcodes.DCMPL, Opcodes.DCMPG,
                    Opcodes.FRETURN, Opcodes.DRETURN -> true;
            case Opcodes.LDC -> {
                Object cst = ((LdcInsnNode) insn).cst;
                yield cst instanceof Float || cst instanceof Double;
            }
            default -> false;
        };
    }

    /** The instructions {@link Translator} has a rule for in M1's subset: the straight-line part of the table of section 6. */
    static boolean translatable(AbstractInsnNode insn) {
        return translatable(insn, Subset.M1);
    }

    /** The instructions {@link Translator} has a rule for in {@code subset}: the table of {@code docs/ir-spec.md} section 6. */
    static boolean translatable(AbstractInsnNode insn, Subset subset) {
        if (subset == Subset.BLOCKS) {
            switch (insn.getOpcode()) {
                // L21: nop does nothing, so it has no statement (JVMS 6.5).
                case Opcodes.NOP -> {
                    return true;
                }
                // L16: the conditions of the branches, and lcmp; L17: goto; L18: the switches; L27: the null tests. Not if_acmp<cond> (M4's
                // IDENTITY) or jsr.
                case Opcodes.LCMP, Opcodes.GOTO, Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
                        Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE,
                        Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH -> {
                    return true;
                }
                // L22 to L25 and L28: references (the array locals, null), the array reads and writes, arraylength, the narrowing
                // conversions; L8: areturn and return. (newarray, anewarray and multianewarray have their own rows; an ldc of a String is
                // L29's, decided by its block.)
                case Opcodes.ACONST_NULL, Opcodes.ALOAD, Opcodes.ASTORE,
                        Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.AALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD,
                        Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.AASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE,
                        Opcodes.ARRAYLENGTH, Opcodes.I2B, Opcodes.I2S, Opcodes.I2C, Opcodes.ARETURN, Opcodes.RETURN -> {
                    return true;
                }
                // L19: a static call, unless its callee id does not fit, is named <init> or <clinit>, or has a boolean parameter.
                case Opcodes.INVOKESTATIC -> {
                    return insn instanceof MethodInsnNode call && Calls.translatable(call);
                }
                default -> { }
            }
        }
        return switch (insn.getOpcode()) {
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
                    Opcodes.I2L, Opcodes.L2I, Opcodes.IRETURN, Opcodes.LRETURN -> true;
            case Opcodes.LDC -> {
                Object cst = ((LdcInsnNode) insn).cst;
                yield cst instanceof Integer || cst instanceof Long;
            }
            default -> false;
        };
    }
}
