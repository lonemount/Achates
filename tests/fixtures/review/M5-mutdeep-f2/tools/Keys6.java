// Reviewer step 0 of M5-mutdeep-f2, round 6: a helper of probes6.sh, not a fixture. Prints every key of the running javac's message bundle
// (com.sun.tools.javac.resources.compiler), one per line, as Diagnostic.getCode() gives them.
//   java --add-exports jdk.compiler/com.sun.tools.javac.resources=ALL-UNNAMED tools/Keys6.java
public class Keys6 {
  public static void main(String[] a) throws Exception {
    var rb = (java.util.ResourceBundle) Class.forName("com.sun.tools.javac.resources.compiler").getConstructor().newInstance();
    new java.util.TreeSet<>(rb.keySet()).forEach(System.out::println);
  }
}
