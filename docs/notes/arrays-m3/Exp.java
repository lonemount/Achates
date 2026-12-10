import org.objectweb.asm.*;
import java.lang.reflect.*;
import java.util.*;

import static org.objectweb.asm.Opcodes.*;

/** The facts of JVMS 6.5 that lean/AchatesExec/Java/Array.lean models, asked of the pinned JVM with hand-made bytecode. */
public class Exp {
    static ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    static MethodVisitor m(String name, String desc) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        return mv;
    }
    static void end(MethodVisitor mv) { mv.visitMaxs(0, 0); mv.visitEnd(); }

    /** store v at [0] of a new array of the type (newarray atype), load it back with the load opcode */
    static void roundTrip(String name, int atype, int store, int load) {
        MethodVisitor mv = m(name, "(I)I");
        mv.visitInsn(ICONST_1); mv.visitIntInsn(NEWARRAY, atype); mv.visitInsn(DUP);
        mv.visitInsn(ICONST_0); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(store);
        mv.visitInsn(ICONST_0); mv.visitInsn(load); mv.visitInsn(IRETURN); end(mv);
    }
    static void conv(String name, int op) {
        MethodVisitor mv = m(name, "(I)I");
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(op); mv.visitInsn(IRETURN); end(mv);
    }
    static void ret(String name, String retDesc) {
        MethodVisitor mv = m(name, "(I)" + retDesc);
        mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN); end(mv);
    }

    public static void main(String[] a) throws Exception {
        cw.visit(V1_5, ACC_PUBLIC, "G", null, "java/lang/Object", null);
        roundTrip("zrt", T_BOOLEAN, BASTORE, BALOAD);
        roundTrip("brt", T_BYTE, BASTORE, BALOAD);
        roundTrip("crt", T_CHAR, CASTORE, CALOAD);
        roundTrip("srt", T_SHORT, SASTORE, SALOAD);
        roundTrip("irt", T_INT, IASTORE, IALOAD);
        conv("i2b", I2B); conv("i2s", I2S); conv("i2c", I2C);
        ret("retB", "B"); ret("retS", "S"); ret("retC", "C"); ret("retZ", "Z");
        { // npeLoad(i): null int[] [i]
            MethodVisitor mv = m("npeLoad", "(I)I");
            mv.visitInsn(ACONST_NULL); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IALOAD); mv.visitInsn(IRETURN); end(mv);
        }
        { // npeStore(i): null int[] [i] = 1
            MethodVisitor mv = m("npeStore", "(I)I");
            mv.visitInsn(ACONST_NULL); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(IASTORE);
            mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); end(mv);
        }
        { // alenNull
            MethodVisitor mv = m("alenNull", "()I");
            mv.visitInsn(ACONST_NULL); mv.visitInsn(ARRAYLENGTH); mv.visitInsn(IRETURN); end(mv);
        }
        { // oobLoad(len, i)
            MethodVisitor mv = m("oobLoad", "(II)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitVarInsn(ILOAD, 1); mv.visitInsn(IALOAD); mv.visitInsn(IRETURN); end(mv);
        }
        { // oobStore(len, i)
            MethodVisitor mv = m("oobStore", "(II)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitVarInsn(ILOAD, 1); mv.visitInsn(ICONST_1); mv.visitInsn(IASTORE);
            mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); end(mv);
        }
        { // newLen(n): length of new int[n]
            MethodVisitor mv = m("newLen", "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitInsn(ARRAYLENGTH); mv.visitInsn(IRETURN); end(mv);
        }
        { // multiLen(a,b): length of new int[a][b]
            MethodVisitor mv = m("multiLen", "(II)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2); mv.visitInsn(ARRAYLENGTH); mv.visitInsn(IRETURN); end(mv);
        }
        { // multiRow(a,b): length of new int[a][b][0]
            MethodVisitor mv = m("multiRow", "(II)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2);
            mv.visitInsn(ICONST_0); mv.visitInsn(AALOAD); mv.visitInsn(ARRAYLENGTH); mv.visitInsn(IRETURN); end(mv);
        }
        { // multi3(a,b,c): length of new int[a][b][c]'s [0][0]
            MethodVisitor mv = m("multi3", "(III)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitVarInsn(ILOAD, 2); mv.visitMultiANewArrayInsn("[[[I", 3);
            mv.visitInsn(ICONST_0); mv.visitInsn(AALOAD); mv.visitInsn(ICONST_0); mv.visitInsn(AALOAD); mv.visitInsn(ARRAYLENGTH); mv.visitInsn(IRETURN); end(mv);
        }
        { // rowsDistinct(a,b): are rows 0 and 1 of new int[a][b] the same object? 1 when distinct
            MethodVisitor mv = m("rowsDistinct", "(II)I");
            Label same = new Label(), done = new Label();
            mv.visitVarInsn(ILOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitMultiANewArrayInsn("[[I", 2); mv.visitInsn(DUP); mv.visitVarInsn(ASTORE, 2);
            mv.visitInsn(ICONST_0); mv.visitInsn(AALOAD); mv.visitVarInsn(ALOAD, 2); mv.visitInsn(ICONST_1); mv.visitInsn(AALOAD);
            mv.visitJumpInsn(IF_ACMPEQ, same); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
            mv.visitLabel(same); mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); end(mv);
        }
        cw.visitEnd();
        byte[] code = cw.toByteArray();
        Class<?> c = new ClassLoader() { Class<?> d() { return defineClass("G", code, 0, code.length); } }.d();

        String[][] cases = {
            {"zrt", "0"}, {"zrt", "1"}, {"zrt", "2"}, {"zrt", "3"}, {"zrt", "-1"}, {"zrt", "-2147483648"},
            {"brt", "127"}, {"brt", "128"}, {"brt", "255"}, {"brt", "256"}, {"brt", "-129"}, {"brt", "305419905"},
            {"crt", "65535"}, {"crt", "65536"}, {"crt", "-1"}, {"crt", "74565"},
            {"srt", "32767"}, {"srt", "32768"}, {"srt", "65537"}, {"srt", "-32769"},
            {"irt", "-7"},
            {"i2b", "127"}, {"i2b", "128"}, {"i2b", "-129"}, {"i2b", "2147483647"}, {"i2b", "-2147483648"},
            {"i2s", "32768"}, {"i2s", "65535"}, {"i2s", "-32769"},
            {"i2c", "-1"}, {"i2c", "65536"}, {"i2c", "-32768"},
            {"retB", "200"}, {"retB", "-129"}, {"retS", "40000"}, {"retC", "-1"}, {"retC", "70000"}, {"retZ", "2"}, {"retZ", "3"}, {"retZ", "-1"},
            {"npeLoad", "0"}, {"npeLoad", "-1"}, {"npeLoad", "2147483647"}, {"npeStore", "-1"}, {"npeStore", "5"}, {"alenNull"},
            {"oobLoad", "2", "-1"}, {"oobLoad", "2", "2"}, {"oobLoad", "2", "1"}, {"oobLoad", "0", "0"},
            {"oobLoad", "2", "2147483647"}, {"oobLoad", "2", "-2147483648"},
            {"oobStore", "2", "-1"}, {"oobStore", "2", "2"}, {"oobStore", "2", "1"},
            {"newLen", "-1"}, {"newLen", "-2147483648"}, {"newLen", "0"}, {"newLen", "3"},
            {"multiLen", "2", "3"}, {"multiLen", "0", "3"}, {"multiLen", "0", "-1"}, {"multiLen", "-1", "0"}, {"multiLen", "2", "-1"}, {"multiLen", "-1", "-1"},
            {"multiRow", "2", "3"}, {"multiRow", "2", "0"}, {"multiRow", "1", "-1"},
            {"multi3", "2", "1", "2"}, {"multi3", "0", "1", "-1"}, {"multi3", "2", "3", "-1"}, {"multi3", "1", "0", "-1"},
            {"rowsDistinct", "2", "3"},
        };
        for (String[] cs : cases) {
            Method meth = null;
            for (Method x : c.getMethods()) if (x.getName().equals(cs[0])) meth = x;
            Object[] args = new Object[cs.length - 1];
            for (int i = 1; i < cs.length; i++) args[i - 1] = Integer.parseInt(cs[i]);
            String out;
            try { out = String.valueOf(meth.invoke(null, args)); }
            catch (InvocationTargetException e) { out = "throws " + e.getCause().getClass().getName(); }
            System.out.println(String.join(" ", cs) + " => " + out);
        }
    }
}
