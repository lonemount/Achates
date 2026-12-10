package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Object emission and the boundary between checker classifications and class records. */
@Tag("fast")
class NodesOfM4Test {
    private static final Ir.Type A = Ir.Type.valueOf("Lp/A;");
    private static final Optional<Integer> NONE = Optional.empty();

    private static Ir.Document objects() {
        Ir.FieldPlace x = new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.A", "x");
        Ir.Lifted get = new Ir.Lifted("p.A#get()I", Ir.Compiler.javac, List.of(new Ir.Param("this", A, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("t1", Ir.Type.I)),
                List.of(new Ir.CheckNonNull(new Ir.LocalPlace("this"), NONE), new Ir.Assign("t1", new Ir.Load(x), NONE), new Ir.Return(new Ir.Load(new Ir.LocalPlace("t1")), NONE)));
        return new Ir.Document(List.of(get), List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of(new Ir.FieldRecord("x", "I", false, false, false)))));
    }

    private static Ir.Document calls() {
        Ir.Type arr = Ir.Type.valueOf("[I");
        Ir.Lifted f = new Ir.Lifted("p.A#f([I)V", Ir.Compiler.javac, List.of(new Ir.Param("a", arr, false, false)), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(new Ir.ReturnVoid(NONE)));
        Ir.Lifted g = new Ir.Lifted("p.A#g([I)V", Ir.Compiler.javac, List.of(new Ir.Param("a", arr, false, false)), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#f([I)V", List.of(new Ir.Load(new Ir.LocalPlace("a")))), NONE), new Ir.ReturnVoid(NONE)));
        return new Ir.Document(List.of(f, g));
    }

    private static Ir.Document throwing() {
        Ir.Lifted t = new Ir.Lifted("p.A#t()V", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(new Ir.Throw("java.lang.IllegalStateException", NONE)));
        return new Ir.Document(List.of(t));
    }

    @Test
    void constructsOfM4HaveModels() throws Exception {
        for (Ir.Document d : List.of(objects(), calls(), throwing())) {
            Emitted emitted = LeanEmitter.emit(d);
            assertEquals(d.methods().size(), emitted.methods().size());
        }
    }

    @Test
    void structureAndValueDecisionsComeFromTheCheckerWithoutRecordKindTests() throws Exception {
        Ir.Document finalDoc = objects();
        var checked = achates.own.OwnChecker.check(finalDoc);
        assertTrue(checked.accepted("p.A#get()I").isPresent());
        Ir.ClassRecord c = finalDoc.classes().getFirst();
        Ir.Document leafDoc = new Ir.Document(finalDoc.methods(), List.of(new Ir.ClassRecord(c.name(), Ir.ClassKind.CLASS, c.superName(), c.fields())));
        var expected = new java.util.LinkedHashMap<>(LeanEmitter.emitChecked(finalDoc, checked, LeanEmitter.Options.defaults()).files());
        // Only the retained IR class kind and its full-document digest change. Compare
        // every module byte, including the rest of Ir, rather than dropping the data product.
        String finalDigest = java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256")
                .digest(achates.ir.IrWriter.write(finalDoc)));
        String leafDigest = java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256")
                .digest(achates.ir.IrWriter.write(leafDoc)));
        assertTrue(expected.get("Ir.lean").contains("kind := \"final\""));
        expected.put("Ir.lean", expected.get("Ir.lean").replace("kind := \"final\"", "kind := \"class\"")
                .replace(finalDigest, leafDigest));
        assertEquals(expected, LeanEmitter.emitChecked(leafDoc, checked, LeanEmitter.Options.defaults()).files());
    }

    @Test
    void objectTypesAndStoreBasesHaveExplicitRepresentations() {
        assertEquals("_root_.Option _root_.p.A.«#T»", LeanEmitter.leanType(A));
        Ir.Store store = new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("t"), "p.A", "x"), new Ir.Const(Ir.Type.I, "0"), NONE);
        assertEquals("t", Heap.base(store));
    }
}
