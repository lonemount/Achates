package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.cli.Main;
import achates.ir.IrReader;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Exercise the actual bytecode-to-Lean path through constructor delegation, tests, fields and a loop. */
@Tag("gate")
class LiftedClosedTreesRunTest {
    @Test void theLiftedChainBuildsAndAgreesWithTheJvm(@TempDir Path work) throws Exception {
        Class<?> jvm = Harness.compile(work, "tree", """
                package p;
                public class A {
                  static sealed abstract class S permits P, Q { private S(int n, long ignored) {} }
                  static final class P extends S { final int v; P(int n) { super(n, 0L); v = n; } }
                  static final class Q extends S { Q() { super(0, 0L); } }
                  public static int f(boolean flag, int n) {
                    if (!flag) return -9;
                    S s = new P(n); S copy = s;
                    if (s instanceof P) {
                      int sum = 0; int k = 0;
                      while (k < 3) { sum += ((P) copy).v; k++; }
                      return sum;
                    }
                    if (s instanceof Q) return -9;
                    throw new IllegalStateException();
                  }
                }
                """);
        Path ir = work.resolve("tree.json");
        StringWriter output = new StringWriter(), error = new StringWriter();
        int rc = Main.commandLine().setOut(new PrintWriter(output)).setErr(new PrintWriter(error)).execute("extract",
                "--classpath", work.resolve("tree/classes").toString(), "--compiler", "javac", "--closure",
                "--entry", "p.A#f(ZI)I", "--out", ir.toString());
        assertEquals(0, rc, error.toString());
        var doc = IrReader.read(Files.readAllBytes(ir));
        Emitted emitted = LeanEmitter.emit(doc);
        assertTrue(emitted.notEmitted().isEmpty(), emitted.notEmitted().toString());
        assertTrue(emitted.files().get("Funs.lean").contains("match"));
        try (LeanScratch model = LeanScratch.build(emitted)) {
            for (boolean flag : new boolean[] {false, true}) for (int n : new int[] {0, Integer.MAX_VALUE}) {
                var result = model.serve("p.A#f(ZI)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + flag + "," + n + "]}"));
                assertEquals(0, result.exit(), result.err());
                int expected = (Integer) jvm.getDeclaredMethod("f", boolean.class, int.class).invoke(null, flag, n);
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + expected + ",\"post\":[]}\n", result.out());
            }
        }
    }
}
