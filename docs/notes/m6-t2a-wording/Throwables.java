import java.net.*; import java.util.*; import java.util.zip.*; import java.lang.reflect.*;
public class Throwables {
  public static void main(String[] a) throws Exception {
    URLClassLoader l = new URLClassLoader(new URL[]{new java.io.File(a[0]).toURI().toURL()}, ClassLoader.getPlatformClassLoader());
    List<String> names = new ArrayList<>();
    try (ZipFile z = new ZipFile(a[0])) { for (Enumeration<? extends ZipEntry> e = z.entries(); e.hasMoreElements();) { String n = e.nextElement().getName();
      if (n.endsWith(".class") && !n.startsWith("META-INF/")) names.add(n.substring(0, n.length()-6).replace('/', '.')); } }
    Collections.sort(names); int t = 0, c = 0, failed = 0;
    for (String n : names) { Class<?> k; try { k = Class.forName(n, false, l); } catch (Throwable x) { failed++; System.out.println("load-failed " + n + " " + x); continue; }
      if (!Throwable.class.isAssignableFrom(k)) continue; t++;
      StringBuilder sb = new StringBuilder();
      for (Constructor<?> ctor : k.getDeclaredConstructors()) { Class<?>[] p = ctor.getParameterTypes();
        if (p.length == 0 || (p.length == 1 && p[0] == String.class)) { c++; sb.append(" <init>").append(p.length == 0 ? "()V" : "(Ljava/lang/String;)V"); } }
      System.out.println("throwable " + n + " super=" + k.getSuperclass().getName() + sb); }
    System.out.println("throwables=" + t + " two-descriptor-ctors=" + c + " load-failed=" + failed);
  }
}
