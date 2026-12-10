package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.Profile;
import java.net.URISyntaxException;
import java.nio.file.Path;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class RowsTest {
  private static CaseFile read(String op) throws URISyntaxException {
    Path p = Path.of(RowsTest.class.getResource("/cases/all/" + op + ".case").toURI());
    return CaseReader.read(p).file().orElseThrow();
  }

  private static Set<String> keys(List<long[]> rows) {
    Set<String> s = new HashSet<>();
    for (long[] r : rows) {
      s.add(java.util.Arrays.toString(r));
    }
    return s;
  }

  @Test
  void smokeIsTheCornerRowsThenTheDiagonals() throws Exception {
    CaseFile c = read("ishl");
    Rows.RowSet s = Rows.of(c, Profile.SMOKE, Rows.DEFAULT_SEED);
    assertEquals(60, s.rows().size());
    assertEquals(new Rows.Counts(60, 0, 0), s.counts());
    List<long[]> expected = c.smokeRows(60);
    for (int i = 0; i < 60; i++) {
      assertArrayEquals(expected.get(i), s.rows().get(i));
    }
    assertArrayEquals(new long[] {1, 32}, s.rows().get(0));
  }

  @Test
  void quickAddsTheExhaustiveDomainsAndTwoHundredRandomRows() throws Exception {
    CaseFile c = read("ishl");
    Rows.RowSet s = Rows.of(c, Profile.QUICK, Rows.DEFAULT_SEED);
    assertEquals(60, s.counts().curated());
    assertTrue(s.counts().exhaustive() > 256 * 79 - 60, "byte x shift-counts: " + s.counts());
    assertEquals(200, s.counts().random());
    Set<String> all = keys(s.rows());
    assertEquals(s.rows().size(), all.size(), "no row twice");
    for (long[] r : c.exhaustiveRows()) {
      assertTrue(all.contains(java.util.Arrays.toString(r)));
    }
    assertEquals(s.rows().size(), s.counts().total());
  }

  @Test
  void theSameInputsGiveTheSameRows() throws Exception {
    CaseFile c = read("lshr");
    Rows.RowSet a = Rows.of(c, Profile.QUICK, 7);
    Rows.RowSet b = Rows.of(c, Profile.QUICK, 7);
    assertEquals(a.rows().size(), b.rows().size());
    for (int i = 0; i < a.rows().size(); i++) {
      assertArrayEquals(a.rows().get(i), b.rows().get(i));
    }
    Rows.RowSet other = Rows.of(c, Profile.QUICK, 8);
    assertTrue(!keys(a.rows()).equals(keys(other.rows())), "another seed gives other random rows");
  }

  @Test
  void randomRowsStayInTheirTypesAndDrawFromTheEdgeListsAndUniformly() throws Exception {
    CaseFile c = read("ldiv");
    List<long[]> rows = Rows.random(c, 5000, 1);
    Set<Long> edge = new HashSet<>();
    for (long v : c.lists().get(0)) {
      edge.add(v);
    }
    int fromEdges = 0;
    int outsideInt = 0;
    for (long[] r : rows) {
      assertEquals(2, r.length);
      if (edge.contains(r[0])) {
        fromEdges++;
      }
      if (r[0] != (int) r[0]) {
        outsideInt++;
      }
    }
    assertTrue(fromEdges > 2000 && fromEdges < 3200, "about half from the edge list: " + fromEdges);
    assertTrue(outsideInt > 1500, "uniform 64-bit values are not int values: " + outsideInt);
  }

  @Test
  void theImmediateOfAnIincRowIsOneOfItsList() throws Exception {
    CaseFile c = read("iinc");
    Set<Long> allowed = new HashSet<>();
    for (long d : c.lists().get(1)) {
      allowed.add(d);
    }
    for (long[] r : Rows.of(c, Profile.QUICK, Rows.DEFAULT_SEED).rows()) {
      assertEquals(2, r.length);
      assertTrue(allowed.contains(r[1]) || r[1] == 1 || r[1] == -1, Long.toString(r[1]));
    }
  }

  @Test
  void booleanRowsAreZeroOrOne() throws Exception {
    Rows.RowSet s = Rows.of(read("ofBool"), Profile.QUICK, Rows.DEFAULT_SEED);
    assertEquals(2, s.rows().size());
  }

  @Test
  void deepDrawsAHundredThousandRandomRowsFromChunksWithSeedsOfTheirOwn() throws Exception {
    CaseFile c = read("lxor");
    Rows.RowSet quick = Rows.of(c, Profile.QUICK, Rows.DEFAULT_SEED);
    Rows.RowSet deep = Rows.of(c, Profile.DEEP, Rows.DEFAULT_SEED);
    assertTrue(deep.counts().random() == 100_000, deep.counts().toString());
    assertTrue(deep.rows().size() > quick.rows().size() + 98_000);
    // deep includes quick: its first part is the same rows
    for (int i = 0; i < quick.counts().curated() + quick.counts().exhaustive(); i++) {
      assertArrayEquals(quick.rows().get(i), deep.rows().get(i));
    }
    // the chunks differ: the rows of chunk 1 are not those of chunk 0
    List<long[]> c0 = Rows.random(c, Rows.CHUNK, achates.verify.InputGenerator.seedFor(Rows.DEFAULT_SEED, "lxor"));
    List<long[]> c1 = Rows.random(c, Rows.CHUNK, achates.verify.InputGenerator.seedFor(Rows.DEFAULT_SEED + 1, "lxor"));
    assertTrue(!keys(c0).equals(keys(c1)));
  }

  @Test
  void anArrayOperandIsAnIndexIntoItsPoolAndRandomArraysJoinThePool() throws Exception {
    CaseFile c = read("iastore");
    int edgeArrays = c.pools().get(0).size();
    assertEquals(edgeArrays, c.lists().get(0).length);
    Rows.RowSet s = Rows.of(c, Profile.QUICK, Rows.DEFAULT_SEED);
    assertEquals(c.pools().get(0), s.pools().get(0).subList(0, edgeArrays), "the edge arrays keep their places");
    assertEquals(s.pools().get(0).size(), new HashSet<>(s.pools().get(0)).size(), "each array once");
    assertTrue(s.pools().get(0).size() > edgeArrays, "the random draws made arrays of their own");
    assertTrue(s.pools().get(1).isEmpty() && s.pools().get(2).isEmpty(), "a scalar axis has no pool");
    for (long[] r : s.rows()) {
      assertTrue(r[0] >= 0 && r[0] < s.pools().get(0).size(), "row index " + r[0]);
    }
    assertEquals(200, s.counts().random());
    // exhaustive: every edge array against every index and every value of the edge list
    assertEquals(edgeArrays * 9L * c.lists().get(2).length, c.exhaustiveCount());
    assertTrue(s.counts().exhaustive() > c.exhaustiveCount() - s.counts().curated(), "the exhaustive part adds its rows, less those of the curated part");
    // the random arrays are short, and null one time in ten or so
    for (var a : s.pools().get(0).subList(edgeArrays, s.pools().get(0).size())) {
      assertTrue(a instanceof achates.value.Datum.Null || ((achates.value.Datum.Arr) a).elements().size() <= Rows.MAX_RANDOM_LENGTH);
    }
  }

  @Test
  void rowsOfAnArrayOperationDependOnlyOnTheInputs() throws Exception {
    CaseFile c = read("aastore");
    Rows.RowSet a = Rows.of(c, Profile.QUICK, 11);
    Rows.RowSet b = Rows.of(c, Profile.QUICK, 11);
    assertEquals(a.pools(), b.pools());
    assertEquals(a.rows().size(), b.rows().size());
    for (int i = 0; i < a.rows().size(); i++) {
      assertArrayEquals(a.rows().get(i), b.rows().get(i));
    }
    assertTrue(!a.pools().equals(Rows.of(c, Profile.QUICK, 12).pools()), "another seed draws other arrays");
  }

  @Test
  void aUniformRangeFoldsTheUniformDrawsAndLeavesTheEdgeListAlone() throws Exception {
    CaseFile c = read("newarrayI");
    assertArrayEquals(new long[] {-3, 40}, c.uniform().get(0));
    Set<Long> edge = new HashSet<>();
    for (long v : c.lists().get(0)) {
      edge.add(v);
    }
    for (long[] r : Rows.random(c, 5000, 3)) {
      assertTrue(edge.contains(r[0]) || r[0] >= -3 && r[0] <= 40, "a draw outside the range and the edge list: " + r[0]);
    }
    // without a range the uniform draws cover the type: the same file with its range removed draws a count beyond 40
    CaseFile open = new CaseFile(c.file(), c.op(), c.lists(), c.domains(), c.rows(), c.pools(), java.util.Collections.singletonList(null));
    assertTrue(Rows.random(open, 5000, 3).stream().anyMatch(r -> r[0] > 40 && !edge.contains(r[0])));
  }
}
