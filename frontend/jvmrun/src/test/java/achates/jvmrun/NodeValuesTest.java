package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.jvmrun.NodeInputsTest.*;
import achates.value.ClassTable;
import achates.value.Datum;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Base64;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The value of a node at the JVM boundary (docs/value-format.md section 15): the variant's class is kept in both directions. */
@Tag("fast")
class NodeValuesTest {
  private static ClassTable.Layout layout(Class<?> c) {
    var fields = Arrays.stream(c.getDeclaredFields()).filter(f -> !Modifier.isStatic(f.getModifiers()))
        .map(f -> new ClassTable.FieldDecl(f.getName(), f.getType().descriptorString())).toList();
    if (c.isSealed()) {
      return new ClassTable.Layout(c.getName(), ClassTable.Kind.ABSTRACT, fields, true, Arrays.stream(c.getPermittedSubclasses()).map(Class::getName).toList());
    }
    return new ClassTable.Layout(c.getName(), ClassTable.Kind.FINAL, fields);
  }

  private static RunShape shape(Class<?>... classes) {
    return new RunShape(false, Arrays.stream(classes).map(NodeValuesTest::layout).toList(), Set.of());
  }

  private static ObjectValues values(RunShape shape) throws Exception {
    return new ObjectValues(shape, NodeValuesTest.class.getClassLoader());
  }

  private static final RunShape TREE = shape(N.class, V1.class, V2.class, M.class, V3.class, V4.class, H.class);

  private static ValueType.Obj type(Class<?> c) {
    return new ValueType.Obj(c.getName());
  }

  private static Datum.Obj x(int value) {
    return new Datum.Obj(List.of(new Datum.Obj.Member("x", new Value.Int(value))));
  }

  private static V1 v1(int x) { var v = new V1(); v.x = x; return v; }
  private static V2 v2(int x) { var v = new V2(); v.x = x; return v; }

  @Test
  void aVariantObjectBecomesTheValueOfItsOwnClassAndTwoVariantsWithEqualFieldsDiffer() throws Exception {
    var values = values(TREE);
    var a = values.from(v1(7), type(N.class));
    var b = values.from(v2(7), type(N.class));
    assertEquals(x(7).asVariant(V1.class.getName()), a);
    assertEquals(x(7).asVariant(V2.class.getName()), b);
    assertNotEquals(a, b);
    assertNotEquals(ValueCodec.encodeInput(List.of(a)), ValueCodec.encodeInput(List.of(b)));
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[{\"" + V1.class.getName() + "\":{\"x\":7}}]}", ValueCodec.encodeInput(List.of(a)));
    // the same object read as its own variant type keeps the untagged form
    assertEquals(x(7), values.from(v1(7), type(V1.class)));
  }

  @Test
  void anIntermediateNodeNeverNamesItselfAndAVariantBelowItIsNamedByItsOwnClass() throws Exception {
    var values = values(TREE);
    var v3 = new V3();
    v3.j = 5L;
    v3.w = new int[] {1};
    var datum = values.from(v3, type(N.class));
    assertEquals(V3.class.getName(), ((Datum.Obj) datum).variant());
    assertEquals(datum, values.from(v3, type(M.class)));
    assertEquals(new Datum.Obj(List.of()).asVariant(V4.class.getName()), values.from(new V4(), type(M.class)));
  }

  @Test
  void aValueOfANodeIsMaterializedAsExactlyTheClassItNames() throws Exception {
    var values = values(TREE);
    for (var datum : List.of(x(3).asVariant(V1.class.getName()), x(3).asVariant(V2.class.getName()))) {
      Object built = values.to(datum, type(N.class));
      assertEquals(datum.variant(), built.getClass().getName());
      assertEquals(datum, values.from(built, type(N.class)));
    }
    var v3 = new Datum.Obj(List.of(new Datum.Obj.Member("j", new Value.Long(-1)),
        new Datum.Obj.Member("w", new Datum.Arr(List.of(new Value.Int(2), new Value.Int(3)))))).asVariant(V3.class.getName());
    var built = (V3) values.to(v3, type(M.class));
    assertEquals(-1L, built.j);
    assertArrayEquals(new int[] {2, 3}, built.w);
    assertNull(values.to(Datum.NULL, type(N.class)));
    assertEquals(Datum.NULL, values.from(null, type(N.class)));
  }

  @Test
  void aNodeTypedFieldKeepsItsVariantAndItsNull() throws Exception {
    var values = values(TREE);
    var h = new H();
    h.n = v2(9);
    h.m = new V4();
    h.k = 5;
    var datum = values.from(h, type(H.class));
    var expected = new Datum.Obj(List.of(
        new Datum.Obj.Member("n", x(9).asVariant(V2.class.getName())),
        new Datum.Obj.Member("m", new Datum.Obj(List.of()).asVariant(V4.class.getName())),
        new Datum.Obj.Member("k", new Value.Int(5))));
    assertEquals(expected, datum);
    var back = (H) values.to(datum, type(H.class));
    assertSame(V2.class, back.n.getClass());
    assertSame(V4.class, back.m.getClass());
    assertEquals(9, ((V2) back.n).x);
    var empty = new H();
    var nulls = values.from(empty, type(H.class));
    assertEquals(new Datum.Obj(List.of(new Datum.Obj.Member("n", Datum.NULL), new Datum.Obj.Member("m", Datum.NULL), new Datum.Obj.Member("k", new Value.Int(0)))), nulls);
    var round = (H) values.to(nulls, type(H.class));
    assertNull(round.n);
    assertNull(round.m);
  }

  @Test
  void aValueWithoutAClassOfTheNodeOrWithAnotherNodesClassIsRefusedBeforeACall() throws Exception {
    var values = values(TREE);
    assertThrows(JvmRunException.class, () -> values.to(x(1), type(N.class)));
    assertThrows(JvmRunException.class, () -> values.to(x(1).asVariant(V1.class.getName()), type(M.class)));
    assertThrows(JvmRunException.class, () -> values.to(x(1).asVariant("p.Elsewhere"), type(N.class)));
    assertThrows(JvmRunException.class, () -> values.to(x(1).asVariant(V1.class.getName()), type(V1.class)));
  }

  @Test
  void anObjectOfAClassOutsideTheTableOrASubclassOfAVariantIsNotAValueOfTheNode() throws Exception {
    // the node lists V1, V2 and M in the class; this table was cut to V1 only
    var cut = new RunShape(false, List.of(
        new ClassTable.Layout(N.class.getName(), ClassTable.Kind.ABSTRACT, List.of(), true, List.of(V1.class.getName())), layout(V1.class)), Set.of());
    var values = values(cut);
    assertEquals(x(1).asVariant(V1.class.getName()), values.from(v1(1), type(N.class)));
    var error = assertThrows(IllegalArgumentException.class, () -> values.from(v2(1), type(N.class)));
    assertTrue(error.getMessage().contains("is not a variant of node"), error.getMessage());
    // the table says final; the class is not, so an anonymous subclass of it is another class and no variant
    var loose = new RunShape(false, List.of(
        new ClassTable.Layout(LNode.class.getName(), ClassTable.Kind.ABSTRACT, List.of(), true, List.of(Loose.class.getName())),
        new ClassTable.Layout(Loose.class.getName(), ClassTable.Kind.FINAL, List.of())), Set.of());
    var sub = new Loose() {};
    var subError = assertThrows(IllegalArgumentException.class, () -> values(loose).from(sub, type(LNode.class)));
    assertTrue(subError.getMessage().contains("is not a variant of node"), subError.getMessage());
    assertEquals(new Datum.Obj(List.of()).asVariant(Loose.class.getName()), values(loose).from(new Loose(), type(LNode.class)));
  }

  @Test
  void aGeneratedValueIsRebuiltByItsSeedSoAHookWithNoOtherWayKeepsItsClassAndFields() throws Exception {
    var values = values(shape(Q.class, Q1.class, Q2.class));
    var first = (Datum.Obj) values.generate(type(Q.class), 4);
    assertEquals(Q1.class.getName(), first.variant());
    assertEquals(new Datum.Obj.Member("n", new Value.Int(104)), first.members().get(0));
    var built = (Q1) values.to(first, type(Q.class));
    assertEquals(104, built.n);
    var second = (Datum.Obj) values.generate(type(Q.class), 5);
    assertEquals(Q2.class.getName(), second.variant());
    assertNotEquals(first, second);
  }

  @Test
  void theWireOfAWorldWithNoNodeHasTheBytesItHadBeforeNodes() throws Exception {
    var shape = shape(V1.class, V2.class);
    var expected = new ByteArrayOutputStream();
    var out = new DataOutputStream(expected);
    out.writeBoolean(false);
    out.writeInt(2);
    for (var c : List.of(V1.class, V2.class)) {
      out.writeUTF(c.getName());
      out.writeUTF("final");
      out.writeBoolean(false);
      out.writeInt(1);
      out.writeUTF("x");
      out.writeUTF("I");
    }
    assertEquals(Base64.getEncoder().encodeToString(expected.toByteArray()), shape.wire());
    assertEquals(shape, RunShape.read(shape.wire()));
  }

  @Test
  void theWireKeepsTheMarksAndThePermittedListsOfNodesInTheirOrderWithOrWithoutFlags() {
    var shape = TREE;
    var read = RunShape.read(shape.wire());
    assertEquals(shape, read);
    assertEquals(List.<Class<?>>of(V1.class, V2.class, V3.class, V4.class).stream().map(Class::getName).toList(), read.classes().variants(type(N.class)));
    assertEquals(List.<Class<?>>of(V3.class, V4.class).stream().map(Class::getName).toList(), read.classes().variants(type(M.class)));
    assertTrue(read.classes().isNode(N.class.getName()) && read.classes().isNode(M.class.getName()));
    assertFalse(read.classes().isNode(V1.class.getName()));
    // with flags in the same world: the two optional blocks are read in either presence
    var layouts = new ArrayList<ClassTable.Layout>();
    for (var c : List.of(N.class, V1.class, V2.class, M.class, V3.class, V4.class, H.class)) {
      var l = layout(c);
      layouts.add(new ClassTable.Layout(l.name(), l.kind(), l.fields().stream()
          .map(f -> new ClassTable.FieldDecl(f.name(), f.descriptor(), f.name().equals("n"), false)).toList(), l.sealed(), l.permitted()));
    }
    var flagged = new RunShape(false, layouts, Set.of(), Set.of(0), Set.of());
    var back = RunShape.read(flagged.wire());
    assertEquals(flagged, back);
    assertTrue(back.classes().fields(type(H.class)).get(0).nullable());
    assertNotEquals(shape.wire(), flagged.wire());
  }

  @Test
  void aBlockOfTheWireThatIsNeitherFlagsNorNodesIsRefused() throws Exception {
    var bytes = new ByteArrayOutputStream();
    var out = new DataOutputStream(bytes);
    out.writeBoolean(false);
    out.writeInt(0);
    out.writeInt(3);
    assertThrows(IllegalArgumentException.class, () -> RunShape.read(Base64.getEncoder().encodeToString(bytes.toByteArray())));
  }
}
