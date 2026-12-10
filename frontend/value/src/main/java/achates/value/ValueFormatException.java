package achates.value;

/** A line that {@code docs/value-format.md} does not allow. The message starts with the code's id. */
public final class ValueFormatException extends Exception {
  private static final long serialVersionUID = 1L;

  private final ErrorCode code;

  public ValueFormatException(ErrorCode code, String detail) {
    super(code.id() + ": " + detail);
    this.code = code;
  }

  private ValueFormatException(ValueFormatException e, int line) {
    super("line " + line + ": " + e.getMessage());
    this.code = e.code;
  }

  /** The same error reported for line {@code line} (1-based) of a file. */
  public ValueFormatException atLine(int line) {
    return new ValueFormatException(this, line);
  }

  /** The documented error. */
  public ErrorCode code() {
    return code;
  }
}
