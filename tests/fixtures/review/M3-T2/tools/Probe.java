import org.objectweb.asm.*;
import java.lang.reflect.*;
import java.util.*;
import java.nio.file.*;

/**
 * Review M3-T2: the pinned JVM's answers to the array and narrow-type instructions, on the cases of ../cases.txt, printed one per
 * line as "<case> => <value>" or "<case> => throws <exception class>". tools/Runtime.lean prints the same lines through
 * lean/AchatesExec (the operations as the emitter will write them: the IR's checks as steps, then the operation); run.sh diffs the two.
 *
 * Each method is hand-made bytecode (ASM), so that a value javac would never let reach the instruction does (bastore of 2 into a
 * boolean[], a null typed as int[], castore without the i2c javac puts before it, a multianewarray with a zero count above a
 * negative or a huge one). Usage: java -cp asm.jar Probe.java <cases.txt>. A line "sum <op> <lo> <hi>" folds acc = acc * 31 + op(v)
 * (int, wrapping) over lo..hi and prints acc: the exhaustive check of the 16-bit and 8-bit narrowings.
 */
public class Probe {
    static ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    static MethodVisitor m(String name, String desc) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        return mv;
    }
    static void end(MethodVisitor mv) { mv.visitMaxs(0, 0); mv.visitEnd(); }
    static void ldc(MethodVisitor mv, int c) { mv.visitLdcInsn(c); }

    public static void main(String[] args) throws Exception {
        final int O = 0; // Opcodes via static import would shadow nothing; keep the names explicit
        cw.visit(Opcodes.V1_5, Opcodes.ACC_PUBLIC, "G", null, "java/lang/Object", null);
        // round trips: store v into a new one-element array of the type, load it back (the store narrows, the load widens)
        int[][] rt = { {Opcodes.T_BOOLEAN, Opcodes.BASTORE, Opcodes.BALOAD}, {Opcodes.T_BYTE, Opcodes.BASTORE, Opcodes.BALOAD},
                       {Opcodes.T_CHAR, Opcodes.CASTORE, Opcodes.CALOAD}, {Opcodes.T_SHORT, Opcodes.SASTORE, Opcodes.SALOAD},
                       {Opcodes.T_INT, Opcodes.IASTORE, Opcodes.IALOAD} };
        String[] rtn = { "zrt", "brt", "crt", "srt", "irt" };
        for (int k = 0; k < rt.length; k++) {
            MethodVisitor mv = m(rtn[k], "(I)I");
            mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, rt[k][0]); mv.visitVarInsn(Opcodes.ASTORE, 1);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(rt[k][1]);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(rt[k][2]); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // lrt(v): long[1]; a[0] = (long) v * 4294967297; return (int)(a[0] >> 32) + (int) a[0]  (the long round trip, folded to an int)
            MethodVisitor mv = m("lrt", "(I)I");
            mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); mv.visitVarInsn(Opcodes.ASTORE, 1);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2L);
            mv.visitLdcInsn(4294967297L); mv.visitInsn(Opcodes.LMUL); mv.visitInsn(Opcodes.LASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.LALOAD); mv.visitInsn(Opcodes.DUP2);
            mv.visitIntInsn(Opcodes.BIPUSH, 32); mv.visitInsn(Opcodes.LSHR); mv.visitInsn(Opcodes.L2I); mv.visitVarInsn(Opcodes.ISTORE, 2);
            mv.visitInsn(Opcodes.L2I); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        for (String[] c : new String[][] { {"i2b", "" + Opcodes.I2B}, {"i2s", "" + Opcodes.I2S}, {"i2c", "" + Opcodes.I2C} }) {
            MethodVisitor mv = m(c[0], "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Integer.parseInt(c[1])); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        for (String[] c : new String[][] { {"retB", "B"}, {"retS", "S"}, {"retC", "C"}, {"retZ", "Z"} }) { // ireturn narrows
            MethodVisitor mv = m(c[0], "(I)" + c[1]);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        for (String[] c : new String[][] { {"argB", "B"}, {"argS", "S"}, {"argC", "C"} }) { // a narrow parameter read as an int
            MethodVisitor mv = m(c[0], "(" + c[1] + ")I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // load(len, i): new int[len][i]
            MethodVisitor mv = m("load", "(II)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // store(len, i, v): a = new int[len]; a[i] = v; return a[i] + a.length
            MethodVisitor mv = m("store", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 3);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IALOAD);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // frame(len, i, j, v): a = new int[len]; a[i] = v; return a[j]   (the other elements stay 0)
            MethodVisitor mv = m("frame", "(IIII)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 4);
            mv.visitVarInsn(Opcodes.ALOAD, 4); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Opcodes.IASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 4); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // twice(len, i, v, w): a = new int[len]; a[i] = v; a[i] = w; return a[i]
            MethodVisitor mv = m("twice", "(IIII)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 4);
            mv.visitVarInsn(Opcodes.ALOAD, 4); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 4); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Opcodes.IASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 4); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // lstore(len, i, v): a = new long[len]; a[i] = (long) v * 3; return (int) a[i]
            MethodVisitor mv = m("lstore", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); mv.visitVarInsn(Opcodes.ASTORE, 3);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.I2L);
            mv.visitLdcInsn(3L); mv.visitInsn(Opcodes.LMUL); mv.visitInsn(Opcodes.LASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.LALOAD); mv.visitInsn(Opcodes.L2I); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // alen(n): new int[n].length
            MethodVisitor mv = m("alen", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // alenNull(i): ((int[]) null).length + i
            MethodVisitor mv = m("alenNull", "(I)I");
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // nullLoad(i): ((int[]) null)[i]
            MethodVisitor mv = m("nullLoad", "(I)I");
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // nullStore(i, v): ((byte[]) null)[i] = v
            MethodVisitor mv = m("nullStore", "(II)I");
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.BASTORE);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // nullRow(i): ((int[][]) null)[i]  (aaload on null), then its length
            MethodVisitor mv = m("nullRow", "(I)I");
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // newZ(n): new boolean[n][0] as an int; newC(n): new char[n][0]; newS, newB likewise; newJ(n): (int) new long[n][0]
            for (String[] c : new String[][] { {"newZ", "" + Opcodes.T_BOOLEAN, "" + Opcodes.BALOAD}, {"newB", "" + Opcodes.T_BYTE, "" + Opcodes.BALOAD},
                                               {"newC", "" + Opcodes.T_CHAR, "" + Opcodes.CALOAD}, {"newS", "" + Opcodes.T_SHORT, "" + Opcodes.SALOAD} }) {
                MethodVisitor mv = m(c[0], "(I)I");
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Integer.parseInt(c[1])); mv.visitInsn(Opcodes.ICONST_0);
                mv.visitInsn(Integer.parseInt(c[2])); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            MethodVisitor mv = m("newJ", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.LALOAD); mv.visitInsn(Opcodes.L2I); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // multiLen(a, b): new int[a][b].length
            MethodVisitor mv = m("multiLen", "(II)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2);
            mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // multiLenJ3(a, b, c): new long[a][b][c].length
            MethodVisitor mv = m("multiLenJ3", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitMultiANewArrayInsn("[[[J", 3);
            mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // multiBare(a, b), multiBareJ3(a, b, c): the same instructions as multiLen and multiLenJ3. On the JVM the instruction tests
          // its counts itself; the runtime probe calls the operation without the IR's check.newsize steps (its own contract)
            MethodVisitor mv = m("multiBare", "(II)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2);
            mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
            mv = m("multiBareJ3", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitMultiANewArrayInsn("[[[J", 3);
            mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // multiRow(a, b, i): new int[a][b][i].length
            MethodVisitor mv = m("multiRow", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2);
            mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // multiElem(a, b, i, j): new int[a][b][i][j]
            MethodVisitor mv = m("multiElem", "(IIII)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2);
            mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.AALOAD); mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // multi3(a, b, c, i, j): new int[a][b][c][i][j].length
            MethodVisitor mv = m("multi3", "(IIIII)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitMultiANewArrayInsn("[[[I", 3);
            mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Opcodes.AALOAD); mv.visitVarInsn(Opcodes.ILOAD, 4); mv.visitInsn(Opcodes.AALOAD);
            mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // zmulti(a, b, i, j): new boolean[a][b][i][j] (baload on a boolean row); cmulti: new char[a][b][i][j]; smulti; bmulti
            for (String[] c : new String[][] { {"zmulti", "[[Z", "" + Opcodes.BALOAD}, {"bmulti", "[[B", "" + Opcodes.BALOAD},
                                               {"cmulti", "[[C", "" + Opcodes.CALOAD}, {"smulti", "[[S", "" + Opcodes.SALOAD} }) {
                MethodVisitor mv = m(c[0], "(IIII)I");
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMultiANewArrayInsn(c[1], 2);
                mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.AALOAD); mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Integer.parseInt(c[2]));
                mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
        }
        { // rowNull(a, j): m = new int[a][1]; m[0] = null; return m[0][j]
            MethodVisitor mv = m("rowNull", "(II)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitMultiANewArrayInsn("[[I", 2); mv.visitVarInsn(Opcodes.ASTORE, 2);
            mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.AASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.AALOAD); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IALOAD);
            mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // rowStore(a, j, v): m = new int[a][2]; r = new int[3]; r[1] = v; m[j] = r; return m[j][1] + m[j].length
            MethodVisitor mv = m("rowStore", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_2); mv.visitMultiANewArrayInsn("[[I", 2); mv.visitVarInsn(Opcodes.ASTORE, 3);
            mv.visitInsn(Opcodes.ICONST_3); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 4);
            mv.visitVarInsn(Opcodes.ALOAD, 4); mv.visitInsn(Opcodes.ICONST_1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ALOAD, 4); mv.visitInsn(Opcodes.AASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IALOAD);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // rows(a, b, v): m = new int[a][b]; m[0][0] = v; return m[1][0] * 1000 + m[0][0]   (the rows are different objects)
            MethodVisitor mv = m("rows", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2); mv.visitVarInsn(Opcodes.ASTORE, 3);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IASTORE);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IALOAD);
            mv.visitLdcInsn(1000); mv.visitInsn(Opcodes.IMUL);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IALOAD);
            mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // isnull(i): a = i == 0 ? null : new int[1]; return a == null ? 7 : 8   (ifnull, no dereference)
            MethodVisitor mv = m("isnull", "(I)I");
            Label mk = new Label(), test = new Label(), notNull = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFNE, mk); mv.visitInsn(Opcodes.ACONST_NULL); mv.visitJumpInsn(Opcodes.GOTO, test);
            mv.visitLabel(mk); mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
            mv.visitLabel(test); mv.visitJumpInsn(Opcodes.IFNONNULL, notNull); mv.visitIntInsn(Opcodes.BIPUSH, 7); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(notNull); mv.visitIntInsn(Opcodes.BIPUSH, 8); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // zeroOuter(a, b): new int[a][b].length; zeroOuter3(a, b, c): new long[a][b][c].length   (a zero count above a huge one)
            MethodVisitor mv = m("zeroOuter", "(II)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2);
            mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
            mv = m("zeroOuter3", "(III)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitMultiANewArrayInsn("[[[J", 3);
            mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        cw.visitEnd();
        byte[] code = cw.toByteArray();
        Class<?> g = new ClassLoader() { Class<?> d() { return defineClass("G", code, 0, code.length); } }.d();
        Map<String, Method> methods = new HashMap<>();
        for (Method x : g.getMethods()) if (Modifier.isStatic(x.getModifiers())) methods.put(x.getName(), x);

        for (String line : Files.readAllLines(Paths.get(args[0]))) {
            line = line.trim();
            if (line.isEmpty() || line.startsWith("#")) continue;
            String[] cs = line.split("\\s+");
            if (cs[0].equals("sum")) {
                Method meth = methods.get(cs[1]);
                int lo = Integer.parseInt(cs[2]), hi = Integer.parseInt(cs[3]), acc = 0;
                for (long v = lo; v <= hi; v++) acc = acc * 31 + call(meth, new int[] { (int) v });
                System.out.println(line + " => " + acc);
                continue;
            }
            Method meth = methods.get(cs[0]);
            if (meth == null) { System.out.println(line + " => no such probe"); continue; }
            int[] a = new int[cs.length - 1];
            for (int i = 1; i < cs.length; i++) a[i - 1] = Integer.parseInt(cs[i]);
            String out;
            try { out = String.valueOf(call(meth, a)); }
            catch (InvocationTargetException e) { out = "throws " + e.getCause().getClass().getName(); }
            System.out.println(line + " => " + out);
        }
    }
    /** calls the probe with the ints, cast to the parameter types (a byte, short or char parameter is the int narrowed, as a caller's javac would) */
    static int call(Method meth, int[] a) throws InvocationTargetException {
        Class<?>[] pt = meth.getParameterTypes();
        Object[] args = new Object[a.length];
        for (int i = 0; i < a.length; i++) {
            if (pt[i] == byte.class) args[i] = (byte) a[i];
            else if (pt[i] == short.class) args[i] = (short) a[i];
            else if (pt[i] == char.class) args[i] = (char) a[i];
            else args[i] = a[i];
        }
        Object r;
        try { r = meth.invoke(null, args); } catch (IllegalAccessException e) { throw new RuntimeException(e); }
        if (r instanceof Boolean) return ((Boolean) r) ? 1 : 0;   // a boolean method's result, as the caller's int 1 or 0
        if (r instanceof Character) return (char) (Character) r;  // a char method's result, zero-extended by the caller
        return ((Number) r).intValue();                            // int, byte and short: the value
    }
}
