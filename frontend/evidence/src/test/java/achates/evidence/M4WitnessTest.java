package achates.evidence;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.*;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Independent JVM witnesses compiled in scratch space, including negative attribution and value-sharing controls. */
@Tag("fast")
class M4WitnessTest {
  @TempDir static Path classes;
  static final String SOURCE = """
      package m;
      public final class Witness {
        static int n;
        static final int[] table = {1};
        static Box saved = new Box();
        static Node cycle = new Node();
        static { cycle.next = cycle; }
        static void self(Box b) { b.add(b); }
        static void read(Box b) { b.read(b); }
        static void interior(Box b) { Helper.write(b, b.a); }
        static void scalar(Box b) { Helper.scalar(b, b.a); }
        static void nested(Box b) { Helper.outer(b, b); }
        static void distinct(Box a, Box b) { a.add(b); }
        static void readonly(Value v) { Helper.value(v, v); }
        static void rootShared(int[] a, int[] b) { a[0]++; }
        static void borrowed(Box a, Box b) { a.add(b); }
        static void borrowedChildren(Box a, Box b) { Helper.arrays(a.a, b.a); }
        static void borrowedRows(int[][] rows) { Helper.arrays(rows[0], rows[1]); }
        static void madeRows(int[][] rows) { rows[1] = rows[0]; Helper.arrays(rows[0], rows[1]); }
        static void freshRows(int[][] a, int[][] b, boolean guilty) {
          Helper.put(a);
          Helper.arrays(a[0], guilty ? a[0] : b[0]);
        }
        static void freshChildren(Box a, Box b, boolean guilty) {
          a.a = new int[]{1};
          Helper.arrays(a.a, guilty ? a.a : b.a);
        }
        static void recurse(int[] a, int[] b, int depth) { if (depth > 0) recurse(a, a, depth - 1); else a[0]++; }
        static void rebind(Box b) { Helper.rebind(b, b); }
        static void throwing(Box b) { try { Helper.throwing(b, b); } catch (IllegalStateException e) {} }
        static void write() { n++; Helper.h[0]++; saved.a[0]++; }
        static void noWrite() { }
        static void restore() { n++; n--; }
        static void onlyArray() { table[0]++; }
        static void onlyHelper() { Helper.h[0]++; }
        static void onlyObject() { saved.a[0]++; }
        static void staticThrow() { n++; throw new IllegalStateException(); }
        static void caughtCtor(Box b) { try { new FailBox(b.a, b.a); } catch (IllegalStateException e) { b.a[0]++; } }
        static int identity(Box a, Box b) { return a == b ? 1 : 0; }
        static void selfRun() { self(new Box()); }
        static void readRun() { read(new Box()); }
        static void interiorRun() { interior(new Box()); }
        static void scalarRun() { scalar(new Box()); }
        static void nestedRun() { nested(new Box()); }
        static void distinctRun() { distinct(new Box(), new Box()); }
        static void valueRun() { readonly(new Value()); }
        static void rootRun() { int[] a = {1}; rootShared(a, a); }
        static void borrowedRun() { Box b = new Box(); borrowed(b, b); }
        static void borrowedChildrenRun() { Box b = new Box(); borrowedChildren(b, b); }
        static void borrowedRowsRun() { int[] a = {1}; borrowedRows(new int[][]{a, a}); }
        static void madeRowsRun() { madeRows(new int[][]{new int[]{1}, new int[]{2}}); }
        static void freshRowsRun() { int[][] a = {{2}}; freshRows(a, a, false); }
        static void freshRowsGuiltyRun() { freshRows(new int[][]{{2}}, new int[][]{{3}}, true); }
        static void freshChildrenRun() { Box a = new Box(); freshChildren(a, a, false); }
        static void freshChildrenGuiltyRun() { freshChildren(new Box(), new Box(), true); }
        static void sharedThenGuiltyRun() { Box a = new Box(); freshChildren(a, a, true); }
        static void recursiveRun() { recurse(new int[]{1}, new int[]{2}, 2); }
        static void rebindRun() { rebind(new Box()); }
        static void throwingRun() { throwing(new Box()); }
        static void instanceRun() { new Box().keep(new int[]{9}); }
        static void ctorRun() { new Box(new int[]{9}); }
        static void ctorChainRun() { new Box(new int[]{9}, 1); }
        static void writeRun() { write(); }
        static void noWriteRun() { n++; noWrite(); n++; }
        static void restoreRun() { restore(); }
        static void arrayRun() { onlyArray(); }
        static void helperRun() { onlyHelper(); }
        static void objectRun() { onlyObject(); }
        static void staticThrowRun() { try { staticThrow(); } catch (IllegalStateException e) {} }
        static void caughtCtorRun() { caughtCtor(new Box()); }
        static void staticCtorThrowRun() { try { new FailBox(new int[]{1}); } catch (IllegalStateException e) {} }
        static int paired(boolean shared) { Box a = new Box(); return identity(a, shared ? a : new Box()); }
        static int[] pairedArray(boolean shared) { return new int[]{paired(shared)}; }
        static int[] equalArray(boolean shared) { paired(shared); return new int[]{1, 2}; }
        static long isolated(boolean shared) { paired(shared); return n++; }
        static int notCalled(boolean shared) { if (shared) paired(true); return shared ? 1 : 0; }
        static int pairedThrow(boolean shared) { if (shared) throw new IllegalStateException(); return paired(false); }
      }
      final class Box {
        int x; int[] a = {1};
        Box() {}
        Box(int[] a) { this.a = a; }
        Box(int[] a, int ignored) { this(a); }
        void add(Box other) { x++; }
        void read(Box other) { int ignored = x + other.x; }
        void keep(int[] a) { this.a = a; }
      }
      final class Value { final int x = 1; }
      final class Node { Node next; }
      class Base { Base(int n) {} }
      final class FailBox extends Base {
        FailBox(int[] a, int[] b) { super(Helper.fail()); }
        FailBox(int[] a) { this(a, a, Helper.staticFail()); }
        FailBox(int[] a, int[] b, int n) { super(n); }
      }
      final class Helper {
        static final int[] h = {1};
        static { Witness.n++; }
        static void write(Box b, int[] a) { a[0]++; }
        static void scalar(Box b, int[] a) { b.x++; }
        static void arrays(int[] a, int[] b) { a[0] += b[0]; }
        static void put(int[][] a) { a[0] = new int[]{1}; }
        static void outer(Box a, Box b) { write(a, b.a); }
        static void rebind(Box a, Box b) { a.a = new int[]{1}; }
        static void value(Value a, Value b) { int ignored = a.x + b.x; }
        static void throwing(Box a, Box b) { a.x++; throw new IllegalStateException(); }
        static int fail() { throw new IllegalStateException(); }
        static int staticFail() { Witness.n++; throw new IllegalStateException(); }
      }
      """;

  @BeforeAll static void compile() throws Exception {
    Path source = classes.resolve("Witness.java"); Files.writeString(source, SOURCE);
    assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-g", "-d", classes.toString(), source.toString()));
  }

  private MonitorRun.Result run(MonitorRun.Mode mode, String witness, String cls, String name, String desc, Integer... writes) {
    var options = new MonitorRun.Options(mode, "m.Witness", List.of("m.Witness", "m.Box", "m.Value", "m.Helper", "m.Base", "m.FailBox", "m.Node"), Set.of("m.Box"), Set.of("m.Value"));
    return MonitorRun.run(List.of(classes), "m.Witness", witness, List.of(new MonitorRun.Target(cls, name, desc, List.of(writes))), options);
  }
  private MonitorRun.Seen seen(MonitorRun.Result result) {
    assertNull(result.failure(), result.failure()); assertEquals(1, result.seen().size());
    assertEquals(1, result.seen().get(0).activations()); return result.seen().get(0);
  }
  private MonitorRun.Seen monitor(String witness, String method, String desc, Integer... writes) {
    return seen(run(MonitorRun.Mode.MONITOR, witness, "m.Witness", method, desc, writes));
  }

  @Test void ownedReceiverAndArgumentsAreOverlappingAtTheInternalCall() {
    assertTrue(monitor("selfRun", "self", "(Lm/Box;)V", 0).rules().contains(5));
    assertEquals(List.of(), monitor("readRun", "read", "(Lm/Box;)V", 0).rules());
    assertEquals(List.of(), monitor("distinctRun", "distinct", "(Lm/Box;Lm/Box;)V", 0, 1).rules());
    assertEquals(List.of(), monitor("valueRun", "readonly", "(Lm/Value;)V", 0).rules());
  }
  @Test void onlyChangesToTheOverlappingObjectsOwnCellsCount() {
    assertTrue(monitor("interiorRun", "interior", "(Lm/Box;)V", 0).rules().contains(5));
    assertEquals(List.of(), monitor("scalarRun", "scalar", "(Lm/Box;)V", 0).rules());
    assertTrue(monitor("nestedRun", "nested", "(Lm/Box;)V", 0).rules().contains(5));
    assertTrue(monitor("rebindRun", "rebind", "(Lm/Box;)V", 0).rules().contains(5), "reference cells compare identity even when new values are equal");
    assertTrue(monitor("throwingRun", "throwing", "(Lm/Box;)V", 0).rules().contains(5));
  }
  @Test void theWitnessCallIsExcludedAndRecursiveCallsAreIncluded() {
    assertEquals(List.of(), monitor("rootRun", "rootShared", "([I[I)V", 0, 1).rules());
    assertTrue(monitor("recursiveRun", "recurse", "([I[II)V", 0, 1).rules().contains(5));
  }
  @Test void callOverlapMustBeCreatedWithinTheJudgedActivation() {
    assertEquals(List.of(), monitor("borrowedRun", "borrowed", "(Lm/Box;Lm/Box;)V", 0, 1).rules());
    assertEquals(List.of(), monitor("borrowedChildrenRun", "borrowedChildren", "(Lm/Box;Lm/Box;)V", 0, 1).rules());
    assertEquals(List.of(), monitor("borrowedRowsRun", "borrowedRows", "([[I)V", 0).rules());
    assertTrue(monitor("madeRowsRun", "madeRows", "([[I)V", 0).rules().contains(5));
  }
  @Test void instanceAndConstructorResultsAreMonitored() {
    assertTrue(seen(run(MonitorRun.Mode.MONITOR, "instanceRun", "m.Box", "keep", "([I)V", 0, 1)).rules().contains(1));
    assertTrue(seen(run(MonitorRun.Mode.MONITOR, "ctorRun", "m.Box", "<init>", "([I)V", 0)).rules().contains(3));
    assertTrue(seen(run(MonitorRun.Mode.MONITOR, "ctorChainRun", "m.Box", "<init>", "([II)V", 0)).rules().contains(3));
  }
  @Test void freshDescendantsOfWitnessSharedInputsCannotSupplyCallEvidence() {
    assertEquals(List.of(), monitor("freshRowsRun", "freshRows", "([[I[[IZ)V", 0, 1).rules());
    assertEquals(List.of(), monitor("freshChildrenRun", "freshChildren", "(Lm/Box;Lm/Box;Z)V", 0, 1).rules());
    // Even a deliberate overlap needs a witness satisfying the activation's entry conditions.
    assertEquals(List.of(), monitor("sharedThenGuiltyRun", "freshChildren", "(Lm/Box;Lm/Box;Z)V", 0, 1).rules());
    assertTrue(monitor("freshRowsGuiltyRun", "freshRows", "([[I[[IZ)V", 0, 1).rules().contains(5));
    assertTrue(monitor("freshChildrenGuiltyRun", "freshChildren", "(Lm/Box;Lm/Box;Z)V", 0, 1).rules().contains(5));
  }
  @Test void deepStaticStateIncludesHelperClassesFinalArraysAndCycles() {
    for (String[] probe : List.of(new String[]{"writeRun", "write"}, new String[]{"arrayRun", "onlyArray"},
        new String[]{"helperRun", "onlyHelper"}, new String[]{"objectRun", "onlyObject"}, new String[]{"staticThrowRun", "staticThrow"})) {
      assertTrue(seen(run(MonitorRun.Mode.STATIC_WRITE, probe[0], "m.Witness", probe[1], "()V")).staticChanged(), Arrays.toString(probe));
    }
  }
  @Test void initializationAndWitnessWritesOutsideTheActivationDoNotCount() {
    assertFalse(seen(run(MonitorRun.Mode.STATIC_WRITE, "noWriteRun", "m.Witness", "noWrite", "()V")).staticChanged());
    assertFalse(seen(run(MonitorRun.Mode.STATIC_WRITE, "restoreRun", "m.Witness", "restore", "()V")).staticChanged());
  }
  @Test void constructorDelegationThrowsCloseBeforeTheWitnessCatchBody() {
    assertEquals(List.of(), monitor("caughtCtorRun", "caughtCtor", "(Lm/Box;)V", 0).rules());
    assertTrue(seen(run(MonitorRun.Mode.STATIC_WRITE, "staticCtorThrowRun", "m.FailBox", "<init>", "([I)V")).staticChanged());
  }
  @Test void pairedResultsCompareValuesAndRunsAreIsolated() {
    for (String witness : List.of("paired", "pairedArray")) {
      var shared = run(MonitorRun.Mode.SHARED, witness, "m.Witness", "identity", "(Lm/Box;Lm/Box;)I");
      var copied = run(MonitorRun.Mode.COPIED, witness, "m.Witness", "identity", "(Lm/Box;Lm/Box;)I");
      seen(shared); seen(copied); assertNotEquals(shared.value(), copied.value());
    }
    assertEquals(run(MonitorRun.Mode.SHARED, "equalArray", "m.Witness", "identity", "(Lm/Box;Lm/Box;)I").value(),
        run(MonitorRun.Mode.COPIED, "equalArray", "m.Witness", "identity", "(Lm/Box;Lm/Box;)I").value());
    assertEquals(run(MonitorRun.Mode.SHARED, "isolated", "m.Witness", "identity", "(Lm/Box;Lm/Box;)I").value(),
        run(MonitorRun.Mode.COPIED, "isolated", "m.Witness", "identity", "(Lm/Box;Lm/Box;)I").value());
    assertEquals(0, run(MonitorRun.Mode.COPIED, "notCalled", "m.Witness", "identity", "(Lm/Box;Lm/Box;)I").seen().get(0).activations());
    assertNotNull(run(MonitorRun.Mode.SHARED, "pairedThrow", "m.Witness", "identity", "(Lm/Box;Lm/Box;)I").failure());
  }
}
