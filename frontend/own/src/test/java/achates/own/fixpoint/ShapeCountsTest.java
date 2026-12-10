package achates.own.fixpoint;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ShapeCountsTest {
    @Test
    void quotedArrowsFollowTheDecisionsLiteralNoArrowRule() {
        String body = "def A.f (x : Box) : JResult JInt := do\n  let y := x.«#field←»\n  A.g y\n";
        var count = ShapeCounts.function("A#f()I", "A.f", body, List.of("A.f", "A.g"), 1, 1);
        assertEquals(2, count.steps());
        assertEquals(2, count.binds());
        assertEquals(10, count.nodes());
        assertEquals(1, count.references());
        var plain = ShapeCounts.function("A#f()I", "A.f", body.replace("←", ""), List.of("A.f", "A.g"), 1, 1);
        assertEquals(1, plain.binds());
        assertEquals(count.nodes(), plain.nodes());
    }

    @Test
    void signaturesAndTuplePatternsContributeEveryToken() {
        String text = """
                def A.f (_ : Unit) (x : Option (Array «A×B»)) : JResult (JInt × Nat × Bool) := do
                  let (ret, _, tag) ← A.g x -- ignored comment
                  .ok (ret, tag, true)
                partial_fixpoint
                """;
        var count = ShapeCounts.function("A#f()I", "A.f", text, List.of("A.f", "A.g"), 2, 3);
        assertEquals(20, count.nodes());
        assertEquals(2, count.steps());
        assertEquals(2, count.binds());
        assertEquals(1, count.references());
    }
}
