package achates.conformance;

import java.util.List;

/**
 * One operation of docs/conformance-format.md section 3.
 *
 * @param operands the operand types, bottom of the stack first
 * @param immediate the name and type of the instruction's own constant, or {@code null}
 * @param result the result type (documentation only: the JVM computes the results)
 */
public record Op(String name, List<Ty> operands, Immediate immediate, Ty result) {

  /** An immediate of an instruction. */
  public record Immediate(String name, Ty type) {}

  /** The types of all axes: the operands, then the immediate if there is one. */
  public List<Ty> axes() {
    var all = new java.util.ArrayList<>(operands);
    if (immediate != null) {
      all.add(immediate.type());
    }
    return List.copyOf(all);
  }

  /** Whether an operand is an array (its values are {@link achates.value.Datum}s, held in the row as indexes into a pool, {@link Rows}). */
  public boolean hasArrayOperand() {
    return operands.stream().anyMatch(Ty::isArray);
  }

  /** The types of the axes as an input line writes them: an immediate is written as an {@code int}, whatever its type. */
  public List<achates.value.ValueType> axisTypes() {
    var out = new java.util.ArrayList<achates.value.ValueType>();
    for (Ty t : operands) {
      out.add(t.valueType());
    }
    if (immediate != null) {
      out.add(achates.value.ValueType.INT);
    }
    return List.copyOf(out);
  }
}
