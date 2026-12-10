package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** KU2: J and K link by E2, independently of unsigned metadata. */
@Tag("fast")
class UnsignedCallsTest {
    private static List<Ir.Call> calls(BlockForm.Lifted m) {
        return m.blocks().stream().flatMap(b -> b.statements().stream()).map(s -> switch (s) {
            case Ir.AssignCall a -> a.call();
            case Ir.CallStmt c -> c.call();
            default -> null;
        }).filter(java.util.Objects::nonNull).toList();
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void allSevenJRowsAreTerminalScalarCallsWithoutExtraChecks(String compiler) throws Exception {
        Built b = Built.compile(compiler, "Unsigned.java", """
                package ku;
                public final class Unsigned {
                    static int di(int a, int b) { return Integer.divideUnsigned(a, b); }
                    static int ri(int a, int b) { return Integer.remainderUnsigned(a, b); }
                    static int ci(int a, int b) { return Integer.compareUnsigned(a, b); }
                    static long wide(int a) { return Integer.toUnsignedLong(a); }
                    static long dl(long a, long b) { return Long.divideUnsigned(a, b); }
                    static long rl(long a, long b) { return Long.remainderUnsigned(a, b); }
                    static int cl(long a, long b) { return Long.compareUnsigned(a, b); }
                    static void drop(int a, int b) { Integer.divideUnsigned(a, b); }
                }
                """);
        Map<String, String> targets = Map.of(
                "di(II)I", "java.lang.Integer#divideUnsigned(II)I",
                "ri(II)I", "java.lang.Integer#remainderUnsigned(II)I",
                "ci(II)I", "java.lang.Integer#compareUnsigned(II)I",
                "wide(I)J", "java.lang.Integer#toUnsignedLong(I)J",
                "dl(JJ)J", "java.lang.Long#divideUnsigned(JJ)J",
                "rl(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J",
                "cl(JJ)I", "java.lang.Long#compareUnsigned(JJ)I",
                "drop(II)V", "java.lang.Integer#divideUnsigned(II)I");
        for (var entry : targets.entrySet()) {
            String id = "ku.Unsigned#" + entry.getKey();
            var run = BlockLift.m4(b, true, id);
            assertEquals(List.of(id), run.stream().map(BlockForm.Method::id).toList(), "no JDK body record");
            BlockForm.Lifted m = assertInstanceOf(BlockForm.Lifted.class, run.getFirst());
            Ir.Call call = calls(m).getFirst();
            assertEquals(1, calls(m).size(), id);
            assertEquals(entry.getValue(), call.target(), id);
            assertTrue(call.dispatch().isEmpty(), id);
            assertEquals(m.params().stream().map(p -> (Ir.Expr) new Ir.Load(new Ir.LocalPlace(p.name()))).toList(), call.args(), id);
            assertTrue(m.params().stream().noneMatch(Ir.Param::unsigned), id);
            assertFalse(m.ret().unsigned(), id);
            assertTrue(m.blocks().stream().flatMap(x -> x.statements().stream())
                    .noneMatch(s -> s instanceof Ir.CheckDivisor || s instanceof Ir.CheckNonNull), id);
            if (entry.getKey().startsWith("drop")) {
                assertInstanceOf(Ir.CallStmt.class, m.blocks().getFirst().statements().getFirst());
            }
        }
    }

    @Test void metadataDoesNotChangeOperationsAndOnlyListedKCallsLink() throws Exception {
        Built b = Built.compile("kotlinc", "Unsigned.kt", """
                package ku
                fun div(a: UInt, b: UInt): UInt = a / b
                fun rem(a: ULong, b: ULong): ULong = a % b
                fun cmp(a: UInt, b: UInt): Boolean = a < b
                fun add(a: UInt, b: UInt): UInt = a + b
                fun narrow(a: UByte, b: UByte): Boolean = a < b
                fun range(a: UInt): Boolean = a in 1u..3u
                fun array(a: UByteArray): Int = a.size
                """);
        for (String name : List.of("div", "rem", "cmp")) {
            String id = method(b, name);
            var m = assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(b, true, id), id));
            assertTrue(m.params().stream().allMatch(Ir.Param::unsigned), id);
            assertEquals(name.equals("rem") ? "java.lang.Long#remainderUnsigned(JJ)J"
                    : name.equals("div") ? "java.lang.Integer#divideUnsigned(II)I" : "java.lang.Integer#compareUnsigned(II)I",
                    calls(m).getFirst().target(), id);
            var signed = assertInstanceOf(BlockForm.Lifted.class,
                    Lifter.liftBlocks(b.classPath(), List.of(id), Ir.Compiler.javac).getFirst());
            assertEquals(signed.blocks(), m.blocks(), "the flag changes no instruction");
        }
        for (var entry : Map.of("add", "kotlin.UInt#constructor-impl(I)I",
                "narrow", "kotlin.jvm.internal.Intrinsics#compare(II)I",
                "range", "kotlin.UnsignedKt#uintCompare(II)I").entrySet()) {
            String id = method(b, entry.getKey());
            var m = assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(b, true, id), id));
            assertTrue(calls(m).stream().anyMatch(c -> c.target().equals(entry.getValue())), id);
        }
        String array = method(b, "array");
        assertTrue(BlockLift.reasonsOf(BlockLift.m4(b, true, array), array).stream()
                .anyMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:kotlin.UByteArray#getSize-impl([B)I@")));
    }

    private static String method(Built b, String name) throws Exception {
        return Lifter.methods(b.classPath(), "ku.UnsignedKt").stream().map(Lifter.MethodInfo::id)
                .filter(id -> id.contains("#" + name + "-")).findFirst().orElseThrow();
    }

    @Test void aWrongReferenceKindDescriptorOrOwnerGainsNoJLink() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class ku/Wrong 52
                .method public static itf (II)I
                  iload_0
                  iload_1
                  invokestatic java/lang/Integer divideUnsigned (II)I itf
                  ireturn
                .end
                .method public static descriptor (JJ)J
                  lload_0
                  lload_2
                  invokestatic java/lang/Integer divideUnsigned (JJ)J
                  lreturn
                .end
                .method public static owner (II)I
                  iload_0
                  iload_1
                  invokestatic java/lang/Number compareUnsigned (II)I
                  ireturn
                .end
                .method public static helper (II)I
                  iload_0
                  iload_1
                  invokestatic java/lang/Integer compare (II)I
                  ireturn
                .end
                .method public static refused (II)I
                  iload_0
                  iload_1
                  invokestatic java/lang/Integer divideUnsigned (II)I
                  invokestatic kotlin/UInt hashCode-impl (I)I
                  ireturn
                .end
                """));
        for (String method : List.of("itf(II)I", "descriptor(JJ)J", "owner(II)I", "helper(II)I")) {
            String id = "ku.Wrong#" + method;
            assertEquals(1, BlockLift.reasonsOf(BlockLift.m4(b, true, id), id).stream()
                    .filter(r -> r.startsWith("UNKNOWN_EXTERNAL:")).count(), id);
        }
        String id = "ku.Wrong#refused(II)I";
        var reasons = BlockLift.reasonsOf(BlockLift.m4(b, true, id), id);
        assertEquals(1, reasons.size(), reasons.toString());
        assertTrue(reasons.getFirst().startsWith("UNKNOWN_EXTERNAL:kotlin.UInt#hashCode-impl(I)I@"));
    }

    @Test void aCallInARefusedCallerStillUsesTheExistingScanOrder() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class ku/Refused 52
                .method public static synchronized f (II)I
                  iload_0
                  iload_1
                  invokestatic java/lang/Integer divideUnsigned (II)I
                  ireturn
                .end
                """));
        String id = "ku.Refused#f(II)I";
        assertEquals(List.of("MONITOR"), BlockLift.reasonsOf(BlockLift.m4(b, true, id), id));
    }
}
