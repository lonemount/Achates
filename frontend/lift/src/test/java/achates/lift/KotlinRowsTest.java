package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** KU2, KU5 and N6: exact library roots, their source, and the narrow boundary. */
@Tag("fast")
class KotlinRowsTest {
    private static Built library(String listing) {
        Map<String, byte[]> classes = Listing.assemble(listing);
        return new Built("javac", Ir.Compiler.javac, classes, Compile.classPath("kotlinc", classes));
    }

    private static BlockForm.Lifted lifted(Built b, String name) throws Exception {
        String id = "ku.K#" + name;
        var run = BlockLift.m4(b, true, id);
        assertEquals(List.of(id), run.stream().map(BlockForm.Method::id).toList(), "no platform method record");
        return assertInstanceOf(BlockForm.Lifted.class, run.getFirst());
    }

    @Test void allSevenRootsLinkWithoutMetadataAndUnlistedEdgesDoNot() throws Exception {
        Built b = library("""
                .class ku/K 52
                .method public static uint (I)I
                  iload_0
                  invokestatic kotlin/UInt constructor-impl (I)I
                  ireturn
                .end
                .method public static ulong (J)J
                  lload_0
                  invokestatic kotlin/ULong constructor-impl (J)J
                  lreturn
                .end
                .method public static ubyte (B)I
                  iload_0
                  invokestatic kotlin/UByte constructor-impl (B)B
                  ireturn
                .end
                .method public static ushort (S)I
                  iload_0
                  invokestatic kotlin/UShort constructor-impl (S)S
                  ireturn
                .end
                .method public static signed (II)I
                  iload_0
                  iload_1
                  invokestatic kotlin/jvm/internal/Intrinsics compare (II)I
                  ireturn
                .end
                .method public static compareI (II)I
                  iload_0
                  iload_1
                  invokestatic kotlin/UnsignedKt uintCompare (II)I
                  ireturn
                .end
                .method public static compareJ (JJ)I
                  lload_0
                  lload_2
                  invokestatic kotlin/UnsignedKt ulongCompare (JJ)I
                  ireturn
                .end
                .method public static edge (JJ)I
                  lload_0
                  lload_2
                  invokestatic kotlin/jvm/internal/Intrinsics compare (JJ)I
                  ireturn
                .end
                """);
        var targets = Map.of("uint(I)I", "kotlin.UInt#constructor-impl(I)I",
                "ulong(J)J", "kotlin.ULong#constructor-impl(J)J", "ubyte(B)I", "kotlin.UByte#constructor-impl(B)B",
                "ushort(S)I", "kotlin.UShort#constructor-impl(S)S", "signed(II)I", "kotlin.jvm.internal.Intrinsics#compare(II)I",
                "compareI(II)I", "kotlin.UnsignedKt#uintCompare(II)I", "compareJ(JJ)I", "kotlin.UnsignedKt#ulongCompare(JJ)I");
        for (var e : targets.entrySet()) {
            var m = lifted(b, e.getKey());
            assertTrue(m.params().stream().noneMatch(Ir.Param::unsigned));
            var call = m.blocks().stream().flatMap(x -> x.statements().stream())
                    .filter(Ir.AssignCall.class::isInstance).map(Ir.AssignCall.class::cast).findFirst().orElseThrow();
            assertEquals(e.getValue(), call.call().target());
            assertTrue(call.call().dispatch().isEmpty());
            assertEquals(m.params().size(), call.call().args().size());
            assertTrue(m.locals().stream().noneMatch(x -> x.type() == Ir.Type.B || x.type() == Ir.Type.S));
        }
        assertEquals(List.of("UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#compare(JJ)I@2"),
                BlockLift.reasonsOf(BlockLift.m4(b, true, "ku.K#edge(JJ)I"), "ku.K#edge(JJ)I"));
    }

    @ParameterizedTest @ValueSource(strings = {"B", "S"})
    void narrowProducersAndReturnedValuesLinkButRawIntsDoNot(String t) throws Exception {
        String cls = t.equals("B") ? "UByte" : "UShort";
        String cast = t.equals("B") ? "i2b" : "i2s";
        String load = t.equals("B") ? "baload" : "saload";
        String call = "invokestatic kotlin/" + cls + " constructor-impl (" + t + ")" + t + "\n";
        Built b = library(".class ku/K 52\n"
                + ".method public static cast (I)I\niload_0\n" + cast + "\n" + call + "ireturn\n.end\n"
                + ".method public static param (" + t + ")I\niload_0\n" + call + "ireturn\n.end\n"
                + ".method public static array ([" + t + ")I\naload_0\niconst_0\n" + load + "\n" + call + "ireturn\n.end\n"
                + ".method public static twice (I)I\niload_0\n" + cast + "\n" + call + call + "ireturn\n.end\n"
                + ".method public static raw (I)I\niload_0\n" + call + "ireturn\n.end\n"
                + ".method public static outside ()I\nldc " + (t.equals("B") ? 128 : 32768) + "\n" + call + "ireturn\n.end\n");
        for (String method : List.of("cast(I)I", "param(" + t + ")I", "array([" + t + ")I", "twice(I)I")) lifted(b, method);
        for (String method : List.of("raw(I)I", "outside()I")) {
            String id = "ku.K#" + method;
            var reasons = BlockLift.reasonsOf(BlockLift.m4(b, true, id), id);
            assertEquals(1, reasons.size(), reasons.toString());
            assertTrue(reasons.getFirst().startsWith("UNKNOWN_EXTERNAL:kotlin." + cls + "#constructor-impl(" + t + ")" + t + "@"));
        }
    }

    @Test void aMissingOrAnalysedOwnerGetsNoExternalEvenWithoutClosure() throws Exception {
        String caller = """
                .class ku/K 52
                .method public static f (II)I
                  iload_0
                  iload_1
                  invokestatic kotlin/jvm/internal/Intrinsics compare (II)I
                  ireturn
                .end
                """;
        Built missing = Built.javac(Listing.assemble(caller));
        String id = "ku.K#f(II)I";
        assertTrue(BlockLift.reasonsOf(BlockLift.m4(missing, false, id), id).getFirst().startsWith("UNKNOWN_EXTERNAL:"));
        Built shadow = Built.javac(Listing.assemble(caller + """
                .class kotlin/jvm/internal/Intrinsics 52
                .method public static compare (II)I
                  bipush 7
                  ireturn
                .end
                """));
        assertTrue(BlockLift.reasonsOf(BlockLift.m4(shadow, false, id), id).getFirst().startsWith("UNKNOWN_EXTERNAL:"));
        var run = BlockLift.m4(shadow, true, id);
        assertEquals(2, run.size());
        assertTrue(run.stream().allMatch(BlockForm.Lifted.class::isInstance), "a user callee is analysed normally");
    }

    @Test void kotlincNarrowConstructorsUseAllThreeProducersAndWideLoopsStayInPlace() throws Exception {
        Built b = Built.compile("kotlinc", "K.kt", """
                package ku
                fun castB(x: Int): UByte = x.toUByte()
                fun castS(x: Int): UShort = x.toUShort()
                fun paramB(x: Byte): UByte = x.toUByte()
                fun paramS(x: Short): UShort = x.toUShort()
                fun arrayB(x: ByteArray): UByte = x[0].toUByte()
                fun arrayS(x: ShortArray): UShort = x[0].toUShort()
                fun loop(a: ULong, b: ULong): ULong {
                    var n = 0uL
                    for (i in a..b) { n += i }
                    return n
                }
                """);
        var methods = Lifter.methods(b.classPath(), "ku.KKt");
        for (String name : List.of("castB", "castS", "paramB", "paramS", "arrayB", "arrayS", "loop")) {
            String id = methods.stream().map(Lifter.MethodInfo::id).filter(x -> x.startsWith("ku.KKt#" + name + "(")
                    || x.startsWith("ku.KKt#" + name + "-")).findFirst().orElseThrow();
            var run = BlockLift.m4(b, true, id);
            var m = assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(run, id));
            assertEquals(List.of(id), run.stream().map(BlockForm.Method::id).toList());
            var targets = m.blocks().stream().flatMap(x -> x.statements().stream()).filter(Ir.AssignCall.class::isInstance)
                    .map(Ir.AssignCall.class::cast).map(x -> x.call().target()).toList();
            if (name.equals("loop")) {
                assertTrue(targets.contains("kotlin.ULong#constructor-impl(J)J"));
                assertTrue(targets.contains("kotlin.UnsignedKt#ulongCompare(JJ)I"));
            } else {
                assertTrue(targets.contains(name.endsWith("B") ? "kotlin.UByte#constructor-impl(B)B" : "kotlin.UShort#constructor-impl(S)S"));
            }
        }
    }

    @Test void wrongReferenceDescriptorAndInheritedOwnerStayUnknownAndScanOrderHolds() throws Exception {
        Built b = library("""
                .class ku/Sub 52
                .super kotlin/jvm/internal/Intrinsics
                .class ku/K 52
                .method public static itf (II)I
                  iload_0
                  iload_1
                  invokestatic kotlin/jvm/internal/Intrinsics compare (II)I itf
                  ireturn
                .end
                .method public static descriptor (I)I
                  iload_0
                  invokestatic kotlin/UInt constructor-impl (I)J
                  l2i
                  ireturn
                .end
                .method public static inherited (II)I
                  iload_0
                  iload_1
                  invokestatic ku/Sub compare (II)I
                  ireturn
                .end
                .method public static synchronized refused (I)I
                  iload_0
                  invokestatic kotlin/UInt constructor-impl (I)I
                  ireturn
                .end
                """);
        for (String name : List.of("itf(II)I", "descriptor(I)I", "inherited(II)I")) {
            String id = "ku.K#" + name;
            assertTrue(BlockLift.reasonsOf(BlockLift.m4(b, true, id), id).stream().anyMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:")), id);
        }
        String id = "ku.K#refused(I)I";
        assertEquals(List.of("MONITOR"), BlockLift.reasonsOf(BlockLift.m4(b, true, id), id));
    }
}
