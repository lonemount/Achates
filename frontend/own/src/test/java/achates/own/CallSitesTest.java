package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Hand-written IR for docs/ownership.md 5.1: uses, independence, effects and fresh results. */
@Tag("fast")
class CallSitesTest {
    private static T.M copy() {
        return g("copy").p("a", "[I").p("b", "[I").local("x", "I")
                .body(get("x", "b", n(0)), put("a", n(0), v("x")), retVoid());
    }

    private static T.M readBoth() {
        return g("readBoth").p("a", "[I").p("b", "[I").ret("I").local("x", "I").local("y", "I")
                .body(get("x", "a", n(0)), get("y", "b", n(0)), ret(add(v("x"), v("y"))));
    }

    @Test
    void sameArgumentIsRejectedForAWriteAndAcceptedForReadsOnly() {
        T.M copy = copy();
        T.M read = readBoth();
        T.M bad = g("sameWrite").p("a", "[I").body(at(17, callStmt(copy.id(), v("a"), v("a"))), retVoid());
        T.M good = g("sameRead").p("a", "[I").ret("I").local("x", "I")
                .body(setCall("x", read.id(), v("a"), v("a")), ret(v("x")));
        Checked c = check(copy, read, bad, good);
        assertRejected(c, bad.id(), "ALIAS_ARGS@17");
        assertEquals(List.of("a"), accepted(c, good.id()).reads());
        assertEquals(List.of(), accepted(c, good.id()).writes());
    }

    @Test
    void twoConstantRowsAreDifferentAndTwoSymbolicRowsMayBeTheSame() {
        T.M copy = copy();
        T.M different = g("different").p("m", "[[I").local("a", "[I").local("b", "[I")
                .body(get("a", "m", n(0)), get("b", "m", n(1)), callStmt(copy.id(), v("a"), v("b")), retVoid());
        T.M symbolic = g("symbolic").p("m", "[[I").p("i", "I").p("j", "I").local("a", "[I").local("b", "[I")
                .body(get("a", "m", v("i")), get("b", "m", v("j")), at(20, callStmt(copy.id(), v("a"), v("b"))), retVoid());
        Checked c = check(copy, different, symbolic);
        assertEquals(List.of("m"), accepted(c, different.id()).writes());
        assertRejected(c, symbolic.id(), "ALIAS_ARGS@20");
    }

    @Test
    void disjointFieldEffectsAreAllowedButTwoOverlappingWritebacksAreNot() {
        T.M writeX = g("writeX").p("b", Cls.BOX_T).p("a", "[I").local("x", "I")
                .body(get("x", "a", n(0)), putF("b", "p.Box", "x", v("x")), retVoid());
        T.M both = g("writeBoth").p("b", Cls.BOX_T).p("a", "[I")
                .body(putF("b", "p.Box", "x", n(1)), put("a", n(0), n(2)), retVoid());
        T.M good = g("interior").p("b", Cls.BOX_T).local("w", "[I")
                .body(getF("w", "b", "p.Box", "w"), callStmt(writeX.id(), v("b"), v("w")), retVoid());
        T.M bad = g("interiorBoth").p("b", Cls.BOX_T).local("w", "[I")
                .body(getF("w", "b", "p.Box", "w"), at(9, callStmt(both.id(), v("b"), v("w"))), retVoid());
        Checked c = check(Cls.ALL, writeX, both, good, bad);
        assertEquals(List.of("b"), accepted(c, good.id()).writes());
        assertRejected(c, bad.id(), "ALIAS_ARGS@9");
    }

    @Test
    void replacingARowEndsEveryBindingThatGoesThroughItsWildcardSlot() {
        T.M replace = g("replace").p("m", "[[I").local("t", "[I")
                .body(newArr("t", "[I", n(2)), putRow("m", n(0), "t"), retVoid());
        T.M caller = g("oldRow").p("m", "[[I").local("old", "[I")
                .body(get("old", "m", n(1)), callStmt(replace.id(), v("m")), at(31, put("old", n(0), n(1))), retVoid());
        // Even m[1] is killed: the summary abstracts the callee's m[0] to m[*].
        assertRejected(check(replace, caller), caller.id(), "AMBIGUOUS_PATH@31");
    }

    @Test
    void replacingAFieldKeepsTheRootAndAnUnrelatedFieldBinding() {
        T.M replace = g("replaceField").p("c", Cls.CELL_T).local("m", "[[I")
                .body(newArrN("m", "[[I", n(1), n(2)), putF("c", "p.Cell", "m", v("m")), retVoid());
        T.M caller = g("oldField").p("c", Cls.CELL_T).local("m", "[[I").local("b", Cls.BOX_T)
                .body(getF("m", "c", "p.Cell", "m"), getF("b", "c", "p.Cell", "b"), callStmt(replace.id(), v("c")),
                        putF("b", "p.Box", "x", n(3)), at(45, nonnull("m"), set("len", new Ir.Alen(new Ir.LocalPlace("m")))), retVoid())
                .local("len", "I");
        assertRejected(check(Cls.ALL, replace, caller), caller.id(), "AMBIGUOUS_PATH@45");
    }

    @Test
    void effectsUseAllArgumentPathsFromBeforeTheCall() {
        T.M both = g("replaceAndWrite").p("b", Cls.BOX_T).p("a", "[I").local("t", "[I")
                .body(newArr("t", "[I", n(1)), putF("b", "p.Box", "w", v("t")), put("a", n(0), n(3)), retVoid());
        T.M caller = g("twoEffects").p("b", Cls.BOX_T).local("w", "[I")
                .body(getF("w", "b", "p.Box", "w"), at(7, callStmt(both.id(), v("b"), v("w"))), retVoid());
        assertRejected(check(Cls.ALL, both, caller), caller.id(), "ALIAS_ARGS@7");
        // The module analysis still records both effects after reporting; the first kill must not erase the second argument's path.
        Ir.Lifted b = both.build();
        Ir.Lifted m = caller.build();
        TypeClasses classes = new TypeClasses(Cls.ALL);
        var types = Scan.typesOf(b);
        var j = MethodAnalysis.judge(b, types, Scan.of(b, types, classes).allocations, classes);
        types = Scan.typesOf(m);
        var result = MethodAnalysis.judge(m, types, Scan.of(m, types, classes).allocations, classes,
                java.util.Map.of(b.id(), b), java.util.Map.of(b.id(), Summary.EMPTY.union(j)), new MethodAnalysis.Budget(100), 100);
        assertEquals(List.of("P0.w", "P0.w[*]"), result.writeShapes().stream().map(Object::toString).toList());
    }

    @Test
    void referenceResultMakesANewAllocationRootThatCanBeMoved() {
        T.M mk = g("mk").p("n", "I").ret("[I").local("t", "[I").body(newArr("t", "[I", v("n")), ret(v("t")));
        T.M use = g("useMk").p("m", "[[I").local("t", "[I")
                .body(setCall("t", mk.id(), n(2)), putRow("m", n(0), "t"), put("t", n(0), n(8)), retVoid());
        Checked c = check(mk, use);
        assertEquals("fresh", accepted(c, mk.id()).returns().kind());
        assertEquals(List.of("m"), accepted(c, use.id()).writes());
        StatementFacts call = c.resolutions().get(use.id()).statements().get(StmtAddr.list(-1).at(0));
        assertEquals(Optional.of(Root.alloc(0)), call.allocates());
    }

    @Test
    void droppedReferenceResultsConsumeNumbersEvenInUnreachableCode() {
        T.M arr = g("mkArray").ret("[I").local("a", "[I").body(newArr("a", "[I", n(1)), ret(v("a")));
        String objectType = desc("p.K");
        var classes = List.of(finalCls("p.K"));
        T.M obj = g("mkObject").ret(objectType).local("b", objectType).body(newObj("b", "p.K"), ret(v("b")));
        T.M scalar = g("scalar").ret("I").body(ret(n(0)));
        T.M use = g("dropResults").ret("[I").local("a", "[I").local("z", objectType).body(
                callStmt(arr.id()), callStmt(obj.id()), callStmt(scalar.id()),
                newArr("a", "[I", n(2)), setNull("z", objectType), nonnull("z"),
                callStmt(obj.id()), newArr("a", "[I", n(3)), ret(v("a")));
        Checked c = check(classes, arr, obj, scalar, use);
        assertTrue(c.accepted(use.id()).isPresent());
        var m = use.build();
        var scan = Scan.of(m, Scan.typesOf(m), new TypeClasses(classes));
        StmtAddr body = StmtAddr.list(-1);
        // newArr expands to check.new_size then assign; nonnull(z) makes the final call/allocation unreachable.
        assertEquals(java.util.Map.of(body.at(0), 0, body.at(1), 1, body.at(4), 2, body.at(7), 3, body.at(9), 4), scan.allocations);
        var resolution = c.resolutions().get(use.id());
        assertEquals(Optional.of(Root.alloc(2)), resolution.at(body.at(4)).orElseThrow().allocates());
        assertTrue(resolution.at(body.at(7)).isEmpty());
        assertTrue(resolution.at(body.at(9)).isEmpty());
    }

    @Test
    void aNullArgumentAndAMaybeNullArgumentAreRejectedAtTheCall() {
        T.M fill = g("fill").p("a", "[I").body(put("a", n(0), n(1)), retVoid());
        T.M literal = g("literal").body(at(3, callStmt(fill.id(), nul("[I"))), retVoid());
        T.M maybe = g("maybe").p("flag", "I").p("a", "[I").local("t", "[I")
                .body(setNull("t", "[I"), iff(eq(v("flag"), n(0)), List.of(set("t", v("a")))), at(4, callStmt(fill.id(), v("t"))), retVoid());
        Checked c = check(fill, literal, maybe);
        assertRejected(c, literal.id(), "NULL_ELEMENTS@3");
        assertRejected(c, maybe.id(), "NULL_ELEMENTS@4");
    }
}
