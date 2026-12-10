package achates.own;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * What the checker does with the constructs of M4. The objects are M4-T1d's (decision "M4-plan", item 3): a field, a {@code new}, a {@code throw}
 * and a class type are judged and give a manifest. M4-T2b adds calls of every descriptor and calls with a dispatch.
 */
@Tag("fast")
class NodesOfM4Test {
    private static final Ir.Type A = Ir.Type.valueOf("Lp/A;");
    private static final Optional<Integer> NONE = Optional.empty();

    /** {@code p.A#get()I}: reads a field of {@code this}. The document is valid (the validator of M4 reads it first). */
    private static Ir.Document objects() {
        Ir.FieldPlace x = new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.A", "x");
        Ir.Lifted get = new Ir.Lifted("p.A#get()I", Ir.Compiler.javac, List.of(new Ir.Param("this", A, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("t1", Ir.Type.I)),
                List.of(new Ir.CheckNonNull(new Ir.LocalPlace("this"), NONE), new Ir.Assign("t1", new Ir.Load(x), NONE), new Ir.Return(new Ir.Load(new Ir.LocalPlace("t1")), NONE)));
        return new Ir.Document(List.of(get), List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of(new Ir.FieldRecord("x", "I", false, false, false)))));
    }

    /** {@code p.A#g([I)V} calls {@code p.A#f([I)V}: a callee with an array in its descriptor. */
    private static Ir.Document calls() {
        Ir.Type arr = Ir.Type.valueOf("[I");
        Ir.Lifted f = new Ir.Lifted("p.A#f([I)V", Ir.Compiler.javac, List.of(new Ir.Param("a", arr, false, false)), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(new Ir.ReturnVoid(NONE)));
        Ir.Lifted g = new Ir.Lifted("p.A#g([I)V", Ir.Compiler.javac, List.of(new Ir.Param("a", arr, false, false)), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#f([I)V", List.of(new Ir.Load(new Ir.LocalPlace("a")))), NONE), new Ir.ReturnVoid(NONE)));
        return new Ir.Document(List.of(f, g));
    }

    /** {@code p.A#t()V} throws; {@code p.A#h(Lp/A;)V} calls the instance method {@code p.A#get()I}, with a dispatch. */
    private static Ir.Document throwing() {
        Ir.Lifted t = new Ir.Lifted("p.A#t()V", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(new Ir.Throw("java.lang.IllegalStateException", NONE)));
        return new Ir.Document(List.of(t));
    }

    private static Ir.Document dispatching() {
        Ir.Document base = objects();
        Ir.Lifted h = new Ir.Lifted("p.A#h(Lp/A;)I", Ir.Compiler.javac, List.of(new Ir.Param("a", A, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("t1", Ir.Type.I)),
                List.of(new Ir.CheckNonNull(new Ir.LocalPlace("a"), NONE),
                        new Ir.AssignCall("t1", new Ir.Call("p.A#get()I", List.of(new Ir.Load(new Ir.LocalPlace("a"))), Optional.of(Ir.Dispatch.exact)), NONE),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("t1")), NONE)));
        return new Ir.Document(List.of(base.methods().get(0), h), base.classes());
    }

    @Test
    void aDocumentWithObjectsIsJudgedAndGivesAManifest() {
        for (Ir.Document d : List.of(objects(), throwing())) {
            Checked c = assertDoesNotThrow(() -> OwnChecker.check(d));
            assertEquals(d.methods().size(), c.manifest().methods().size());
        }
        Checked c = T.check(objects());
        Manifest.Accepted get = T.accepted(c, "p.A#get()I");
        assertEquals(List.of("this"), get.reads());
        assertEquals(List.of(), get.writes());
        assertEquals(List.of("nonnull(this)", "unshared(this)", "clinit_ok", "no_stack_overflow", "no_oom"), get.assumes());
        assertEquals("value", get.returns().kind());
        T.accepted(T.check(throwing()), "p.A#t()V");
    }

    @Test
    void aDocumentWithCallsOfOtherDescriptorsIsJudged() {
        for (Ir.Document d : List.of(calls(), dispatching())) {
            Checked c = assertDoesNotThrow(() -> OwnChecker.check(d));
            assertTrue(c.manifest().methods().stream().allMatch(e -> e instanceof Manifest.Accepted));
        }
        assertEquals(List.of("a"), T.accepted(T.check(dispatching()), "p.A#h(Lp/A;)I").reads());
    }

    @Test
    void theBytesOfTheSameDocumentsAreJudgedTheSameWay() {
        assertDoesNotThrow(() -> OwnChecker.check(IrWriter.write(calls())));
        assertDoesNotThrow(() -> OwnChecker.check(IrWriter.write(dispatching())));
        assertDoesNotThrow(() -> OwnChecker.check(IrWriter.write(objects())));
    }

    @Test
    void anInternalAnalysisNeedsTheCalleeAndItsSummary() {
        // A direct module analysis without the environment cannot invent an empty summary for a missing callee.
        Ir.Lifted g = (Ir.Lifted) calls().methods().get(1);
        Map<String, Ir.Type> types = Scan.typesOf(g);
        Scan scan = Scan.of(g, types, TypeClasses.NONE);
        IllegalStateException e = assertThrows(IllegalStateException.class, () -> MethodAnalysis.judge(g, types, scan.allocations, TypeClasses.NONE));
        assertTrue(e.getMessage().contains("V-CALL-2"), e.getMessage());
    }

    @Test
    void theWalkersHaveAnArmForEachNodeAndReadTheObjectsOfM4() {
        Ir.Place field = new Ir.FieldPlace(new Ir.LocalPlace("t"), "p.A", "x");
        assertEquals("new p.A", Exprs.show(new Ir.New("p.A")));
        assertEquals("t.x", Exprs.show(new Ir.Load(field)));
        assertFalse(Exprs.mentions(new Ir.New("p.A"), "x"));
        assertTrue(Exprs.mentions(new Ir.Load(field), "t"));
        assertFalse(Exprs.mentions(new Ir.Load(field), "x"));
        List<String> alens = new java.util.ArrayList<>();
        Exprs.forEachAlen(new Ir.Load(field), alens::add);
        Exprs.forEachAlen(new Ir.New("p.A"), alens::add);
        assertEquals(List.of(), alens);
    }
}
