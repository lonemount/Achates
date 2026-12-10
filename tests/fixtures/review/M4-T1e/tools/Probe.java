import org.objectweb.asm.*;
import java.lang.reflect.*;
import java.util.*;
import java.nio.file.*;
import java.net.*;

/**
 * Review M4-T1e: the pinned JVM's answers to `getfield` and `putfield` (and to a `throw` of an application exception class), on the
 * cases of ../cases.txt, printed one per line as "<case> => <value>", "<case> => throws <exception class>" or "<case> => <text>".
 * tools/Runtime.lean prints the same lines through lean/AchatesExec (the ten field operations as the emitter will write them, with
 * the IR's check.nonnull as a step, and `JExn.sub` for an application class); run.sh diffs the two.
 *
 * Each method is hand-made bytecode (ASM), so that a value javac would never let reach the instruction does: javac writes an i2b,
 * i2s or i2c before a store into a narrow field, so no compiler's output shows what `putfield` itself narrows. The class with the
 * fields is assembled once for each class-file major version 49, 50, 52 and 65 (X49 … X65: the JVMS names the narrowing of a
 * `boolean` field only, so the question is whether the pinned HotSpot keeps the low bits of a byte, short or char field at every
 * version, in every execution mode), with straight-line round trips; the other probes live in X65 with computed frames.
 *
 * Usage: java -cp asm.jar:. Probe <cases.txt> [<directory of the assembled fixture FieldOps.asm>]. A line "sum <op> <lo> <hi>" folds
 * acc = acc * 31 + op(v) (int, wrapping) over lo..hi and prints acc; "chain <class>" prints the class's superclass chain by
 * Class.getSuperclass(); "encode <class>" prints what a runner writes for a throw of that class name by docs/value-format.md
 * section 7; "fx <method> <ints>" calls review.FieldOps.<method> of the assembled fixture (the second argument).
 */
public class Probe {
    static final String[][] FIELDS = { {"fZ", "Z"}, {"fB", "B"}, {"fS", "S"}, {"fC", "C"}, {"fI", "I"}, {"fJ", "J"}, {"fA", "[I"}, {"fO", "LY;"} };

    static MethodVisitor m(ClassWriter cw, String name, String desc) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        return mv;
    }
    static void end(MethodVisitor mv) { mv.visitMaxs(0, 0); mv.visitEnd(); }
    static void ctor(ClassWriter cw, String superName, boolean withString) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", withString ? "(Ljava/lang/String;)V" : "()V", null, null);
        mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0);
        if (withString) mv.visitVarInsn(Opcodes.ALOAD, 1);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, superName, "<init>", withString ? "(Ljava/lang/String;)V" : "()V", false);
        mv.visitInsn(Opcodes.RETURN); end(mv);
    }
    static void newObj(MethodVisitor mv, String cls, int slot) {
        mv.visitTypeInsn(Opcodes.NEW, cls); mv.visitInsn(Opcodes.DUP); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, cls, "<init>", "()V", false);
        mv.visitVarInsn(Opcodes.ASTORE, slot);
    }

    /** The class `name` at the class-file version, with the fields and the straight-line round trips rtZ … rtJ (I)I. */
    static byte[] fieldClass(String name, int version) {
        ClassWriter cw = new ClassWriter(version >= Opcodes.V1_6 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS);
        cw.visit(version, Opcodes.ACC_PUBLIC, name, null, "java/lang/Object", null);
        for (String[] f : FIELDS) cw.visitField(Opcodes.ACC_PUBLIC, f[0], f[1], null, null).visitEnd();
        ctor(cw, "java/lang/Object", false);
        for (String k : new String[] { "Z", "B", "S", "C", "I" }) {
            // rt<K>(v): X x = new X(); x.f<K> = v; return x.f<K>   (the int goes in as it is; the read comes out as an int)
            MethodVisitor mv = m(cw, "rt" + k, "(I)I");
            newObj(mv, name, 1);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "f" + k, k);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "f" + k, k); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        { // rtJ(v): x.fJ = (long) v * 4294967297; return (int)(x.fJ >> 32) + (int) x.fJ   (the long round trip, folded to an int)
            MethodVisitor mv = m(cw, "rtJ", "(I)I");
            newObj(mv, name, 1);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2L); mv.visitLdcInsn(4294967297L); mv.visitInsn(Opcodes.LMUL);
            mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fJ", "J");
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fJ", "J"); mv.visitInsn(Opcodes.DUP2);
            mv.visitIntInsn(Opcodes.BIPUSH, 32); mv.visitInsn(Opcodes.LSHR); mv.visitInsn(Opcodes.L2I); mv.visitVarInsn(Opcodes.ISTORE, 2);
            mv.visitInsn(Opcodes.L2I); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN); end(mv);
        }
        if (name.equals("X65")) {
            { // fresh(): x = new X(); x.fI + x.fB + x.fZ + x.fS + x.fC + (int) x.fJ + (x.fA == null ? 100 : 0) + (x.fO == null ? 1000 : 0)
                MethodVisitor mv = m(cw, "fresh", "()I");
                newObj(mv, name, 0);
                boolean first = true;
                for (String[] f : new String[][] { {"fI", "I"}, {"fB", "B"}, {"fZ", "Z"}, {"fS", "S"}, {"fC", "C"} }) {
                    mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, name, f[0], f[1]);
                    if (!first) mv.visitInsn(Opcodes.IADD);
                    first = false;
                }
                mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fJ", "J"); mv.visitInsn(Opcodes.L2I); mv.visitInsn(Opcodes.IADD);
                for (String[] f : new String[][] { {"fA", "[I", "100"}, {"fO", "LY;", "1000"} }) {
                    Label nn = new Label(), done = new Label();
                    mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, name, f[0], f[1]); mv.visitJumpInsn(Opcodes.IFNONNULL, nn);
                    mv.visitLdcInsn(Integer.parseInt(f[2])); mv.visitJumpInsn(Opcodes.GOTO, done);
                    mv.visitLabel(nn); mv.visitInsn(Opcodes.ICONST_0); mv.visitLabel(done); mv.visitInsn(Opcodes.IADD);
                }
                mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // frame(v): x.fI = v; x.fB = v + 1; x.fC = v + 2; return x.fI + x.fB * 3 + x.fC * 5   (a store leaves the other fields alone)
                MethodVisitor mv = m(cw, "frame", "(I)I");
                newObj(mv, name, 1);
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fI", "I");
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IADD); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fB", "B");
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_2); mv.visitInsn(Opcodes.IADD); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fC", "C");
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fI", "I");
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fB", "B"); mv.visitInsn(Opcodes.ICONST_3); mv.visitInsn(Opcodes.IMUL); mv.visitInsn(Opcodes.IADD);
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fC", "C"); mv.visitInsn(Opcodes.ICONST_5); mv.visitInsn(Opcodes.IMUL); mv.visitInsn(Opcodes.IADD);
                mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // twice(v, w): x.fB = v; x.fB = w; return x.fB
                MethodVisitor mv = m(cw, "twice", "(II)I");
                newObj(mv, name, 2);
                mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fB", "B");
                mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fB", "B");
                mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fB", "B"); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // getNull(): X x = null; return x.fI
                MethodVisitor mv = m(cw, "getNull", "()I");
                mv.visitInsn(Opcodes.ACONST_NULL); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fI", "I"); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // putNull(v): X x = null; x.fB = v; return 0
                MethodVisitor mv = m(cw, "putNull", "(I)I");
                mv.visitInsn(Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fB", "B");
                mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // putOrder(v): X x = null; x.fI = 1 / v; return 0   (the value is evaluated before the receiver is tested)
                MethodVisitor mv = m(cw, "putOrder", "(I)I");
                mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ICONST_1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IDIV);
                mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fI", "I"); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // arrField(v): x.fA = new int[1]; x.fA[0] = v; return x.fA[0]
                MethodVisitor mv = m(cw, "arrField", "(I)I");
                newObj(mv, name, 1);
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fA", "[I");
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fA", "[I"); mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IASTORE);
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fA", "[I"); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // arrNull(): x = new X(); return x.fA[0]   (a new object's array field is null)
                MethodVisitor mv = m(cw, "arrNull", "()I");
                newObj(mv, name, 0);
                mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fA", "[I"); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // nested(v): x.fO = new Y(); x.fO.fB = v; return x.fO.fB
                MethodVisitor mv = m(cw, "nested", "(I)I");
                newObj(mv, name, 1);
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitTypeInsn(Opcodes.NEW, "Y"); mv.visitInsn(Opcodes.DUP); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "Y", "<init>", "()V", false);
                mv.visitFieldInsn(Opcodes.PUTFIELD, name, "fO", "LY;");
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fO", "LY;"); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitFieldInsn(Opcodes.PUTFIELD, "Y", "fB", "B");
                mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fO", "LY;"); mv.visitFieldInsn(Opcodes.GETFIELD, "Y", "fB", "B"); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // nestedNull(): x = new X(); return x.fO.fB   (a new object's class-typed field is null)
                MethodVisitor mv = m(cw, "nestedNull", "()I");
                newObj(mv, name, 0);
                mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, name, "fO", "LY;"); mv.visitFieldInsn(Opcodes.GETFIELD, "Y", "fB", "B"); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
            { // throwApp(k): 0: throw new p.A$MyExn(); 1: throw new p.A$1("m"); 2: throw new p.E(); 3: throw new p.F("x"); else k
                MethodVisitor mv = m(cw, "throwApp", "(I)I");
                Label[] ls = { new Label(), new Label(), new Label(), new Label() }; Label dflt = new Label();
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitTableSwitchInsn(0, 3, dflt, ls);
                String[][] ex = { {"p/A$MyExn", null}, {"p/A$1", "m"}, {"p/E", null}, {"p/F", "x"} };
                for (int i = 0; i < 4; i++) {
                    mv.visitLabel(ls[i]); mv.visitTypeInsn(Opcodes.NEW, ex[i][0]); mv.visitInsn(Opcodes.DUP);
                    if (ex[i][1] != null) { mv.visitLdcInsn(ex[i][1]); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, ex[i][0], "<init>", "(Ljava/lang/String;)V", false); }
                    else mv.visitMethodInsn(Opcodes.INVOKESPECIAL, ex[i][0], "<init>", "()V", false);
                    mv.visitInsn(Opcodes.ATHROW);
                }
                mv.visitLabel(dflt); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); end(mv);
            }
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] simpleClass(String name, String superName, boolean withField, boolean ctorString) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, name, null, superName, null);
        if (withField) cw.visitField(Opcodes.ACC_PUBLIC, "fB", "B", null, null).visitEnd();
        ctor(cw, superName, false);
        if (ctorString) ctor(cw, superName, true);
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** What a runner writes for a throw of the class, by docs/value-format.md section 7 (a second reading of the text). */
    static String encode(String cls) {
        boolean ok = true;
        for (String seg : cls.split("\\.", -1)) {
            if (seg.isEmpty()) { ok = false; break; }
            char c0 = seg.charAt(0);
            if (!(Character.isLetter(c0) && c0 < 128 || c0 == '_' || c0 == '$')) { ok = false; break; }
            for (char c : seg.toCharArray()) if (!(c < 128 && (Character.isLetterOrDigit(c) || c == '_' || c == '$'))) { ok = false; break; }
        }
        return ok ? "{\"throw\":\"" + cls + "\"}" : "{\"fail\":\"bad-class-name\"}";
    }

    public static void main(String[] args) throws Exception {
        Map<String, byte[]> classes = new HashMap<>();
        classes.put("X49", fieldClass("X49", Opcodes.V1_5));
        classes.put("X50", fieldClass("X50", Opcodes.V1_6));
        classes.put("X52", fieldClass("X52", Opcodes.V1_8));
        classes.put("X65", fieldClass("X65", Opcodes.V21));
        classes.put("Y", simpleClass("Y", "java/lang/Object", true, false));
        classes.put("p.A$MyExn", simpleClass("p/A$MyExn", "java/lang/RuntimeException", false, true));
        classes.put("p.A$1", simpleClass("p/A$1", "p/A$MyExn", false, true));
        classes.put("p.E", simpleClass("p/E", "java/lang/Exception", false, false));
        classes.put("p.F", simpleClass("p/F", "java/lang/IllegalStateException", false, true));
        ClassLoader loader = new ClassLoader(Probe.class.getClassLoader()) {
            protected Class<?> findClass(String n) throws ClassNotFoundException {
                byte[] b = classes.get(n);
                if (b == null) throw new ClassNotFoundException(n);
                return defineClass(n, b, 0, b.length);
            }
        };
        Map<String, Method> methods = new HashMap<>();
        for (String x : new String[] { "X49", "X50", "X52", "X65" }) {
            Class<?> c = loader.loadClass(x);
            for (Method me : c.getMethods()) if (Modifier.isStatic(me.getModifiers())) methods.put(me.getName() + (x.equals("X65") ? "" : x.substring(1)), me);
        }
        for (String alias : new String[] { "getNull", "putNull", "putOrder" }) methods.put(alias + "Bare", methods.get(alias));
        Map<String, Method> fx = new HashMap<>();
        if (args.length > 1) {   // the assembled fixture, loaded with the JVM's verification (the classes of the listing's output directory)
            URLClassLoader fl = new URLClassLoader(new URL[] { Paths.get(args[1]).toUri().toURL() }, Probe.class.getClassLoader());
            Class<?> c = Class.forName("review.FieldOps", true, fl);
            for (Method me : c.getMethods()) if (Modifier.isStatic(me.getModifiers())) fx.put(me.getName(), me);
        }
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
            if (cs[0].equals("chain")) {
                StringBuilder sb = new StringBuilder();
                for (Class<?> c = loader.loadClass(cs[1]); c != null; c = c.getSuperclass()) sb.append(sb.length() == 0 ? "" : " <- ").append(c.getName());
                System.out.println(line + " => " + sb);
                continue;
            }
            if (cs[0].equals("encode")) { System.out.println(line + " => " + encode(cs[1])); continue; }
            Method meth; int from;
            if (cs[0].equals("fx")) { meth = fx.get(cs[1]); from = 2; } else { meth = methods.get(cs[0]); from = 1; }
            if (meth == null) { System.out.println(line + " => no such probe"); continue; }
            int[] a = new int[cs.length - from];
            for (int i = from; i < cs.length; i++) a[i - from] = Integer.parseInt(cs[i]);
            String out;
            try { out = String.valueOf(call(meth, a)); }
            catch (InvocationTargetException e) { out = "throws " + e.getCause().getClass().getName(); }
            System.out.println(line + " => " + out);
        }
    }
    static int call(Method meth, int[] a) throws InvocationTargetException {
        Object[] args = new Object[a.length];
        for (int i = 0; i < a.length; i++) args[i] = a[i];
        Object r;
        try { r = meth.invoke(null, args); } catch (IllegalAccessException e) { throw new RuntimeException(e); }
        if (r instanceof Boolean) return ((Boolean) r) ? 1 : 0;
        if (r instanceof Character) return (char) (Character) r;
        return ((Number) r).intValue();
    }
}
