package achates.conformance;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeMap;

/** The table of docs/conformance-format.md section 3. A later milestone adds its operations here and to that table together. */
public final class Ops {
  private Ops() {}

  private static final Map<String, Op> TABLE = new TreeMap<>();

  private static void add(Ty result, List<Ty> operands, String... names) {
    for (String n : names) {
      TABLE.put(n, new Op(n, operands, null, result));
    }
  }

  static {
    Ty i = Ty.INT;
    Ty l = Ty.LONG;
    add(i, List.of(i, i), "iadd", "isub", "imul", "idiv", "irem", "iand", "ior", "ixor", "ishl", "ishr", "iushr");
    add(i, List.of(i), "ineg");
    add(l, List.of(l, l), "ladd", "lsub", "lmul", "ldiv", "lrem", "land", "lor", "lxor");
    add(l, List.of(l), "lneg");
    add(l, List.of(l, i), "lshl", "lshr", "lushr");
    add(l, List.of(i), "i2l");
    add(i, List.of(l), "l2i");
    TABLE.put("iinc", new Op("iinc", List.of(i), new Op.Immediate("delta", Ty.SHORT), i));
    add(i, List.of(Ty.BOOLEAN), "ofBool");
    add(Ty.BOOLEAN, List.of(i), "toBool");
    // M2: lcmp returns an int; the six conditions of if_icmp<cond> return true when the JVM takes the jump (docs/naming.md, "Comparisons")
    add(i, List.of(l, l), "lcmp");
    add(Ty.BOOLEAN, List.of(i, i), "icmpeq", "icmpne", "icmplt", "icmpge", "icmpgt", "icmple");
    // M3 (docs/naming.md, "Conversions" and "Arrays (M3)"): the narrowing instructions, and the conversions at a descriptor's boundary
    add(i, List.of(i), "i2b", "i2s", "i2c");
    add(i, List.of(Ty.BYTE), "ofByte");
    add(i, List.of(Ty.SHORT), "ofShort");
    add(i, List.of(Ty.CHAR), "ofChar");
    add(Ty.BYTE, List.of(i), "toByte");
    add(Ty.SHORT, List.of(i), "toShort");
    add(Ty.CHAR, List.of(i), "toChar");
    arrays();
    // M4: a boolean selects a present or null fixed holder, followed by its initial field value.
    fields(Ty.INT, "");
    fields(Ty.BOOLEAN, "Z");
    fields(Ty.BYTE, "B");
    fields(Ty.SHORT, "S");
    fields(Ty.CHAR, "C");
    jdk();
    unsigned();
  }

  private static void jdk() {
    for (Ty t : List.of(Ty.INT, Ty.LONG)) {
      String suffix = t == Ty.INT ? "i" : "j";
      add(t, List.of(t), "jdk_math_abs_" + suffix);
      add(t, List.of(t, t), "jdk_math_min_" + suffix, "jdk_math_max_" + suffix);
      String holder = t == Ty.INT ? "integer" : "long";
      add(Ty.INT, List.of(t), "jdk_" + holder + "_nlz", "jdk_" + holder + "_ntz", "jdk_" + holder + "_bitcount");
      add(t, List.of(t, Ty.INT), "jdk_" + holder + "_rotl", "jdk_" + holder + "_rotr");
    }
    for (Ty t : List.of(Ty.INT, Ty.LONG, Ty.BYTE, Ty.SHORT, Ty.CHAR, Ty.BOOLEAN)) {
      String suffix = t.valueType().descriptor().toLowerCase(java.util.Locale.ROOT);
      Ty a = Ty.array(t);
      add(a, List.of(a, t), "jdk_arrays_fill_" + suffix);
      add(a, List.of(a, Ty.INT), "jdk_arrays_copyof_" + suffix);
      // The last operand selects one array identity (destination is then the source).
      add(a, List.of(a, Ty.INT, a, Ty.INT, Ty.INT, Ty.BOOLEAN), "jdk_arraycopy_" + suffix);
    }
  }

  /** The fourteen unsigned external rows of docs/naming.md (M6). */
  private static void unsigned() {
    add(Ty.INT, List.of(Ty.INT, Ty.INT), "jdk_integer_divide_unsigned", "jdk_integer_remainder_unsigned",
        "jdk_integer_compare_unsigned");
    add(Ty.LONG, List.of(Ty.INT), "jdk_integer_to_unsigned_long");
    add(Ty.LONG, List.of(Ty.LONG, Ty.LONG), "jdk_long_divide_unsigned", "jdk_long_remainder_unsigned");
    add(Ty.INT, List.of(Ty.LONG, Ty.LONG), "jdk_long_compare_unsigned");

    add(Ty.INT, List.of(Ty.INT), "kotlin_uint_constructor");
    add(Ty.LONG, List.of(Ty.LONG), "kotlin_ulong_constructor");
    add(Ty.BYTE, List.of(Ty.BYTE), "kotlin_ubyte_constructor");
    add(Ty.SHORT, List.of(Ty.SHORT), "kotlin_ushort_constructor");
    add(Ty.INT, List.of(Ty.INT, Ty.INT), "kotlin_intrinsics_compare_i", "kotlin_uint_compare");
    add(Ty.INT, List.of(Ty.LONG, Ty.LONG), "kotlin_ulong_compare");
  }

  private static void fields(Ty field, String suffix) {
    add(Ty.INT, List.of(Ty.BOOLEAN, field), "getfield" + suffix);
    add(Ty.INT, List.of(Ty.BOOLEAN, field, Ty.INT), "putfield" + suffix);
  }

  /** The array operations: one for each Lean operation that is a JVM instruction (JVMS §6.5), by the name of the Lean definition. */
  private static void arrays() {
    Ty i = Ty.INT;
    // load: <x>aload (array, index) -> the element as an int (a long for laload); a boolean[] is zaload (docs/naming.md: the JVM has one baload)
    for (Ty base : List.of(Ty.INT, Ty.LONG, Ty.BYTE, Ty.BOOLEAN, Ty.CHAR, Ty.SHORT)) {
      String x = letter(base);   // the instruction's letter: iaload, laload
      String t = base.valueType().descriptor();   // the descriptor letter of Lean's newarray<T>: newarrayJ
      Ty array = Ty.array(base);
      Ty element = base == Ty.LONG ? Ty.LONG : i;
      add(element, List.of(array, i), x + "aload");
      add(array, List.of(array, i, element), x + "astore");
      add(array, List.of(i), "newarray" + t);
      add(Ty.array(base, 2), List.of(i, i), "multianewarray" + t);
      add(Ty.array(base, 3), List.of(i, i, i), "multianewarray" + t + "3");
    }
    Ty rows = Ty.array(i, 2);
    Ty row = Ty.array(i);
    add(row, List.of(rows, i), "aaload");
    add(rows, List.of(rows, i, row), "aastore");
    add(i, List.of(row), "arraylength");
    add(Ty.BOOLEAN, List.of(row), "isnull", "notnull");
  }

  /** The letter of the element type in the names of the loads and stores: {@code i}, {@code l}, {@code b}, {@code z}, {@code c}, {@code s}. */
  private static String letter(Ty base) {
    return base == Ty.LONG ? "l" : base.valueType().descriptor().toLowerCase(java.util.Locale.ROOT);
  }

  /** The operation called {@code name}, or empty. */
  public static Optional<Op> find(String name) {
    return Optional.ofNullable(TABLE.get(name));
  }

  /** Every operation, sorted by name. */
  public static List<Op> all() {
    return new ArrayList<>(TABLE.values());
  }
}
