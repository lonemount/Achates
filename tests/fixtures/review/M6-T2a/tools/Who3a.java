import java.nio.file.Files;
import java.nio.file.Path;

/**
 * Reviewer probe for M6-T2a, step 0, round 3: run by tools/Forms3a.java in a child JVM on the application loader, as
 * {@code java [options] -cp <class path> Who3a [--index] <name> ...}. For each name it prints where the application loader defines
 * it from (the code source's file name and the loader's name) and the class's MARK (a static final String that each planted class
 * carries), or what it throws. With {@code --index} it first says what the lifter's class-path index makes of an empty element
 * ({@code Path.of("")}, which the harness's WorkerMain makes of an empty element of a class-path string; the CLI refuses one
 * since C2-T4a and never hands it on), read from the
 * child's working directory: the index's classes and {@code achates.lift.ClassPath} must be on the child's class path then.
 */
public class Who3a {
  public static void main(String[] a) throws Throwable {
    int i = 0;
    if (a.length > 0 && a[0].equals("--index")) {
      Path empty = Path.of("");
      StringBuilder b = new StringBuilder("Path.of(\"\"): exists " + Files.exists(empty) + ", isDirectory " + Files.isDirectory(empty) + "; index over [\"\"]: ");
      try {
        var cp = achates.lift.ClassPath.of(java.util.List.of(empty));
        b.append("enumerates ").append(cp.classes()).append("; find ").append(a[1]).append(": ").append(cp.find(a[1]).isPresent() ? "found" : "none");
      } catch (Throwable t) {
        b.append("throws ").append(t.getClass().getSimpleName()).append(": ").append(t.getMessage());
      }
      System.out.print(b + "; ");
      i = 1;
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
