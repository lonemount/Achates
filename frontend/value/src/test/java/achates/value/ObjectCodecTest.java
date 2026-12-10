package achates.value;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.value.ClassTable.FieldDecl;
import achates.value.ClassTable.Kind;
import achates.value.ClassTable.Layout;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Objects in {@code achates-value/0.1} (docs/value-format.md section 5): round trips, the table, the writer's depth, the errors. */
@Tag("fast")
class ObjectCodecTest {
  private static FieldDecl f(String name, String type) {
    return new FieldDecl(name, type);
  }

  private static Layout fin(String name, FieldDecl... fields) {
    return new Layout(name, Kind.FINAL, List.of(fields));
  }

  private static final ClassTable T = new ClassTable(List.of(
      fin("p.Point", f("x", "I"), f("y", "I")),
      fin("p.Seg", f("a", "Lp/Point;"), f("b", "Lp/Point;"), f("len", "J")),
      new Layout("p.Box", Kind.CLASS, List.of(f("w", "[I"), f("g", "[[J"), f("z", "Z"), f("b", "B"), f("c", "C"), f("s", "S"))),
      fin("p.BoxF", f("w", "[I"), f("g", "[[J"), f("z", "Z"), f("b", "B"), f("c", "C"), f("s", "S")),
      fin("p.Node", f("v", "I"), f("next", "Lp/Node;")),
      fin("p.Ping", f("pong", "Lp/Pong;")),
      fin("p.Pong", f("ping", "Lp/Ping;"), f("n", "J")),
      fin("p.Empty"),
      fin("p.Str", f("s", "Ljava/lang/String;")),
      fin("p.Dbl", f("d", "D")),
      fin("p.Holder", f("s", "Lp/Str;")),
      new Layout("p.Abs", Kind.ABSTRACT, List.of(f("v", "I"))),
      new Layout("p.Iface", Kind.INTERFACE, List.of()),
      fin("p.HoldsAbs", f("a", "Lp/Abs;")),
      fin("p.Objs", f("ps", "[Lp/Point;")),
      fin("p.Odd", f("naïve", "I")),
      fin("p.Stray", f("class", "I"), f("v", "I")),
      fin("p.Outer$Inner", f("k", "I"))));

  private static ValueType.Obj obj(String name) {
    return new ValueType.Obj(name);
  }

  private static List<ValueType> types(String descriptors) throws ValueFormatException {
    return ValueCodec.parseTypes(descriptors, T);
  }

  private static Datum.Obj point(int x, int y) {
    return T.object(obj("p.Point"), List.of(new Value.Int(x), new Value.Int(y)));
  }

  @Test
  void anObjectIsWrittenByFieldNameInDeclarationOrder() throws ValueFormatException {
    var line = ValueCodec.encodeInput(List.of(point(1, -2)));
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[{\"x\":1,\"y\":-2}]}", line);
    assertEquals(List.of(point(1, -2)), ValueCodec.decodeInput(line, types("Lp/Point;"), T));
  }

  @Test
  void aNestedObjectAnArrayFieldAndNullsRoundTripByteForByte() throws ValueFormatException {
    var seg = T.object(obj("p.Seg"), List.of(point(1, 2), Datum.NULL, new Value.Long(Long.MIN_VALUE)));
    var box = T.object(obj("p.Box"), List.of(
        new Datum.Arr(List.of(new Value.Int(1), new Value.Int(-1))),
        new Datum.Arr(List.of(Datum.NULL, new Datum.Arr(List.of()), new Datum.Arr(List.of(new Value.Long(7))))),
        new Value.Bool(true), new Value.Int(-128), new Value.Int(65535), new Value.Int(32767)));
    var args = List.<Datum>of(seg, box, Datum.NULL, new Value.Int(3));
    var line = ValueCodec.encodeInput(args);
    assertEquals(
        "{\"v\":\"achates-value/0.1\",\"args\":[{\"a\":{\"x\":1,\"y\":2},\"b\":null,\"len\":\"-9223372036854775808\"},"
            + "{\"w\":[1,-1],\"g\":[null,[],[\"7\"]],\"z\":true,\"b\":-128,\"c\":65535,\"s\":32767},null,3]}",
        line);
    var back = ValueCodec.decodeInput(line, types("Lp/Seg;Lp/Box;Lp/Point;I"), T);
    assertEquals(args, back);
    assertEquals(line, ValueCodec.encodeInput(back));
  }

  @Test
  void anObjectOfKindClassIsCodedAsOneOfKindFinalWithTheSameFields() throws ValueFormatException {
    var values = List.<Datum>of(new Datum.Arr(List.of(new Value.Int(5))), Datum.NULL, new Value.Bool(false), new Value.Int(0), new Value.Int(1), new Value.Int(2));
    var asClass = ValueCodec.encodeInput(List.of(T.object(obj("p.Box"), values)));
    var asFinal = ValueCodec.encodeInput(List.of(T.object(obj("p.BoxF"), values)));
    assertEquals(asFinal, asClass);
    assertEquals(ValueCodec.decodeInput(asFinal, types("Lp/BoxF;"), T), ValueCodec.decodeInput(asClass, types("Lp/Box;"), T));
    assertTrue(T.refusal("p.Box").isEmpty());
    assertTrue(T.refusal("p.BoxF").isEmpty());
  }

  @Test
  void aRecursiveClassHasObjectsOfAnyFiniteDepthThatFitTheNesting() throws ValueFormatException {
    Datum list = Datum.NULL;
    for (int k = 0; k < 14; k++) {
      list = T.object(obj("p.Node"), List.of(new Value.Int(k), list));
    }
    var line = ValueCodec.encodeInput(List.of(list));
    assertEquals(List.of(list), ValueCodec.decodeInput(line, types("Lp/Node;"), T));
    // the 31st object's innermost value sits at nesting 33
    for (int k = 14; k < 31; k++) {
      list = T.object(obj("p.Node"), List.of(new Value.Int(k), list));
    }
    var deep = list;
    assertThrows(IllegalArgumentException.class, () -> ValueCodec.encodeInput(List.of(deep)));
    var text = "{\"v\":\"achates-value/0.1\",\"args\":[" + "{\"v\":0,\"next\":".repeat(31) + "null" + "}".repeat(31) + "]}";
    assertEquals(ErrorCode.SYNTAX, assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(text, types("Lp/Node;"), T)).code());
  }

  @Test
  void theWriterAndTheReaderStopAtTheSameNesting() throws ValueFormatException {
    // an `ok` line: the object is at nesting 1, so a chain of n objects puts the last value at nesting n + 1
    for (int n : new int[] {31, 32}) {
      Datum list = Datum.NULL;
      for (int k = 0; k < n; k++) {
        list = T.object(obj("p.Node"), List.of(new Value.Int(k), list));
      }
      var outcome = new Outcome.Ok(list, List.of());
      if (n == 31) {
        var line = ValueCodec.encodeOutcome(outcome);
        assertEquals(outcome, ValueCodec.decodeOutcome(line, obj("p.Node"), List.of(), T));
      } else {
        assertThrows(IllegalArgumentException.class, () -> ValueCodec.encodeOutcome(outcome));
      }
    }
  }

  @Test
  void aCycleOfClassesIsCodableAndTheCodableSetIsTheGreatestOne() {
    assertTrue(T.refusal("p.Ping").isEmpty());
    assertTrue(T.refusal("p.Pong").isEmpty());
    assertTrue(T.refusal("p.Node").isEmpty());
    assertTrue(T.refusal("p.Outer$Inner").isEmpty());
  }

  @Test
  void aClassThatIsNotCodableHasAReason() {
    for (var c : List.of("p.Str", "p.Dbl", "p.Holder", "p.Abs", "p.Iface", "p.HoldsAbs", "p.Objs", "p.Odd", "p.Nope", "java.lang.String")) {
      assertTrue(T.refusal(c).isPresent(), c);
      var e = assertThrows(ValueFormatException.class, () -> types("L" + c.replace('.', '/') + ";"));
      assertEquals(ErrorCode.UNSUPPORTED_TYPE, e.code(), c);
      assertTrue(e.getMessage().startsWith("unsupported-type: "), e.getMessage());
    }
    assertTrue(T.refusal("p.Holder").get().contains("p.Str"));
    assertTrue(T.refusal("p.Odd").get().contains("na"));
  }

  @Test
  void objectDescriptorsUseInternalNamesAndTheTableUsesBinaryNames() throws ValueFormatException {
    var table = new ClassTable(List.of(fin("p.A"), fin("p.q.A"), fin("p.Outer$Inner")));
    for (var name : List.of("p.A", "p.q.A", "p.Outer$Inner")) {
      assertTrue(table.refusal(name).isEmpty(), name);
      var descriptor = "L" + name.replace('.', '/') + ";";
      assertEquals(obj(name), ValueType.ofDescriptor(descriptor, table));
      assertEquals(List.of(ValueType.INT, obj(name)), ValueCodec.parseTypes("I" + descriptor, table));
    }
    for (var descriptor : List.of("Lp.A;", "Lp.q.A;", "Lp.q/A;", "Lp/q.A;", "Lp.Outer$Inner;")) {
      assertEquals(ErrorCode.UNSUPPORTED_TYPE,
          assertThrows(ValueFormatException.class, () -> ValueType.ofDescriptor(descriptor, table)).code(), descriptor);
      assertEquals(ErrorCode.UNSUPPORTED_TYPE,
          assertThrows(ValueFormatException.class, () -> ValueCodec.parseTypes("I" + descriptor, table)).code(), descriptor);
    }
  }

  @Test
  void anInvalidFieldDescriptorRefusesItsClassAndEveryClassThatHoldsIt() throws ValueFormatException {
    for (var descriptor : List.of("Lp.q.A;", "Lp.q/A;", "Lp/q.A;")) {
      var table = new ClassTable(List.of(
          fin("p.K", f("h", "Lp/H;")),
          fin("p.H", f("a", descriptor)),
          fin("p.q.A"),
          fin("p.Valid", f("a", "Lp/q/A;"))));
      assertTrue(table.refusal("p.q.A").isEmpty());
      assertTrue(table.refusal("p.Valid").isEmpty());
      assertEquals(List.of(new ClassTable.Field("a", obj("p.q.A"))), table.fields(obj("p.Valid")));
      assertEquals(obj("p.Valid"), ValueType.ofDescriptor("Lp/Valid;", table));
      assertTrue(table.refusal("p.H").orElseThrow().contains(descriptor));
      assertTrue(table.refusal("p.K").orElseThrow().contains("p.H"));
      for (var refused : List.of("Lp/H;", "Lp/K;")) {
        assertEquals(ErrorCode.UNSUPPORTED_TYPE,
            assertThrows(ValueFormatException.class, () -> ValueType.ofDescriptor(refused, table)).code(), refused);
      }
    }
  }

  @Test
  void aClassOfAnotherTableIsNotCodableHere() {
    var other = new ClassTable(List.of(fin("p.Point", f("x", "I"), f("y", "I")), fin("q.Z", f("p", "Lp/Point;"))));
    assertTrue(other.refusal("q.Z").isEmpty());
    assertTrue(T.refusal("q.Z").isPresent());
    assertTrue(ClassTable.EMPTY.refusal("p.Point").isPresent());
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> ValueCodec.parseTypes("Lp/Point;")).code());
  }

  @Test
  void aTableRefusesTwoClassesOfOneNameAndTwoFieldsOfOneName() {
    assertThrows(IllegalArgumentException.class, () -> new ClassTable(List.of(fin("p.A"), fin("p.A"))));
    assertThrows(IllegalArgumentException.class, () -> new ClassTable(List.of(fin("p.A", f("x", "I"), f("x", "J")))));
  }

  @Test
  void aFieldNamedLikeAnOutcomeKeyOrVersionIsOnlyAField() throws ValueFormatException {
    var o = T.object(obj("p.Stray"), List.of(new Value.Int(1), new Value.Int(2)));
    var line = ValueCodec.encodeInput(List.of(o));
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[{\"class\":1,\"v\":2}]}", line);
    assertEquals(List.of(o), ValueCodec.decodeInput(line, types("Lp/Stray;"), T));
  }

  @Test
  void aWrittenObjectIsInPostAndAConstructedObjectIsTheResult() throws ValueFormatException {
    var written = new Outcome.Ok(null, List.of(point(5, 6), Datum.NULL));
    var line = ValueCodec.encodeOutcome(written);
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":null,\"post\":[{\"x\":5,\"y\":6},null]}", line);
    assertEquals(written, ValueCodec.decodeOutcome(line, null, types("Lp/Point;Lp/Point;"), T));

    var constructed = new Outcome.Ok(point(1, 2), List.of());
    var cline = ValueCodec.encodeOutcome(constructed);
    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":{\"x\":1,\"y\":2},\"post\":[]}", cline);
    assertEquals(constructed, ValueCodec.decodeOutcome(cline, obj("p.Point"), List.of(), T));
    // the constructed object read as a void result is a type mismatch: the reader is given the class as the return type
    assertEquals(ErrorCode.TYPE_MISMATCH, assertThrows(ValueFormatException.class, () -> ValueCodec.decodeOutcome(cline, null, List.of(), T)).code());
  }

  @Test
  void aNullObjectIsNullAndAnObjectMemberOfAPrimitiveFieldIsNotNull() throws ValueFormatException {
    var line = "{\"v\":\"achates-value/0.1\",\"args\":[null]}";
    assertEquals(List.of(Datum.NULL), ValueCodec.decodeInput(line, types("Lp/Point;"), T));
    var bad = "{\"v\":\"achates-value/0.1\",\"args\":[{\"x\":null,\"y\":1}]}";
    var e = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(bad, types("Lp/Point;"), T));
    assertEquals(ErrorCode.TYPE_MISMATCH, e.code());
    assertTrue(e.getMessage().contains("args[0].x"), e.getMessage());
  }

  @Test
  void anObjectNamesItsFirstErrorByPath() throws ValueFormatException {
    var bad = "{\"v\":\"achates-value/0.1\",\"args\":[{\"a\":{\"x\":1,\"y\":2},\"b\":{\"x\":1,\"y\":2147483648},\"len\":\"1\"}]}";
    var e = assertThrows(ValueFormatException.class, () -> ValueCodec.decodeInput(bad, types("Lp/Seg;"), T));
    assertEquals(ErrorCode.RANGE, e.code());
    assertTrue(e.getMessage().contains("args[0].b.y"), e.getMessage());
  }

  @Test
  void anObjectTypeAndAnArrayOfObjectsHaveTheirDescriptors() throws ValueFormatException {
    assertEquals("Lp/Outer$Inner;", obj("p.Outer$Inner").descriptor());
    assertEquals(obj("p.Point"), types("Lp/Point;").get(0));
    assertThrows(IllegalArgumentException.class, () -> new ValueType.Array(obj("p.Point")));
    assertThrows(IllegalArgumentException.class, () -> new ValueType.Array(new ValueType.Array(obj("p.Point"))));
    assertThrows(IllegalArgumentException.class, () -> obj("p/Point"));
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> types("[Lp/Point;")).code());
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> types("Lp/Point")).code());
  }

  @Test
  void anObjectDatumHasUniqueAsciiMemberNamesAndTheTableBuildsItInOrder() {
    assertThrows(IllegalArgumentException.class, () -> new Datum.Obj(List.of(new Datum.Obj.Member("x", Datum.NULL), new Datum.Obj.Member("x", Datum.NULL))));
    assertThrows(IllegalArgumentException.class, () -> new Datum.Obj.Member("a\"b", Datum.NULL));
    assertThrows(IllegalArgumentException.class, () -> new Datum.Obj.Member("naïve", Datum.NULL));
    assertThrows(IllegalArgumentException.class, () -> new Datum.Obj.Member("", Datum.NULL));
    assertThrows(IllegalArgumentException.class, () -> new Datum.Obj.Member("1x", Datum.NULL));
    assertThrows(IllegalArgumentException.class, () -> T.object(obj("p.Point"), List.of(new Value.Int(1))));
    assertThrows(IllegalArgumentException.class, () -> T.object(obj("p.Str"), List.of(Datum.NULL)));
    assertEquals(new Value.Int(2), point(1, 2).get("y"));
    assertEquals(null, point(1, 2).get("z"));
    assertEquals(List.of("x", "y"), T.fields(obj("p.Point")).stream().map(ClassTable.Field::name).toList());
  }

  @Test
  void objectsAreEqualByFieldsAndTheValueFormatWritesNoClass() {
    assertEquals(point(1, 2), point(1, 2));
    assertFalse(point(1, 2).equals(point(2, 1)));
    // two classes with the same fields are the same datum: the class is the type's, never the value's
    var a = T.object(obj("p.Point"), List.of(new Value.Int(1), new Value.Int(2)));
    var b = new ClassTable(List.of(fin("q.Pair", f("x", "I"), f("y", "I")))).object(obj("q.Pair"), List.of(new Value.Int(1), new Value.Int(2)));
    assertEquals(a, b);
    assertEquals(ValueCodec.encodeInput(List.of(a)), ValueCodec.encodeInput(List.of(b)));
  }

  @Test
  void randomObjectTreesRoundTripAndEqualTreesGiveEqualBytes() throws ValueFormatException {
    var rnd = new Random(20261006);
    for (int k = 0; k < 500; k++) {
      var segs = new ArrayList<Datum>();
      for (int j = 0; j < 3; j++) {
        segs.add(rnd.nextInt(5) == 0 ? Datum.NULL : seg(rnd));
      }
      var args = List.<Datum>of(segs.get(0), segs.get(1), box(rnd), segs.get(2), new Value.Int(rnd.nextInt()));
      var line = ValueCodec.encodeInput(args);
      var back = ValueCodec.decodeInput(line, types("Lp/Seg;Lp/Seg;Lp/Box;Lp/Seg;I"), T);
      assertEquals(args, back);
      assertEquals(line, ValueCodec.encodeInput(back));
      var out = new Outcome.Ok(args.get(2), List.of(args.get(0), args.get(1)));
      var oline = ValueCodec.encodeOutcome(out);
      assertEquals(out, ValueCodec.decodeOutcome(oline, obj("p.Box"), types("Lp/Seg;Lp/Seg;"), T));
      assertEquals(oline, ValueCodec.encodeOutcome(ValueCodec.decodeOutcome(oline, obj("p.Box"), types("Lp/Seg;Lp/Seg;"), T)));
    }
  }

  private static Datum seg(Random rnd) {
    return T.object(obj("p.Seg"), List.of(
        rnd.nextInt(4) == 0 ? Datum.NULL : point(rnd.nextInt(), rnd.nextInt()),
        rnd.nextInt(4) == 0 ? Datum.NULL : point(rnd.nextInt(), rnd.nextInt()),
        new Value.Long(rnd.nextLong())));
  }

  private static Datum box(Random rnd) {
    Datum w = rnd.nextInt(4) == 0 ? Datum.NULL : ints(rnd);
    var rows = new ArrayList<Datum>();
    for (int r = rnd.nextInt(4); r > 0; r--) {
      rows.add(rnd.nextInt(4) == 0 ? Datum.NULL : longs(rnd));
    }
    return T.object(obj("p.Box"), List.of(w, rnd.nextInt(4) == 0 ? Datum.NULL : new Datum.Arr(rows), new Value.Bool(rnd.nextBoolean()),
        new Value.Int((byte) rnd.nextInt()), new Value.Int(rnd.nextInt(65536)), new Value.Int((short) rnd.nextInt())));
  }

  private static Datum ints(Random rnd) {
    var xs = new ArrayList<Datum>();
    for (int n = rnd.nextInt(5); n > 0; n--) {
      xs.add(new Value.Int(rnd.nextInt()));
    }
    return new Datum.Arr(xs);
  }

  private static Datum longs(Random rnd) {
    var xs = new ArrayList<Datum>();
    for (int n = rnd.nextInt(5); n > 0; n--) {
      xs.add(new Value.Long(rnd.nextLong()));
    }
    return new Datum.Arr(xs);
  }

  @Test
  void aSignatureWithoutATableReadsNoObjectAsBefore() {
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> ValueCodec.parseTypes("ILp/Point;")).code());
    assertEquals(ErrorCode.UNSUPPORTED_TYPE, assertThrows(ValueFormatException.class, () -> ValueType.ofDescriptor("Ljava/lang/Object;")).code());
  }
}
