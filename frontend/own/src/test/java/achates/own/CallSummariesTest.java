package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Callee-first SCC iteration, final reasons, union of writes, and one budget across the rounds (ownership 5.1). */
@Tag("fast")
class CallSummariesTest {
    @Test
    void aChainSubstitutesParameterPositionsAndKeepsEveryWrite() {
        T.M leaf = g("leaf").p("a", "[I").body(put("a", n(0), n(1)), retVoid());
        T.M middle = g("middle").p("unused", "[I").p("b", "[I").body(callStmt(leaf.id(), v("b")), retVoid());
        T.M top = g("top").p("x", "[I").p("y", "[I")
                .body(callStmt(middle.id(), v("x"), v("y")), callStmt(leaf.id(), v("x")), retVoid());
        Checked c = check(top, middle, leaf);
        assertEquals(List.of("b"), accepted(c, middle.id()).writes());
        assertEquals(List.of("x", "y"), accepted(c, top.id()).writes());
    }

    @Test
    void mutualRecursionFindsThePartnersWriteAndRejectsASameArgumentCaller() {
        T.M even = g("even").p("a", "[I").p("b", "[I").p("n", "I");
        T.M odd = g("odd").p("a", "[I").p("b", "[I").p("n", "I").local("x", "I");
        even.body(iff(eq(v("n"), n(0)), List.of(retVoid())), callStmt(odd.id(), v("a"), v("b"), sub(v("n"), n(1))), retVoid());
        odd.body(iff(eq(v("n"), n(0)), List.of(retVoid())), get("x", "b", n(0)), put("a", n(0), v("x")),
                callStmt(even.id(), v("a"), v("b"), sub(v("n"), n(1))), retVoid());
        T.M same = g("same").p("a", "[I").body(at(8, callStmt(even.id(), v("a"), v("a"), n(4))), retVoid());
        Checked c = check(even, odd, same);
        assertEquals(List.of("a"), accepted(c, even.id()).writes());
        assertEquals(List.of("a"), accepted(c, odd.id()).writes());
        assertEquals(List.of("a", "b"), accepted(c, even.id()).reads());
        assertRejected(c, same.id(), "ALIAS_ARGS@8");
    }

    @Test
    void aCyclePermutingTheArgumentsUnitesTheWritesRatherThanReplacingThem() {
        T.M a = g("a").p("x", "[I").p("y", "[I").p("n", "I");
        T.M b = g("b").p("x", "[I").p("y", "[I").p("n", "I");
        a.body(iff(eq(v("n"), n(0)), List.of(retVoid())), put("x", n(0), n(1)), callStmt(b.id(), v("y"), v("x"), sub(v("n"), n(1))), retVoid());
        b.body(iff(eq(v("n"), n(0)), List.of(retVoid())), callStmt(a.id(), v("x"), v("y"), sub(v("n"), n(1))), retVoid());
        Checked c = check(a, b);
        assertEquals(List.of("x", "y"), accepted(c, a.id()).writes());
        assertEquals(List.of("x", "y"), accepted(c, b.id()).writes());
    }

    @Test
    void aRecursiveCallThatBecomesAliasedIsJudgedAgainWithTheFinalSummary() {
        T.M rec = g("rec").p("a", "[I").p("b", "[I").p("n", "I").local("x", "I");
        rec.body(iff(eq(v("n"), n(0)), List.of(retVoid())), get("x", "b", n(0)), put("a", n(0), v("x")),
                at(19, callStmt(rec.id(), v("a"), v("a"), sub(v("n"), n(1)))), retVoid());
        assertRejected(check(rec), rec.id(), "ALIAS_ARGS@19");
    }

    @Test
    void rejectedCalleeSummariesStillCauseOwnReasonsAtCallSites() {
        T.M rejected = g("rejected").p("a", "[I").p("b", "[I").p("m", "[[I").local("x", "I")
                .body(get("x", "b", n(0)), put("a", n(0), v("x")), at(2, putRow("m", n(0), "a")), retVoid());
        T.M caller = g("caller").p("a", "[I").p("m", "[[I")
                .body(at(3, callStmt(rejected.id(), v("a"), v("a"), v("m"))), retVoid());
        Checked c = check(rejected, caller);
        assertRejected(c, rejected.id(), "ALIAS_STORE@2");
        assertRejected(c, caller.id(), "ALIAS_ARGS@3");
    }

    @Test
    void theSameBudgetCountsEveryRoundAndDoesNotResetAtEachAnalysis() {
        Ir.Lifted m = g("budget").p("a", "[I").body(put("a", n(0), n(1)), retVoid()).build();
        var types = Scan.typesOf(m);
        Scan scan = Scan.of(m, types, TypeClasses.NONE);
        var budget = new MethodAnalysis.Budget(7); // four statements per round: the second round must hit the limit
        MethodAnalysis.judge(m, types, scan.allocations, TypeClasses.NONE, Map.of(m.id(), m), Map.of(m.id(), Summary.EMPTY), budget, 100);
        var e = assertThrows(MethodAnalysis.LimitException.class, () ->
                MethodAnalysis.judge(m, types, scan.allocations, TypeClasses.NONE, Map.of(m.id(), m), Map.of(m.id(), Summary.EMPTY), budget, 100));
        assertTrue(e.getMessage().contains(m.id()));
        assertTrue(e.getMessage().contains("7 statement"));
    }

    @Test
    void componentsAreCalleeFirstWithCyclesAndDeadCalls() {
        T.M leaf = g("z").body(retVoid());
        T.M a = g("a");
        T.M b = g("b");
        T.M top = g("top");
        a.body(callStmt(b.id()), retVoid());
        b.body(callStmt(a.id()), callStmt(leaf.id()), retVoid());
        top.body(thr("java.lang.IllegalStateException"), callStmt(a.id()), retVoid());
        Map<String, Scan> scans = new HashMap<>();
        for (T.M builder : List.of(top, a, b, leaf)) {
            Ir.Lifted m = builder.build();
            scans.put(m.id(), Scan.of(m, Scan.typesOf(m), TypeClasses.NONE));
        }
        assertEquals(List.of(List.of(leaf.id()), List.of(a.id(), b.id()), List.of(top.id())), CallGraph.components(scans.keySet(), scans));
    }
}
