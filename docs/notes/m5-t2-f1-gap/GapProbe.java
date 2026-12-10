package achates.lift;

import achates.ir.Ir;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The architect's probe for J2's gap (docs/notes/m5-t2-f1-gap.md). It writes class files by hand, so that a
 * CONSTANT_Dynamic can name itself, and asks the pinned ASM, the lifter and the pinned JVM about each.
 * Usage: GapProbe <shape> <action> [k] [stack KiB]. Each line is a JVM of its own (J4, T2-N3).
 * Shapes: ldc-arg, ldc-ref, ldc-two, indy-arg, constvalue, annotation, unused (each a cycle), chain (k levels, acyclic),
 * dag (k levels, two arguments each naming the level below). Actions: asm (ClassReader.accept into a ClassNode with
 * EXPAND_FRAMES, the lifter's parse, on a thread of the given stack), methods (Lifter.methods), blocks
 * (Lifter.liftBlocks), jvm (define, initialize, call f), hash (asm, then hashCode of f's ldc constant), dump (write
 * the class file into -Ddump.dir, for GapCensus's own check).
 */
public final class GapProbe {
    private final ByteArrayOutputStream poolBytes = new ByteArrayOutputStream();
    private final DataOutputStream pool = new DataOutputStream(poolBytes);
    private int count = 1;
    private final Map<String, Integer> utf = new HashMap<>();
    private final List<int[]> bootstraps = new ArrayList<>();

    private int utf8(String s) throws IOException {
        Integer known = utf.get(s);
        if (known != null) { return known; }
        pool.writeByte(1); pool.writeUTF(s);
        utf.put(s, count);
        return count++;
    }
    private int entry(int tag, int a, int b) throws IOException {
        pool.writeByte(tag); pool.writeShort(a); pool.writeShort(b);
        return count++;
    }
    private int cls(String name) throws IOException {
        int u = utf8(name);
        pool.writeByte(7); pool.writeShort(u);
        return count++;
    }
    private int integer(int v) throws IOException {
        pool.writeByte(3); pool.writeInt(v);
        return count++;
    }
    private int handle() throws IOException {
        int owner = cls("java/lang/invoke/ConstantBootstraps");
        int nat = entry(12, utf8("explicitCast"),
                utf8("(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;"));
        int ref = entry(10, owner, nat);
        pool.writeByte(15); pool.writeByte(6); pool.writeShort(ref); // REF_invokeStatic
        return count++;
    }
    /** A bootstrap entry: the ref, then the arguments. Its index is its place in the table. */
    private int bootstrap(int... refAndArguments) {
        bootstraps.add(refAndArguments);
        return bootstraps.size() - 1;
    }

    static byte[] build(String shape, int k) throws IOException {
        return new GapProbe().write(shape, k);
    }

    private byte[] write(String shape, int k) throws IOException {
        int thisClass = cls("p/G");
        int superClass = cls("java/lang/Object");
        int codeName = utf8("Code");
        int bsmName = utf8("BootstrapMethods");
        int fName = utf8("f");
        int fDesc = utf8("()I");
        int mh = handle();
        int valueNat = entry(12, utf8("value"), utf8("I"));
        int zero = integer(0);
        byte[] code;
        int fieldConstant = 0;
        int annotationConstant = 0;
        int at;
        switch (shape) {
            case "ldc-arg", "indy-arg", "constvalue", "annotation", "unused" -> {
                int d = count; // the next entry is the dynamic constant; its one argument is itself
                entry(17, bootstrap(mh, d), valueNat);
                if (shape.equals("indy-arg")) {
                    int indy = entry(18, bootstrap(mh, d), entry(12, utf8("call"), utf8("()I")));
                    code = new byte[] {(byte) 0xba, (byte) (indy >> 8), (byte) indy, 0, 0, (byte) 0xac};
                } else if (shape.equals("ldc-arg")) {
                    code = ldc(d);
                } else {
                    code = new byte[] {0x03, (byte) 0xac}; // iconst_0, ireturn
                    if (shape.equals("constvalue")) { fieldConstant = d; }
                    if (shape.equals("annotation")) { annotationConstant = d; }
                }
            }
            case "ldc-ref" -> {
                int d = count; // its bootstrap method is itself
                entry(17, bootstrap(d, zero), valueNat);
                code = ldc(d);
            }
            case "ldc-two" -> {
                int a = count;
                int b = a + 1;
                entry(17, bootstrap(mh, b), valueNat);
                entry(17, bootstrap(mh, a), valueNat);
                code = ldc(a);
            }
            case "chain" -> {
                int below = zero;
                for (int i = 0; i < k; i++) { below = entry(17, bootstrap(mh, below), valueNat); }
                code = ldc(below);
            }
            case "dag" -> {
                int below = zero;
                for (int i = 0; i < k; i++) { below = entry(17, bootstrap(mh, below, below), valueNat); }
                code = ldc(below);
            }
            default -> throw new IllegalArgumentException(shape);
        }
        int constantValueName = fieldConstant != 0 ? utf8("ConstantValue") : 0;
        int fieldName = fieldConstant != 0 ? utf8("K") : 0;
        int fieldDesc = fieldConstant != 0 ? utf8("I") : 0;
        int annotationsName = annotationConstant != 0 ? utf8("RuntimeVisibleAnnotations") : 0;
        int annotationType = annotationConstant != 0 ? utf8("Lp/A;") : 0;
        int annotationElement = annotationConstant != 0 ? utf8("v") : 0;

        ByteArrayOutputStream bodyBytes = new ByteArrayOutputStream();
        DataOutputStream body = new DataOutputStream(bodyBytes);
        body.writeShort(0x21); body.writeShort(thisClass); body.writeShort(superClass); body.writeShort(0);
        if (fieldConstant != 0) {
            body.writeShort(1);
            body.writeShort(0x18); body.writeShort(fieldName); body.writeShort(fieldDesc);
            body.writeShort(1); body.writeShort(constantValueName); body.writeInt(2); body.writeShort(fieldConstant);
        } else {
            body.writeShort(0);
        }
        body.writeShort(1); // methods: public static f()I
        body.writeShort(0x09); body.writeShort(fName); body.writeShort(fDesc);
        body.writeShort(1); body.writeShort(codeName); body.writeInt(12 + code.length);
        body.writeShort(1); body.writeShort(0); body.writeInt(code.length); body.write(code);
        body.writeShort(0); body.writeShort(0);
        body.writeShort(annotationConstant != 0 ? 2 : 1); // class attributes
        int length = 2;
        for (int[] b : bootstraps) { length += 2 * (b.length + 1); }
        body.writeShort(bsmName); body.writeInt(length); body.writeShort(bootstraps.size());
        for (int[] b : bootstraps) {
            body.writeShort(b[0]); body.writeShort(b.length - 1);
            for (int i = 1; i < b.length; i++) { body.writeShort(b[i]); }
        }
        if (annotationConstant != 0) {
            body.writeShort(annotationsName); body.writeInt(11);
            body.writeShort(1); body.writeShort(annotationType); body.writeShort(1);
            body.writeShort(annotationElement); body.writeByte('I'); body.writeShort(annotationConstant);
        }
        if (count > 0xffff) { throw new IllegalArgumentException("constant pool too large: " + count); }
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        DataOutputStream file = new DataOutputStream(out);
        file.writeInt(0xcafebabe); file.writeShort(0); file.writeShort(65); file.writeShort(count);
        pool.flush(); file.write(poolBytes.toByteArray());
        body.flush(); file.write(bodyBytes.toByteArray());
        return out.toByteArray();
    }

    private static byte[] ldc(int index) {
        return new byte[] {0x13, (byte) (index >> 8), (byte) index, (byte) 0xac}; // ldc_w, ireturn
    }

    private static Object onThread(long stackBytes, java.util.concurrent.Callable<Object> work) throws Exception {
        Object[] result = new Object[1];
        Throwable[] failure = new Throwable[1];
        Thread t = new Thread(null, () -> {
            try { result[0] = work.call(); } catch (Throwable e) { failure[0] = e; }
        }, "probe", stackBytes);
        t.start();
        t.join();
        if (failure[0] != null) { return failure[0]; }
        return result[0];
    }

    private static String describe(Object outcome) {
        if (outcome instanceof Throwable e) {
            StringBuilder s = new StringBuilder(e.getClass().getName());
            if (e.getMessage() != null) { s.append(": ").append(e.getMessage()); }
            int shown = 0;
            for (StackTraceElement frame : e.getStackTrace()) {
                if (frame.getClassName().startsWith("org.objectweb.asm") && shown++ < 2) { s.append("\n  at ").append(frame); }
            }
            return s.toString();
        }
        return String.valueOf(outcome);
    }

    public static void main(String[] args) throws Exception {
        String shape = args[0];
        String action = args[1];
        int k = args.length > 2 ? Integer.parseInt(args[2]) : 0;
        long stack = args.length > 3 ? Long.parseLong(args[3]) * 1024 : 0;
        byte[] b = build(shape, k);
        System.out.println("shape=" + shape + (k > 0 ? " k=" + k : "") + " bytes=" + b.length + " action=" + action
                + (stack > 0 ? " stackKiB=" + stack / 1024 : ""));
        long start = System.nanoTime();
        Object outcome = switch (action) {
            case "asm", "hash" -> onThread(stack, () -> {
                ClassNode node = new ClassNode();
                new ClassReader(b).accept(node, ClassReader.EXPAND_FRAMES);
                if (action.equals("asm")) { return "read"; }
                long t0 = System.nanoTime();
                MethodNode f = node.methods.get(0);
                Object cst = ((LdcInsnNode) f.instructions.get(0)).cst;
                int h = ((ConstantDynamic) cst).hashCode();
                return "read; hashCode " + h + " in " + (System.nanoTime() - t0) / 1_000_000 + " ms";
            });
            case "methods" -> onThread(stack, () -> Lifter.methods(ClassPath.ofClasses(Map.of("p.G", b)), "p.G"));
            case "blocks" -> onThread(stack, () -> Lifter.liftBlocks(ClassPath.ofClasses(Map.of("p.G", b)), List.of("p.G#f()I"),
                    Ir.Compiler.assembler));
            case "jvm" -> onThread(stack, () -> {
                Class<?> c = new ClassLoader(GapProbe.class.getClassLoader()) {
                    Class<?> define() { return defineClass("p.G", b, 0, b.length); }
                }.define();
                Class.forName("p.G", true, c.getClassLoader());
                try {
                    return "loaded, initialized; f() = " + c.getMethod("f").invoke(null);
                } catch (java.lang.reflect.InvocationTargetException e) {
                    return "loaded, initialized; f() throws " + e.getCause().getClass().getName();
                }
            });
            case "dump" -> { // for GapCensus's own check: -Ddump.dir=<dir>
                java.nio.file.Files.write(java.nio.file.Path.of(System.getProperty("dump.dir"), shape + "-" + k + ".class"), b);
                yield "dumped";
            }
            default -> throw new IllegalArgumentException(action);
        };
        System.out.println("outcome=" + describe(outcome));
        System.out.println("wall ms=" + (System.nanoTime() - start) / 1_000_000);
    }
}
