// P48 (architect, M5-mutdeep-f2 round 17): what the JVM says of a planted class file: loaded (with its declared methods' count), or the
// error it raises. Run with the source launcher: java -cp <dir with the plant>:<the install's jars> Load17.java <binary name with dots>
public class Load17 {
  public static void main(String[] a) {
    try {
      Class<?> c = Class.forName(a[0], false, Load17.class.getClassLoader());
      System.out.println("loaded " + c.getName() + ", " + c.getDeclaredMethods().length + " declared methods");
    } catch (Throwable t) {
      System.out.println(t.getClass().getName() + ": " + t.getMessage());
    }
  }
}
