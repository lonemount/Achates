package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.own.Checked;
import achates.own.Manifest;
import java.util.List;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The dependency order and spellings required by M4-T4a, independently of method translation. */
@Tag("fast")
class ObjectTypesTest {
    private static Ir.ClassRecord cls(String name, Ir.ClassKind kind, String... fields) {
        java.util.ArrayList<Ir.FieldRecord> fs = new java.util.ArrayList<>();
        for (int i = 0; i < fields.length; i += 2) {
            fs.add(new Ir.FieldRecord(fields[i], fields[i + 1], false, false, false));
        }
        return new Ir.ClassRecord(name, kind, "java.lang.Object", fs);
    }

    private static Checked checked(String... types) {
        TreeMap<String, Checked.ClassKind> kinds = new TreeMap<>();
        for (String name : types) {
            kinds.put(name, Checked.ClassKind.OWNED);
        }
        return new Checked(new Manifest("0".repeat(64), List.of()), new TreeMap<>(), kinds);
    }

    @Test
    void traversalStartsAtOpenRecordsAndSkipsArrayFields() throws Exception {
        Ir.Document d = new Ir.Document(List.of(), List.of(
                cls("s.A", Ir.ClassKind.CLASS, "array", "[[Ls/E;", "child", "Ls/D;"),
                cls("s.B", Ir.ClassKind.FINAL, "child", "Ls/C;"),
                cls("s.C", Ir.ClassKind.FINAL), cls("s.D", Ir.ClassKind.FINAL), cls("s.E", Ir.ClassKind.FINAL)));
        ObjectTypes types = new ObjectTypes(d, checked("s.B", "s.C", "s.D", "s.E"));
        assertEquals(List.of("s.D", "s.C", "s.B", "s.E"), types.ordered.stream().map(Ir.ClassRecord::name).toList());
    }

    @Test
    void checkerTypeClassControlsStructuresForNonFinalRecords() throws Exception {
        Ir.Document d = new Ir.Document(List.of(), List.of(cls("p.A", Ir.ClassKind.CLASS, "x", "I", "f", "Z", "child", "Lp/E;"),
                cls("p.E", Ir.ClassKind.CLASS)));
        ObjectTypes types = new ObjectTypes(d, checked("p.A", "p.E"));
        String lean = types.structures("import AchatesExec\n", "empty");
        assertTrue(lean.contains("achates_class \"p.A\" p.A.«#T»\n  (\"x\" : _root_.JInt)\n  (\"f\" : _root_.Bool)\n  (\"child\" : _root_.Option _root_.p.E.«#T»)\n"), lean);
        assertTrue(lean.contains("{ «#x» := 0#32, «#f» := _root_.Bool.false, «#child» := _root_.Option.none }"), lean);
        assertTrue(lean.contains("def p.E.«#zero» : _root_.p.E.«#T» :=\n  {}\n"), lean);
        assertEquals("empty", new ObjectTypes(d, checked()).structures("header", "empty"));
    }

    @Test
    void renamedFieldsAndClassesCannotCollide() {
        Ir.Document fields = new Ir.Document(List.of(), List.of(cls("p.A", Ir.ClassKind.FINAL, "unsafe", "I", "un_safe", "I")));
        assertThrows(EmitException.class, () -> new ObjectTypes(fields, checked("p.A")));
        Ir.Document classes = new Ir.Document(List.of(), List.of(cls("p.Unsafe", Ir.ClassKind.FINAL), cls("p.Un_safe", Ir.ClassKind.FINAL)));
        assertThrows(EmitException.class, () -> new ObjectTypes(classes, checked("p.Unsafe", "p.Un_safe")));
    }

    @Test
    void cyclicOpenRecordsTerminateAndThrowableChainsUseClosedTerms() throws Exception {
        Ir.Document d = new Ir.Document(List.of(), List.of(cls("p.A", Ir.ClassKind.CLASS, "self", "Lp/A;"),
                new Ir.ClassRecord("p.E", Ir.ClassKind.FINAL, "java.lang.IllegalArgumentException", List.of()),
                new Ir.ClassRecord("p.F", Ir.ClassKind.FINAL, "p.E", List.of())));
        ObjectTypes types = new ObjectTypes(d, checked());
        assertTrue(types.ordered.isEmpty());
        assertEquals("_root_.JExn.sub \"p.F\" (_root_.JExn.sub \"p.E\" _root_.JExn.illegalArgumentException)", types.exception("p.F"));
        assertThrows(EmitException.class, () -> types.exception("java.lang.Error"));
    }
    @Test void sharedNodeFieldDagsDoNotExpandIntoExponentiallyManyPathArms() throws Exception {
        List<Ir.ClassRecord> records = new java.util.ArrayList<>();
        for (int level = 0; level <= 18; level++) {
            String suffix = String.format("%02d", level), node = "d.N" + suffix;
            String childType = level == 18 ? "[I" : "Ld/N" + String.format("%02d", level + 1) + ";";
            for (String prefix : List.of("A", "B")) {
                records.add(new Ir.ClassRecord("d." + prefix + suffix, Ir.ClassKind.FINAL, node,
                        List.of(new Ir.FieldRecord("child", childType, false, false, false))));
            }
            records.add(new Ir.ClassRecord(node, Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true,
                    List.of("d.A" + suffix, "d.B" + suffix)));
        }
        records.sort(java.util.Comparator.comparing(Ir.ClassRecord::name));
        Ir.Lifted method = new Ir.Lifted("d.Use#tag(Ld/N00;)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("n", new Ir.ClassType("d.N00"), false, false)), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(new Ir.Test("d.A00", new Ir.Load(new Ir.LocalPlace("n"))), java.util.Optional.empty())));
        Ir.Document document = new Ir.Document(List.of(method), records);
        ObjectTypes objects = new ObjectTypes(document, achates.own.OwnChecker.check(document));
        List<achates.own.PathStep> path = java.util.Collections.nCopies(19, achates.own.PathStep.field("child"));
        List<String> indexes = java.util.Collections.nCopies(19, null);
        Ir.Type root = new Ir.ClassType("d.N00"), array = Ir.Type.valueOf("[I");
        assertTrue(objects.hasPathView(root, path, array));
        assertTrue(!objects.hasPathView(root, path, Ir.Type.valueOf("[J")));
        var names = new java.util.concurrent.atomic.AtomicInteger();
        String read = objects.readPath(root, path, array, "root", indexes, () -> "view" + names.getAndIncrement());
        String write = objects.writePath(root, path, array, "root", indexes, "changed", () -> "view" + names.getAndIncrement());
        assertTrue(read.length() < 60000, "one shared suffix per type: " + read.length());
        assertTrue(write.length() < 90000, "one shared suffix per type: " + write.length());
    }

}
