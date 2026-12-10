package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Class diagnostics still run for open types, but recursive field paths never enter an ownership fixpoint. */
@Tag("fast")
class OpenClassFlowsTest {
    private static final String NODE = "Lp/Node;";

    private static T.M walk(String name, Object... extra) {
        return g(name).p("h", NODE).body(loop(0, iff(isNull("h"), seq(brk(0))),
                getF("h", "h", "p.Node", "next"), seq(extra), cont(0)), retVoid());
    }

    @Test void recursiveFieldWalkSettlesWithinASmallStatementBudgetAndLeavesOtherMethodsAlone() {
        T.M walk = walk("walk");
        Ir.Lifted l = walk.build();
        TypeClasses classes = new TypeClasses(List.of(Cls.NODE));
        assertEquals(List.of(), reasonList(List.copyOf(MethodAnalysis.classFlowReasons(l, Scan.typesOf(l), classes,
                Map.of(l.id(), l), new MethodAnalysis.Budget(100), 100))));
        T.M plain = g("plain").p("x", "I").ret("I").body(ret(add(v("x"), n(1))));
        Checked c = check(Cls.ALL, walk, plain);
        assertRejected(c, walk.id(), "UNSUPPORTED_TYPE:" + NODE);
        assertAccepted(c, plain.id());
        assertFalse(c.resolutions().containsKey(walk.id()));
    }

    @Test void everyClassFlowTransferIsReportedEvenInsideARecursiveFieldWalk() {
        T.M base = g("baseArg").p("b", Cls.BASE_T).ret(Cls.BASE_T).body(ret(v("b")));
        T.M m = walk("flows", at(11, copy("b", "h")), at(12, getF("b", "h", "p.Node", "next")),
                at(13, putF("h", "p.Node", "next", v("b"))), at(14, callStmt(base.id(), v("h"))),
                at(15, setCall("h", base.id(), v("b"))), at(16, newObj("b", "p.Node")))
                .local("b", Cls.BASE_T);
        Checked c = check(Cls.ALL, m, base);
        assertRejected(c, m.id(), "UNSUPPORTED_TYPE:" + Cls.BASE_T, "UNSUPPORTED_TYPE:" + NODE,
                "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@11", "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@12",
                "UNSUPPORTED_TYPE:" + NODE + "@13", "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@14",
                "UNSUPPORTED_TYPE:" + NODE + "@15", "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@16");
    }

    @Test void nullPruningOutlinesAndReturnsKeepTheirClassFlowReasons() {
        T.M base = g("base").p("b", Cls.BASE_T).body(retVoid());
        T.M m = g("outline").p("h", NODE).ret(Cls.BASE_T).local("t", NODE)
                .body(setNull("t", NODE), iff(notNull("t"), at(20, callStmt(base.id(), v("h")))),
                        outlined(0), at(22, ret(v("h"))))
                .outline(0, at(21, callStmt(base.id(), v("h"))));
        Checked c = check(Cls.ALL, m, base);
        assertRejected(c, m.id(), "UNSUPPORTED_TYPE:" + Cls.BASE_T, "UNSUPPORTED_TYPE:" + NODE,
                "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@21", "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@22");
    }

    @Test void nullJoinsAndBreakStatesAreUsedButADeadLoopExitIsNotJudged() {
        T.M base = g("base").p("b", Cls.BASE_T).body(retVoid());
        T.M m = g("join").p("h", NODE).p("n", "I").local("t", NODE)
                .body(setNull("t", NODE), loop(0, sw(v("n"), List.of(kase(seq(copy("t", "h"), brk(0)), 1)),
                        seq(brk(0)))), nonnull("t"), at(30, callStmt(base.id(), v("h"))), retVoid());
        T.M live = walk("liveFlow", at(31, callStmt(base.id(), v("h"))));
        // A syntactic break satisfies V-BODY-1, but its constant-null guard leaves no outgoing state.
        T.M infinite = g("infinite").p("h", NODE).body(loop(0, iff(nullIsNotNull(NODE), seq(brk(0))),
                getF("h", "h", "p.Node", "next"), cont(0)),
                at(32, callStmt(base.id(), v("h"))), retVoid());
        Checked c = check(Cls.ALL, m, live, infinite, base);
        assertRejected(c, m.id(), "UNSUPPORTED_TYPE:" + NODE, "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@30");
        assertRejected(c, live.id(), "UNSUPPORTED_TYPE:" + NODE, "UNSUPPORTED_TYPE:" + Cls.BASE_T + "@31");
        assertRejected(c, infinite.id(), "UNSUPPORTED_TYPE:" + NODE);
    }

    @Test void theDiagnosticPassRetainsTheExistingStatementAndNestingLimits() {
        Ir.Lifted l = walk("limited").build();
        TypeClasses classes = new TypeClasses(List.of(Cls.NODE));
        assertThrows(MethodAnalysis.LimitException.class, () -> MethodAnalysis.classFlowReasons(l, Scan.typesOf(l), classes,
                Map.of(l.id(), l), new MethodAnalysis.Budget(2), 100));
        assertThrows(MethodAnalysis.LimitException.class, () -> MethodAnalysis.classFlowReasons(l, Scan.typesOf(l), classes,
                Map.of(l.id(), l), new MethodAnalysis.Budget(100), 1));
    }
}
