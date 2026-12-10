import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.FieldVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * M5-T1-f1, the architect's G5 after round 1 of the reviewer's step 2 (finding F1). Each target is loaded with
 * Class.forName(T, false, loader) in a fresh loader whose parent is the platform loader, then "linked" by one form; the JVM's own
 * answer is Class.forName(T, true, a fresh loader). Prints, per form and target: the kind at the top, its cause one level down,
 * the names the loader was asked for, whether an initializer ran, and the form's reading. No product code is run.
 */
public final class G5form {
    static final String N = "achates;link";   // a literal: its Symbol exists once this class is loaded
    static final String PROP = "g5form.clinit";

    record Target(String name, String what) {}

    static final Map<String, byte[]> IDX = new LinkedHashMap<>();
    static final List<Target> TARGETS = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        String fresh = "achates" + (char) (';' + args.length * 0) + "probe" + Long.toHexString(System.nanoTime()); // no Symbol yet
        build();
        if (args.length > 0 && args[0].equals("premise")) {   // G0's first check and the form's premise, under the JVM's flags
            System.out.println("verifier (k/BadV, form B): " + run("k/BadV", 'B', c -> call(() -> lookup(c).findStatic(c, N, MethodType.methodType(void.class))))
                    + "; format (a method named achates;link at 61): " + define(declares(61, false)));
            return;
        }
        Map<String, Function<Class<?>, String>> forms = new LinkedHashMap<>();
        forms.put("A findVirtual(c, \"getClass\", ()Class) [the branch]", c -> call(() -> lookup(c).findVirtual(c, "getClass", MethodType.methodType(Class.class))));
        forms.put("B findStatic(c, \"achates;link\", ()V) [literal name]", c -> call(() -> lookup(c).findStatic(c, N, MethodType.methodType(void.class))));
        forms.put("B' findStatic(c, <a name built at run time>, ()V)", c -> call(() -> lookup(c).findStatic(c, fresh, MethodType.methodType(void.class))));
        forms.put("B'' findStaticGetter(c, \"achates;link\", int)", c -> call(() -> lookup(c).findStaticGetter(c, N, int.class)));
        forms.put("C Class.forName(T, true, loader)", c -> call(() -> Class.forName(c.getName(), true, c.getClassLoader())));
        forms.put("D privateLookupIn(c).accessClass(c)", c -> call(() -> lookup(c).accessClass(c)));
        forms.put("D' privateLookupIn(c).ensureInitialized(c)", c -> call(() -> lookup(c).ensureInitialized(c)));
        forms.put("E Class.forName(T, false, loader) alone", c -> "returns");
        forms.put("F getDeclaredFields() and getDeclaredConstructors()", c -> call(() -> { c.getDeclaredFields(); return c.getDeclaredConstructors(); }));
        for (var f : forms.entrySet()) {
            System.out.println("== form " + f.getKey());
            for (Target t : TARGETS) {
                System.out.println(t.name() + " (" + t.what() + "): " + run(t.name(), f.getKey().charAt(0), f.getValue()) + "; JVM: " + jvm(t.name()));
            }
        }
        System.out.println("== image targets, publicLookup() as JvmVerifier.execute has it for a class the loader did not define");
        for (String t : new String[] {"java.lang.RuntimeException", "java.lang.IllegalStateException", "java.util.ArrayList", "sun.security.util.Debug"}) {
            Class<?> c = Class.forName(t, false, new Loader());
            String a = call(() -> MethodHandles.publicLookup().findVirtual(c, "getClass", MethodType.methodType(Class.class)));
            String b = call(() -> MethodHandles.publicLookup().findStatic(c, N, MethodType.methodType(void.class)));
            System.out.println(t + ": A " + a.replaceAll("\\|.*", "") + " => " + read('A', a) + "; B " + b.replaceAll("\\|.*", "") + " => " + read('B', b));
        }
        System.out.println("== the pinned image: members whose names JVMS 4.2.2 forbids (the image is not format-checked)");
        scanImage();
        System.out.println("== the premise of B: a class file that declares the name");
        for (int v : new int[] {45, 49, 50, 61}) {
            System.out.println("method \"achates;link\" at " + v + ": " + define(declares(v, false)));
            System.out.println("field \"achates;link\" at " + v + ": " + define(declares(v, true)));
        }
    }

    static void scanImage() throws Exception {
        java.nio.file.FileSystem jrt = java.nio.file.FileSystems.getFileSystem(java.net.URI.create("jrt:/"));
        int[] classes = {0};
        int[] members = {0};
        List<String> bad = new ArrayList<>();
        try (var walk = java.nio.file.Files.walk(jrt.getPath("/modules"))) {
            for (var path : (Iterable<java.nio.file.Path>) walk::iterator) {
                if (!path.toString().endsWith(".class") || path.getFileName().toString().equals("module-info.class")) { continue; }
                classes[0]++;
                new org.objectweb.asm.ClassReader(java.nio.file.Files.readAllBytes(path)).accept(new org.objectweb.asm.ClassVisitor(Opcodes.ASM9) {
                    String owner;
                    @Override public void visit(int v, int a, String n, String sg, String sp, String[] is) { owner = n; }
                    @Override public FieldVisitor visitField(int a, String n, String d, String sg, Object val) { check(n, false); return null; }
                    @Override public MethodVisitor visitMethod(int a, String n, String d, String sg, String[] ex) { check(n, true); return null; }
                    void check(String n, boolean method) {
                        members[0]++;
                        boolean special = method && (n.equals("<init>") || n.equals("<clinit>"));
                        if (!special && (n.isEmpty() || n.matches(".*[.;\\[/].*") || (method && n.matches(".*[<>].*")))) { bad.add(owner + "." + n); }
                        if (n.equals(N)) { bad.add(owner + "." + n + " (the form's name)"); }
                    }
                }, org.objectweb.asm.ClassReader.SKIP_CODE | org.objectweb.asm.ClassReader.SKIP_DEBUG | org.objectweb.asm.ClassReader.SKIP_FRAMES);
            }
        }
        System.out.println(Runtime.version() + ": " + classes[0] + " class files, " + members[0] + " fields and methods; forbidden names: " + bad.size() + (bad.isEmpty() ? "" : " " + bad));
    }

    // ---- the forms ---------------------------------------------------------------------------------------------------------------

    interface Call { Object run() throws Throwable; }

    static String call(Call c) {
        try { c.run(); return "returns"; }
        catch (Throwable e) { return "throws " + chain(e) + "|" + e.getClass().getName() + "|" + (e.getCause() == null ? "" : e.getCause().getClass().getName()); }
    }

    static MethodHandles.Lookup lookup(Class<?> c) throws IllegalAccessException {
        return MethodHandles.privateLookupIn(c, MethodHandles.lookup());
    }

    static String run(String name, char form, Function<Class<?>, String> f) {
        System.clearProperty(PROP);
        Loader l = new Loader();
        String r;
        String reading;
        try {
            Class<?> c = Class.forName(name.replace('/', '.'), false, l);
            r = f.apply(c);
            reading = read(form, r);
        } catch (Throwable e) {
            r = "the load throws " + chain(e);
            reading = e instanceof ClassNotFoundException || e instanceof LinkageError ? "not linked (the load)" : "the tool's";
        }
        String ran = System.getProperty(PROP) != null ? "; AN INITIALIZER RAN" : "";
        System.clearProperty(PROP);
        return r.replaceAll("\\|.*", "") + "; asked " + l.asked + ran + " => " + reading;
    }

    /** A: G5 as the branch reads it. B: linked exactly on NoSuchMethodException over NoSuchMethodError (B'': the field's pair). */
    static String read(char form, String r) {
        if (r.equals("returns")) { return form == 'B' ? "the tool's (the name cannot resolve)" : "linked"; }
        String[] p = r.split("\\|", -1);
        String top = p[1];
        String cause = p.length > 2 ? p[2] : "";
        boolean roeOverLinkage = isROE(top) && isLinkage(cause);
        if (form == 'A') { return roeOverLinkage ? "not linked" : "the tool's"; }
        if (form == 'B') {
            boolean nsm = (top.equals("java.lang.NoSuchMethodException") && cause.equals("java.lang.NoSuchMethodError"))
                    || (top.equals("java.lang.NoSuchFieldException") && cause.equals("java.lang.NoSuchFieldError"));
            if (nsm) { return "linked"; }
            boolean nsAny = cause.equals("java.lang.NoSuchMethodError") || cause.equals("java.lang.NoSuchFieldError");
            return roeOverLinkage && !nsAny ? "not linked" : "the tool's";
        }
        return roeOverLinkage || isLinkage(top) ? "not linked" : "the tool's";
    }

    static boolean isROE(String n) { return is(n, ReflectiveOperationException.class); }
    static boolean isLinkage(String n) { return is(n, LinkageError.class); }
    static boolean is(String n, Class<?> k) {
        if (n.isEmpty()) { return false; }
        try { return k.isAssignableFrom(Class.forName(n)); } catch (ClassNotFoundException e) { return false; }
    }

    static String jvm(String name) {
        System.clearProperty(PROP);
        try { Class.forName(name.replace('/', '.'), true, new Loader()); return "links"; }
        catch (Throwable e) { return chain(e); }
        finally { System.clearProperty(PROP); }
    }

    static String define(byte[] b) {
        try {
            Class<?> c = new Loader().define(b);
            return "defined " + c.getName();
        } catch (Throwable e) { return chain(e) + ": " + e.getMessage(); }
    }

    static final class Loader extends ClassLoader {
        final List<String> asked = new ArrayList<>();
        Loader() { super("g5form", ClassLoader.getPlatformClassLoader()); }
        Class<?> define(byte[] b) { return defineClass(null, b, 0, b.length); }
        @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
            asked.add(name);
            byte[] b = IDX.get(name.replace('.', '/'));
            if (b == null) { throw new ClassNotFoundException(name); }
            return defineClass(name, b, 0, b.length);
        }
    }

    static String chain(Throwable e) {
        List<String> names = new ArrayList<>();
        Set<Throwable> seen = java.util.Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable t = e; t != null && seen.add(t); t = t.getCause()) { names.add(t.getClass().getSimpleName()); }
        return String.join(" over ", names);
    }

    // ---- the targets -------------------------------------------------------------------------------------------------------------

    static final String OBJ = "java/lang/Object";

    static void add(String name, String what, byte[] b) { IDX.put(name, b); if (what != null) { TARGETS.add(new Target(name, what)); } }

    static void build() {
        // The reviewer's step 2 (Form1f1): getClass()Ljava/lang/Class; declared in T's hierarchy.
        add("s2/Own", "T declares public static getClass()", cls("s2/Own", OBJ, 61, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, false));
        add("s2/OwnPriv", "T declares private static getClass()", cls("s2/OwnPriv", OBJ, 61, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, false));
        add("s2/BasePs", null, cls("s2/BasePs", OBJ, 61, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, false));
        add("s2/SubPs", "superclass declares private static getClass()", cls("s2/SubPs", "s2/BasePs", 61, -1, false));
        add("s2/BasePi", null, cls("s2/BasePi", OBJ, 61, Opcodes.ACC_PRIVATE, false));
        add("s2/SubPi", "superclass declares private getClass()", cls("s2/SubPi", "s2/BasePi", 61, -1, false));
        add("s2/BaseProt", null, cls("s2/BaseProt", OBJ, 61, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC, false));
        add("s2/SubProt", "superclass declares protected static getClass()", cls("s2/SubProt", "s2/BaseProt", 61, -1, false));
        add("s2/BasePkg", null, cls("s2/BasePkg", OBJ, 61, Opcodes.ACC_STATIC, false));
        add("s2/q/SubPkg", "superclass in another package declares package static getClass()", cls("s2/q/SubPkg", "s2/BasePkg", 61, -1, false));
        add("s2/Ifc", "an interface that declares public static getClass()", ifc("s2/Ifc", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, false));
        add("s2/Plain", "control: no getClass", cls("s2/Plain", OBJ, 61, -1, false));
        add("s2/OwnPi", "control: T declares private getClass()", cls("s2/OwnPi", OBJ, 61, Opcodes.ACC_PRIVATE, false));
        add("s2/OwnBad", "control: public static getClass() and a method that does not verify", cls("s2/OwnBad", OBJ, 61, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, true));
        add("s2/OwnPiBad", "control: private getClass() and a method that does not verify", cls("s2/OwnPiBad", OBJ, 61, Opcodes.ACC_PRIVATE, true));
        // Every public or protected method of Object declared static in T: no member of Object is beyond a declaration.
        add("s2/AllStatic", "T declares every method of Object static", allStatic("s2/AllStatic"));
        // Step 0's G5 kinds (round 2) and F5's targets (note m5-t1-f1-redesign, section 9).
        add("k/Good", "verifies", cls("k/Good", OBJ, 61, -1, false));
        add("k/BadV", "a method that does not verify", cls("k/BadV", OBJ, 61, -1, true));
        add("k/Good49", "verifies, at 49 (the inference verifier)", cls("k/Good49", OBJ, 49, -1, false));
        add("k/BadV49", "a method that does not verify, at 49", cls("k/BadV49", OBJ, 49, -1, true));
        add("k/NoSuper", "extends k/Gone, missing", cls("k/NoSuper", "k/Gone", 61, -1, false));
        add("k/CycA", "a cycle", cls("k/CycA", "k/CycB", 61, -1, false));
        add("k/CycB", null, cls("k/CycB", "k/CycA", 61, -1, false));
        add("k/Trunc", "40 bytes of a class file", java.util.Arrays.copyOf(cls("k/Trunc", OBJ, 61, -1, false), 40));
        add("k/V99", "major version 99", cls("k/V99", OBJ, 99, -1, false));
        add("k/I", null, ifc("k/I", -1, false));
        add("k/ExtIfc", "extends an interface", cls("k/ExtIfc", "k/I", 61, -1, false));
        add("k/ExtJdk", "extends sun.security.util.Debug, not exported", cls("k/ExtJdk", "sun/security/util/Debug", 61, -1, false));
        add("k/o/Hidden", null, pkgPrivate("k/o/Hidden"));
        add("k/ExtHidden", "extends a package-private class of another package", cls("k/ExtHidden", "k/o/Hidden", 61, -1, false));
        add("k/Missing", "on no class path", null);
        IDX.remove("k/Missing");
        add("k/Base", null, cls("k/Base", OBJ, 61, -1, false));
        add("k/Asg", "g(Sub) returns a Base; the verifier must load Sub, missing", asg("k/Asg"));
        add("k/Desc", "m(Other), Other missing: named by a descriptor only", desc("k/Desc", false));
        add("k/DescF", "a field and a constructor of type Other, missing", desc("k/DescF", true));
        add("k/BadIfc", "an interface whose default method does not verify", ifc("k/BadIfc", -1, true));
        add("k/GoodIfc", "an interface with a static method", ifc("k/GoodIfc", -1, false));
        add("k/ImplBad", "implements BadIfc", impl("k/ImplBad", "k/BadIfc"));
        add("k/Clinit", "an initializer that sets a property (Self's second check)", clinit("k/Clinit", false));
        add("k/SubClinit", "extends k/Clinit", cls("k/SubClinit", "k/Clinit", 61, -1, false));
        add("k/IfcClinit", "an interface whose initializer sets a property", clinit("k/IfcClinit", true));
        add("k/ImplIfcClinit", "implements k/IfcClinit", impl("k/ImplIfcClinit", "k/IfcClinit"));
    }

    static ClassWriter start(String name, String sup, int v, int access, String[] itfs) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(v, access, name, null, sup, itfs);
        return cw;
    }

    static void init(ClassWriter cw, String sup) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", "()V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(1, 1);
        mv.visitEnd();
    }

    /** Static: iload_0 with max_locals 0. Instance: aload_0; ireturn (a reference returned as an int). Neither verifies. */
    static void bad(ClassWriter cw, int access) {
        MethodVisitor mv = cw.visitMethod(access, "bad", "()I", null, null);
        mv.visitCode();
        boolean st = (access & Opcodes.ACC_STATIC) != 0;
        mv.visitVarInsn(st ? Opcodes.ILOAD : Opcodes.ALOAD, 0);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, st ? 0 : 1);
        mv.visitEnd();
    }

    static void getClassMethod(ClassWriter cw, int access) {
        MethodVisitor mv = cw.visitMethod(access, "getClass", "()Ljava/lang/Class;", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitInsn(Opcodes.ARETURN);
        mv.visitMaxs(1, (access & Opcodes.ACC_STATIC) != 0 ? 0 : 1);
        mv.visitEnd();
    }

    static byte[] cls(String name, String sup, int v, int gc, boolean broken) {
        ClassWriter cw = start(name, sup, v, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, null);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        init(cw, sup);
        if (gc != -1) { getClassMethod(cw, gc); }
        if (broken) { bad(cw, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC); }
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] ifc(String name, int gc, boolean broken) {
        ClassWriter cw = start(name, OBJ, 61, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, null);
        if (gc != -1) { getClassMethod(cw, gc); }
        if (broken) { bad(cw, Opcodes.ACC_PUBLIC); } else {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "s", "()I", null, null);
            mv.visitCode(); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, 0); mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] impl(String name, String itf) {
        ClassWriter cw = start(name, OBJ, 61, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, new String[] {itf});
        init(cw, OBJ);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] pkgPrivate(String name) {
        ClassWriter cw = start(name, OBJ, 61, Opcodes.ACC_SUPER, null);
        init(cw, OBJ);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] allStatic(String name) {
        ClassWriter cw = start(name, OBJ, 61, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, null);
        init(cw, OBJ);
        String[][] ms = {{"getClass", "()Ljava/lang/Class;"}, {"hashCode", "()I"}, {"equals", "(Ljava/lang/Object;)Z"}, {"clone", "()Ljava/lang/Object;"},
            {"toString", "()Ljava/lang/String;"}, {"notify", "()V"}, {"notifyAll", "()V"}, {"wait", "()V"}, {"wait", "(J)V"}, {"wait", "(JI)V"}, {"finalize", "()V"}};
        for (String[] m : ms) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, m[0], m[1], null, null);
            mv.visitCode();
            char r = m[1].charAt(m[1].indexOf(')') + 1);
            if (r == 'V') { mv.visitInsn(Opcodes.RETURN); } else if (r == 'I' || r == 'Z') { mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN); }
            else { mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ARETURN); }
            mv.visitMaxs(1, 4);
            mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] asg(String name) {
        ClassWriter cw = start(name, OBJ, 61, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, null);
        init(cw, OBJ);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "g", "(Lk/Sub;)Lk/Base;", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 1);
        mv.visitInsn(Opcodes.ARETURN);
        mv.visitMaxs(1, 2);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] desc(String name, boolean fieldAndCtor) {
        ClassWriter cw = start(name, OBJ, 61, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, null);
        init(cw, OBJ);
        if (fieldAndCtor) {
            FieldVisitor fv = cw.visitField(Opcodes.ACC_PUBLIC, "f", "Lk/Other;", null, null);
            fv.visitEnd();
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "(Lk/Other;)V", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, OBJ, "<init>", "()V", false);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(1, 2);
            mv.visitEnd();
        } else {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "m", "(Lk/Other;)V", null, null);
            mv.visitCode();
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(0, 2);
            mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] clinit(String name, boolean itf) {
        ClassWriter cw = start(name, OBJ, 61, itf ? Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT : Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, null);
        if (!itf) { init(cw, OBJ); }
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
        mv.visitCode();
        mv.visitLdcInsn(PROP);
        mv.visitLdcInsn("ran");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(2, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] declares(int v, boolean field) {
        String name = "k/DeclN" + v + (field ? "F" : "M");
        ClassWriter cw = start(name, OBJ, v, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, null);
        if (field) {
            cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, N, "I", null, null).visitEnd();
        } else {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, N, "()V", null, null);
            mv.visitCode();
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }
}
