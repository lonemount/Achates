package achates.jvmrun;

import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import java.util.List;

/**
 * A method id {@code pkg.Class#name(desc)ret} (PLAN §6.1) split into its parts, with the value types of its
 * descriptor, plus a receiver for instance inputs and an object return for a constructor when supplied a {@link RunShape}.
 *
 * @param ret the return type, or {@code null} for {@code void}
 */
public record MethodId(String className, String name, String descriptor, List<ValueType> params, ValueType ret) {

  /**
   * @throws IllegalArgumentException the id is not of the form {@code Class#name(desc)ret}
   * @throws ValueFormatException a descriptor type the format does not read ({@code unsupported-type})
   */
  public static MethodId parse(String id) throws ValueFormatException {
    return parse(id, RunShape.STATIC);
  }

  public static MethodId parse(String id, RunShape shape) throws ValueFormatException {
    int hash = id.indexOf('#');
    int open = id.indexOf('(', hash + 1);
    int close = id.indexOf(')', open + 1);
    if (hash <= 0 || open <= hash + 1 || close < 0) {
      throw new IllegalArgumentException("not a method id (pkg.Class#name(desc)ret): " + id);
    }
    var className = id.substring(0, hash);
    var name = id.substring(hash + 1, open);
    for (var part : List.of(className, name)) {
      if (part.chars().anyMatch(c -> c <= ' ' || c == 0x7f)) {
        throw new IllegalArgumentException("not a method id (control character or space): " + id);
      }
    }
    var params = new java.util.ArrayList<>(ValueCodec.parseTypes(id.substring(open + 1, close), shape.classes()));
    boolean constructor = name.equals("<init>");
    if (shape.instance() && !constructor) {
      params.addFirst(ValueType.ofDescriptor("L" + className.replace('.', '/') + ";", shape.classes()));
    }
    var retText = id.substring(close + 1);
    if (constructor && !retText.equals("V")) throw new IllegalArgumentException("constructor must return V: " + id);
    var ret = constructor ? ValueType.ofDescriptor("L" + className.replace('.', '/') + ";", shape.classes())
        : retText.equals("V") ? null : ValueType.ofDescriptor(retText, shape.classes());
    return new MethodId(className, name, id.substring(open), List.copyOf(params), ret);
  }

  /**
   * The types of the written parameters {@code writes} (parameter indices, strictly ascending): the types of the {@code post} list of an {@code ok} line.
   * A written parameter is an array or object: a scalar is passed by value (docs/value-format.md section 6).
   *
   * @throws IllegalArgumentException an index out of range or out of order, or a scalar parameter
   */
  public List<ValueType> postTypes(List<Integer> writes) {
    var out = new java.util.ArrayList<ValueType>();
    int last = -1;
    for (int k : writes) {
      if (k <= last || k >= params.size()) {
        throw new IllegalArgumentException("written parameters must be strictly ascending indices below " + params.size() + ": " + writes);
      }
      if (!(params.get(k) instanceof ValueType.Array || params.get(k) instanceof ValueType.Obj)) {
        throw new IllegalArgumentException("parameter " + k + " of " + descriptor + " is not an array or object, so it is not written: " + writes);
      }
      out.add(params.get(k));
      last = k;
    }
    return out;
  }
}
