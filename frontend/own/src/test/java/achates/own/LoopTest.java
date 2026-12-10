package achates.own;

import static achates.own.T.add;
import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.block;
import static achates.own.T.brk;
import static achates.own.T.cmp;
import static achates.own.T.copy;
import static achates.own.T.cont;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.loop;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir.CmpOp;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The iteration of docs/ownership.md section 5, "The iteration": a loop is iterated from the state before it to its fixpoint, the body is judged once
 * more there and that pass alone reports and records; every statement sends what it sends in that last pass, a {@code break} or {@code continue} to a
 * target outside the loop included; a nested loop is iterated again in each pass of the outer one. The reviewer's {@code LoopPass.java} (M3-T3a) in the
 * IR that the structurer writes for it.
 */
@Tag("fast")
class LoopTest {
    @Test
    void aNullArmThatLosesItsBackEdgeKeepsTheEarlierHead() {
        // while (a == null) { b = a; s += b.length; if (s > 5) a = null; }
        // Ref reaches the assignment; M refines the copy group to Null and its check kills the back edge.
        // Retain the earlier M head rather than alternating Ref/M until the statement limit (M6-T1e F1).
        for (boolean copied : List.of(false, true)) {
            for (boolean continued : List.of(false, true)) {
                String read = copied ? "b" : "a";
                T.M method = m("spin").p("a", "[I").ret("I").local("b", "[I").local("s", "I")
                        .body(set("s", n(0)), loop(0,
                                iff(T.notNull("a"), List.of(brk(0))), copy("b", "a"), T.nonnull(read),
                                set("s", add(v("s"), T.len(read))),
                                iff(cmp(CmpOp.icmpgt, v("s"), n(5)), List.of(T.setNull("a", "[I"))),
                                continued ? List.of(cont(0)) : List.of()), T.ret(v("s")));
                // A small judgement bound makes this a convergence regression, independent of wall time.
                var lifted = method.build();
                var types = Scan.typesOf(lifted);
                var allocations = Scan.of(lifted, types, TypeClasses.NONE).allocations;
                var judged = MethodAnalysis.judge(lifted, types, allocations, TypeClasses.NONE, 100, 100);
                assertEquals(Set.of(), judged.reasons());
                assertEquals(Set.of(), judged.reads());
                assertEquals(Set.of(), judged.writes());
                assertSummary(T.check(method), lifted.id(), List.of(), List.of());
            }
        }
    }

    /** {@code int[][] s = m; int[] g; for (i = 0; i < k; i++) { g = new int[2]; s[0] = g; <tail>; s = n; }}, where the head's s is two paths at the fixpoint. */
    private static T.M retInLoop() {
        // block 0 { loop 1 { if (i >= k) { return new int[0] } g = new int[2]; s[0] = g; if (c > i) break 0; s = n; i++ } } return g;
        return m("retInLoop").p("m", "[[I").p("n", "[[I").p("c", "I").p("k", "I").ret("[I")
                .local("s", "[[I").local("g", "[I").local("z", "[I").local("i", "I")
                .body(copy("s", "m"), set("i", n(0)),
                        block(0, loop(1,
                                iff(cmp(CmpOp.icmpge, v("i"), v("k")), T.seq(newArr("z", "[I", n(0)), retRef("z"))),
                                newArr("g", "[I", n(2)), at(5, putRow("s", n(0), "g")),
                                iff(cmp(CmpOp.icmpgt, v("c"), v("i")), List.of(brk(0))),
                                copy("s", "n"), set("i", add(v("i"), n(1))))),
                        at(9, retRef("g")));
    }

    @Test
    void theBreakToATargetOutsideTheLoopSendsTheStateOfTheLastPass() {
        // The first pass moves g into s[0] (s is Ref((P(0))) there) and g becomes (P(0), 0); the fixpoint has s as two paths, the store is not a move,
        // and g stays a fresh array: `return g` is no ALIAS_RETURN, and the only reason is the use of s.
        Checked c = T.check(retInLoop());
        assertRejected(c, "p.A#retInLoop([[I[[III)[I", "AMBIGUOUS_PATH@5");
    }

    @Test
    void theStoreOfAnEarlierPassIsNotReportedAtTheFixpoint() {
        // for (...) { g = new int[2]; s[0] = g; n[0] = g; s = n; }  (storeInLoop)
        Checked c = T.check(m("storeInLoop").p("m", "[[I").p("n", "[[I").p("c", "I").p("k", "I").local("s", "[[I").local("g", "[I").local("i", "I")
                .body(copy("s", "m"), set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))),
                                newArr("g", "[I", n(2)), at(5, putRow("s", n(0), "g")), at(6, putRow("n", n(0), "g")),
                                copy("s", "n"), set("i", add(v("i"), n(1))))),
                        retVoid()));
        assertRejected(c, "p.A#storeInLoop([[I[[III)V", "AMBIGUOUS_PATH@5");
    }

    @Test
    void anInnerLoopsFirstRunIsInsideAPassThatReportsNothing() {
        // block 0 { loop 1 { if (i >= k) break 0; j = 0; block 2 { loop 3 { if (j >= k) break 2; g = new int[2]; s[0] = g; if (c > j) return g; j++ } } s = n; i++ } }
        // return new int[0];   (nested)
        Checked c = T.check(m("nested").p("m", "[[I").p("n", "[[I").p("c", "I").p("k", "I").ret("[I")
                .local("s", "[[I").local("g", "[I").local("z", "[I").local("i", "I").local("j", "I")
                .body(copy("s", "m"), set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))), set("j", n(0)),
                                block(2, loop(3, iff(cmp(CmpOp.icmpge, v("j"), v("k")), List.of(brk(2))),
                                        newArr("g", "[I", n(2)), at(8, putRow("s", n(0), "g")),
                                        iff(cmp(CmpOp.icmpgt, v("c"), v("j")), at(9, retRef("g"))), set("j", add(v("j"), n(1))))),
                                copy("s", "n"), set("i", add(v("i"), n(1))))),
                        newArr("z", "[I", n(0)), retRef("z")));
        assertRejected(c, "p.A#nested([[I[[III)[I", "AMBIGUOUS_PATH@8");
    }

    @Test
    void aKillOfAnEarlierPassIsRepairedByTheEndOfTheBody() {
        // int[] t = m[0]; for (...) { g = new int[2]; s[0] = g; t[0] = 1; t = m[0]; s = n; }  (killInLoop)
        Checked c = T.check(m("killInLoop").p("m", "[[I").p("n", "[[I").p("c", "I").p("k", "I").local("s", "[[I").local("t", "[I").local("g", "[I").local("i", "I")
                .body(copy("s", "m"), get("t", "m", n(0)), set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))),
                                newArr("g", "[I", n(2)), at(5, putRow("s", n(0), "g")), at(6, put("t", n(0), n(1))),
                                get("t", "m", n(0)), copy("s", "n"), set("i", add(v("i"), n(1))))),
                        retVoid()));
        assertRejected(c, "p.A#killInLoop([[I[[III)V", "AMBIGUOUS_PATH@5");
    }

    @Test
    void aContinueSendsItsStateToTheHead() {
        // t = m[0]; for (...) { if (i & 1 == 0) { t = m[1]; continue; } t[0] = i; t = m[0]; }  (contRebind)
        Checked c = T.check(contLoop("contRebind", 1));
        assertRejected(c, "p.A#contRebind([[II)V", "AMBIGUOUS_PATH@6");
    }

    @Test
    void aContinueOfTheSamePathAsTheEndOfTheBodyIsOnePath() {
        Checked c = T.check(contLoop("contSame", 0));
        assertSummary(c, "p.A#contSame([[II)V", List.of("m"), List.of("m"));
    }

    private static T.M contLoop(String name, int continueRow) {
        return m(name).p("m", "[[I").p("k", "I").local("t", "[I").local("i", "I")
                .body(get("t", "m", n(0)), set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))),
                                iff(T.eq(T.and(v("i"), n(1)), n(0)), T.seq(get("t", "m", n(continueRow)), cont(1))),
                                at(6, put("t", n(0), v("i"))), get("t", "m", n(0)), set("i", add(v("i"), n(1))))),
                        retVoid());
    }

    @Test
    void theStateAfterALoopIsTheJoinOfItsBreaks() {
        // t = m[0]; for (i = 0; ; i++) { if (i > k) { t = m[1]; break; } if (i == k) break; } t[0] = k;  (breakJoin)
        Checked c = T.check(m("breakJoin").p("m", "[[I").p("k", "I").local("t", "[I").local("i", "I")
                .body(get("t", "m", n(0)), set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpgt, v("i"), v("k")), T.seq(get("t", "m", n(1)), brk(0))),
                                iff(T.eq(v("i"), v("k")), List.of(brk(0))), set("i", add(v("i"), n(1))))),
                        at(8, put("t", n(0), v("k"))), retVoid()));
        assertRejected(c, "p.A#breakJoin([[II)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void aLocalReboundToTheSamePathEveryPassIsOnePathAtTheHead() {
        // t = m[0]; for (...) { t[0] += i; t = m[0]; }  (stableRebind)
        Checked c = T.check(m("stableRebind").p("m", "[[I").p("k", "I").local("t", "[I").local("i", "I").local("x", "I")
                .body(get("t", "m", n(0)), set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))),
                                get("x", "t", n(0)), put("t", n(0), add(v("x"), v("i"))), get("t", "m", n(0)), set("i", add(v("i"), n(1))))),
                        retVoid()));
        assertSummary(c, "p.A#stableRebind([[II)V", List.of("m"), List.of("m"));
    }

    @Test
    void aReasonInALoopIsOneReasonHoweverManyPassesJudgeIt() {
        // the same code on the same line is one reason: judged in the last pass of the loop only
        Checked c = T.check(m("onePass").p("m", "[[I").p("b", "[I").p("k", "I").local("i", "I")
                .body(set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))),
                                at(4, putRow("m", n(0), "b")), set("i", add(v("i"), n(1))))),
                        retVoid()));
        assertRejected(c, "p.A#onePass([[I[II)V", "ALIAS_STORE@4");
    }

    @Test
    void theWritesOfALoopsBodyAreInTheSummary() {
        Checked c = T.check(m("writes").p("a", "[I").p("b", "[I").p("k", "I").local("i", "I")
                .body(set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))), put("b", v("i"), n(1)), set("i", add(v("i"), n(1))))),
                        retVoid()));
        assertSummary(c, "p.A#writes([I[II)V", List.of("b"), List.of("b"));
    }

    @Test
    void aFreshArrayAllocatedInALoopIsANewRootEachRun() {
        // for (...) { g = new int[2][2]; m[i] = g...  no: g = new int[2]; r[i] = g }: accepted, writes the parameter
        Checked c = T.check(m("allocLoop").p("r", "[[I").p("k", "I").local("g", "[I").local("i", "I")
                .body(set("i", n(0)),
                        block(0, loop(1, iff(cmp(CmpOp.icmpge, v("i"), v("k")), List.of(brk(0))), newArr("g", "[I", n(2)), putRow("r", v("i"), "g"),
                                put("g", n(0), v("i")), set("i", add(v("i"), n(1))))),
                        retVoid()));
        assertSummary(c, "p.A#allocLoop([[II)V", List.of("r"), List.of("r"));
    }
}
