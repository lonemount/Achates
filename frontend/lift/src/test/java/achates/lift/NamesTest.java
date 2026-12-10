package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** {@code docs/ir-spec.md} 2.5: base, sanitize, make unique; the fallbacks when the class has no LocalVariableTable. */
@Tag("fast")
class NamesTest {
    @Test
    void sanitize() {
        assertEquals("abc_1", Names.sanitize("abc_1"));
        assertEquals("a_b", Names.sanitize("a-b"));
        assertEquals("_", Names.sanitize("𝑥")); // one supplementary character is one underscore
        assertEquals("_", Names.sanitize("\uD800")); // a lone surrogate too
        assertEquals("__", Names.sanitize("$$"));
        assertEquals("_", Names.sanitize(""));
        assertEquals("_9a", Names.sanitize("9a"));
        assertEquals("__", Names.sanitize("_ "));
        assertEquals("_____", Names.sanitize("é ü ß")); // five characters, none an ASCII letter or digit
    }

    @Test
    void uniqueness() {
        Names n = new Names();
        assertEquals("a", n.fresh("a"));
        assertEquals("a_1", n.fresh("a"));
        assertEquals("a_2", n.fresh("a"));
        assertEquals("a_1_1", n.fresh("a_1")); // the base is taken, and so is its first suffix
        assertEquals("b", n.fresh("b"));
        assertEquals("_", n.fresh("$"));
        assertEquals("__1", n.fresh("$")); // "_" is taken, so "_" and "_1"
    }

    @Test
    void withoutALocalVariableTableTheFallbacksApply() throws Exception {
        String source = "package p; public class N { public static int m(int a, long b, boolean z) { int x = a + 1; long y = b; int w = x; return w + (int) y; } }";
        Map<String, byte[]> classes = Compile.java("p.N", source, "-g:lines");
        Ir.Lifted m = Lift.lifted(classes, "p.N#m(IJZ)I");
        // parameters p<index in the descriptor>, locals l<slot>, the copy of a Z parameter: its name, made unique
        assertEquals(List.of("p0", "p1", "p2"), m.params().stream().map(Ir.Param::name).toList());
        assertEquals(List.of("p2_1:I", "l4:I", "l5:J", "l7:I"), Lift.locals(m));
        assertEquals("p2_1 := ofBool(p2); l4 := (p0 + 1); l5 := p1; l7 := l4; return (l7 + l2i(l5))", Lift.show(m));
    }

    @Test
    void withoutLinesOrNamesThereAreNoLines() throws Exception {
        String source = "package p; public class N { public static int m(int a) { return a + 1; } }";
        Ir.Lifted m = Lift.lifted(Compile.java("p.N", source, "-g:none"), "p.N#m(I)I");
        assertEquals("p0", m.params().get(0).name());
        assertEquals(java.util.Optional.empty(), m.body().get(0).line());
        Ir.Lifted withLines = Lift.lifted(Compile.java("p.N", source, "-g:lines"), "p.N#m(I)I");
        assertEquals(java.util.Optional.of(1), withLines.body().get(0).line());
    }

    @Test
    void theSameDebugNameInTwoScopesGetsASuffix() throws Exception {
        String source = "package p; public class N { public static long m(int a) { { int x = a + 1; a = x; } { long x = a; a = (int) x; } return a; } }";
        Ir.Lifted m = Lift.lifted(Compile.java("p.N", source), "p.N#m(I)J");
        assertEquals(List.of("x:I", "x_1:J"), Lift.locals(m));
    }

    @Test
    void temporariesAreNumberedInTheOrderOfCreation() throws Exception {
        // x++ + x++ needs two temporaries, t1 then t2 (the stack holds them bottom first)
        String source = "package p; public class N { public static int m(int x) { return x++ + x++; } }";
        Ir.Lifted m = Lift.lifted(Compile.java("p.N", source), "p.N#m(I)I");
        assertEquals(List.of("t1:I", "t2:I"), Lift.locals(m));
        assertEquals("t1 := x; x := (x + 1); t2 := x; x := (x + 1); return (t1 + t2)", Lift.show(m));
    }
}
