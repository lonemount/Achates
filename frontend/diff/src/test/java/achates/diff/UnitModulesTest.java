package achates.diff;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;

import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The modules of a unit: given as a map, or made on demand, so that a run of thousands of generated programs does not keep their Lean in the heap. */
@Tag("fast")
class UnitModulesTest {
  @Test
  void aSuppliedUnitMakesItsModulesOnlyWhenAskedAndKeepsNone() {
    AtomicInteger made = new AtomicInteger();
    Unit u = new Unit("gen/x", List.of(Path.of("c")), "h", List.of("m"), () -> null, () -> {
      made.incrementAndGet();
      return Map.of("Funs.lean", "text");
    }, null, null, Map.of(), Map.of(), Map.of());
    assertEquals(0, made.get(), "a unit does not read its modules when it is made, nor when it is narrowed");
    Unit narrowed = u.withMethods(List.of("m"));
    assertEquals(0, made.get());
    assertEquals(Map.of("Funs.lean", "text"), narrowed.modules());
    assertEquals(Map.of("Funs.lean", "text"), u.modules());
    assertEquals(2, made.get(), "and it holds none of them between the calls");
  }

  @Test
  void aUnitGivenAMapKeepsIt() {
    Unit u = new Unit("fixture", List.of(Path.of("c")), "h", List.of("m"), () -> null, Map.of("Funs.lean", "text"), "src", "dir");
    assertEquals(Map.of("Funs.lean", "text"), u.modules());
    assertSame(u.modules(), u.withMethods(List.of("m")).modules());
  }
}
