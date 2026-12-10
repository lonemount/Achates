package achates.value;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.value.ClassTable.FieldDecl;
import achates.value.ClassTable.Kind;
import achates.value.ClassTable.Layout;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Nodes of closed class trees in {@code achates-value/0.1} (docs/value-format.md section 15): the class of a value, the table, the errors. */
@Tag("fast")
class NodeCodecTest {
  private static FieldDecl f(String name, String type) {
    return new FieldDecl(name, type);
  }

  private static Layout fin(String name, FieldDecl... fields) {
    return new Layout(name, Kind.FINAL, List.of(fields));
  }

  private static Layout node(String name, String... permitted) {
    return new Layout(name, Kind.ABSTRACT, List.of(), true, List.of(permitted));
  }

  /**
   * S lists B before A, and the two have equal fields. T lists A, then the intermediate node M (A2, A3), then two empty variants.
   * A3 holds an S, H holds a T, and the default-package node N has the variant X whose only field is also called X.
   */
  private static final ClassTable T = new ClassTable(List.of(
      node("p.S", "p.B", "p.A"),
      fin("p.A", f("x", "I")),
      fin("p.B", f("x", "I")),
      node("p.T", "p.A", "p.M", "p.E1", "p.E2"),
      node("p.M", "p.A2", "p.A3"),
      fin("p.A2", f("w", "[I")),
      fin("p.A3", f("s", "Lp/S;")),
      fin("p.E1"),
      fin("p.E2"),
      fin("p.H", f("t", "Lp/T;"), f("k", "J")),
      node("N", "X", "Y"),
      fin("X", f("X", "I")),
      fin("Y"),
      new Layout("p.Abs", Kind.ABSTRACT, List.of(f("v", "I")))));

  private static ValueType.Obj obj(String name) {
    return new ValueType.Obj(name);
  }

  private static List<ValueType> types(String descriptors) throws ValueFormatException {
    return ValueCodec.parseTypes(descriptors, T);
  }

  private static Datum.Obj a(int x) {
    return T.variant(obj("p.S"), "p.A", List.of(new Value.Int(x)));
  }

  private static Datum.Obj b(int x) {
    return T.variant(obj("p.S"), "p.B", List.of(new Value.Int(x)));
  }

  private static String line(String... values) {
    return "{\"v\":\"achates-value/0.1\",\"args\":[" + String.join(",", values) + "]}";
  }

  private static ErrorCode fails(String value, String descriptor) throws ValueFormatException {
    var types = types(descriptor);
    return assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(line(value), types, T)).code();
  }

  @Test
  void theVariantsAreTheFinalClassesBelowANodeDepthFirstThroughItsPermittedLists() {
    assertEquals(List.of("p.B", "p.A"), T.variants(obj("p.S")));
    assertEquals(List.of("p.A", "p.A2", "p.A3", "p.E1", "p.E2"), T.variants(obj("p.T")));
    assertEquals(List.of("p.A2", "p.A3"), T.variants(obj("p.M")));
    assertTrue(T.isNode("p.S") && T.isNode("p.M") && T.isNode("N"));
    assertFalse(T.isNode("p.A") || T.isNode("p.H") || T.isNode("p.Abs"));
    assertThrows(IllegalArgumentException.class, () -> T.variants(obj("p.A")));
    assertThrows(IllegalArgumentException.class, () -> T.fields(obj("p.S")));
  }

  @Test
  void aValueOfANodeIsWrittenWithTheClassOfItsVariant() throws ValueFormatException {
    assertEquals(line("{\"p.A\":{\"x\":7}}"), ValueCodec.encodeInput(List.of(a(7))));
    assertEquals(line("{\"p.B\":{\"x\":7}}"), ValueCodec.encodeInput(List.of(b(7))));
    for (var value : List.of(a(7), b(7), a(-2147483648), b(2147483647))) {
      var text = ValueCodec.encodeInput(List.of(value));
      assertEquals(List.of(value), ValueCodec.decodeInput(text, types("Lp/S;"), T));
      assertEquals(text, ValueCodec.encodeInput(ValueCodec.decodeInput(text, types("Lp/S;"), T)));
    }
  }

  @Test
  void eachVariantIsReadAsItsOwnClass() throws ValueFormatException {
    var values = new ArrayList<Datum>();
    values.add(T.variant(obj("p.T"), "p.A", List.of(new Value.Int(1))));
    values.add(T.variant(obj("p.T"), "p.A2", List.of(new Datum.Arr(List.of(new Value.Int(1), new Value.Int(2))))));
    values.add(T.variant(obj("p.T"), "p.A3", List.of(a(3))));
    values.add(T.variant(obj("p.T"), "p.E1", List.of()));
    values.add(T.variant(obj("p.T"), "p.E2", List.of()));
    var read = ValueCodec.decodeInput(ValueCodec.encodeInput(values), types("Lp/T;Lp/T;Lp/T;Lp/T;Lp/T;"), T);
    assertEquals(values, read);
    for (int k = 0; k < values.size(); k++) {
      assertEquals(T.variants(obj("p.T")).get(k), ((Datum.Obj) read.get(k)).variant());
    }
    assertEquals(line("{\"p.A\":{\"x\":1}}", "{\"p.A2\":{\"w\":[1,2]}}", "{\"p.A3\":{\"s\":{\"p.A\":{\"x\":3}}}}", "{\"p.E1\":{}}", "{\"p.E2\":{}}"),
        ValueCodec.encodeInput(values));
  }

  @Test
  void twoVariantsWithEqualFieldsAreNotEqual() throws ValueFormatException {
    assertEquals(a(7).asVariantless(), b(7).asVariantless());
    assertNotEquals(a(7), b(7));
    assertNotEquals(ValueCodec.encodeInput(List.of(a(7))), ValueCodec.encodeInput(List.of(b(7))));
    var e1 = T.variant(obj("p.T"), "p.E1", List.of());
    var e2 = T.variant(obj("p.T"), "p.E2", List.of());
    assertEquals(e1.asVariantless(), e2.asVariantless());
    assertNotEquals(e1, e2);
    assertNotEquals(ValueCodec.decodeInput(line("{\"p.E1\":{}}"), types("Lp/T;"), T), ValueCodec.decodeInput(line("{\"p.E2\":{}}"), types("Lp/T;"), T));
    assertNotEquals(ValueCodec.decodeInput(line("{\"p.A\":{\"x\":7}}"), types("Lp/S;"), T), ValueCodec.decodeInput(line("{\"p.B\":{\"x\":7}}"), types("Lp/S;"), T));
    // a value of a node and the object of the variant are different data, too
    assertNotEquals(a(7), a(7).asVariantless());
  }

  @Test
  void nullIsAValueOfANodeAtTheTopInAFieldAndInTheOutcome() throws ValueFormatException {
    assertEquals(List.of(Datum.NULL, a(1)), ValueCodec.decodeInput(line("null", "{\"p.A\":{\"x\":1}}"), types("Lp/S;Lp/S;"), T));
    var holder = T.object(obj("p.H"), List.of(Datum.NULL, new Value.Long(5)));
    var text = ValueCodec.encodeInput(List.of(holder));
    assertEquals(line("{\"t\":null,\"k\":\"5\"}"), text);
    assertEquals(List.of(holder), ValueCodec.decodeInput(text, types("Lp/H;"), T));
    var set = T.object(obj("p.H"), List.of(T.variant(obj("p.T"), "p.E2", List.of()), new Value.Long(-5)));
    assertEquals(List.of(set), ValueCodec.decodeInput(ValueCodec.encodeInput(List.of(set)), types("Lp/H;"), T));
    var ok = new Outcome.Ok(a(4), List.of(b(5), Datum.NULL));
    var out = ValueCodec.encodeOutcome(ok);
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":{\"p.A\":{\"x\":4}},\"post\":[{\"p.B\":{\"x\":5}},null]}", out);
    assertEquals(ok, ValueCodec.decodeOutcome(out, obj("p.S"), types("Lp/S;Lp/S;"), T));
    var nothing = new Outcome.Ok(Datum.NULL, List.of());
    assertEquals(nothing, ValueCodec.decodeOutcome(ValueCodec.encodeOutcome(nothing), obj("p.S"), List.of(), T));
  }

  @Test
  void aClassOfTheNodeIsAMemberOutsideTheFieldsSoAFieldOfTheSameSpellingDoesNotCollide() throws ValueFormatException {
    var x = T.variant(obj("N"), "X", List.of(new Value.Int(9)));
    var text = ValueCodec.encodeInput(List.of(x));
    assertEquals(line("{\"X\":{\"X\":9}}"), text);
    assertEquals(List.of(x), ValueCodec.decodeInput(text, types("LN;"), T));
    assertEquals(List.of(T.variant(obj("N"), "Y", List.of())), ValueCodec.decodeInput(line("{\"Y\":{}}"), types("LN;"), T));
    // the untagged fields of X read as the class X with a payload that is no object
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("{\"X\":9}", "LN;"));
  }

  @Test
  void aValueOfANodeWithoutExactlyOneKnownVariantIsRefusedWithTheOrderOfSection15() throws ValueFormatException {
    assertEquals(ErrorCode.MISSING_MEMBER, fails("{}", "Lp/S;"));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.A\":{\"x\":1},\"p.B\":{\"x\":1}}", "Lp/S;"));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.A\":{\"x\":1},\"q\":null}", "Lp/S;"));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.Z\":{\"x\":1}}", "Lp/S;"));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.Z\":null}", "Lp/S;"), "the class is found before the payload is looked at");
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.S\":{\"x\":1}}", "Lp/S;"), "the node is no variant of itself");
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.M\":{\"w\":[]}}", "Lp/T;"), "nor is an intermediate node");
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.E1\":{}}", "Lp/S;"), "a variant of another node");
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.A\":{\"x\":1}}", "LN;"));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"x\":1}", "Lp/S;"), "the untagged object of a variant");
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("{\"p.A\":null}", "Lp/S;"), "a payload is never null");
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("{\"p.A\":1}", "Lp/S;"));
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("{\"p.A\":[1]}", "Lp/S;"));
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("1", "Lp/S;"));
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("[]", "Lp/S;"));
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("\"p.A\"", "Lp/S;"));
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("true", "Lp/S;"));
    assertEquals(ErrorCode.MISSING_MEMBER, fails("{\"p.A\":{}}", "Lp/S;"));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.A\":{\"x\":1,\"y\":2}}", "Lp/S;"));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.A\":{\"w\":[]}}", "Lp/S;"), "the fields of another variant");
    assertEquals(ErrorCode.TYPE_MISMATCH, fails("{\"p.A\":{\"x\":true}}", "Lp/S;"));
    assertEquals(ErrorCode.RANGE, fails("{\"p.A\":{\"x\":2147483648}}", "Lp/S;"));
    assertEquals(ErrorCode.NUMBER_FORMAT, fails("{\"p.A\":{\"x\":1.0}}", "Lp/S;"));
    assertEquals(ErrorCode.DUPLICATE_MEMBER, fails("{\"p.A\":{\"x\":1},\"p.A\":{\"x\":2}}", "Lp/S;"));
    assertEquals(ErrorCode.DUPLICATE_MEMBER, fails("{\"p.A\":{\"x\":1,\"x\":2}}", "Lp/S;"));
  }

  @Test
  void aMessageNamesThePathThroughTheNodesAndTheClass() throws ValueFormatException {
    var types = types("Lp/H;");
    var e = assertThrows(ValueFormatException.class,
        () -> ValueCodec.decodeInput(line("{\"t\":{\"p.A3\":{\"s\":{\"p.B\":{\"x\":\"1\"}}}},\"k\":\"0\"}"), types, T));
    assertEquals(ErrorCode.TYPE_MISMATCH, e.code());
    assertTrue(e.getMessage().contains("args[0].t.p.A3.s.p.B.x"), e.getMessage());
    var wrong = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(line("{\"t\":{\"p.B\":{\"x\":1}},\"k\":\"0\"}"), types, T));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, wrong.code());
    assertTrue(wrong.getMessage().contains("args[0].t") && wrong.getMessage().contains("p.B"), wrong.getMessage());
  }

  @Test
  void aVariantTypedBoundaryKeepsTheUntaggedObjectOfSection5() throws ValueFormatException {
    var plain = T.object(obj("p.A"), List.of(new Value.Int(7)));
    assertEquals(line("{\"x\":7}"), ValueCodec.encodeInput(List.of(plain)));
    assertEquals(List.of(plain), ValueCodec.decodeInput(line("{\"x\":7}"), types("Lp/A;"), T));
    assertEquals(ErrorCode.UNKNOWN_MEMBER, fails("{\"p.A\":{\"x\":7}}", "Lp/A;"), "the class is not a member of an object of a variant type");
    // the same variant in a node-typed field and in a variant-typed one
    assertEquals(List.of(T.variant(obj("p.T"), "p.A", List.of(new Value.Int(7)))), ValueCodec.decodeInput(line("{\"p.A\":{\"x\":7}}"), types("Lp/T;"), T));
  }

  @Test
  void aNodeIsATypeOfADescriptorOnlyWhenTheTableHoldsItCodable() throws ValueFormatException {
    assertEquals(List.of(obj("p.S"), obj("p.M"), obj("N")), types("Lp/S;Lp/M;LN;"));
    var abs = assertThrows(ValueFormatException.class, () -> ValueCodec.parseTypes("Lp/Abs;", T));
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, abs.code());
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> ValueCodec.parseTypes("Lp/S;", ClassTable.EMPTY)).code());
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> ValueCodec.parseTypes("[Lp/S;", T)).code(), "an array of nodes");
  }

  private static String why(ClassTable table, String name) {
    return table.refusal(name).orElse("");
  }

  @Test
  void aNodeThatTheFormatCannotCodeIsNotCodableAndNeitherIsWhatNeedsIt() {
    var table = new ClassTable(List.of(
        node("q.Field"), // no permitted list
        new Layout("q.Fielded", Kind.ABSTRACT, List.of(f("v", "I")), true, List.of("q.V")),
        new Layout("q.Iface", Kind.INTERFACE, List.of(), true, List.of("q.V")),
        new Layout("q.Open", Kind.CLASS, List.of(), true, List.of("q.V")),
        node("q.Leaf", "q.NotFinal"),
        new Layout("q.NotFinal", Kind.CLASS, List.of()),
        node("q.Missing", "q.Nowhere"),
        node("q.Twice", "q.V", "q.V"),
        node("q.LoopA", "q.LoopB"),
        node("q.LoopB", "q.LoopA"),
        node("q.Bad", "q.Dbl"),
        fin("q.Dbl", f("d", "D")),
        fin("q.V"),
        fin("q.Uses", f("n", "Lq/Missing;")),
        node("q.Good", "q.V"),
        node("q.Deep", "q.Good", "q.Uses")));
    for (var name : List.of("q.Field", "q.Fielded", "q.Iface", "q.Open", "q.Leaf", "q.Missing", "q.Twice", "q.LoopA", "q.LoopB", "q.Bad", "q.Uses", "q.Deep")) {
      assertFalse(table.isNode(name), name);
      assertTrue(table.refusal(name).isPresent(), name);
    }
    assertTrue(table.isNode("q.Good"));
    assertEquals(List.of("q.V"), table.variants(obj("q.Good")));
    assertTrue(why(table, "q.Field").contains("permitted"), why(table, "q.Field"));
    assertTrue(why(table, "q.Fielded").contains("instance field v"), why(table, "q.Fielded"));
    assertTrue(why(table, "q.Iface").contains("abstract"), why(table, "q.Iface"));
    assertTrue(why(table, "q.Leaf").contains("neither final nor a node"), why(table, "q.Leaf"));
    assertTrue(why(table, "q.Missing").contains("not in the table"), why(table, "q.Missing"));
    assertTrue(why(table, "q.Twice").contains("twice"), why(table, "q.Twice"));
    assertTrue(why(table, "q.LoopA").contains("no variant"), why(table, "q.LoopA"));
    assertTrue(why(table, "q.Bad").contains("q.Dbl"), why(table, "q.Bad"));
    assertTrue(why(table, "q.Uses").contains("q.Missing"), why(table, "q.Uses"));
    assertTrue(why(table, "q.Deep").contains("q.Uses"), why(table, "q.Deep"));
    assertThrows(IllegalArgumentException.class, () -> new Layout("q.NoMark", Kind.ABSTRACT, List.of(), false, List.of("q.V")));
  }

  @Test
  void aVariantNamedInTwoListsIsFoundOnceAndAListThatNamesItsOwnNodeTerminates() {
    var table = new ClassTable(List.of(
        node("r.Top", "r.Mid", "r.V"),
        node("r.Mid", "r.V", "r.Top", "r.W"),
        fin("r.V"),
        fin("r.W")));
    assertTrue(table.isNode("r.Top"));
    assertEquals(List.of("r.V", "r.W"), table.variants(obj("r.Top")));
  }

  @Test
  void aVariantOfOtherNodesIsRefusedByTheBuilderOfAValue() {
    assertThrows(IllegalArgumentException.class, () -> T.variant(obj("p.S"), "p.E1", List.of()));
    assertThrows(IllegalArgumentException.class, () -> T.variant(obj("p.S"), "p.M", List.of()));
    assertThrows(IllegalArgumentException.class, () -> T.variant(obj("p.S"), "p.A", List.of()));
    assertThrows(IllegalArgumentException.class, () -> a(1).asVariant("p A"));
  }

  /** A recursive tree is not a type of the checker, but a table can hold one: the writer's depth must hold for it. */
  @Test
  void aNodeCostsTwoLevelsOfNestingAndTheWriterNeverWritesALineNoReaderAccepts() throws ValueFormatException {
    var table = new ClassTable(List.of(node("d.N", "d.W", "d.E"), fin("d.W", f("n", "Ld/N;")), fin("d.E")));
    var type = obj("d.N");
    Datum chain = Datum.NULL;
    int widest = 0;
    for (int n = 1; n <= 20; n++) {
      chain = table.variant(type, "d.W", List.of(chain));
      String text;
      try {
        text = ValueCodec.encodeInput(List.of(chain));
      } catch (IllegalArgumentException e) {
        var hand = "null";
        for (int k = 0; k < n; k++) {
          hand = "{\"d.W\":{\"n\":" + hand + "}}";
        }
        var tooDeep = line(hand);
        var code = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(tooDeep, List.of(type), table)).code();
        assertEquals(ErrorCode.SYNTAX, code);
        break;
      }
      assertEquals(List.of(chain), ValueCodec.decodeInput(text, List.of(type), table), "a chain of " + n);
      widest = n;
    }
    assertTrue(widest >= 14 && widest <= 15, "every level of a node is two levels of the line: " + widest);
  }
}
