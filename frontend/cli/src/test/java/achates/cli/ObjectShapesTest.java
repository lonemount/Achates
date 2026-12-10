package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.*;
import achates.jvmrun.MethodId;
import achates.value.*;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ObjectShapesTest {
    static Ir.Param param(String name, String type) { return new Ir.Param(name, Ir.Type.of(type).orElseThrow(), false, false); }
    static Ir.ClassRecord record(String name, Ir.ClassKind kind, String parent, boolean mutable) {
        return new Ir.ClassRecord(name, kind, parent, List.of(new Ir.FieldRecord("x", "I", !mutable, false, false)));
    }
    static Ir.Lifted method(String id, List<Ir.Param> params, Ir.Type ret) {
        return new Ir.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(ret, false, false), List.of(),
                ret == Ir.Type.V ? List.of(new Ir.ReturnVoid(Optional.empty()))
                        : List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty())));
    }

    @Test void instanceAndConstructorLayoutsUseCountsAndShiftWrittenArguments() throws Exception {
        var cls = record("p.A", Ir.ClassKind.CLASS, "java.lang.Object", true);
        var instance = method("p.A#f(I)I", List.of(param("this", "Lp/A;"), param("n", "I")), Ir.Type.I);
        var ctor = method("p.A#<init>([I)V", List.of(param("this", "Lp/A;"), param("a", "[I")), Ir.Type.V);
        var doc = new Ir.Document(List.of(ctor, instance), List.of(cls));
        assertTrue(IrValidator.validate(IrWriter.write(doc)).isEmpty(), IrValidator.validate(IrWriter.write(doc)).toString());
        String manifest = """
            {"methods":[{"id":"p.A#f(I)I","writes":["this"]},
                        {"id":"p.A#<init>([I)V","writes":["this","a"]}]}
            """;
        var shapes = DiffUnits.shapes(manifest, doc, List.of(instance.id(), ctor.id()));
        assertTrue(shapes.get(instance.id()).run().instance());
        assertEquals(List.of(0), shapes.get(instance.id()).writes());
        var id = MethodId.parse(instance.id(), shapes.get(instance.id()).run());
        assertEquals(List.of(new ValueType.Obj("p.A"), ValueType.INT), id.params());
        var constructor = MethodId.parse(ctor.id(), shapes.get(ctor.id()).run());
        assertEquals(List.of(new ValueType.Array(ValueType.INT)), constructor.params());
        assertEquals(new ValueType.Obj("p.A"), constructor.ret());
        assertEquals(List.of(0), shapes.get(ctor.id()).writes(), "constructor this is the result, the declared array is post[0]");
        var staticThis = method("p.A#g(Lp/A;)I", List.of(param("this", "Lp/A;")), Ir.Type.I);
        assertFalse(HarnessShapes.of(new Ir.Document(List.of(staticThis), List.of(cls)), staticThis).instance());
    }

    @Test void checkerClassesIncludeLeafValuesAndRefuseInheritedOrExtendedClasses() throws Exception {
        var leaf = record("p.A", Ir.ClassKind.CLASS, "java.lang.Object", true);
        var m = method("p.A#f(Lp/A;)I", List.of(param("a", "Lp/A;")), Ir.Type.I);
        var supported = HarnessShapes.of(new Ir.Document(List.of(m), List.of(leaf)), m);
        assertTrue(supported.classes().refusal("p.A").isEmpty());
        var child = record("p.B", Ir.ClassKind.FINAL, "p.A", true);
        // Losing this subclass record would turn A into a supported leaf.
        assertThrows(ValueFormatException.class, () -> HarnessShapes.of(new Ir.Document(List.of(m), List.of(leaf, child)), m));
        var inherited = record("p.A", Ir.ClassKind.FINAL, "p.Parent", true);
        assertThrows(ValueFormatException.class, () -> HarnessShapes.of(new Ir.Document(List.of(m), List.of(inherited)), m));
        var value = record("p.A", Ir.ClassKind.FINAL, "java.lang.Object", false);
        assertTrue(HarnessShapes.of(new Ir.Document(List.of(m), List.of(value)), m).classes().refusal("p.A").isEmpty());
    }
}
