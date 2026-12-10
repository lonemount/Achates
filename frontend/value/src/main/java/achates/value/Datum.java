package achates.value;

import java.util.List;

/**
 * Anything the format carries as one value (docs/value-format.md section 3 and 4): a scalar ({@link Value}), an array, an object,
 * or the {@code null} of an array or class type. Equal data are equal records and are written as identical bytes.
 *
 * <p>An array holds its elements as data: scalars for a primitive element type, arrays or nulls for a nested one. Which type a
 * datum has is not stored: the reader and the writer are given the type, so an empty {@code int[]} and an empty {@code long[]} are
 * the same datum.
 */
public sealed interface Datum permits Value, Datum.Arr, Datum.Obj, Datum.Null {
  /** An array that is not null. */
  record Arr(List<Datum> elements) implements Datum {
    public Arr {
      elements = List.copyOf(elements);
    }
  }

  /**
   * An object that is not null: one member per field of its class, by field name, in the order the class declares them (section 5).
   * The names are in the datum so that it is written without its class; the class is not (the object of a class that is not a node
   * is written without it), so two objects of different classes with the same fields are equal data here.
   *
   * <p>The value of a node of a closed class tree (section 15) is an object <em>with its class</em>: {@code variant} is the binary name of
   * the variant it stands for, and it is part of the value, so two variants with equal fields are different data. Which node it is a
   * value of is not stored (the reader and the writer are given the type), and nor is whether the class is a variant of it: the
   * class table says. {@code variant} is {@code null} for every other object. A member's value is a scalar, an array, an object or a null.
   */
  record Obj(List<Member> members, String variant) implements Datum {
    public Obj {
      members = List.copyOf(members);
      var seen = new java.util.HashSet<String>();
      for (var m : members) {
        if (!seen.add(m.name())) {
          throw new IllegalArgumentException("field " + m.name() + " twice");
        }
      }
      if (variant != null && !Outcome.Threw.isClassName(variant)) {
        throw new IllegalArgumentException("not an ASCII binary class name: " + variant);
      }
    }

    /** An object of a class that is not read as a node's variant: no class in the value. */
    public Obj(List<Member> members) {
      this(members, null);
    }

    /** This object as the value of a node: the same fields, and the class of the variant that it stands for. */
    public Obj asVariant(String className) {
      if (className == null) {
        throw new NullPointerException("className");
      }
      return new Obj(members, className);
    }

    /** This object without the class of a variant: its fields alone, as the value of the variant's own type. */
    public Obj asVariantless() {
      return new Obj(members, null);
    }

    /** A field and its value. The name is an ASCII identifier, so that a writer needs no escape. */
    public record Member(String name, Datum value) {
      public Member {
        if (!isName(name)) {
          throw new IllegalArgumentException("not an ASCII field name: " + name);
        }
        if (value == null) {
          throw new NullPointerException("value");
        }
      }
    }

    /** Whether {@code name} is a field name the format writes: an ASCII identifier, {@code [A-Za-z_$][A-Za-z0-9_$]*}. */
    public static boolean isName(String name) {
      if (name.isEmpty() || Character.isDigit(name.charAt(0))) {
        return false;
      }
      return name.chars().allMatch(c -> c >= 'A' && c <= 'Z' || c >= 'a' && c <= 'z' || c >= '0' && c <= '9' || c == '_' || c == '$');
    }

    /** The value of the field of this name, or {@code null} when the object has none. */
    public Datum get(String name) {
      for (var m : members) {
        if (m.name().equals(name)) {
          return m.value();
        }
      }
      return null;
    }
  }

  /** The null of an array or class type (also the null row of a nested array, and a null field). */
  record Null() implements Datum {}

  /** The one null. */
  Null NULL = new Null();
}
