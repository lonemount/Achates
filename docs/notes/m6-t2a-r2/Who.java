import java.lang.invoke.MethodHandles;
import java.nio.file.Files;
import java.nio.file.Path;

/**
 * Probe (M6-T2a redesign r2, docs/notes/m6-t2a-r2.md, section 1): run by Forms.java in a child JVM on the application loader, as
 * `java [options] -cp <class path> Who [--inject <class file>] <name> ...`. For each name it prints where the application loader
 * defines it from and the class's MARK (a static final String that each planted class carries), or what it throws.
 * --inject first defines the class file's bytes with Lookup.defineClass, through a full-privilege lookup on
 * kotlin.jvm.internal.Ref (a class of the pinned standard library in the same package as the planted Intrinsics), as the
 * program's own code can, before anything loads the name; then it calls kotlin.UnsignedKt.uintCompare(1, 2).
 */
public class Who {
  public static void main(String[] a) throws Throwable {
    int i = 0;
    if (a[0].equals("--inject")) {
      byte[] bytes = Files.readAllBytes(Path.of(a[1]));
      Class<?> ref = Class.forName("kotlin.jvm.internal.Ref");
      Class<?> made = MethodHandles.privateLookupIn(ref, MethodHandles.lookup()).defineClass(bytes);
      System.out.print("defined " + made.getName() + " by Lookup.defineClass; ");
      Object r = Class.forName("kotlin.UnsignedKt").getMethod("uintCompare", int.class, int.class).invoke(null, 1, 2);
      System.out.print("uintCompare(1, 2) = " + r + "; ");
      i = 2;
    }
    StringBuilder b = new StringBuilder();
    for (; i < a.length; i++) b.append(a[i]).append(": ").append(where(a[i])).append(i + 1 < a.length ? "; " : "");
    System.out.println(b);
  }

  static String where(String name) {
    try {
      Class<?> c = Class.forName(name, false, ClassLoader.getSystemClassLoader());
      var cs = c.getProtectionDomain().getCodeSource();
      String from = cs == null || cs.getLocation() == null ? "no code source" : Path.of(cs.getLocation().toURI()).getFileName().toString();
      String mark;
      try { mark = String.valueOf(c.getField("MARK").get(null)); } catch (NoSuchFieldException e) { mark = "-"; }
      return "from " + from + " (" + (c.getClassLoader() == null ? "boot" : c.getClassLoader().getName()) + "), MARK " + mark;
    } catch (Throwable t) {
      return "throws " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + t.getMessage());
    }
  }
}
