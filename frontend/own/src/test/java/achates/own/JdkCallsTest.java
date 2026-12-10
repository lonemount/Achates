package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.JdkModels;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class JdkCallsTest {
    private static Ir.Code copy(String src, String dst) {
        return callStmt(JdkModels.ARRAYCOPY, v(src), n(0), v(dst), n(1), n(0));
    }

    @Test void directEqualPathsAreAllowedButAWrappersSameArgumentsAreRejected() {
        var direct = g("direct").p("a", "[I").body(nonnull("a"), copy("a", "a"), retVoid());
        var wrapper = g("wrapper").p("a", "[I").p("b", "[I").body(nonnull("a"), nonnull("b"), copy("a", "b"), retVoid());
        var same = g("same").p("a", "[I").body(callStmt(wrapper.id(), v("a"), v("a")), retVoid());
        var c = check(direct, wrapper, same);
        assertEquals(List.of("a"), accepted(c, direct.id()).writes());
        assertEquals(List.of("a", "b"), accepted(c, wrapper.id()).reads());
        assertEquals(List.of("b"), accepted(c, wrapper.id()).writes());
        assertEquals(List.of(JdkModels.ARRAYCOPY), accepted(c, direct.id()).externals());
        assertEquals(List.of(), accepted(c, direct.id()).callees());
        assertRejected(c, same.id(), "ALIAS_ARGS");
    }

    @Test void fixedClosuresPropagateOverLiftedCallsAndCopyOfReturnsAFreshTree() {
        var copy = g("copy").p("a", "[I").ret("[I").local("b", "[I")
                .body(nonnull("a"), setCall("b", "java.util.Arrays#copyOf([II)[I", v("a"), n(0)), retRef("b"));
        var top = g("top").p("a", "[I").body(callStmt(copy.id(), v("a")), retVoid());
        var c = check(copy, top);
        assertEquals("fresh", accepted(c, copy.id()).returns().kind());
        assertEquals(List.of(), accepted(c, copy.id()).writes());
        assertEquals(List.of(JdkModels.ARRAYCOPY, "java.lang.Math#min(II)I", "java.util.Arrays#copyOf([II)[I").stream().sorted(Scan.BYTES).toList(),
                accepted(c, top.id()).externals());
        assertEquals(List.of(copy.id()), accepted(c, top.id()).callees());
    }

    @Test void nullChecksEndThePathBeforeTheCallAndItsAllocation() {
        var m = g("nul").local("a", "[I").body(set("a", nul("[I")), nonnull("a"),
                callStmt("java.util.Arrays#copyOf([II)[I", v("a"), n(-1)), retVoid());
        var c = check(m);
        assertTrue(accepted(c, m.id()).externals().contains("java.util.Arrays#copyOf([II)[I"));
        assertEquals(List.of(), accepted(c, m.id()).writes());
    }

    @Test void equalRowPathsUseTheExceptionButPotentiallyOverlappingRowsDoNot() {
        var same = g("rowsSame").p("a", "[[I").p("i", "I").local("r", "[I").local("s", "[I")
                .body(get("r", "a", v("i")), get("s", "a", v("i")), nonnull("r"), nonnull("s"), copy("r", "s"), retVoid());
        var uncertain = g("rowsMaybe").p("a", "[[I").p("i", "I").p("j", "I").local("r", "[I").local("s", "[I")
                .body(get("r", "a", v("i")), get("s", "a", v("j")), nonnull("r"), nonnull("s"), copy("r", "s"), retVoid());
        var stale = g("rowStale").p("a", "[[I").p("i", "I").local("r", "[I")
                .body(get("r", "a", v("i")), set("i", n(1)), nonnull("r"), copy("r", "r"), retVoid());
        var c = check(same, uncertain, stale);
        assertEquals(List.of("a"), accepted(c, same.id()).writes());
        assertRejected(c, uncertain.id(), "ALIAS_ARGS");
        assertRejected(c, stale.id(), "AMBIGUOUS_PATH");
    }

    @Test void unsignedRowsHaveEmptyOwnershipSummariesAndPropagateOnlyAdmittedExternals() {
        int index = 0;
        for (String target : List.of("java.lang.Integer#divideUnsigned(II)I", "java.lang.Integer#remainderUnsigned(II)I",
                "java.lang.Integer#compareUnsigned(II)I", "java.lang.Integer#toUnsignedLong(I)J",
                "java.lang.Long#divideUnsigned(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J",
                "java.lang.Long#compareUnsigned(JJ)I")) {
            boolean wide = target.startsWith("java.lang.Long#");
            boolean widen = target.contains("#toUnsignedLong");
            String param = wide ? "J" : "I";
            String result = wide && !target.contains("#compareUnsigned") || widen ? "J" : "I";
            var direct = g("unsigned" + index++).p("a", param).ret(result).local("r", result);
            if (!widen) direct.p("b", param);
            direct.body(setCall("r", target, widen ? new Ir.Expr[]{v("a")} : new Ir.Expr[]{v("a"), v("b")}), ret(v("r")));
            var wrapper = g("wrapper" + index).p("a", param).ret(result).local("r", result);
            if (!widen) wrapper.p("b", param);
            wrapper.body(setCall("r", direct.id(), widen ? new Ir.Expr[]{v("a")} : new Ir.Expr[]{v("a"), v("b")}), ret(v("r")));
            var c = check(direct, wrapper);
            List<String> external = !wide && !widen && !target.contains("#compareUnsigned")
                    ? List.of(target, "java.lang.Integer#toUnsignedLong(I)J").stream().sorted(Scan.BYTES).toList() : List.of(target);
            for (String id : List.of(direct.id(), wrapper.id())) {
                var a = accepted(c, id);
                assertEquals(List.of(), a.reads(), id);
                assertEquals(List.of(), a.writes(), id);
                assertEquals("value", a.returns().kind(), id);
                assertEquals(List.of(), a.returns().updated(), id);
                assertEquals(external, a.externals(), id);
            }
            assertEquals(List.of(), accepted(c, direct.id()).callees());
            assertEquals(List.of(direct.id()), accepted(c, wrapper.id()).callees());
        }
    }

    @Test void kotlinRowsReturnScalarsAndPropagateOnlyModeledClosureMembers() {
        int index = 0;
        for (String target : List.of("kotlin.UInt#constructor-impl(I)I", "kotlin.ULong#constructor-impl(J)J",
                "kotlin.UByte#constructor-impl(B)B", "kotlin.UShort#constructor-impl(S)S",
                "kotlin.jvm.internal.Intrinsics#compare(II)I", "kotlin.UnsignedKt#uintCompare(II)I",
                "kotlin.UnsignedKt#ulongCompare(JJ)I")) {
            var row = JdkModels.lookup(target);
            String result = row.ret() == Ir.Type.J ? "J" : "I";
            Ir.Expr[] args = row.params().stream().map(t -> (Ir.Expr) new Ir.Const(t == Ir.Type.J ? t : Ir.Type.I, "-1")).toArray(Ir.Expr[]::new);
            var direct = g("kotlin" + index++).ret(result).local("r", result)
                    .body(setCall("r", target, args), ret(v("r")));
            var wrapper = g("kotlinWrapper" + index).ret(result).local("r", result)
                    .body(setCall("r", direct.id()), ret(v("r")));
            var dead = g("kotlinDead" + index).body(new Ir.If(cmp(Ir.CmpOp.icmpeq, n(0), n(1)),
                    List.of(callStmt(target, args)), List.of(), java.util.Optional.empty()), retVoid());
            var c = check(direct, wrapper, dead);
            List<String> external = target.equals("kotlin.UnsignedKt#uintCompare(II)I")
                    ? List.of(target, "kotlin.jvm.internal.Intrinsics#compare(II)I").stream().sorted(Scan.BYTES).toList() : List.of(target);
            for (String id : List.of(direct.id(), wrapper.id(), dead.id())) {
                var a = accepted(c, id);
                assertEquals(List.of(), a.reads());
                assertEquals(List.of(), a.writes());
                assertEquals(List.of(), a.returns().updated());
                assertEquals(external, a.externals());
            }
            assertEquals("value", accepted(c, direct.id()).returns().kind());
            assertEquals(List.of(), accepted(c, direct.id()).callees());
            assertEquals(List.of(direct.id()), accepted(c, wrapper.id()).callees());
        }
    }
}
