package achates.conformance;

import achates.value.Outcome;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import java.util.List;

/**
 * The comparison of one pair of outcome lines, under the table of docs/value-format.md section 8: only {@code ok} with
 * {@code ok} and {@code throw} with {@code throw} can be equal; "threw" is a field of its own, so a thrown exception never equals
 * a returned value. Nothing else is a pass, and a line that is not a line of the format is a mismatch too.
 */
public enum Verdict {
  EQUAL("equal"),
  MISMATCH("mismatch"),
  /** The JVM timed out and the model reports {@code div}: to investigate, never a pass. */
  BOTH_DIVERGE("both-diverge"),
  /** Both sides timed out: to investigate. */
  BOTH_TIMEOUT("both-timeout"),
  /** One of the lines could not be read. */
  UNREADABLE("unreadable"),
  /** The outcomes are equal and the heap-shape monitor found a violation in the JVM's call (PLAN §9.2, check 3): a failed row, never a pass. */
  HEAP_VIOLATION("heap-violation");

  private final String id;

  Verdict(String id) {
    this.id = id;
  }

  public String id() {
    return id;
  }

  public boolean isPass() {
    return this == EQUAL;
  }

  /** The verdict for the JVM's line and the model's line of an operation whose result type is {@code result} and that writes no parameter. */
  public static Verdict of(String jvmLine, String modelLine, ValueType result) {
    return of(jvmLine, modelLine, result, List.of());
  }

  /**
   * The verdict for a method whose result type is {@code result} ({@code null} for {@code void}) and whose written parameters have the types {@code post}
   * (docs/value-format.md section 6): an {@code ok} pair is equal only when the results and every post-state are.
   */
  public static Verdict of(String jvmLine, String modelLine, ValueType result, List<ValueType> post) {
    return of(jvmLine, modelLine, result, post, achates.value.ClassTable.EMPTY);
  }

  public static Verdict of(String jvmLine, String modelLine, ValueType result, List<ValueType> post, achates.value.ClassTable classes) {
    Outcome jvm;
    Outcome model;
    try {
      jvm = ValueCodec.decodeOutcome(jvmLine, result, post, classes);
      model = ValueCodec.decodeOutcome(modelLine, result, post, classes);
    } catch (ValueFormatException e) {
      return UNREADABLE;
    }
    if (jvm instanceof Outcome.Ok a && model instanceof Outcome.Ok b) {
      return a.equals(b) ? EQUAL : MISMATCH;
    }
    if (jvm instanceof Outcome.Threw a && model instanceof Outcome.Threw b) {
      return a.equals(b) ? EQUAL : MISMATCH;
    }
    if (jvm instanceof Outcome.Timeout && model instanceof Outcome.Div) {
      return BOTH_DIVERGE;
    }
    if (jvm instanceof Outcome.Timeout && model instanceof Outcome.Timeout) {
      return BOTH_TIMEOUT;
    }
    return MISMATCH;
  }

  /** The verdict whose id is {@code id}. */
  public static Verdict byId(String id) {
    for (Verdict v : values()) {
      if (v.id.equals(id)) {
        return v;
      }
    }
    throw new IllegalArgumentException("unknown verdict " + id);
  }
}
