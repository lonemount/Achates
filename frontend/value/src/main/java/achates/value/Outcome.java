package achates.value;

import java.util.List;

/**
 * The outcome of one call (section 1, 7 and 8 of {@code docs/value-format.md}). The kind of an outcome is never a
 * value of the result type: a thrown exception, a timeout and a divergence are kinds of their own.
 */
public sealed interface Outcome {
  /** A normal return. {@code value} is Java {@code null} exactly for a {@code void} method (a null array is {@link Datum#NULL}); {@code post} holds the written parameters. */
  record Ok(Datum value, List<Datum> post) implements Outcome {
    public Ok {
      post = List.copyOf(post);
    }
  }

  /** An exception, by the JVM binary name of its class (dots, ASCII). */
  record Threw(String exceptionClass) implements Outcome {
    public Threw {
      if (!isClassName(exceptionClass)) {
        throw new IllegalArgumentException("not an ASCII binary class name: " + exceptionClass);
      }
    }

    /**
     * Whether {@code name} is a class name the format can carry (section 7): ASCII identifiers {@code [A-Za-z_$][A-Za-z0-9_$]*}
     * separated by single dots. A runner reports any other as {@link FailCode#BAD_CLASS_NAME}. One pass over the name, so a name
     * of any length is judged in time linear in it and without recursion.
     */
    public static boolean isClassName(String name) {
      boolean start = true;
      for (int k = 0; k < name.length(); k++) {
        char c = name.charAt(k);
        boolean letter = c >= 'A' && c <= 'Z' || c >= 'a' && c <= 'z' || c == '_' || c == '$';
        if (start ? !letter : !(letter || c >= '0' && c <= '9' || c == '.')) {
          return false;
        }
        start = c == '.';
      }
      return !start;
    }
  }

  /** The call did not finish within the per-call timeout (D13). */
  record Timeout() implements Outcome {}

  /** The model's bottom {@code div} (PLAN §4 D2): the model reports a divergence. */
  record Div() implements Outcome {}

  /** The call could not be made into an outcome: a harness failure to investigate (section 7). */
  record Fail(FailCode code) implements Outcome {}

  /** The closed set of {@code fail} codes. */
  enum FailCode {
    STACK_OVERFLOW("stack-overflow"),
    OUT_OF_MEMORY("out-of-memory"),
    CRASH("crash"),
    BAD_CLASS_NAME("bad-class-name");

    private final String id;

    FailCode(String id) {
      this.id = id;
    }

    /** The spelling on the line. */
    public String id() {
      return id;
    }

    static FailCode byId(String id) throws ValueFormatException {
      for (var c : values()) {
        if (c.id.equals(id)) {
          return c;
        }
      }
      throw new ValueFormatException(ErrorCode.BAD_FAIL_CODE, "unknown fail code \"" + id + "\"");
    }
  }
}
