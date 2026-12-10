package review;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.FieldVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * M5-T1-f1, reviewer step 2, round 2: G5's form by class (decision "M5-T1-f1, G5's form by class"; docs/ir-spec.md L12, "The load is
 * Class.forName(T, false, loader). The link asks MethodHandles for a static method of T named achates;link ..."), attacked by class.
 *
 * <p>The property: Link(T) is linked exactly when the pinned JVM links T, not linked exactly when it does not (a load or link error),
 * and the tool's only where the text names it (a VM error; the lookup's own access check on a class of the image, as for one that is
 * not exported); no declaration in T's hierarchy, no class of the image, no class-file version and no JVM that G0 admits decides
 * the answer. Each target is read three ways:
 * <ul>
 *   <li><b>JVM</b>: {@code Class.forName(T, true, <a fresh loader over the set, parent the platform loader>)}: T initialized, so
 *       linked, so verified; an initializer here only sets a property;
 *   <li><b>main</b>: the product's {@code JvmVerifier.link(T)} (the CLI's install, by reflection) over a ClassPath of the set and an
 *       empty World, as the lifter's run reads it (World reads each class from the class path when the link asks for it): the
 *       outcome, and the chain of its failure by simple class names. Before the JVM's reading, so a property an initializer sets
 *       shows that main's link ran it;
 *   <li><b>the text</b>: linked where the JVM links T; not linked where the JVM fails to load or link it; the tool's for the cases
 *       the text gives (the reader's CF1 on a class it cannot read; the lookup's access check on an image class).
 * </ul>
 * Then G0's fourth check on this JVM: the product's {@code JvmVerifier.problem()} and {@code measureLinkName()}, and the premise at
 * every class-file version a link can define (45.3 to 65, 50 included): a class declaring {@code achates;link}, defined in a fresh
 * loader whose parent is the platform loader, as the link's Scratch loader and the fourth check's own loader are.
 * run.sh pins every line (expected/form2.txt) and checks that main agrees with the text on each target; --deep reruns this JVM under
 * the options of L38.4's list (G0 admits them) and compares the lines. No marker: nothing here is a fixture of the product.
 */
public final class Form2f1 {
    static final String P = "r2/";
    static final String OBJ = "java/lang/Object";
    static final String LINK = "achates;link";

    enum Want { LINKED, NOT_LINKED, TOOL }

    record Target(String name, String what, Want want, String why) {}

    static final Map<String, byte[]> IDX = new TreeMap<>();
    static final List<Target> TARGETS = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        build();
        Object problem = call("problem");
        System.out.println("== Round 2: G5's form by class (achates;link), against the JVM; G0's fourth check");
        System.out.println("G0 on this JVM: problem() = " + problem + "; measureLinkName() = " + call("measureLinkName"));
        int disagree = 0;
        for (Target t : TARGETS) {
            String b = binary(t.name());
            System.out.println(b + " (" + t.what() + ")");
            System.getProperties().stringPropertyNames().stream().filter(k -> k.startsWith("review.r2.ran.")).forEach(System::clearProperty);
            String main = main(b);
            String ranInMain = System.getProperties().stringPropertyNames().stream().filter(k -> k.startsWith("review.r2.ran.")).sorted()
                    .reduce((x, y) -> x + ", " + y).orElse(null);
            String jvm = jvm(b);
            System.out.println("  main: " + main + (ranInMain != null ? "; AN INITIALIZER RAN in main's link: " + ranInMain : ""));
            System.out.println("  JVM: " + jvm);
            System.out.println("  the text: " + t.want().name().toLowerCase().replace('_', ' ') + " (" + t.why() + ")");
            boolean agrees = main.startsWith(t.want().name()) && ranInMain == null
                    && (t.want() != Want.LINKED || jvm.startsWith("links"))
                    && (t.want() != Want.NOT_LINKED || jvm.startsWith("fails"));
            System.out.println("  main against the text and the JVM, " + b + ": " + (agrees ? "agrees" : "DISAGREES"));
            if (!agrees) {
                disagree++;
            }
        }
        String asg = binary(P + "AsgSpecies");
        String before = main(asg);
        String generated;
        try { generated = generate(); } catch (Throwable e) { generated = "fails: " + Form1f1.chain(e); }
        String after = main(asg);
        String jvmAfter = jvm(asg);
        System.out.println(asg + ", after this JVM generated " + binary(SPECIES) + " (" + generated + ")");
        System.out.println("  main: " + after);
        System.out.println("  JVM: " + jvmAfter);
        boolean same = before.equals(after) && after.startsWith("NOT_LINKED");
        System.out.println("  main before and after, " + asg + ": " + (same ? "the same (a function of the name)" : "MOVES WITH THE JVM'S STATE"));
        if (!same) {
            disagree++;
        }
        System.out.println("== G0's fourth check, the premise at every version a link can define (a fresh loader, parent the platform loader)");
        int defined = 0;
        for (int[] v : new int[][] {{45, 3}, {46, 0}, {47, 0}, {48, 0}, {49, 0}, {50, 0}, {51, 0}, {52, 0}, {53, 0}, {55, 0}, {61, 0}, {65, 0}}) {
            for (String form : List.of("public static ()V", "private instance ()I", "a field")) {
                byte[] bytes = premise(v[0], v[1], form);
                String r;
                try {
                    new Define(bytes).define("r2.premise.Forbidden");
                    r = "DEFINED";
                    defined++;
                } catch (Throwable e) {
                    r = Form1f1.chain(e) + (e.getMessage() != null && e.getMessage().contains(LINK) ? " naming " + LINK : "");
                }
                System.out.println("  " + v[0] + "." + v[1] + ", " + form + ": " + r);
            }
        }
        System.out.println("Round 2: " + disagree + " of " + TARGETS.size() + " targets disagree; " + defined + " forbidden declarations defined");
    }

    // ---- the targets ---------------------------------------------------------------------------------------------------------

    static void build() {
        int[][] versions = {{45, 3}, {46, 0}, {47, 0}, {48, 0}, {49, 0}, {51, 0}, {52, 0}, {55, 0}, {61, 0}, {65, 0}};
        for (int[] v : versions) {
            String n = P + "Name" + v[0];
            put(n, cls(n, v[0], v[1], OBJ, null, c -> forbidden(c, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "()V")));
            add(n, "declares public static achates;link()V, major " + v[0] + "." + v[1], Want.NOT_LINKED,
                    "JVMS 4.2.2: the JVM refuses to define it, ClassFormatError at the load");
        }
        String n = P + "NameInst";
        put(n, cls(n, 65, 0, OBJ, null, c -> forbidden(c, Opcodes.ACC_PUBLIC, "()V")));
        add(n, "declares an instance achates;link()V", Want.NOT_LINKED, "ClassFormatError at the load");
        n = P + "NameOther";
        put(n, cls(n, 65, 0, OBJ, null, c -> forbidden(c, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "()I")));
        add(n, "declares private static achates;link()I, another descriptor", Want.NOT_LINKED, "ClassFormatError at the load");
        n = P + "NameNative";
        put(n, cls(n, 65, 0, OBJ, null, c -> c.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_NATIVE, LINK, "()V", null, null).visitEnd()));
        add(n, "declares native achates;link()V", Want.NOT_LINKED, "ClassFormatError at the load");
        n = P + "NameField";
        put(n, cls(n, 65, 0, OBJ, null, c -> c.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, LINK, "I", null, null).visitEnd()));
        add(n, "declares a field named achates;link", Want.NOT_LINKED, "ClassFormatError at the load");
        n = P + "NameIfc";
        put(n, ifc(n, null, c -> forbidden(c, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "()V")));
        add(n, "an interface that declares public static achates;link()V", Want.NOT_LINKED, "ClassFormatError at the load");
        n = P + "NameDefault";
        put(n, ifc(n, null, c -> forbidden(c, Opcodes.ACC_PUBLIC, "()V")));
        n = P + "ImplDefault";
        put(n, cls(n, 65, 0, OBJ, new String[] {P + "NameDefault"}, c -> {}));
        add(n, "implements NameDefault, whose default method is named achates;link", Want.NOT_LINKED, "the superinterface cannot be defined");
        n = P + "SubName";
        put(n, cls(n, 65, 0, P + "Name65", null, c -> {}));
        add(n, "extends Name65, which declares achates;link", Want.NOT_LINKED, "the superclass cannot be defined");
        n = P + "Overlong47";
        put(n, overlong(cls(n, 47, 0, OBJ, null, c -> forbidden(c, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "()V", "achates?link"))));
        add(n, "major 47, a method named achates;link with ';' as the overlong c0 bb (HotSpot keeps overlong forms below 48)", Want.TOOL,
                "CF1: the reader cannot read it, the run stops; the JVM refuses the name too");

        // Names that a class file can declare: the lookup's name is not one of them, so a declaration decides nothing (the
        // plants of run.sh --deep make the form look up "achatesLink", where these two decide the answer as getClass did in F1).
        n = P + "LegalInst";
        put(n, cls(n, 65, 0, OBJ, null, c -> forbidden(c, Opcodes.ACC_PUBLIC, "()V", "achatesLink")));
        add(n, "declares an instance achatesLink()V, a name a class file can declare", Want.LINKED, "the JVM links it; the lookup's name is not this one");
        n = P + "LegalStatic";
        put(n, cls(n, 65, 0, OBJ, null, c -> forbidden(c, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "()V", "achatesLink")));
        add(n, "declares a static achatesLink()V", Want.LINKED, "the JVM links it; the lookup's name is not this one");
        // Class-path classes named as the tool's own: G2 defines them from the class path (the image has neither name).
        n = "achates/lift/JvmVerifier";
        put(n, cls(n, 61, 0, OBJ, null, c -> {}));
        add(n, "a class-path class with the name of the tool's verifier", Want.LINKED, "the JVM links it; G2 reads the class path for a name the image lacks");
        n = "achates/lift/canary/ForbiddenName";
        put(n, cls(n, 61, 0, OBJ, null, c -> {}));
        add(n, "a sound class-path class with the name of G0's fourth canary", Want.LINKED, "the JVM links it; G0's canary is in a loader of its own");

        // Supertypes that fail to load or to link.
        n = P + "BadIfc";
        put(n, ifc(n, null, Form2f1::badStatic));
        n = P + "ImplBadIfc";
        put(n, cls(n, 61, 0, OBJ, new String[] {P + "BadIfc"}, c -> {}));
        add(n, "implements BadIfc, which declares no default method and a static method that does not verify", Want.NOT_LINKED,
                "JVMS 5.4: linking a class links its superinterfaces; HotSpot verifies BadIfc");
        n = P + "SubBadIfc";
        put(n, ifc(n, new String[] {P + "BadIfc"}, c -> {}));
        add(n, "an interface that extends BadIfc", Want.NOT_LINKED, "linking an interface links its superinterfaces");
        n = P + "AsgBase";
        put(n, cls(n, 61, 0, OBJ, null, c -> {
            MethodVisitor mv = c.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(L" + P + "Gone2;)L" + P + "Gone;", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.ARETURN);
            mv.visitMaxs(1, 1);
            mv.visitEnd();
        }));
        n = P + "SubAsg";
        put(n, cls(n, 61, 0, P + "AsgBase", null, c -> {}));
        add(n, "extends AsgBase, whose verification must load the missing class Gone", Want.NOT_LINKED,
                "the superclass does not link (NoClassDefFoundError in its verification)");
        n = P + "SubAsb";
        put(n, cls(n, 61, 0, "java/lang/AbstractStringBuilder", null, c -> {}));
        add(n, "extends java.lang.AbstractStringBuilder, a class of the image that is not public and is sealed", Want.NOT_LINKED,
                "IncompatibleClassChangeError at the load (sealed, checked before access)");
        n = P + "SubDebug";
        put(n, cls(n, 61, 0, "sun/security/util/Debug", null, c -> {}));
        add(n, "extends sun.security.util.Debug, in a package java.base does not export", Want.NOT_LINKED, "IllegalAccessError at the load");
        n = P + "ImplSealed";
        put(n, cls(n, 61, 0, OBJ, new String[] {"java/lang/constant/ConstantDesc"}, c -> {}));
        add(n, "implements java.lang.constant.ConstantDesc, a sealed interface of the image", Want.NOT_LINKED,
                "IncompatibleClassChangeError at the load");
        n = P + "SubString";
        put(n, cls(n, 61, 0, "java/lang/String", null, c -> {}));
        add(n, "extends java.lang.String, a final class", Want.NOT_LINKED, "IncompatibleClassChangeError at the load");
        n = P + "SubMissing";
        put(n, cls(n, 61, 0, P + "Nowhere", null, c -> {}));
        add(n, "extends r2.Nowhere, on no class path", Want.NOT_LINKED, "NoClassDefFoundError at the load");

        // Initializers: the link runs none (L12), and a linked class with one is linked.
        n = P + "Clinit";
        put(n, cls(n, 61, 0, OBJ, null, c -> clinit(c, "r2.Clinit")));
        add(n, "a class with an initializer", Want.LINKED, "the JVM links it; the link runs no initializer");
        n = P + "SubClinit";
        put(n, cls(n, 61, 0, P + "Clinit", null, c -> clinit(c, "r2.SubClinit")));
        add(n, "extends Clinit, each with an initializer", Want.LINKED, "the JVM links it; the link runs neither initializer");
        n = P + "IfcClinit";
        put(n, ifc(n, null, c -> clinit(c, "r2.IfcClinit")));
        add(n, "an interface with an initializer", Want.LINKED, "the JVM links it; the link runs no initializer");
        n = P + "ClinitBad";
        put(n, cls(n, 61, 0, OBJ, null, c -> { clinit(c, "r2.ClinitBad"); badStatic(c); }));
        add(n, "an initializer and a method that does not verify", Want.NOT_LINKED, "VerifyError at the link, before any initializer");

        // Classes of the image, through publicLookup().
        for (String c : List.of("java/lang/Object", "java/lang/Runnable", "java/lang/invoke/MethodHandle", "java/lang/invoke/VarHandle",
                "java/lang/Record", "java/util/AbstractMap$SimpleEntry", "java/util/ArrayList", "java/lang/IllegalStateException")) {
            add(c, "a class of the image, public, in an exported package" + (c.contains("invoke") ? "; its methods are signature-polymorphic" : ""),
                    Want.LINKED, "the JVM links it; no class of the image declares the name");
        }
        for (String c : List.of("sun/security/util/Debug", "jdk/internal/misc/Unsafe", "java/util/HashMap$Node")) {
            add(c, "a class of the image that the public lookup cannot reach", Want.TOOL,
                    "G5: the lookup's own access check before any link, an IllegalAccessException with no cause");
        }
        add("jdk/incubator/vector/Vector", "a class of the image in a module outside the boot layer", Want.NOT_LINKED,
                "G2: not the image's (World.jdkClass), on no class path: ClassNotFoundException");
        // A name the JVM treats specially: module-info (2.6's World.jdkClass answers false for it), with ACC_MODULE.
        ClassWriter mi = new ClassWriter(0);
        mi.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
        mi.visitModule("r2.m", 0, null).visitEnd();
        mi.visitEnd();
        put("module-info", mi.toByteArray());
        add("module-info", "a class-path module-info.class (ACC_MODULE)", Want.NOT_LINKED, "the JVM refuses to load a module descriptor as a class");
        // A class the JVM generates at run time (after the targets, main generates it and reads AsgSpecies again).
        n = P + "AsgSpecies";
        put(n, cls(n, 61, 0, OBJ, null, c -> {
            MethodVisitor mv = c.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(L" + SPECIES + ";)Ljava/lang/invoke/MethodHandle;", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.ARETURN);
            mv.visitMaxs(1, 1);
            mv.visitEnd();
        }));
        add(n, "its verification must load " + binary(SPECIES) + " (assignable to MethodHandle?), a class the JVM generates on demand: no jrt resource",
                Want.NOT_LINKED, "G2 answers by name: the image lacks it and it is in java/, so not found, before and after the JVM generates it");
    }

    static final String SPECIES = "java/lang/invoke/BoundMethodHandle$Species_LLLLLLLLLL";

    /** Binds ten arguments, so java.lang.invoke defines the species of ten references (a named class of the boot loader). */
    static String generate() throws Throwable {
        java.lang.invoke.MethodHandle mh = java.lang.invoke.MethodHandles.identity(Object[].class).asCollector(Object[].class, 10);
        Object[] a = new Object[10];
        java.util.Arrays.fill(a, "x");
        java.lang.invoke.MethodHandle b = java.lang.invoke.MethodHandles.insertArguments(mh, 0, a);
        Object r = b.invoke();
        return ((Object[]) r).length + " arguments bound";
    }

    static void put(String n, byte[] b) { IDX.put(n, b); }
    static void add(String n, String what, Want want, String why) { TARGETS.add(new Target(n, what, want, why)); }

    interface Body { void accept(ClassWriter cw); }

    static byte[] cls(String name, int major, int minor, String sup, String[] itfs, Body body) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(minor << 16 | major, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, itfs);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", "()V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(1, 1);
        mv.visitEnd();
        body.accept(cw);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] ifc(String name, String[] itfs, Body body) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, name, null, OBJ, itfs);
        body.accept(cw);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static void forbidden(ClassWriter cw, int access, String desc) { forbidden(cw, access, desc, LINK); }

    static void forbidden(ClassWriter cw, int access, String desc, String name) {
        MethodVisitor mv = cw.visitMethod(access, name, desc, null, null);
        mv.visitCode();
        if (desc.endsWith("I")) {
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        } else {
            mv.visitInsn(Opcodes.RETURN);
        }
        mv.visitMaxs(1, (access & Opcodes.ACC_STATIC) != 0 ? 0 : 1);
        mv.visitEnd();
    }

    /** {@code static int bad()}: {@code iload_0} with max_locals 0, which does not verify. */
    static void badStatic(ClassWriter cw) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bad", "()I", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 0);
        mv.visitEnd();
    }

    /** {@code static {}} that sets the property {@code review.r2.ran.<binary>}. */
    static void clinit(ClassWriter cw, String binary) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
        mv.visitCode();
        mv.visitLdcInsn("review.r2.ran." + binary);
        mv.visitLdcInsn("ran");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(2, 0);
        mv.visitEnd();
    }

    /** Rewrites the CONSTANT_Utf8 "achates?link" as "achates" c0 bb "link": ';' in the overlong two-byte form. */
    static byte[] overlong(byte[] b) {
        byte[] plain = "achates?link".getBytes(java.nio.charset.StandardCharsets.US_ASCII);
        for (int i = 0; i + 3 + plain.length <= b.length; i++) {
            if (b[i] == 1 && b[i + 1] == 0 && b[i + 2] == plain.length && java.util.Arrays.equals(b, i + 3, i + 3 + plain.length, plain, 0, plain.length)) {
                byte[] out = new byte[b.length + 1];
                System.arraycopy(b, 0, out, 0, i + 1);
                out[i + 1] = 0;
                out[i + 2] = (byte) (plain.length + 1);
                System.arraycopy(plain, 0, out, i + 3, 7);
                out[i + 10] = (byte) 0xc0;
                out[i + 11] = (byte) 0xbb;
                System.arraycopy(plain, 8, out, i + 12, 4);
                System.arraycopy(b, i + 3 + plain.length, out, i + 3 + plain.length + 1, b.length - (i + 3 + plain.length));
                return out;
            }
        }
        throw new IllegalStateException("no achates?link entry");
    }

    /** One class at the version, declaring the forbidden name in one form. */
    static byte[] premise(int major, int minor, String form) {
        return cls("r2/premise/Forbidden", major, minor, OBJ, null, c -> {
            switch (form) {
                case "public static ()V" -> forbidden(c, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "()V");
                case "private instance ()I" -> forbidden(c, Opcodes.ACC_PRIVATE, "()I");
                default -> { FieldVisitor f = c.visitField(Opcodes.ACC_PRIVATE, LINK, "I", null, null); f.visitEnd(); }
            }
        });
    }

    /** A fresh loader whose parent is the platform loader, as the link's Scratch and G0's fourth check have. */
    static final class Define extends ClassLoader {
        final byte[] bytes;
        Define(byte[] bytes) { super("review-r2-premise", ClassLoader.getPlatformClassLoader()); this.bytes = bytes; }
        Class<?> define(String name) { return defineClass(name, bytes, 0, bytes.length); }
    }

    // ---- the readings ---------------------------------------------------------------------------------------------------------

    static String jvm(String binary) {
        try {
            Class.forName(binary, true, new Form1f1.Plain(IDX));
            return "links and initializes " + binary;
        } catch (Throwable e) {
            return "fails: " + Form1f1.chain(e);
        }
    }

    /** The product's Link(T): a JvmVerifier over a ClassPath of the set and no known class, as the lifter's run reads it. */
    static String main(String binary) throws Exception {
        Class<?> v = Class.forName("achates.lift.JvmVerifier");
        Class<?> cpc = Class.forName("achates.lift.ClassPath");
        Map<String, byte[]> byBinary = new LinkedHashMap<>();
        IDX.forEach((k, b) -> byBinary.put(binary(k), b));
        Object cp = cpc.getMethod("ofClasses", Map.class).invoke(null, byBinary);
        Constructor<?> k = v.getDeclaredConstructor(cpc, Map.class);
        k.setAccessible(true);
        Object verifier = k.newInstance(cp, Map.of());
        Method link = v.getDeclaredMethod("link", String.class);
        link.setAccessible(true);
        Object result;
        try {
            result = link.invoke(verifier, binary);
        } catch (InvocationTargetException e) {
            return "throws " + Form1f1.chain(e.getCause());
        }
        Method outcome = result.getClass().getDeclaredMethod("outcome");
        outcome.setAccessible(true);
        Method failure = result.getClass().getDeclaredMethod("failure");
        failure.setAccessible(true);
        Throwable f = (Throwable) failure.invoke(result);
        return outcome.invoke(result) + (f == null ? "" : " (" + Form1f1.chain(f) + ")");
    }

    static Object call(String name) throws Exception {
        Method m = Class.forName("achates.lift.JvmVerifier").getDeclaredMethod(name);
        m.setAccessible(true);
        return m.invoke(null);
    }

    static String binary(String internal) { return internal.replace('/', '.'); }
}
