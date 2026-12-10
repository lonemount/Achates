package review;

import java.lang.invoke.MethodHandles;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * M6-T3b round 1: writes the probe classes of package r3b into {@code <out>} and prints what the pinned JVM does with them.
 * Usage: {@code java -cp <classes>:<asm jars> review.Gen3b <out> <kotlin-stdlib jar>}.
 *
 * <ul>
 *   <li>{@code r3b/M}, {@code r3b/Box}: L40's marker form, one clause changed at a time (a guarded read or store of the marker's slot s,
 *       a two-slot store at s-1, no ACC_SYNTHETIC, a last parameter that is no marker type, a {@code long} before the marker), and its
 *       call rule (an allocation, a {@code nop} or a branch target in place of the immediate {@code aconst_null}).</li>
 *   <li>{@code r3b/H}, {@code r3b/H2}, {@code M.hashCode()I}: KD4 (an instance and a private instance {@code hashCode()I}, a static one,
 *       another descriptor).</li>
 *   <li>{@code M.mh$default}, {@code M.mr$default}, {@code M.callMh}, {@code M.callMr}, {@code M.orr}: section 8's three cases of the
 *       closure (decision "M6-T3b-F2").</li>
 *   <li>{@code r3b/G<n>} with {@code r3b/G<n>$C}: L38.3's companion production, one clause on C or on the five instructions changed at
 *       a time; G14 has C at major 50 (L38.4).</li>
 * </ul>
 * The JVM's part: each G is initialized in a fresh loader that defines exactly D and C from these bytes (platform parent, L38.4's
 * form), and T read through a static getter; each marker method of M and each caller is invoked, the marker methods with a null and
 * with a non-null marker.
 */
public final class Gen3b implements Opcodes {
    static final String DCM = "Lkotlin/jvm/internal/DefaultConstructorMarker;";
    static final String OBJ = "Ljava/lang/Object;";
    static final Map<String, byte[]> classes = new LinkedHashMap<>();

    static ClassWriter writer(int flags) {
        return new ClassWriter(flags) {
            @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
        };
    }

    static void put(String name, ClassWriter cw) {
        cw.visitEnd();
        classes.put(name, cw.toByteArray());
    }

    /** `iload mask; iconst_1; iand; ifeq L; bipush 7; istore 0; L:` then `iload 0; ireturn`. */
    static void canonicalInt(MethodVisitor mv, int mask) {
        Label l = new Label();
        mv.visitVarInsn(ILOAD, mask); mv.visitInsn(ICONST_1); mv.visitInsn(IAND); mv.visitJumpInsn(IFEQ, l);
        mv.visitIntInsn(BIPUSH, 7); mv.visitVarInsn(ISTORE, 0);
        mv.visitLabel(l);
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
    }

    /** `iload mask; bipush 99; if_icmpne L;` body `L:`: code that a path reaches and the probes never run. */
    static void guarded(MethodVisitor mv, int mask, Runnable body) {
        Label l = new Label();
        mv.visitVarInsn(ILOAD, mask); mv.visitIntInsn(BIPUSH, 99); mv.visitJumpInsn(IF_ICMPNE, l);
        body.run();
        mv.visitLabel(l);
    }

    static MethodVisitor method(ClassWriter cw, int access, String name, String desc) {
        MethodVisitor mv = cw.visitMethod(access, name, desc, null, null);
        mv.visitCode();
        return mv;
    }

    static void end(MethodVisitor mv) { mv.visitMaxs(0, 0); mv.visitEnd(); }

    static void m() {
        ClassWriter cw = writer(ClassWriter.COMPUTE_FRAMES);
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "r3b/M", null, "java/lang/Object", null);
        int syn = ACC_PUBLIC | ACC_STATIC | ACC_SYNTHETIC;
        MethodVisitor mv;
        // The marker methods and their near misses.
        mv = method(cw, syn, "ok$default", "(II" + OBJ + ")I"); canonicalInt(mv, 1); end(mv);
        mv = method(cw, syn, "rd$default", "(II" + OBJ + ")I");
        MethodVisitor rd = mv; guarded(mv, 1, () -> { rd.visitVarInsn(ALOAD, 2); rd.visitInsn(POP); }); canonicalInt(mv, 1); end(mv);
        mv = method(cw, syn, "st$default", "(II" + OBJ + ")I");
        MethodVisitor st = mv; guarded(mv, 1, () -> { st.visitInsn(ACONST_NULL); st.visitVarInsn(ASTORE, 2); }); canonicalInt(mv, 1); end(mv);
        mv = method(cw, ACC_PUBLIC | ACC_STATIC, "ns$default", "(II" + OBJ + ")I"); canonicalInt(mv, 1); end(mv);
        mv = method(cw, syn, "str$default", "(IILjava/lang/String;)I"); canonicalInt(mv, 1); end(mv);
        for (String name : List.of("l2$default", "lw$default", "ls$default")) {
            mv = method(cw, syn, name, "(JI" + OBJ + ")J");
            Label l = new Label();
            mv.visitVarInsn(ILOAD, 2); mv.visitInsn(ICONST_1); mv.visitInsn(IAND); mv.visitJumpInsn(IFEQ, l);
            mv.visitInsn(LCONST_1); mv.visitVarInsn(LSTORE, 0);
            mv.visitLabel(l);
            MethodVisitor w = mv;
            if (name.equals("lw$default")) guarded(mv, 2, () -> { w.visitInsn(LCONST_0); w.visitVarInsn(LSTORE, 2); });
            if (name.equals("ls$default")) guarded(mv, 2, () -> { w.visitInsn(LCONST_0); w.visitVarInsn(LSTORE, 3); });
            mv.visitVarInsn(LLOAD, 0); mv.visitInsn(LRETURN);
            end(mv);
        }
        mv = method(cw, syn, "mh$default", "(Lr3b/H;I" + OBJ + ")I");
        mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKEVIRTUAL, "r3b/H", "hashCode", "()I", false); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, syn, "mr$default", "([ILr3b/H;I" + OBJ + ")[I");
        mv.visitVarInsn(ALOAD, 1); mv.visitMethodInsn(INVOKEVIRTUAL, "r3b/H", "hashCode", "()I", false); mv.visitInsn(POP);
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ARETURN); end(mv);
        mv = method(cw, ACC_PUBLIC | ACC_STATIC, "hashCode", "()I"); mv.visitInsn(ICONST_2); mv.visitInsn(IRETURN); end(mv);
        // The callers.
        int pub = ACC_PUBLIC | ACC_STATIC;
        for (String[] c : new String[][] {{"callOk", "ok$default"}, {"callRd", "rd$default"}, {"callSt", "st$default"}, {"callNs", "ns$default"}}) {
            mv = method(cw, pub, c[0], "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
            mv.visitMethodInsn(INVOKESTATIC, "r3b/M", c[1], "(II" + OBJ + ")I", false); mv.visitInsn(IRETURN); end(mv);
        }
        mv = method(cw, pub, "callStr", "(I)I");
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESTATIC, "r3b/M", "str$default", "(IILjava/lang/String;)I", false); mv.visitInsn(IRETURN); end(mv);
        for (String[] c : new String[][] {{"callL2", "l2$default"}, {"callLw", "lw$default"}, {"callLs", "ls$default"}}) {
            mv = method(cw, pub, c[0], "(J)J");
            mv.visitVarInsn(LLOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
            mv.visitMethodInsn(INVOKESTATIC, "r3b/M", c[1], "(JI" + OBJ + ")J", false); mv.visitInsn(LRETURN); end(mv);
        }
        mv = method(cw, pub, "callArr", "(I)I");
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitIntInsn(NEWARRAY, T_INT);
        mv.visitMethodInsn(INVOKESTATIC, "r3b/M", "ok$default", "(II" + OBJ + ")I", false); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "callNop", "(I)I");
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL); mv.visitInsn(NOP);
        mv.visitMethodInsn(INVOKESTATIC, "r3b/M", "ok$default", "(II" + OBJ + ")I", false); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "callTgt", "(I[I)I");
        {
            Label l = new Label();
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitVarInsn(ALOAD, 1); mv.visitVarInsn(ILOAD, 0); mv.visitJumpInsn(IFNE, l);
            mv.visitInsn(POP); mv.visitInsn(ACONST_NULL);
            mv.visitLabel(l);
            mv.visitMethodInsn(INVOKESTATIC, "r3b/M", "ok$default", "(II" + OBJ + ")I", false); mv.visitInsn(IRETURN); end(mv);
        }
        mv = method(cw, pub, "callMh", "(Lr3b/H;)I");
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_0); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESTATIC, "r3b/M", "mh$default", "(Lr3b/H;I" + OBJ + ")I", false); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "callMr", "([ILr3b/H;)[I");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitInsn(ICONST_0); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESTATIC, "r3b/M", "mr$default", "([ILr3b/H;I" + OBJ + ")[I", false); mv.visitInsn(ARETURN); end(mv);
        mv = method(cw, pub, "orr", "([ILr3b/H;)[I");
        mv.visitVarInsn(ALOAD, 1); mv.visitMethodInsn(INVOKEVIRTUAL, "r3b/H", "hashCode", "()I", false); mv.visitInsn(POP);
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ARETURN); end(mv);
        mv = method(cw, pub, "hh", "(Lr3b/H;)I");
        mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKEVIRTUAL, "r3b/H", "hashCode", "()I", false); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "hs", "()I");
        mv.visitMethodInsn(INVOKESTATIC, "r3b/M", "hashCode", "()I", false); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "mk", "(I)Lr3b/Box;");
        mv.visitTypeInsn(NEW, "r3b/Box"); mv.visitInsn(DUP); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESPECIAL, "r3b/Box", "<init>", "(II" + DCM + ")V", false); mv.visitInsn(ARETURN); end(mv);
        mv = method(cw, pub, "mk2", "(J)Lr3b/Box;");
        mv.visitTypeInsn(NEW, "r3b/Box"); mv.visitInsn(DUP); mv.visitVarInsn(LLOAD, 0); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESPECIAL, "r3b/Box", "<init>", "(J" + DCM + ")V", false); mv.visitInsn(ARETURN); end(mv);
        put("r3b/M", cw);
    }

    static void box() {
        ClassWriter cw = writer(ClassWriter.COMPUTE_FRAMES);
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "r3b/Box", null, "java/lang/Object", null);
        cw.visitField(ACC_PUBLIC | ACC_FINAL, "v", "I", null, null).visitEnd();
        MethodVisitor mv = method(cw, ACC_PUBLIC, "<init>", "(I)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitFieldInsn(PUTFIELD, "r3b/Box", "v", "I"); mv.visitInsn(RETURN); end(mv);
        // The marker constructor: this, x (1), mask (2), marker (3).
        mv = method(cw, ACC_PUBLIC | ACC_SYNTHETIC, "<init>", "(II" + DCM + ")V");
        Label l = new Label();
        mv.visitVarInsn(ILOAD, 2); mv.visitInsn(ICONST_1); mv.visitInsn(IAND); mv.visitJumpInsn(IFEQ, l);
        mv.visitIntInsn(BIPUSH, 7); mv.visitVarInsn(ISTORE, 1);
        mv.visitLabel(l);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitMethodInsn(INVOKESPECIAL, "r3b/Box", "<init>", "(I)V", false);
        mv.visitInsn(RETURN); end(mv);
        // Not a marker constructor: this, x (1-2), marker (3), read on a path.
        mv = method(cw, ACC_PUBLIC | ACC_SYNTHETIC, "<init>", "(J" + DCM + ")V");
        Label k = new Label();
        mv.visitVarInsn(LLOAD, 1); mv.visitInsn(LCONST_0); mv.visitInsn(LCMP); mv.visitJumpInsn(IFNE, k);
        mv.visitVarInsn(ALOAD, 3); mv.visitInsn(POP);
        mv.visitLabel(k);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(LLOAD, 1); mv.visitInsn(L2I);
        mv.visitMethodInsn(INVOKESPECIAL, "r3b/Box", "<init>", "(I)V", false); mv.visitInsn(RETURN); end(mv);
        put("r3b/Box", cw);
    }

    static void h(String name, int hashAccess, boolean other) {
        ClassWriter cw = writer(ClassWriter.COMPUTE_FRAMES);
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = method(cw, ACC_PUBLIC, "<init>", "()V");
        mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); mv.visitInsn(RETURN); end(mv);
        mv = method(cw, hashAccess, "hashCode", "()I"); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); end(mv);
        if (other) { mv = method(cw, ACC_PUBLIC, "hashCode", "(I)I"); mv.visitVarInsn(ILOAD, 1); mv.visitInsn(IRETURN); end(mv); }
        put(name, cw);
    }

    /** One companion probe: D = r3b/G<n>, C = r3b/G<n>$C; {@code v} names the clause it changes ("" for none). */
    static void g(int n, String v) {
        String d = "r3b/G" + n, c = d + "$C", cd = "L" + c + ";";
        ClassWriter cc = writer(ClassWriter.COMPUTE_FRAMES);
        int cAccess = ACC_PUBLIC | ACC_SUPER | (v.equals("C not final") ? 0 : ACC_FINAL);
        cc.visit(v.equals("C at major 50") ? V1_6 : V21, cAccess, c, null, "java/lang/Object",
                v.equals("C has a superinterface") ? new String[] {"java/io/Serializable"} : null);
        if (v.equals("C has an instance field")) cc.visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        if (v.equals("C has a static field")) cc.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "K", "I", null, 5).visitEnd();
        MethodVisitor mv = method(cc, v.equals("C's ()V is private") ? ACC_PRIVATE : ACC_PUBLIC, "<init>", "()V");
        mv.visitVarInsn(ALOAD, 0);
        if (v.equals("a nop in C's ()V")) mv.visitInsn(NOP);
        mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); mv.visitInsn(RETURN); end(mv);
        mv = method(cc, (v.equals("C's marker constructor is private") ? ACC_PRIVATE : ACC_PUBLIC) | ACC_SYNTHETIC, "<init>", "(" + DCM + ")V");
        mv.visitVarInsn(ALOAD, 0);
        if (v.equals("C's marker constructor calls Object's")) mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        else mv.visitMethodInsn(INVOKESPECIAL, c, "<init>", "()V", false);
        mv.visitInsn(RETURN); end(mv);
        if (v.equals("C has a third constructor")) {
            mv = method(cc, ACC_PUBLIC, "<init>", "(I)V");
            mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, c, "<init>", "()V", false); mv.visitInsn(RETURN); end(mv);
        }
        if (v.equals("C has a <clinit>")) { mv = method(cc, ACC_STATIC, "<clinit>", "()V"); mv.visitInsn(RETURN); end(mv); }
        if (v.equals("C has another static method")) { mv = method(cc, ACC_PUBLIC | ACC_STATIC, "one", "()I"); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); end(mv); }
        put(c, cc);

        ClassWriter cw = writer(ClassWriter.COMPUTE_FRAMES);
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, d, null, "java/lang/Object", null);
        cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
        String fd = v.equals("f has type Object") ? OBJ : cd;
        cw.visitField(ACC_PUBLIC | ACC_STATIC | (v.equals("f not final") ? 0 : ACC_FINAL), "Companion", fd, null, null).visitEnd();
        if (v.equals("two productions")) cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "Companion2", cd, null, null).visitEnd();
        mv = method(cw, ACC_STATIC, "<clinit>", "()V");
        if (v.equals("new C is a branch target")) { Label l = new Label(); mv.visitInsn(ICONST_1); mv.visitJumpInsn(IFEQ, l); mv.visitLabel(l); }
        int productions = v.equals("two productions") ? 2 : 1;
        for (int i = 0; i < productions; i++) {
            mv.visitTypeInsn(NEW, c); mv.visitInsn(DUP);
            if (v.equals("a nop in the production")) mv.visitInsn(NOP);
            mv.visitInsn(ACONST_NULL);
            mv.visitMethodInsn(INVOKESPECIAL, c, "<init>", "(" + DCM + ")V", false);
            mv.visitFieldInsn(PUTSTATIC, d, i == 0 ? "Companion" : "Companion2", fd);
        }
        if (v.equals("the initializer reads f")) { mv.visitFieldInsn(GETSTATIC, d, "Companion", cd); mv.visitInsn(POP); }
        mv.visitInsn(ICONST_3); mv.visitIntInsn(NEWARRAY, T_INT);
        for (int i = 0; i < 3; i++) { mv.visitInsn(DUP); mv.visitInsn(ICONST_0 + i); mv.visitInsn(ICONST_1 + i); mv.visitInsn(IASTORE); }
        mv.visitFieldInsn(PUTSTATIC, d, "T", "[I"); mv.visitInsn(RETURN); end(mv);
        mv = method(cw, ACC_PUBLIC | ACC_STATIC, "at", "(I)I");
        mv.visitFieldInsn(GETSTATIC, d, "T", "[I"); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IALOAD); mv.visitInsn(IRETURN); end(mv);
        put(d, cw);
        G.put(n, v);
    }

    static final Map<Integer, String> G = new LinkedHashMap<>();

    /** L38.4's loader: exactly the given classes from their bytes, before any delegation; every other name to the platform. */
    static final class OnlyN extends ClassLoader {
        final Map<String, byte[]> bytes;
        OnlyN(Map<String, byte[]> bytes) { super("r3b-only", ClassLoader.getPlatformClassLoader()); this.bytes = bytes; }
        @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
            synchronized (getClassLoadingLock(name)) {
                byte[] b = bytes.get(name);
                if (b == null) return super.loadClass(name, resolve);
                Class<?> c = findLoadedClass(name);
                if (c == null) c = defineClass(name, b, 0, b.length);
                if (resolve) resolveClass(c);
                return c;
            }
        }
    }

    static String jvmG(int n) {
        String d = "r3b.G" + n;
        Map<String, byte[]> two = Map.of(d, classes.get("r3b/G" + n), d + "$C", classes.get("r3b/G" + n + "$C"));
        try {
            Class<?> k = Class.forName(d, true, new OnlyN(two));
            int[] t = (int[]) MethodHandles.privateLookupIn(k, MethodHandles.lookup()).findStaticGetter(k, "T", int[].class).invoke();
            return Arrays.toString(t);
        } catch (Throwable e) {
            Throwable x = e instanceof ExceptionInInitializerError && e.getCause() != null ? e.getCause() : e;
            return x.getClass().getName();
        }
    }

    static String call(Class<?> k, String name, Class<?>[] types, Object... args) {
        try {
            Method m = k.getMethod(name, types);
            Object r = m.invoke(null, args);
            return r instanceof int[] a ? Arrays.toString(a) : String.valueOf(r);
        } catch (InvocationTargetException e) {
            return e.getCause().getClass().getName();
        } catch (ReflectiveOperationException e) {
            return "reflection: " + e;
        }
    }

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        m(); box();
        h("r3b/H", ACC_PUBLIC, false);
        h("r3b/H2", ACC_PRIVATE, true);
        String[] gs = {"", "new C is a branch target", "C not final", "C has an instance field", "C has a static field", "C has a <clinit>",
                "a nop in C's ()V", "C's marker constructor calls Object's", "C has a third constructor", "f not final", "two productions",
                "the initializer reads f", "C has another static method", "C at major 50", "a nop in the production", "C has a superinterface",
                "f has type Object", "-", "C's ()V is private", "C's marker constructor is private"};
        for (int i = 0; i < gs.length; i++) if (!gs[i].equals("-")) g(i + 1, gs[i]);
        for (var e : classes.entrySet()) {
            Path p = out.resolve(e.getKey() + ".class");
            Files.createDirectories(p.getParent());
            Files.write(p, e.getValue());
        }
        System.out.println("# " + classes.size() + " classes written");
        // The JVM on the companion probes, in L38.4's loader.
        for (var e : G.entrySet()) {
            System.out.println("jvm G" + e.getKey() + " (" + (e.getValue().isEmpty() ? "the production as the text writes it" : e.getValue()) + "): " + jvmG(e.getKey()));
        }
        // The JVM on M's methods, all classes and the standard library visible.
        try (URLClassLoader l = new URLClassLoader(new URL[] {out.toUri().toURL(), Path.of(a[1]).toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
            Class<?> m = Class.forName("r3b.M", true, l);
            Class<?> h = Class.forName("r3b.H", true, l);
            Object hv = h.getConstructor().newInstance();
            Class<?>[] iio = {int.class, int.class, Object.class};
            List<String> lines = new ArrayList<>();
            for (String name : List.of("ok", "rd", "st", "ns")) {
                for (int mask : new int[] {0, 1}) {
                    lines.add(name + "$default(5," + mask + ",null)=" + call(m, name + "$default", iio, 5, mask, null)
                            + " (5," + mask + ",[I)=" + call(m, name + "$default", iio, 5, mask, new int[0]));
                }
            }
            for (String name : List.of("l2", "lw", "ls")) {
                lines.add(name + "$default(5L,1,null)=" + call(m, name + "$default", new Class<?>[] {long.class, int.class, Object.class}, 5L, 1, null)
                        + " (5L,1,[I)=" + call(m, name + "$default", new Class<?>[] {long.class, int.class, Object.class}, 5L, 1, new int[0]));
            }
            lines.add("mh$default(H,0,null)=" + call(m, "mh$default", new Class<?>[] {h, int.class, Object.class}, hv, 0, null)
                    + " (H,0,[I)=" + call(m, "mh$default", new Class<?>[] {h, int.class, Object.class}, hv, 0, new int[0]));
            for (String name : List.of("callOk", "callRd", "callSt", "callNs", "callStr", "callArr", "callNop")) {
                lines.add(name + "(5)=" + call(m, name, new Class<?>[] {int.class}, 5));
            }
            lines.add("callTgt(0,[I)=" + call(m, "callTgt", new Class<?>[] {int.class, int[].class}, 0, new int[0])
                    + " callTgt(5,[I)=" + call(m, "callTgt", new Class<?>[] {int.class, int[].class}, 5, new int[0]));
            for (String name : List.of("callL2", "callLw", "callLs")) lines.add(name + "(5L)=" + call(m, name, new Class<?>[] {long.class}, 5L));
            lines.add("callMh(H)=" + call(m, "callMh", new Class<?>[] {h}, hv) + " hh(H)=" + call(m, "hh", new Class<?>[] {h}, hv) + " hs()=" + call(m, "hs", new Class<?>[] {}));
            lines.add("callMr([1],H)=" + call(m, "callMr", new Class<?>[] {int[].class, h}, new int[] {1}, hv));
            Object b = m.getMethod("mk", int.class).invoke(null, 5);
            Object b2 = m.getMethod("mk2", long.class).invoke(null, 5L);
            lines.add("mk(5).v=" + b.getClass().getField("v").get(b) + " mk2(5L).v=" + b2.getClass().getField("v").get(b2));
            for (String s : lines) System.out.println("jvm M." + s);
        }
        System.out.println("# done");
    }
}
