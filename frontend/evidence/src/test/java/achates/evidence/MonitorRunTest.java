package achates.evidence;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The witness runs with the monitor, on classes that javac compiled here (a scratch directory: builders write no fixtures). */
class MonitorRunTest {
  static final String SOURCE = """
      package t;
      public class Shapes {
        public static int rows;
        public static void store(int[][] a, int[][] b) { a[0] = b[0]; }
        public static int[] passThrough(int[] a) { return a; }
        public static int[][] keepsStatic(int[][] a) { cache = a; return new int[0][]; }
        static int[][] cache;
        public static void clean(int[] a) { }
        public static int count(int[] a, int n) { return n == 0 ? 0 : 1 + count(a, n - 1); }
        public static void thrower(int[] a, long x, boolean z) { a[0] = 1; throw new IllegalStateException(); }
        public static long mixed(long x, boolean z, char c, double d, int[] a) { a[0] = (int) x; return x + c; }
        public static int callsClean(int[] a) { clean(a); clean(a); return 1; }
        static void ok()          { clean(new int[1]); }
        static void alias()       { int[][] b = {{1, 2}}; int[][] a = {{3}}; store(a, b); }
        static void viaHelper()   { helper(); helper(); }
        static void helper()      { alias(); }
        static void returns()     { int[] x = {1}; passThrough(x); }
        static void deep()        { count(new int[1], 5); }
        static void catches()     { try { thrower(new int[1], 1L, true); } catch (IllegalStateException e) { } }
        static void other()       { callsClean(new int[1]); }
        static void mixedCall()   { mixed(3L, true, 'c', 1.5, new int[1]); }
        static void statics()     { keepsStatic(new int[][] {{1}}); }
        public static int reads(int[][] m) { return m[0][0]; }
        public static void swap(int[][] m) { int[] t = m[0]; m[0] = m[1]; m[1] = t; }
        public static void addAlias(int[][] m) { m[2] = m[0]; }
        static void swapped() { int[][] m = new int[3][1]; m[0] = m[2]; swap(m); }
        static void extraReach() { int[][] m = new int[3][1]; m[0] = m[1]; addAlias(m); }
        static void aliasedBefore() { int[][] m = new int[2][1]; m[0] = m[1]; reads(m); }
        static void aliasedAfter() { int[][] m = new int[2][1]; store(m, new int[][] {m[1]}); }
        static void boom()        { throw new IllegalArgumentException("x"); }
      }
      """;

  static Path classes;

  @BeforeAll
  static void compile(@TempDir Path dir) throws IOException {
    Path src = dir.resolve("src/t/Shapes.java");
    Files.createDirectories(src.getParent());
    Files.writeString(src, SOURCE);
    classes = Files.createTempDirectory("evidence-classes");
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    assertEquals(0, javac.run(null, null, null, "-g", "-d", classes.toString(), src.toString()));
  }

  private static MonitorRun.Target t(String name, String desc, Integer... writes) {
    return new MonitorRun.Target("t/Shapes", name, desc, List.of(writes));
  }

  private static MonitorRun.Seen only(MonitorRun.Result r) {
    assertNull(r.failure(), r.failure());
    assertEquals(1, r.seen().size());
    return r.seen().get(0);
  }

  @Test
  void aStoreOfARowOfBIntoAIsTheForestRuleAndAttributedToTheStoringMethod() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "alias", List.of(t("store", "([[I[[I)V", 0))));
    assertEquals(1, s.activations());
    assertEquals(List.of(1), s.rules());
    assertTrue(s.findings().get(0).startsWith("rule 1:"), s.findings().toString());
  }

  @Test
  void aSharingThatWasThereBeforeTheActivationIsNotTheMethods() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "aliasedBefore", List.of(t("reads", "([[I)I"))));
    assertEquals(1, s.activations());
    assertEquals(List.of(), s.rules());
    assertEquals(List.of(), s.findings());
  }

  @Test
  void aRowPermutationOfAnAliasedRowHasTheSameReachAndIsNotTheMethods() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "swapped", List.of(t("swap", "([[I)V", 0))));
    assertEquals(1, s.activations());
    assertEquals(List.of(), s.rules(), "the same row is reached twice before and after; its new path is only words");
  }

  @Test
  void aThirdReachOfAnAlreadySharedRowIsTheMethods() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "extraReach", List.of(t("addAlias", "([[I)V", 0))));
    assertEquals(List.of(1), s.rules());
  }

  @Test
  void aSharingTheMethodMakesOnTopOfNoneIsStillItsOwn() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "aliasedAfter", List.of(t("store", "([[I[[I)V", 0))));
    assertEquals(List.of(1), s.rules());
  }

  @Test
  void aCleanCallIsAnActivationWithNothingReported() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "ok", List.of(t("clean", "([I)V"))));
    assertEquals(1, s.activations());
    assertEquals(List.of(), s.rules());
  }

  @Test
  void callsFromAHelperCountAndTheOutermostCallOfARecursionIsOneActivation() {
    assertEquals(2, only(MonitorRun.run(List.of(classes), "t/Shapes", "viaHelper", List.of(t("store", "([[I[[I)V", 0)))).activations());
    assertEquals(1, only(MonitorRun.run(List.of(classes), "t/Shapes", "deep", List.of(t("count", "([II)I")))).activations());
  }

  @Test
  void aViolationInAnotherMethodsActivationIsNotThisMethods() {
    MonitorRun.Result r = MonitorRun.run(List.of(classes), "t/Shapes", "alias",
        List.of(t("store", "([[I[[I)V", 0), t("clean", "([I)V")));
    assertNull(r.failure());
    assertEquals(1, r.seen().get(0).activations());
    assertEquals(0, r.seen().get(1).activations(), "the witness never calls clean");
  }

  @Test
  void aMethodThatIsCalledByAnotherJudgedMethodHasItsOwnActivations() {
    MonitorRun.Result r = MonitorRun.run(List.of(classes), "t/Shapes", "other",
        List.of(t("callsClean", "([I)I"), t("clean", "([I)V")));
    assertEquals(1, r.seen().get(0).activations());
    assertEquals(2, r.seen().get(1).activations(), "each call of clean inside callsClean is an activation of clean");
  }

  @Test
  void theResultThatWasAnArgumentIsRule3() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "returns", List.of(t("passThrough", "([I)[I"))));
    assertTrue(s.rules().contains(3), s.rules().toString());
  }

  @Test
  void aWriteToAParameterTheSummaryDoesNotListIsRule4AndOneItListsIsNot() {
    MonitorRun.Seen unlisted = only(MonitorRun.run(List.of(classes), "t/Shapes", "alias", List.of(t("store", "([[I[[I)V"))));
    assertTrue(unlisted.rules().contains(4), "arg0 is written and not listed: " + unlisted.rules());
    MonitorRun.Seen listed = only(MonitorRun.run(List.of(classes), "t/Shapes", "alias", List.of(t("store", "([[I[[I)V", 0))));
    assertTrue(!listed.rules().contains(4), listed.rules().toString());
  }

  @Test
  void anArrayThatBecameReachableFromAStaticIsRule2() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "statics", List.of(t("keepsStatic", "([[I)[[I", 0))));
    assertTrue(s.rules().contains(2), s.rules().toString());
  }

  @Test
  void aThrowIsAnActivationToo() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "catches", List.of(t("thrower", "([IJZ)V", 0))));
    assertEquals(1, s.activations());
  }

  @Test
  void everyParameterTypeSurvivesTheWrapper() {
    MonitorRun.Seen s = only(MonitorRun.run(List.of(classes), "t/Shapes", "mixedCall", List.of(t("mixed", "(JZCD[I)J", 4))));
    assertEquals(1, s.activations());
    assertEquals(List.of(), s.rules());
  }

  @Test
  void aWitnessThatThrowsOrDoesNotFinishFails() {
    assertTrue(MonitorRun.run(List.of(classes), "t/Shapes", "boom", List.of(t("clean", "([I)V"))).failure().startsWith("threw java.lang.IllegalArgumentException"));
    assertNotNull(MonitorRun.run(List.of(classes), "t/Shapes", "nothing", List.of(t("clean", "([I)V"))).failure());
  }

  @Test
  void aTargetThatIsNotThereIsAFailure() {
    assertTrue(MonitorRun.run(List.of(classes), "t/Shapes", "ok", List.of(t("missing", "()V"))).failure().contains("no method"));
  }

  @Test
  void aTargetGivenTwiceIsRefused() {
    assertThrows(IllegalArgumentException.class, () -> MonitorRun.run(List.of(classes), "t/Shapes", "ok", List.of(t("clean", "([I)V"), t("clean", "([I)V"))));
  }

  @Test
  void eachRunHasItsOwnStatics() {
    // `rows` is a static of the class; two runs are two loaders, so what one run leaves is not there in the next
    MonitorRun.Seen a = only(MonitorRun.run(List.of(classes), "t/Shapes", "ok", List.of(t("clean", "([I)V"))));
    MonitorRun.Seen b = only(MonitorRun.run(List.of(classes), "t/Shapes", "ok", List.of(t("clean", "([I)V"))));
    assertEquals(a.activations(), b.activations());
  }
}
