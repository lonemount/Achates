import java.nio.file.Files;
import java.nio.file.Path;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The reviewer's class files for M12-T10b (L33's early stores), written with ASM into {@code <out>/rv/}. Usage: {@code java -cp
 * <asm>:. Gen <out>}. Every class here verifies on the pinned JDK (tools/Witness.java loads each under -Xverify:all). Each class's
 * comment says what docs/ir-spec.md L33 asks of it; expected/verdicts.tsv pins the lifter's answer.
 */
public final class Gen implements Opcodes {
    private static Path out;

    public static void main(String[] a) throws Exception {
        out = Path.of(a[0]);
        Files.createDirectories(out.resolve("rv"));
        pair(); box(); alias("rv/A52", V1_8); alias("rv/A49", V1_5); b52(); out(); kinds(); names(); dead(); jsr49(); afterRef();
        scalar(); cap(); split(); other(); after(); factory();
    }

    private static ClassWriter clazz(String name, int version, String... fields) {
        ClassWriter cw = new ClassWriter(version >= V1_6 ? ClassWriter.COMPUTE_FRAMES : ClassWriter.COMPUTE_MAXS) {
            @Override protected String getCommonSuperClass(String x, String y) { return "java/lang/Object"; }
        };
        cw.visit(version, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
        for (int i = 0; i < fields.length; i += 2) {
            cw.visitField(0, fields[i], fields[i + 1], null, null).visitEnd();
        }
        return cw;
    }

    private static MethodVisitor ctor(ClassWriter cw, String desc) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", desc, null, null);
        mv.visitCode();
        return mv;
    }

    private static void sup(MethodVisitor mv) {
        mv.visitVarInsn(ALOAD, 0);
        mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    }

    private static void self(MethodVisitor mv, String owner, String desc, int local) {
        mv.visitMethodInsn(INVOKESPECIAL, owner, "<init>", desc, false);
    }

    private static void end(MethodVisitor mv) {
        mv.visitInsn(RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    /** {@code ()V}: super(); return. */
    private static void plain(ClassWriter cw) {
        MethodVisitor mv = ctor(cw, "()V");
        sup(mv);
        end(mv);
    }

    private static void write(String name, ClassWriter cw) throws Exception {
        cw.visitEnd();
        Files.write(out.resolve(name + ".class"), cw.toByteArray());
    }

    /** M12-T1 round 4: two fields of array type stored from one argument before this(); every constructor refused. */
    private static void pair() throws Exception {
        ClassWriter cw = clazz("rv/Pair", V17, "a", "[I", "b", "[I");
        plain(cw);
        MethodVisitor mv = ctor(cw, "([I)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Pair", "a", "[I");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Pair", "b", "[I");
        mv.visitVarInsn(ALOAD, 0); self(mv, "rv/Pair", "()V", 0);
        end(mv);
        write("rv/Pair", cw);
        // PairUse#mk()I calls only the constructor that stores nothing: the closure refuses it.
        cw = clazz("rv/PairUse", V17);
        plain(cw);
        mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "mk", "()I", null, null);
        mv.visitCode();
        mv.visitTypeInsn(NEW, "rv/Pair"); mv.visitInsn(DUP); mv.visitMethodInsn(INVOKESPECIAL, "rv/Pair", "<init>", "()V", false);
        mv.visitInsn(POP); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        write("rv/PairUse", cw);
    }

    /**
     * M12-T1 round 4: Box(int) stores w before this(int[]), which keeps a w it finds non-null. The JVM gives len(3) = 3; a model of
     * Box(int[]) that starts from the default object gives 1.
     */
    private static void box() throws Exception {
        ClassWriter cw = clazz("rv/Box", V17, "w", "[I", "x", "I");
        MethodVisitor mv = ctor(cw, "([I)V");
        sup(mv);
        Label done = new Label();
        mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, "rv/Box", "w", "[I"); mv.visitJumpInsn(IFNONNULL, done);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Box", "w", "[I");
        mv.visitLabel(done);
        end(mv);
        mv = ctor(cw, "(I)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitFieldInsn(PUTFIELD, "rv/Box", "w", "[I");
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_1); mv.visitIntInsn(NEWARRAY, T_INT); self(mv, "rv/Box", "([I)V", 0);
        end(mv);
        write("rv/Box", cw);
        cw = clazz("rv/BoxUse", V17);
        plain(cw);
        mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "len", "(I)I", null, null);
        mv.visitCode();
        mv.visitTypeInsn(NEW, "rv/Box"); mv.visitInsn(DUP); mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESPECIAL, "rv/Box", "<init>", "(I)V", false);
        mv.visitFieldInsn(GETFIELD, "rv/Box", "w", "[I"); mv.visitInsn(ARRAYLENGTH); mv.visitInsn(IRETURN);
        mv.visitMaxs(0, 0); mv.visitEnd();
        write("rv/BoxUse", cw);
    }

    /** M12-T1 round 5 (A52, A49): the store and the this() both through a copy of this in local 2; versions 52 and 49. */
    private static void alias(String name, int version) throws Exception {
        ClassWriter cw = clazz(name, version, "a", "[I");
        plain(cw);
        MethodVisitor mv = ctor(cw, "([I)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 2);
        mv.visitVarInsn(ALOAD, 2); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
        mv.visitVarInsn(ALOAD, 2); self(mv, name, "()V", 2);
        end(mv);
        write(name, cw);
    }

    /** M12-T1 round 5 (B52): a field of the class's own type stored through local 0, the this() through the copy in local 2. */
    private static void b52() throws Exception {
        ClassWriter cw = clazz("rv/B52", V1_8, "r", "Lrv/B52;");
        plain(cw);
        MethodVisitor mv = ctor(cw, "(Lrv/B52;)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 2);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/B52", "r", "Lrv/B52;");
        mv.visitVarInsn(ALOAD, 2); self(mv, "rv/B52", "()V", 2);
        end(mv);
        write("rv/B52", cw);
    }

    /** The storing constructor is not in the run (the entry is ()V, which calls no constructor of Out): ()V is still refused. */
    private static void out() throws Exception {
        ClassWriter cw = clazz("rv/Out", V17, "a", "[I");
        plain(cw);
        MethodVisitor mv = ctor(cw, "([I)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Out", "a", "[I");
        mv.visitVarInsn(ALOAD, 0); self(mv, "rv/Out", "()V", 0);
        end(mv);
        write("rv/Out", cw);
    }

    private static void storeThenThis(ClassWriter cw, String owner, String desc, String field, String fdesc, int load) {
        MethodVisitor mv = ctor(cw, desc);
        mv.visitVarInsn(ALOAD, 0);
        if (load < 0) {
            mv.visitInsn(ACONST_NULL);
        } else {
            mv.visitVarInsn(load, 1);
        }
        mv.visitFieldInsn(PUTFIELD, owner, field, fdesc);
        mv.visitVarInsn(ALOAD, 0); self(mv, owner, "()V", 0);
        end(mv);
    }

    /**
     * Every kind of reference field (interface, Object, an array of classes, an array of arrays) stored before this(): four storing
     * constructors, four reasons in each of the six constructors, in V-RSN-2's order; a long stored before this() adds none.
     */
    private static void kinds() throws Exception {
        ClassWriter cw = clazz("rv/Kinds", V17, "run", "Ljava/lang/Runnable;", "o", "Ljava/lang/Object;", "m", "[[I",
                "s", "[Ljava/lang/String;", "j", "J");
        plain(cw);
        storeThenThis(cw, "rv/Kinds", "(Ljava/lang/Runnable;)V", "run", "Ljava/lang/Runnable;", ALOAD);
        storeThenThis(cw, "rv/Kinds", "(Ljava/lang/Object;)V", "o", "Ljava/lang/Object;", ALOAD);
        storeThenThis(cw, "rv/Kinds", "([[I)V", "m", "[[I", ALOAD);
        storeThenThis(cw, "rv/Kinds", "([Ljava/lang/String;)V", "s", "[Ljava/lang/String;", ALOAD);
        storeThenThis(cw, "rv/Kinds", "(J)V", "j", "J", LLOAD);
        write("rv/Kinds", cw);
    }

    /**
     * Storing constructors whose ids hold characters a detail cannot (U+0085, U+0086, two unpaired surrogates: each becomes U+FFFD,
     * so the four are one reason, V-RSN-2), a private-use U+E000 and a supplementary U+1F600 (UTF-8 order puts E000 first; UTF-16's
     * would not). The entry ()V gets three reasons.
     */
    private static void names() throws Exception {
        ClassWriter cw = clazz("rv/Names", V17, "o", "Ljava/lang/Object;");
        plain(cw);
        for (String p : new String[]{"rv/a\u0085", "rv/a\u0086", "rv/a\uD800", "rv/a\uDBFF", "rv/", "rv/😀"}) {
            storeThenThis(cw, "rv/Names", "(L" + p + ";)V", "o", "Ljava/lang/Object;", -1);
        }
        write("rv/Names", cw);
    }

    /** Version 49, no frames: the store and the this() lie after the return, unreachable. Every constructor refused (L33: reachable or not). */
    private static void dead() throws Exception {
        ClassWriter cw = clazz("rv/Dead", V1_5, "a", "[I");
        plain(cw);
        MethodVisitor mv = ctor(cw, "([I)V");
        sup(mv);
        mv.visitInsn(RETURN);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Dead", "a", "[I");
        mv.visitVarInsn(ALOAD, 0); self(mv, "rv/Dead", "()V", 0);
        end(mv);
        write("rv/Dead", cw);
    }

    /**
     * Version 49: the early store sits in a jsr subroutine that runs before this(); the old verifier takes it. ()V reads a, so the
     * JVM's Jsr49(new int[4]).a.length is 4, where a model that starts ()V from the default object gives 0.
     */
    private static void jsr49() throws Exception {
        ClassWriter cw = clazz("rv/Jsr49", V1_5, "a", "[I");
        MethodVisitor mv = ctor(cw, "()V");
        sup(mv);
        Label done = new Label();
        mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, "rv/Jsr49", "a", "[I"); mv.visitJumpInsn(IFNONNULL, done);
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_0); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitFieldInsn(PUTFIELD, "rv/Jsr49", "a", "[I");
        mv.visitLabel(done);
        end(mv);
        mv = ctor(cw, "([I)V");
        Label sub = new Label();
        mv.visitJumpInsn(JSR, sub);
        mv.visitVarInsn(ALOAD, 0); self(mv, "rv/Jsr49", "()V", 0);
        mv.visitInsn(RETURN);
        mv.visitLabel(sub);
        mv.visitVarInsn(ASTORE, 2);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Jsr49", "a", "[I");
        mv.visitVarInsn(RET, 2);
        mv.visitMaxs(0, 0); mv.visitEnd();
        write("rv/Jsr49", cw);
    }

    /** A reference stored after this() only: L33's words (any order) refuse every constructor; the coarse rule's known cost. */
    private static void afterRef() throws Exception {
        ClassWriter cw = clazz("rv/AfterRef", V17, "a", "[I");
        plain(cw);
        MethodVisitor mv = ctor(cw, "([I)V");
        mv.visitVarInsn(ALOAD, 0); self(mv, "rv/AfterRef", "()V", 0);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/AfterRef", "a", "[I");
        end(mv);
        write("rv/AfterRef", cw);
    }

    /** Control: an int stored before this() (CtorChainBefore's shape) in a class that also has an array field. Lifted. */
    private static void scalar() throws Exception {
        ClassWriter cw = clazz("rv/Scalar", V17, "n", "I", "a", "[I");
        plain(cw);
        storeThenThis(cw, "rv/Scalar", "(I)V", "n", "I", ILOAD);
        write("rv/Scalar", cw);
    }

    /** Control: a class-typed field stored before super() (L32; javac's this$0). Lifted. */
    private static void cap() throws Exception {
        ClassWriter cw = clazz("rv/Cap", V17, "cap", "Lrv/Scalar;");
        MethodVisitor mv = ctor(cw, "(Lrv/Scalar;)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Cap", "cap", "Lrv/Scalar;");
        sup(mv);
        end(mv);
        write("rv/Cap", cw);
    }

    /** Control: the store in one constructor, the this() in the other (javac's delegation). No constructor stores early. Lifted. */
    private static void split() throws Exception {
        ClassWriter cw = clazz("rv/Split", V17, "a", "[I");
        MethodVisitor mv = ctor(cw, "([I)V");
        sup(mv);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/Split", "a", "[I");
        end(mv);
        mv = ctor(cw, "()V");
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_0); mv.visitIntInsn(NEWARRAY, T_INT); self(mv, "rv/Split", "([I)V", 0);
        end(mv);
        write("rv/Split", cw);
    }

    /** Control: this(int), then a reference field of another class (Scalar.a) written on a fresh Scalar. The reference names Scalar. Lifted. */
    private static void other() throws Exception {
        ClassWriter cw = clazz("rv/Other", V17);
        plain(cw);
        MethodVisitor mv = ctor(cw, "(I)V");
        mv.visitVarInsn(ALOAD, 0); self(mv, "rv/Other", "()V", 0);
        mv.visitTypeInsn(NEW, "rv/Scalar"); mv.visitInsn(DUP); mv.visitMethodInsn(INVOKESPECIAL, "rv/Scalar", "<init>", "()V", false);
        mv.visitInsn(ICONST_2); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitFieldInsn(PUTFIELD, "rv/Scalar", "a", "[I");
        end(mv);
        write("rv/Other", cw);
    }

    /** Control: this(), then an int stored. Lifted. */
    private static void after() throws Exception {
        ClassWriter cw = clazz("rv/After", V17, "n", "I");
        plain(cw);
        MethodVisitor mv = ctor(cw, "(I)V");
        mv.visitVarInsn(ALOAD, 0); self(mv, "rv/After", "()V", 0);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitFieldInsn(PUTFIELD, "rv/After", "n", "I");
        end(mv);
        write("rv/After", cw);
    }

    /** Control: a static factory of Factory holds both the invokespecial of Factory.<init> and a putfield of Factory.a; it is no constructor. Lifted. */
    private static void factory() throws Exception {
        ClassWriter cw = clazz("rv/Factory", V17, "a", "[I");
        plain(cw);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "make", "()Lrv/Factory;", null, null);
        mv.visitCode();
        mv.visitTypeInsn(NEW, "rv/Factory"); mv.visitInsn(DUP); mv.visitMethodInsn(INVOKESPECIAL, "rv/Factory", "<init>", "()V", false);
        mv.visitInsn(DUP); mv.visitInsn(ICONST_1); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitFieldInsn(PUTFIELD, "rv/Factory", "a", "[I");
        mv.visitInsn(ARETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        write("rv/Factory", cw);
    }
}
