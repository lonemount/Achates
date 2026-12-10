package achates.own;

import static achates.own.T.add;
import static achates.own.T.and;
import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.bin;
import static achates.own.T.conv;
import static achates.own.T.copy;
import static achates.own.T.divCheck;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.len;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.nonnull;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.ret;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.setNull;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir.BinOp;
import achates.ir.Ir.ConvOp;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * What an {@code ACCEPTED} entry says about a method that the flow analysis does not reject (docs/ownership.md section 8): {@code reads} and
 * {@code writes} by parameter in parameter order, {@code returns}, {@code assumes}, {@code hazards}, and the state {@code ⊥}, in which a statement is
 * judged by nothing.
 */
@Tag("fast")
class SummaryTest {
    // ---- reads and writes ------------------------------------------------------------------------------------------------------------

    @Test
    void aParameterThatIsOnlyNullCheckedIsInNeither() {
        Checked c = T.check(m("onlyChecked").p("a", "[I").p("b", "[I").body(nonnull("a"), iff(T.isNull("b"), List.of(retVoid())), retVoid()));
        assertSummary(c, "p.A#onlyChecked([I[I)V", List.of(), List.of());
    }

    @Test
    void theLengthOfAnArrayIsARead() {
        Checked c = T.check(m("length").p("a", "[I").ret("I").body(nonnull("a"), ret(len("a"))));
        assertSummary(c, "p.A#length([I)I", List.of("a"), List.of());
    }

    @Test
    void theLengthOnTheRightOfAnOperationIsARead() {
        // return 1 + a.length: the alen is the right operand
        Checked c = T.check(m("right").p("a", "[I").ret("I").body(nonnull("a"), ret(add(n(1), len("a")))));
        assertSummary(c, "p.A#right([I)I", List.of("a"), List.of());
    }

    @Test
    void aMaybeNullArrayWhoseLengthIsOnTheRightIsReported() {
        // t = c ? a : null; return 1 + t.length;
        Checked c = T.check(m("rightNull").p("a", "[I").p("c", "I").ret("I").local("t", "[I")
                .body(iff(T.ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(setNull("t", "[I"))), at(6, nonnull("t"), ret(add(n(1), len("t"))))));
        // The explicit non-null check now refines the maybe-null reference.
        T.assertSummary(c, "p.A#rightNull([II)I", List.of("a"), List.of());
    }

    @Test
    void theIndexCheckIsARead() {
        // the check.index of a store reads the length of the array
        Checked c = T.check(m("store").p("a", "[I").body(put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#store([I)V", List.of("a"), List.of("a"));
    }

    @Test
    void readsAndWritesAreInParameterOrderWhateverTheOrderOfTheStatements() {
        Checked c = T.check(m("order").p("a", "[I").p("x", "I").p("b", "[I").p("c", "[I").local("t", "I")
                .body(get("t", "c", n(0)), put("b", n(0), v("t")), put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#order([II[I[I)V", List.of("a", "b", "c"), List.of("a", "b"));
    }

    @Test
    void aReboundParameterNamesTheParameterItHolds() {
        // a = b; a[0] = 1;  writes b, not a (and reads b)
        Checked c = T.check(m("rebound").p("a", "[I").p("b", "[I").body(copy("a", "b"), put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#rebound([I[I)V", List.of("b"), List.of("b"));
    }

    @Test
    void aWriteThroughAMovedFreshArrayIsAWriteOfTheMovesParameter() {
        // t = new int[2]; m[0] = t; t[0] = 1;  and a parameter local rebound to the fresh array: a = new int[2]; m[0] = a; a[0] = 1
        Checked c = T.check(m("rebindFresh").p("m", "[[I").p("a", "[I").body(newArr("a", "[I", n(2)), putRow("m", n(0), "a"), put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#rebindFresh([[I[I)V", List.of("m"), List.of("m"));
    }

    @Test
    void aWriteToAFreshArrayIsNoWriteOfAParameter() {
        Checked c = T.check(m("freshWrite").p("a", "[I").ret("[I").local("c", "[I").local("x", "I")
                .body(get("x", "a", n(0)), newArr("c", "[I", n(2)), put("c", n(0), v("x")), retRef("c")));
        assertSummary(c, "p.A#freshWrite([I)[I", List.of("a"), List.of());
    }

    @Test
    void aWriteInTheStateBottomIsNoWrite() {
        // r = null; r[0]...: the nonnull ends the path; the write after it is in no execution
        Checked c = T.check(m("dead").p("a", "[I").p("b", "[I").local("r", "[I")
                .body(setNull("r", "[I"), nonnull("r"), put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#dead([I[I)V", List.of(), List.of());
    }

    @Test
    void aReadInTheStateBottomIsNoRead() {
        Checked c = T.check(m("deadRead").p("a", "[I").ret("I").local("r", "[I").local("x", "I")
                .body(setNull("r", "[I"), nonnull("r"), get("x", "a", n(0)), ret(v("x"))));
        assertSummary(c, "p.A#deadRead([I)I", List.of(), List.of());
    }

    @Test
    void aLoopThatHoldsAWriteAfterABreakIsJudgedOnlyWhereItIsReached() {
        Checked c = T.check(m("afterBreak").p("a", "[I").p("b", "[I")
                .body(T.block(0, T.loop(1, T.brk(0))), put("b", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#afterBreak([I[I)V", List.of("b"), List.of("b"));
    }

    // ---- returns ---------------------------------------------------------------------------------------------------------------------

    @Test
    void theKindOfTheResult() {
        Checked c = T.check(m("v").p("a", "[I").body(retVoid()), m("i").p("a", "[I").ret("I").body(ret(n(0))), m("j").ret("J").body(ret(conv(ConvOp.i2l, n(0)))),
                m("z").ret("Z").body(ret(conv(ConvOp.toBool, n(1)))), m("f").ret("[I").local("t", "[I").body(newArr("t", "[I", n(1)), retRef("t")));
        assertEquals("void", T.accepted(c, "p.A#v([I)V").returns().kind());
        assertEquals("value", T.accepted(c, "p.A#i([I)I").returns().kind());
        assertEquals("value", T.accepted(c, "p.A#j()J").returns().kind());
        assertEquals("value", T.accepted(c, "p.A#z()Z").returns().kind());
        assertEquals("fresh", T.accepted(c, "p.A#f()[I").returns().kind());
    }

    @Test
    void updatedIsWritesAndNotReads() {
        Checked c = T.check(m("upd").p("a", "[I").p("b", "[I").ret("I").local("x", "I").body(get("x", "a", n(0)), put("b", n(0), v("x")), ret(v("x"))));
        Manifest.Accepted e = T.accepted(c, "p.A#upd([I[I)I");
        assertEquals(List.of("a", "b"), e.reads());
        assertEquals(List.of("b"), e.writes());
        assertEquals(List.of("b"), e.returns().updated());
    }

    // ---- assumes ---------------------------------------------------------------------------------------------------------------------

    @Test
    void assumesAreInTheOrderOfSection8() {
        // parameters a [I, x I, b [I, h C, c [[I, z Z, w J, s S, y B
        Checked c = T.check(m("all").p("a", "[I").p("x", "I").p("b", "[I").p("h", "C").p("c", "[[I").p("z", "Z").p("w", "J").p("s", "S").p("y", "B").body(retVoid()));
        assertEquals(List.of("nonnull(a)", "nonnull(b)", "nonnull(c)", "unshared(a)", "unshared(b)", "unshared(c)", "disjoint(a, b)", "disjoint(a, c)",
                "disjoint(b, c)", "in_range(h)", "in_range(z)", "in_range(s)", "in_range(y)", "clinit_ok", "no_stack_overflow", "no_oom"),
                T.accepted(c, "p.A#all([II[IC[[IZJSB)V").assumes());
    }

    @Test
    void aMethodWithNoReferenceParameterHasTheThreeAlwaysWords() {
        Checked c = T.check(m("none").p("x", "I").p("w", "J").ret("I").body(ret(v("x"))));
        assertEquals(List.of("clinit_ok", "no_stack_overflow", "no_oom"), T.accepted(c, "p.A#none(IJ)I").assumes());
        assertEquals(List.of(), T.accepted(c, "p.A#none(IJ)I").externals());
    }

    @Test
    void oneReferenceParameterHasNoDisjointWord() {
        Checked c = T.check(m("one").p("a", "[I").body(retVoid()));
        assertEquals(List.of("nonnull(a)", "unshared(a)", "clinit_ok", "no_stack_overflow", "no_oom"), T.accepted(c, "p.A#one([I)V").assumes());
    }

    @Test
    void fourReferenceParametersHaveSixPairsInLexicographicOrder() {
        Checked c = T.check(m("four").p("a", "[I").p("b", "[I").p("c", "[I").p("d", "[I").body(retVoid()));
        List<String> as = T.accepted(c, "p.A#four([I[I[I[I)V").assumes();
        assertEquals(List.of("disjoint(a, b)", "disjoint(a, c)", "disjoint(a, d)", "disjoint(b, c)", "disjoint(b, d)", "disjoint(c, d)"), as.subList(8, 14));
    }

    // ---- hazards ---------------------------------------------------------------------------------------------------------------------

    private static List<String> hazards(T.M mm, String id) {
        return T.accepted(T.check(mm), id).hazards();
    }

    @Test
    void aMethodWithNoHazardHasNone() {
        assertEquals(List.of(), hazards(m("plain").p("x", "I").ret("I").body(ret(add(v("x"), n(1)))), "p.A#plain(I)I"));
    }

    @Test
    void everyShiftIsTheHazardShift() {
        for (BinOp op : new BinOp[] {BinOp.ishl, BinOp.ishr, BinOp.iushr}) {
            assertEquals(List.of("shift"), hazards(m("s").p("x", "I").ret("I").body(ret(bin(op, v("x"), n(3)))), "p.A#s(I)I"), op.name());
        }
        for (BinOp op : new BinOp[] {BinOp.lshl, BinOp.lshr, BinOp.lushr}) {
            assertEquals(List.of("shift", "narrowing"),
                    hazards(m("s").p("w", "J").ret("I").body(ret(conv(ConvOp.l2i, bin(op, v("w"), n(3))))), "p.A#s(J)I"), op.name());
        }
    }

    @Test
    void aDivisionAndItsCheckAreTheHazardDivision() {
        assertEquals(List.of("division"), hazards(m("d").p("x", "I").p("y", "I").ret("I").body(divCheck(v("y")), ret(bin(BinOp.idiv, v("x"), v("y")))), "p.A#d(II)I"));
        assertEquals(List.of("division"), hazards(m("r").p("x", "I").p("y", "I").ret("I").body(divCheck(v("y")), ret(bin(BinOp.irem, v("x"), v("y")))), "p.A#r(II)I"));
        assertEquals(List.of("division"), hazards(m("ld").p("x", "J").p("y", "J").ret("J").body(divCheck(v("y")), ret(bin(BinOp.ldiv, v("x"), v("y")))), "p.A#ld(JJ)J"));
        assertEquals(List.of("division"), hazards(m("lr").p("x", "J").p("y", "J").ret("J").body(divCheck(v("y")), ret(bin(BinOp.lrem, v("x"), v("y")))), "p.A#lr(JJ)J"));
        assertEquals(List.of("division"), hazards(m("chk").p("y", "I").ret("I").body(divCheck(v("y")), ret(n(0))), "p.A#chk(I)I"));
    }

    @Test
    void everyNarrowingConversionIsTheHazardNarrowing() {
        for (ConvOp op : new ConvOp[] {ConvOp.i2b, ConvOp.i2s, ConvOp.i2c}) {
            assertEquals(List.of("narrowing"), hazards(m("c").p("x", "I").ret("I").body(ret(conv(op, v("x")))), "p.A#c(I)I"), op.name());
        }
        assertEquals(List.of("narrowing"), hazards(m("l").p("w", "J").ret("I").body(ret(conv(ConvOp.l2i, v("w")))), "p.A#l(J)I"));
        assertEquals(List.of("narrowing"), hazards(m("tb").p("x", "I").ret("B").body(ret(conv(ConvOp.toByte, v("x")))), "p.A#tb(I)B"));
        assertEquals(List.of("narrowing"), hazards(m("ts").p("x", "I").ret("S").body(ret(conv(ConvOp.toShort, v("x")))), "p.A#ts(I)S"));
        assertEquals(List.of("narrowing"), hazards(m("tc").p("x", "I").ret("C").body(ret(conv(ConvOp.toChar, v("x")))), "p.A#tc(I)C"));
        // a widening and the boundary conversions of a parameter are not
        assertEquals(List.of(), hazards(m("wide").p("x", "I").ret("J").body(ret(conv(ConvOp.i2l, v("x")))), "p.A#wide(I)J"));
        assertEquals(List.of(), hazards(m("bool").p("z", "Z").ret("I").body(ret(v("z_c"))), "p.A#bool(Z)I"));
    }

    @Test
    void aReadOrWriteOfAnElementOfANarrowArrayIsTheHazardNarrowArray() {
        for (String t : new String[] {"[Z", "[B", "[S", "[C"}) {
            assertEquals(List.of("narrow-array"), hazards(m("rd").p("a", t).ret("I").local("x", "I").body(get("x", "a", n(0)), ret(v("x"))), "p.A#rd(" + t + ")I"), t);
            assertEquals(List.of("narrow-array"), hazards(m("wr").p("a", t).body(put("a", n(0), n(1)), retVoid()), "p.A#wr(" + t + ")V"), t);
        }
        for (String t : new String[] {"[I", "[J"}) {
            assertEquals(List.of(), hazards(m("rd").p("a", t).ret("I").local("x", t.equals("[J") ? "J" : "I").body(get("x", "a", n(0)), ret(n(0))), "p.A#rd(" + t + ")I"), t);
        }
    }

    @Test
    void aRowOfANarrowArrayIsNoNarrowElementButItsLeafIs() {
        // t1 = z[0] (a row of a [[B: the read of an element of type [B); t1[0] is an element of type B
        T.M row = m("row").p("z", "[[B").local("t1", "[B").body(get("t1", "z", n(0)), retVoid());
        assertEquals(List.of(), hazards(row, "p.A#row([[B)V"));
        T.M leaf = m("leaf").p("z", "[[B").ret("I").local("t1", "[B").local("x", "I").body(get("t1", "z", n(0)), get("x", "t1", n(0)), ret(v("x")));
        assertEquals(List.of("narrow-array"), hazards(leaf, "p.A#leaf([[B)I"));
    }

    @Test
    void hazardsAreInTheOrderOfSection8WhateverTheOrderInTheText() {
        T.M mm = m("mix").p("a", "[B").p("x", "I").p("w", "J").ret("I").local("t", "I")
                .body(get("t", "a", n(0)), set("t", conv(ConvOp.i2b, bin(BinOp.ishl, v("t"), v("x")))), divCheck(v("x")), ret(bin(BinOp.idiv, v("t"), v("x"))));
        assertEquals(List.of("shift", "division", "narrowing", "narrow-array"), hazards(mm, "p.A#mix([BIJ)I"));
    }

    @Test
    void hazardsAreReadFromTheIrWhateverTheStateAtTheStatement() {
        // after a certain NullPointerException, and in an outline
        T.M mm = m("deadHazards").p("x", "I").ret("I").local("r", "[B").local("t", "I")
                .body(setNull("r", "[B"), nonnull("r"), set("t", bin(BinOp.ishl, v("x"), n(1))), T.outlined(0), ret(v("t")))
                .outline(0, get("t", "r", n(0)), set("t", conv(ConvOp.i2b, v("t"))), divCheck(v("x")));
        assertEquals(List.of("shift", "division", "narrowing", "narrow-array"), hazards(mm, "p.A#deadHazards(I)I"));
    }

    @Test
    void anExpressionWithAnAlenAndAnAndHasNoHazard() {
        assertEquals(List.of(), hazards(m("alenAnd").p("a", "[I").ret("I").body(nonnull("a"), ret(and(len("a"), n(1)))), "p.A#alenAnd([I)I"));
    }

    @Test
    void aRejectedMethodHasNoSummaryAtAll() {
        Checked c = T.check(m("bad").p("m", "[[I").p("b", "[I").body(T.at(2, putRow("m", n(0), "b")), retVoid()));
        assertRejected(c, "p.A#bad([[I[I)V", "ALIAS_STORE@2");
        assertEquals(java.util.Optional.empty(), c.accepted("p.A#bad([[I[I)V"));
    }
}
