// JVM facts for the review of M4-T16c, on the pinned JDK. Builds with ASM a class `R` of kind `class` (no ACC_FINAL) whose
// superclass is java/lang/Record, and `R2 extends R`, loads both with -Xverify:all, and prints what the JVM says: the
// shape of LeafRecordSuper.asm exists at run time, so docs/ownership.md section 3 must say what it is (open: neither a
// final class nor a leaf class), and section 10's first row should name it. Then the routes of section 12 with an object
// of a subclass that the source does not show as one: an anonymous subclass of a leaf class passed where the leaf class
// is declared, and a local subclass.
//   java -cp <asm>:. Facts16
import org.objectweb.asm.*;
import java.util.*;

public class Facts16 {
    static class Leaf { int v; Leaf() { } }
    static int useLeaf(Leaf l) { return l.v; }
    static byte[] record(String name, String sup, boolean withV) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, null);
        if (withV) cw.visitField(Opcodes.ACC_PUBLIC, "v", "I", null, null).visitEnd();
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", "()V", false);
        mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(1, 1); mv.visitEnd();
        for (String n : new String[]{"equals", "hashCode", "toString"}) {
            if (!sup.equals("java/lang/Record")) break;
            String d = n.equals("equals") ? "(Ljava/lang/Object;)Z" : n.equals("hashCode") ? "()I" : "()Ljava/lang/String;";
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, n, d, null, null); mv.visitCode();
            if (n.equals("toString")) { mv.visitLdcInsn(name); mv.visitInsn(Opcodes.ARETURN); } else { mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN); }
            mv.visitMaxs(1, 2); mv.visitEnd();
        }
        cw.visitEnd(); return cw.toByteArray();
    }
    public static void main(String[] args) throws Exception {
        Map<String, byte[]> bytes = new HashMap<>();
        bytes.put("R", record("R", "java/lang/Record", true));
        bytes.put("R2", record("R2", "R", false));
        ClassLoader ld = new ClassLoader(Facts16.class.getClassLoader()) {
            @Override protected Class<?> findClass(String n) throws ClassNotFoundException {
                byte[] b = bytes.get(n); if (b == null) throw new ClassNotFoundException(n); return defineClass(n, b, 0, b.length);
            }
        };
        Class<?> r = ld.loadClass("R"); Object o = r.getConstructor().newInstance();
        System.out.println("1. R (kind class, super java/lang/Record) loads: isRecord=" + r.isRecord() + " final=" + java.lang.reflect.Modifier.isFinal(r.getModifiers()) + " super=" + r.getSuperclass().getName() + " v=" + r.getField("v").get(o));
        Object o2 = ld.loadClass("R2").getConstructor().newInstance();
        System.out.println("2. R2 extends R loads: instanceof R=" + r.isInstance(o2) + " (a non-final subclass of Record can be extended in turn)");
        Leaf anon = new Leaf() { int w = 5; };
        System.out.println("3. useLeaf(new Leaf() {}) = " + useLeaf(anon) + " class=" + anon.getClass().getName() + " (an anonymous subclass's object where the leaf class is declared; javac writes its class with kind class)");
        class L2 extends Leaf { }
        Leaf loc = new L2();
        System.out.println("4. useLeaf(new L2()) = " + useLeaf(loc) + " class=" + loc.getClass().getName() + " (a local subclass: a class file on the class path, so a record names Leaf as its super)");
    }
}
