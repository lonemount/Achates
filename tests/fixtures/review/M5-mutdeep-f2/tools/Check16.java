// Round 16's reviewer check (M5-mutdeep-f2, step 0; probes16r.sh mr): run with the source launcher on a class path, prints what the JVM and the key see
// of achates/cli/GoldenIr and achates/cli/EvidenceJudge there: the field r16 (present in the versioned copy only), the length of each class's
// resource bytes (what ExtractionMemo.nestHash reads), and nestHash(GoldenIr.class) itself (the key's hash, by reflection on the package-private method).
//   java -cp <jars> Check16.java
import java.io.InputStream;
import java.lang.reflect.Method;

public class Check16 {
  static int length(Class<?> c) throws Exception {
    try (InputStream in = c.getResourceAsStream("/" + c.getName().replace('.', '/') + ".class")) { return in.readAllBytes().length; }
  }

  public static void main(String[] a) throws Exception {
    Class<?> g = Class.forName("achates.cli.GoldenIr"), j = Class.forName("achates.cli.EvidenceJudge"), m = Class.forName("achates.cli.ExtractionMemo");
    boolean field;
    try { g.getDeclaredField("r16"); field = true; } catch (NoSuchFieldException e) { field = false; }
    Method nest = m.getDeclaredMethod("nestHash", Class.class);
    nest.setAccessible(true);
    System.out.println("GoldenIr.r16 " + (field ? "present" : "absent") + "; GoldenIr bytes " + length(g) + "; EvidenceJudge bytes " + length(j)
        + "; nestHash(GoldenIr) " + ((String) nest.invoke(null, g)).substring(0, 16));
  }
}
