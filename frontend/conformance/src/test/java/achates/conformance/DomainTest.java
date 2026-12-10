package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.Timeout;

@Tag("fast")
class DomainTest {
  private static final String MAX = Long.toString(Long.MAX_VALUE);
  private static final String MIN = Long.toString(Long.MIN_VALUE);

  @Test
  @Timeout(value = 10)
  void aRangeEndingAtLongMaxValueFinishes() throws Exception {
    long[] v = Domain.parse((Long.MAX_VALUE - 2) + ".." + MAX, Ty.LONG);
    assertArrayEquals(new long[] {Long.MAX_VALUE - 2, Long.MAX_VALUE - 1, Long.MAX_VALUE}, v);
  }

  @Test
  @Timeout(value = 10)
  void aSingleLongMaxValueFinishes() throws Exception {
    assertArrayEquals(new long[] {Long.MAX_VALUE}, Domain.parse(MAX, Ty.LONG));
    assertArrayEquals(new long[] {Long.MIN_VALUE, Long.MAX_VALUE}, Domain.parse(MIN + "," + MAX, Ty.LONG));
    assertArrayEquals(new long[] {Long.MAX_VALUE, 0}, Domain.parse(MAX + ",0", Ty.LONG));
  }

  @Test
  @Timeout(value = 10)
  void aRangeStartingAtLongMinValueFinishes() throws Exception {
    assertArrayEquals(new long[] {Long.MIN_VALUE, Long.MIN_VALUE + 1}, Domain.parse(MIN + ".." + (Long.MIN_VALUE + 1), Ty.LONG));
  }

  @Test
  @Timeout(value = 10)
  void aRangeEndingAtIntMaxValueFinishes() throws Exception {
    long[] v = Domain.parse((Integer.MAX_VALUE - 1) + ".." + Integer.MAX_VALUE, Ty.INT);
    assertEquals(2, v.length);
  }

  @Test
  @Timeout(value = 10)
  void aLongDomainTooBigIsRefusedWithoutBeingBuilt() {
    Domain.DomainException e = assertThrows(Domain.DomainException.class, () -> Domain.parse("0.." + MAX, Ty.LONG));
    assertEquals("domain-size", e.rule());
    e = assertThrows(Domain.DomainException.class, () -> Domain.parse(MIN + ".." + MAX, Ty.LONG));
    assertEquals("domain-size", e.rule());
  }

  @Test
  void aValueTwiceIsStillRefusedAtTheEdge() {
    Domain.DomainException e = assertThrows(Domain.DomainException.class, () -> Domain.parse(MAX + "," + (Long.MAX_VALUE - 1) + ".." + MAX, Ty.LONG));
    assertEquals("duplicate-value", e.rule());
  }

  @Test
  void theEdgePartIsTheWholeEdgeListInOrder() throws Exception {
    assertArrayEquals(new long[] {3, 1, 2}, Domain.parse("edge", Ty.INT, new long[] {3, 1, 2}));
    assertArrayEquals(new long[] {3, 1, 2, 7}, Domain.parse("edge,7", Ty.INT, new long[] {3, 1, 2}));
    assertArrayEquals(new long[] {0, 1}, Domain.parse("edge", Ty.array(Ty.INT), new long[] {0, 1}));
    assertEquals("duplicate-value", assertThrows(Domain.DomainException.class, () -> Domain.parse("edge,1", Ty.INT, new long[] {3, 1})).rule());
    assertEquals("domain-type", assertThrows(Domain.DomainException.class, () -> Domain.parse("edge", Ty.INT)).rule(), "no edge list given");
  }

  @Test
  void anArrayHasNoDomainButEdgeAndANarrowTypeOnlyItsOwnRange() throws Exception {
    assertEquals("domain-type", assertThrows(Domain.DomainException.class, () -> Domain.parse("byte", Ty.array(Ty.INT), new long[] {0})).rule());
    assertArrayEquals(new long[] {-128, -127}, Domain.parse("-128..-127", Ty.BYTE));
    assertEquals(256, Domain.parse("byte", Ty.BYTE).length);
    assertEquals(65536, Domain.parse("char", Ty.CHAR).length);
    assertEquals("domain-type", assertThrows(Domain.DomainException.class, () -> Domain.parse("short", Ty.BYTE)).rule());
    assertEquals("domain-type", assertThrows(Domain.DomainException.class, () -> Domain.parse("shift-counts", Ty.CHAR)).rule());
    assertEquals(65536, Domain.parse("char", Ty.INT).length);
  }
}
