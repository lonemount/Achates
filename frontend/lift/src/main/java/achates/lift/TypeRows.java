package achates.lift;

import achates.ir.Ir;
import achates.lift.TypeAnalysis.Kind;
import achates.lift.TypeAnalysis.Sort;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * The type rows of {@code docs/ir-spec.md} section 7, step 3: the reasons that read the types of the analysis at an
 * instruction or at the start or the end of a block, for a method that steps 1 and 2 let through. Each row is a refusal of what
 * the IR cannot say (a value of another reference, a {@code null} whose array type no instruction gives, an {@code aastore} that
 * could throw {@code ArrayStoreException}); none is a failure of the tool. They are asked before the JVM's verifier is (L12), so
 * a method that a row refuses is refused on a class that HotSpot rejects too.
 *
 * <p>A reason is written for each place a row fires, in the set of V-RSN-2 ({@link Refusal#ordered}); two places that give the same
 * code, detail and offset are one reason. The rows:
 * <ol>
 *   <li>a block entered with a stack entry that is none of {@code int}, {@code long}, a primitive array and {@code null} (L15):
 *       {@code UNSUPPORTED_INSN:<mnemonic of the first instruction of the block>} at it;
 *   <li>an {@code aload} of a slot whose type at that instruction is another reference (L22): {@code UNSUPPORTED_INSN:aload};
 *   <li>an {@code aaload} or an {@code aastore} whose array has the type {@code null} (L22), or an {@code aastore} whose value is
 *       not {@code null} and is not of the element type of its array (L24: the JVM can throw {@code ArrayStoreException} there, and
 *       the model cannot): {@code UNSUPPORTED_INSN:aaload}, {@code :aastore};
 *   <li>an {@code astore} of a {@code null} into a slot that has two or more array types in the method (L22):
 *       {@code UNSUPPORTED_INSN:astore};
 *   <li>a block that ends with a {@code null} on its stack whose successors' frames give two different array types for it (L15):
 *       {@code UNSUPPORTED_INSN:<mnemonic of the last instruction of the block>} at it.
 * </ol>
 *
 * <p>In the world of M4 a class type of an object class is a type like an array type (a block may start with one on its stack, an
 * {@code aload} may read one, a {@code null} stored or left at the end of a block is for the one class type that the slot or the
 * successors give), and there are the rows of L35 to L37 ({@link Exceptions} for the exception entries):
 * <ol start="6">
 *   <li>a {@code checkcast} that the analysis does not show to be unable to throw (L36): {@code UNSUPPORTED_INSN:checkcast};
 *   <li>an {@code if_acmpeq} or {@code if_acmpne} neither of whose operands has the type {@code null} (L37): {@code IDENTITY}.
 * </ol>
 *
 * <p>L29's two-argument intrinsics require a text entry. A call outside that form has no adopted model and is
 * {@code UNKNOWN_EXTERNAL} at its instruction, before translation. As for every row here, a method already refused by
 * steps 1 or 2 is not asked: its existing reasons (for example an unsupported String ldc) remain unchanged.
 */
final class TypeRows {
    private TypeRows() {}

    /** {@link #reasons(String, ClassNode, MethodNode, Code, Frame, World)} in the world of M3. */
    static List<Ir.Reason> reasons(String id, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames) throws LiftFailure {
        return reasons(id, cn, mn, code, frames, World.m3());
    }

    /** Step 3's type rows for {@code mn}, whose analysis is {@code frames}; empty when none fires. */
    static List<Ir.Reason> reasons(String id, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames, World world) throws LiftFailure {
        boolean[] leader = Flow.leaders(id, code);
        Map<Integer, Set<Ir.Type>> arrays = slotReferences(code, frames, world);
        TypeAnalysis.Verifier verifier = new TypeAnalysis.Verifier(Type.getObjectType(cn.name), world);
        List<Ir.Reason> found = new ArrayList<>();
        boolean narrowing = false;
        int[] starts = starts(leader, code.size());
        for (int b = 0; b < starts.length; b++) {
            int first = starts[b];
            int last = b + 1 < starts.length ? starts[b + 1] - 1 : code.size() - 1;
            Frame<BasicValue> entry = frame(id, code, frames, first);
            for (int p = 0; p < entry.getStackSize(); p++) {
                Kind kind = TypeAnalysis.kind(entry.getStack(p), world);
                if (kind.sort() != Sort.INT && kind.sort() != Sort.LONG && kind.sort() != Sort.NULL && !kind.isArray() && !kind.isClass()) {
                    found.add(Refusal.unsupported(code, first));
                }
            }
            for (int i = first; i <= last; i++) {
                AbstractInsnNode insn = code.insns[i];
                Frame<BasicValue> f = frame(id, code, frames, i);
                switch (insn.getOpcode()) {
                    case Opcodes.INVOKESTATIC -> {
                        if (Calls.isIntrinsic(insn, world) && Calls.takesText((MethodInsnNode) insn)) {
                            boolean text = i > 0 && code.insns[i - 1] instanceof LdcInsnNode ldc && ldc.cst instanceof String
                                    && Refusal.textEntry(code, leader, i - 1, world);
                            if (!text) {
                                found.add(Refusal.unknownExternal(Calls.callee((MethodInsnNode) insn).orElseThrow().id(),
                                        code.offset[i], code.line[i]));
                            }
                        }
                    }
                    case Opcodes.ALOAD -> {
                        Kind kind = TypeAnalysis.kind(f.getLocal(((VarInsnNode) insn).var), world);
                        if (kind.sort() != Sort.NULL && !kind.isArray() && !kind.isClass()) {
                            found.add(Refusal.unsupported(code, i));
                        }
                    }
                    case Opcodes.AALOAD -> {
                        if (TypeAnalysis.kind(f.getStack(f.getStackSize() - 2), world).sort() == Sort.NULL) {
                            found.add(Refusal.unsupported(code, i));
                        }
                    }
                    case Opcodes.AASTORE -> {
                        Kind array = TypeAnalysis.kind(f.getStack(f.getStackSize() - 3), world);
                        Kind value = TypeAnalysis.kind(f.getStack(f.getStackSize() - 1), world);
                        if (aastoreRefused(array, value)) {
                            found.add(Refusal.unsupported(code, i));
                        }
                    }
                    case Opcodes.ASTORE -> {
                        Set<Ir.Type> types = arrays.get(((VarInsnNode) insn).var);
                        if (TypeAnalysis.kind(f.getStack(f.getStackSize() - 1), world).sort() == Sort.NULL && types != null && types.size() >= 2) {
                            found.add(Refusal.unsupported(code, i));
                        }
                    }
                    case Opcodes.CHECKCAST -> {
                        // L36: a cast that cannot throw is no statement; any other is refused
                        if (world.objects() && !TypeAnalysis.castCannotThrow(world, cn.name, f.getStack(f.getStackSize() - 1).getType(), ((TypeInsnNode) insn).desc)) {
                            Type from = f.getStack(f.getStackSize() - 1).getType();
                            String target = ((TypeInsnNode) insn).desc;
                            if (treeNarrowing(world, cn.name, from, target)) {
                                narrowing = true;
                            } else found.add(Refusal.unsupported(code, i));
                        }
                    }
                    case Opcodes.INSTANCEOF -> {
                        Type from = f.getStack(f.getStackSize() - 1).getType();
                        String target = ((TypeInsnNode) insn).desc;
                        if (from.getSort() != Type.OBJECT || !world.trees().sameTree(from.getInternalName(), target)
                                || !world.accessible(cn.name, target)) found.add(Refusal.unsupported(code, i));
                    }
                    case Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE -> {
                        // L37: a comparison with null is a nullcmp; the identity of two references is refused
                        if (world.objects() && TypeAnalysis.kind(f.getStack(f.getStackSize() - 1), world).sort() != Sort.NULL
                                && TypeAnalysis.kind(f.getStack(f.getStackSize() - 2), world).sort() != Sort.NULL) {
                            found.add(Refusal.identity(code, i));
                        }
                    }
                    default -> { }
                }
            }
            if (endsWithDisagreeingNull(id, verifier, code, frames, last, world)) {
                found.add(Refusal.unsupported(code, last));
            }
        }
        if (world.objects()) {
            found.addAll(Exceptions.rows(id, cn, mn, code, frames, leader, world));
        }
        if (narrowing) {
            Translator.Translation candidate = found.isEmpty()
                    ? Translator.translateBlocks(id, Ir.Compiler.assembler, cn, mn, code, frames, world, true)
                    : Translator.typeRows(id, cn, mn, code, frames, world);
            found.addAll(TreeNarrowings.reasons(candidate, code, world));
        }
        return Refusal.ordered(found);
    }

    /** L36's potentially provable downward tree cast, after the cannot-throw case. */
    static boolean treeNarrowing(World world, String caller, Type from, String target) throws LiftFailure {
        return from.getSort() == Type.OBJECT && world.trees().sameTree(from.getInternalName(), target)
                && world.trees().below(world, target, from.getInternalName()) && world.accessible(caller, target);
    }

    /**
     * L24 and section 7: an {@code aastore} is refused when its array has the type {@code null}, or when its value is not
     * {@code null} and does not have the element type of the array (the JVM can throw {@code ArrayStoreException} there, and the
     * model cannot). Where the value is {@code null}, or is an array of exactly the element type of a primitive array of arrays, no
     * object of another class can be stored, so none can be thrown.
     */
    private static boolean aastoreRefused(Kind array, Kind value) {
        if (array.sort() == Sort.NULL) {
            return true;
        }
        if (value.sort() == Sort.NULL) {
            return false;
        }
        return !(array.isArray() && value.isArray() && value.array().equals(array.array().element()));
    }

    /**
     * L15, exit: the block that ends at {@code last} leaves a {@code null} at a position of its stack, and the frames of the
     * successors give two different array types for that position (the code does not say which variable the {@code null} is for).
     */
    private static boolean endsWithDisagreeingNull(String id, TypeAnalysis.Verifier verifier, Code code, Frame<BasicValue>[] frames, int last,
            World world) throws LiftFailure {
        int op = code.insns[last].getOpcode();
        if (Flow.leavesMethod(op)) {
            return false;
        }
        Frame<BasicValue> after = new Meter.MeteredFrame<>(Meter.current(), frame(id, code, frames, last)); // J7: a copy and one execution
        try {
            after.execute(code.insns[last], verifier);
        } catch (AnalyzerException | RuntimeException | AssertionError e) {
            LiftFailure limit = Meter.failure(e);
            if (limit != null) {
                throw limit;
            }
            String message = "at offset " + code.offset[last] + ": the analysis cannot execute the last instruction of a block: " + e.getMessage();
            throw TypeAnalysis.decidedAnalysis(e) ? new LiftFailure(id, message, e) : LiftFailure.internal(id, message, e);
        }
        int[] successors = Flow.successors(id, code, last);
        for (int p = 0; p < after.getStackSize(); p++) {
            if (TypeAnalysis.kind(after.getStack(p), world).sort() != Sort.NULL) {
                continue;
            }
            Set<Ir.Type> types = new HashSet<>();
            for (int s : successors) {
                Kind kind = TypeAnalysis.kind(frame(id, code, frames, s).getStack(p), world);
                if (kind.isArray() || kind.isClass()) {
                    types.add(kind.type());
                }
            }
            if (types.size() >= 2) {
                return true;
            }
        }
        return false;
    }

    /**
     * The array types (primitive arrays) and, in the world of M4, the class types (object classes) that each slot has at some instruction of
     * the method, any instruction, a parameter's entry included (L22). A slot that never holds one has no entry.
     */
    static Map<Integer, Set<Ir.Type>> slotReferences(Code code, Frame<BasicValue>[] frames, World world) throws LiftFailure {
        Map<Integer, Set<Ir.Type>> out = new TreeMap<>();
        for (int i = 0; i < code.size(); i++) {
            Frame<BasicValue> f = frames[code.listIndex[i]];
            if (f == null) {
                continue;
            }
            for (int slot = 0; slot < f.getLocals(); slot++) {
                Kind kind = TypeAnalysis.kind(f.getLocal(slot), world);
                if (kind.isArray() || kind.isClass()) {
                    out.computeIfAbsent(slot, k -> new java.util.TreeSet<>(java.util.Comparator.comparing(Ir.Type::descriptor))).add(kind.type());
                }
            }
        }
        return out;
    }

    /** The index of the first instruction of each block, ascending (L14). */
    static int[] starts(boolean[] leader, int n) {
        int count = 0;
        for (int i = 0; i < n; i++) {
            if (leader[i]) {
                count++;
            }
        }
        int[] out = new int[count];
        int k = 0;
        for (int i = 0; i < n; i++) {
            if (leader[i]) {
                out[k++] = i;
            }
        }
        return out;
    }

    private static Frame<BasicValue> frame(String id, Code code, Frame<BasicValue>[] frames, int i) throws LiftFailure {
        Frame<BasicValue> f = frames[code.listIndex[i]];
        if (f == null) {
            throw new LiftFailure(id, "at offset " + code.offset[i] + " (" + Refusal.mnemonic(code.insns[i].getOpcode())
                    + "): the instruction is reachable by the control flow and the analysis does not reach it");
        }
        return f;
    }
}
