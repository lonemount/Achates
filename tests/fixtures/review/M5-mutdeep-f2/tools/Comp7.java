// Reviewer, M5-mutdeep-f2 step 0 round 7 (probes7r.sh, section keys): every key of the running javac with I by rule R (Keys7, the architect's).
import java.util.*;
public class Comp7 {
  public static void main(String[] a) throws Exception {
    SortedSet<String> keys = Keys7.keys();
    for (String k : keys) System.out.println((Keys7.inI(k) ? "I " : "- ") + k);
  }
}
