package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;
import achates.ir.Ir;
import achates.ir.JdkModels;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Frozen roots, escaping paths and whole call closures, on hand-written validated IR (ownership section 6). */
@Tag("fast")
class StaticConstantsTest {
    private static final Ir.FieldKey TABLE = new Ir.FieldKey("p.Tables", "T", Ir.Type.valueOf("[[I"));
    private static final Ir.FieldKey SCALAR = new Ir.FieldKey("p.Tables", "N", Ir.Type.I);

    static Ir.Code table(String local) { return set(local, new Ir.Load(new Ir.StaticPlace(TABLE))); }
    static Ir.Code scalar(String local) { return set(local, new Ir.Load(new Ir.StaticPlace(SCALAR))); }
    static Ir.Constant tableConstant() {
        return new Ir.ArrayConstant(TABLE, 1, List.of(
            new Ir.ConstantArray(0, (Ir.ArrayType) Ir.Type.valueOf("[I"), List.of(new Ir.ScalarElement("4"))),
            new Ir.ConstantArray(1, (Ir.ArrayType) TABLE.type(), List.of(new Ir.ArrayElement(0)))));
    }
    static Checked checkConstants(boolean scalar, T.M... methods) throws Exception {
        Ir.Document d = T.doc(methods);
        List<Ir.Constant> cs = new ArrayList<>();
        if (scalar) { cs.add(new Ir.ScalarConstant(SCALAR, "7")); }
        cs.add(tableConstant());
        return OwnChecker.check(new Ir.Document(d.methods(), d.classes(), cs));
    }

    @Test void readOnlyRowsRetainFrozenRootsAndHaveNoParameterEffects() throws Exception {
        T.M m = g("read").ret("I").local("t", "[[I").local("r", "[I").local("alias", "[I").local("x", "I")
            .body(table("t"), get("r", "t", n(0)), set("alias", v("r")), get("x", "alias", n(0)), ret(v("x")));
        Checked c = checkConstants(false, m);
        Manifest.Accepted a = accepted(c, m.id());
        assertEquals(List.of(), a.reads()); assertEquals(List.of(), a.writes());
        assertEquals(List.of("clinit_ok", "extracted_constants", "no_stack_overflow", "no_oom"), a.assumes());
        var resolution = c.resolutions().get(m.id());
        assertTrue(resolution.statements().values().stream().flatMap(f -> f.uses().values().stream())
            .anyMatch(b -> b instanceof Bound.Ref r && r.path().root().frozen()));
    }

    @Test void directAndAliasedWritesAndRowReplacementAreStaticWrites() throws Exception {
        T.M cell = g("cell").local("t", "[[I").local("r", "[I").local("alias", "[I")
            .body(table("t"), get("r", "t", n(0)), set("alias", v("r")), at(31, put("alias", n(0), n(4))), retVoid());
        T.M replace = g("replace").local("t", "[[I").local("fresh", "[I")
            .body(table("t"), newArr("fresh", "[I", n(1)), at(32, put("t", n(0), v("fresh"))), retVoid());
        Checked c = checkConstants(false, cell, replace);
        assertRejected(c, cell.id(), "STATIC_ARRAY_WRITE@31");
        assertRejected(c, replace.id(), "STATIC_ARRAY_WRITE@32");
    }

    @Test void returningATableOrAnAliasedRowIsNotAFreshResult() throws Exception {
        T.M outer = g("outer").ret("[[I").local("t", "[[I").body(table("t"), at(40, ret(v("t"))));
        T.M row = g("row").ret("[I").local("t", "[[I").local("r", "[I").local("alias", "[I")
            .body(table("t"), get("r", "t", n(0)), set("alias", v("r")), at(41, ret(v("alias"))));
        Checked c = checkConstants(false, outer, row);
        assertRejected(c, outer.id(), "ALIAS_RETURN@40"); assertRejected(c, row.id(), "ALIAS_RETURN@41");
    }

    @Test void frozenReferencesCannotMoveIntoOwnedTreesButCopiedScalarsCan() throws Exception {
        T.M bad = g("badStore").p("out", "[[I").local("t", "[[I").local("r", "[I")
            .body(table("t"), get("r", "t", n(0)), at(51, put("out", n(0), v("r"))), retVoid());
        T.M good = g("copy").ret("[I").local("t", "[[I").local("r", "[I").local("x", "I").local("out", "[I")
            .body(table("t"), get("r", "t", n(0)), get("x", "r", n(0)), newArr("out", "[I", n(1)), put("out", n(0), v("x")), ret(v("out")));
        Checked c = checkConstants(false, bad, good);
        assertRejected(c, bad.id(), "ALIAS_STORE@51"); accepted(c, good.id());
    }

    @Test void calleeWritesAreRejectedAtTheCallAndReadOnlyBorrowingPasses() throws Exception {
        T.M writer = g("writer").p("a", "[I").body(put("a", n(0), n(9)), retVoid());
        T.M reader = g("reader").p("a", "[I").ret("I").local("x", "I").body(get("x", "a", n(0)), ret(v("x")));
        T.M bad = g("badCall").local("t", "[[I").local("r", "[I")
            .body(table("t"), get("r", "t", n(0)), at(61, callStmt(writer.id(), v("r"))), retVoid());
        T.M good = g("goodCall").ret("I").local("t", "[[I").local("r", "[I").local("x", "I")
            .body(table("t"), get("r", "t", n(0)), setCall("x", reader.id(), v("r")), ret(v("x")));
        Checked c = checkConstants(false, writer, reader, bad, good);
        assertRejected(c, bad.id(), "STATIC_ARRAY_WRITE@61"); accepted(c, good.id());
    }

    @Test void staticReadsInRecursiveDeadAndOutlinedCalleeClosuresCount() throws Exception {
        T.M a = g("cycleA").p("a", "[I").local("t", "[[I");
        T.M b = g("cycleB").p("a", "[I");
        a.body(iff(eq(n(0), n(1)), seq(table("t"))), callStmt(b.id(), v("a")), retVoid());
        b.body(callStmt(a.id(), v("a")), retVoid());
        T.M caller = g("caller").local("t", "[[I").local("r", "[I")
            .body(table("t"), get("r", "t", n(0)), at(71, callStmt(b.id(), v("r"))), retVoid());
        T.M indirect = g("indirect").p("a", "[I").body(callStmt(b.id(), v("a")), retVoid());
        Checked c = checkConstants(false, a, b, caller, indirect);
        assertRejected(c, caller.id(), "ALIAS_ARGS@71");
        for (T.M m : List.of(a, b, indirect)) { assertTrue(accepted(c, m.id()).assumes().contains("extracted_constants")); }
    }

    @Test void scalarStaticReadsInAHelperDoNotConflictWithFrozenArguments() throws Exception {
        T.M helper = g("scalarHelper").p("a", "[I").ret("I").local("n", "I").body(scalar("n"), ret(v("n")));
        T.M caller = g("scalarCaller").ret("I").local("t", "[[I").local("r", "[I").local("x", "I")
            .body(table("t"), get("r", "t", n(0)), setCall("x", helper.id(), v("r")), ret(v("x")));
        Checked c = checkConstants(true, helper, caller);
        accepted(c, caller.id()); assertTrue(accepted(c, helper.id()).assumes().contains("extracted_constants"));
    }

    @Test void jdkWritesToFrozenRowsAreRejectedEvenForEmptyOrEqualPathCopies() throws Exception {
        String fill = "java.util.Arrays#fill([II)V";
        T.M filled = g("filled").local("t", "[[I").local("r", "[I")
            .body(table("t"), get("r", "t", n(0)), nonnull("r"), at(91, callStmt(fill, v("r"), n(4))), retVoid());
        T.M same = g("sameCopy").local("t", "[[I").local("r", "[I").local("alias", "[I")
            .body(table("t"), get("r", "t", n(0)), set("alias", v("r")), nonnull("r"), nonnull("alias"),
                at(92, callStmt(JdkModels.ARRAYCOPY, v("r"), n(0), v("alias"), n(0), n(0))), retVoid());
        T.M wrapper = g("fillWrapper").p("a", "[I").body(nonnull("a"), callStmt(fill, v("a"), n(4)), retVoid());
        T.M indirect = g("indirectFill").local("t", "[[I").local("r", "[I")
            .body(table("t"), get("r", "t", n(0)), at(93, callStmt(wrapper.id(), v("r"))), retVoid());
        Checked c = checkConstants(false, filled, same, wrapper, indirect);
        assertRejected(c, filled.id(), "STATIC_ARRAY_WRITE@91");
        assertRejected(c, same.id(), "STATIC_ARRAY_WRITE@92");
        assertRejected(c, indirect.id(), "STATIC_ARRAY_WRITE@93");
        assertEquals(List.of("a"), accepted(c, wrapper.id()).writes());
    }

    @Test void jdkReadsOfFrozenRowsKeepFreshResultsAndBothTransitiveManifestClosures() throws Exception {
        String copyOf = "java.util.Arrays#copyOf([II)[I";
        T.M copied = g("copiedRow").ret("[I").local("t", "[[I").local("r", "[I").local("out", "[I")
            .body(table("t"), get("r", "t", n(0)), nonnull("r"), setCall("out", copyOf, v("r"), n(1)), retRef("out"));
        T.M indirect = g("indirectCopy").ret("[I").local("out", "[I")
            .body(setCall("out", copied.id()), retRef("out"));
        T.M source = g("frozenSource").p("out", "[I").local("t", "[[I").local("r", "[I")
            .body(table("t"), get("r", "t", n(0)), nonnull("r"), nonnull("out"),
                callStmt(JdkModels.ARRAYCOPY, v("r"), n(0), v("out"), n(0), n(1)), retVoid());
        Checked c = checkConstants(false, copied, indirect, source);
        for (T.M m : List.of(copied, indirect)) {
            Manifest.Accepted a = accepted(c, m.id());
            assertEquals("fresh", a.returns().kind());
            assertEquals(List.of(), a.writes());
            assertEquals(List.of("clinit_ok", "extracted_constants", "no_stack_overflow", "no_oom"), a.assumes());
            assertEquals(List.of("java.lang.Math#min(II)I", JdkModels.ARRAYCOPY, copyOf), a.externals());
        }
        assertEquals(List.of(copied.id()), accepted(c, indirect.id()).callees());
        assertEquals(List.of(), accepted(c, copied.id()).callees());
        assertEquals(List.of("out"), accepted(c, source.id()).writes());
        assertTrue(accepted(c, source.id()).assumes().contains("extracted_constants"));
    }

    @Test void outlinedReadsAndWritesAreIncluded() throws Exception {
        T.M m = g("outlined").local("t", "[[I").local("r", "[I")
            .body(new Ir.Outlined(0), retVoid())
            .outline(0, table("t"), get("r", "t", n(0)), at(81, put("r", n(0), n(6))));
        Checked c = checkConstants(false, m);
        assertRejected(c, m.id(), "STATIC_ARRAY_WRITE@81");
    }

    @Test void frozenRootsUseExactKeysAndPreserveTheOldRootApi() {
        Root root = Root.frozen(TABLE);
        assertEquals(root, Root.frozen(TABLE)); assertFalse(root.parameter()); assertFalse(root.allocation());
        assertNotEquals(root, Root.frozen(new Ir.FieldKey(TABLE.className(), TABLE.name(), Ir.Type.valueOf("[I"))));
        assertEquals(new Root(true, 2), Root.param(2)); assertEquals("A(2)", Root.alloc(2).toString());
    }
}
