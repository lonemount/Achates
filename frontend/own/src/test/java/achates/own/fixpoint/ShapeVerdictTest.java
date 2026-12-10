package achates.own.fixpoint;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.own.*;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Deliberately wrong checker output: the emitter, rather than own's counter, must refuse it. */
@Tag("fast")
class ShapeVerdictTest {
    private static final Ir.Type ARRAY = Ir.Type.valueOf("[I");
    private static final Optional<Integer> LINE = Optional.empty();

    @Test
    void manifestWritesMustNameReferenceParameters() throws Exception {
        Ir.Lifted m = method(List.of(new Ir.Param("x", Ir.Type.I, false, false)), Ir.Type.I,
                List.of(), new Ir.Return(load("x"), LINE));
        var checked = checked(m, resolution(m, Map.of()), List.of("x"));
        assertDeferred(m, checked);
        ShapeVerdict e = assertThrows(ShapeVerdict.class, () -> new ShapeHeap(m, checked.resolutions().get(m.id()), List.of("x")));
        assertTrue(e.getMessage().contains("which is no reference parameter"));
    }

    @Test
    void resolutionCannotReachAnAllocationItDoesNotDescribe() throws Exception {
        Ir.Lifted m = arrayMethod(new Ir.Return(load("a"), LINE));
        MethodResolution res = resolution(m, Map.of(0, Root.alloc(3)));
        assertDeferred(m, checked(m, res, List.of()));
        assertTrue(assertThrows(ShapeVerdict.class, () -> new ShapeHeap(m, res, List.of()))
                .getMessage().contains("whose allocation the resolution does not show"));
    }

    @Test
    void resolutionCannotFollowARootWithNoVariable() {
        // Checks do not register content roots. A forged binding here is inspected directly.
        Ir.Code s = new Ir.CheckNonNull(new Ir.LocalPlace("a"), LINE);
        Ir.Lifted m = arrayMethod(s);
        ShapeHeap heap = new ShapeHeap(m, resolution(m, Map.of(0, Root.alloc(3))), List.of());
        assertTrue(assertThrows(ShapeVerdict.class, () -> heap.access(s, "a"))
                .getMessage().contains("which has no variable"));
    }

    @Test
    void staticStoresAndWriterCallsAreBothDeferred() throws Exception {
        Root frozen = Root.frozen(new Ir.FieldKey("p.C", "table", ARRAY));
        for (Ir.Code s : List.of(
                new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("a"), integer(0)), integer(1), LINE),
                new Ir.CallStmt(new Ir.Call("java.util.Arrays#fill([II)V", List.of(load("a"), integer(1))), LINE))) {
            Ir.Lifted m = arrayMethod(s, new Ir.Return(new Ir.Const(Ir.Type.V, ""), LINE));
            MethodResolution res = resolution(m, Map.of(0, frozen));
            assertDeferred(m, checked(m, res, List.of()));
            ShapeHeap heap = new ShapeHeap(m, res, List.of());
            assertTrue(assertThrows(ShapeVerdict.class, () -> new ShapeFlow(m, heap))
                    .getMessage().contains("accepted a write to a static constant"));
        }
    }

    @Test
    void acceptedClosureCannotCallAnAbsentMethod() throws Exception {
        Ir.Lifted m = method(List.of(), Ir.Type.V, List.of(),
                new Ir.CallStmt(new Ir.Call("p.C#missing()V", List.of()), LINE));
        assertDeferred(m, checked(m, resolution(m, Map.of()), List.of()));
    }

    @Test
    void unmodeledExceptionIsDeferred() throws Exception {
        Ir.Lifted throwing = method(List.of(), Ir.Type.V, List.of(), new Ir.Throw("java.lang.Error", LINE));
        assertDeferred(throwing, checked(throwing, resolution(throwing, Map.of()), List.of()));
    }

    @Test
    void uncheckedClassConversionIsDeferred() throws Exception {
        Ir.Lifted conversion = method(List.of(new Ir.Param("a", new Ir.ClassType("p.A"), false, false)), Ir.Type.V,
                List.of(new Ir.Local("b", new Ir.ClassType("p.B"))), new Ir.Assign("b", load("a"), LINE),
                new Ir.Return(new Ir.Const(Ir.Type.V, ""), LINE));
        assertDeferred(conversion, checked(conversion, resolution(conversion, Map.of()), List.of()));
    }

    @Test
    void checkedFieldPathsMustHaveTheirClassAndFieldRecords() throws Exception {
        Ir.ClassRecord cls = new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of());
        ShapeObjects objects = new ShapeObjects(new Ir.Document(List.of(), List.of(cls), List.of()),
                new Checked(new Manifest("", List.of()), new TreeMap<>()));
        assertTrue(assertThrows(ShapeVerdict.class, () -> objects.fieldType("p.Missing", "x"))
                .getMessage().contains("no class record"));
        assertTrue(assertThrows(ShapeVerdict.class, () -> objects.fieldType("p.A", "missing"))
                .getMessage().contains("no field"));
    }

    @Test
    void namingRefusalDefersAndDuplicateNodeStillFails() throws Exception {
        Ir.Lifted naming = method(List.of(new Ir.Param("bad\nname", Ir.Type.I, false, false)), Ir.Type.I,
                List.of(), new Ir.Return(load("bad\nname"), LINE));
        Checked named = checked(naming, resolution(naming, Map.of()), List.of());
        assertDeferred(naming, named);
        Ir.Code sameNode = new Ir.Return(integer(0), LINE);
        Ir.Lifted duplicate = method(List.of(), Ir.Type.I, List.of(), sameNode, sameNode);
        Checked badLayout = checked(duplicate, resolution(duplicate, Map.of()), List.of());
        assertTrue(assertThrows(IllegalStateException.class,
                () -> ShapeLayout.count(new Ir.Document(List.of(duplicate)), badLayout, Set.of(duplicate.id())))
                .getMessage().contains("one node stands at two places"));
    }

    @Test
    void unwritableAndCollidingObjectNamesPreserveVerdicts() throws Exception {
        Ir.Lifted loop = method(List.of(), Ir.Type.I, List.of(),
                new Ir.Loop(0, List.of(new Ir.Return(integer(0), LINE))));
        var initial = checked(loop, resolution(loop, Map.of()), List.of());
        for (var classes : List.of(
                List.of(valueClass("sorry.Cls"), valueClass("so_rry.Cls")),
                List.of(valueClass("p.C", field("sorry"), field("so_rry"))),
                List.of(valueClass("p.A×B")),
                List.of(valueClass("p.C", field("a×b"))))) {
            var kinds = new TreeMap<String, Checked.ClassKind>();
            classes.forEach(c -> kinds.put(c.name(), Checked.ClassKind.VALUE));
            var checked = new Checked(initial.manifest(), initial.resolutions(), kinds, initial.callable());
            Ir.Document doc = new Ir.Document(List.of(loop), classes);
            assertThrows(ShapeException.class, () -> new ShapeObjects(doc, checked));
            assertEquals(List.of(), ShapeLayout.count(doc, checked, Set.of(loop.id())));
            assertArrayEquals(initial.manifestBytes(), checked.manifestBytes());
        }
    }

    private static Ir.ClassRecord valueClass(String name, Ir.FieldRecord... fields) {
        return new Ir.ClassRecord(name, Ir.ClassKind.FINAL, "java.lang.Object", List.of(fields));
    }

    private static Ir.FieldRecord field(String name) {
        return new Ir.FieldRecord(name, "I", true, false, false);
    }

    private static void assertDeferred(Ir.Lifted m, Checked checked) throws Exception {
        byte[] manifest = checked.manifestBytes();
        Ir.Document doc = new Ir.Document(List.of(m));
        assertEquals(List.of(), ShapeLayout.count(doc, checked, Set.of(m.id())));
        assertEquals(List.of(), ShapeLayout.countFuel(doc, checked));
        assertArrayEquals(manifest, checked.manifestBytes());
    }

    private static Checked checked(Ir.Lifted m, MethodResolution res, List<String> writes) {
        var entry = new Manifest.Accepted(m.id(), "p.C.f", List.of(), writes,
                new Manifest.Returns("value", writes), List.of(), List.of(), List.of(), List.of());
        return new Checked(new Manifest("", List.of(entry)), new TreeMap<>(Map.of(m.id(), res)), new TreeMap<>(),
                new TreeMap<>(Map.of(m.id(), new Checked.Callable(entry.lean(), writes, List.of()))));
    }

    private static MethodResolution resolution(Ir.Lifted m, Map<Integer, Root> roots) {
        var statements = new TreeMap<StmtAddr, StatementFacts>();
        roots.forEach((index, root) -> statements.put(StmtAddr.list(-1).at(index), new StatementFacts(
                new TreeMap<>(Map.of("a", new Bound.Ref(new Path(root, List.of())))), Optional.empty(), Optional.empty(), false)));
        return new MethodResolution(m.id(), statements);
    }

    private static Ir.Lifted arrayMethod(Ir.Code... code) {
        return method(List.of(new Ir.Param("a", ARRAY, false, false)), ARRAY, List.of(), code);
    }

    private static Ir.Lifted method(List<Ir.Param> params, Ir.Type ret, List<Ir.Local> locals, Ir.Code... code) {
        return new Ir.Lifted("p.C#f()V", Ir.Compiler.javac, params, new Ir.Ret(ret, false, false), locals, List.of(code));
    }

    private static Ir.Expr load(String name) { return new Ir.Load(new Ir.LocalPlace(name)); }
    private static Ir.Expr integer(int n) { return new Ir.Const(Ir.Type.I, Integer.toString(n)); }
}
