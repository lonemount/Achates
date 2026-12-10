package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.value.ClassTable;
import achates.value.ValueType;
import java.lang.invoke.MethodHandles;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ObjectInputsTest {
  static final class Scalars {
    boolean z; byte b; short s; char c; int i; long j; int[][] a;
    private Scalars() {}
  }
  static final class Pair { Scalars left; Scalars right; }
  static class Leaf { int n; }
  static class Anonymous {
    static Anonymous gen(int seed) { return new Anonymous() {}; }
  }
  static final class Holder {
    Leaf child;
    static Holder gen(int seed) { var h = new Holder(); h.child = new Leaf() {}; return h; }
  }
  static class Hidden {
    static Hidden gen(int seed) throws Exception {
      try (var in = HiddenChild.class.getResourceAsStream("ObjectInputsTest$HiddenChild.class")) {
        var lookup = MethodHandles.lookup().defineHiddenClass(in.readAllBytes(), true, MethodHandles.Lookup.ClassOption.NESTMATE);
        var ctor = lookup.lookupClass().getDeclaredConstructor();
        ctor.setAccessible(true);
        return (Hidden) ctor.newInstance();
      }
    }
  }
  static class HiddenChild extends Hidden {}
  static final class Hook {
    int n;
    private Hook(int n) { this.n = n; }
    static Hook gen(int seed) { return new Hook(seed + 100); }
  }
  static final class Chain { Chain next; }
  static final class Deep { Pair pair; }
  static final class NullThenSubclass {
    Leaf absent;
    Leaf child;
    static NullThenSubclass gen(int seed) {
      var h = new NullThenSubclass(); h.child = new Leaf() {}; return h;
    }
  }

  private static ClassTable table(Class<?>... classes) {
    return new ClassTable(java.util.Arrays.stream(classes).map(c -> new ClassTable.Layout(c.getName(), ClassTable.Kind.CLASS,
        java.util.Arrays.stream(c.getDeclaredFields()).filter(f -> !java.lang.reflect.Modifier.isStatic(f.getModifiers()))
            .map(f -> new ClassTable.FieldDecl(f.getName(), f.getType().descriptorString())).toList())).toList());
  }

  private static ObjectInputs inputs(Class<?>... classes) {
    return new ObjectInputs(table(classes), ObjectInputsTest.class.getClassLoader());
  }

  @Test
  void defaultBuildHasExactDistinctClassesNonNullArraysAndDeterministicEdgeValues() throws Exception {
    var builder = inputs(Scalars.class, Pair.class);
    Pair a = (Pair) builder.build(new ValueType.Obj(Pair.class.getName()), 0).orElseThrow();
    Pair b = (Pair) builder.build(new ValueType.Obj(Pair.class.getName()), 0).orElseThrow();
    assertNotSame(a, b);
    assertNotSame(a.left, a.right);
    assertNotSame(a.left, b.left);
    assertNotSame(a.left.a, a.right.a);
    assertNotSame(a.left.a[0], a.right.a[0]);
    assertEquals(Scalars.class, a.left.getClass());
    assertEquals(a.left.j, b.left.j);
    assertArrayEquals(a.left.a[0], b.left.a[0]);
    for (int seed = 0; seed < 4; seed++) {
      var scalar = (Scalars) builder.build(new ValueType.Obj(Scalars.class.getName()), seed).orElseThrow();
      assertTrue(List.of(1, 2, 4, 8).contains(scalar.a.length));
      for (var row : scalar.a) assertNotNull(row);
    }
  }

  @Test
  void hookComesBeforeTheDefaultBuilderAndKeepsItsValues() throws Exception {
    var builder = inputs(Hook.class);
    var type = new ValueType.Obj(Hook.class.getName());
    var a = (Hook) builder.build(type, 3).orElseThrow();
    var b = (Hook) builder.build(type, 3).orElseThrow();
    assertEquals(103, a.n);
    assertNotSame(a, b);
  }

  @Test
  void anonymousRootAnonymousFieldAndHiddenHookAreFixtureErrorsBeforeACall() {
    for (Class<?> cls : List.of(Anonymous.class, Holder.class, Hidden.class, NullThenSubclass.class)) {
      var error = assertThrows(JvmRunException.class,
          () -> inputs(cls, Leaf.class).build(new ValueType.Obj(cls.getName()), 0));
      assertTrue(error.getMessage().contains("expected declared class"), error.getMessage());
    }
  }

  @Test
  void aDefaultGraphThatCannotFitWithinThreeLevelsIsNotRun() throws Exception {
    var builder = inputs(Chain.class);
    assertTrue(builder.build(new ValueType.Obj(Chain.class.getName()), 0).isEmpty());
    // Deep -> Pair -> Scalars fits exactly three object levels.
    assertTrue(inputs(Deep.class, Pair.class, Scalars.class).build(new ValueType.Obj(Deep.class.getName()), 0).isPresent());
  }
}
