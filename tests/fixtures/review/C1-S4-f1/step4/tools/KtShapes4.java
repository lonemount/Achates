import achates.evidence.MonitorRun;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;

/**
 * C1-S4-f1, reviewer's step 4: kotlinc's pre-super handler (tools/kt/KPre.kt) through MonitorRun: a JDK call in a try range
 * before super(), uninitializedThis in a local, the handler going on to super(). Not a fixture: a driver (no marker).
 *
 *   java -cp <classes>:<install>/lib/* KtShapes4 <kotlinc output> <kotlin-stdlib jar> [main]
 */
public final class KtShapes4 {
  public static void main(String[] a) {
    boolean main = a.length > 2 && a[2].equals("main");
    var cases = List.of(new String[] {"throwRun", "rv4k/KThrow", "ok 1 []"}, new String[] {"copyRun", "rv4k/KCopy", "ok 1 [5]"});
    int bad = 0;
    for (String[] c : cases) {
      var target = new MonitorRun.Target(c[1], "<init>", "([I)V", List.of(0));
      var options = new MonitorRun.Options(MonitorRun.Mode.MONITOR, "rv4k.KDriver",
          List.of("rv4k.Base", "rv4k.KCopy", "rv4k.KDriver", "rv4k.KThrow"), Set.of(), Set.of());
      var r = MonitorRun.run(List.of(Path.of(a[0]), Path.of(a[1])), "rv4k/KDriver", c[0], List.of(target), options);
      var seen = r.seen().getFirst();
      String got = (r.failure() == null ? "ok" : "failed: " + r.failure()) + " " + seen.activations() + " " + seen.rules();
      boolean pass = main || got.equals(c[2]);
      if (!pass) bad++;
      System.out.println((pass ? (main ? "main" : "ok  ") : "FAIL") + " " + c[0] + " " + c[1] + "#<init>([I)V " + got + (pass ? "" : "   (want " + c[2] + ")"));
    }
    System.out.println(main ? "ktshapes4 (main's weave): printed" : bad == 0 ? "ktshapes4: ok" : "ktshapes4: FAIL " + bad);
    System.exit(bad == 0 ? 0 : 1);
  }
}
