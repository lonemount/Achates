package achates.ir;

import static org.junit.jupiter.api.Assertions.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class JdkCallsTest {
    private static final Optional<Integer> LINE = Optional.empty();
    private static Ir.Expr v(String name) { return new Ir.Load(new Ir.LocalPlace(name)); }
    private static Ir.Expr n(int value) { return new Ir.Const(Ir.Type.I, Integer.toString(value)); }
    private static Ir.Code nn(String name) { return new Ir.CheckNonNull(new Ir.LocalPlace(name), LINE); }
    private static Ir.Lifted fill(List<Ir.Code> prefix, Ir.Expr value) {
        List<Ir.Code> code = new ArrayList<>(prefix);
        code.add(new Ir.CallStmt(new Ir.Call("java.util.Arrays#fill([BB)V", List.of(v("a"), value)), LINE));
        code.add(new Ir.ReturnVoid(LINE));
        return new Ir.Lifted("p.J#fill([BI)V", Ir.Compiler.javac,
                List.of(new Ir.Param("a", Ir.Type.valueOf("[B"), false, false), new Ir.Param("x", Ir.Type.I, false, false)),
                new Ir.Ret(Ir.Type.V, false, false), prefix.stream().anyMatch(s -> s instanceof Ir.Assign a && a.local().equals("b"))
                        ? List.of(new Ir.Local("b", Ir.Type.I)) : List.of(), code);
    }
    private static List<IrError> errors(Ir.Method... methods) {
        return IrValidator.validate(IrWriter.write(new Ir.Document(List.of(methods).stream().sorted((a,b) -> a.id().compareTo(b.id())).toList())));
    }

    @Test void nullGuardRangeInvariantAndRecordPrecedenceAreIndependentRequirements() {
        assertEquals(List.of(), errors(fill(List.of(nn("a")), n(127))));
        assertTrue(errors(fill(List.of(), n(127))).stream().anyMatch(e -> e.rule().equals("V-JDK-2")));
        assertTrue(errors(fill(List.of(nn("a")), n(128))).stream().anyMatch(e -> e.rule().equals("V-JDK-2")));
        assertTrue(errors(fill(List.of(nn("a")), v("x"))).stream().anyMatch(e -> e.rule().equals("V-JDK-2")));
        var assign = new Ir.Assign("b", new Ir.Conv(Ir.ConvOp.i2b, v("x")), LINE);
        assertEquals(List.of(), errors(fill(List.of(assign, nn("a")), v("b"))));
        var invalidate = new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpeq, v("x"), n(0)),
                List.of(new Ir.Assign("b", n(300), LINE)), List.of(), LINE);
        assertTrue(errors(fill(List.of(assign, invalidate, nn("a")), v("b"))).stream().anyMatch(e -> e.rule().equals("V-JDK-2")));
        var refused = new Ir.Refused("java.util.Arrays#fill([BB)V", Ir.Compiler.javac,
                List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.of("getstatic"), Optional.of(0), LINE)));
        assertTrue(errors(refused, fill(List.of(nn("a")), n(1))).stream().anyMatch(e -> e.rule().equals("V-CALL-2")));
    }

    @Test void anAssignmentInsideANestedArmInvalidatesAnEarlierArrayNullCheck() {
        var change = new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpeq, v("x"), n(0)),
                List.of(new Ir.Assign("a", new Ir.Const(Ir.Type.valueOf("[B"), "null"), LINE)), List.of(), LINE);
        assertTrue(errors(fill(List.of(nn("a"), change), n(0))).stream().anyMatch(e -> e.rule().equals("V-JDK-2")));
    }

    @Test void tableNamesAndFixedClosuresAreExact() {
        assertEquals(43, JdkModels.admitted().size()); // M5's 29 plus KU2's seven J and seven K rows.
        assertNull(JdkModels.lookup("java.lang.Integer#sum(II)I"));
        assertNull(JdkModels.lookup("java.util.Arrays#fill([IIII)V"));
        assertNull(JdkModels.lookup("p.Math#abs(I)I"));
        assertTrue(JdkModels.lookup("java.util.Arrays#copyOf([BI)[B").closure().contains(JdkModels.ARRAYCOPY));
        assertEquals(List.of("java.lang.Long#numberOfLeadingZeros(J)I", "java.lang.Integer#numberOfLeadingZeros(I)I"),
                JdkModels.lookup("java.lang.Long#numberOfLeadingZeros(J)I").closure());
    }

    @Test void unsignedRowsHaveOnlyTheExactDescriptorsAndAdmittedClosureMembers() {
        for (String cls : List.of("Integer", "Long")) {
            Ir.Type t = cls.equals("Integer") ? Ir.Type.I : Ir.Type.J;
            for (String name : List.of("divideUnsigned", "remainderUnsigned", "compareUnsigned")) {
                Ir.Type ret = name.equals("compareUnsigned") ? Ir.Type.I : t;
                String id = "java.lang." + cls + "#" + name + "(" + t.descriptor() + t.descriptor() + ")" + ret.descriptor();
                JdkModels.Row row = JdkModels.lookup(id);
                assertNotNull(row, id);
                assertEquals(List.of(t, t), row.params(), id);
                assertEquals(ret, row.ret(), id);
                assertEquals("Jdk." + cls + "." + name, row.model(), id);
                assertEquals(List.of(), row.writes(), id);
                assertEquals(cls.equals("Integer") && !name.equals("compareUnsigned")
                        ? List.of(id, "java.lang.Integer#toUnsignedLong(I)J") : List.of(id), row.closure(), id);
            }
        }
        var widen = JdkModels.lookup("java.lang.Integer#toUnsignedLong(I)J");
        assertEquals(List.of(Ir.Type.I), widen.params());
        assertEquals(Ir.Type.J, widen.ret());
        assertEquals("Jdk.Integer.toUnsignedLong", widen.model());
        assertEquals(List.of(), widen.writes());
        assertEquals(List.of(widen.id()), widen.closure());
        for (String id : List.of("java.lang.Integer#compare(II)I", "java.lang.Long#compare(JJ)I",
                "java.lang.Integer#divideUnsigned(JJ)J", "java.lang.Long#toUnsignedLong(I)J",
                "kotlin.jvm.internal.Intrinsics#compare(JJ)I", "kotlin.UInt#constructor-impl(II)I",
                "kotlin.UInt#hashCode-impl(I)I", "kotlin.UInt#equals-impl0(II)Z",
                "kotlin.UByteArray#getSize-impl([B)I")) {
            assertNull(JdkModels.lookup(id), id);
        }
    }

    @Test void unsignedDivisionChecksItsOwnDivisorAndARecordedRefusalHasPrecedence() {
        String target = "java.lang.Integer#divideUnsigned(II)I";
        var m = new Ir.Lifted("p.J#divide(I)I", Ir.Compiler.javac, List.of(new Ir.Param("a", Ir.Type.I, false, false)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("r", Ir.Type.I)), List.of(
                        new Ir.AssignCall("r", new Ir.Call(target, List.of(v("a"), n(0))), LINE), new Ir.Return(v("r"), LINE)));
        assertEquals(List.of(), errors(m), "the row, including zero, needs no check.divisor");
        var refused = new Ir.Refused(target, Ir.Compiler.javac,
                List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.of("getstatic"), Optional.of(0), LINE)));
        assertTrue(errors(refused, m).stream().anyMatch(e -> e.rule().equals("V-CALL-2")), "a row cannot bypass a recorded method");
    }

    private static Ir.Lifted kotlinCall(String target, List<Ir.Expr> args, Optional<Ir.Dispatch> dispatch) {
        Ir.Type result = target.endsWith(")J") ? Ir.Type.J : Ir.Type.I;
        return new Ir.Lifted("p.J#k(I)" + result.descriptor(), Ir.Compiler.javac,
                List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(result, false, false),
                List.of(new Ir.Local("r", result)), List.of(
                        new Ir.AssignCall("r", new Ir.Call(target, args, dispatch), LINE), new Ir.Return(v("r"), LINE)));
    }

    @Test void kotlinRootsHaveTheirExactModelsBoundariesAndClosures() {
        String[][] rows = {
            {"kotlin.UInt#constructor-impl(I)I", "I", "I", "uintConstructor"},
            {"kotlin.ULong#constructor-impl(J)J", "J", "J", "ulongConstructor"},
            {"kotlin.UByte#constructor-impl(B)B", "B", "B", "ubyteConstructor"},
            {"kotlin.UShort#constructor-impl(S)S", "S", "S", "ushortConstructor"},
            {"kotlin.jvm.internal.Intrinsics#compare(II)I", "II", "I", "compare_i"},
            {"kotlin.UnsignedKt#uintCompare(II)I", "II", "I", "uintCompare"},
            {"kotlin.UnsignedKt#ulongCompare(JJ)I", "JJ", "I", "ulongCompare"}
        };
        for (String[] expected : rows) {
            String id = expected[0];
            var row = JdkModels.lookup(id);
            assertNotNull(row, id);
            assertEquals(expected[1].chars().mapToObj(c -> Ir.Type.valueOf(Character.toString(c))).toList(), row.params());
            assertEquals(Ir.Type.valueOf(expected[2]), row.ret());
            assertEquals("Jdk.Kotlin." + expected[3], row.model());
            assertEquals("AchatesExec.Jdk.Kotlin", row.module());
            assertEquals(List.of(), row.writes());
            assertEquals(id.equals("kotlin.UnsignedKt#uintCompare(II)I")
                    ? List.of(id, "kotlin.jvm.internal.Intrinsics#compare(II)I") : List.of(id), row.closure());
            List<Ir.Expr> args = row.params().stream().map(t -> (Ir.Expr) new Ir.Const(t == Ir.Type.J ? t : Ir.Type.I, "0")).toList();
            var m = kotlinCall(id, args, Optional.empty());
            assertEquals(List.of(), errors(m), id);
            // 3.3/V-CALL-1 counts arguments for every call, as the J-row tests do.
            assertTrue(errors(kotlinCall(id, List.of(), Optional.empty())).stream().anyMatch(e -> e.rule().equals("V-CALL-1")), id);
            assertTrue(errors(kotlinCall(id, args, Optional.of(Ir.Dispatch.exact))).stream().anyMatch(e -> e.rule().equals("V-JDK-1")), id);
            var refused = new Ir.Refused(id, Ir.Compiler.javac,
                    List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.of("getstatic"), Optional.of(0), LINE)));
            assertTrue(errors(refused, m).stream().anyMatch(e -> e.rule().equals("V-CALL-2")), id);
        }
    }

    @Test void kotlinNarrowArgumentsRequireTheSameRangeProofEvenInDeadArms() {
        for (String t : List.of("B", "S")) {
            String target = "kotlin." + (t.equals("B") ? "UByte" : "UShort") + "#constructor-impl(" + t + ")" + t;
            int low = t.equals("B") ? -128 : -32768, high = t.equals("B") ? 127 : 32767;
            for (int value : List.of(low, -1, 0, high)) assertEquals(List.of(), errors(kotlinCall(target, List.of(n(value)), Optional.empty())));
            for (Ir.Expr value : List.of(n(low - 1), n(high + 1), v("x"))) {
                var bad = kotlinCall(target, List.of(value), Optional.empty());
                assertTrue(errors(bad).stream().anyMatch(e -> e.rule().equals("V-JDK-2")));
                var dead = new Ir.Lifted(bad.id(), bad.compiler(), bad.params(), bad.ret(), bad.locals(), List.of(
                        new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpeq, n(0), n(1)),
                                List.of(new Ir.CallStmt(new Ir.Call(target, List.of(value)), LINE)), List.of(), LINE),
                        new Ir.Return(n(0), LINE)));
                assertTrue(errors(dead).stream().anyMatch(e -> e.rule().equals("V-JDK-2")));
            }
        }
    }
}
