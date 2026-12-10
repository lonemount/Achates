package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.own.*;
import achates.own.fixpoint.ShapeLayout;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ShapeDeferralTest {
    @Test
    void emitterRetainsTheFieldAndClassGuardsUsedByCheckedPaths() throws Exception {
        Ir.ClassRecord cls = new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of());
        ObjectTypes objects = new ObjectTypes(new Ir.Document(List.of(), List.of(cls), List.of()),
                new Checked(new Manifest("", List.of()), new TreeMap<>()));
        assertTrue(assertThrows(IllegalStateException.class, () -> objects.fieldType("p.Missing", "x"))
                .getMessage().contains("no class record"));
        assertTrue(assertThrows(IllegalStateException.class, () -> objects.fieldType("p.A", "missing"))
                .getMessage().contains("no field"));
    }

    /** Counts of a good cycle beside bad checker output cannot hide the unchanged emitter's stop. */
    @Test
    void deferredCheckerOutputStillStopsInTheEmitterBeforeReturningAModel() throws Exception {
        Ir.Type array = Ir.Type.valueOf("[I");
        Ir.Expr unit = new Ir.Const(Ir.Type.V, "");
        Ir.Lifted scalar = Cf.method("p.C#bad(I)I", Cf.params("x", "I"), Ir.Type.I, List.of(), Cf.ret(Cf.v("x")));
        assertEmitterStops(scalar, List.of("x"), Map.of(), "which is no reference parameter", "Heap", true);

        Ir.Lifted read = Cf.method("p.C#bad([I)[I", Cf.params("a", "[I"), array, List.of(), Cf.ret(Cf.v("a")));
        assertEmitterStops(read, List.of(), Map.of(0, Root.alloc(1)), "whose allocation the resolution does not show", "Heap", true);

        Root frozen = Root.frozen(new Ir.FieldKey("p.C", "table", array));
        for (Ir.Code write : List.of(new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("a"), Cf.i(0)), Cf.i(1), Optional.empty()),
                Cf.call("java.util.Arrays#fill([II)V", Cf.v("a"), Cf.i(1)))) {
            Ir.Lifted m = Cf.method("p.C#bad([I)V", Cf.params("a", "[I"), Ir.Type.V, List.of(), write, Cf.ret(unit));
            assertEmitterStops(m, List.of(), Map.of(0, frozen), "accepted a write to a static constant", "Flow", true);
        }

        Ir.Lifted absent = Cf.method("p.C#bad()V", List.of(), Ir.Type.V, List.of(), Cf.call("p.C#missing()V"));
        assertEmitterStops(absent, List.of(), Map.of(), "which is not a method of the document", "Translator", true);

        Ir.Lifted throwing = Cf.method("p.C#bad()V", List.of(), Ir.Type.V, List.of(), new Ir.Throw("java.lang.Error", Optional.empty()));
        assertEmitterStops(throwing, List.of(), Map.of(), "no modeled superclass chain for throw", "ObjectTypes", false);

        Ir.Lifted conversion = Cf.method("p.C#bad(Lp/A;)V", Cf.params("a", "Lp/A;"), Ir.Type.V,
                List.of(Cf.local("b", new Ir.ClassType("p.B"))), Cf.set("b", Cf.v("a")), Cf.ret(unit));
        assertEmitterStops(conversion, List.of(), Map.of(), "no checked class flow", "ObjectTypes", false);
    }

    private static void assertEmitterStops(Ir.Lifted bad, List<String> writes, Map<Integer, Root> roots,
            String message, String frame, boolean internal) throws Exception {
        Ir.Expr unit = new Ir.Const(Ir.Type.V, "");
        Ir.Lifted f = Cf.method("p.C#f()V", List.of(), Ir.Type.V, List.of(), Cf.call("p.C#g()V"), Cf.ret(unit));
        Ir.Lifted g = Cf.method("p.C#g()V", List.of(), Ir.Type.V, List.of(), Cf.call("p.C#f()V"), Cf.ret(unit));
        Ir.Document doc = Cf.doc(f, g, bad);
        var entries = new ArrayList<Manifest.Entry>();
        var resolutions = new TreeMap<String, MethodResolution>();
        var callable = new TreeMap<String, Checked.Callable>();
        for (Ir.Lifted m : List.of(f, g, bad)) {
            String name = m == f ? "p.C.f" : m == g ? "p.C.g" : "p.C.bad";
            List<String> w = m == bad ? writes : List.of();
            entries.add(new Manifest.Accepted(m.id(), name, List.of(), w, new Manifest.Returns("value", w),
                    List.of(), List.of(), List.of(), List.of()));
            var facts = new TreeMap<StmtAddr, StatementFacts>();
            if (m == bad) roots.forEach((index, root) -> facts.put(StmtAddr.list(-1).at(index), new StatementFacts(
                    new TreeMap<>(Map.of("a", new Bound.Ref(new Path(root, List.of())))), Optional.empty(), Optional.empty(), false)));
            resolutions.put(m.id(), new MethodResolution(m.id(), facts));
            callable.put(m.id(), new Checked.Callable(name, w, List.of()));
        }
        Checked checked = new Checked(new Manifest("", entries), resolutions, new TreeMap<>(), callable);
        byte[] before = checked.manifestBytes();
        assertEquals(List.of(), ShapeLayout.count(doc, checked, Set.of(f.id(), g.id(), bad.id())));
        assertArrayEquals(before, checked.manifestBytes());
        // Missing counts are safe only because the original emitter guard still stops the bad output.
        Throwable error = assertThrows(Throwable.class, () -> LeanEmitter.emitChecked(doc, checked, LeanEmitter.Options.defaults()));
        if (!internal) assertFalse(assertInstanceOf(EmitException.class, error).internal());
        while (error.getCause() != null) error = error.getCause();
        assertTrue(error.getMessage().contains(message), error::toString);
        assertEquals("achates.emit." + frame, error.getStackTrace()[0].getClassName());
    }
}
