package achates.evidence;

import static org.junit.jupiter.api.Assertions.*;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class StaticStateTest {
  enum Color { RED, GREEN }
  static final class Oops extends RuntimeException { private static final long serialVersionUID = 1L; int detail; }
  static class Base { int inherited; }
  static final class Sub extends Base { int own; }
  record Value(int n) {}
  static final class Statics {
    static Color color = Color.RED;
    static final Oops error = new Oops();
    static final Sub sub = new Sub();
    static Value value = new Value(1);
  }

  @Test void fixtureFieldsAreSnapshottedAcrossOnlyFixtureSuperclasses() {
    var classes = List.<Class<?>>of(Color.class, Oops.class, Base.class, Sub.class, Value.class, Statics.class);
    var before = StaticState.snapshot(classes);
    Statics.error.detail++;
    var errorChanged = StaticState.snapshot(classes);
    assertNotEquals(before, errorChanged);
    Statics.sub.inherited++;
    var inheritedChanged = StaticState.snapshot(classes);
    assertNotEquals(errorChanged, inheritedChanged);
    Statics.color = Color.GREEN;
    var colorChanged = StaticState.snapshot(classes);
    assertNotEquals(inheritedChanged, colorChanged);
    Statics.value = new Value(2);
    assertNotEquals(colorChanged, StaticState.snapshot(classes));
    // JDK-private exception/cache fields are outside the fixture snapshot.
    before = StaticState.snapshot(classes);
    Statics.error.setStackTrace(new StackTraceElement[0]);
    assertEquals(before, StaticState.snapshot(classes));
  }
}
