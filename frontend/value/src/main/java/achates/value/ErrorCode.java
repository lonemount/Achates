package achates.value;

/** The documented errors of {@code docs/value-format.md} section 9. The {@link #id} is what the test vectors name. */
public enum ErrorCode {
  /** Not one JSON object, malformed JSON, or characters after the object. */
  SYNTAX("syntax"),
  /** A member name occurs twice in one object. */
  DUPLICATE_MEMBER("duplicate-member"),
  /** The {@code v} member is missing, not a string, or names another version. */
  VERSION("version"),
  /** A member that the line's kind does not have. */
  UNKNOWN_MEMBER("unknown-member"),
  /** A member that the line's kind requires. */
  MISSING_MEMBER("missing-member"),
  /** {@code args} or {@code post} has a different length than the signature. */
  ARITY("arity"),
  /** The JSON kind of a value is not the one its type is spelled as (a string for {@code I}, a number for {@code J}). */
  TYPE_MISMATCH("type-mismatch"),
  /** A number or decimal string that is well formed JSON but not the canonical spelling of an integer. */
  NUMBER_FORMAT("number-format"),
  /** An integer outside the range of its type. */
  RANGE("range"),
  /** An exception class name that is not an ASCII binary name. */
  BAD_CLASS_NAME("bad-class-name"),
  /** An output line with no outcome, with two, or with {@code post} beside a non-{@code ok} outcome. */
  BAD_OUTCOME("bad-outcome"),
  /** A {@code fail} code outside the closed set. */
  BAD_FAIL_CODE("bad-fail-code"),
  /** A type that the codec does not read in this version. */
  UNSUPPORTED_TYPE("unsupported-type");

  private final String id;

  ErrorCode(String id) {
    this.id = id;
  }

  /** The spelling used in messages and in the test vectors. */
  public String id() {
    return id;
  }

  /** The code with this id. */
  public static ErrorCode byId(String id) {
    for (var c : values()) {
      if (c.id.equals(id)) {
        return c;
      }
    }
    throw new IllegalArgumentException("unknown error code: " + id);
  }
}
