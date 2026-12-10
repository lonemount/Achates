package achates.lift;

import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * Whether the JVM would link an {@code invokestatic} to the callee that the lifter found ({@code docs/ir-spec.md} L19, 7.1).
 *
 * <p>The verifier accepts a call that resolution later refuses, so a class that verifies can still throw
 * {@code IncompatibleClassChangeError} or {@code IllegalAccessError} at a call, which no model of the callee would show. A
 * call is {@code linked} when none of that can happen, by the rules of JVMS 5.4.3.3, 5.4.3.4 and 5.4.4 in the strict form that
 * needs no class other than the two it compares:
 * <ul>
 *   <li>the callee is a static method with code that the class named by the instruction declares itself (a method it inherits
 *       is not looked for);
 *   <li>the instruction says {@code InterfaceMethodref} exactly when the class it names is an interface (5.4.3.3: a class
 *       reference to an interface, and 5.4.3.4: an interface reference to a class, are {@code IncompatibleClassChangeError});
 *   <li>the class named is accessible to the caller (public, or in the same run-time package) and so is the method: a public
 *       method; a protected or package-private method of a class in the caller's package; a private method of the caller's own
 *       class. A private method of a nestmate, and a protected method of a superclass in another package, are left out: they
 *       would need the nest and the superclass chain, and "not linked" only means that the callee has no model for this caller.
 * </ul>
 * All the classes of a run are defined by one loader, so two classes are in one run-time package when their package names are
 * equal. A call that is not linked is {@code UNKNOWN_EXTERNAL} (7.1): refusing it is the sound direction.
 *
 * <p>From M4 the same strict form links a constructor ({@link #linkedConstructor}, L33: the callee is an instance method with code of the class
 * the instruction names) and a field access ({@link #fieldLinked}, L32).
 */
final class Linking {
    private Linking() {}

    /** The package name of a class: the internal name up to its last {@code /}, empty for the unnamed package. */
    static String packageOf(String internalName) {
        int slash = internalName.lastIndexOf('/');
        return slash < 0 ? "" : internalName.substring(0, slash);
    }

    /** {@code caller} is the class that holds the {@code invokestatic}; {@code owner} the class it names, which declares {@code callee}. */
    static boolean linked(ClassNode caller, ClassNode owner, MethodNode callee, boolean itf) {
        if ((callee.access & Opcodes.ACC_STATIC) == 0 || (callee.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0 || callee.instructions.size() == 0) {
            return false;
        }
        if (itf != ((owner.access & Opcodes.ACC_INTERFACE) != 0)) {
            return false;
        }
        boolean samePackage = packageOf(caller.name).equals(packageOf(owner.name));
        if ((callee.access & Opcodes.ACC_PRIVATE) != 0) {
            return caller.name.equals(owner.name);
        }
        if ((callee.access & Opcodes.ACC_PUBLIC) != 0) {
            return (owner.access & Opcodes.ACC_PUBLIC) != 0 || samePackage;
        }
        return samePackage; // protected or package-private
    }

    /**
     * L33: an {@code invokespecial} of {@code owner.<init>} is linked to {@code callee} when the instruction says {@code InterfaceMethodref}
     * exactly when {@code owner} is an interface, the class is accessible to the caller and so is the constructor (public: the class
     * accessible; protected or package-private: the caller's package; private: the caller's own class), as {@link #linked} says for a static
     * method; the descriptor's narrow arguments are checked separately on the translated block form by
     * {@link CallRanges} (L19(d), 3.2.3). The callee is a non-static method with code that {@code owner} declares itself.
     */
    static boolean linkedConstructor(ClassNode caller, ClassNode owner, MethodNode callee, boolean itf) {
        if ((callee.access & Opcodes.ACC_STATIC) != 0 || !callee.name.equals("<init>")) {
            return false;
        }
        return linkedMember(caller, owner, callee, itf);
    }

    /** L34's access checks apply to resolution, and the selected target must be an instance method with code. */
    static boolean linkedInstance(World world, ClassNode caller, Calls.Site site) throws LiftFailure {
        Dispatch.Result r = site.resolution();
        if (r == null || r.resolved() == null || r.target() == null || r.unresolved()) {
            return false;
        }
        World.Known named = world.known(site.referenceOwner());
        if (named == null || site.itf() != Dispatch.isInterface(named.node()) || !world.accessible(caller.name, site.referenceOwner())) {
            return false;
        }
        var resolved = r.resolved();
        int access = resolved.node().access;
        if ((access & Opcodes.ACC_STATIC) != 0 || (r.target().node().access & Opcodes.ACC_STATIC) != 0 || !Dispatch.hasCode(r.target().node())) {
            return false;
        }
        if ((access & Opcodes.ACC_PRIVATE) != 0) {
            if (!caller.name.equals(resolved.owner().name)) {
                return false;
            }
        } else if ((access & Opcodes.ACC_PUBLIC) == 0 && !packageOf(caller.name).equals(packageOf(resolved.owner().name))) {
            return false;
        }
        if (site.opcode() == Opcodes.INVOKEINTERFACE && (r.target().node().access & (Opcodes.ACC_PUBLIC | Opcodes.ACC_PRIVATE)) == 0) {
            return false; // JVMS 6.5: a non-public, non-private selection is IllegalAccessError.
        }
        return true;
    }

    /** {@link #linked}'s rules for a method that is not required to be static. */
    private static boolean linkedMember(ClassNode caller, ClassNode owner, MethodNode callee, boolean itf) {
        if ((callee.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0 || callee.instructions.size() == 0) {
            return false;
        }
        if (itf != ((owner.access & Opcodes.ACC_INTERFACE) != 0)) {
            return false;
        }
        boolean samePackage = packageOf(caller.name).equals(packageOf(owner.name));
        if ((callee.access & Opcodes.ACC_PRIVATE) != 0) {
            return caller.name.equals(owner.name);
        }
        if ((callee.access & Opcodes.ACC_PUBLIC) != 0) {
            return (owner.access & Opcodes.ACC_PUBLIC) != 0 || samePackage;
        }
        return samePackage; // protected or package-private
    }

    /**
     * L32: whether the JVM would link a {@code getfield} or {@code putfield} to the field that the lifter resolves. The instruction names
     * an object class {@code owner}; JVMS 5.4.3.2 resolution over the class files of the run finds a field that is not {@code static} in
     * a class {@code C} that is an object class (a member of the class set); {@code owner} is accessible to the caller (public, or the
     * same package); the field is accessible as a method is in {@link #linked} (public; protected or package-private with {@code C} in the
     * caller's package; private with {@code C} the caller's own class: a nestmate is left out, which only means that the instruction is refused); and,
     * for a {@code putfield}, the field is not {@code final}, or it is and the method is a constructor of {@code C} (the pinned HotSpot
     * throws {@code IllegalAccessError} elsewhere). A field that the search cannot find for want of a class file is not linked.
     */
    static boolean fieldLinked(World world, ClassNode caller, MethodNode method, FieldInsnNode insn, boolean put) throws LiftFailure {
        if (!world.objectClass(insn.owner)) {
            return false;
        }
        World.Resolution resolution = world.resolveField(insn.owner, insn.name, insn.desc);
        if (resolution.found().isEmpty()) {
            return false;
        }
        ClassNode declaring = resolution.found().get().declaring();
        int access = resolution.found().get().field().access;
        if ((access & Opcodes.ACC_STATIC) != 0 || !world.objectClass(declaring.name)) {
            return false;
        }
        ClassNode owner = world.known(insn.owner).node();
        if ((owner.access & Opcodes.ACC_PUBLIC) == 0 && !packageOf(caller.name).equals(packageOf(owner.name))) {
            return false;
        }
        if ((access & Opcodes.ACC_PRIVATE) != 0) {
            if (!caller.name.equals(declaring.name)) {
                return false;
            }
        } else if ((access & Opcodes.ACC_PUBLIC) == 0 && !packageOf(caller.name).equals(packageOf(declaring.name))) {
            return false; // protected or package-private
        }
        return !put || (access & Opcodes.ACC_FINAL) == 0 || (method.name.equals("<init>") && caller.name.equals(declaring.name));
    }
}
