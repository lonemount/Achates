package achates.value;

import java.io.IOException;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Reads and writes the lines of {@code docs/value-format.md}. Decoding is type-directed (the caller gives the types
 * from the method descriptor), a value outside its type is an error and never wrapped, and equal values are written as
 * identical bytes: members in the documented order, no whitespace, no trailing newline (the caller adds {@code \n}).
 */
public final class ValueCodec {
  /** The version string on every line. */
  public static final String VERSION = "achates-value/0.1";

  private static final BigInteger LONG_MIN = BigInteger.valueOf(Long.MIN_VALUE);
  private static final BigInteger LONG_MAX = BigInteger.valueOf(Long.MAX_VALUE);
  private static final Set<String> OUTCOME_KEYS = Set.of("ok", "throw", "timeout", "div", "fail");

  private ValueCodec() {}

  /** The types of a string of descriptors such as {@code "IJZ"} or {@code "[IJ[[B"}. */
  public static List<ValueType> parseTypes(String descriptors) throws ValueFormatException {
    return ValueType.ofDescriptors(descriptors);
  }

  /** As {@link #parseTypes(String)}, with {@code Lp/A;} read for each codable class {@code p.A} of {@code classes} (section 5). */
  public static List<ValueType> parseTypes(String descriptors, ClassTable classes) throws ValueFormatException {
    return ValueType.ofDescriptors(descriptors, classes);
  }

  // ---- input lines ------------------------------------------------------------------------------------------------

  /** Decodes {@code {"v":…,"args":[…]}} against the parameter types. */
  public static List<Datum> decodeInput(String line, List<ValueType> params) throws ValueFormatException {
    return decodeInput(line, params, ClassTable.EMPTY);
  }

  /** As {@link #decodeInput(String, List)}, for parameters that may be objects of the classes of {@code classes}. */
  public static List<Datum> decodeInput(String line, List<ValueType> params, ClassTable classes) throws ValueFormatException {
    var obj = object(line);
    checkVersion(obj);
    checkMembers(obj, Set.of("v", "args"));
    var args = obj.get("args");
    if (args == null) {
      throw new ValueFormatException(ErrorCode.MISSING_MEMBER, "args");
    }
    if (!(args instanceof Json.Arr arr)) {
      throw new ValueFormatException(ErrorCode.TYPE_MISMATCH, "args is not an array");
    }
    return values(arr, params, "args", classes);
  }

  /** Writes an input line. */
  public static String encodeInput(List<? extends Datum> args) {
    var sb = new StringBuilder("{\"v\":\"").append(VERSION).append("\",\"args\":");
    writeValues(sb, args, 1);
    return sb.append('}').toString();
  }

  // ---- output lines -----------------------------------------------------------------------------------------------

  /**
   * Decodes an output line. {@code ret} is the return type, or {@code null} for a {@code void} method; {@code post}
   * are the types of the written parameters, in order (docs/value-format.md section 6).
   */
  public static Outcome decodeOutcome(String line, ValueType ret, List<ValueType> post) throws ValueFormatException {
    return decodeOutcome(line, ret, post, ClassTable.EMPTY);
  }

  /**
   * As {@link #decodeOutcome(String, ValueType, List)}, for a result and written parameters that may be objects of the classes of
   * {@code classes}. A constructor's {@code ret} is the type of its class: the constructed object is the result (section 5).
   */
  public static Outcome decodeOutcome(String line, ValueType ret, List<ValueType> post, ClassTable classes) throws ValueFormatException {
    var obj = object(line);
    checkVersion(obj);
    var allowed = Set.of("v", "ok", "post", "throw", "timeout", "div", "fail");
    checkMembers(obj, allowed);
    var kinds = new ArrayList<String>();
    for (var k : obj.keySet()) {
      if (OUTCOME_KEYS.contains(k)) {
        kinds.add(k);
      }
    }
    if (kinds.size() != 1) {
      throw new ValueFormatException(ErrorCode.BAD_OUTCOME, kinds.isEmpty() ? "no outcome member" : "more than one outcome member: " + kinds);
    }
    var kind = kinds.get(0);
    if (obj.containsKey("post") && !kind.equals("ok")) {
      throw new ValueFormatException(ErrorCode.BAD_OUTCOME, "post beside " + kind);
    }
    var node = obj.get(kind);
    switch (kind) {
      case "ok":
        if (!obj.containsKey("post")) {
          throw new ValueFormatException(ErrorCode.MISSING_MEMBER, "post");
        }
        if (!(obj.get("post") instanceof Json.Arr postArr)) {
          throw new ValueFormatException(ErrorCode.TYPE_MISMATCH, "post is not an array");
        }
        Datum value = null;
        if (ret == null) {
          if (!(node instanceof Json.Null)) {
            throw new ValueFormatException(ErrorCode.TYPE_MISMATCH, "ok of a void method is not null");
          }
        } else {
          value = value(node, ret, "ok", classes);
        }
        return new Outcome.Ok(value, values(postArr, post, "post", classes));
      case "throw":
        if (!(node instanceof Json.Str s)) {
          throw new ValueFormatException(ErrorCode.TYPE_MISMATCH, "throw is not a string");
        }
        if (!Outcome.Threw.isClassName(s.value())) {
          throw new ValueFormatException(ErrorCode.BAD_CLASS_NAME, "\"" + s.value() + "\"");
        }
        return new Outcome.Threw(s.value());
      case "timeout":
        mustBeTrue(node, "timeout");
        return new Outcome.Timeout();
      case "div":
        mustBeTrue(node, "div");
        return new Outcome.Div();
      default:
        if (!(node instanceof Json.Str s)) {
          throw new ValueFormatException(ErrorCode.TYPE_MISMATCH, "fail is not a string");
        }
        return new Outcome.Fail(Outcome.FailCode.byId(s.value()));
    }
  }

  /** Writes an output line. */
  public static String encodeOutcome(Outcome outcome) {
    var sb = new StringBuilder("{\"v\":\"").append(VERSION).append('"');
    switch (outcome) {
      case Outcome.Ok ok -> {
        sb.append(",\"ok\":");
        if (ok.value() == null) {
          sb.append("null");
        } else {
          writeValue(sb, ok.value(), 1);
        }
        sb.append(",\"post\":");
        writeValues(sb, ok.post(), 1);
      }
      case Outcome.Threw t -> sb.append(",\"throw\":\"").append(t.exceptionClass()).append('"');
      case Outcome.Timeout t -> sb.append(",\"timeout\":true");
      case Outcome.Div d -> sb.append(",\"div\":true");
      case Outcome.Fail f -> sb.append(",\"fail\":\"").append(f.code().id()).append('"');
    }
    return sb.append('}').toString();
  }

  // ---- files ------------------------------------------------------------------------------------------------------

  /**
   * The lines of an NDJSON file, UTF-8, split at {@code \n}. A final {@code \n} ends the last line; it does not start
   * another. A malformed byte sequence is an error rather than a replacement character.
   */
  public static List<String> readLines(Path file) throws IOException {
    var bytes = Files.readAllBytes(file);
    String text;
    try {
      text = StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(bytes)).toString();
    } catch (java.nio.charset.CharacterCodingException e) {
      throw new IOException(file + ": not valid UTF-8", e);
    }
    var lines = new ArrayList<>(List.of(text.split("\n", -1)));
    if (!lines.isEmpty() && lines.get(lines.size() - 1).isEmpty()) {
      lines.remove(lines.size() - 1);
    }
    return lines;
  }

  // ---- values -----------------------------------------------------------------------------------------------------

  private static Map<String, Json.Node> object(String line) throws ValueFormatException {
    if (!(Json.parse(line) instanceof Json.Obj obj)) {
      throw new ValueFormatException(ErrorCode.SYNTAX, "the line is not a JSON object");
    }
    return obj.members();
  }

  private static void checkVersion(Map<String, Json.Node> obj) throws ValueFormatException {
    var v = obj.get("v");
    if (v == null) {
      throw new ValueFormatException(ErrorCode.VERSION, "no \"v\"; this reader knows " + VERSION);
    }
    if (!(v instanceof Json.Str s)) {
      throw new ValueFormatException(ErrorCode.VERSION, "\"v\" is not a string; this reader knows " + VERSION);
    }
    if (!s.value().equals(VERSION)) {
      throw new ValueFormatException(ErrorCode.VERSION, "the line is \"" + s.value() + "\"; this reader knows " + VERSION);
    }
  }

  private static void checkMembers(Map<String, Json.Node> obj, Set<String> allowed) throws ValueFormatException {
    for (var k : obj.keySet()) {
      if (!allowed.contains(k)) {
        throw new ValueFormatException(ErrorCode.UNKNOWN_MEMBER, "\"" + k + "\"");
      }
    }
  }

  private static void mustBeTrue(Json.Node node, String what) throws ValueFormatException {
    if (!(node instanceof Json.Bool b) || !b.value()) {
      throw new ValueFormatException(ErrorCode.TYPE_MISMATCH, what + " is not true");
    }
  }

  private static List<Datum> values(Json.Arr arr, List<ValueType> types, String what, ClassTable classes) throws ValueFormatException {
    if (arr.items().size() != types.size()) {
      throw new ValueFormatException(ErrorCode.ARITY, what + " has " + arr.items().size() + " values, the signature has " + types.size());
    }
    var out = new ArrayList<Datum>();
    for (int k = 0; k < types.size(); k++) {
      out.add(value(arr.items().get(k), types.get(k), what + "[" + k + "]", classes));
    }
    return out;
  }

  private static Datum value(Json.Node node, ValueType type, String where, ClassTable classes) throws ValueFormatException {
    if (type instanceof ValueType.Obj obj) {
      if (node instanceof Json.Null) {
        return Datum.NULL;
      }
      if (classes.isNode(obj)) {
        return variant(node, obj, where, classes);
      }
      if (!(node instanceof Json.Obj o)) {
        throw mismatch(where, "a JSON object or null");
      }
      return object(o, obj, where, classes);
    }
    if (type instanceof ValueType.Array array) {
      if (node instanceof Json.Null) {
        return Datum.NULL;
      }
      if (!(node instanceof Json.Arr arr)) {
        throw mismatch(where, "a JSON array or null");
      }
      var elements = new ArrayList<Datum>(arr.items().size());
      for (int k = 0; k < arr.items().size(); k++) {
        elements.add(value(arr.items().get(k), array.element(), where + "[" + k + "]", classes));
      }
      return new Datum.Arr(elements);
    }
    switch ((ValueType.Prim) type) {
      case BOOLEAN:
        if (node instanceof Json.Bool b) {
          return new Value.Bool(b.value());
        }
        throw mismatch(where, "true or false");
      case LONG:
        if (node instanceof Json.Str s) {
          return new Value.Long(BigIntegers.toLong(integer(decimal(s.value(), where), where), where));
        }
        throw mismatch(where, "a decimal string");
      default:
        if (node instanceof Json.Num n) {
          return new Value.Int(BigIntegers.toInt(integer(n.text(), where), (ValueType.Prim) type, where));
        }
        throw mismatch(where, "a JSON integer");
    }
  }

  /** The object of the class {@code obj}, which is not a node: its members are exactly its fields (section 5). */
  private static Datum.Obj object(Json.Obj o, ValueType.Obj obj, String where, ClassTable classes) throws ValueFormatException {
    var fields = classes.fields(obj);
    for (var k : o.members().keySet()) {
      if (fields.stream().noneMatch(f -> f.name().equals(k))) {
        throw new ValueFormatException(ErrorCode.UNKNOWN_MEMBER, where + ": \"" + k + "\" is no field of " + obj.name());
      }
    }
    for (var f : fields) {
      if (!o.members().containsKey(f.name())) {
        throw new ValueFormatException(ErrorCode.MISSING_MEMBER, where + ": field " + f.name() + " of " + obj.name());
      }
    }
    var members = new ArrayList<Datum.Obj.Member>(fields.size());
    for (var f : fields) {
      members.add(new Datum.Obj.Member(f.name(), value(o.members().get(f.name()), f.type(), where + "." + f.name(), classes)));
    }
    return new Datum.Obj(members);
  }

  /**
   * A value of a node that is not null (section 15): one member, named by the binary name of a variant of the node, whose value is that
   * variant's object. The class is chosen before any field is read. A value that is no object is {@code type-mismatch}; none or more than
   * one member is {@code missing-member} or {@code unknown-member}, a name that is no variant is {@code unknown-member}, and a payload that is
   * no object (null too) is {@code type-mismatch}, in that order.
   */
  private static Datum variant(Json.Node node, ValueType.Obj obj, String where, ClassTable classes) throws ValueFormatException {
    if (!(node instanceof Json.Obj o)) {
      throw mismatch(where, "a JSON object with the class of a variant of " + obj.name() + ", or null");
    }
    if (o.members().isEmpty()) {
      throw new ValueFormatException(ErrorCode.MISSING_MEMBER, where + ": the class of a variant of " + obj.name());
    }
    if (o.members().size() > 1) {
      throw new ValueFormatException(ErrorCode.UNKNOWN_MEMBER, where + ": expected one member, the class of a variant of " + obj.name());
    }
    var entry = o.members().entrySet().iterator().next();
    var name = entry.getKey();
    if (!classes.variants(obj).contains(name)) {
      throw new ValueFormatException(ErrorCode.UNKNOWN_MEMBER, where + ": \"" + name + "\" is no variant of " + obj.name());
    }
    if (!(entry.getValue() instanceof Json.Obj payload)) {
      throw mismatch(where + "." + name, "a JSON object");
    }
    return object(payload, new ValueType.Obj(name), where + "." + name, classes).asVariant(name);
  }

  private static ValueFormatException mismatch(String where, String expected) {
    return new ValueFormatException(ErrorCode.TYPE_MISMATCH, where + " is not " + expected);
  }

  /** The text of a JSON number as an integer: no fraction, no exponent, not {@code -0}. */
  private static BigInteger integer(String text, String where) throws ValueFormatException {
    if (text.indexOf('.') >= 0 || text.indexOf('e') >= 0 || text.indexOf('E') >= 0 || text.equals("-0")) {
      throw new ValueFormatException(ErrorCode.NUMBER_FORMAT, where + ": " + text + " is not a canonical integer");
    }
    return new BigInteger(text);
  }

  /** The text of a decimal string: {@code -?(0|[1-9][0-9]*)}, not {@code -0}; returned for {@link #integer}. */
  private static String decimal(String text, String where) throws ValueFormatException {
    int k = text.startsWith("-") ? 1 : 0;
    boolean ok = text.length() > k && !text.equals("-0");
    for (int j = k; ok && j < text.length(); j++) {
      ok = text.charAt(j) >= '0' && text.charAt(j) <= '9';
    }
    if (ok && text.charAt(k) == '0' && text.length() > k + 1) {
      ok = false;
    }
    if (!ok) {
      throw new ValueFormatException(ErrorCode.NUMBER_FORMAT, where + ": \"" + text + "\" is not a canonical decimal integer");
    }
    return text;
  }

  /** Writers stay inside the nesting that readers accept (section 9): a value at {@code depth} over {@link Json#MAX_DEPTH} is an error of the writer. */
  private static void writeValues(StringBuilder sb, List<? extends Datum> values, int depth) {
    if (depth > Json.MAX_DEPTH) {
      throw new IllegalArgumentException("nesting deeper than " + Json.MAX_DEPTH);
    }
    sb.append('[');
    for (int k = 0; k < values.size(); k++) {
      if (k > 0) {
        sb.append(',');
      }
      writeValue(sb, values.get(k), depth + 1);
    }
    sb.append(']');
  }

  private static void writeValue(StringBuilder sb, Datum v, int depth) {
    if (depth > Json.MAX_DEPTH) {
      throw new IllegalArgumentException("nesting deeper than " + Json.MAX_DEPTH);
    }
    switch (v) {
      case Value.Bool b -> sb.append(b.value());
      case Value.Int i -> sb.append(i.value());
      case Value.Long l -> sb.append('"').append(l.value()).append('"');
      case Datum.Arr a -> writeValues(sb, a.elements(), depth);
      case Datum.Obj o -> {
        if (o.variant() != null) {
          // The value of a node: the class of the variant is the one member, and the object is its value (section 15).
          sb.append("{\"").append(o.variant()).append("\":");
          writeValue(sb, o.asVariantless(), depth + 1);
          sb.append('}');
        } else {
          sb.append('{');
          for (int k = 0; k < o.members().size(); k++) {
            if (k > 0) {
              sb.append(',');
            }
            sb.append('"').append(o.members().get(k).name()).append("\":");
            writeValue(sb, o.members().get(k).value(), depth + 1);
          }
          sb.append('}');
        }
      }
      case Datum.Null n -> sb.append("null");
    }
  }

  /** Range checks, kept apart so that nothing narrows a {@code BigInteger} by a cast. */
  private static final class BigIntegers {
    /** The value of an integer type no wider than {@code int}: {@code byte}, {@code short}, {@code char} or {@code int}. */
    static int toInt(BigInteger v, ValueType.Prim type, String where) throws ValueFormatException {
      if (v.compareTo(BigInteger.valueOf(type.min())) < 0 || v.compareTo(BigInteger.valueOf(type.max())) > 0) {
        throw new ValueFormatException(ErrorCode.RANGE, where + ": " + v + " is outside " + type.name().toLowerCase(java.util.Locale.ROOT));
      }
      return v.intValueExact();
    }

    static long toLong(BigInteger v, String where) throws ValueFormatException {
      if (v.compareTo(LONG_MIN) < 0 || v.compareTo(LONG_MAX) > 0) {
        throw new ValueFormatException(ErrorCode.RANGE, where + ": " + v + " is outside long");
      }
      return v.longValueExact();
    }
  }
}
