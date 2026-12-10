package achates.verify;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class InputGeneratorTest {
  private static List<Long> list(long[] a) {
    List<Long> l = new ArrayList<>();
    for (long v : a) {
      l.add(v);
    }
    return l;
  }

  @Test
  void edgesCoverTheListedValuesAndStartWithTheCore() {
    for (ScalarType t : new ScalarType[] {ScalarType.INT, ScalarType.LONG}) {
      List<Long> e = list(t.edges());
      assertEquals(List.of(0L, 1L, -1L, 2L, -2L, t.min(), t.max()), e.subList(0, 7));
      for (long v : new long[] {t.min() + 1, t.max() - 1, 31, 32, 33, 63, 64, 1L << 7, (1L << 7) - 1, (1L << 7) + 1}) {
        assertTrue(e.contains(v), t + " lacks " + v);
      }
      assertEquals(e.size(), new HashSet<>(e).size(), "no repeated edge value");
      for (long v : e) {
        assertTrue(v >= t.min() && v <= t.max());
      }
    }
    assertArrayEquals(new long[] {0, 1}, ScalarType.BOOLEAN.edges());
    assertTrue(list(ScalarType.LONG.edges()).contains(1L << 62));
    assertTrue(list(ScalarType.LONG.edges()).contains((1L << 32) + 1));
  }

  @Test
  void smokeIsEdgeValuesFirstAndAtMostSixtyRows() {
    List<long[]> one = InputGenerator.rows(List.of(ScalarType.INT), Profile.SMOKE, 1);
    assertEquals(60, one.size());
    long[] edges = ScalarType.INT.edges();
    for (int i = 0; i < 60; i++) {
      assertArrayEquals(new long[] {edges[i]}, one.get(i));
    }
    List<long[]> two = InputGenerator.rows(List.of(ScalarType.INT, ScalarType.LONG), Profile.SMOKE, 1);
    assertEquals(60, two.size());
    assertArrayEquals(new long[] {0, 0}, two.get(0));
    List<long[]> bools = InputGenerator.rows(List.of(ScalarType.BOOLEAN, ScalarType.BOOLEAN), Profile.SMOKE, 1);
    assertEquals(4, bools.size());
    assertEquals(1, InputGenerator.rows(List.of(), Profile.SMOKE, 1).size());
  }

  @Test
  void quickAddsTheExhaustiveDomainAndRandomRows() {
    List<long[]> smoke = InputGenerator.rows(List.of(ScalarType.INT), Profile.SMOKE, 7);
    List<long[]> quick = InputGenerator.rows(List.of(ScalarType.INT), Profile.QUICK, 7);
    for (int i = 0; i < smoke.size(); i++) {
      assertArrayEquals(smoke.get(i), quick.get(i), "quick starts with smoke");
    }
    Set<Long> seen = new HashSet<>();
    for (long[] r : quick) {
      seen.add(r[0]);
    }
    for (long b = -128; b <= 127; b++) {
      assertTrue(seen.contains(b), "every byte: " + b);
    }
    assertTrue(quick.size() > 256 + 60 - 120, "random rows are added: " + quick.size());
    assertEquals(quick.size(), quick.stream().map(r -> r[0]).distinct().count(), "no repeated row");
    // two parameters: 65536 rows are too many for an exhaustive domain, so quick has smoke plus 100 random rows at most
    List<long[]> two = InputGenerator.rows(List.of(ScalarType.INT, ScalarType.INT), Profile.QUICK, 7);
    assertTrue(two.size() <= 60 + 100 && two.size() > 60 + 50, "size " + two.size());
  }

  @Test
  void exhaustiveDomainsAreBooleansAndBytes() {
    assertEquals(4, InputGenerator.exhaustive(List.of(ScalarType.BOOLEAN, ScalarType.BOOLEAN)).size());
    assertEquals(256, InputGenerator.exhaustive(List.of(ScalarType.LONG)).size());
    assertEquals(512, InputGenerator.exhaustive(List.of(ScalarType.INT, ScalarType.BOOLEAN)).size());
    assertTrue(InputGenerator.exhaustive(List.of(ScalarType.INT, ScalarType.INT)).isEmpty());
    assertTrue(InputGenerator.exhaustive(List.of()).isEmpty());
  }

  @Test
  void theSameSeedGivesTheSameRowsAndAnotherSeedDoesNot() {
    List<ScalarType> types = List.of(ScalarType.INT, ScalarType.LONG, ScalarType.BOOLEAN);
    List<long[]> a = InputGenerator.rows(types, Profile.QUICK, 42);
    List<long[]> b = InputGenerator.rows(types, Profile.QUICK, 42);
    List<long[]> c = InputGenerator.rows(types, Profile.QUICK, 43);
    assertEquals(a.size(), b.size());
    for (int i = 0; i < a.size(); i++) {
      assertArrayEquals(a.get(i), b.get(i));
    }
    boolean differs = a.size() != c.size();
    for (int i = 0; !differs && i < a.size(); i++) {
      differs = !java.util.Arrays.equals(a.get(i), c.get(i));
    }
    assertTrue(differs);
    assertFalse(InputGenerator.seedFor(1, "a#m()I") == InputGenerator.seedFor(1, "a#n()I"));
    assertEquals(InputGenerator.seedFor(1, "a#m()I"), InputGenerator.seedFor(1, "a#m()I"));
  }

  @Test
  void randomRowsMixEdgeAndUniformValues() {
    long[][] edges = {{5, 6}};
    List<long[]> rows = InputGenerator.randomRows(List.of(ScalarType.INT), edges, 2000, 3);
    long fromEdges = rows.stream().filter(r -> r[0] == 5 || r[0] == 6).count();
    assertTrue(fromEdges > 800 && fromEdges < 1200, "about half from the edge list: " + fromEdges);
    long big = rows.stream().filter(r -> Math.abs(r[0]) > 1_000_000).count();
    assertTrue(big > 800, "uniform values spread over 32 bits: " + big);
    for (long[] r : InputGenerator.randomRows(List.of(ScalarType.BOOLEAN), new long[][] {{0, 1}}, 100, 3)) {
      assertTrue(r[0] == 0 || r[0] == 1);
    }
  }

  @Test
  void splitMixMatchesItsDefinition() {
    // First outputs of SplitMix64 with seed 0 (reference implementation).
    Rng r = new Rng(0);
    assertEquals(0xE220A8397B1DCDAFL, r.nextLong());
    assertEquals(0x6E789E6AA1B965F4L, r.nextLong());
    assertEquals(0x06C45D188009454FL, r.nextLong());
  }

  @Test
  void foldKeepsAValueInsideTheRangeAndMapsOthersIntoIt() {
    assertEquals(3, InputGenerator.fold(3, -6, 6));
    for (long v : new long[] {7, -7, Long.MIN_VALUE, Long.MAX_VALUE, 1L << 40, -(1L << 40)}) {
      long f = InputGenerator.fold(v, -6, 6);
      assertTrue(f >= -6 && f <= 6, v + " -> " + f);
    }
    assertEquals(-6, InputGenerator.fold(7, -6, 6), "13 values: 7 is congruent to -6");
    assertEquals(Long.MAX_VALUE, InputGenerator.fold(Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE), "the whole range holds every value");
    assertEquals(Long.MIN_VALUE, InputGenerator.fold(Long.MIN_VALUE, Long.MIN_VALUE, Long.MAX_VALUE));
  }

  @Test
  void foldHonoursLongRangesWhoseWidthOverflows() {
    long[][] ranges = {
        {0, Long.MAX_VALUE},
        {Long.MIN_VALUE, -1},
        {-1, Long.MAX_VALUE},
        {Long.MIN_VALUE, 0},
        {Long.MIN_VALUE, Long.MAX_VALUE - 1},
        {Long.MIN_VALUE + 1, Long.MAX_VALUE}
    };
    long[] values = {Long.MIN_VALUE, Long.MIN_VALUE + 1, -8, -1, 0, 1, 8, Long.MAX_VALUE - 1, Long.MAX_VALUE};
    for (long[] range : ranges) {
      long lo = range[0], hi = range[1];
      for (long v : values) {
        long folded = InputGenerator.fold(v, lo, hi);
        assertTrue(folded >= lo && folded <= hi, v + " -> " + folded + " outside " + lo + ".." + hi);
        if (v >= lo && v <= hi) {
          assertEquals(v, folded, "an in-range value stays unchanged");
        }
      }
    }
    assertEquals(0, InputGenerator.fold(Long.MIN_VALUE, 0, Long.MAX_VALUE));
    assertEquals(Long.MAX_VALUE - 7, InputGenerator.fold(-8, 0, Long.MAX_VALUE));
    assertEquals(Long.MIN_VALUE, InputGenerator.fold(0, Long.MIN_VALUE, -1));
    assertEquals(-1, InputGenerator.fold(Long.MAX_VALUE, Long.MIN_VALUE, -1));
  }

  @Test
  void randomRowsWithRangesAreTheSameStreamAndStayInside() {
    List<ScalarType> two = List.of(ScalarType.INT, ScalarType.INT);
    long[][] edges = {ScalarType.INT.edges(), ScalarType.INT.edges()};
    assertEquals(
        InputGenerator.randomRows(two, edges, 50, 9).stream().map(java.util.Arrays::toString).toList(),
        InputGenerator.randomRows(two, edges, null, 50, 9).stream().map(java.util.Arrays::toString).toList());
    long[][] edgesInside = {{0, 5, -6}, ScalarType.INT.edges()};
    for (long[] row : InputGenerator.randomRows(two, edgesInside, new long[][] {{-6, 6}, null}, 200, 9)) {
      assertTrue(row[0] >= -6 && row[0] <= 6, java.util.Arrays.toString(row));
    }
  }

  @Test
  void theNarrowTypesHaveEdgesAndDrawsInsideTheirOwnRange() {
    for (ScalarType t : new ScalarType[] {ScalarType.BYTE, ScalarType.SHORT, ScalarType.CHAR}) {
      long[] edges = t.edges();
      List<Long> all = list(edges);
      assertEquals(all.size(), new HashSet<>(all).size(), t + " has no repeated edge");
      for (long e : edges) {
        assertTrue(e >= t.min() && e <= t.max(), t + " edge " + e);
      }
      for (long e : new long[] {t.min(), t.max(), 0, 1}) {
        assertTrue(all.contains(e), t + " has " + e);
      }
      Rng rng = new Rng(5);
      for (int k = 0; k < 5000; k++) {
        long v = t.uniform(rng);
        assertTrue(v >= t.min() && v <= t.max(), t + " uniform " + v);
      }
      for (long[] r : InputGenerator.randomRows(List.of(t), new long[][] {edges}, 500, 3)) {
        assertTrue(r[0] >= t.min() && r[0] <= t.max(), t + " random " + r[0]);
      }
    }
    assertFalse(list(ScalarType.CHAR.edges()).contains(-1L), "a char is never negative");
    assertEquals(ScalarType.BYTE, ScalarType.ofDescriptor('B'));
    assertEquals(ScalarType.SHORT, ScalarType.ofDescriptor('S'));
    assertEquals(ScalarType.CHAR, ScalarType.ofDescriptor('C'));
  }

  @Test
  void theExhaustiveDomainOfANarrowTypeIsInsideItsRange() {
    List<long[]> bytes = InputGenerator.exhaustive(List.of(ScalarType.BYTE));
    assertEquals(256, bytes.size());
    assertEquals(-128, bytes.get(0)[0]);
    assertEquals(127, bytes.get(255)[0]);
    List<long[]> chars = InputGenerator.exhaustive(List.of(ScalarType.CHAR));
    assertEquals(256, chars.size());
    assertEquals(0, chars.get(0)[0]);
    assertEquals(255, chars.get(255)[0]);
    for (long[] r : InputGenerator.exhaustive(List.of(ScalarType.SHORT))) {
      assertTrue(r[0] >= -128 && r[0] <= 127);
    }
    assertEquals(512, InputGenerator.exhaustive(List.of(ScalarType.CHAR, ScalarType.BOOLEAN)).size());
  }
}
