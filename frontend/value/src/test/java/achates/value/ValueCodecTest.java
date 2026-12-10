package achates.value;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class ValueCodecTest {
  private static final List<ValueType> IJZ = List.of(ValueType.INT, ValueType.LONG, ValueType.BOOLEAN);

  @Test
  void anInputRoundTripsEveryEdgeValueByteForByte() throws ValueFormatException {
    int[] ints = {0, 1, -1, Integer.MAX_VALUE, Integer.MIN_VALUE, 65535};
    long[] longs = {0, 1, -1, Long.MAX_VALUE, Long.MIN_VALUE, 1L << 53, (1L << 53) + 1, (1L << 53) - 1, -(1L << 53) - 1};
    for (int i : ints) {
      for (long l : longs) {
        var args = List.<Value>of(new Value.Int(i), new Value.Long(l), new Value.Bool(i < 0));
        var line = ValueCodec.encodeInput(args);
        assertEquals(args, ValueCodec.decodeInput(line, IJZ));
        assertEquals(line, ValueCodec.encodeInput(ValueCodec.decodeInput(line, IJZ)));
      }
    }
  }

  @Test
  void randomValuesRoundTripAndEqualValuesGiveEqualBytes() throws ValueFormatException {
    var rnd = new Random(42);
    for (int k = 0; k < 2000; k++) {
      var a = List.<Value>of(new Value.Int(rnd.nextInt()), new Value.Long(rnd.nextLong()), new Value.Bool(rnd.nextBoolean()));
      var b = List.<Value>of(new Value.Int(((Value.Int) a.get(0)).value()), new Value.Long(((Value.Long) a.get(1)).value()), a.get(2));
      assertEquals(ValueCodec.encodeInput(a), ValueCodec.encodeInput(b));
      assertEquals(a, ValueCodec.decodeInput(ValueCodec.encodeInput(a), IJZ));
    }
  }

  @Test
  void theSpellingOfOneLineIsFixed() {
    assertEquals(
        "{\"v\":\"achates-value/0.1\",\"args\":[-2147483648,\"9223372036854775807\",true]}",
        ValueCodec.encodeInput(List.of(new Value.Int(Integer.MIN_VALUE), new Value.Long(Long.MAX_VALUE), new Value.Bool(true))));
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":\"5\",\"post\":[]}", ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Long(5), List.of())));
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":null,\"post\":[]}", ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of())));
    assertEquals("{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.ArithmeticException\"}", ValueCodec.encodeOutcome(new Outcome.Threw("java.lang.ArithmeticException")));
    assertEquals("{\"v\":\"achates-value/0.1\",\"timeout\":true}", ValueCodec.encodeOutcome(new Outcome.Timeout()));
    assertEquals("{\"v\":\"achates-value/0.1\",\"div\":true}", ValueCodec.encodeOutcome(new Outcome.Div()));
    assertEquals("{\"v\":\"achates-value/0.1\",\"fail\":\"stack-overflow\"}", ValueCodec.encodeOutcome(new Outcome.Fail(Outcome.FailCode.STACK_OVERFLOW)));
  }

  @Test
  void anOutcomeKindIsNeverAValueOfTheResultType() throws ValueFormatException {
    // A thrown exception and an int result that happens to be 0 are different outcomes with different bytes.
    var threw = ValueCodec.decodeOutcome(ValueCodec.encodeOutcome(new Outcome.Threw("java.lang.ArithmeticException")), ValueType.INT, List.of());
    var zero = ValueCodec.decodeOutcome(ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(0), List.of())), ValueType.INT, List.of());
    assertTrue(threw instanceof Outcome.Threw);
    assertTrue(zero instanceof Outcome.Ok);
    assertFalse(threw.equals(zero));
  }

  @Test
  void aVoidReturnReadsAsNull() throws ValueFormatException {
    var o = (Outcome.Ok) ValueCodec.decodeOutcome("{\"v\":\"achates-value/0.1\",\"ok\":null,\"post\":[]}", null, List.of());
    assertNull(o.value());
  }

  @Test
  void anOutOfRangeValueIsAnErrorAndNeverWraps() {
    var e = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput("{\"v\":\"achates-value/0.1\",\"args\":[4294967296]}", List.of(ValueType.INT)));
    assertEquals(ErrorCode.RANGE, e.code());
    assertTrue(e.getMessage().startsWith("range: "));
  }

  @Test
  void theVersionErrorNamesBothVersions() {
    var e = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput("{\"v\":\"achates-value/7\",\"args\":[]}", List.of()));
    assertEquals(ErrorCode.VERSION, e.code());
    assertTrue(e.getMessage().contains("achates-value/7") && e.getMessage().contains(ValueCodec.VERSION));
  }

  @Test
  void anIntegerThatIsNotCanonicalIsNotReadAsOne() {
    for (var text : new String[] {"1.0", "1e0", "-0", "10E-1"}) {
      var e = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput("{\"v\":\"achates-value/0.1\",\"args\":[" + text + "]}", List.of(ValueType.INT)));
      assertEquals(ErrorCode.NUMBER_FORMAT, e.code(), text);
    }
  }

  @Test
  void deeplyNestedInputIsASyntaxErrorNotAStackOverflow() {
    var deep = "[".repeat(10_000);
    var e = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput("{\"v\":\"achates-value/0.1\",\"args\":" + deep + "}", List.of()));
    assertEquals(ErrorCode.SYNTAX, e.code());
  }

  @Test
  void anErrorIsReportedByLine(@TempDir Path tmp) throws IOException {
    var file = tmp.resolve("in.ndjson");
    Files.writeString(file, "{\"v\":\"achates-value/0.1\",\"args\":[1]}\n{\"v\":\"achates-value/0.1\",\"args\":[x]}\n");
    var lines = ValueCodec.readLines(file);
    assertEquals(2, lines.size());
    var e = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(lines.get(1), List.of(ValueType.INT)));
    assertTrue(e.atLine(2).getMessage().startsWith("line 2: syntax: "));
    assertEquals(ErrorCode.SYNTAX, e.atLine(2).code());
  }

  @Test
  void aBlankLineInTheMiddleIsALineAndAFinalNewlineIsNot(@TempDir Path tmp) throws IOException {
    var file = tmp.resolve("x.ndjson");
    Files.writeString(file, "a\n\nb\n");
    assertEquals(List.of("a", "", "b"), ValueCodec.readLines(file));
    Files.writeString(file, "a\nb");
    assertEquals(List.of("a", "b"), ValueCodec.readLines(file));
    Files.write(file, new byte[] {(byte) 0xff, '\n'});
    assertThrows(IOException.class, () -> ValueCodec.readLines(file));
  }

  @Test
  void aThrownClassMustBeRepresentable() {
    assertTrue(Outcome.Threw.isClassName("java.lang.ArithmeticException"));
    assertTrue(Outcome.Threw.isClassName("p.Outer$Inner"));
    assertFalse(Outcome.Threw.isClassName(""));
    assertFalse(Outcome.Threw.isClassName("p/Q"));
    assertThrows(IllegalArgumentException.class, () -> new Outcome.Threw("p.É"));
  }

  @Test
  void theClassNameGrammarIsTheOldRegularExpressions() {
    for (var ok : List.of("A", "_", "$", "a.b", "a1.$b_.C2", "p.Outer$Inner", "java.lang.ArithmeticException")) {
      assertTrue(Outcome.Threw.isClassName(ok), ok);
    }
    for (var bad : List.of("", ".", "a.", ".a", "a..b", "1a", "a.1b", "a b", "a-b", "a/b", "a;", "é", "a.é", "a\n")) {
      assertFalse(Outcome.Threw.isClassName(bad), bad);
    }
    // the same verdicts as the expression it replaces, on every short string over the characters that matter
    var re = java.util.regex.Pattern.compile("[A-Za-z_$][A-Za-z0-9_$]*(\\.[A-Za-z_$][A-Za-z0-9_$]*)*");
    var alphabet = new char[] {'a', 'Z', '_', '$', '0', '.', '-', 'é'};
    var s = new char[5];
    for (int len = 0; len <= 5; len++) {
      for (long n = 0; n < Math.pow(alphabet.length, len); n++) {
        long m = n;
        for (int k = 0; k < len; k++) {
          s[k] = alphabet[(int) (m % alphabet.length)];
          m /= alphabet.length;
        }
        var name = new String(s, 0, len);
        assertEquals(re.matcher(name).matches(), Outcome.Threw.isClassName(name), name);
      }
    }
  }

  @Test
  void aVeryLongClassNameIsJudgedWithoutOverflowingTheStack() throws Exception {
    var name = "a.".repeat(2_500) + "b";
    assertTrue(Outcome.Threw.isClassName(name));
    assertTrue(Outcome.Threw.isClassName("a".repeat(1_000_000)));
    assertFalse(Outcome.Threw.isClassName(name + "."));
    assertFalse(Outcome.Threw.isClassName(name + "-"));
    assertEquals(name, new Outcome.Threw(name).exceptionClass());
    // and through the codec: a line that carries it is read, not a stack overflow
    var line = "{\"v\":\"achates-value/0.1\",\"throw\":\"" + name + "\"}";
    assertEquals(new Outcome.Threw(name), ValueCodec.decodeOutcome(line, ValueType.INT, List.of()));
  }

  @Test
  void aUEscapeTakesAsciiHexDigitsOnly() throws Exception {
    var fullwidth = "\uFF10\uFF10\uFF13\uFF11";
    var e = assertThrows(ValueFormatException.class,
        () -> ValueCodec.decodeInput("{\"v\":\"achates-value/0.1\",\"args\":[\"\\u" + fullwidth + "\"]}", List.of(ValueType.LONG)));
    assertEquals(ErrorCode.SYNTAX, e.code());
    // a digit of another script, a letter just outside a-f, and a sign
    for (var bad : List.of("\u0660\u0660\u0660\u0660", "00g0", "+031", "00 1")) {
      var f = assertThrows(ValueFormatException.class,
          () -> ValueCodec.decodeInput("{\"v\":\"achates-value/0.1\",\"args\":[\"\\u" + bad + "\"]}", List.of(ValueType.LONG)));
      assertEquals(ErrorCode.SYNTAX, f.code(), bad);
    }
    // ASCII digits of either case still read: \u0031 is "1"
    assertEquals(List.of(new Value.Long(1)),
        ValueCodec.decodeInput("{\"v\":\"achates-value/0.1\",\"args\":[\"\\u0031\"]}", List.of(ValueType.LONG)));
  }

  // ---- M3: B, S, C, arrays, post ------------------------------------------------------------------------------------

  private static String in(String args) {
    return "{\"v\":\"achates-value/0.1\",\"args\":[" + args + "]}";
  }

  private static ErrorCode errorOf(String line, String descriptors) {
    return assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(line, ValueCodec.parseTypes(descriptors))).code();
  }

  @Test
  void descriptorsOfPrimitivesAndArraysAreRead() throws ValueFormatException {
    assertEquals(ValueType.CHAR, ValueType.ofDescriptor("C"));
    assertEquals(new ValueType.Array(new ValueType.Array(ValueType.LONG)), ValueType.ofDescriptor("[[J"));
    assertEquals(List.of(ValueType.INT, new ValueType.Array(ValueType.BYTE), ValueType.BOOLEAN, new ValueType.Array(new ValueType.Array(ValueType.SHORT))),
        ValueCodec.parseTypes("I[BZ[[S"));
    for (var d : new String[] {"Z", "B", "S", "C", "I", "J", "[Z", "[[[C", "[".repeat(30) + "J"}) {
      assertEquals(d, ValueType.ofDescriptor(d).descriptor());
    }
  }

  @Test
  void otherDescriptorsAreUnsupported() {
    for (var d : new String[] {"F", "D", "V", "Ljava/lang/String;", "[Ljava/lang/String;", "[", "[F", "[".repeat(31) + "I", "II"}) {
      var e = assertThrows(ValueFormatException.class, () -> ValueType.ofDescriptor(d), d);
      assertEquals(ErrorCode.UNSUPPORTED_TYPE, e.code(), d);
    }
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> ValueCodec.parseTypes("I[")).code());
  }

  @Test
  void narrowScalarsAreReadInTheirOwnRange() throws ValueFormatException {
    var edges = new Object[][] {{"B", -128, 127}, {"S", -32768, 32767}, {"C", 0, 65535}};
    for (var e : edges) {
      var d = (String) e[0];
      int lo = (Integer) e[1];
      int hi = (Integer) e[2];
      for (int x : new int[] {lo, lo + 1, 0, hi - 1, hi}) {
        assertEquals(List.of(new Value.Int(x)), ValueCodec.decodeInput(in("" + x), ValueCodec.parseTypes(d)), d + " " + x);
      }
      assertEquals(ErrorCode.RANGE, errorOf(in("" + (lo - 1)), d), d + " below");
      assertEquals(ErrorCode.RANGE, errorOf(in("" + (hi + 1)), d), d + " above");
      assertEquals(ErrorCode.RANGE, errorOf(in("[" + (hi + 1) + "]"), "[" + d), d + " in an array");
    }
    assertEquals(ErrorCode.TYPE_MISMATCH, errorOf(in("\"1\""), "B"));
    assertEquals(ErrorCode.TYPE_MISMATCH, errorOf(in("true"), "C"));
    assertEquals(ErrorCode.NUMBER_FORMAT, errorOf(in("1.0"), "S"));
  }

  /** A random datum of {@code type}: nulls only where {@code nulls}. */
  private static Datum random(ValueType type, Random rnd, boolean nulls) {
    if (type instanceof ValueType.Array a) {
      if (nulls && rnd.nextInt(5) == 0) {
        return Datum.NULL;
      }
      var elements = new java.util.ArrayList<Datum>();
      for (int k = rnd.nextInt(5); k > 0; k--) {
        elements.add(random(a.element(), rnd, nulls));
      }
      return new Datum.Arr(elements);
    }
    var p = (ValueType.Prim) type;
    return switch (p) {
      case BOOLEAN -> new Value.Bool(rnd.nextBoolean());
      case LONG -> new Value.Long(rnd.nextLong());
      default -> new Value.Int((int) (p.min() + Math.floorMod(rnd.nextLong(), p.max() - p.min() + 1)));
    };
  }

  @Test
  void randomArraysRoundTripByteForByte() throws ValueFormatException {
    var rnd = new Random(7);
    for (var d : new String[] {"[Z", "[B", "[S", "[C", "[I", "[J", "[[B", "[[[J", "[[Z"}) {
      var type = ValueType.ofDescriptor(d);
      for (int k = 0; k < 300; k++) {
        var args = List.of(random(type, rnd, true), random(ValueType.INT, rnd, false), random(type, rnd, false));
        var types = List.of(type, ValueType.INT, type);
        var line = ValueCodec.encodeInput(args);
        assertEquals(args, ValueCodec.decodeInput(line, types), d);
        assertEquals(line, ValueCodec.encodeInput(ValueCodec.decodeInput(line, types)), d);
      }
    }
  }

  @Test
  void theSpellingOfArraysIsFixed() throws ValueFormatException {
    var row1 = new Datum.Arr(List.of(new Value.Int(1), new Value.Int(-2)));
    var args = List.<Datum>of(new Datum.Arr(List.of(row1, Datum.NULL, new Datum.Arr(List.of()))), new Datum.Arr(List.of(new Value.Long(5))), Datum.NULL, new Datum.Arr(List.of(new Value.Bool(true))));
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[[[1,-2],null,[]],[\"5\"],null,[true]]}", ValueCodec.encodeInput(args));
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":null,\"post\":[[1,-2]]}", ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of(row1))));
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":null,\"post\":[]}", ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of())));
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":null,\"post\":[]}", ValueCodec.encodeOutcome(new Outcome.Ok(Datum.NULL, List.of())),
        "a null array and a void return are both written null: the reader tells them apart by the return type");
  }

  @Test
  void aNullArrayAndAVoidReturnAreToldApartByTheReturnType() throws ValueFormatException {
    var line = "{\"v\":\"achates-value/0.1\",\"ok\":null,\"post\":[]}";
    assertNull(((Outcome.Ok) ValueCodec.decodeOutcome(line, null, List.of())).value());
    assertEquals(Datum.NULL, ((Outcome.Ok) ValueCodec.decodeOutcome(line, ValueType.ofDescriptor("[I"), List.of())).value());
    assertEquals(ErrorCode.TYPE_MISMATCH, assertThrows(ValueFormatException.class, () -> ValueCodec.decodeOutcome(line, ValueType.INT, List.of())).code());
  }

  @Test
  void postHoldsTheWrittenParametersOnly() throws ValueFormatException {
    var post = ValueCodec.parseTypes("[I[[B");
    var line = "{\"v\":\"achates-value/0.1\",\"ok\":\"7\",\"post\":[[1,2],[[3],null]]}";
    var ok = (Outcome.Ok) ValueCodec.decodeOutcome(line, ValueType.LONG, post);
    assertEquals(new Value.Long(7), ok.value());
    assertEquals(List.of(new Datum.Arr(List.of(new Value.Int(1), new Value.Int(2))), new Datum.Arr(List.of(new Datum.Arr(List.of(new Value.Int(3))), Datum.NULL))), ok.post());
    assertEquals(line, ValueCodec.encodeOutcome(ok));
    assertEquals(ErrorCode.ARITY, assertThrows(ValueFormatException.class, () -> ValueCodec.decodeOutcome(line, ValueType.LONG, List.of(ValueType.ofDescriptor("[I")))).code());
    assertEquals(ErrorCode.TYPE_MISMATCH, assertThrows(ValueFormatException.class, () -> ValueCodec.decodeOutcome(line, ValueType.LONG, ValueCodec.parseTypes("[I[B"))).code());
  }

  @Test
  void anArrayOfThirtyDimensionsFitsTheLineAndOneMoreIsRefused() throws ValueFormatException {
    var type = ValueType.ofDescriptor("[".repeat(30) + "I");
    Datum d = new Datum.Arr(List.of(new Value.Int(1)));
    for (int k = 1; k < 30; k++) {
      d = new Datum.Arr(List.of(d));
    }
    var line = ValueCodec.encodeInput(List.of(d));
    assertEquals(List.of(d), ValueCodec.decodeInput(line, List.of(type)));
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> ValueType.ofDescriptor("[".repeat(31) + "I")).code());
  }
}
