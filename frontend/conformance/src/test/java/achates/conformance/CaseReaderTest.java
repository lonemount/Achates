package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class CaseReaderTest {
  private static Path resources(String dir) throws URISyntaxException {
    return Path.of(CaseReaderTest.class.getResource("/cases/" + dir).toURI());
  }

  private static CaseFile valid(String op) throws Exception {
    CaseReader.Result r = CaseReader.read(resources("valid").resolve(op + ".case"));
    assertEquals(List.of(), r.errors(), op);
    return r.file().orElseThrow();
  }

  private static String rows(List<long[]> rows) {
    return rows.stream().map(java.util.Arrays::toString).reduce("", (a, b) -> a + b);
  }

  @Test
  void everyValidFileReads() throws Exception {
    try (Stream<Path> s = Files.list(resources("valid"))) {
      for (Path p : s.sorted().toList()) {
        CaseReader.Result r = CaseReader.read(p);
        assertEquals(List.of(), r.errors(), p.toString());
        assertTrue(r.file().isPresent(), p.toString());
      }
    }
  }

  @Test
  void everyInvalidFileFailsWithTheRuleOfItsDirectory() throws Exception {
    int seen = 0;
    try (Stream<Path> dirs = Files.list(resources("invalid"))) {
      for (Path dir : dirs.sorted().toList()) {
        String rule = dir.getFileName().toString();
        try (Stream<Path> files = Files.list(dir)) {
          for (Path f : files.sorted().toList()) {
            CaseReader.Result r = CaseReader.read(f);
            assertTrue(r.file().isEmpty(), f + " must not read");
            assertTrue(r.errors().stream().anyMatch(e -> e.rule().equals(rule)), f + " must report " + rule + ", got " + r.errors());
            for (CaseError e : r.errors()) {
              assertTrue(e.toString().startsWith(f + ":"), e.toString());
            }
            seen++;
          }
        }
      }
    }
    assertTrue(seen >= 38, "invalid files seen: " + seen);
  }

  @Test
  void everyRuleOfTheFormatHasAnInvalidFile() throws Exception {
    // the rules of docs/conformance-format.md section 8
    List<String> rules = List.of("format-version", "unknown-op", "stem-mismatch", "unknown-type", "type-mismatch", "unknown-key",
        "duplicate-key", "missing-key", "bad-token", "out-of-range", "duplicate-value", "row-arity", "duplicate-row", "no-rows",
        "too-many-rows", "domain-partial", "domain-type", "domain-size", "bad-line", "not-a-case-file");
    for (String rule : rules) {
      assertTrue(Files.isDirectory(resources("invalid").resolve(rule)), "no invalid file for " + rule);
    }
  }

  @Test
  void errorsNameFileAndLine() throws Exception {
    CaseReader.Result r = CaseReader.read(resources("invalid").resolve("out-of-range/iadd.case"));
    assertEquals(1, r.errors().size());
    CaseError e = r.errors().get(0);
    assertEquals(4, e.line());
    assertTrue(e.toString().endsWith("iadd.case:4: out-of-range: 2147483648 is outside the range of int (-2147483648 to 2147483647)"), e.toString());
  }

  @Test
  void operationsTableMatchesTheFormatDocument() throws Exception {
    String doc = Files.readString(Path.of(CaseReaderTest.class.getResource("/cases").toURI()).resolve("../../../../../../docs/conformance-format.md").normalize());
    for (Op op : Ops.all()) {
      assertTrue(doc.contains("`" + op.name() + "`"), op.name() + " is not in the operations table of the format document");
    }
    assertEquals(138, Ops.all().size());
  }

  @Test
  void smokeSetIsCornerRowsThenDiagonals() throws Exception {
    CaseFile c = valid("ineg");
    // corner row first, then diagonal 0 (the list index by index), each row once
    assertEquals("[-2147483648][0][1]", rows(c.smokeRows()));
  }

  @Test
  void smokeSetOfAnImmediateOperationTreatsTheImmediateAsAnAxis() throws Exception {
    List<long[]> smoke = valid("iinc").smokeRows();
    // 3 operand values x 6 deltas; both corner rows are among those 18 pairs
    assertEquals(18, smoke.size());
    assertEquals("[2147483647, 1]", java.util.Arrays.toString(smoke.get(0)));
    assertEquals("[-2147483648, -32768]", java.util.Arrays.toString(smoke.get(1)));
  }

  @Test
  void smokeSetIsCappedAndHasNoDuplicates() throws Exception {
    CaseFile c = valid("ishl");
    List<long[]> smoke = c.smokeRows();
    // 5 x 8 edge values: the diagonals reach all 40 pairs; both corner rows are among them
    assertEquals(40, smoke.size());
    assertEquals(smoke.size(), smoke.stream().map(java.util.Arrays::toString).distinct().count());
    // the corner rows come first, in file order
    assertEquals("[-2147483648, 32]", java.util.Arrays.toString(smoke.get(0)));
    assertEquals("[1, -1]", java.util.Arrays.toString(smoke.get(1)));
    // diagonal 0 pairs the lists index by index: (1, 0), (-1, 1), (0, 31), ...
    assertEquals("[1, 0]", java.util.Arrays.toString(smoke.get(2)));
    assertEquals("[-1, 1]", java.util.Arrays.toString(smoke.get(3)));
    assertEquals("[0, 31]", java.util.Arrays.toString(smoke.get(4)));
    // a smaller cap cuts the set
    assertEquals(3, c.smokeRows(3).size());
  }

  @Test
  void smokeSetOfTwoLongListsVisitsEveryDiagonal() throws Exception {
    CaseFile c = valid("ldiv");
    // 2 corner rows; 2x2 lists: diagonal 0 gives (0,0) (dup of corner), (-MIN,-1); diagonal 1 gives (0,-1), (MIN,0)
    assertEquals(
        "[-9223372036854775808, -1][0, 0][0, -1][-9223372036854775808, 0]", rows(c.smokeRows()));
  }

  @Test
  void exhaustiveRowsAreTheCrossProductFirstOperandSlowest() throws Exception {
    CaseFile t = valid("toBool");
    assertEquals(4, t.exhaustiveCount());
    assertEquals("[0][1][2][3]", rows(t.exhaustiveRows()));
    CaseFile b = valid("ofBool");
    assertEquals("[0][1]", rows(b.exhaustiveRows()));
    CaseFile s = valid("ishl");
    assertEquals(256L * (64 + 16), s.exhaustiveCount());
    List<long[]> rows = s.exhaustiveRows();
    assertEquals(s.exhaustiveCount(), rows.size());
    assertEquals("[-128, 0]", java.util.Arrays.toString(rows.get(0)));
    assertEquals("[-128, 1]", java.util.Arrays.toString(rows.get(1)));
    assertEquals("[-127, 0]", java.util.Arrays.toString(rows.get(80)));
  }

  @Test
  void exhaustiveRowsOfAnImmediateOperationRepeatEachOperandPerImmediate() throws Exception {
    CaseFile c = valid("iinc");
    assertEquals(256L * 6, c.exhaustiveCount());
    List<long[]> rows = c.exhaustiveRows();
    assertEquals(256 * 6, rows.size());
    assertEquals("[-128, -128]", java.util.Arrays.toString(rows.get(0)));
    assertEquals("[-128, 127]", java.util.Arrays.toString(rows.get(1)));
    assertEquals("[-128, 1]", java.util.Arrays.toString(rows.get(5)));
    assertEquals("[-127, -128]", java.util.Arrays.toString(rows.get(6)));
  }

  @Test
  void aFileWithNoDomainHasNoExhaustiveRows() {
    CaseReader.Result r = CaseReader.parse("x.case", "ineg", "format: achates-conformance/0.1\nop: ineg\noperands: int\nedge.0: 1\nrow: 1\n");
    CaseFile c = r.file().orElseThrow();
    assertEquals(0, c.exhaustiveCount());
    assertEquals(List.of(), c.exhaustiveRows());
  }

  @Test
  void valuesKeepTheirTypeRanges() throws Exception {
    CaseFile c = valid("lshr");
    assertEquals(Long.MIN_VALUE, c.lists().get(0)[0]);
    assertEquals(9007199254740993L, c.lists().get(0)[3]);
    assertEquals(List.of(Ty.LONG, Ty.INT), c.op().operands());
    CaseFile i = valid("iinc");
    assertEquals(List.of(Ty.INT, Ty.SHORT), i.op().axes());
  }

  @Test
  void anOperationWithAnImmediateNeedsItsListAndTheBar() {
    CaseReader.Result r = CaseReader.parse("iinc.case", "iinc", "format: achates-conformance/0.1\nop: iinc\noperands: int\nimmediate.delta: 1\nedge.0: 0\nrow: 5 | 3\n");
    assertTrue(r.file().isPresent(), r.errors().toString());
    assertFalse(r.file().get().rows().isEmpty());
  }

  @Test
  void theStemIsCheckedEvenWhenTheOpLineIsMissing() {
    CaseReader.Result r = CaseReader.parse("zzz.case", "zzz", "format: achates-conformance/0.1\noperands: int\n");
    assertTrue(r.errors().stream().anyMatch(e -> e.rule().equals("unknown-op")));
    assertTrue(r.errors().stream().anyMatch(e -> e.rule().equals("missing-key")));
  }

  @Test
  void lintListsTheMissingOperations() throws Exception {
    CaseLint.Report report = CaseLint.check(List.of(resources("valid")));
    assertEquals(List.of(), report.errors());
    assertEquals(7, report.cases().size());
    assertEquals(Ops.all().size() - 7, report.missing().size());
    assertFalse(report.missing().contains("ishl"));
    assertTrue(report.missing().contains("iadd"));
  }

  @Test
  void lintOfADirectoryWithInvalidFilesReportsEveryFile() throws Exception {
    CaseLint.Report report = CaseLint.check(List.of(resources("invalid/out-of-range"), resources("invalid/not-a-case-file")));
    assertEquals(6, report.files());
    assertTrue(report.errors().size() >= 4);
    assertEquals(0, report.cases().size());
  }

  @Test
  void anAbsentDirectoryHasNoFiles() throws IOException {
    assertEquals(List.of(), CaseLint.discover(Path.of("does-not-exist")));
  }

  private static CaseFile all(String op) throws Exception {
    CaseReader.Result r = CaseReader.read(resources("all").resolve(op + ".case"));
    assertEquals(List.of(), r.errors(), op);
    return r.file().orElseThrow();
  }

  @Test
  void anArrayOperandHasAPoolOfItsEdgeArraysThenTheArraysOfItsRows() throws Exception {
    CaseFile c = all("iaload");
    assertEquals(List.of(Ty.array(Ty.INT), Ty.INT), c.op().operands());
    assertEquals(7, c.pools().get(0).size());
    assertArrayEquals(new long[] {0, 1, 2, 3, 4, 5, 6}, c.lists().get(0), "an array axis lists indexes");
    assertTrue(c.pools().get(1).isEmpty());
    // the corner row "[1,2,3] 0" names the third edge array; "null 0" the null array
    assertArrayEquals(new long[] {2, 0}, c.rows().get(0));
    assertEquals(achates.value.Datum.NULL, c.pools().get(0).get((int) c.rows().get(2)[0]));
    // the exhaustive rows: 7 arrays against the 13 indexes -3..9
    assertEquals(7 * 13, c.exhaustiveCount());
    assertEquals(7 * 13, c.exhaustiveRows().size());
  }

  @Test
  void aRowMayNameAnArrayThatTheEdgeListLacks() throws Exception {
    String text = "format: achates-conformance/0.1\nop: arraylength\noperands: int[]\nedge.0: [] [1]\nrow: [7,7,7]\nrow: [1]\n";
    CaseReader.Result r = CaseReader.parse("t", "arraylength", text);
    assertEquals(List.of(), r.errors());
    CaseFile c = r.file().orElseThrow();
    assertEquals(3, c.pools().get(0).size(), "[7,7,7] joins the pool after the edge arrays");
    assertEquals(2, c.lists().get(0).length, "but it is not one of the edge values");
    assertArrayEquals(new long[] {2}, c.rows().get(0));
    assertArrayEquals(new long[] {1}, c.rows().get(1), "[1] is the edge array that is there already");
  }

  @Test
  void theNarrowAndArrayTypeNamesRead() {
    assertEquals(Ty.array(Ty.LONG, 2), Ty.byName("long[][]").orElseThrow());
    assertEquals(Ty.BYTE, Ty.byName("byte").orElseThrow());
    assertEquals(Ty.CHAR, Ty.byName("char").orElseThrow());
    assertTrue(Ty.byName("float[]").isEmpty());
    assertTrue(Ty.byName("int[").isEmpty());
    assertTrue(Ty.byName("[I").isEmpty());
    assertEquals("int[][]", Ty.array(Ty.INT, 2).typeName());
    assertEquals("[[I", Ty.array(Ty.INT, 2).valueType().descriptor());
  }

  @Test
  void anArrayTokenIsRoundTrippedAsItsCanonicalSpelling() throws Exception {
    Ty longs = Ty.array(Ty.LONG, 2);
    String token = "[[\"5\",\"-1\"],null,[]]";
    assertEquals(token, longs.spellArray(longs.parseArray(token)));
    assertThrows(Ty.TokenException.class, () -> longs.parseArray("[[5]]"), "a long is a string");
    assertThrows(Ty.TokenException.class, () -> Ty.array(Ty.BOOLEAN).parseArray("[1]"));
    assertThrows(Ty.TokenException.class, () -> Ty.array(Ty.INT).parseArray("[1],[2]"), "one token is one value");
    assertThrows(Ty.TokenException.class, () -> Ty.array(Ty.INT).parseArray("[1]],\"x\":[0"), "the token cannot open another member of the line");
  }
}
