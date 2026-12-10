import java.lang.reflect.*;
public class Invoke {
  public static void main(String[] a) throws Exception {
    Class<?> c = Class.forName(a[0]);
    try { Object md = c.getAnnotation(kotlin.Metadata.class); System.out.println("getAnnotation(Metadata): " + (md == null ? "null" : "present, k=" + ((kotlin.Metadata) md).k() + " mv=" + java.util.Arrays.toString(((kotlin.Metadata) md).mv()))); }
    catch (Throwable t) { System.out.println("getAnnotation(Metadata) threw " + t); }
    for (Method m : c.getDeclaredMethods()) if (m.getName().equals(a[1])) {
      Object[] args = new Object[m.getParameterCount()];
      try { System.out.println(m + " (null args) -> " + m.invoke(null, args)); } catch (InvocationTargetException e) { System.out.println(m + " (null args) -> threw " + e.getCause()); }
    }
  }
}
