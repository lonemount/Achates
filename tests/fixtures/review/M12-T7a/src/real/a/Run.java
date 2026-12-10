package a;

/** The JVM's outcome on the only kind of non-null argument the JVM can pass: an object of a subclass. */
public final class Run {
  public static void main(String[] args) {
    System.out.println("get(new D(5, 7)) = " + M.get(new D(5, 7)));
  }
}
