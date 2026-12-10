package achates.fixture;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class StopHeaderTest {
  @TempDir Path tmp;
  private static final String HEADER = "// achates-fixture\n// source: jvm-spec\n// feature: Stop\n// compilers: assembler\n// milestone: M6\n// stop: spec.Bad CF2\n// entry: spec.Entry#f()I\n\n";
  private static final String ORDINARY = ".class spec/Entry 49\n.method public static f ()I\niconst_1\nireturn\n.end\n";
  private static final String RAW = """
      .rawclass spec/Bad
      version 0 49
      pool
      n utf8 "spec/Bad"
      c class n
      o utf8 "java/lang/Object"
      s class o
      f utf8 "f"
      d utf8 "()I"
      code utf8 "Code"
      access 49
      this c
      super s
      method 9 f d
      attribute code { u2 1 u2 0 u4 2 bytes 04ac u2 0 attributes { } }
      .endclass
      """;
  private static HeaderParser.Result parse(String text) { return HeaderParser.parse("Stop.asm", text, "asm"); }
  private static void bad(String text, String rule) {
    var r = parse(text); assertTrue(r.header().isEmpty(), text);
    assertTrue(r.errors().stream().anyMatch(e -> e.rule().equals(rule)), r.errors().toString());
  }

  @Test void headerHasOneStopAnswerAndSeparateExtractionEntries() {
    var r = parse(HEADER + ORDINARY + RAW); assertTrue(r.errors().isEmpty(), r.errors().toString());
    assertEquals("spec.Bad", r.header().orElseThrow().stop().cls());
    assertEquals(List.of("spec.Entry#f()I"), r.header().orElseThrow().entry());
    var rawEntry = parse((HEADER + ORDINARY + RAW).replace("entry: spec.Entry#f()I", "entry: spec.Bad#f()I"));
    assertTrue(rawEntry.errors().isEmpty(), rawEntry.errors().toString());
    assertTrue(parse((HEADER + ORDINARY + RAW).replace("entry: spec.Entry#f()I", "entry: spec.Bad#ƒ()I").replace("f utf8 \"f\"", "f utf8 \"ƒ\"")).errors().isEmpty());
  }

  @Test void everyForbiddenFieldAndKindAndMissingListingSubjectIsLinted() {
    for (String field : List.of("verdict: ACCEPT", "reason: FLOAT", "evidence: none", "witness: Entry#run", "covers: rule:foo", "bound: #0 in 0..1", "method: f()I"))
      bad((HEADER + ORDINARY + RAW).replace("// entry:", "// " + field + "\n// entry:"), field.startsWith("method:") ? "stop-method" : "stop-field");
    bad((HEADER + ORDINARY + RAW).replace("// stop: spec.Bad CF2\n", ""), "entry-without-stop");
    bad((HEADER + ORDINARY + RAW).replace("// entry: spec.Entry#f()I\n", ""), "missing-field");
    bad((HEADER + ORDINARY + RAW).replace("CF2", "CF3"), "bad-stop");
    bad((HEADER + ORDINARY + RAW).replace("stop: spec.Bad", "stop: spec.Absent"), "stop-listing");
    bad((HEADER + ORDINARY + RAW).replace("entry: spec.Entry#f()I", "entry: spec.Absent#f()I"), "stop-listing");
    bad((HEADER + ORDINARY + RAW).replace("entry: spec.Entry#f()I", "entry: spec.Bad#absent()I"), "stop-listing");
    bad((HEADER + ORDINARY + RAW).replace(".method public static f ()I\niconst_1\nireturn", ".method public abstract f ()I"), "stop-listing");
    var java = HeaderParser.parse("Stop.java", (HEADER + ORDINARY + RAW).replace("compilers: assembler", "compilers: javac"), "java");
    assertTrue(java.errors().stream().anyMatch(e -> e.rule().equals("stop-extension")));
  }

  @Test void rawEntryNeedsLiteralNameAndDescriptorConcreteFlagsAndOneCodeWithNonemptyBoundedLength() {
    String text = (HEADER + ORDINARY + RAW).replace("entry: spec.Entry#f()I", "entry: spec.Bad#f()I");
    for (String changed : List.of(text.replace("f utf8 \"f\"", "f utf8 bytes 66"), text.replace("d utf8 \"()I\"", "d utf8 bytes 282949"),
        text.replace("code utf8 \"Code\"", "code utf8 bytes 436f6465"), text.replace("method 9", "method 0x0409"), text.replace("method 9", "method 0x0109"),
        text.replace("attribute code { u2 1 u2 0 u4 2 bytes 04ac u2 0 attributes { } }", ""),
        text.replace("u4 2", "u4 0"), text.replace("u4 2", "u4 65536"), text.replace("u2 1 u2 0 u4 2", "u1 1 u2 0 u4 2"),
        text.replace(".endclass", "attribute code { u2 1 u2 0 u4 2 bytes 04ac u2 0 attributes { } }\n.endclass"))) bad(changed, "stop-listing");
    for (String length : List.of("1", "65535")) assertTrue(parse(text.replace("u4 2", "u4 " + length)).errors().isEmpty());
  }

  private FixtureSet root(String text) throws Exception {
    Path file = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec")).resolve("Stop.asm");
    Files.writeString(file, text); return FixtureSet.load(tmp, List.of());
  }

  @Test void md1ReadsDirectoryNamesForEveryFixtureBeforeAnyReader() throws Exception {
    for (boolean stop : List.of(true, false)) {
      String text = stop ? HEADER + ORDINARY + RAW : HEADER.replace("// stop: spec.Bad CF2\n// entry: spec.Entry#f()I", "// verdict: ACCEPT\n// evidence: diff+monitor") + ORDINARY + RAW;
      for (String name : List.of("module-info", "p/module-info")) {
        FixtureSet set = root(text.replace(".rawclass spec/Bad", ".rawclass " + name).replace("stop: spec.Bad", "stop: " + name.replace('/', '.')));
        assertTrue(set.errors().isEmpty(), set.errors().toString());
        var report = FixtureBuild.build(set, 6, tmp.resolve("built"));
        assertEquals(0, report.built()); assertTrue(report.errors().stream().anyMatch(e -> e.line() == 0 && e.rule().equals("module-descriptor")), report.errors().toString());
      }
      FixtureSet set = root(text);
      var planted = FixtureBuild.build(set, 6, tmp.resolve("built"), null, dir -> {
        try { Files.write(Files.createDirectories(dir.resolve("p")).resolve("x.module-info.class"), new byte[]{0}); }
        catch (java.io.IOException e) { throw new java.io.UncheckedIOException(e); }
      });
      assertEquals(0, planted.built()); assertEquals("module-descriptor", planted.errors().getFirst().rule());
    }
    FixtureSet good = root(HEADER + ORDINARY + RAW);
    var report = FixtureBuild.build(good, 6, tmp.resolve("built"), null, dir -> {
      try { Files.write(Files.createDirectories(dir.resolve("p")).resolve("module_info.class"), new byte[]{0}); }
      catch (java.io.IOException e) { throw new java.io.UncheckedIOException(e); }
    });
    assertTrue(report.errors().isEmpty(), report.errors().toString());
    var errors = new ArrayList<FixtureError>();
    var fixture = good.fixtures().getFirst();
    assertTrue(new Resolver(fixture, tmp.resolve("missing")).resolve("x", 6, errors).isEmpty());
    assertTrue(errors.isEmpty());
    assertTrue(FixtureList.json(good, 6, tmp.resolve("built"), errors).contains("\"stop\": \"spec.Bad CF2\""));
  }

  @Test void rawClassesWithVerdictsCannotBeSelectedOrNamedByWitnesses() throws Exception {
    String text = HEADER.replace("// stop: spec.Bad CF2\n// entry: spec.Entry#f()I", "// verdict: ACCEPT\n// evidence: diff+monitor\n// method: Bad#f()I") + ORDINARY + RAW;
    assertTrue(root(text).errors().stream().anyMatch(e -> e.rule().equals("raw-selector")));
  }
}
