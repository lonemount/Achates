package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.value.ClassTable;
import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import java.lang.reflect.Modifier;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The corpus harness's option (M7-T7; docs/fixture-format.md 9.1 stays as written): an object input of a class with neither a {@code gen(int)} hook
 * nor a no-argument constructor is allocated without running a constructor and its fields are then set as for any class. Fixtures never set it.
 */
@Tag("fast")
class WithoutConstructorsTest {
  static final String BARE = "ex.Ctorless$Bare", PLAIN = "ex.Ctorless$Plain", OUTER = "ex.Ctorless$Outer", BAD = "ex.Ctorless$BadInit";

  @BeforeEach
  void reset() {
    ex.Ctorless.constructed = 0;
  }

  private static ClassTable.Layout layout(Class<?> c) {
    return new ClassTable.Layout(c.getName(), ClassTable.Kind.FINAL, Arrays.stream(c.getDeclaredFields())
        .filter(f -> !Modifier.isStatic(f.getModifiers())).map(f -> new ClassTable.FieldDecl(f.getName(), f.getType().descriptorString())).toList());
  }

  private static List<ClassTable.Layout> layouts() {
    return List.of(layout(ex.Ctorless.Bare.class), layout(ex.Ctorless.Plain.class), layout(ex.Ctorless.Outer.class),
        layout(ex.Ctorless.BadInit.class));
  }

  private static ClassTable table() {
    return new ClassTable(layouts());
  }

  private static ObjectInputs inputs(boolean option) {
    return new ObjectInputs(table(), WithoutConstructorsTest.class.getClassLoader(), Set.of(), option);
  }

  private static RunShape shape(boolean instance) {
    var names = Set.of(BARE, PLAIN, OUTER, BAD);
    return new RunShape(instance, layouts(), names);
  }

  @Test
  void withoutTheOptionAClassWithNoHookAndNoNoArgumentConstructorIsStillAnError() {
    var error = assertThrows(JvmRunException.class, () -> inputs(false).build(new ValueType.Obj(BARE), 0));
    assertTrue(error.getMessage().contains("NoSuchMethodException"), error.getMessage());
    assertEquals(0, ex.Ctorless.constructed);
  }

  @Test
  void theOptionAllocatesWithoutAConstructorAndSetsEveryFieldFromTheGenerator() throws Exception {
    var builder = inputs(true);
    for (int seed = 0; seed < 8; seed++) {
      var bare = (ex.Ctorless.Bare) builder.build(new ValueType.Obj(BARE), seed).orElseThrow();
      assertEquals(ex.Ctorless.Bare.class, bare.getClass());
      assertNotNull(bare.data, "an array field is non-null, as for any class");
      assertTrue(List.of(1, 2, 4, 8).contains(bare.data.length));
      var plainRules = (ex.Ctorless.Bare) inputs(true).build(new ValueType.Obj(BARE), seed).orElseThrow();
      assertEquals(bare.x, plainRules.x, "the same seed, the same input");
      assertArrayEquals(bare.data, plainRules.data);
    }
    assertEquals(0, ex.Ctorless.constructed, "no constructor of the class ran");
  }

  @Test
  void aClassWithANoArgumentConstructorStillRunsItAndAnInnerObjectIsAllocatedToo() throws Exception {
    var builder = inputs(true);
    builder.build(new ValueType.Obj(PLAIN), 1).orElseThrow();
    assertEquals(1, ex.Ctorless.constructed, "the constructor that exists is the builder, as in 9.1 rule 2");
    ex.Ctorless.constructed = 0;
    var outer = (ex.Ctorless.Outer) builder.build(new ValueType.Obj(OUTER), 2).orElseThrow();
    assertNotNull(outer.inner, "a field of a class without a constructor is built by the same rule, to depth 3");
    assertNotSame(outer, outer.inner);
    assertEquals(0, ex.Ctorless.constructed);
  }

  @Test
  void aStaticInitialiserThatFailsStaysAFailureUnderTheOption() {
    var error = assertThrows(Throwable.class, () -> inputs(true).build(new ValueType.Obj(BAD), 0));
    assertTrue(error instanceof ExceptionInInitializerError || error instanceof JvmRunException, error.toString());
  }

  @Test
  void theOptionIsPartOfTheShapeItsWireAndItsMemoIdentity() {
    var plain = shape(false);
    var option = plain.allocatingWithoutConstructors();
    assertFalse(plain.withoutConstructors());
    assertTrue(option.withoutConstructors());
    assertNotEquals(plain, option);
    assertNotEquals(plain.wire(), option.wire(), "a result computed with the option is another memo entry");
    var read = RunShape.read(option.wire());
    assertEquals(option, read);
    assertTrue(read.withoutConstructors());
    assertEquals(option.wire(), read.wire());
    assertEquals(plain, RunShape.read(plain.wire()), "the wire of a world without it is the one it had");
    assertFalse(RunShape.read(plain.wire()).withoutConstructors());
    assertEquals("AAAAAAA=", RunShape.STATIC.wire());
    assertNotEquals(RunShape.STATIC.wire(), RunShape.STATIC.allocatingWithoutConstructors().wire());
    // the flag-carrying worlds keep their other blocks
    var flagged = new RunShape(false, List.of(new ClassTable.Layout("p.Box", ClassTable.Kind.FINAL,
        List.of(new ClassTable.FieldDecl("x", "I", false, true)))), Set.of("p.Box"), Set.of(), Set.of(0)).allocatingWithoutConstructors();
    var back = RunShape.read(flagged.wire());
    assertEquals(flagged, back);
    assertEquals(Set.of(0), back.unsigned());
    assertTrue(back.withoutConstructors());
  }

  @Test
  void aWorkerBuildsAndMaterialisesTheClassUnderTheOptionAndNotWithout() throws Exception {
    var type = new ValueType.Obj(BARE);
    var classPath = List.of(Path.of(ex.Objects.class.getProtectionDomain().getCodeSource().getLocation().toURI()));
    var option = shape(false).allocatingWithoutConstructors();
    var local = (ex.Ctorless.Bare) inputs(true).build(type, 3).orElseThrow();
    var expected = ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(local.sum()), List.of()));
    String method = "ex.Ctorless#sum(Lex/Ctorless$Bare;)I";
    Datum built;
    try (var runner = new JvmRunner(null)) {
      var failure = assertThrows(JvmRunException.class, () -> runner.objectInput(classPath, null, shape(false), type, 3));
      assertTrue(failure.getMessage().contains("NoSuchMethodException"), failure.getMessage());
      built = runner.objectInput(classPath, null, option, type, 3).orElseThrow();
      var result = runner.run(classPath, null, method, List.of(), List.of(ValueCodec.encodeInput(List.of(built))), 5000, true, option);
      assertEquals(0, result.violationCount(), result.violations().toString());
      assertEquals(List.of(expected), result.lines());
    }
    // another worker has no record of the seed: the object is materialised from the datum by the same allocation
    var line = ValueCodec.encodeInput(List.of(built));
    try (var runner = new JvmRunner(null)) {
      var result = runner.run(classPath, null, method, List.of(), List.of(line), 5000, true, option);
      assertEquals(0, result.violationCount(), result.violations().toString());
      assertEquals(List.of(expected), result.lines());
    }
    try (var runner = new JvmRunner(null)) {
      List<String> without;
      try {
        without = runner.run(classPath, null, method, List.of(), List.of(line), 5000, true, shape(false)).lines();
      } catch (JvmRunException | java.io.IOException e) {
        without = List.of("threw " + e.getClass().getSimpleName());
      }
      assertNotEquals(List.of(expected), without, "without the option the same input cannot be materialised");
    }
  }
}
