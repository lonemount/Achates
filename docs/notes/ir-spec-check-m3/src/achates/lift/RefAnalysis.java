package achates.lift;

import java.util.List;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.SimpleVerifier;

/**
 * SCRATCH, M3-T1a: the analysis of docs/ir-spec.md L12 for M3. ASM's {@code Analyzer} over a {@code SimpleVerifier} that never
 * loads a class: the types it tells apart are {@code null}, a primitive array (dimensions and leaf) and *another reference* (a
 * class, an array of classes, what two different types merge to; not named further: it is refused where it is read). The kind of
 * a value: "I", "J", "F", "D", "null", a primitive array descriptor ("[I", "[[J"), or "other" (another reference), "T" for nothing.
 */
final class RefAnalysis {
    private RefAnalysis() {}

    static final Type NULL = Type.getObjectType("null");

    /** A verifier that compares references by what the spec says (L12) and loads nothing. It checks nothing (HotSpot did). */
    static final class Verifier extends SimpleVerifier {
        Verifier(Type owner) {
            super(Opcodes.ASM9, owner, null, null, false);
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
            return newValue(mergeTypes(v.getType(), w.getType()));
        }
    }

    /**
     * L12's merge of two different reference types (JVMS 4.10.1.2 for the types the analysis tells apart): {@code null} and a type
     * give the type; two arrays whose element types are both references give an array of the merge of the element types
     * ({@code [[I} and {@code [[J} give {@code [Ljava/lang/Object;}, so that the analysis keeps an array an array, as the
     * verifier's operand checks of {@code arraylength} and {@code aaload} need); anything else gives {@code java/lang/Object}.
     */
    static Type mergeTypes(Type t, Type u) {
        if (t.equals(u)) {
            return t;
        }
        if (t.equals(NULL)) {
            return u;
        }
        if (u.equals(NULL)) {
            return t;
        }
        if (t.getSort() == Type.ARRAY && u.getSort() == Type.ARRAY) {
            Type et = Type.getType(t.getDescriptor().substring(1));
            Type eu = Type.getType(u.getDescriptor().substring(1));
            if (isReference(et) && isReference(eu)) {
                return Type.getType("[" + mergeTypes(et, eu).getDescriptor());
            }
        }
        return Type.getObjectType("java/lang/Object");
    }

    private static boolean isReference(Type t) {
        return t.getSort() == Type.ARRAY || t.getSort() == Type.OBJECT;
    }

    static Frame<BasicValue>[] analyze(String id, ClassNode cn, MethodNode mn) throws LiftFailure {
        Analyzer<BasicValue> analyzer = new Analyzer<>(new Verifier(Type.getObjectType(cn.name)));
        try {
            return analyzer.analyze(cn.name, mn);
        } catch (AnalyzerException | RuntimeException e) {
            throw new LiftFailure(id, "the method does not verify: " + e.getMessage(), e);
        }
    }

    /** The kind of a value of the analysis. */
    static String kind(BasicValue v) {
        if (v == null || v == BasicValue.UNINITIALIZED_VALUE || v.getType() == null) {
            return "T";
        }
        Type t = v.getType();
        return switch (t.getSort()) {
            case Type.BOOLEAN, Type.BYTE, Type.CHAR, Type.SHORT, Type.INT -> "I";
            case Type.FLOAT -> "F";
            case Type.LONG -> "J";
            case Type.DOUBLE -> "D";
            case Type.ARRAY -> primitiveArray(t.getDescriptor()) ? t.getDescriptor() : "other";
            case Type.OBJECT -> t.equals(NULL) ? "null" : "other";
            default -> "?";
        };
    }

    static boolean primitiveArray(String desc) {
        int d = 0;
        while (d < desc.length() && desc.charAt(d) == '[') {
            d++;
        }
        return d >= 1 && d <= 255 && d == desc.length() - 1 && "ZBSCIJ".indexOf(desc.charAt(d)) >= 0;
    }

    static boolean isArray(String kind) {
        return kind.startsWith("[");
    }

    /**
     * L12's check against the StackMapTable: the frame's type is the analysis' type or one that the analysis' type is assignable
     * to (a frame may say [I where the analysis knows null; an array may sit under Object, Cloneable or Serializable); two classes
     * are not compared.
     */
    static void crossCheck(String id, MethodNode mn, Frame<BasicValue>[] frames) throws LiftFailure {
        for (int i = 0; i < mn.instructions.size(); i++) {
            AbstractInsnNode node = mn.instructions.get(i);
            if (!(node instanceof FrameNode fn)) {
                continue;
            }
            if (fn.type != Opcodes.F_NEW) {
                throw new LiftFailure(id, "a StackMapTable frame was not expanded (type " + fn.type + ")");
            }
            Frame<BasicValue> f = frames[i];
            if (f == null) {
                continue;
            }
            int slot = 0;
            for (Object local : fn.local == null ? List.of() : fn.local) {
                String want = frameKind(local);
                if (slot >= f.getLocals()) {
                    throw new LiftFailure(id, "the StackMapTable frame before list index " + i + " has more locals than max_locals");
                }
                String got = kind(f.getLocal(slot));
                if (!want.equals("T") && !compatible(want, got)) {
                    throw new LiftFailure(id, "the StackMapTable says local " + slot + " is " + want + " before list index " + i + " and the analysis says " + got);
                }
                slot += want.equals("J") || want.equals("D") ? 2 : 1;
            }
            List<Object> stack = fn.stack == null ? List.of() : fn.stack;
            if (stack.size() != f.getStackSize()) {
                throw new LiftFailure(id, "the StackMapTable says the stack holds " + stack.size() + " values before list index " + i + " and the analysis says " + f.getStackSize());
            }
            for (int s = 0; s < stack.size(); s++) {
                String want = frameKind(stack.get(s));
                String got = kind(f.getStack(s));
                if (!compatible(want, got)) {
                    throw new LiftFailure(id, "the StackMapTable says stack entry " + s + " is " + want + " before list index " + i + " and the analysis says " + got);
                }
            }
        }
    }

    /** Frame type {@code want}, analysis type {@code got}: is the frame's type one that the analysis' is assignable to? */
    static boolean compatible(String want, String got) {
        if (want.equals(got)) {
            return true;
        }
        boolean gotRef = got.equals("null") || got.equals("other") || isArray(got);
        boolean wantRef = want.equals("null") || want.equals("other") || want.equals("any") || isArray(want) || want.startsWith("anyarr:");
        if (!gotRef || !wantRef) {
            return false;
        }
        if (want.startsWith("anyarr:")) {
            // JVMS 4.10.1.2: an array of arrays is assignable to an array of Object, Cloneable or Serializable of fewer dimensions.
            // Another reference ("other": a class, an array of classes, what two different arrays merge to) is not told further:
            // javac writes Object[] or Cloneable[] for the join of an int[][] and a long[][] (round 1 of the review, MergeFrame).
            return got.equals("null") || got.equals("other") || (isArray(got) && got.lastIndexOf('[') + 1 > Integer.parseInt(want.substring(7)));
        }
        if (want.equals("any")) {
            return true; // Object, Cloneable, Serializable: an array is assignable to all three, a class to Object
        }
        if (got.equals("null")) {
            return true; // null is assignable to every reference type
        }
        return want.equals("other") && got.equals("other"); // two classes: not compared
    }

    /** The kind of a frame element: T, I, F, J, D, null, an array descriptor, "any" (Object, Cloneable, Serializable), "other". */
    private static String frameKind(Object e) {
        if (e instanceof Integer tag) {
            return switch (tag) {
                case 0 -> "T";
                case 1 -> "I";
                case 2 -> "F";
                case 3 -> "D";
                case 4 -> "J";
                case 5 -> "null";
                case 6 -> "other"; // uninitialized this
                default -> "?";
            };
        }
        if (e instanceof String s) {
            if (s.startsWith("[")) {
                if (primitiveArray(s)) {
                    return s;
                }
                int dims = 0;
                while (dims < s.length() && s.charAt(dims) == '[') {
                    dims++;
                }
                String leaf = s.substring(dims);
                if (leaf.equals("Ljava/lang/Object;") || leaf.equals("Ljava/lang/Cloneable;") || leaf.equals("Ljava/io/Serializable;")) {
                    return "anyarr:" + dims; // an array of one of the three classes that every array is assignable to
                }
                return "other";
            }
            return s.equals("java/lang/Object") || s.equals("java/lang/Cloneable") || s.equals("java/io/Serializable") ? "any" : "other";
        }
        if (e instanceof LabelNode) {
            return "other";
        }
        return "?";
    }
}
