package review;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * M6-F6b: writes the probe classes of package r6b into {@code <out>}, one shape for each clause that the four lift patches drop and
 * the clauses next to them that they keep. Usage: {@code java -cp <classes>:<asm jars> review.Gen6b <out>}.
 *
 * <ul>
 *   <li>{@code r6b/K<n>} with {@code r6b/K<n>$C}: L38.3's companion production with one change to C's constructors at a time
 *       (KD2: the code of the two constructors), or to a clause on C that the KD2 patch keeps.</li>
 *   <li>{@code r6b/M}, {@code r6b/B}: L40's marker form with a local instruction on the marker's slot s (or a two-slot one on s-1), and
 *       their callers (KD3); the flag and last-type clauses that the KD3 patch keeps.</li>
 *   <li>{@code r6b/S}, {@code T}, {@code U}, {@code W} and their listed classes: 2.6.1's trees, closed (S) or open by clause (d) only
 *       (KS1): an open listed class, an abstract listed class with no list, an open class one list down; {@code X}, open by clause (c),
 *       which the KS1 patch keeps.</li>
 *   <li>{@code r6b/P}: the tests and casts over those trees (KS1, KS3): a cast that its test dominates, a bare cast, a cast tested on one
 *       route, a cast after a sibling's test, and two methods refused for an identity comparison beside the clause, whose reasons are
 *       the only trace of the clause when the method is refused anyway.</li>
 * </ul>
 * No class carries the fixture marker; the frames are computed with {@code Object} as every common superclass, which only the joins of
 * {@code P} read, and there the join is the tree's node (each join below names two classes whose only common class is that node).
 */
public final class Gen6b implements Opcodes {
    static final String DCM = "Lkotlin/jvm/internal/DefaultConstructorMarker;";
    static final String OBJ = "Ljava/lang/Object;";
    static final Map<String, byte[]> classes = new LinkedHashMap<>();
    static final Map<String, String> supers = new LinkedHashMap<>();

    static ClassWriter writer() {
        return new ClassWriter(ClassWriter.COMPUTE_FRAMES) {
            @Override protected String getCommonSuperClass(String a, String b) {
                // The common class of two classes of one tree is the first class on a's chain that is on b's (each is written before use).
                for (String x = a; x != null; x = supers.get(x)) {
                    for (String y = b; y != null; y = supers.get(y)) if (x.equals(y)) return x;
                }
                return "java/lang/Object";
            }
        };
    }

    static void put(String name, ClassWriter cw) {
        cw.visitEnd();
        classes.put(name, cw.toByteArray());
    }

    static MethodVisitor method(ClassWriter cw, int access, String name, String desc) {
        MethodVisitor mv = cw.visitMethod(access, name, desc, null, null);
        mv.visitCode();
        return mv;
    }

    static void end(MethodVisitor mv) { mv.visitMaxs(0, 0); mv.visitEnd(); }

    /** `iload mask; bipush 99; if_icmpne L;` body `L:`: code that a path reaches. */
    static void guarded(MethodVisitor mv, int mask, Runnable body) {
        Label l = new Label();
        mv.visitVarInsn(ILOAD, mask); mv.visitIntInsn(BIPUSH, 99); mv.visitJumpInsn(IF_ICMPNE, l);
        body.run();
        mv.visitLabel(l);
    }

    /** `iload mask; iconst_1; iand; ifeq L; bipush 7; istore 0; L: iload 0; ireturn`. */
    static void canonicalInt(MethodVisitor mv, int mask) {
        Label l = new Label();
        mv.visitVarInsn(ILOAD, mask); mv.visitInsn(ICONST_1); mv.visitInsn(IAND); mv.visitJumpInsn(IFEQ, l);
        mv.visitIntInsn(BIPUSH, 7); mv.visitVarInsn(ISTORE, 0);
        mv.visitLabel(l);
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
    }

    static void ctor(ClassWriter cw, int access, String superName) {
        MethodVisitor mv = method(cw, access, "<init>", "()V");
        mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, superName, "<init>", "()V", false); mv.visitInsn(RETURN); end(mv);
    }

    // ---- KD2: D = r6b/K<n>, C = r6b/K<n>$C; v names the one change ("" for none)

    static void k(int n, String v) {
        String d = "r6b/K" + n, c = d + "$C", cd = "L" + c + ";";
        ClassWriter cc = writer();
        cc.visit(V21, ACC_PUBLIC | ACC_SUPER | (v.equals("C not final") ? 0 : ACC_FINAL), c, null, "java/lang/Object",
                v.equals("C has a superinterface") ? new String[] {"java/io/Serializable"} : null);
        if (v.equals("C has an instance field")) cc.visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        MethodVisitor mv;
        if (v.equals("C's constructors are (Marker)V and (I)V")) {
            mv = method(cc, ACC_PUBLIC, "<init>", "(I)V");
            mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); mv.visitInsn(RETURN); end(mv);
        } else {
            mv = method(cc, ACC_PUBLIC, "<init>", "()V");
            mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
            if (v.equals("C's ()V does more")) { mv.visitInsn(ICONST_1); mv.visitInsn(POP); }
            mv.visitInsn(RETURN); end(mv);
        }
        mv = method(cc, ACC_PUBLIC | ACC_SYNTHETIC, "<init>", "(" + DCM + ")V");
        mv.visitVarInsn(ALOAD, 0);
        if (v.equals("C's constructors are (Marker)V and (I)V")) {
            mv.visitInsn(ICONST_0); mv.visitMethodInsn(INVOKESPECIAL, c, "<init>", "(I)V", false);
        } else {
            mv.visitMethodInsn(INVOKESPECIAL, c, "<init>", "()V", false);
        }
        switch (v) {
            case "the marker constructor writes D.T[0]" -> {
                mv.visitFieldInsn(GETSTATIC, d, "T", "[I"); mv.visitInsn(ICONST_0); mv.visitIntInsn(BIPUSH, 42); mv.visitInsn(IASTORE);
                mv.visitInsn(RETURN);
            }
            case "the marker constructor calls C.side()V" -> {
                mv.visitMethodInsn(INVOKESTATIC, c, "side", "()V", false); mv.visitInsn(RETURN);
            }
            case "the marker constructor has a handler" -> {
                Label from = new Label(), to = new Label(), handler = new Label();
                mv.visitTryCatchBlock(from, to, handler, null);
                mv.visitLabel(from); mv.visitInsn(RETURN); mv.visitLabel(to);
                mv.visitLabel(handler); mv.visitInsn(POP); mv.visitInsn(RETURN);
            }
            case "the marker constructor writes D.U" -> {
                mv.visitInsn(ICONST_5); mv.visitFieldInsn(PUTSTATIC, d, "U", "I"); mv.visitInsn(RETURN);
            }
            case "the marker constructor throws" -> {
                mv.visitInsn(ACONST_NULL); mv.visitInsn(ATHROW);
            }
            default -> mv.visitInsn(RETURN);
        }
        end(mv);
        if (v.equals("the marker constructor calls C.side()V")) {
            mv = method(cc, ACC_PUBLIC | ACC_STATIC, "side", "()V"); mv.visitInsn(RETURN); end(mv);
        }
        if (v.equals("C has a <clinit>")) { mv = method(cc, ACC_STATIC, "<clinit>", "()V"); mv.visitInsn(RETURN); end(mv); }
        if (v.equals("C has a third constructor")) {
            mv = method(cc, ACC_PUBLIC, "<init>", "(I)V");
            mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, c, "<init>", "()V", false); mv.visitInsn(RETURN); end(mv);
        }
        put(c, cc);

        ClassWriter cw = writer();
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, d, null, "java/lang/Object", null);
        cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
        cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "Companion", cd, null, null).visitEnd();
        if (v.equals("the marker constructor writes D.U")) cw.visitField(ACC_PUBLIC | ACC_STATIC, "U", "I", null, null).visitEnd();
        // T first, then the production: C's code runs after T is set, so a write of C's into T shows in the extracted value.
        mv = method(cw, ACC_STATIC, "<clinit>", "()V");
        mv.visitInsn(ICONST_3); mv.visitIntInsn(NEWARRAY, T_INT);
        for (int i = 0; i < 3; i++) { mv.visitInsn(DUP); mv.visitInsn(ICONST_0 + i); mv.visitInsn(ICONST_1 + i); mv.visitInsn(IASTORE); }
        mv.visitFieldInsn(PUTSTATIC, d, "T", "[I");
        mv.visitTypeInsn(NEW, c); mv.visitInsn(DUP); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESPECIAL, c, "<init>", "(" + DCM + ")V", false);
        mv.visitFieldInsn(PUTSTATIC, d, "Companion", cd);
        mv.visitInsn(RETURN); end(mv);
        mv = method(cw, ACC_PUBLIC | ACC_STATIC, "at", "(I)I");
        mv.visitFieldInsn(GETSTATIC, d, "T", "[I"); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IALOAD); mv.visitInsn(IRETURN); end(mv);
        put(d, cw);
    }

    // ---- KD3: r6b/M (static `$default` forms) and r6b/B (constructor forms)

    static void m() {
        ClassWriter cw = writer();
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "r6b/M", null, "java/lang/Object", null);
        int syn = ACC_PUBLIC | ACC_STATIC | ACC_SYNTHETIC;
        String iio = "(II" + OBJ + ")I", jio = "(JI" + OBJ + ")J";
        MethodVisitor mv;
        mv = method(cw, syn, "ok$default", iio); canonicalInt(mv, 1); end(mv);
        MethodVisitor rd = method(cw, syn, "rd$default", iio);
        guarded(rd, 1, () -> { rd.visitVarInsn(ALOAD, 2); rd.visitInsn(POP); }); canonicalInt(rd, 1); end(rd);
        MethodVisitor st = method(cw, syn, "st$default", iio);
        guarded(st, 1, () -> { st.visitInsn(ACONST_NULL); st.visitVarInsn(ASTORE, 2); }); canonicalInt(st, 1); end(st);
        MethodVisitor ii = method(cw, syn, "ii$default", iio);
        guarded(ii, 1, () -> { ii.visitInsn(ICONST_0); ii.visitVarInsn(ISTORE, 2); ii.visitIincInsn(2, 1); }); canonicalInt(ii, 1); end(ii);
        // (J, I, Object): x in 0-1, mask 2, marker s = 3; `lstore 2` writes s-1 and s.
        MethodVisitor lw = method(cw, syn, "lw$default", jio);
        {
            Label l = new Label();
            lw.visitVarInsn(ILOAD, 2); lw.visitInsn(ICONST_1); lw.visitInsn(IAND); lw.visitJumpInsn(IFEQ, l);
            lw.visitInsn(LCONST_1); lw.visitVarInsn(LSTORE, 0);
            lw.visitLabel(l);
            guarded(lw, 2, () -> { lw.visitInsn(LCONST_0); lw.visitVarInsn(LSTORE, 2); });
            lw.visitVarInsn(LLOAD, 0); lw.visitInsn(LRETURN); end(lw);
        }
        // Forwards its marker to a marker method (an `aload s` as the call's last argument, not `aconst_null`).
        mv = method(cw, syn, "fw$default", iio);
        mv.visitVarInsn(ILOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitVarInsn(ALOAD, 2);
        mv.visitMethodInsn(INVOKESTATIC, "r6b/M", "ok$default", iio, false); mv.visitInsn(IRETURN); end(mv);
        // The clauses the KD3 patch keeps: ACC_SYNTHETIC, the last parameter's type.
        mv = method(cw, ACC_PUBLIC | ACC_STATIC, "ns$default", iio); canonicalInt(mv, 1); end(mv);
        mv = method(cw, syn, "str$default", "(IILjava/lang/String;)I"); canonicalInt(mv, 1); end(mv);
        int pub = ACC_PUBLIC | ACC_STATIC;
        for (String name : new String[] {"ok", "rd", "st", "ii", "fw", "ns"}) {
            String callee = name + "$default", caller = "call" + Character.toUpperCase(name.charAt(0)) + name.substring(1);
            mv = method(cw, pub, caller, "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
            mv.visitMethodInsn(INVOKESTATIC, "r6b/M", callee, iio, false); mv.visitInsn(IRETURN); end(mv);
        }
        mv = method(cw, pub, "callStr", "(I)I");
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESTATIC, "r6b/M", "str$default", "(IILjava/lang/String;)I", false); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "callLw", "(J)J");
        mv.visitVarInsn(LLOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESTATIC, "r6b/M", "lw$default", jio, false); mv.visitInsn(LRETURN); end(mv);
        mv = method(cw, pub, "mk", "(I)Lr6b/B;");
        mv.visitTypeInsn(NEW, "r6b/B"); mv.visitInsn(DUP); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESPECIAL, "r6b/B", "<init>", "(II" + DCM + ")V", false); mv.visitInsn(ARETURN); end(mv);
        mv = method(cw, pub, "mkSt", "(I)Lr6b/B;");
        mv.visitTypeInsn(NEW, "r6b/B"); mv.visitInsn(DUP); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_0); mv.visitInsn(ICONST_1); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESPECIAL, "r6b/B", "<init>", "(III" + DCM + ")V", false); mv.visitInsn(ARETURN); end(mv);
        mv = method(cw, pub, "mkRd", "(J)Lr6b/B;");
        mv.visitTypeInsn(NEW, "r6b/B"); mv.visitInsn(DUP); mv.visitVarInsn(LLOAD, 0); mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESPECIAL, "r6b/B", "<init>", "(J" + DCM + ")V", false); mv.visitInsn(ARETURN); end(mv);
        put("r6b/M", cw);
    }

    static void b() {
        ClassWriter cw = writer();
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "r6b/B", null, "java/lang/Object", null);
        cw.visitField(ACC_PUBLIC | ACC_FINAL, "v", "I", null, null).visitEnd();
        MethodVisitor mv = method(cw, ACC_PUBLIC, "<init>", "(I)V");
        mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitFieldInsn(PUTFIELD, "r6b/B", "v", "I"); mv.visitInsn(RETURN); end(mv);
        // The marker constructor: this, x (1), mask (2), marker (3).
        mv = method(cw, ACC_PUBLIC | ACC_SYNTHETIC, "<init>", "(II" + DCM + ")V");
        Label l = new Label();
        mv.visitVarInsn(ILOAD, 2); mv.visitInsn(ICONST_1); mv.visitInsn(IAND); mv.visitJumpInsn(IFEQ, l);
        mv.visitIntInsn(BIPUSH, 7); mv.visitVarInsn(ISTORE, 1);
        mv.visitLabel(l);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitMethodInsn(INVOKESPECIAL, "r6b/B", "<init>", "(I)V", false);
        mv.visitInsn(RETURN); end(mv);
        // this, x (1), y (2), mask (3), marker s = 4: a store to s on a path, before the delegation.
        MethodVisitor st = method(cw, ACC_PUBLIC | ACC_SYNTHETIC, "<init>", "(III" + DCM + ")V");
        guarded(st, 3, () -> { st.visitInsn(ACONST_NULL); st.visitVarInsn(ASTORE, 4); });
        st.visitVarInsn(ALOAD, 0); st.visitVarInsn(ILOAD, 1); st.visitMethodInsn(INVOKESPECIAL, "r6b/B", "<init>", "(I)V", false);
        st.visitInsn(RETURN); end(st);
        // this, x (1-2), marker s = 3, read on a path.
        mv = method(cw, ACC_PUBLIC | ACC_SYNTHETIC, "<init>", "(J" + DCM + ")V");
        Label k = new Label();
        mv.visitVarInsn(LLOAD, 1); mv.visitInsn(LCONST_0); mv.visitInsn(LCMP); mv.visitJumpInsn(IFNE, k);
        mv.visitVarInsn(ALOAD, 3); mv.visitInsn(POP);
        mv.visitLabel(k);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(LLOAD, 1); mv.visitInsn(L2I);
        mv.visitMethodInsn(INVOKESPECIAL, "r6b/B", "<init>", "(I)V", false); mv.visitInsn(RETURN); end(mv);
        put("r6b/B", cw);
    }

    // ---- KS1 and KS3: the trees and the probes of r6b/P

    /** A class of a tree: {@code access} adds to ACC_PUBLIC | ACC_SUPER; {@code permits} null for none. */
    static void cls(String name, String superName, int access, String... permits) {
        supers.put(name, superName);
        ClassWriter cw = writer();
        cw.visit(V21, ACC_PUBLIC | ACC_SUPER | access, name, null, superName, null);
        if (permits != null) for (String p : permits) cw.visitPermittedSubclass(p);
        ctor(cw, ACC_PUBLIC, superName);
        put(name, cw);
    }

    static void trees() {
        String o = "java/lang/Object";
        cls("r6b/S", o, ACC_ABSTRACT, "r6b/SA", "r6b/SB");
        cls("r6b/SA", "r6b/S", ACC_FINAL, (String[]) null);
        cls("r6b/SB", "r6b/S", ACC_FINAL, (String[]) null);
        // T: its listed TB is neither final nor a candidate (javac's `non-sealed class TB extends T`).
        cls("r6b/T", o, ACC_ABSTRACT, "r6b/TA", "r6b/TB");
        cls("r6b/TA", "r6b/T", ACC_FINAL, (String[]) null);
        cls("r6b/TB", "r6b/T", 0, (String[]) null);
        // U: its listed UB is abstract with no list (non-sealed abstract).
        cls("r6b/U", o, ACC_ABSTRACT, "r6b/UA", "r6b/UB");
        cls("r6b/UA", "r6b/U", ACC_FINAL, (String[]) null);
        cls("r6b/UB", "r6b/U", ACC_ABSTRACT, (String[]) null);
        // W: closed but for WC, an open class on the list of the candidate WN, one list down.
        cls("r6b/W", o, ACC_ABSTRACT, "r6b/WA", "r6b/WN");
        cls("r6b/WA", "r6b/W", ACC_FINAL, (String[]) null);
        cls("r6b/WN", "r6b/W", ACC_ABSTRACT, "r6b/WC");
        cls("r6b/WC", "r6b/WN", 0, (String[]) null);
        // X: its listed XA extends Object, not X; clause (c), which the KS1 patch keeps, leaves it open.
        cls("r6b/X", o, ACC_ABSTRACT, "r6b/XA");
        cls("r6b/XA", o, ACC_FINAL, (String[]) null);
    }

    /** `iload_2; ifeq L; aload_0; astore_3; goto J; L: aload_1; astore_3; J:`: local 3 holds the join of parameters 0 and 1. */
    static void join(MethodVisitor mv) {
        Label l = new Label(), j = new Label();
        mv.visitVarInsn(ILOAD, 2); mv.visitJumpInsn(IFEQ, l);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 3); mv.visitJumpInsn(GOTO, j);
        mv.visitLabel(l); mv.visitVarInsn(ALOAD, 1); mv.visitVarInsn(ASTORE, 3);
        mv.visitLabel(j);
    }

    /** `aload_0; aload_1; if_acmpne L; iconst_0; ireturn; L:`: L37's identity comparison, a type row. */
    static void identity(MethodVisitor mv) {
        Label l = new Label();
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitJumpInsn(IF_ACMPNE, l);
        mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN);
        mv.visitLabel(l);
    }

    static void p() {
        ClassWriter cw = writer();
        cw.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "r6b/P", null, "java/lang/Object", null);
        int pub = ACC_PUBLIC | ACC_STATIC;
        MethodVisitor mv;
        // KS1: a test of the join of the tree's two listed classes.
        for (String[] t : new String[][] {{"sl", "SA", "SB"}, {"tl", "TA", "TB"}, {"ul", "UA", "UB"}, {"wl", "WA", "WC"}}) {
            mv = method(cw, pub, t[0], "(Lr6b/" + t[1] + ";Lr6b/" + t[2] + ";I)I");
            join(mv); mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(INSTANCEOF, "r6b/" + t[1]); mv.visitInsn(IRETURN); end(mv);
        }
        mv = method(cw, pub, "xl", "(Lr6b/X;)I");
        mv.visitVarInsn(ALOAD, 0); mv.visitTypeInsn(INSTANCEOF, "r6b/XA"); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "ti", "(Lr6b/TA;Lr6b/TB;I)I");
        identity(mv); join(mv); mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(INSTANCEOF, "r6b/TA"); mv.visitInsn(IRETURN); end(mv);
        // KS3: casts over S's join.
        String sd = "(Lr6b/SA;Lr6b/SB;I)I";
        {
            mv = method(cw, pub, "c1", sd);
            Label l = new Label();
            join(mv); mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(INSTANCEOF, "r6b/SA"); mv.visitJumpInsn(IFEQ, l);
            mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(CHECKCAST, "r6b/SA"); mv.visitVarInsn(ASTORE, 4); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
            mv.visitLabel(l); mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); end(mv);
        }
        mv = method(cw, pub, "c2", sd);
        identity(mv); join(mv); mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(CHECKCAST, "r6b/SA"); mv.visitInsn(POP);
        mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); end(mv);
        mv = method(cw, pub, "bare", sd);
        join(mv); mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(CHECKCAST, "r6b/SA"); mv.visitInsn(POP);
        mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); end(mv);
        {
            // The test on one route only: when local 2 is 0 the cast is reached without it.
            mv = method(cw, pub, "one", sd);
            Label cast = new Label(), no = new Label();
            join(mv); mv.visitVarInsn(ILOAD, 2); mv.visitJumpInsn(IFEQ, cast);
            mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(INSTANCEOF, "r6b/SA"); mv.visitJumpInsn(IFEQ, no);
            mv.visitLabel(cast); mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(CHECKCAST, "r6b/SA"); mv.visitInsn(POP);
            mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
            mv.visitLabel(no); mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); end(mv);
        }
        {
            // A cast to SA after a test of the sibling SB: the JVM throws ClassCastException on every object that reaches it.
            mv = method(cw, pub, "sib", sd);
            Label no = new Label();
            join(mv); mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(INSTANCEOF, "r6b/SB"); mv.visitJumpInsn(IFEQ, no);
            mv.visitVarInsn(ALOAD, 3); mv.visitTypeInsn(CHECKCAST, "r6b/SA"); mv.visitInsn(POP);
            mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
            mv.visitLabel(no); mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); end(mv);
        }
        put("r6b/P", cw);
    }

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        String[] ks = {"", "the marker constructor writes D.T[0]", "the marker constructor calls C.side()V", "C's ()V does more",
                "the marker constructor has a handler", "the marker constructor writes D.U", "the marker constructor throws", "C not final",
                "C has a third constructor", "C's constructors are (Marker)V and (I)V", "C has a superinterface", "C has an instance field",
                "C has a <clinit>"};
        for (int i = 0; i < ks.length; i++) k(i + 1, ks[i]);
        m(); b(); trees(); p();
        for (var e : classes.entrySet()) {
            Path p = out.resolve(e.getKey() + ".class");
            Files.createDirectories(p.getParent());
            Files.write(p, e.getValue());
        }
        for (int i = 0; i < ks.length; i++) System.out.println("K" + (i + 1) + "  " + (ks[i].isEmpty() ? "the production as L38.3 writes it" : ks[i]));
        System.out.println("# " + classes.size() + " classes written");
    }
}
