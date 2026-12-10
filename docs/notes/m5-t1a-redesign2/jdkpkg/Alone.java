import java.nio.file.*;
public class Alone extends ClassLoader {
  final String d; final byte[] b;
  Alone(String d, byte[] b) { super("alone", ClassLoader.getPlatformClassLoader()); this.d = d; this.b = b; }
  protected Class<?> findClass(String n) throws ClassNotFoundException { if (!n.equals(d)) throw new ClassNotFoundException(n); return defineClass(n, b, 0, b.length); }
  public static void main(String[] a) throws Throwable {
    byte[] b = Files.readAllBytes(Path.of("cp/javax/sql/Tbl.class"));
    try { Class<?> k = Class.forName("javax.sql.Tbl", true, new Alone("javax.sql.Tbl", b)); System.out.println("D alone: defined and initialized, T.length = " + ((int[]) k.getField("T").get(null)).length + ", module " + k.getModule()); }
    catch (Throwable e) { System.out.println("D alone: " + e); }
  }
}
