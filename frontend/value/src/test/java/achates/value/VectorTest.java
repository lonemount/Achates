package achates.value;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;

import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.HashSet;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Reads {@code tests/values/achates-value-0.1.ndjson}, the file the Lean bridge (M1-T4b) must pass as well. One object
 * per line: {@code name}, {@code dir} ({@code in} or {@code out}), {@code sig} (a method descriptor), {@code post} (the
 * descriptor characters of the written parameters, for {@code out}), {@code line} (the exact text), and either
 * {@code error} (the documented error the line must fail with) or, for a valid line, optionally {@code canonical} (the
 * bytes the codec writes when they differ from {@code line}).
 *
 * <p>{@code tests/values/achates-value-0.1-m4.ndjson} adds lines of {@code dir} {@code classes}: such a line has no {@code sig} and
 * no {@code line}, and a {@code classes} member, an array of {@code {name, kind, fields: [{name, type}]}}, the class table that
 * types every vector after it, up to the next {@code classes} line (docs/value-format.md section 11).
 * {@code tests/values/achates-value-0.1-m6.ndjson} adds the members {@code sealed} and {@code permitted} of a node's class entry.
 */
@Tag("fast")
class VectorTest {
  private record Vector(int number, String name, String dir, String sig, String post, String line, String canonical, String error, ClassTable classes) {}

  private static String str(java.util.Map<String, Json.Node> o, String key) {
    return o.get(key) instanceof Json.Str s ? s.value() : null;
  }

  private static final List<String> FILES = List.of("achates.vectors", "achates.vectors.m3", "achates.vectors.m4", "achates.vectors.m6");

  private static List<Vector> load() throws Exception {
    var vectors = new ArrayList<Vector>();
    for (var property : FILES) {
      load(property, vectors);
    }
    return vectors;
  }

  private static void load(String property, List<Vector> vectors) throws Exception {
    int n = 0;
    var classes = ClassTable.EMPTY;
    for (var text : ValueCodec.readLines(Path.of(System.getProperty(property)))) {
      n++;
      var obj = ((Json.Obj) Json.parse(text)).members();
      var known = java.util.Set.of("name", "dir", "sig", "post", "line", "canonical", "error", "classes");
      for (var k : obj.keySet()) {
        assertTrue(known.contains(k), "vector line " + n + ": unknown member " + k);
      }
      if ("classes".equals(str(obj, "dir"))) {
        classes = table((Json.Arr) obj.get("classes"));
        continue;
      }
      vectors.add(new Vector(n, str(obj, "name"), str(obj, "dir"), str(obj, "sig"), str(obj, "post"), str(obj, "line"), str(obj, "canonical"), str(obj, "error"), classes));
    }
  }

  private static ClassTable table(Json.Arr classes) {
    var layouts = new ArrayList<ClassTable.Layout>();
    for (var c : classes.items()) {
      var o = ((Json.Obj) c).members();
      var fields = new ArrayList<ClassTable.FieldDecl>();
      for (var f : ((Json.Arr) o.get("fields")).items()) {
        var fo = ((Json.Obj) f).members();
        fields.add(new ClassTable.FieldDecl(str(fo, "name"), str(fo, "type")));
      }
      var permitted = new ArrayList<String>();
      if (o.get("permitted") instanceof Json.Arr list) {
        for (var p : list.items()) {
          permitted.add(((Json.Str) p).value());
        }
      }
      boolean sealed = o.get("sealed") instanceof Json.Bool b && b.value();
      layouts.add(new ClassTable.Layout(str(o, "name"), ClassTable.Kind.byId(str(o, "kind")), fields, sealed, permitted));
    }
    return new ClassTable(layouts);
  }

  /** {@code (IJZ)J} as the parameter characters and the return character. */
  private static String[] sig(String sig) {
    int close = sig.indexOf(')');
    return new String[] {sig.substring(1, close), sig.substring(close + 1)};
  }

  private static void run(Vector v) throws ValueFormatException {
    var parts = sig(v.sig());
    if (v.dir().equals("in")) {
      var args = ValueCodec.decodeInput(v.line(), ValueCodec.parseTypes(parts[0], v.classes()), v.classes());
      assertEquals(v.canonical() == null ? v.line() : v.canonical(), ValueCodec.encodeInput(args), v.name());
    } else {
      ValueType ret = parts[1].equals("V") ? null : ValueType.ofDescriptor(parts[1], v.classes());
      var post = ValueCodec.parseTypes(v.post() == null ? "" : v.post(), v.classes());
      var outcome = ValueCodec.decodeOutcome(v.line(), ret, post, v.classes());
      assertEquals(v.canonical() == null ? v.line() : v.canonical(), ValueCodec.encodeOutcome(outcome), v.name());
    }
  }

  @Test
  void everyVectorBehavesAsItSays() throws Exception {
    var vectors = load();
    assertTrue(vectors.size() > 100, "the vector file is expected to be substantial");
    var names = new HashSet<String>();
    var failures = new ArrayList<String>();
    for (var v : vectors) {
      assertTrue(names.add(v.name()), "duplicate vector name " + v.name());
      try {
        run(v);
        if (v.error() != null) {
          failures.add(v.number() + " " + v.name() + ": expected " + v.error() + ", the line was accepted");
        }
      } catch (ValueFormatException e) {
        if (v.error() == null) {
          failures.add(v.number() + " " + v.name() + ": expected a valid line, got " + e.getMessage());
        } else if (e.code() != ErrorCode.byId(v.error())) {
          failures.add(v.number() + " " + v.name() + ": expected " + v.error() + ", got " + e.getMessage());
        }
      }
    }
    if (!failures.isEmpty()) {
      fail(String.join("\n", failures));
    }
  }

  @Test
  void theObjectVectorsAreReadAndCoverTheirErrors() throws Exception {
    var errors = EnumSet.noneOf(ErrorCode.class);
    int valid = 0;
    for (var v : load()) {
      if (v.name().startsWith("in-obj-") || v.name().startsWith("out-obj-")) {
        assertTrue(v.classes() != ClassTable.EMPTY, v.name() + " has a class table");
        if (v.error() == null) {
          valid++;
        } else {
          errors.add(ErrorCode.byId(v.error()));
        }
      }
    }
    assertTrue(valid >= 20, "valid object vectors: " + valid);
    assertEquals(EnumSet.of(ErrorCode.SYNTAX, ErrorCode.DUPLICATE_MEMBER, ErrorCode.UNKNOWN_MEMBER, ErrorCode.MISSING_MEMBER, ErrorCode.ARITY, ErrorCode.TYPE_MISMATCH,
        ErrorCode.NUMBER_FORMAT, ErrorCode.RANGE, ErrorCode.BAD_OUTCOME, ErrorCode.UNSUPPORTED_TYPE), errors);
  }

  @Test
  void theNodeVectorsAreReadAndTheirErrorsAreTheOnesOfSection15() throws Exception {
    var errors = EnumSet.noneOf(ErrorCode.class);
    var variants = new HashSet<String>();
    int valid = 0;
    for (var v : load()) {
      if (v.name().startsWith("in-node-") || v.name().startsWith("out-node-")) {
        assertTrue(v.classes() != ClassTable.EMPTY, v.name() + " has a class table");
        if (v.error() == null) {
          valid++;
          for (var variant : List.of("p.A", "p.B", "p.A2", "p.A3", "p.E1", "p.E2", "X", "Y")) {
            if (v.line().contains("{\"" + variant + "\":{")) {
              variants.add(variant);
            }
          }
        } else {
          errors.add(ErrorCode.byId(v.error()));
        }
      }
    }
    assertTrue(valid >= 20, "valid node vectors: " + valid);
    assertEquals(new HashSet<>(List.of("p.A", "p.B", "p.A2", "p.A3", "p.E1", "p.E2", "X", "Y")), variants, "every variant has a valid vector");
    assertEquals(EnumSet.of(ErrorCode.DUPLICATE_MEMBER, ErrorCode.UNKNOWN_MEMBER, ErrorCode.MISSING_MEMBER, ErrorCode.TYPE_MISMATCH,
        ErrorCode.NUMBER_FORMAT, ErrorCode.RANGE, ErrorCode.UNSUPPORTED_TYPE), errors);
  }

  @Test
  void everyErrorCodeHasAnInvalidVector() throws Exception {
    var seen = EnumSet.noneOf(ErrorCode.class);
    for (var v : load()) {
      if (v.error() != null) {
        seen.add(ErrorCode.byId(v.error()));
      }
    }
    assertEquals(EnumSet.allOf(ErrorCode.class), seen);
  }

  @Test
  void theEdgeValuesOfEachTypeAndEachOutcomeKindAreThere() throws Exception {
    var all = new StringBuilder();
    for (var v : load()) {
      all.append(v.line()).append('\n');
    }
    var text = all.toString();
    for (var needle : new String[] {
        "[0]", "[1]", "[-1]", "[2147483647]", "[-2147483648]",
        "\"0\"", "\"-9223372036854775808\"", "\"9223372036854775807\"",
        "\"9007199254740991\"", "\"9007199254740992\"", "\"9007199254740993\"",
        "\"ok\"", "\"throw\"", "\"timeout\":true", "\"div\":true", "\"fail\"", "[true]", "[false]"}) {
      assertTrue(text.contains(needle), "no vector line contains " + needle);
    }
  }

  @Test
  void theFilesAreUtf8AsciiWithOneNewlinePerLine() throws IOException {
    for (var property : FILES) {
      var bytes = java.nio.file.Files.readAllBytes(Path.of(System.getProperty(property)));
      assertTrue(bytes.length > 0 && bytes[bytes.length - 1] == '\n', property);
      for (var b : bytes) {
        assertTrue(b >= 0 && b != '\r', property + ": the vector file is ASCII with \\n line ends");
      }
    }
  }
}
