package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import achates.value.*;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class FlagShapeTest {
  static ClassTable.Layout layout(boolean nullable, boolean unsigned) {
    return new ClassTable.Layout("p.Box", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("x", "I", false, unsigned),
        new ClassTable.FieldDecl("a", "[[I", nullable, false)));
  }

  @Test void flagsSurviveTheWorkerWireAndChangeItsMemoIdentity() {
    var plain = new RunShape(false, List.of(layout(false, false)), Set.of("p.Box"));
    var flags = new RunShape(false, List.of(layout(true, true)), Set.of("p.Box"), Set.of(1), Set.of(0));
    var read = RunShape.read(flags.wire());
    assertEquals(flags, read);
    assertEquals(flags.wire(), read.wire());
    assertEquals(Set.of(1), read.nullable());
    assertEquals(Set.of(0), read.unsigned());
    assertTrue(read.classes().fields(new ValueType.Obj("p.Box")).get(0).unsigned());
    assertTrue(read.classes().fields(new ValueType.Obj("p.Box")).get(1).nullable());
    assertNotEquals(plain, flags);
    assertNotEquals(plain.wire(), flags.wire());
    assertNotEquals(flags.wire(), new RunShape(false, List.of(layout(true, true)), Set.of("p.Box"), Set.of(0), Set.of(1)).wire());
  }

  @Test void unflaggedWireKeepsItsPinnedBytes() {
    assertEquals("AAAAAAA=", RunShape.STATIC.wire());
    var plain = new RunShape(false, List.of(new ClassTable.Layout("p.Box", ClassTable.Kind.FINAL,
        List.of(new ClassTable.FieldDecl("x", "I")))), Set.of("p.Box"));
    assertEquals("AAAAAAEABXAuQm94AAVmaW5hbAEAAAABAAF4AAFJ", plain.wire());
    assertEquals(plain, RunShape.read(plain.wire()));
  }
}
