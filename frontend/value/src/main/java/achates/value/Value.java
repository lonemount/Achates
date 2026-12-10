package achates.value;

/** A scalar: a boolean, or an integer of any width (a {@code byte}, {@code short}, {@code char} and {@code int} are all an {@link Int}; the type that reads it checks the range). Equal values are equal records and are written as identical bytes. */
public sealed interface Value extends Datum {
  /** The type this value is held as: an {@link Int} is {@code INT} also when it was read as a {@code byte}, {@code short} or {@code char}. */
  ValueType type();

  /** A {@code boolean} (only at descriptor boundaries, D10). */
  record Bool(boolean value) implements Value {
    @Override
    public ValueType type() {
      return ValueType.BOOLEAN;
    }
  }

  /** An {@code int}: any 32-bit value. */
  record Int(int value) implements Value {
    @Override
    public ValueType type() {
      return ValueType.INT;
    }
  }

  /** A {@code long}: any 64-bit value. */
  record Long(long value) implements Value {
    @Override
    public ValueType type() {
      return ValueType.LONG;
    }
  }
}
