package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.assertSame;

import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Programs of the builder's own; call entry/return are the interface that M4-T6 weaves into fixture calls. */
@Tag("fast")
class CallOverlapTest {
  static final class Box {
    int n;
    int[] a = {1, 2};
    Box other;
    void write(Box b) { b.n++; }
    int read(Box b) { return n + b.n; }
    void relay(Box b) { write(b); }
  }
  static class Leaf { int n; }
  record Value(int n) {}

  private static HeapMonitor.CallOverlap entry(Object... args) {
    return HeapMonitor.callEntry(args, Set.of(Box.class, Leaf.class));
  }

  @Test
  void sameReceiverAndArgumentWrittenOrRead() {
    var box = new Box();
    var call = entry(box, box);
    box.write(box);
    assertTrue(call.after().getFirst().startsWith("rule 5: arg0.n"));
    call = entry(box, box);
    assertEquals(2, box.read(box));
    assertEquals(List.of(), call.after());
  }

  @Test
  void writeInACalleesCalleeAndRecursiveEntries() {
    var box = new Box();
    var outer = entry(box, box);
    var inner = entry(box, box);
    box.relay(box);
    assertEquals(1, inner.after().size());
    assertEquals(inner.after(), outer.after());
  }

  @Test
  void interiorOverlapJudgesOnlyTheOverlappingObjectsOwnCells() {
    var box = new Box();
    var call = entry(box, box.a);
    box.n++;
    assertEquals(List.of(), call.after(), "the outer object's scalar is not in the overlap");
    call = entry(box, box.a);
    box.a[0]++;
    assertEquals(List.of("rule 5: arg0.a[0] changed in an object shared by call arguments"), call.after());
  }

  @Test
  void aReboundAncestorKeepsTheChangedCellsEntryObjectIdentity() {
    var box = new Box();
    int[] original = box.a;
    var call = entry(box, original);
    original[0]++;
    box.a = new int[]{1, 2};
    assertEquals(List.of("rule 5: arg0.a[0] changed in an object shared by call arguments"), call.after());
    assertSame(original, call.objectAtEntry("arg0.a[0]"));
  }

  @Test
  void twoDistinctObjectsAndSharedValueObjectsAreQuiet() {
    var a = new Box();
    var b = new Box();
    var call = entry(a, b);
    a.write(b);
    assertEquals(List.of(), call.after());
    var value = new Value(3);
    assertEquals(List.of(), entry(value, value).after());
  }

  @Test
  void referencesCompareByIdentityAndARepeatedPathWithinOneArgumentIsNotOverlap() {
    var box = new Box();
    var call = entry(box, box);
    box.a = box.a.clone();
    assertTrue(call.after().stream().anyMatch(f -> f.contains("arg0.a changed")));
    var row = new int[] {1};
    var grid = new int[][] {row, row};
    call = entry((Object) grid);
    row[0]++;
    assertEquals(List.of(), call.after());
    call = entry((Object) grid, row);
    row[0]++;
    assertEquals(1, call.after().size(), "count unique arguments, not paths");
  }

  @Test
  void ownedLeafAndCyclesUseIdentityReachability() {
    var leaf = new Leaf();
    var call = entry(leaf, leaf);
    leaf.n++;
    assertEquals(1, call.after().size());
    var box = new Box();
    box.other = box;
    call = entry(box, box);
    box.n++;
    assertEquals(1, call.after().size());
  }

  @Test
  void changeRestoredBeforeReturnIsQuietAndThrowsUseTheSameClose() {
    var a = new int[] {1};
    var call = entry(a, a);
    a[0]++;
    a[0]--;
    assertEquals(List.of(), call.after());
    try {
      a[0]++;
      throw new IllegalArgumentException();
    } catch (IllegalArgumentException e) {
      assertEquals(1, call.after().size());
    }
  }
}
