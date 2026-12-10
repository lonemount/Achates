// P36's measure of the stores' layouts (architect, M5-mutdeep-f2 round 14): the code's own path functions, called, not read. Prints each
// store's entry path for one key, with the hex runs shown by their length. java -cp <install lib/*> Layout14.java <a store root>
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.file.Path;

public class Layout14 {
  static String lengths(Path root, Path entry) {
    StringBuilder sb = new StringBuilder();
    for (Path p : root.relativize(entry)) {
      String n = p.toString();
      sb.append(sb.length() == 0 ? "" : "/").append(n.matches("[0-9a-f]+") ? "<" + n.length() + " hex>" : n);
    }
    return sb.toString();
  }
  public static void main(String[] a) throws Exception {
    Path root = Path.of(a[0]);
    MemoCache m = new MemoCache(root);
    System.out.println("MemoCache.entry (CacheKey.hex): " + lengths(root, m.entry(new CacheKey().string("probe", "x"))));
    Class<?> cc = Class.forName("achates.fixture.CompileCache");
    Constructor<?> k = cc.getDeclaredConstructor(Path.class); k.setAccessible(true);
    Object c = k.newInstance(root);
    Method sha = Class.forName("achates.fixture.Compilers").getDeclaredMethod("sha256", byte[].class); sha.setAccessible(true);
    Method entry = cc.getDeclaredMethod("entry", String.class); entry.setAccessible(true);
    System.out.println("CompileCache.entry (Compilers.sha256): " + lengths(root, (Path) entry.invoke(c, (String) sha.invoke(null, (Object) new byte[] {1}))));
  }
}
