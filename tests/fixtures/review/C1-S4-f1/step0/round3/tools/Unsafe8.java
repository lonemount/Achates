import java.lang.invoke.MethodHandles;
import java.lang.reflect.Method;
import java.util.Arrays;
public final class Unsafe8 {
  public static void main(String[] a) throws Exception {
    // Route 8: is there any Unsafe.defineClass that lets an unnamed-module fixture pick the boot/platform loader?
    for (String cn : new String[]{"sun.misc.Unsafe","jdk.internal.misc.Unsafe"}) {
      try {
        Class<?> u = Class.forName(cn);
        long def = Arrays.stream(u.getDeclaredMethods()).filter(m -> m.getName().equals("defineClass")).count();
        System.out.println(cn + ": reachable; defineClass methods = " + def
          + " -> " + Arrays.stream(u.getDeclaredMethods()).filter(m->m.getName().contains("define")).map(Method::getName).distinct().toList());
      } catch (Throwable e) { System.out.println(cn + ": " + e.getClass().getSimpleName() + " " + e.getMessage()); }
    }
    // Can the unnamed module even obtain jdk.internal.misc.Unsafe?
    try {
      Class<?> u = Class.forName("jdk.internal.misc.Unsafe");
      Method m = u.getDeclaredMethod("getUnsafe");
      m.setAccessible(true);
      System.out.println("jdk.internal.misc.Unsafe.getUnsafe() setAccessible ok, instance=" + m.invoke(null));
    } catch (Throwable e) { System.out.println("jdk.internal.misc.Unsafe.getUnsafe: refused " + e.getClass().getSimpleName() + " " + e.getMessage()); }
    // defineHiddenClass name shape (route 3): confirm the name is not a plain owner.
    MethodHandles.Lookup l = MethodHandles.lookup();
    org.objectweb.asm.ClassWriter cw = new org.objectweb.asm.ClassWriter(0);
    cw.visit(org.objectweb.asm.Opcodes.V17, org.objectweb.asm.Opcodes.ACC_PUBLIC, "Hidden8", null, "java/lang/Object", null);
    cw.visitEnd();
    Class<?> h = l.defineHiddenClass(cw.toByteArray(), false).lookupClass();
    System.out.println("hidden class name = " + h.getName() + " (not resolvable as a plain owner)");
  }
}
