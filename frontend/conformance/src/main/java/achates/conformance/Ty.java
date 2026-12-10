package achates.conformance;

import achates.value.Datum;
import achates.value.ErrorCode;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import java.math.BigInteger;
import java.util.List;
import java.util.Optional;
import java.util.regex.Pattern;

/**
 * The value types of a case file (docs/conformance-format.md section 2): {@code boolean}, {@code byte}, {@code short}, {@code char},
 * {@code int}, {@code long}, and arrays of them ({@code int[]}, {@code long[][]}). A scalar is held as a {@code long} (a boolean is 0
 * or 1) and spelled as docs/value-format.md section 3 does; an array is a {@link Datum}, spelled as section 4 does, in one token (no
 * blanks).
 */
public final class Ty {
  public static final Ty INT = scalar("int", ValueType.INT, Integer.MIN_VALUE, Integer.MAX_VALUE);
  public static final Ty LONG = scalar("long", ValueType.LONG, Long.MIN_VALUE, Long.MAX_VALUE);
  public static final Ty BOOLEAN = scalar("boolean", ValueType.BOOLEAN, 0, 1);
  /** Also the type of the immediate of {@code wide iinc}, which a line writes as an {@code int} ({@link Op#axisTypes()}). */
  public static final Ty SHORT = scalar("short", ValueType.SHORT, Short.MIN_VALUE, Short.MAX_VALUE);
  public static final Ty BYTE = scalar("byte", ValueType.BYTE, Byte.MIN_VALUE, Byte.MAX_VALUE);
  public static final Ty CHAR = scalar("char", ValueType.CHAR, 0, 65535);

  private static final Pattern DECIMAL = Pattern.compile("0|-?[1-9][0-9]*");
  private static final Pattern ARRAY_NAME = Pattern.compile("(boolean|byte|short|char|int|long)((?:\\[\\])+)");

  private final String typeName;
  private final ValueType value;
  private final long min;
  private final long max;

  private Ty(String typeName, ValueType value, long min, long max) {
    this.typeName = typeName;
    this.value = value;
    this.min = min;
    this.max = max;
  }

  private static Ty scalar(String name, ValueType value, long min, long max) {
    return new Ty(name, value, min, max);
  }

  /** The array type of {@code element} with one more dimension: {@code array(INT)} is {@code int[]}. */
  public static Ty array(Ty element) {
    return new Ty(element.typeName + "[]", new ValueType.Array(element.value), 0, 0);
  }

  /** The array type of {@code base} with {@code dimensions} dimensions: {@code array(INT, 2)} is {@code int[][]}. */
  public static Ty array(Ty base, int dimensions) {
    Ty t = base;
    for (int k = 0; k < dimensions; k++) {
      t = array(t);
    }
    return t;
  }

  public String typeName() {
    return typeName;
  }

  /** The least value of a scalar type; 0 for an array type. */
  public long min() {
    return min;
  }

  /** The greatest value of a scalar type; 0 for an array type. */
  public long max() {
    return max;
  }

  /** Whether this is an array type, whose values are {@link Datum}s and not {@code long}s. */
  public boolean isArray() {
    return value instanceof ValueType.Array;
  }

  /** The type that the value format reads and writes this as. */
  public ValueType valueType() {
    return value;
  }

  /** The type called {@code name}: a scalar, or {@code <scalar>[]…}; or empty. */
  public static Optional<Ty> byName(String name) {
    for (Ty t : List.of(INT, LONG, BOOLEAN, SHORT, BYTE, CHAR)) {
      if (t.typeName.equals(name)) {
        return Optional.of(t);
      }
    }
    var m = ARRAY_NAME.matcher(name);
    if (m.matches()) {
      int dims = m.group(2).length() / 2;
      if (dims <= ValueType.MAX_DIMENSIONS) {
        return byName(m.group(1)).map(base -> array(base, dims));
      }
    }
    return Optional.empty();
  }

  /** Whether {@code v} is a value of this scalar type. */
  public boolean contains(long v) {
    return v >= min && v <= max;
  }

  @Override
  public boolean equals(Object o) {
    return o instanceof Ty t && t.typeName.equals(typeName);
  }

  @Override
  public int hashCode() {
    return typeName.hashCode();
  }

  @Override
  public String toString() {
    return typeName;
  }

  /** A problem with one token: the rule it breaks and a message. */
  public static final class TokenException extends Exception {
    private static final long serialVersionUID = 1L;
    private final String rule;

    TokenException(String rule, String message) {
      super(message);
      this.rule = rule;
    }

    public String rule() {
      return rule;
    }
  }

  /** Reads one token of a value of this scalar type: a JSON integer, a JSON string of a decimal integer (long), or true/false. */
  public long parse(String token) throws TokenException {
    if (isArray()) {
      throw new IllegalStateException(typeName + " is an array type: use parseArray");
    }
    if (this == BOOLEAN) {
      if (token.equals("true")) {
        return 1;
      }
      if (token.equals("false")) {
        return 0;
      }
      throw new TokenException("bad-token", "'" + token + "' is not a boolean (true or false)");
    }
    if (this == LONG) {
      if (token.length() < 2 || token.charAt(0) != '"' || token.charAt(token.length() - 1) != '"') {
        throw new TokenException(
            "bad-token", "'" + token + "' is not a long: a long is a JSON string of a decimal integer, such as \"-5\"");
      }
      return decimal(token, token.substring(1, token.length() - 1));
    }
    return decimal(token, token);
  }

  private long decimal(String token, String digits) throws TokenException {
    if (!DECIMAL.matcher(digits).matches()) {
      throw new TokenException("bad-token", "'" + token + "' is not a decimal integer for " + typeName);
    }
    BigInteger b = new BigInteger(digits);
    if (b.compareTo(BigInteger.valueOf(min)) < 0 || b.compareTo(BigInteger.valueOf(max)) > 0) {
      throw new TokenException("out-of-range", token + " is outside the range of " + typeName + " (" + min + " to " + max + ")");
    }
    return b.longValueExact();
  }

  /**
   * Reads one token of a value of this array type: the JSON array of docs/value-format.md section 4 in its canonical spelling
   * (no blanks, a {@code long} a string, {@code null} for a null array or a null row), read with the value codec so that the
   * range of every element is checked as it checks it. A spelling that is not canonical is a {@code bad-token}.
   */
  public Datum parseArray(String token) throws TokenException {
    if (!isArray()) {
      throw new IllegalStateException(typeName + " is not an array type: use parse");
    }
    String line = oneArgument(token);
    Datum d;
    try {
      d = ValueCodec.decodeInput(line, List.of(value)).get(0);
    } catch (ValueFormatException e) {
      String rule = e.code() == ErrorCode.RANGE ? "out-of-range" : "bad-token";
      throw new TokenException(rule, "'" + token + "' is not a value of " + typeName + ": " + e.getMessage());
    }
    if (!ValueCodec.encodeInput(List.of(d)).equals(line)) {
      throw new TokenException("bad-token", "'" + token + "' is not the canonical spelling of a value of " + typeName
          + " (no blanks; a long is a string, \"5\"; docs/value-format.md section 4)");
    }
    return d;
  }

  /** The input line of one argument spelled as {@code token}. */
  private static String oneArgument(String token) {
    return "{\"v\":\"" + ValueCodec.VERSION + "\",\"args\":[" + token + "]}";
  }

  /** The spelling of the scalar {@code v} as a token of this type. */
  public String spell(long v) {
    if (this == BOOLEAN) {
      return v == 0 ? "false" : "true";
    }
    if (this == LONG) {
      return "\"" + v + "\"";
    }
    return Long.toString(v);
  }

  /** The spelling of the array {@code d} as a token of this type. */
  public String spellArray(Datum d) {
    String line = ValueCodec.encodeInput(List.of(d));
    return line.substring(oneArgument("").length() - 2, line.length() - 2);
  }
}
