package review;

import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collection;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * M5-T1-f1, reviewer step 2 (the diff), finding F1: Link(T)'s form against the JVM when T's class-path hierarchy declares a method
 * named {@code getClass} with the descriptor {@code ()Ljava/lang/Class;}.
 *
 * <p>The text (docs/ir-spec.md L12, "Link(T)"): "the link resolves the inherited getClass member with MethodHandles ... No handle is
 * invoked, no method of T is resolved by name or descriptor", "The link's no is ReflectiveOperationException with a LinkageError as
 * its immediate cause", and *not linked* is "the JVM's answer that it cannot" (plan/M5-tasks.md, M5-T1-f1, the outcomes; G5: "getClass
 * is a public method of Object, so a missing member or an access failure is never the JVM's 'no'"). L31: "C must be loadable and
 * linkable on the pinned JVM ... not linked is UNSUPPORTED_INSN:new"; L32 the same for the owner; L12: "A class the JVM rejects or
 * cannot link is a failure of the tool".
 *
 * <p>HotSpot loads a class whose own method {@code getClass()Ljava/lang/Class;} is static (its final-override check skips static and
 * private methods), and one whose superclass declares it private. JVMS 5.4.3.3 resolves {@code getClass} in T and its superclasses
 * before Object, so {@code findVirtual(c, "getClass", ...)} meets T's (or the superclass's) declaration after HotSpot has linked T and
 * ends with an IllegalAccessException over an IncompatibleClassChangeError (static) or an IllegalAccessError (private, another
 * class). Each shape below, a sound class at 61, is read three ways:
 * <ul>
 *   <li><b>JVM</b>: a plain loader per check, parent the platform loader: T initialized (so linked, so verified), its {@code s()}
 *       run, and a reader's {@code new T}, {@code getfield T.x} and {@code putfield T.x} run; then the form itself in a fresh loader;
 *   <li><b>main</b>: the product's {@code Lifter.liftBlocks} (the CLI's install, by reflection) on each entry alone, M4's dialect, no
 *       closure: L31 for {@code U#new<T>}, L32 for {@code U#get<T>} and {@code U#put<T>}, L12 for {@code T#s()I};
 *   <li><b>the text</b>: the JVM links T, so Link(T) is linked: each entry is lifted, as the control {@code Plain}'s are.
 * </ul>
 * Two more controls declare getClass and a method that does not verify: HotSpot links (and so verifies) T before it resolves the
 * member, so the form never says linked where the JVM does not link, and the text's records (UNSUPPORTED_INSN for L31 and L32, the
 * tool's for L12) are main's. F1 runs one way; a repair must keep these two.
 * <p>Round 2 (after step 2a's repair, decision "M5-T1-f1, G5's form by class"): each block shows round 1's form and the form since
 * step 2a, {@code findStatic(c, "achates;link", ()V)}, which the "main" lines now run. On every shape the new form says what the JVM's
 * line says: linked on the nine that link, not linked over the VerifyError on the two controls. The text's lines are unchanged:
 * L12, L31 and L32 still say lifted where the JVM links T. tools/Form2f1.java attacks the new form on targets of its own.
 * Prints one block per shape and a last line {@code F1: <n> of <m> shapes disagree}. run.sh pins every line but main's (the lines that
 * begin {@code   main} and the last), so the pin holds the JVM's answers and the text's, and checks that main agrees on each shape.
 * No marker: nothing here is a fixture of the product.
 */
public final class Form1f1 {
    static final String P = "s2/";

    record Shape(String name, String what, boolean itf, boolean broken) {
        Shape(String name, String what, boolean itf) { this(name, what, itf, false); }
    }

    static final List<Shape> SHAPES = List.of(
            new Shape("Own", "T declares public static getClass()Ljava/lang/Class;", false),
            new Shape("OwnPriv", "T declares private static getClass()Ljava/lang/Class;", false),
            new Shape("SubPs", "T's superclass BasePs declares private static getClass()Ljava/lang/Class;", false),
            new Shape("SubPi", "T's superclass BasePi declares private (instance) getClass()Ljava/lang/Class;", false),
            new Shape("SubProt", "T's superclass BaseProt declares protected static getClass()Ljava/lang/Class;", false),
            new Shape("q/SubPkg", "T's superclass BasePkg, in another package, declares static getClass()Ljava/lang/Class; (package access)", false),
            new Shape("Ifc", "T is an interface that declares public static getClass()Ljava/lang/Class;", true),
            new Shape("Plain", "control: no getClass anywhere", false),
            new Shape("OwnPi", "control: T declares private (instance) getClass()Ljava/lang/Class;", false),
            new Shape("OwnBad", "control: T declares public static getClass()Ljava/lang/Class; and a method that does not verify", false, true),
            new Shape("OwnPiBad", "control: T declares private (instance) getClass()Ljava/lang/Class; and a method that does not verify", false, true));

    public static void main(String[] args) throws Exception {
        Map<String, byte[]> idx = shapes();
        System.out.println("== Step 2, F1: Link(T)'s form when T's class-path hierarchy declares getClass()Ljava/lang/Class; (L12, L31, L32; G5)");
        int disagree = 0;
        int judged = 0;
        for (Shape s : SHAPES) {
            String t = P + s.name();
            System.out.println(binary(t) + " (" + s.what() + ")");
            System.out.println("  JVM: " + jvm(idx, s));
            System.out.println("  JVM, round 1's form: " + form(idx, t));
            System.out.println("  JVM, the form since step 2a: " + form2(idx, t));
            Map<String, String> main = new LinkedHashMap<>();
            for (String id : entries(s)) {
                main.put(id, mainRecord(idx, id));
            }
            StringBuilder m = new StringBuilder("  main:");
            main.forEach((id, v) -> m.append(' ').append(simple(id)).append(' ').append(v).append(';'));
            System.out.println(m.toString().replaceAll(";$", ""));
            Map<String, String> text = text(s);
            boolean agrees = main.equals(text);
            System.out.println(s.broken()
                    ? "  the text: the JVM does not link " + binary(t) + " (VerifyError), so Link(T) is not linked: L31 and L32 refuse with"
                            + " UNSUPPORTED_INSN, L12 is a failure of the tool"
                    : "  the text: the JVM links " + binary(t) + ", so Link(T) is linked and each entry is lifted");
            System.out.println("  main against the text, " + binary(t) + ": " + (agrees ? "agrees" : "DISAGREES"));
            judged++;
            if (!agrees) {
                disagree++;
            }
        }
        System.out.println("F1: " + disagree + " of " + judged + " shapes disagree");
    }

    /** The records the text gives each entry: lifted when the JVM links T; else L31's and L32's UNSUPPORTED_INSN, L12 the tool's. */
    static Map<String, String> text(Shape s) {
        Map<String, String> out = new LinkedHashMap<>();
        for (String id : entries(s)) {
            String name = id.substring(id.indexOf('#') + 1);
            out.put(id, !s.broken() ? "lifted"
                    : name.startsWith("new") ? "refused UNSUPPORTED_INSN:new"
                    : name.startsWith("get") ? "refused UNSUPPORTED_INSN:getfield"
                    : name.startsWith("put") ? "refused UNSUPPORTED_INSN:putfield"
                    : "a failure of the tool (LiftFailure over IllegalAccessException over VerifyError)");
        }
        return out;
    }

    static List<String> entries(Shape s) {
        String b = binary(P + s.name());
        String simple = s.name().substring(s.name().lastIndexOf('/') + 1);
        List<String> ids = new ArrayList<>();
        if (!s.itf()) {
            ids.add(binary(P + "U") + "#new" + simple + "()I");
            ids.add(binary(P + "U") + "#get" + simple + "(L" + P + s.name() + ";)I");
            ids.add(binary(P + "U") + "#put" + simple + "(L" + P + s.name() + ";)V");
        }
        ids.add(b + "#s()I");
        return ids;
    }

    // ---- the shapes ----------------------------------------------------------------------------------------------------------

    static Map<String, byte[]> shapes() {
        Map<String, byte[]> idx = new TreeMap<>();
        String obj = "java/lang/Object";
        idx.put(P + "Own", cls(P + "Own", obj, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, 2));
        idx.put(P + "OwnPriv", cls(P + "OwnPriv", obj, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, 3));
        idx.put(P + "BasePs", cls(P + "BasePs", obj, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, -1));
        idx.put(P + "SubPs", cls(P + "SubPs", P + "BasePs", -1, 4));
        idx.put(P + "BasePi", cls(P + "BasePi", obj, Opcodes.ACC_PRIVATE, -1));
        idx.put(P + "SubPi", cls(P + "SubPi", P + "BasePi", -1, 5));
        idx.put(P + "BaseProt", cls(P + "BaseProt", obj, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC, -1));
        idx.put(P + "SubProt", cls(P + "SubProt", P + "BaseProt", -1, 6));
        idx.put(P + "BasePkg", cls(P + "BasePkg", obj, Opcodes.ACC_STATIC, -1));
        idx.put(P + "q/SubPkg", cls(P + "q/SubPkg", P + "BasePkg", -1, 7));
        idx.put(P + "Ifc", ifc(P + "Ifc", 8));
        idx.put(P + "Plain", cls(P + "Plain", obj, -1, 9));
        idx.put(P + "OwnPi", cls(P + "OwnPi", obj, Opcodes.ACC_PRIVATE, 10));
        idx.put(P + "OwnBad", bad(cls(P + "OwnBad", obj, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, 11)));
        idx.put(P + "OwnPiBad", bad(cls(P + "OwnPiBad", obj, Opcodes.ACC_PRIVATE, 12)));
        idx.put(P + "U", reader());
        return idx;
    }

    /** A public class at 61: {@code public int x}, {@code <init>}, getClass with {@code gc} access (none when -1), {@code s()I} = k (none when -1). */
    static byte[] cls(String name, String sup, int gc, int k) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, null);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", "()V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(1, 1);
        mv.visitEnd();
        if (gc != -1) {
            getClassMethod(cw, gc);
        }
        if (k != -1) {
            constant(cw, k);
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** The class with one more method, {@code static bad()I}, that does not verify: {@code iload_0} with max_locals 0. */
    static byte[] bad(byte[] bytes) {
        org.objectweb.asm.ClassReader r = new org.objectweb.asm.ClassReader(bytes);
        ClassWriter cw = new ClassWriter(0);
        r.accept(new org.objectweb.asm.ClassVisitor(Opcodes.ASM9, cw) {
            @Override
            public void visitEnd() {
                MethodVisitor mv = cv.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bad", "()I", null, null);
                mv.visitCode();
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitMaxs(1, 0);
                mv.visitEnd();
                super.visitEnd();
            }
        }, 0);
        return cw.toByteArray();
    }

    static byte[] ifc(String name, int k) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, name, null, "java/lang/Object", null);
        getClassMethod(cw, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC);
        constant(cw, k);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static void getClassMethod(ClassWriter cw, int access) {
        MethodVisitor mv = cw.visitMethod(access, "getClass", "()Ljava/lang/Class;", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitInsn(Opcodes.ARETURN);
        mv.visitMaxs(1, (access & Opcodes.ACC_STATIC) != 0 ? 0 : 1);
        mv.visitEnd();
    }

    static void constant(ClassWriter cw, int k) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "s", "()I", null, null);
        mv.visitCode();
        mv.visitIntInsn(Opcodes.BIPUSH, k);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 0);
        mv.visitEnd();
    }

    /** The reader at 61: for each class shape, {@code new T; pop} (L31), {@code getfield T.x} and {@code putfield T.x} (L32). */
    static byte[] reader() {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, P + "U", null, "java/lang/Object", null);
        for (Shape s : SHAPES) {
            if (s.itf()) {
                continue;
            }
            String t = P + s.name();
            String simple = s.name().substring(s.name().lastIndexOf('/') + 1);
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "new" + simple, "()I", null, null);
            mv.visitCode();
            mv.visitTypeInsn(Opcodes.NEW, t);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 0);
            mv.visitEnd();
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "get" + simple, "(L" + t + ";)I", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitFieldInsn(Opcodes.GETFIELD, t, "x", "I");
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1);
            mv.visitEnd();
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "put" + simple, "(L" + t + ";)V", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.ICONST_5);
            mv.visitFieldInsn(Opcodes.PUTFIELD, t, "x", "I");
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(2, 1);
            mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    // ---- the JVM -------------------------------------------------------------------------------------------------------------

    /** Defines the shapes' classes when the JVM asks for them; every other name is the platform loader's. */
    static final class Plain extends ClassLoader {
        final Map<String, byte[]> idx;
        Plain(Map<String, byte[]> idx) {
            super("review-plain", ClassLoader.getPlatformClassLoader());
            this.idx = idx;
        }
        @Override
        protected Class<?> findClass(String name) throws ClassNotFoundException {
            byte[] b = idx.get(name.replace('.', '/'));
            if (b == null) {
                throw new ClassNotFoundException(name);
            }
            return defineClass(name, b, 0, b.length);
        }
    }

    static String jvm(Map<String, byte[]> idx, Shape s) {
        String t = binary(P + s.name());
        String simple = s.name().substring(s.name().lastIndexOf('/') + 1);
        StringBuilder out = new StringBuilder();
        try {
            Class<?> c = Class.forName(t, true, new Plain(idx));
            out.append("links and initializes ").append(t).append("; s() = ").append(c.getMethod("s").invoke(null));
            if (!s.itf()) {
                Plain l = new Plain(idx);
                Class<?> u = Class.forName(binary(P + "U"), true, l);
                Class<?> tc = Class.forName(t, true, l);
                Object o = tc.getConstructor().newInstance();
                out.append("; U.new").append(simple).append(" = ").append(u.getMethod("new" + simple).invoke(null));
                out.append(", U.get").append(simple).append(" = ").append(u.getMethod("get" + simple, tc).invoke(null, o));
                u.getMethod("put" + simple, tc).invoke(null, o);
                out.append(", U.put").append(simple).append(" returns, then x = ").append(tc.getField("x").get(o));
            }
        } catch (Throwable e) {
            out.append("fails: ").append(chain(e instanceof InvocationTargetException i ? i.getCause() : e));
        }
        return out.toString();
    }

    /** Round 1's form (JvmVerifier.execute before step 2a): Class.forName(T, false, loader), then privateLookupIn(c).findVirtual(c, "getClass"). */
    static String form(Map<String, byte[]> idx, String t) {
        try {
            Class<?> c = Class.forName(binary(t), false, new Plain(idx));
            MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findVirtual(c, "getClass", MethodType.methodType(Class.class));
            return "returns (linked)";
        } catch (Throwable e) {
            return "ends with " + chain(e) + " (read by G5 as not linked)";
        }
    }

    /**
     * The form since step 2a (decision "M5-T1-f1, G5's form by class"; JvmVerifier.execute): Class.forName(T, false, loader), then
     * privateLookupIn(c).findStatic(c, "achates;link", ()V), a name no class file can declare, read by G5's two answers: linked on a
     * NoSuchMethodException over a NoSuchMethodError, not linked on an IllegalAccessException over a LinkageError, the tool's otherwise.
     */
    static String form2(Map<String, byte[]> idx, String t) {
        try {
            Class<?> c = Class.forName(binary(t), false, new Plain(idx));
            MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findStatic(c, "achates;link", MethodType.methodType(void.class));
            return "returns (read by G5 as the tool's)";
        } catch (Throwable e) {
            String read = e instanceof NoSuchMethodException && e.getCause() instanceof NoSuchMethodError ? "linked"
                    : e instanceof IllegalAccessException && e.getCause() instanceof LinkageError ? "not linked" : "the tool's";
            return "ends with " + chain(e) + " (read by G5 as " + read + ")";
        }
    }

    // ---- main ----------------------------------------------------------------------------------------------------------------

    static String mainRecord(Map<String, byte[]> idx, String id) throws Exception {
        Class<?> lifter = Class.forName("achates.lift.Lifter");
        Class<?> compiler = Class.forName("achates.ir.Ir$Compiler");
        Class<?> cpClass = Class.forName("achates.lift.ClassPath");
        Method m = lifter.getMethod("liftBlocks", cpClass, Collection.class, compiler, boolean.class);
        Map<String, byte[]> byBinary = new LinkedHashMap<>();
        idx.forEach((k, v) -> byBinary.put(binary(k), v));
        Object cp = cpClass.getMethod("ofClasses", Map.class).invoke(null, byBinary);
        @SuppressWarnings({"unchecked", "rawtypes"})
        Object asm = Enum.valueOf((Class) compiler, "assembler");
        Object r;
        try {
            r = m.invoke(null, cp, List.of(id), asm, false);
        } catch (InvocationTargetException e) {
            return "a failure of the tool (" + chain(e.getCause()) + ")";
        }
        for (Object x : (List<?>) r) {
            String s = x.toString();
            if (x.getClass().getSimpleName().equals("Refused")) {
                List<String> codes = new ArrayList<>();
                java.util.regex.Matcher mm = java.util.regex.Pattern.compile("code=([A-Z_]+), detail=Optional(?:\\[([^\\]]*)\\]|\\.empty)").matcher(s);
                while (mm.find()) {
                    codes.add(mm.group(1) + (mm.group(2) == null ? "" : ":" + mm.group(2)));
                }
                return "refused " + String.join(", ", codes);
            }
            return "lifted";
        }
        return "no record";
    }

    // ---- helpers -------------------------------------------------------------------------------------------------------------

    /** The chain of causes by simple class name, "A over B over C"; no message (loader names and hashes vary). */
    static String chain(Throwable e) {
        List<String> names = new ArrayList<>();
        Set<Throwable> seen = java.util.Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable t = e; t != null && seen.add(t); t = t.getCause()) {
            names.add(t.getClass().getSimpleName());
        }
        return String.join(" over ", names);
    }

    static String binary(String internal) {
        return internal.replace('/', '.');
    }

    static String simple(String id) {
        String cls = id.substring(0, id.indexOf('#'));
        return cls.substring(cls.lastIndexOf('.') + 1) + id.substring(id.indexOf('#'));
    }
}
