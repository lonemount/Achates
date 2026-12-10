package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The types and records of M3 and M4 ({@code docs/ir-spec.md} sections 1, 2.6, 3.1 to 3.3): the grammar of a type, the access type of an element, the signatures of the conversions, and the records through the writer and the reader. */
@Tag("fast")
class ModelTest {
    @Test
    void aTypeIsADescriptorOfThePrimitivesAnArrayOfThemOrAClass() {
        for (String s : List.of("Z", "B", "S", "C", "I", "J", "V", "[Z", "[[B", "[[[S", "[C", "[I", "[[[[J", "[".repeat(255) + "J", "Lp/A;", "LA;", "Lp/Outer$Inner;", "Ljava/lang/String;")) {
            assertEquals(s, Ir.Type.valueOf(s).descriptor());
            assertEquals(Ir.Type.valueOf(s), Ir.Type.of(s).orElseThrow());
        }
        for (String s : List.of("", "F", "D", "[F", "[D", "[V", "[", "[[", "[Lp/A;", "[[Lp/A;", "II", "[II", "i", "[".repeat(256) + "J",
                "L;", "Lp/A", "Lp.A;", "Lp//A;", "L/A;", "Lp/A/;", "Lp A;", "Lp/A;x", "Lp/A;;", "L(p);", "Lp/A<B>;", "LLp/A;;")) {
            assertTrue(Ir.Type.of(s).isEmpty(), s);
        }
        assertThrows(IllegalArgumentException.class, () -> Ir.Type.valueOf("F"));
    }

    @Test
    void primitiveTypesAreOneObjectAndArrayTypesAreEqualByDescriptor() {
        assertSame(Ir.Type.I, Ir.Type.valueOf("I"));
        assertSame(Ir.Type.B, Ir.Type.valueOf("B"));
        assertEquals(Ir.Type.valueOf("[[J"), Ir.Type.valueOf("[[J"));
        assertFalse(Ir.Type.valueOf("[I").equals(Ir.Type.valueOf("[J")));
        assertFalse(Ir.Type.valueOf("[Z").equals(Ir.Type.valueOf("[B")));
        assertFalse(Ir.Type.valueOf("[[I").equals(Ir.Type.valueOf("[I")));
        assertEquals("[[I", Ir.Type.valueOf("[[I").toString());
        assertThrows(IllegalArgumentException.class, () -> new Ir.ArrayType(Ir.Type.V));
    }

    @Test
    void theAccessTypeOfAnElementIsThePlaceTypeOfSection3_1() {
        Map<String, String> access = Map.of("[Z", "I", "[B", "I", "[S", "I", "[C", "I", "[I", "I", "[J", "J", "[[I", "[I", "[[[J", "[[J");
        access.forEach((array, element) -> assertEquals(Ir.Type.valueOf(element), ((Ir.ArrayType) Ir.Type.valueOf(array)).access(), array));
        assertEquals(1, ((Ir.ArrayType) Ir.Type.valueOf("[I")).dimensions());
        assertEquals(3, ((Ir.ArrayType) Ir.Type.valueOf("[[[J")).dimensions());
    }

    @Test
    void theNarrowTypesAreTheBoundaryTypes() {
        for (Ir.Prim p : Ir.Prim.values()) {
            assertEquals(List.of(Ir.Prim.Z, Ir.Prim.B, Ir.Prim.S, Ir.Prim.C).contains(p), p.isNarrow(), p.name());
        }
    }

    @Test
    void theConversionsHaveTheSignaturesOfSection3_2_1() {
        Map<String, String> sig = Map.ofEntries(
                Map.entry("i2l", "I>J"), Map.entry("l2i", "J>I"), Map.entry("i2b", "I>I"), Map.entry("i2s", "I>I"), Map.entry("i2c", "I>I"),
                Map.entry("ofBool", "Z>I"), Map.entry("ofByte", "B>I"), Map.entry("ofShort", "S>I"), Map.entry("ofChar", "C>I"),
                Map.entry("toBool", "I>Z"), Map.entry("toByte", "I>B"), Map.entry("toShort", "I>S"), Map.entry("toChar", "I>C"));
        assertEquals(sig.keySet(), java.util.Arrays.stream(Ir.ConvOp.values()).map(Enum::name).collect(java.util.stream.Collectors.toSet()));
        for (Ir.ConvOp c : Ir.ConvOp.values()) {
            assertEquals(sig.get(c.name()), c.arg().descriptor() + ">" + c.result().descriptor(), c.name());
        }
    }

    @Test
    void theNegationOfANullTestIsTheOtherTest() {
        assertEquals(Ir.NullOp.notnull, Ir.NullOp.isnull.negate());
        assertEquals(Ir.NullOp.isnull, Ir.NullOp.notnull.negate());
        assertEquals(Optional.of(Ir.NullOp.isnull), Ir.NullOp.of("isnull"));
        assertEquals(Optional.empty(), Ir.NullOp.of("isnil"));
    }

    // ---- records through the writer and the reader ----

    private static final Optional<Integer> NO_LINE = Optional.empty();

    private static Ir.Expr load(String n) {
        return new Ir.Load(new Ir.LocalPlace(n));
    }

    private static Ir.Expr i(int v) {
        return new Ir.Const(Ir.Type.I, Integer.toString(v));
    }

    @Test
    void everyRecordOfM3IsWrittenAndReadBack() throws Exception {
        Ir.ElemPlace elem = new Ir.ElemPlace(new Ir.LocalPlace("a"), load("i"));
        List<Ir.Code> body = List.of(
                new Ir.CheckNonNull(new Ir.LocalPlace("a"), Optional.of(5)),
                new Ir.CheckIndex(new Ir.LocalPlace("a"), load("i"), NO_LINE),
                new Ir.Assign("t", new Ir.Load(elem), Optional.of(5)),
                new Ir.Store(elem, new Ir.Conv(Ir.ConvOp.i2b, load("t")), NO_LINE),
                new Ir.CheckNewSize(load("i"), NO_LINE),
                new Ir.Assign("b", new Ir.NewArray(Ir.Type.valueOf("[Z"), load("i")), NO_LINE),
                new Ir.CheckNewSize(i(3), NO_LINE),
                new Ir.Assign("m", new Ir.MultiNewArray(Ir.Type.valueOf("[[I"), List.of(load("i"), i(3))), NO_LINE),
                new Ir.Assign("n", new Ir.Const(Ir.Type.valueOf("[I"), "null"), NO_LINE),
                new Ir.If(new Ir.NullCmp(Ir.NullOp.isnull, load("n")), List.of(new Ir.ReturnVoid(Optional.of(9))), List.of(), NO_LINE),
                new Ir.Assign("len", new Ir.Alen(new Ir.LocalPlace("a")), NO_LINE),
                new Ir.ReturnVoid(NO_LINE));
        // a document that is valid: the checks guard what follows them in the array
        Ir.Lifted m = new Ir.Lifted("p.A#f([II)V", Ir.Compiler.javac,
                List.of(new Ir.Param("a", Ir.Type.valueOf("[I"), false, false), new Ir.Param("i", Ir.Type.I, false, false)),
                new Ir.Ret(Ir.Type.V, false, false),
                List.of(new Ir.Local("t", Ir.Type.I), new Ir.Local("b", Ir.Type.valueOf("[Z")), new Ir.Local("m", Ir.Type.valueOf("[[I")),
                        new Ir.Local("n", Ir.Type.valueOf("[I")), new Ir.Local("len", Ir.Type.I)),
                body);
        Ir.Document doc = new Ir.Document(List.of(m));
        byte[] bytes = IrWriter.write(doc);
        assertEquals(List.of(), IrValidator.validate(bytes), new String(bytes, java.nio.charset.StandardCharsets.UTF_8));
        assertEquals(doc, IrReader.read(bytes));
        assertEquals(new String(bytes, java.nio.charset.StandardCharsets.UTF_8), IrWriter.text(IrReader.read(bytes)));
    }

    @Test
    void theStraightLineViewRefusesTheStatementsOfM3() {
        Ir.Lifted m = new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(new Ir.ReturnVoid(NO_LINE)));
        assertThrows(IllegalStateException.class, m::body);
    }
}
