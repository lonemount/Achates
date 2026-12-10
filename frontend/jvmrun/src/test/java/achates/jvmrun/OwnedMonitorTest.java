package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class OwnedMonitorTest {
  static class Owned { int x; int[] data = {1}; Owned next; Val left, right; }
  record Val(int x) {
    @Override public boolean equals(Object other) { throw new AssertionError("the monitor must compare fields, never equals"); }
  }
  static final Set<Class<?>> OWNED = Set.of(Owned.class), VALUES = Set.of(Val.class);
  static void rule(int n, List<String> findings) { assertTrue(findings.stream().anyMatch(s -> s.startsWith("rule " + n + ":")), findings.toString()); }

  @Test void cyclesAndInteriorSharingAreFootprintViolationsAndSnapshotsTerminate() {
    var a = new Owned();
    var b = new Owned();
    var monitor = HeapMonitor.before(new Object[] {a, b}, OwnedMonitorTest.class, List.of(0, 1), OWNED, VALUES);
    a.next = b;
    rule(1, monitor.after(null));
    a.next = a;
    rule(1, monitor.after(null));
    var cyclic = HeapMonitor.before(new Object[] {a}, OwnedMonitorTest.class, List.of(), OWNED, VALUES);
    a.x = 3;
    rule(4, cyclic.after(null));
  }

  @Test void immutableSharingAndAnEqualValueReplacementAreQuietWithoutCallingEquals() {
    var a = new Owned();
    a.left = a.right = new Val(7);
    var before = HeapMonitor.before(new Object[] {a}, OwnedMonitorTest.class, List.of(), OWNED, VALUES);
    a.left = new Val(7);
    assertEquals(List.of(), before.after(null));
    a.left = new Val(8);
    rule(4, before.after(null));
    var value = new Val(1);
    assertEquals(List.of(), HeapMonitor.before(new Object[] {value, value}, OwnedMonitorTest.class, List.of(), OWNED, VALUES).after(value));
    var fresh = new Owned();
    fresh.left = fresh.right = value;
    assertEquals(List.of(), HeapMonitor.before(new Object[] {value}, OwnedMonitorTest.class, List.of(), OWNED, VALUES).after(fresh));
  }

  @Test void inputFreshnessAndDisjointnessAreCheckedBeforeIdentityIsSerializedAway() {
    var a = new Owned();
    var seen = new IdentityHashMap<Object, Boolean>();
    assertTrue(HeapMonitor.inputViolations(new Object[] {a}, OwnedMonitorTest.class, OWNED, seen).isEmpty());
    assertFalse(HeapMonitor.inputViolations(new Object[] {a}, OwnedMonitorTest.class, OWNED, seen).isEmpty());
    var b = new Owned();
    b.next = a;
    assertFalse(HeapMonitor.inputViolations(new Object[] {b, a}, OwnedMonitorTest.class, OWNED, new IdentityHashMap<>()).isEmpty());
    var value = new Val(1);
    assertTrue(HeapMonitor.inputViolations(new Object[] {value, value}, OwnedMonitorTest.class, OWNED, seen).isEmpty());
  }
}
