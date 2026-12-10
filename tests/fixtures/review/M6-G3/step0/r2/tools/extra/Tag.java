package review;
import java.io.ByteArrayOutputStream;
import java.util.List;
/** HotSpot on a CONSTANT_Module (tag 19) in a class that is not a module descriptor, at 52 and 53, with and without a Module attribute naming it. */
public class Tag {
  public static void main(String[] a) {
    for (int major : new int[] {52, 53, 61}) for (boolean attr : new boolean[] {false, true}) {
      Raw2 r = new Raw2();
      int mod = r.module("m");
      if (attr) { ByteArrayOutputStream m = new ByteArrayOutputStream(); for (int v : new int[] {mod, 0, 0, 0, 0, 0, 0, 0}) Raw2.u2(m, v); r.attributes.add(r.attr("Module", m.toByteArray())); }
      byte[] b = r.build(major, 0, 0x21, "p/T" + major + attr, "java/lang/Object");
      try {
        new ClassLoader(ClassLoader.getPlatformClassLoader()) { Class<?> d() { return defineClass("p.T" + major + attr, b, 0, b.length); } }.d().getDeclaredMethods();
        System.out.println(major + (attr ? " with Module attribute" : " tag 19 unused") + ": defined");
      } catch (Throwable t) { System.out.println(major + (attr ? " with Module attribute" : " tag 19 unused") + ": " + t); }
    }
  }
}
