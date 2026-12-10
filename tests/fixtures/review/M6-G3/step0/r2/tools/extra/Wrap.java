import java.lang.invoke.*;
import java.util.*;
import org.objectweb.asm.*;
/** Does HotSpot wrap a loader's RuntimeException (or a CNFE with a cause) in a LinkageError, at define (super) and at link (verifier)? */
public class Wrap {
  static byte[] cls(String name, String sup, int version, boolean verifyLoad) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
    mv.visitCode(); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, 0); mv.visitEnd();
    if (verifyLoad) { // g(Lp/D;)Lp/E; { return d; } : the verifier must load D and E to check D <: E (E is defined, D is the failing one)
      mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "g", "(Lp/D;)Lp/E;", null, null);
      mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ARETURN); mv.visitMaxs(1, 1); mv.visitEnd();
    }
    cw.visitEnd(); return cw.toByteArray();
  }
  static final class L extends ClassLoader {
    final Map<String, byte[]> m; final String bad; final RuntimeException rte; final boolean cnfeWithCause;
    L(Map<String, byte[]> m, String bad, boolean cnfeWithCause) { super(ClassLoader.getPlatformClassLoader()); this.m = m; this.bad = bad; this.rte = new IllegalStateException("the reader failed during a link"); this.cnfeWithCause = cnfeWithCause; }
    @Override protected Class<?> loadClass(String n, boolean r) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(n)) {
        Class<?> c = findLoadedClass(n); if (c != null) return c;
        if (n.equals(bad)) { if (cnfeWithCause) throw new ClassNotFoundException(n, rte); throw rte; }
        byte[] b = m.get(n); if (b == null) return getParent().loadClass(n);
        return defineClass(n, b, 0, b.length);
      }
    }
  }
  static void chain(String what, Throwable t) {
    StringBuilder s = new StringBuilder(what + ": ");
    Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
    for (Throwable x = t; x != null && seen.add(x); x = x.getCause()) s.append(x.getClass().getSimpleName()).append("(").append(x.getMessage()).append(") <- ");
    System.out.println(s);
  }
  public static void main(String[] a) {
    for (boolean cnfe : new boolean[] {false, true}) {
      String k = cnfe ? "CNFE(cause ISE)" : "ISE";
      // 1. define: A extends B, loadClass(B) fails
      try { Class.forName("p.A", false, new L(Map.of("p.A", cls("p/A", "p/B", 52, false)), "p.B", cnfe)); System.out.println("define: no failure"); }
      catch (Throwable t) { chain("define, super's loadClass throws " + k, t); }
      // 2. link: C's verifier loads D (fails)
      try {
        L l = new L(Map.of("p.C", cls("p/C", "java/lang/Object", 52, true), "p.E", cls("p/E", "java/lang/Object", 52, false)), "p.D", cnfe);
        Class<?> c = Class.forName("p.C", false, l);
        MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findStatic(c, "achates;link", MethodType.methodType(void.class));
        System.out.println("link: no failure");
      } catch (Throwable t) { chain("link (findStatic), verifier's loadClass throws " + k, t); }
      try {
        L l = new L(Map.of("p.C", cls("p/C", "java/lang/Object", 49, true), "p.E", cls("p/E", "java/lang/Object", 49, false)), "p.D", cnfe);
        Class<?> c = Class.forName("p.C", false, l);
        MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findStatic(c, "achates;link", MethodType.methodType(void.class));
        System.out.println("link 49: no failure");
      } catch (Throwable t) { chain("link at 49 (old verifier), loadClass throws " + k, t); }
    }
  }
}
