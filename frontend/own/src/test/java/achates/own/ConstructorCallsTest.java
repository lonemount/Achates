package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.ArrayList;
import java.util.HashMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Calls that change DA or L, including this(...), and writes of a constructor's receiver (ownership 4 and 5.1). */
@Tag("fast")
class ConstructorCallsTest {
    /** Transition tests for overloads before M4-T4b supplies their names; callees here are call-free. */
    private static MethodAnalysis.Judgement analyse(T.M method, T.M... callees) throws Exception {
        var builders = new ArrayList<T.M>(List.of(callees));
        builders.add(method);
        Ir.Document doc = achates.ir.IrReader.read(achates.ir.IrWriter.write(T.doc(Cls.ALL, builders.toArray(T.M[]::new))));
        var methods = new HashMap<String, Ir.Lifted>();
        var summaries = new HashMap<String, Summary>();
        TypeClasses classes = new TypeClasses(doc.classes());
        for (Ir.Method m : doc.methods()) {
            methods.put(m.id(), (Ir.Lifted) m);
        }
        for (T.M callee : callees) {
            Ir.Lifted m = methods.get(callee.id());
            var types = Scan.typesOf(m);
            var j = MethodAnalysis.judge(m, types, Scan.of(m, types, classes).allocations, classes);
            summaries.put(m.id(), Summary.EMPTY.union(j));
        }
        Ir.Lifted m = methods.get(method.id());
        var types = Scan.typesOf(m);
        return MethodAnalysis.judge(m, types, Scan.of(m, types, classes).allocations, classes, methods, summaries,
                new MethodAnalysis.Budget(1000), 100);
    }
    private static T.M boxCtor() {
        return ctor("p.Box").p("n", "I").local("a", "[I")
                .body(newArr("a", "[I", v("n")), putF("this", "p.Box", "w", v("a")), putF("this", "p.Box", "x", n(0)), retVoid());
    }

    @Test
    void aConstructorKeepsTheNewRootAndItsReceiverWritesStayOutOfTheManifest() {
        T.M init = boxCtor();
        T.M use = g("newBox").p("n", "I").ret("I").local("b", Cls.BOX_T).local("x", "I")
                .body(newObj("b", "p.Box"), instanceCall(init.id(), Ir.Dispatch.exact, v("b"), v("n")),
                        putF("b", "p.Box", "x", n(7)), getF("x", "b", "p.Box", "x"), ret(v("x")));
        Checked c = check(Cls.ALL, init, use);
        Manifest.Accepted entry = accepted(c, init.id());
        assertEquals(List.of(), entry.writes());
        assertEquals(List.of(), entry.reads());
        assertEquals("fresh", entry.returns().kind());
        assertEquals(List.of("clinit_ok", "no_stack_overflow", "no_oom"), entry.assumes());
        accepted(c, use.id());
        var facts = c.resolutions().get(use.id()).statements().get(StmtAddr.list(-1).at(1));
        assertEquals(new Bound.Ref(new Path(Root.alloc(0), List.of())), facts.uses().get("b"));
    }

    @Test
    void thisChainAssignsAllReferenceFieldsEvenWithAnAliasOfThis() throws Exception {
        T.M init = boxCtor();
        T.M chain = ctor("p.Box").local("self", Cls.BOX_T)
                .body(set("self", v("this")), instanceCall(init.id(), Ir.Dispatch.exact, v("self"), n(2)), retVoid());
        assertEquals(List.of(), reasonList(new ArrayList<>(analyse(chain, init).reasons())));
    }

    @Test
    void aRejectedConstructorDoesNotMakeItsChainedCallerAccepted() {
        T.M bad = ctor("p.Box").p("n", "I").body(retVoid());
        T.M chain = ctor("p.Box").body(at(6, instanceCall(bad.id(), Ir.Dispatch.exact, v("this"), n(0))), retVoid());
        Checked c = check(Cls.ALL, bad, chain);
        assertRejected(c, bad.id(), "NULLABLE_FIELD");
        assertRejected(c, chain.id(), "UNKNOWN_EXTERNAL:" + bad.id() + "@6");
    }

    @Test
    void passingThisBeforeAllReferenceFieldsAreAssignedIsRefused() {
        T.M peek = inst("p.Box", "peek").ret("I").local("x", "I")
                .body(getF("x", "this", "p.Box", "x"), ret(v("x")));
        T.M init = ctor("p.Box").p("n", "I").local("x", "I").local("a", "[I")
                .body(nonnull("this"), at(12, setInstanceCall("x", peek.id(), Ir.Dispatch.exact, v("this"))),
                        newArr("a", "[I", n(1)), putF("this", "p.Box", "w", v("a")), retVoid());
        assertRejected(check(Cls.ALL, peek, init), init.id(), "NULLABLE_FIELD@12");
    }

    @Test
    void anAssignedInteriorIsCompleteAndCanBePassedWhileAnotherFieldIsUnset() {
        T.M initBox = boxCtor();
        T.M peek = inst("p.Box", "peek").ret("I").local("x", "I").body(getF("x", "this", "p.Box", "x"), ret(v("x")));
        T.M initCell = ctor("p.Cell").local("b", Cls.BOX_T).local("m", "[[I").local("x", "I")
                .body(newObj("b", "p.Box"), instanceCall(initBox.id(), Ir.Dispatch.exact, v("b"), n(1)),
                        putF("this", "p.Cell", "b", v("b")), getF("b", "this", "p.Cell", "b"), nonnull("b"),
                        setInstanceCall("x", peek.id(), Ir.Dispatch.exact, v("b")), newArrN("m", "[[I", n(1), n(1)),
                        putF("this", "p.Cell", "m", v("m")), retVoid());
        accepted(check(Cls.ALL, initBox, peek, initCell), initCell.id());
    }

    private static T.M ptCtor() {
        return ctor("p.Pt").p("x", "I").p("y", "I")
                .body(putF("this", "p.Pt", "x", v("x")), putF("this", "p.Pt", "y", v("y")), retVoid());
    }

    @Test
    void aValueReceiverLeavesThroughAnyReferenceArgumentAndCannotBeWrittenAfter() {
        T.M keep = g("keep").p("p", Cls.PT_T).ret(Cls.PT_T).body(ret(v("p")));
        T.M init = ctor("p.Pt").p("x", "I").local("alias", Cls.PT_T).local("out", Cls.PT_T)
                .body(putF("this", "p.Pt", "x", v("x")), set("alias", v("this")), setCall("out", keep.id(), v("alias")),
                        at(16, putF("this", "p.Pt", "y", n(1))), retVoid());
        assertRejected(check(Cls.ALL, keep, init), init.id(), "NULLABLE_FIELD@16");
    }

    @Test
    void evenAReadOnlyInstanceCallMakesAValueReceiverLeave() {
        T.M peek = inst("p.Pt", "peek").ret("I").local("x", "I").body(getF("x", "this", "p.Pt", "x"), ret(v("x")));
        T.M init = ctor("p.Pt").p("x", "I").local("out", "I")
                .body(putF("this", "p.Pt", "x", v("x")), nonnull("this"), setInstanceCall("out", peek.id(), Ir.Dispatch.exact, v("this")),
                        at(21, putF("this", "p.Pt", "y", n(1))), retVoid());
        assertRejected(check(Cls.ALL, peek, init), init.id(), "NULLABLE_FIELD@21");
    }

    @Test
    void aValueChainAloneIsAllowedButAWriteAfterTheChainIsNot() throws Exception {
        T.M init = ptCtor();
        T.M chain = ctor("p.Pt").body(instanceCall(init.id(), Ir.Dispatch.exact, v("this"), n(0), n(1)), retVoid());
        T.M write = ctor("p.Pt").p("v", "I")
                .body(instanceCall(init.id(), Ir.Dispatch.exact, v("this"), v("v"), n(1)), at(7, putF("this", "p.Pt", "y", n(4))), retVoid());
        assertEquals(List.of(), reasonList(new ArrayList<>(analyse(chain, init).reasons())));
        assertEquals(List.of("NULLABLE_FIELD@7"), reasonList(new ArrayList<>(analyse(write, init).reasons())));
    }

    @Test
    void aValueChainAfterALeaveIsRefusedAndTheFlagJoinsAcrossBranches() throws Exception {
        T.M init = ptCtor();
        T.M keep = g("keep").p("p", Cls.PT_T).body(retVoid());
        T.M chain = ctor("p.Pt").p("v", "I")
                .body(iff(eq(v("v"), n(0)), List.of(callStmt(keep.id(), v("this")))),
                        at(9, instanceCall(init.id(), Ir.Dispatch.exact, v("this"), n(0), n(1))), retVoid());
        assertEquals(List.of("NULLABLE_FIELD@9"), reasonList(new ArrayList<>(analyse(chain, init, keep).reasons())));
    }

    @Test
    void anotherArgumentOfThisChainHasNoExceptionFromDefiniteAssignment() throws Exception {
        T.M init = ctor("p.Seg").p("other", Cls.SEG_T).p("pt", Cls.PT_T)
                .body(putF("this", "p.Seg", "a", v("pt")), putF("this", "p.Seg", "b", v("pt")), retVoid());
        T.M chain = ctor("p.Seg").p("pt", Cls.PT_T)
                .body(at(13, instanceCall(init.id(), Ir.Dispatch.exact, v("this"), v("this"), v("pt"))), retVoid());
        assertEquals(List.of("NULLABLE_FIELD@13"), reasonList(new ArrayList<>(analyse(chain, init).reasons())));
    }

    @Test
    void valuesMayOverlapBecauseNoAcceptedCalleeWritesThem() {
        T.M read = g("readValues").p("p", Cls.PT_T).p("q", Cls.PT_T).ret("I").local("x", "I").local("y", "I")
                .body(getF("x", "p", "p.Pt", "x"), getF("y", "q", "p.Pt", "y"), ret(add(v("x"), v("y"))));
        T.M use = g("sameValue").p("p", Cls.PT_T).ret("I").local("x", "I")
                .body(setCall("x", read.id(), v("p"), v("p")), ret(v("x")));
        accepted(check(Cls.ALL, read, use), use.id());
    }
}
