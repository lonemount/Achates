package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.MemoCache;
import ex.Heap;
import java.lang.reflect.Method;
import java.net.URISyntaxException;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Each rule of the monitor (PLAN §9.2) over programs of {@link Heap}, a rule at a time, and the worker that carries it. */
@Tag("fast")
class HeapMonitorTest {
  @TempDir Path tmp;

  @BeforeEach
  void resetStatics() {
    Heap.table = new int[] {1, 2, 3};
    Heap.grid = null;
    Heap.leaked = null;
  }

  /** Runs {@code name} on {@code args} under the monitor and returns its findings; the call's own throw is swallowed (the monitor judges after one too). */
  private static List<String> check(String name, List<Integer> writes, Object... args) throws Exception {
    Method m = Arrays.stream(Heap.class.getDeclaredMethods()).filter(x -> x.getName().equals(name)).findFirst().orElseThrow();
    var monitor = HeapMonitor.before(args, Heap.class, writes);
    Object result = null;
    try {
      result = m.invoke(null, args);
    } catch (java.lang.reflect.InvocationTargetException e) {
      // judged after a throw as well
    }
    return monitor.after(result);
  }

  private static List<String> check(String name, Object... args) throws Exception {
    return check(name, List.of(), args);
  }

  private static Object rows(int... lengths) {
    var r = new int[lengths.length][];
    for (int k = 0; k < r.length; k++) {
      r[k] = new int[lengths[k]];
    }
    return r;
  }

  private static void assertRule(int rule, List<String> found) {
    assertTrue(found.stream().anyMatch(s -> s.startsWith("rule " + rule + ":")), "rule " + rule + " in " + found);
  }

  @Test
  void whatTheModelDescribesIsQuiet() throws Exception {
    assertEquals(List.of(), check("sum", new int[] {1, 2}));
    assertEquals(List.of(), check("fill", List.of(0), new int[4]));
    assertEquals(List.of(), check("fresh", 3));
    assertEquals(List.of(), check("copyRows", rows(2, 3)));
    assertEquals(List.of(), check("copyRowInto", List.of(0), rows(2), rows(2)));
    assertEquals(List.of(), check("writeRow", List.of(0), rows(2)));
    assertEquals(List.of(), check("cloneOf", new int[] {1}));
    assertEquals(List.of(), check("nullable", (Object) null));
    // a method that only moves statics, with the footprints untouched
    assertEquals(List.of(), check("restructureStatics", new int[2]));
  }

  @Test
  void rule1TheExampleOfPlan92IsSharedRows() throws Exception {
    // static void f(int[][] a, int[][] b) { a[0] = b[0]; }: the values are right and a later write through b[0] shows in a[0]
    var found = check("aliasRows", List.of(0), rows(2), rows(3));
    assertRule(1, found);
    assertTrue(found.get(0).contains("arg1[0]") && found.get(0).contains("arg0[0]"), found.toString());
  }

  @Test
  void rule1AnArrayReachedTwiceIsNotATree() throws Exception {
    assertRule(1, check("sameRowTwice", List.of(0), rows(2, 2)));
    assertRule(1, check("sameRowTwiceResult", 3));
  }

  @Test
  void rule1TheResultAndAnArgumentAreDisjoint() throws Exception {
    assertRule(1, check("identity", new int[2]));
    assertRule(1, check("row", rows(2, 3)));
  }

  @Test
  void rule1AfterAThrowTooAndByIdentityNeverByEquals() throws Exception {
    assertRule(1, check("aliasThenThrow", List.of(0), rows(2), rows(2)));
    // two rows with equal contents that are not one array: nothing shared
    assertEquals(List.of(), check("copyRowInto", List.of(0), (Object) new int[][] {{1, 2}}, (Object) new int[][] {{1, 2}}));
  }

  @Test
  void rule2NothingOfTheFootprintsBecomesReachableFromAStatic() throws Exception {
    assertRule(2, check("stash", List.of(), new int[2]));
    assertRule(2, check("stashRow", List.of(), rows(2)));
    // the row left the argument and is still a static's: it was in the argument's footprint at entry
    var found = check("stashThenReplaceRow", List.of(0), rows(2));
    assertRule(2, found);
    assertTrue(found.get(0).contains("static ex.Heap.leaked"), found.toString());
    // the returned reference as well as the arguments
    assertRule(2, check("leakResult", 3));
  }

  @Test
  void rule3TheResultWasNotReachableAtEntry() throws Exception {
    var found = check("theTable");
    assertRule(3, found);
    assertTrue(found.get(0).contains("static ex.Heap.table"), found.toString());
    Heap.grid = new int[][] {new int[1]};
    assertRule(3, check("rowOfTheGrid"));
    assertRule(3, check("identity", new int[2]));
    assertRule(3, check("row", rows(1)));
    assertEquals(List.of(), check("fresh", 2));
  }

  @Test
  void rule4AnUnwrittenParameterIsWhatItWas() throws Exception {
    var found = check("bump", new int[] {5});
    assertRule(4, found);
    assertTrue(found.get(0).contains("arg0[0] is 6 and was 5"), found.toString());
    assertRule(4, check("bumpDeep", rows(1, 1)));
    assertRule(4, check("regrow", (Object) new int[][] {{1, 2}, {3}}));
    assertRule(4, check("dropRows", rows(1)));
    // the same writes, listed by the summary: nothing to say
    assertEquals(List.of(), check("bump", List.of(0), new int[] {5}));
    assertEquals(List.of(), check("bumpDeep", List.of(0), rows(1, 1)));
  }

  @Test
  void aNullArgumentHasNoFootprint() throws Exception {
    assertEquals(List.of(), check("nullable", List.of(), (Object) null));
  }

  // ---- the worker and the runner

  private static final String V = "{\"v\":\"achates-value/0.1\",";

  private static String in(String... args) {
    return V + "\"args\":[" + String.join(",", args) + "]}";
  }

  private static List<Path> classpath() throws URISyntaxException {
    return List.of(Path.of(Heap.class.getProtectionDomain().getCodeSource().getLocation().toURI()));
  }

  @Test
  void aViolationIsReportedForItsRowAndTheOutcomeLineStaysTheJvm() throws Exception {
    try (var r = new JvmRunner(null)) {
      var out = r.run(classpath(), "ex.Heap#aliasRows([[I[[I)V", List.of(0), List.of(in("[[1],[2]]", "[[3],[4]]")), 5000, true);
      assertEquals(List.of(V + "\"ok\":null,\"post\":[[[3],[2]]]}"), out.lines());
      assertEquals(1, out.violationCount());
      assertTrue(out.violations().get(0).startsWith("rule 1:"), out.violations().toString());
      // the same call with no monitor has nothing to say
      var plain = r.run(classpath(), "ex.Heap#aliasRows([[I[[I)V", List.of(0), List.of(in("[[1],[2]]", "[[3],[4]]")), 5000);
      assertEquals(out.lines(), plain.lines());
      assertEquals(0, plain.violationCount());
    }
  }

  @Test
  void theSummaryDecidesWhichParametersAreUnwritten() throws Exception {
    try (var r = new JvmRunner(null)) {
      var line = in("[5]");
      var unwritten = r.run(classpath(), "ex.Heap#bump([I)I", List.of(), List.of(line), 5000, true);
      assertEquals(1, unwritten.violationCount());
      assertTrue(unwritten.violations().get(0).startsWith("rule 4:"), unwritten.violations().toString());
      var written = r.run(classpath(), "ex.Heap#bump([I)I", List.of(0), List.of(line), 5000, true);
      assertEquals(0, written.violationCount());
    }
  }

  @Test
  void everyRowIsJudgedOnItsOwnAndAThrowIsJudgedToo() throws Exception {
    try (var r = new JvmRunner(null)) {
      var out = r.run(classpath(), "ex.Heap#aliasThenThrow([[I[[I)V", List.of(0), List.of(in("[[1]]", "[[2]]"), in("[[1]]", "[[2]]")), 5000, true);
      assertEquals(List.of(V + "\"throw\":\"java.lang.IllegalStateException\"}", V + "\"throw\":\"java.lang.IllegalStateException\"}"), out.lines());
      assertEquals(2, out.violationCount());
      var good = r.run(classpath(), "ex.Heap#sum([I)I", List.of(), List.of(in("[1,2]"), in("[]"), in("null")), 5000, true);
      assertEquals(0, good.violationCount());
      assertEquals(3, good.violations().size());
    }
  }

  @Test
  void theStaticsAreTheMethodsClassAndEachCallStartsFromTheirState() throws Exception {
    try (var r = new JvmRunner(null)) {
      // the first call stores its argument in a static; the second finds a static that it did not make reachable, and is quiet only if the monitor reads the
      // statics again before the call
      var out = r.run(classpath(), "ex.Heap#stash([I)V", List.of(), List.of(in("[1]"), in("[2]")), 5000, true);
      assertEquals(2, out.violationCount());
      var theTable = r.run(classpath(), "ex.Heap#theTable()[I", List.of(), List.of(in()), 5000, true);
      assertEquals(1, theTable.violationCount());
      assertTrue(theTable.violations().get(0).startsWith("rule 3:"), theTable.violations().toString());
    }
  }

  @Test
  void aResultUnderTheMonitorIsMemoizedWithItsViolationsAndUnderItsOwnKey() throws Exception {
    var cache = new MemoCache(tmp.resolve("cache"));
    try (var r = new JvmRunner(cache)) {
      var lines = List.of(in("[5]"), in("[0]"));
      var first = r.run(classpath(), "ex.Heap#bump([I)I", List.of(), lines, 5000, true);
      assertFalse(first.cached());
      var second = r.run(classpath(), "ex.Heap#bump([I)I", List.of(), lines, 5000, true);
      assertTrue(second.cached());
      assertEquals(first.lines(), second.lines());
      assertEquals(first.violations(), second.violations());
      assertEquals(2, second.violationCount());
      // no monitor, another key: nothing is read from the monitored run
      var plain = r.run(classpath(), "ex.Heap#bump([I)I", List.of(), lines, 5000);
      assertFalse(plain.cached());
      assertEquals(0, plain.violationCount());
      // another summary, another key
      assertFalse(r.run(classpath(), "ex.Heap#bump([I)I", List.of(0), lines, 5000, true).cached());
    }
  }

  @Test
  void theCodeHashIsStable() {
    assertEquals(HeapMonitor.codeHash(), HeapMonitor.codeHash());
    assertEquals(64, HeapMonitor.codeHash().length());
  }
}
