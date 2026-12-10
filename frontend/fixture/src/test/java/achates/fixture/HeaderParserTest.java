package achates.fixture;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class HeaderParserTest {
  private static final String BASE =
      "// achates-fixture\n// source: jvm-spec\n// feature: Arith\n// compilers: javac\n// milestone: M1\n"
          + "// verdict: ACCEPT\n// evidence: diff+monitor\n";

  private static HeaderParser.Result parse(String text) {
    return HeaderParser.parse("f.java", text + "\npackage spec;\n", "java");
  }

  private static void rejects(String rule, int line, String text) {
    HeaderParser.Result r = parse(text);
    assertTrue(r.header().isEmpty(), text);
    assertTrue(
        r.errors().stream().anyMatch(e -> e.rule().equals(rule) && e.line() == line),
        "want " + rule + " at line " + line + ", got " + r.errors());
  }

  @Test
  void aMinimalAcceptIsOnePartWithTheFileDefaults() {
    Header h = parse(BASE).header().orElseThrow();
    assertEquals(1, h.parts().size());
    Part p = h.parts().get(0);
    assertEquals(null, p.selector());
    assertEquals(1, p.milestone());
    assertEquals(List.of("javac"), p.compilers());
    assertTrue(p.accept());
  }

  @Test
  void errorsCarryFileLineAndRule() {
    HeaderParser.Result r = parse(BASE.replace("verdict: ACCEPT", "verdict: MAYBE"));
    assertEquals("f.java:6: bad-verdict: verdict is ACCEPT or REJECT: 'MAYBE'", r.errors().get(0).toString());
  }

  @Test
  void theMarkerMustBeTheFirstLine() {
    HeaderParser.Result r = HeaderParser.parse("f.java", "package spec;\n" + BASE, "java");
    assertEquals("marker", r.errors().get(0).rule());
    assertEquals(1, r.errors().get(0).line());
  }

  @Test
  void headerSyntax() {
    rejects("unknown-key", 2, BASE.replace("// source: jvm-spec", "// sauce: jvm-spec"));
    rejects("empty-value", 3, BASE.replace("// feature: Arith", "// feature:"));
    rejects("duplicate-key", 8, BASE + "// verdict: ACCEPT\n");
    rejects("tab", 3, BASE.replace("// feature: Arith", "// feature:\tArith"));
    rejects("bad-header-line", 8, BASE + "//no space\n");
    rejects("bad-header-line", 8, BASE + "// Verdict: ACCEPT\n");
    rejects("line-ending", 1, BASE.replace("\n", "\r\n"));
    // a trailing comment is not part of the value, and is not allowed
    rejects("bad-verdict", 6, BASE.replace("verdict: ACCEPT", "verdict: ACCEPT (the parent)"));
  }

  @Test
  void blankCommentLinesAreIgnoredAndTheHeaderEndsAtTheFirstOtherLine() {
    String text = BASE.replace("// milestone", "//\n// milestone") + "\n// prose after the blank line: verdict: REJECT\npackage spec;\n";
    assertTrue(HeaderParser.parse("f.java", text, "java").header().isPresent());
  }

  @Test
  void requiredFieldsAndValues() {
    rejects("missing-field", 1, BASE.replace("// milestone: M1\n", ""));
    rejects("bad-source", 2, BASE.replace("jvm-spec", "whatever"));
    rejects("bad-source", 2, BASE.replace("jvm-spec", "public:a b"));
    rejects("bad-source", 2, BASE.replace("jvm-spec", "promoted:nonsense"));
    rejects("bad-feature", 3, BASE.replace("Arith", "1Arith"));
    rejects("bad-milestone", 5, BASE.replace("M1", "M01"));
    assertTrue(parse(BASE.replace("M1", "M0")).header().isPresent());
    rejects("bad-milestone", 5, BASE.replace("M1", "M15"));
    rejects("bad-milestone", 5, BASE.replace("M1", "1"));
    assertTrue(parse(BASE.replace("jvm-spec", "public:jbmc-regression")).header().isPresent());
    assertTrue(parse(BASE.replace("jvm-spec", "promoted:gen-12")).header().isPresent());
  }

  @Test
  void compilers() {
    rejects("bad-compiler", 4, BASE.replace("javac", "kotlinc"));
    rejects("bad-compiler", 4, BASE.replace("javac", "javac, javac"));
    rejects("bad-compiler", 4, BASE.replace("javac", "javac,"));
    assertEquals(List.of("ecj", "javac"), parse(BASE.replace("javac", "ecj, javac")).header().orElseThrow().parts().get(0).compilers());
    assertTrue(HeaderParser.parse("f.kt", BASE.replace("javac", "kotlinc"), "kt").header().isPresent());
    assertTrue(HeaderParser.parse("f.asm", BASE.replace("javac", "assembler"), "asm").header().isPresent());
    assertTrue(HeaderParser.parse("f.asm", BASE, "asm").header().isEmpty());
  }

  @Test
  void verdictRules() {
    String reject = BASE.replace("ACCEPT", "REJECT").replace("diff+monitor", "none");
    rejects("missing-field", 1, reject);
    assertTrue(parse(reject + "// reason: FLOAT\n").header().isPresent());
    rejects("reason-forbidden", 8, BASE + "// reason: FLOAT\n");
    rejects("evidence-mismatch", 7, reject + "// reason: MUTABLE_STATIC\n");
    rejects("evidence-mismatch", 7, BASE.replace("diff+monitor", "none"));
    rejects("witness-forbidden", 8, BASE + "// witness: D#run\n");
    rejects("bound-on-reject", 9, reject + "// reason: FLOAT\n// bound: a in 0..9\n");
  }

  @Test
  void reasons() {
    String reject = BASE.replace("ACCEPT", "REJECT").replace("diff+monitor", "none");
    rejects("unknown-reason", 8, reject + "// reason: NOT_A_CODE\n");
    rejects("bad-reason", 8, reject + "// reason: float\n");
    rejects("bad-reason", 8, reject + "// reason: FLOAT, FLOAT\n");
    rejects("bad-reason", 8, reject.replace("none", "none") + "// reason: UNSUPPORTED_INSN, UNSUPPORTED_INSN:jsr\n");
    rejects("bad-reason", 8, reject + "// reason: UNSUPPORTED_INSN:jsr, UNSUPPORTED_INSN:jsr\n");
    rejects("bad-reason", 8, reject + "// reason: UNSUPPORTED_INSN:\n");
    Part p = parse(reject + "// reason: UNSUPPORTED_INSN:jsr, UNSUPPORTED_INSN:ret, FLOAT\n").header().orElseThrow().parts().get(0);
    assertEquals("UNSUPPORTED_INSN:jsr", p.reasons().get(0).toString());
    assertEquals(3, p.reasons().size());
  }

  @Test
  void objectMethodRequiresNoneAndPreservesOtherReasonsEvidence() {
    String reject = BASE.replace("ACCEPT", "REJECT").replace("diff+monitor", "none")
        + "// reason: OBJECT_METHOD\n";
    Part p = parse(reject).header().orElseThrow().parts().get(0);
    assertEquals(List.of(new Part.Reason("OBJECT_METHOD", null)), p.reasons());
    assertEquals(java.util.Set.of("none"), p.evidence());
    assertTrue(p.witnesses().isEmpty());
    rejects("witness-forbidden", 9, reject + "// witness: D#run\n");
    for (String kind : List.of("diff+monitor", "monitor", "static-write", "static-read", "shared-vs-copied")) {
      rejects("evidence-mismatch", 7, reject.replace("evidence: none", "evidence: " + kind));
    }
    String sharing = reject.replace("reason: OBJECT_METHOD", "reason: OBJECT_METHOD, ALIAS_STORE");
    rejects("evidence-mismatch", 7, sharing);
    assertTrue(parse(sharing.replace("evidence: none", "evidence: monitor")
        + "// witness: D#run\n").header().isPresent());
  }

  @Test
  void evidenceKindsAndWitnesses() {
    String head = BASE.replace("ACCEPT", "REJECT").replace("// evidence: diff+monitor\n", "");
    rejects("bad-evidence", 7, head + "// evidence: monitor, none\n// reason: ALIAS_STORE\n");
    rejects("bad-evidence", 7, head + "// evidence: diff+monitor, monitor\n// reason: ALIAS_STORE\n");
    rejects("bad-evidence", 7, head + "// evidence: monitor, monitor\n// reason: ALIAS_STORE\n");
    rejects("bad-evidence", 7, head + "// evidence: magic\n// reason: ALIAS_STORE\n");
    rejects("missing-field", 1, head + "// evidence: monitor\n// reason: ALIAS_STORE\n");
    assertTrue(parse(head + "// evidence: monitor\n// reason: ALIAS_STORE\n// witness: D#run\n").header().isPresent());
    rejects("witness-form", 9, head + "// evidence: monitor\n// reason: ALIAS_STORE\n// witness: monitor=D#run, monitor=E#run\n");
    rejects("witness-form", 9, head + "// evidence: monitor\n// reason: ALIAS_STORE\n// witness: D#run, E#run\n");
    rejects("bad-witness", 9, head + "// evidence: monitor\n// reason: ALIAS_STORE\n// witness: D.run\n");
    String two = head + "// evidence: static-write, monitor\n// reason: MUTABLE_STATIC, ALIAS_STORE\n";
    rejects("witness-form", 9, two + "// witness: D#run\n");
    rejects("witness-form", 9, two + "// witness: monitor=D#run\n");
    assertTrue(parse(two + "// witness: static-write=D#run, monitor=D#run\n").header().isPresent());
    // the derived set must equal the written set exactly
    rejects("evidence-mismatch", 7, head + "// evidence: monitor\n// reason: MUTABLE_STATIC, ALIAS_STORE\n// witness: D#run\n");
  }

  @Test
  void coversAndBounds() {
    assertEquals(
        List.of("pitfall:a-b", "corner:x@long", "rule:params-borrowed"),
        parse(BASE + "// covers: pitfall:a-b, corner:x@long, rule:params-borrowed\n").header().orElseThrow().parts().get(0).covers());
    rejects("bad-covers", 8, BASE + "// covers: a-b\n");
    rejects("bad-covers", 8, BASE + "// covers: pitfall:A\n");
    rejects("bad-covers", 8, BASE + "// covers: pitfall:a@float\n");
    rejects("missing-field", 1, BASE.replace("jvm-spec", "pitfall"));
    Part p = parse(BASE + "// bound: n in 0..10, len(a) in 0..4, #1 in -5..5\n").header().orElseThrow().parts().get(0);
    assertEquals(new Part.Bound("len(a)", 0, 4), p.bounds().get(1));
    assertEquals(new Part.Bound("#1", -5, 5), p.bounds().get(2));
    rejects("bad-bound", 8, BASE + "// bound: n in 10..0\n");
    rejects("bad-bound", 8, BASE + "// bound: n in 0-10\n");
    rejects("bad-bound", 8, BASE + "// bound: len(a) in -1..4\n");
    rejects("bad-bound", 8, BASE + "// bound: n in 0..99999999999999999999\n");
  }

  @Test
  void elementBoundsUseParameterNamesOrPositionsAlongsideLengthBounds() {
    Part p = parse(BASE + "// bound: elem(a) in -2..40, elem(#1) in 0..65535, len(a) in 0..4\n")
        .header().orElseThrow().parts().get(0);
    assertEquals(List.of(new Part.Bound("elem(a)", -2, 40), new Part.Bound("elem(#1)", 0, 65535),
        new Part.Bound("len(a)", 0, 4)), p.bounds());
    for (String target : List.of("elem()", "elem(#-1)", "elem(1)", "elem(a", "elem(a))", "elem( a)", "elem(len(a))")) {
      rejects("bad-bound", 8, BASE + "// bound: " + target + " in -2..40\n");
    }
    rejects("bad-bound", 8, BASE + "// bound: elem(a) in 40..-2\n");
    rejects("bad-bound", 8, BASE + "// bound: elem(a) in 0..9223372036854775808\n");
    rejects("bound-on-reject", 9, BASE.replace("verdict: ACCEPT", "verdict: REJECT")
        .replace("evidence: diff+monitor", "evidence: none") + "// reason: FLOAT\n// bound: elem(a) in -2..40\n");
  }

  @Test
  void methodParts() {
    String text = BASE + "// method: add(II)I\n// method: Box#get()I\n// verdict: ACCEPT\n// milestone: M2\n";
    Header h = parse(text).header().orElseThrow(() -> new AssertionError(parse(text).errors().toString()));
    assertEquals(2, h.parts().size());
    assertEquals("add(II)I", h.parts().get(0).selector());
    assertEquals(1, h.parts().get(0).milestone());
    assertEquals(2, h.parts().get(1).milestone());
    assertEquals(9, h.parts().get(1).line() - 0);
    rejects("duplicate-selector", 9, BASE + "// method: add(II)I\n// method: add(II)I\n");
    rejects("clinit-selector", 8, BASE + "// method: <clinit>()V\n");
    rejects("bad-selector", 8, BASE + "// method: add(II\n");
    rejects("bad-selector", 8, BASE + "// method: add(Q)I\n");
    rejects("misplaced-key", 9, BASE + "// method: f\n// compilers: javac\n");
    rejects("misplaced-key", 9, BASE + "// method: f\n// source: pitfall\n");
    rejects("misplaced-key", 9, BASE + "// method: f\n// feature: Other\n");
    rejects("duplicate-key", 10, BASE + "// method: f\n// verdict: ACCEPT\n// verdict: ACCEPT\n");
    assertTrue(parse(BASE + "// method: add-*(II)I\n// method: f$*\n// method: <init>([I)V\n").header().isPresent());
  }

  @Test
  void mutableStaticCanChooseReadEvidenceWithExactlyTheWitnessKindsItNeeds() {
    String head = BASE.replace("ACCEPT", "REJECT").replace("// evidence: diff+monitor\n", "");
    String read = head + "// evidence: static-read\n// reason: MUTABLE_STATIC\n";
    assertTrue(parse(read).header().isPresent());
    assertTrue(!ReasonCodes.needsWitness(ReasonCodes.STATIC_READ));
    rejects("witness-forbidden", 9, read + "// witness: D#run\n");
    for (String kinds : List.of("none", "static-read, static-write", "monitor")) {
      rejects("evidence-mismatch", 7, head + "// evidence: " + kinds + "\n// reason: MUTABLE_STATIC\n");
    }
    for (String kinds : List.of("static-write", "static-read, static-write")) {
      assertTrue(parse(head + "// evidence: " + kinds + "\n// reason: MUTABLE_STATIC, STATIC_ARRAY_WRITE\n// witness: D#run\n").header().isPresent());
    }
    assertTrue(parse(head + "// evidence: static-read, monitor\n// reason: MUTABLE_STATIC, ALIAS_STORE\n// witness: D#run\n").header().isPresent());
    rejects("bad-witness", 9, read + "// witness: static-read=D#run\n");
    rejects("evidence-mismatch", 7, head + "// evidence: static-read\n// reason: STATIC_ARRAY_WRITE\n");
    // Details of the same code cannot choose both alternatives.
    rejects("evidence-mismatch", 7, head + "// evidence: static-read, static-write\n// reason: MUTABLE_STATIC:x, MUTABLE_STATIC:y\n");
  }

  @Test
  void theReasonTableMatchesTheDocument() throws Exception {
    java.nio.file.Path doc = java.nio.file.Path.of("../../docs/fixture-format.md");
    String text = java.nio.file.Files.readString(doc);
    int start = text.indexOf("| Code | Evidence | Why |");
    String table = text.substring(start, text.indexOf("\n\n", start));
    java.util.Map<String, List<String>> fromDoc = new java.util.LinkedHashMap<>();
    for (String row : table.split("\n")) {
      java.util.regex.Matcher m = java.util.regex.Pattern.compile("\\| `([A-Z_]+)` \\| (`[a-z-]+`(?: or `[a-z-]+`)*) \\|.*").matcher(row);
      if (m.matches()) {
        fromDoc.put(m.group(1), List.of(m.group(2).replace("`", "").split(" or ")));
      }
    }
    assertEquals(fromDoc, ReasonCodes.table());
    assertEquals(new java.util.ArrayList<>(fromDoc.keySet()), new java.util.ArrayList<>(ReasonCodes.table().keySet()));
  }
}
