package achates.own;

import static achates.own.T.assertRejected;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.copy;
import static achates.own.T.get;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.v;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Rule {@code params-borrowed} (docs/ownership.md section 6; examples 1 and 2 of section 11): a parameter's arrays, and the rows below them, are read
 * and written in place through the parameter or any local bound to it; a reference rooted at a parameter is never stored into a slot or returned.
 */
@Tag("fast")
class ParamsBorrowedTest {
    // ---- accepts (example 1) -----------------------------------------------------------------------------------------------

    @Test
    void writeInPlace() {
        Checked c = T.check(m("inPlace").p("a", "[I").p("i", "I").p("x", "I").body(put("a", v("i"), v("x")), retVoid()));
        assertSummary(c, "p.A#inPlace([III)V", List.of("a"), List.of("a"));
    }

    @Test
    void writeThroughAReborrow() {
        // int[] t = a; t[0] = 1;  t is Ref((P(0))), so the write is a write of a.
        Checked c = T.check(m("reborrow").p("a", "[I").local("t", "[I").body(copy("t", "a"), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#reborrow([I)V", List.of("a"), List.of("a"));
    }

    @Test
    void writeANestedRow() {
        // t1 = m[i]; t1[j] = x;  t1 is Ref((P(0), i)); the write of t1's element is a write of m.
        Checked c = T.check(m("rowWrite").p("m", "[[I").p("i", "I").p("j", "I").p("x", "I").local("t1", "[I")
                .body(get("t1", "m", v("i")), put("t1", v("j"), v("x")), retVoid()));
        assertSummary(c, "p.A#rowWrite([[IIII)V", List.of("m"), List.of("m"));
        Manifest.Accepted e = T.accepted(c, "p.A#rowWrite([[IIII)V");
        assertEquals(List.of("nonnull(m)", "unshared(m)", "clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
        assertEquals("void", e.returns().kind());
    }

    @Test
    void scalarElementsMoveNoReference() {
        // t[i] = t[j]
        Checked c = T.check(m("tab").p("t", "[I").p("i", "I").p("j", "I").local("x", "I")
                .body(get("x", "t", v("j")), put("t", v("i"), v("x")), retVoid()));
        assertSummary(c, "p.A#tab([III)V", List.of("t"), List.of("t"));
    }

    @Test
    void readOnlyParameterIsNotWritten() {
        Checked c = T.check(m("first").p("a", "[I").ret("I").local("x", "I").body(get("x", "a", n(0)), T.ret(v("x"))));
        assertSummary(c, "p.A#first([I)I", List.of("a"), List.of());
    }

    @Test
    void parameterReboundToAnotherParameterWritesTheOneItNamesAtTheWrite() {
        // a = b; a[0] = 1;  the local a now holds b's array: the write is a write of b, and the root of a is untouched.
        Checked c = T.check(m("rebind").p("a", "[I").p("b", "[I").body(copy("a", "b"), put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#rebind([I[I)V", List.of("b"), List.of("b"));
    }

    // ---- rejects (example 2) -------------------------------------------------------------------------------------------------

    @Test
    void rowStoredOverAnotherRowOfTheSameParameter() {
        // m[0] = m[1]: t1 = m[1] is Ref((P(0), 1)), not a fresh root.
        Checked c = T.check(m("rowAlias").p("m", "[[I").local("t1", "[I")
                .body(get("t1", "m", n(1)), at(7, putRow("m", n(0), "t1")), retVoid()));
        assertRejected(c, "p.A#rowAlias([[I)V", "ALIAS_STORE@7");
    }

    @Test
    void parameterStoredIntoARow() {
        Checked c = T.check(m("storeParam").p("m", "[[I").p("a", "[I").body(at(3, putRow("m", n(0), "a")), retVoid()));
        assertRejected(c, "p.A#storeParam([[I[I)V", "ALIAS_STORE@3");
    }

    @Test
    void parameterReturned() {
        Checked c = T.check(m("retParam").p("a", "[I").ret("[I").body(at(4, retRef("a"))));
        assertRejected(c, "p.A#retParam([I)[I", "ALIAS_RETURN@4");
    }

    @Test
    void rowOfParameterReturned() {
        Checked c = T.check(m("retRow").p("m", "[[I").ret("[I").local("t1", "[I").body(get("t1", "m", n(0)), at(5, retRef("t1"))));
        assertRejected(c, "p.A#retRow([[I)[I", "ALIAS_RETURN@5");
    }

    @Test
    void swapOfRowsIsRejectedAtBothStores() {
        // int[] t = m[0]; m[0] = m[1]; m[1] = t;
        Checked c = T.check(m("swapRows").p("m", "[[I").local("t", "[I").local("u", "[I")
                .body(get("t", "m", n(0)), get("u", "m", n(1)), at(6, putRow("m", n(0), "u")), at(7, putRow("m", n(1), "t")), retVoid()));
        assertRejected(c, "p.A#swapRows([[I)V", "ALIAS_STORE@6", "AMBIGUOUS_PATH@7");
    }

    @Test
    void parameterReturnedThroughALocalCopy() {
        Checked c = T.check(m("retCopy").p("a", "[I").ret("[I").local("t", "[I").body(copy("t", "a"), at(5, retRef("t"))));
        assertRejected(c, "p.A#retCopy([I)[I", "ALIAS_RETURN@5");
    }

    @Test
    void rowOfParameterStoredIntoAnotherParametersRow() {
        // n[0] = m[0]: the row of m would be in two trees.
        Checked c = T.check(m("cross").p("m", "[[I").p("n", "[[I").local("t", "[I")
                .body(get("t", "m", n(0)), at(8, putRow("n", n(0), "t")), retVoid()));
        assertRejected(c, "p.A#cross([[I[[I)V", "ALIAS_STORE@8");
    }

    @Test
    void sameArrayStoredIntoItsOwnSlotIsStillRejected() {
        // m[0] = m[0] shares nothing, and the rule is on the path, not on what a run does (section 6).
        Checked c = T.check(m("self").p("m", "[[I").local("t", "[I").body(get("t", "m", n(0)), at(6, putRow("m", n(0), "t")), retVoid()));
        assertRejected(c, "p.A#self([[I)V", "ALIAS_STORE@6");
    }

    @Test
    void aReturnedRowOfAThreeDimensionalParameterIsRejected() {
        Checked c = T.check(m("retDeep").p("z", "[[[I").ret("[[I").local("t", "[[I").body(get("t", "z", n(0)), at(5, retRef("t"))));
        assertRejected(c, "p.A#retDeep([[[I)[[I", "ALIAS_RETURN@5");
    }
}
