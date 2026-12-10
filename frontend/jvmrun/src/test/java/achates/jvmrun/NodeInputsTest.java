package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.value.ClassTable;
import achates.value.ValueType;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The input builder for nodes of closed class trees (docs/fixture-format.md 9.1, docs/value-format.md section 15): each variant in turn. */
@Tag("fast")
class NodeInputsTest {
  /** N lists V1, V2 and the intermediate node M; V1 and V2 have equal fields. */
  sealed abstract static class N permits V1, V2, M {}
  static final class V1 extends N { int x; }
  static final class V2 extends N { int x; }
  sealed abstract static class M extends N permits V3, V4 {}
  static final class V3 extends M { long j; int[] w; }
  static final class V4 extends M {}
  static final class H { N n; M m; int k; }

  /** The hook of the node chooses the variant. */
  sealed abstract static class P permits P1, P2 {
    static P gen(int seed) { return seed % 3 == 0 ? new P2() : new P1(); }
  }
  static final class P1 extends P { int a; }
  static final class P2 extends P { int a; }

  /** The hook of a variant builds that variant; the other one is built by the default rule. */
  sealed abstract static class Q permits Q1, Q2 {}
  static final class Q1 extends Q {
    int n;
    private Q1(int n) { this.n = n; }
    static Q1 gen(int seed) { return new Q1(seed + 100); }
  }
  static final class Q2 extends Q { int n; }

  /** A hook that returns a class outside the node's variants as the table lists them. */
  abstract static class Bad {
    static Bad gen(int seed) { return new Bad2(); }
  }
  static final class Bad1 extends Bad {}
  static final class Bad2 extends Bad {}

  /** A variant that is not final: an anonymous subclass of it is not the variant. */
  abstract static class LNode {}
  static class Loose extends LNode {
    static Loose gen(int seed) { return new Loose() {}; }
  }

  /** A field of node type that is null only when the node says so, and a variant that needs a fourth level. */
  sealed abstract static class Deep permits Shallow, Tall {}
  static final class Shallow extends Deep {}
  static final class Tall extends Deep { Box a; }
  static final class Box { Box2 b; }
  static final class Box2 { Box3 c; }
  static final class Box3 { int z; }
  static final class Nullable { N maybe; N always; }

  private static ClassTable.Layout layout(Class<?> c, boolean sealed, java.util.Set<String> nullable) {
    var fields = Arrays.stream(c.getDeclaredFields()).filter(f -> !Modifier.isStatic(f.getModifiers()))
        .map(f -> new ClassTable.FieldDecl(f.getName(), f.getType().descriptorString(), nullable.contains(f.getName()), false)).toList();
    if (c.isSealed()) {
      return new ClassTable.Layout(c.getName(), ClassTable.Kind.ABSTRACT, fields, true,
          Arrays.stream(c.getPermittedSubclasses()).map(Class::getName).toList());
    }
    return new ClassTable.Layout(c.getName(), Modifier.isAbstract(c.getModifiers()) ? ClassTable.Kind.ABSTRACT
        : Modifier.isFinal(c.getModifiers()) ? ClassTable.Kind.FINAL : ClassTable.Kind.CLASS, fields);
  }

  private static ClassTable table(List<ClassTable.Layout> extra, Class<?>... classes) {
    var layouts = new ArrayList<>(Arrays.stream(classes).map(c -> layout(c, c.isSealed(), java.util.Set.of())).toList());
    layouts.addAll(extra);
    return new ClassTable(layouts);
  }

  private static ObjectInputs inputs(ClassTable table) {
    return new ObjectInputs(table, NodeInputsTest.class.getClassLoader());
  }

  private static ValueType.Obj type(Class<?> c) {
    return new ValueType.Obj(c.getName());
  }

  @Test
  void aNodeIsBuiltAsEachOfItsVariantsInTurnInTheOrderOfItsPermittedLists() throws Exception {
    var classes = table(List.of(), N.class, V1.class, V2.class, M.class, V3.class, V4.class);
    var builder = inputs(classes);
    var order = List.of(V1.class, V2.class, V3.class, V4.class);
    assertEquals(order.stream().map(Class::getName).toList(), classes.variants(type(N.class)));
    for (int seed = 0; seed < 12; seed++) {
      Object built = builder.build(type(N.class), seed).orElseThrow();
      assertSame(order.get(seed % 4), built.getClass(), "seed " + seed);
    }
    // the intermediate node takes its own variants in turn
    for (int seed = 0; seed < 6; seed++) {
      assertSame(List.of(V3.class, V4.class).get(seed % 2), builder.build(type(M.class), seed).orElseThrow().getClass(), "seed " + seed);
    }
  }

  @Test
  void twoVariantsWithEqualFieldsAreBuiltAsTheirOwnClassesAndEveryObjectIsFresh() throws Exception {
    var builder = inputs(table(List.of(), N.class, V1.class, V2.class, M.class, V3.class, V4.class));
    var a = (V1) builder.build(type(N.class), 0).orElseThrow();
    var b = (V2) builder.build(type(N.class), 1).orElseThrow();
    assertNotEquals(a.getClass(), b.getClass());
    assertNotSame(a, builder.build(type(N.class), 0).orElseThrow());
    var v3 = (V3) builder.build(type(N.class), 2).orElseThrow();
    assertNotNull(v3.w);
  }

  @Test
  void aNodeTypedFieldIsBuiltFromItsFieldSeedAndEveryClassItReachesIsChecked() throws Exception {
    var builder = inputs(table(List.of(), H.class, N.class, V1.class, V2.class, M.class, V3.class, V4.class));
    var classes = new ArrayList<List<Class<?>>>();
    for (int seed = 0; seed < 8; seed++) {
      var h = (H) builder.build(type(H.class), seed).orElseThrow();
      classes.add(List.of(h.n.getClass(), h.m.getClass()));
    }
    // fields are seed + 0 (n) and seed + 1 (m): n takes the four variants in turn, m takes V3 and V4
    for (int seed = 0; seed < 8; seed++) {
      assertSame(List.of(V1.class, V2.class, V3.class, V4.class).get(seed % 4), classes.get(seed).get(0), "n at seed " + seed);
      assertSame(List.of(V3.class, V4.class).get((seed + 1) % 2), classes.get(seed).get(1), "m at seed " + seed);
    }
  }

  @Test
  void aNullableNodeFieldAlternatesNullAndAVariantByItsFieldSeed() throws Exception {
    var node = List.of(N.class, V1.class, V2.class, M.class, V3.class, V4.class);
    var layouts = new ArrayList<>(node.stream().map(c -> layout(c, c.isSealed(), java.util.Set.of())).toList());
    layouts.add(layout(Nullable.class, false, java.util.Set.of("maybe")));
    var builder = inputs(new ClassTable(layouts));
    for (int seed = 0; seed < 8; seed++) {
      var built = (Nullable) builder.build(type(Nullable.class), seed).orElseThrow();
      if (seed % 2 == 0) {
        assertNull(built.maybe, "seed " + seed);
      } else {
        assertNotNull(built.maybe, "seed " + seed);
      }
      assertNotNull(built.always);
    }
  }

  @Test
  void theHookOfTheNodeComesFirstAndItsResultIsCheckedAgainstTheVariants() throws Exception {
    var builder = inputs(table(List.of(), P.class, P1.class, P2.class));
    for (int seed = 0; seed < 6; seed++) {
      assertSame(seed % 3 == 0 ? P2.class : P1.class, builder.build(type(P.class), seed).orElseThrow().getClass(), "seed " + seed);
    }
    var wrong = table(List.of(new ClassTable.Layout(Bad.class.getName(), ClassTable.Kind.ABSTRACT, List.of(), true, List.of(Bad1.class.getName()))),
        Bad1.class);
    var error = assertThrows(JvmRunException.class, () -> inputs(wrong).build(type(Bad.class), 0));
    assertTrue(error.getMessage().contains("expected a variant of node " + Bad.class.getName()), error.getMessage());
    assertTrue(error.getMessage().contains(Bad2.class.getName()), error.getMessage());
  }

  @Test
  void aVariantThatIsNotFinalIsBuiltAsItselfNeverAsASubclass() {
    // The table says what the checker says, a final variant; the class here is not final, so that a hook can return a subclass of it.
    var loose = new ClassTable(List.of(
        new ClassTable.Layout(LNode.class.getName(), ClassTable.Kind.ABSTRACT, List.of(), true, List.of(Loose.class.getName())),
        new ClassTable.Layout(Loose.class.getName(), ClassTable.Kind.FINAL, List.of())));
    var error = assertThrows(JvmRunException.class, () -> inputs(loose).build(type(LNode.class), 0));
    assertTrue(error.getMessage().contains("expected a variant of node"), error.getMessage());
  }

  @Test
  void aVariantUsesItsOwnHookAndTheOtherOneTheDefaultBuilder() throws Exception {
    var builder = inputs(table(List.of(), Q.class, Q1.class, Q2.class));
    var first = (Q1) builder.build(type(Q.class), 4).orElseThrow();
    assertEquals(104, first.n);
    var second = (Q2) builder.build(type(Q.class), 5).orElseThrow();
    assertEquals(second.n, ((Q2) builder.build(type(Q.class), 5).orElseThrow()).n);
  }

  @Test
  void aVariantThatCannotFitTheDepthBoundIsSkippedAndTheOthersAreStillBuilt() throws Exception {
    var builder = inputs(table(List.of(), Deep.class, Shallow.class, Tall.class, Box.class, Box2.class, Box3.class));
    Optional<Object> shallow = builder.build(type(Deep.class), 0);
    Optional<Object> tall = builder.build(type(Deep.class), 1);
    assertSame(Shallow.class, shallow.orElseThrow().getClass());
    assertTrue(tall.isEmpty(), "Tall -> Box -> Box2 -> Box3 is a fourth level");
  }
}
