package achates.lift;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;

/**
 * Round 2 of M5-T2-f1's review (docs/reviews/M5-T2-f1.md, "Round 2"; O4): the repaired array rules (TypeAnalysis.castCannotThrow through arrayAssignable, and mergeTypes)
 * against the formulation before the repair (main's recursion, one [ per level, which the texts L12 and L36 describe), on every
 * pair of a family of types, in a world of generated classes. Prints the counts; a disagreement is listed.
 */
public final class Diff2f1 {
    private Diff2f1() {}

    static final Type NULL_TYPE = TypeAnalysis.NULL_TYPE;
    static final Type OBJECT = Type.getObjectType("java/lang/Object");

    // ---- the reference: main's text, transcribed (git show main:frontend/lift/src/main/java/achates/lift/TypeAnalysis.java)

    static boolean refCastCannotThrow(World world, String caller, Type from, String cast) throws LiftFailure {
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
            return cast.startsWith("[") && refArrayAssignable(world, from, Type.getObjectType(cast));
        }
        if (from.getSort() == Type.OBJECT && !cast.startsWith("[")) {
            return world.objectClass(from.getInternalName()) && !world.mayBeInterface(from.getInternalName())
                    && world.assignable(from.getInternalName(), cast) == World.Tri.YES;
        }
        return false;
    }

    static boolean refArrayAssignable(World world, Type from, Type to) throws LiftFailure {
        if (from.equals(to)) {
            return !refInterfaceElement(world, from);
        }
        Type fe = elementOf(from);
        Type te = elementOf(to);
        if (fe == null || te == null || !isReferenceType(fe) || !isReferenceType(te)) {
            return false;
        }
        if (te.getSort() == Type.OBJECT && te.getInternalName().equals("java/lang/Object")) {
            return true;
        }
        if (fe.getSort() == Type.ARRAY && te.getSort() == Type.ARRAY) {
            return refArrayAssignable(world, fe, te);
        }
        if (fe.getSort() == Type.ARRAY) {
            return te.getInternalName().equals("java/lang/Cloneable") || te.getInternalName().equals("java/io/Serializable");
        }
        if (te.getSort() == Type.ARRAY) {
            return false;
        }
        return !world.mayBeInterface(fe.getInternalName()) && world.assignable(fe.getInternalName(), te.getInternalName()) == World.Tri.YES;
    }

    static boolean refInterfaceElement(World world, Type array) throws LiftFailure {
        Type element = array;
        while (element.getSort() == Type.ARRAY) {
            element = elementOf(element);
        }
        return element.getSort() == Type.OBJECT && world.mayBeInterface(element.getInternalName());
    }

    static Type elementOf(Type array) {
        return array.getSort() == Type.ARRAY ? Type.getType(array.getDescriptor().substring(1)) : null;
    }

    static Type refMergeTypes(Type t, Type u) {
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
            Type et = Type.getType(t.getDescriptor().substring(1));
            Type eu = Type.getType(u.getDescriptor().substring(1));
            if (isReferenceType(et) && isReferenceType(eu)) {
                return Type.getType("[" + refMergeTypes(et, eu).getDescriptor());
            }
        }
        return OBJECT;
    }

    static boolean isReferenceType(Type t) {
        return t.getSort() == Type.ARRAY || t.getSort() == Type.OBJECT;
    }

    // ---- the world: p/A, p/B extends p/A, p/I (interface), p/C implements p/I, p/D extends p/C, q/Q (not public), p/J extends p/I

    static byte[] cls(String name, String sup, String[] ifaces, int access) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(52, access, name, null, sup, ifaces);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static World world() {
        Map<String, byte[]> m = new LinkedHashMap<>();
        int pub = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
        m.put("p.A", cls("p/A", "java/lang/Object", null, pub));
        m.put("p.B", cls("p/B", "p/A", null, pub));
        m.put("p.I", cls("p/I", "java/lang/Object", null, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT));
        m.put("p.J", cls("p/J", "java/lang/Object", new String[] {"p/I"}, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT));
        m.put("p.C", cls("p/C", "java/lang/Object", new String[] {"p/I"}, pub));
        m.put("p.D", cls("p/D", "p/C", null, pub));
        m.put("q.Q", cls("q/Q", "p/A", null, Opcodes.ACC_SUPER));
        m.put("p.X", cls("p/X", "java/lang/Object", null, pub));
        m.put("q.Y", cls("q/Y", "java/lang/Object", null, pub));
        return new World(ClassPath.ofClasses(m), true);
    }

    static final List<String> LEAVES = List.of("I", "J", "Z", "B", "Lnull;", "Ljava/lang/Object;", "Ljava/lang/Cloneable;", "Ljava/io/Serializable;",
            "Ljava/lang/String;", "Lp/A;", "Lp/B;", "Lp/I;", "Lp/J;", "Lp/C;", "Lp/D;", "Lq/Q;", "Lp/Nope;");

    static List<Type> types(List<Integer> dims) {
        List<Type> out = new ArrayList<>();
        out.add(NULL_TYPE);
        for (String leaf : LEAVES) {
            for (int d : dims) {
                if (d == 0 && leaf.equals("Lnull;")) {
                    continue; // NULL_TYPE already
                }
                out.add(Type.getType("[".repeat(d) + leaf));
            }
        }
        return out;
    }

    /** The name a checkcast carries for the type: the descriptor of an array, the internal name of a class. */
    static String castName(Type t) {
        return t.getSort() == Type.ARRAY ? t.getDescriptor() : t.getSort() == Type.OBJECT ? t.getInternalName() : null;
    }

    static String show(Type t) {
        return t.getSort() == Type.ARRAY && t.getDimensions() > 8 ? "[^" + t.getDimensions() + " " + t.getElementType().getDescriptor() : t.getDescriptor();
    }

    public static void main(String[] args) throws Exception {
        World w = world();
        for (String what : List.of("small", "large")) {
            List<Type> ts = types(what.equals("small") ? List.of(0, 1, 2, 3, 4) : List.of(255, 256, 1000));
            int casts = 0, castTrue = 0, castDis = 0, merges = 0, mergeArrays = 0, mergeDis = 0;
            List<String> dis = new ArrayList<>();
            for (Type from : ts) {
                for (Type to : ts) {
                    String cast = castName(to);
                    if (cast != null) {
                        for (String caller : List.of("p/X", "q/Y")) {
                            boolean ref = refCastCannotThrow(w, caller, from, cast);
                            boolean got = TypeAnalysis.castCannotThrow(w, caller, from, cast);
                            casts++;
                            if (got) castTrue++;
                            if (ref != got) { castDis++; dis.add("cast " + show(from) + " to " + cast + " from " + caller + ": before " + ref + ", now " + got); }
                        }
                    }
                    Type ref = refMergeTypes(from, to);
                    Type got = TypeAnalysis.mergeTypes(from, to);
                    merges++;
                    if (got.getSort() == Type.ARRAY) mergeArrays++;
                    if (!ref.equals(got)) { mergeDis++; dis.add("merge " + show(from) + " with " + show(to) + ": before " + show(ref) + ", now " + show(got)); }
                }
            }
            System.out.println(what + " dimensions (" + ts.size() + " types): castCannotThrow " + casts + " pairs, " + castTrue + " cannot throw, " + castDis
                    + " disagreements; mergeTypes " + merges + " pairs, " + mergeArrays + " arrays, " + mergeDis + " disagreements");
            for (String d : dis) System.out.println("  " + d);
        }
    }
}
