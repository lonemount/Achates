package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import achates.value.*;
import java.lang.reflect.Modifier;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class FlagObjectInputsTest {
  static final class Child { int x; }
  static final class Parent { Child child; int[][] rows; int[] required; }
  static final class Hook {
    Child child; int[][] rows;
    static Hook gen(int seed) {
      var out = new Hook();
      out.rows = seed == 0 ? null : seed == 1 ? new int[1][] : new int[][] {new int[] {3}};
      return out;
    }
  }
  static final class Unsigned { byte b; short s; int i; long j; }

  static ClassTable table(boolean flags, Class<?>... types) {
    return new ClassTable(Arrays.stream(types).map(c -> new ClassTable.Layout(c.getName(), ClassTable.Kind.FINAL,
        Arrays.stream(c.getDeclaredFields()).filter(f -> !Modifier.isStatic(f.getModifiers()))
            .map(f -> new ClassTable.FieldDecl(f.getName(), f.getType().descriptorString(),
                flags && !f.getType().isPrimitive() && !f.getName().equals("required"), flags && c == Unsigned.class)).toList())).toList());
  }
  static ObjectInputs builder(boolean flags, Class<?>... types) {
    return new ObjectInputs(table(flags, types), FlagObjectInputsTest.class.getClassLoader());
  }

  @Test void nullableFieldsHaveBothValuesButUnflaggedFieldsAndArrayRowsAreNonNull() throws Exception {
    for (boolean flags : List.of(false, true)) {
      var inputs = builder(flags, Parent.class, Child.class);
      boolean absentChild = false, presentChild = false, absentRows = false, presentRows = false;
      for (int seed = 0; seed < 4; seed++) {
        Parent p = (Parent) inputs.build(new ValueType.Obj(Parent.class.getName()), seed).orElseThrow();
        absentChild |= p.child == null; presentChild |= p.child != null;
        absentRows |= p.rows == null; presentRows |= p.rows != null;
        assertNotNull(p.required);
        if (p.rows != null) for (int[] row : p.rows) assertNotNull(row);
      }
      assertEquals(flags, absentChild); assertEquals(flags, absentRows);
      assertTrue(presentChild); assertTrue(presentRows);
    }
  }

  @Test void aHookMayLeaveFlaggedFieldsNullButNeverANestedArrayRow() throws Exception {
    var type = new ValueType.Obj(Hook.class.getName());
    assertTrue(builder(true, Hook.class, Child.class).build(type, 0).isPresent());
    assertTrue(builder(false, Hook.class, Child.class).build(type, 0).isEmpty());
    assertTrue(builder(true, Hook.class, Child.class).build(type, 1).isEmpty());
    assertTrue(builder(true, Hook.class, Child.class).build(type, 2).isPresent());
  }

  @Test void unsignedFieldsGetEveryBoundaryPatternInTheirSignedCarrier() throws Exception {
    var inputs = builder(true, Unsigned.class);
    List<Set<Long>> found = List.of(new HashSet<>(), new HashSet<>(), new HashSet<>(), new HashSet<>());
    // Each field's seed is offset by its declaration position; address the same nine boundary cells of each.
    for (int k = 0; k < 4; k++) for (int seed = 0; seed < 9; seed++) {
      var object = (Unsigned) inputs.build(new ValueType.Obj(Unsigned.class.getName()), seed - k).orElseThrow();
      found.get(k).add(switch (k) { case 0 -> (long) object.b; case 1 -> (long) object.s; case 2 -> (long) object.i; default -> object.j; });
    }
    long[] minima = {-128, -32768, Integer.MIN_VALUE, Long.MIN_VALUE};
    for (int k = 0; k < 4; k++) {
      long min = minima[k], max = ~min;
      assertTrue(found.get(k).containsAll(List.of(0L, 1L, max, min, -1L)), found.get(k).toString());
    }
  }
}
