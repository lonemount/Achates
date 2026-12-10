package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Documents with hand-set flags: KN4's refinement, boundary, universal writes and allocation event. */
@Tag("fast")
class NullableTest {
    private static Ir.Lifted kotlin(T.M builder, boolean ret, String... nullable) {
        Ir.Lifted m = builder.build();
        Set<String> names = Set.of(nullable);
        return new Ir.Lifted(m.id(), Ir.Compiler.kotlinc,
                m.params().stream().map(p -> new Ir.Param(p.name(), p.type(), names.contains(p.name()), false)).toList(),
                new Ir.Ret(m.ret().type(), ret, false), m.locals(), m.code(), m.outlines());
    }

    private static Checked check(List<Ir.ClassRecord> classes, Ir.Lifted... methods) {
        return T.check(new Ir.Document(Arrays.stream(methods).sorted(Comparator.comparing(Ir.Method::id)).map(m -> (Ir.Method) m).toList(), classes));
    }

    private static final Ir.ClassRecord BOX = finalCls("p.Box", new Ir.FieldRecord("v", "[I", false, true, false));

    private static List<Bound> uses(Checked checked, Ir.Lifted method, String local) {
        return checked.resolutions().get(method.id()).statements().values().stream()
                .flatMap(f -> f.use(local).stream()).toList();
    }

    @Test void parameterCopyRefinesAndStillListsItsAssumption() {
        Ir.Lifted f = kotlin(m("copy").p("a", "[I").ret("I").local("b", "[I")
                .body(copy("b", "a"), iff(isNull("a"), List.of(ret(n(-1)))), nonnull("b"), ret(len("b"))), false, "a");
        Checked c = check(List.of(), f);
        assertSummary(c, f.id(), List.of("a"), List.of());
        assertTrue(T.accepted(c, f.id()).assumes().contains("nonnull(a)"));
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of())), uses(c, f, "b").getFirst());
        assertTrue(uses(c, f, "a").getFirst() instanceof Bound.Maybe);
    }

    @Test void aliasKDoesNotRefineSeparateGroupsWithEqualPaths() {
        Ir.Lifted f = kotlin(m("aliasK").p("a", "[I").p("c", "I").ret("I").local("x", "[I").local("y", "[I")
                .body(iff(ne(v("c"), n(0)), seq(copy("x", "a"), setNull("y", "[I")), seq(setNull("x", "[I"), copy("y", "a"))),
                        iff(isNull("x"), List.of(ret(n(0)))), nonnull("y"), ret(len("y"))), false, "a");
        Checked c = check(List.of(), f);
        assertAccepted(c, f.id());
        assertTrue(uses(c, f, "y").getFirst() instanceof Bound.Maybe);
    }

    @Test void nullableReturnAndCallReadTheSameSlotFlag() {
        Ir.Lifted mk = kotlin(m("mk").p("n", "I").ret("[I").local("r", "[I")
                .body(setNull("r", "[I"), iff(ne(v("n"), n(0)), newArr("r", "[I", n(1))), retRef("r")), true);
        Ir.Lifted outer = kotlin(m("outer").p("n", "I").ret("[I").local("r", "[I")
                .body(setCall("r", mk.id(), v("n")), retRef("r")), false);
        Ir.Lifted checked = kotlin(m("checked").p("n", "I").ret("I").local("r", "[I")
                .body(setCall("r", mk.id(), v("n")), nonnull("r"), ret(len("r"))), false);
        Checked c = check(List.of(), mk, outer, checked);
        assertAccepted(c, mk.id());
        assertRejected(c, outer.id(), "NULL_ELEMENTS");
        assertAccepted(c, checked.id());
        assertTrue(uses(c, checked, "r").getFirst() instanceof Bound.Maybe);
        Ir.Lifted alias = kotlin(m("alias").p("a", "[I").ret("[I").body(retRef("a")), true, "a");
        assertRejected(check(List.of(), alias), alias.id(), "ALIAS_RETURN");
    }

    @Test void nullableCallAcceptsNullAndMaybeButStillChecksAliasing() {
        Ir.Lifted sink = kotlin(m("sink").p("a", "[I").body(iff(isNull("a"), List.of(retVoid())), put("a", n(0), n(7)), retVoid()), false, "a");
        Ir.Lifted caller = kotlin(m("caller").p("a", "[I").body(callStmt(sink.id(), nul("[I")), callStmt(sink.id(), v("a")), retVoid()), false, "a");
        Checked c = check(List.of(), sink, caller);
        assertSummary(c, caller.id(), List.of("a"), List.of("a"));
        Ir.Lifted nonnull = kotlin(m("nonnull").p("a", "[I").body(retVoid()), false);
        Ir.Lifted refused = kotlin(m("refused").p("a", "[I").body(callStmt(nonnull.id(), v("a")), retVoid()), false, "a");
        assertRejected(check(List.of(), nonnull, refused), refused.id(), "NULL_ELEMENTS");
    }

    private static Ir.Lifted clear() {
        return kotlin(inst("p.Box", "clearV").body(putF("this", "p.Box", "v", nul("[I")), retVoid()), false);
    }

    @Test void nullStoreAndCalleeNullWriteInvalidateOldReads() {
        Ir.Lifted clear = clear();
        for (boolean call : List.of(false, true)) {
            Ir.Lifted f = kotlin(inst("p.Box", call ? "clearThenUse" : "nullStore").ret("I").local("t", "[I")
                    .body(getF("t", "this", "p.Box", "v"), nonnull("t"),
                            call ? instanceCall(clear.id(), Ir.Dispatch.exact, v("this")) : putF("this", "p.Box", "v", nul("[I")),
                            at(9, nonnull("t")), at(9, ret(len("t")))), false);
            Checked c = check(List.of(BOX), clear, f);
            assertSummary(c, clear.id(), List.of(), List.of("this"));
            assertRejected(c, f.id(), "AMBIGUOUS_PATH@9");
        }
    }

    @Test void rereadsMakeNewGroupsAndRefinedSlotOutlivesItsLocals() {
        Ir.Lifted clear = clear();
        Ir.Lifted reread = kotlin(inst("p.Box", "nullStoreReread").ret("I").local("t", "[I").local("u", "[I")
                .body(getF("t", "this", "p.Box", "v"), nonnull("t"), instanceCall(clear.id(), Ir.Dispatch.exact, v("this")),
                        getF("u", "this", "p.Box", "v"), iff(isNull("u"), List.of(ret(n(-5)))), nonnull("u"), ret(len("u"))), false);
        Ir.Lifted twice = kotlin(inst("p.Box", "twice").ret("I").local("t", "[I").local("u", "[I")
                .body(getF("t", "this", "p.Box", "v"), nonnull("t"), setNull("t", "[I"),
                        getF("u", "this", "p.Box", "v"), nonnull("u"), ret(len("u"))), false);
        Checked c = check(List.of(BOX), clear, reread, twice);
        assertAccepted(c, reread.id());
        assertTrue(uses(c, reread, "u").getFirst() instanceof Bound.Maybe);
        assertAccepted(c, twice.id());
        assertTrue(uses(c, twice, "u").getFirst() instanceof Bound.Ref);
    }

    @Test void nullableConstructorFieldNeedsNoDefiniteAssignmentAndNullMoveIsWritten() {
        Ir.Lifted ctor = kotlin(ctor("p.Box").body(retVoid()), false);
        Ir.Lifted move = kotlin(inst("p.Box", "move").p("n", "I").local("r", "[I")
                .body(setNull("r", "[I"), iff(ne(v("n"), n(0)), newArr("r", "[I", n(1))),
                        putF("this", "p.Box", "v", v("r")), nonnull("r"), retVoid()), false);
        Checked c = check(List.of(BOX), ctor, move);
        assertAccepted(c, ctor.id());
        assertSummary(c, move.id(), List.of(), List.of("this"));
        assertTrue(uses(c, move, "r").getLast() instanceof Bound.Maybe m && m.path().parts().equals(List.of(PathStep.field("v"))));
    }

    @Test void storeBackClassifiesBeforeWritingAndStillInvalidatesLaterUses() {
        Ir.Lifted f = kotlin(inst("p.Box", "storeBack").ret("I").local("t", "[I")
                .body(getF("t", "this", "p.Box", "v"), nonnull("t"),
                        at(5, putF("this", "p.Box", "v", v("t"))), at(6, nonnull("t")), at(6, ret(len("t")))), false);
        assertRejected(check(List.of(BOX), f), f.id(), "ALIAS_STORE@5", "AMBIGUOUS_PATH@6");
    }

    @Test void maybeArgumentsStillParticipateInIndependence() {
        Ir.Lifted both = kotlin(m("both").p("a", "[I").p("b", "[I").ret("I")
                .body(nonnull("a"), put("a", n(0), n(1)), nonnull("b"), ret(len("b"))), false, "a", "b");
        Ir.Lifted caller = kotlin(m("overlap").p("a", "[I").ret("I").local("r", "I")
                .body(setCall("r", both.id(), v("a"), v("a")), ret(v("r"))), false, "a");
        assertRejected(check(List.of(), both, caller), caller.id(), "ALIAS_ARGS");
    }

    @Test void prevCannotNameAnEarlierAllocationAsThisIterationsObject() {
        Ir.Lifted f = kotlin(m("prev").p("n", "I").ret("I").local("t", "[I").local("prev", "[I")
                .body(setNull("t", "[I"), loop(0, copy("prev", "t"), newArr("t", "[I", n(1)),
                        at(8, iff(notNull("prev"), seq(nonnull("prev"), ret(len("prev"))))),
                        iff(T.eq(v("n"), n(0)), List.of(brk(0))), set("n", sub(v("n"), n(1))), cont(0)), ret(n(0))), false);
        Checked c = check(List.of(), f);
        assertTrue(T.reasons(c, f.id()).contains("AMBIGUOUS_PATH@8"), T.reasons(c, f.id()).toString());
    }
}
