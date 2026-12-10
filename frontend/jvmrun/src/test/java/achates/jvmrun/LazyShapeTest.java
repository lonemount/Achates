package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.value.ClassTable;
import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A chunk shape classifies every supported class, but a call needs only the classes in its values. */
@Tag("fast")
class LazyShapeTest {
  private static final String BOX = "ex.Objects$Box";
  private static int initializations;

  static final class WarmTarget {
    static int value(int x) { return x + WarmTargetConstants.BIAS; }
  }

  static final class WarmTargetConstants {
    static final int BIAS;
    static { initializations++; BIAS = 7; }
    static final class Companion { Companion(Object marker) {} }
  }

  @Test
  void shapeDoesNotLoadUnrelatedClassesAndTheCallStillLoadsAndClassifiesItsValue() {
    var loader = new CountingLoader(getClass().getClassLoader());
    var worker = new WorkerMain(loader);
    var shape = new RunShape(false, List.of(
        new ClassTable.Layout(BOX, ClassTable.Kind.FINAL, List.of(
            new ClassTable.FieldDecl("x", "I"), new ClassTable.FieldDecl("data", "[I"))),
        new ClassTable.Layout("ex.Objects$Leaf", ClassTable.Kind.CLASS, List.of(new ClassTable.FieldDecl("x", "I"))),
        new ClassTable.Layout("ex.Objects$Value", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("x", "I")))),
        Set.of(BOX, "ex.Objects$Leaf"));

    assertEquals("ok", worker.handle("shape\t" + shape.wire()));
    assertEquals(List.of(), loader.applicationLoads, "a shape is metadata, not a request to load its whole chunk");

    String method = "ex.Objects#identity(Lex/Objects$Box;)Lex/Objects$Box;";
    assertEquals("ok", worker.handle("prepare\t" + method + "\t-"));
    var table = shape.classes();
    Datum box = table.object(new ValueType.Obj(BOX),
        List.of(new Value.Int(3), new Datum.Arr(List.of(new Value.Int(3)))));
    String reply = worker.handle("check\t" + method + "\t-\t" + ValueCodec.encodeInput(List.of(box)));
    assertTrue(reply.startsWith(ValueCodec.encodeOutcome(new Outcome.Ok(box, List.of()))), reply);
    assertTrue(loader.applicationLoads.contains(BOX), "the value's class is loaded when the value is materialized");
  }

  @Test
  void prepareLinksTheTargetFamilyWithoutRunningItsInitializers() {
    initializations = 0;
    var loader = new CountingLoader(getClass().getClassLoader());
    var worker = new WorkerMain(loader);
    // The shape the differential sends for a scalar method: no layout names the constants class (it is none in a generated chunk either).
    assertEquals("ok", worker.handle("shape\t" + RunShape.STATIC.wire()));
    String method = WarmTarget.class.getName() + "#value(I)I";
    assertEquals("ok", worker.handle("prepare\t" + method + "\t-"));
    assertTrue(loader.applicationLoads.contains(WarmTargetConstants.class.getName()));
    assertTrue(loader.applicationLoads.contains(WarmTargetConstants.Companion.class.getName()));
    assertEquals(0, initializations, "linking for preparation must not initialize a generated dependency");
    assertEquals(ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(10), List.of())),
        worker.handle("call\t" + method + "\t-\t" + ValueCodec.encodeInput(List.of(new Value.Int(3)))));
    assertEquals(1, initializations);
  }

  private static final class CountingLoader extends ClassLoader {
    final List<String> applicationLoads = new ArrayList<>();

    CountingLoader(ClassLoader parent) {
      super(parent);
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      if (name.startsWith("ex.") || name.startsWith(LazyShapeTest.class.getName())) applicationLoads.add(name);
      return super.loadClass(name, resolve);
    }
  }
}
