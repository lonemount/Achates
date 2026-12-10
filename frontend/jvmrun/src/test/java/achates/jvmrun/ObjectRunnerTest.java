package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import achates.value.*;
import achates.verify.MemoCache;
import java.nio.file.Path;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class ObjectRunnerTest {
  @TempDir Path tmp;
  static final String BOX = "ex.Objects$Box", LEAF = "ex.Objects$Leaf", VALUE = "ex.Objects$Value";
  static List<ClassTable.Layout> layouts() {
    return List.of(layout(BOX, "x", "I", "data", "[I"), layout(LEAF, "x", "I"), layout(VALUE, "x", "I"),
        layout("ex.Objects$Pair", "left", "Lex/Objects$Value;", "right", "Lex/Objects$Value;"), layout("ex.Objects$Shared", "x", "I"));
  }
  static ClassTable.Layout layout(String name, String... fields) {
    var fs = new ArrayList<ClassTable.FieldDecl>();
    for (int k = 0; k < fields.length; k += 2) fs.add(new ClassTable.FieldDecl(fields[k], fields[k + 1]));
    return new ClassTable.Layout(name, name.equals(LEAF) ? ClassTable.Kind.CLASS : ClassTable.Kind.FINAL, fs);
  }
  static RunShape shape(boolean instance) { return new RunShape(instance, layouts(), Set.of(BOX, LEAF, "ex.Objects$Shared")); }
  static List<Path> cp() throws Exception { return List.of(Path.of(ex.Objects.class.getProtectionDomain().getCodeSource().getLocation().toURI())); }
  static String input(Datum... args) { return ValueCodec.encodeInput(List.of(args)); }
  static Datum box(int x) { return new ClassTable(layouts()).object(new ValueType.Obj(BOX), List.of(new Value.Int(x), new Datum.Arr(List.of(new Value.Int(x))))); }
  static Datum value(int x) { return new ClassTable(layouts()).object(new ValueType.Obj(VALUE), List.of(new Value.Int(x))); }
  static JvmRunner.Result call(JvmRunner runner, String method, List<Integer> writes, RunShape shape, String... lines) throws Exception {
    return runner.run(cp(), null, method, writes, List.of(lines), 5000, true, shape);
  }

  @Test void receiverAndPostsIncludeTheWholeUpdatedObjectAndEveryCallIsFresh() throws Exception {
    try (var runner = new JvmRunner(null)) {
      String line = input(box(4), new Value.Int(3));
      var result = call(runner, BOX + "#bump(I)I", List.of(0), shape(true), line, line);
      assertEquals(List.of(ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(7), List.of(box(7)))),
          ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(7), List.of(box(7))))), result.lines());
      assertEquals(0, result.violationCount());
      var wrongSummary = call(runner, BOX + "#bump(I)I", List.of(), shape(true), line);
      assertTrue(wrongSummary.violations().getFirst().contains("rule 4:"));
      assertEquals(List.of(ValueCodec.encodeOutcome(new Outcome.Threw("java.lang.IllegalArgumentException"))),
          call(runner, BOX + "#fail(I)I", List.of(0), shape(true), input(box(4), new Value.Int(2))).lines());
    }
  }

  @Test void constructorHasNoReceiverInputAndReturnsTheObject() throws Exception {
    var id = MethodId.parse(BOX + "#<init>(I)V", shape(true));
    assertEquals(List.of(ValueType.INT), id.params());
    assertEquals(new ValueType.Obj(BOX), id.ret());
    assertThrows(IllegalArgumentException.class, () -> id.postTypes(List.of(0)));
    try (var runner = new JvmRunner(null)) {
      var result = call(runner, BOX + "#<init>(I)V", List.of(), shape(true), input(new Value.Int(5)));
      assertEquals(List.of(ValueCodec.encodeOutcome(new Outcome.Ok(box(5), List.of()))), result.lines());
      assertEquals(0, result.violationCount());
    }
  }

  @Test void objectFootprintsCatchEveryDifferentialRuleAndValuesMayBeShared() throws Exception {
    try (var runner = new JvmRunner(null)) {
      var identity = call(runner, "ex.Objects#identity(Lex/Objects$Box;)Lex/Objects$Box;", List.of(), shape(false), input(box(3)));
      assertTrue(identity.violations().getFirst().contains("rule 1:"));
      assertTrue(identity.violations().getFirst().contains("rule 3:"));
      assertTrue(call(runner, "ex.Objects#leak(Lex/Objects$Box;)V", List.of(), shape(false), input(box(3))).violations().getFirst().contains("rule 2:"));
      assertTrue(call(runner, "ex.Objects#join(Lex/Objects$Box;Lex/Objects$Box;)V", List.of(0), shape(false), input(box(3), box(7))).violations().getFirst().contains("rule 1:"));
      var shared = call(runner, "ex.Objects#valueIdentity(Lex/Objects$Value;)Lex/Objects$Value;", List.of(), shape(false), input(value(3)));
      assertEquals(0, shared.violationCount());
      assertEquals(List.of(ValueCodec.encodeOutcome(new Outcome.Ok(value(3), List.of()))), shared.lines());
      var leaf = new Datum.Obj(List.of(new Datum.Obj.Member("x", new Value.Int(1))));
      assertTrue(call(runner, LEAF + "#bump(I)I", List.of(), shape(true), input(leaf, new Value.Int(2))).violations().getFirst().contains("rule 4:"));
    }
  }

  @Test void hooksRunInTheWorkerAndRecordsNeedNoFinalFieldWrites() throws Exception {
    try (var runner = new JvmRunner(null)) {
      assertEquals(Optional.of(box(7)), runner.objectInput(cp(), null, shape(true), new ValueType.Obj(BOX), 7));
      assertEquals(Optional.of(value(9)), runner.objectInput(cp(), null, shape(true), new ValueType.Obj(VALUE), 9));
      assertEquals(List.of(ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(9), List.of()))),
          call(runner, VALUE + "#read()I", List.of(), shape(true), input(value(9))).lines());
      assertTrue(runner.objectInput(cp(), null, shape(false), new ValueType.Obj("ex.Objects$Pair"), 1).isPresent());
      var failure = assertThrows(JvmRunException.class,
          () -> runner.objectInput(cp(), null, shape(false), new ValueType.Obj("ex.Objects$Shared"), 0));
      assertTrue(failure.getMessage().contains("static"));
    }
  }

  @Test void metadataAndOwnershipArePartOfTheMemoKey() throws Exception {
    try (var runner = new JvmRunner(new MemoCache(tmp.resolve("cache")))) {
      var method = "ex.Objects#identity(Lex/Objects$Box;)Lex/Objects$Box;";
      var first = call(runner, method, List.of(), shape(false), input(box(1)));
      assertFalse(first.cached());
      assertTrue(call(runner, method, List.of(), shape(false), input(box(1))).cached());
      var other = new RunShape(false, layouts(), Set.of());
      var changed = call(runner, method, List.of(), other, input(box(1)));
      assertFalse(changed.cached());
      assertEquals(0, changed.violationCount());
      assertNotEquals(first.violations(), changed.violations());
      assertEquals(shape(false).wire(), RunShape.read(shape(false).wire()).wire());
    }
  }
}
