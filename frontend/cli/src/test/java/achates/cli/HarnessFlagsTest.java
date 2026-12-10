package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.diff.DiffInputs;
import achates.ir.Ir;
import achates.value.ValueCodec;
import achates.verify.Profile;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The common shapes used by diff and evidence, and by jvm-run --ir. Flags are hand-written before activation. */
@Tag("fast")
class HarnessFlagsTest {
    static Ir.Param param(String name, String type, boolean nullable, boolean unsigned) {
        return new Ir.Param(name, Ir.Type.of(type).orElseThrow(), nullable, unsigned);
    }
    static Ir.Lifted method(String id, Ir.Param... params) {
        return new Ir.Lifted(id, Ir.Compiler.kotlinc, List.of(params), new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(new Ir.ReturnVoid(Optional.empty())));
    }
    static Ir.ClassRecord box() {
        return new Ir.ClassRecord("p.Box", Ir.ClassKind.FINAL, "java.lang.Object", List.of(
                new Ir.FieldRecord("rows", "[[I", false, true, false),
                new Ir.FieldRecord("bits", "J", false, false, true)));
    }

    @Test void staticInstanceAndConstructorFlagsUseInputPositionsAndPreserveFieldFlags() throws Exception {
        var staticMethod = method("p.Box#f([[IJ)V", param("rows", "[[I", true, false), param("bits", "J", false, true));
        var instance = method("p.Box#g([[IJ)V", param("this", "Lp/Box;", false, false), param("rows", "[[I", true, false), param("bits", "J", false, true));
        var constructor = method("p.Box#<init>([[IJ)V", param("this", "Lp/Box;", false, false), param("rows", "[[I", true, false), param("bits", "J", false, true));
        var doc = new Ir.Document(List.of(staticMethod, instance, constructor), List.of(box()));
        for (var m : List.of(staticMethod, instance, constructor)) {
            var shape = HarnessShapes.of(doc, m);
            int shift = m == instance ? 1 : 0;
            assertEquals(Set.of(shift), shape.nullable());
            assertEquals(Set.of(shift + 1), shape.unsigned());
            assertEquals(m != staticMethod, shape.instance());
            var fields = shape.classes().fields(new achates.value.ValueType.Obj("p.Box"));
            assertTrue(fields.getFirst().nullable());
            assertTrue(fields.get(1).unsigned());
        }
    }

    @Test void scalarOnlyUnsignedMethodsGetAShapeAndCommonInputsIncludeNullOnlyForTheFlag() throws Exception {
        var unsigned = method("p.F#unsigned(I)V", param("bits", "I", false, true));
        var nullable = method("p.F#nullable([[I)V", param("rows", "[[I", true, false));
        var plain = method("p.F#plain([[I)V", param("rows", "[[I", false, false));
        var doc = new Ir.Document(List.of(unsigned, nullable, plain));
        var shapes = DiffUnits.shapes("{\"methods\":[]}", doc, List.of(unsigned.id(), nullable.id(), plain.id()));
        assertEquals(Set.of(0), shapes.get(unsigned.id()).run().unsigned());
        for (var m : List.of(nullable, plain)) {
            var shape = shapes.get(m.id());
            var types = ValueCodec.parseTypes("[[I");
            var lines = DiffInputs.lines(m.id(), types, Profile.SMOKE, 7, List.of(), List.of(), shape.arrays(), Map.of(), shape.run().nullable(), shape.run().unsigned());
            assertEquals(m == nullable, lines.contains("{\"v\":\"achates-value/0.1\",\"args\":[null]}"));
        }
        assertEquals(List.of(), shapes.get(unsigned.id()).writes());
    }
}
