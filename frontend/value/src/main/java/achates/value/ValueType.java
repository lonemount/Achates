package achates.value;

import java.util.List;

/**
 * The types the codec reads in {@code achates-value/0.1} (docs/value-format.md section 2): the six primitive types, arrays of
 * them (one or more dimensions) and the objects of the classes of a {@link ClassTable}, by JVM descriptor. {@code float}, {@code double},
 * arrays of objects and a class that the table does not make codable are refused with {@link ErrorCode#UNSUPPORTED_TYPE}.
 */
public sealed interface ValueType permits ValueType.Prim, ValueType.Array, ValueType.Obj {
  ValueType BOOLEAN = Prim.BOOLEAN;
  ValueType BYTE = Prim.BYTE;
  ValueType SHORT = Prim.SHORT;
  ValueType CHAR = Prim.CHAR;
  ValueType INT = Prim.INT;
  ValueType LONG = Prim.LONG;

  /** The most dimensions an array type may have: a line nests its arrays inside the 32 levels that {@code Json} reads (section 9). */
  int MAX_DIMENSIONS = 30;

  /** The JVM descriptor: {@code I}, {@code [J}, {@code [[Z}. */
  String descriptor();

  /** The primitive types. Each has the range the JVM gives it; {@code boolean} has none, and {@code long} is spelled as a string. */
  enum Prim implements ValueType {
    BOOLEAN('Z', 0, 1),
    BYTE('B', Byte.MIN_VALUE, Byte.MAX_VALUE),
    SHORT('S', Short.MIN_VALUE, Short.MAX_VALUE),
    CHAR('C', 0, 65535),
    INT('I', Integer.MIN_VALUE, Integer.MAX_VALUE),
    LONG('J', Long.MIN_VALUE, Long.MAX_VALUE);

    private final char descriptor;
    private final long min;
    private final long max;

    Prim(char descriptor, long min, long max) {
      this.descriptor = descriptor;
      this.min = min;
      this.max = max;
    }

    @Override
    public String descriptor() {
      return String.valueOf(descriptor);
    }

    /** The least value of the type. */
    public long min() {
      return min;
    }

    /** The greatest value of the type. */
    public long max() {
      return max;
    }
  }

  /** An array whose elements are of type {@code element} (a primitive or an array, never an object: the IR has no array of objects). */
  record Array(ValueType element) implements ValueType {
    public Array {
      if (element == null) {
        throw new NullPointerException("element");
      }
      if (ValueType.leaf(element) instanceof Obj) {
        throw new IllegalArgumentException("an array of objects");
      }
      if (ValueType.depth(element) >= MAX_DIMENSIONS) {
        throw new IllegalArgumentException("more than " + MAX_DIMENSIONS + " dimensions");
      }
    }

    @Override
    public String descriptor() {
      return "[" + element.descriptor();
    }

    /** The number of dimensions: 1 for {@code [I}, 2 for {@code [[I}. */
    public int dimensions() {
      return 1 + ValueType.depth(element);
    }

    /** The type below all the dimensions. */
    public Prim base() {
      return element instanceof Array a ? a.base() : (Prim) element;
    }
  }

  /** An object of the class {@code name} (the binary name with dots); {@code null} is one of its values too. Which fields it has is the {@link ClassTable}'s. */
  record Obj(String name) implements ValueType {
    public Obj {
      if (!Outcome.Threw.isClassName(name)) {
        throw new IllegalArgumentException("not an ASCII binary class name: " + name);
      }
    }

    @Override
    public String descriptor() {
      return "L" + name.replace('.', '/') + ";";
    }
  }

  private static ValueType leaf(ValueType t) {
    while (t instanceof Array a) {
      t = a.element();
    }
    return t;
  }

  private static int depth(ValueType t) {
    int n = 0;
    while (t instanceof Array a) {
      n++;
      t = a.element();
    }
    return n;
  }

  /**
   * The type that {@code descriptor} spells, all of it. {@code F}, {@code D}, {@code L...;}, {@code V} and an array of more than
   * {@link #MAX_DIMENSIONS} dimensions are refused with {@link ErrorCode#UNSUPPORTED_TYPE}.
   */
  static ValueType ofDescriptor(String descriptor) throws ValueFormatException {
    return ofDescriptor(descriptor, ClassTable.EMPTY);
  }

  /** As {@link #ofDescriptor(String)}, with the class types {@code classes} makes codable. */
  static ValueType ofDescriptor(String descriptor, ClassTable classes) throws ValueFormatException {
    int[] at = {0};
    ValueType t = read(descriptor, at, classes);
    if (at[0] != descriptor.length()) {
      throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "'" + descriptor + "' is more than one type");
    }
    return t;
  }

  /** The types of a string of descriptors such as {@code "IJ[I"}. */
  static List<ValueType> ofDescriptors(String descriptors) throws ValueFormatException {
    return ofDescriptors(descriptors, ClassTable.EMPTY);
  }

  /** As {@link #ofDescriptors(String)}, with the class types {@code classes} makes codable. */
  static List<ValueType> ofDescriptors(String descriptors, ClassTable classes) throws ValueFormatException {
    var out = new java.util.ArrayList<ValueType>();
    int[] at = {0};
    while (at[0] < descriptors.length()) {
      out.add(read(descriptors, at, classes));
    }
    return out;
  }

  private static ValueType read(String text, int[] at, ClassTable classes) throws ValueFormatException {
    int dims = 0;
    while (at[0] < text.length() && text.charAt(at[0]) == '[') {
      dims++;
      at[0]++;
    }
    if (at[0] >= text.length()) {
      throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "'" + text + "' ends inside a descriptor");
    }
    char c = text.charAt(at[0]++);
    ValueType t = null;
    if (c == 'L') {
      int end = text.indexOf(';', at[0]);
      if (end < 0) {
        throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "'" + text + "' ends inside a class descriptor");
      }
      var internalName = text.substring(at[0], end);
      if (internalName.indexOf('.') >= 0) {
        throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "a dot in a class descriptor: " + text);
      }
      var name = internalName.replace('/', '.');
      at[0] = end + 1;
      if (dims > 0) {
        throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "an array of objects: " + text);
      }
      var refusal = Outcome.Threw.isClassName(name) ? classes.refusal(name) : java.util.Optional.of("not an ASCII binary name");
      if (refusal.isPresent()) {
        throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "class " + name + " is not read in achates-value/0.1: " + refusal.get());
      }
      return new Obj(name);
    }
    for (var p : Prim.values()) {
      if (p.descriptor == c) {
        t = p;
      }
    }
    if (t == null) {
      throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "descriptor '" + c + "' is not read in achates-value/0.1");
    }
    if (dims > MAX_DIMENSIONS) {
      throw new ValueFormatException(ErrorCode.UNSUPPORTED_TYPE, "an array of " + dims + " dimensions: at most " + MAX_DIMENSIONS + " are read");
    }
    for (int k = 0; k < dims; k++) {
      t = new Array(t);
    }
    return t;
  }
}
