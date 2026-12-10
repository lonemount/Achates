package achates.emit;

import static achates.emit.Cf.add;
import static achates.emit.Cf.block;
import static achates.emit.Cf.brk;
import static achates.emit.Cf.call;
import static achates.emit.Cf.cmp;
import static achates.emit.Cf.code;
import static achates.emit.Cf.cont;
import static achates.emit.Cf.doc;
import static achates.emit.Cf.i;
import static achates.emit.Cf.kase;
import static achates.emit.Cf.local;
import static achates.emit.Cf.loop;
import static achates.emit.Cf.method;
import static achates.emit.Cf.outlined;
import static achates.emit.Cf.params;
import static achates.emit.Cf.ret;
import static achates.emit.Cf.set;
import static achates.emit.Cf.setCall;
import static achates.emit.Cf.sub;
import static achates.emit.Cf.sw;
import static achates.emit.Cf.v;
import static achates.emit.Cf.when;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The text the emitter writes for the control flow of M2 ({@code docs/naming.md}, "Control flow"): the examples of the spec
 * in both modes against files that are reviewed like goldens, and, for the shapes they do not reach, small documents.
 */
@Tag("fast")
class ControlFlowTest {
    private static String funs(Ir.Document d, LeanEmitter.Recursion mode) throws Exception {
        return LeanEmitter.emit(d, new LeanEmitter.Options(false, mode)).files().get("Funs.lean");
    }

    private static String funs(Ir.Document d) throws Exception {
        return funs(d, LeanEmitter.Recursion.FIXPOINT);
    }

    private static final String I = "_root_.JInt";
    private static final String R = "_root_.JResult ";

    // ---- the examples of the spec ----

    @Test
    void theExamplesOfM2HaveTheTextOfTheirFiles() throws Exception {
        Path dir = Path.of(System.getProperty("achates.emit.m2"));
        boolean regenerate = Boolean.parseBoolean(System.getProperty("achates.emit.regenerate"));
        if (regenerate) {
            Files.createDirectories(dir);
        }
        int checked = 0;
        for (SpecExamples.Example ex : SpecExamples.loadM2().values()) {
            for (LeanEmitter.Recursion mode : LeanEmitter.Recursion.values()) {
                Emitted e = LeanEmitter.emit(ex.document(), new LeanEmitter.Options(false, mode));
                for (String module : List.of("Funs", "Bridge")) {
                    Path file = dir.resolve(ex.name() + "." + mode.name().toLowerCase() + "." + module + ".lean");
                    String text = e.files().get(module + ".lean");
                    if (regenerate) {
                        Files.writeString(file, text, StandardCharsets.UTF_8);
                    } else {
                        assertTrue(Files.exists(file), file + " is missing (./gradlew :frontend:emit:test -Pregenerate)");
                        assertEquals(Files.readString(file, StandardCharsets.UTF_8), text,
                                file.getFileName() + " differs from what the emitter writes (run ./gradlew :frontend:emit:test -Pregenerate and review the diff)");
                    }
                    checked++;
                }
            }
        }
        assertEquals(8 * 2 * 2, checked);
        try (var files = Files.list(dir)) {
            assertEquals(checked, files.count(), "a file of an example that no longer exists");
        }
    }

    // ---- joins, loops and the shape of a function ----

    /** A join point of a function that is not in a cycle is a local function; in a cycle it is a function of the block. */
    @Test
    void aJoinPointIsLocalOutsideACycleAndAFunctionInsideOne() throws Exception {
        Ir.Code diamond = when(cmp(Ir.CmpOp.icmpgt, v("x"), i(0)), code(set("y", i(1))), code(set("y", i(2))));
        Ir.Lifted plain = method("p.A#plain(I)I", params("x", "I"), Ir.Type.I, List.of(local("y", Ir.Type.I)), diamond, ret(add(v("y"), v("x"))));
        Ir.Lifted looped = method("p.A#looped(I)I", params("x", "I"), Ir.Type.I, List.of(local("y", Ir.Type.I)),
                loop(0, when(cmp(Ir.CmpOp.icmple, v("x"), i(0)), code(brk(0))), diamond, set("x", sub(v("x"), v("y")))),
                ret(v("x")));
        String text = funs(doc(plain, looped));
        // plain: a lambda in the body
        assertTrue(text.contains("  let jp1 : " + I + " → " + R + I + " := fun (y : " + I + ") => do\n"), text);
        // looped: the loop and its join are two functions of one block, each ending in partial_fixpoint
        assertTrue(text.contains("mutual\n-- p.A#looped(I)I loop 0\ndef p.A.looped.loop0 (x : " + I + ")"), text);
        assertTrue(text.contains("-- p.A#looped(I)I join 1\ndef p.A.looped.join1 (x : " + I + ") (y : " + I + ") : " + R + I + " := do\n"), text);
        assertEquals(2, count(text, "\npartial_fixpoint\n"), "one for the loop and one for the join");
        assertFalse(text.substring(text.indexOf("-- p.A#looped"), text.indexOf("-- p.A#plain")).contains("jp"), "no local join point in a function of a cycle:\n" + text);
    }

    @Test
    void aLoopWithOneExitGivesItsLiveVariablesAndNoTag() throws Exception {
        Ir.Lifted m = method("p.A#sum(I)I", params("n", "I"), Ir.Type.I, List.of(local("s", Ir.Type.I), local("k", Ir.Type.I)),
                set("s", i(0)), set("k", i(0)),
                loop(0, when(cmp(Ir.CmpOp.icmpge, v("k"), v("n")), code(brk(0))), set("s", add(v("s"), v("k"))), set("k", add(v("k"), i(1)))),
                ret(v("s")));
        String text = funs(doc(m));
        assertTrue(text.contains("def p.A.sum.loop0 (n : " + I + ") (s : " + I + ") (k : " + I + ") : " + R + I + " := do\n"), text);
        // the loop does not return k: nothing after it reads it
        assertTrue(text.contains("  let s ← _root_.p.A.sum.loop0 n s k\n  .ok s\n"), text);
        assertFalse(text.contains("_root_.Nat"), "one exit: no tag");
    }

    @Test
    void aLoopWithSeveralExitsHandsBackItsVariablesTheReturnValueAndATag() throws Exception {
        // block 0 { loop 1 { if (i >= n) break 1; if (i == m) return i; if (i > 100) { r = 7; break 0 }; i++ }; r++ }; return r
        Ir.Lifted m = method("p.A#exits(II)I", params("n", "I", "m", "I"), Ir.Type.I, List.of(local("i", Ir.Type.I), local("r", Ir.Type.I)),
                set("i", i(0)), set("r", i(0)),
                block(0,
                        loop(1,
                                when(cmp(Ir.CmpOp.icmpge, v("i"), v("n")), code(brk(1))),
                                when(cmp(Ir.CmpOp.icmpeq, v("i"), v("m")), code(ret(v("i")))),
                                when(cmp(Ir.CmpOp.icmpgt, v("i"), i(100)), code(set("r", i(7)), brk(0))),
                                set("i", add(v("i"), i(1)))),
                        set("r", add(v("r"), i(1)))),
                ret(v("r")));
        String text = funs(doc(m));
        // exits of loop 1: its own break (tag 0), the break of block 0 (tag 1), the return (the last): (r, return value, tag)
        assertTrue(text.contains("def p.A.exits.loop1 (n : " + I + ") (m : " + I + ") (i : " + I + ") (r : " + I + ") : " + R
                + "(" + I + " × " + I + " × _root_.Nat) := do\n"), text);
        assertTrue(text.contains("    .ok (r, 0#32, 0)\n"), "break 1: r is live after the loop; the return value is a dummy\n" + text);
        assertTrue(text.contains("    .ok (0#32, i, 2)\n"), "the return: r is not live there, the value is i\n" + text);
        assertTrue(text.contains("let (r, ret1, tag1) ← _root_.p.A.exits.loop1 n m i r\n"), text);
    }

    /** {@code i} is read at the head of loop 0 and not after it; loop 1 writes it and continues loop 0. */
    static Ir.Lifted continueOfAnOuterLoop() {
        return method("p.A#outer(II)I", params("n", "I", "c", "I"), Ir.Type.I, List.of(local("i", Ir.Type.I), local("s", Ir.Type.I)),
                set("i", i(0)), set("s", i(0)),
                loop(0,
                        when(cmp(Ir.CmpOp.icmpge, v("i"), v("n")), code(brk(0))),
                        loop(1,
                                set("i", add(v("i"), i(1))),
                                when(cmp(Ir.CmpOp.icmpgt, v("c"), v("i")), code(cont(0))),
                                brk(1)),
                        set("s", add(v("s"), i(1)))),
                ret(v("s")));
    }

    @Test
    void aContinueOfAnOuterLoopHandsBackWhatTheHeadOfThatLoopReads() throws Exception {
        String text = funs(doc(continueOfAnOuterLoop()));
        // exits of loop 1: its own break (tag 0), the continue of loop 0 (tag 1); i is live at both, s only at the second
        assertTrue(text.contains("def p.A.outer.loop1 (c : " + I + ") (i : " + I + ") : " + R + "(" + I + " × _root_.Nat) := do\n"), text);
        assertTrue(text.contains(".ok (i, 0)\n"), "the break of loop 1: i is read by what follows\n" + text);
        assertTrue(text.contains(".ok (i, 1)\n"), "the continue of loop 0: its head reads i, which is not live after loop 0 and is not a dummy\n" + text);
    }

    /** {@code x} is assigned by the first {@code if} and by nothing before it; the join after the second {@code if} reads it. */
    static Ir.Lifted assignedInABranchAndReadAfterAnother() {
        return method("p.A#late(II)I", params("n", "I", "c", "I"), Ir.Type.I, List.of(local("k", Ir.Type.I), local("x", Ir.Type.I)),
                set("k", i(0)),
                loop(0,
                        when(cmp(Ir.CmpOp.icmpge, v("k"), v("n")), code(brk(0))),
                        when(cmp(Ir.CmpOp.icmpgt, v("c"), i(0)), code(set("x", i(1))), code(set("x", i(2)))),
                        when(cmp(Ir.CmpOp.icmpgt, v("k"), i(5)), code(set("k", add(v("k"), i(2)))), code(set("k", add(v("k"), i(1))))),
                        set("k", add(v("k"), v("x")))),
                ret(v("k")));
    }

    @Test
    void aVariableThatABranchAssignsIsAParameterOfTheJoinAfterTheNextBranch() throws Exception {
        String text = funs(doc(assignedInABranchAndReadAfterAnother()));
        // join 1 follows the first if (and runs the second); join 2 follows the second and reads x
        assertTrue(text.contains("def p.A.late.join2 (n : " + I + ") (c : " + I + ") (k : " + I + ") (x : " + I + ") : " + R + I + " := do\n"), text);
        assertTrue(text.contains("def p.A.late.join1 (n : " + I + ") (c : " + I + ") (k : " + I + ") (x : " + I + ") : " + R + I + " := do\n"), text);
    }

    @Test
    void codeAfterAStatementThatCannotCompleteIsRefusedBeforeAnythingIsWritten() throws Exception {
        // V-BODY-1: this is why the emitter's own check that every continuation is reached (Translator.compound) cannot fire
        Ir.Lifted m = method("p.A#dead()I", List.of(), Ir.Type.I, List.of(), loop(0), ret(i(1)));
        EmitException e = assertThrows(EmitException.class, () -> funs(doc(m)));
        assertTrue(e.getMessage().contains("V-BODY-1"), e.getMessage());
    }

    @Test
    void aLoopThatCannotCompleteGivesTheTypeOfAReturn() throws Exception {
        // while (true) {} : no exit. The function never gives a result; the code after it still has a type.
        Ir.Lifted m = method("p.A#spin()I", List.of(), Ir.Type.I, List.of(), loop(0));
        String text = funs(doc(m));
        assertTrue(text.contains("def p.A.spin.loop0 (_ : _root_.Unit) : " + R + I + " := do\n  p.A.spin.loop0 ()\npartial_fixpoint\n"), text);
        assertTrue(text.contains("def p.A.spin (_ : _root_.Unit) : " + R + I + " := do\n  let ret1 ← _root_.p.A.spin.loop0 ()\n  .ok ret1\n"), text);
    }

    @Test
    void aFunctionThatMayNotEndTakesUnitSoThatItIsNoConstant() throws Exception {
        Ir.Lifted callee = method("p.A#k()I", List.of(), Ir.Type.I, List.of(), ret(i(7)));
        Ir.Lifted caller = method("p.A#c()I", List.of(), Ir.Type.I, List.of(local("t", Ir.Type.I)), setCall("t", "p.A#k()I"), ret(v("t")));
        Ir.Lifted plain = method("p.A#z()I", List.of(), Ir.Type.I, List.of(), ret(i(1)));
        String text = funs(doc(callee, caller, plain));
        // a method that calls has a unit parameter; one that cannot fail to end (no loop, call or outline) is a constant, as in M1
        assertTrue(text.contains("def p.A.c (_ : _root_.Unit) : " + R + I + " := do\n  let t ← _root_.p.A.k\n"), text);
        assertTrue(text.contains("def p.A.k : " + R + I + " := do\n  .ok 7#32\n"), text);
        assertTrue(text.contains("def p.A.z : " + R + I + " := do\n  .ok 1#32\n"), text);
        // a method that loops, and a method that calls it, are called with ()
        Ir.Lifted spin = method("p.A#spin()I", List.of(), Ir.Type.I, List.of(), loop(0));
        Ir.Lifted user = method("p.A#u()I", List.of(), Ir.Type.I, List.of(local("t", Ir.Type.I)), setCall("t", "p.A#spin()I"), ret(v("t")));
        String text2 = funs(doc(spin, user));
        assertTrue(text2.contains("def p.A.u (_ : _root_.Unit) : " + R + I + " := do\n  let t ← _root_.p.A.spin ()\n"), text2);
    }

    @Test
    void aBooleanResultOfACallIsAnIntInTheIr() throws Exception {
        Ir.Lifted flag = method("p.A#flag(I)Z", params("x", "I"), Ir.Type.Z, List.of(),
                ret(new Ir.Conv(Ir.ConvOp.toBool, v("x"))));
        Ir.Lifted caller = method("p.A#c(I)I", params("x", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)), setCall("t", "p.A#flag(I)Z", v("x")), ret(v("t")));
        String text = funs(doc(flag, caller));
        assertTrue(text.contains("  let b1 ← _root_.p.A.flag x\n  let t := _root_.Java.ofBool b1\n"), text);
    }

    // ---- switches ----

    @Test
    void aSwitchIsAChainOfTestsOnTheSelector() throws Exception {
        Ir.Lifted m = method("p.A#sw(I)I", params("x", "I"), Ir.Type.I, List.of(),
                sw(v("x"), List.of(kase(List.of(Integer.MIN_VALUE, -3, 4), ret(i(1))), kase(List.of(7), ret(i(2))), kase(List.of(Integer.MAX_VALUE), ret(i(3)))),
                        code(ret(i(0)))));
        String text = funs(doc(m));
        String eq = "_root_.Java.icmpeq x ";
        assertTrue(text.contains("  if " + eq + "(-2147483648#32) || " + eq + "(-3#32) || " + eq + "4#32 then\n    .ok 1#32\n"
                + "  else if " + eq + "7#32 then\n    .ok 2#32\n"
                + "  else if " + eq + "2147483647#32 then\n    .ok 3#32\n"
                + "  else\n    .ok 0#32\n"), text);
    }

    @Test
    void aSwitchOnAnExpressionComputesItOnce() throws Exception {
        Ir.Lifted m = method("p.A#sw(I)I", params("x", "I"), Ir.Type.I, List.of(),
                sw(add(v("x"), i(1)), List.of(kase(List.of(1), ret(i(1))), kase(List.of(2), ret(i(2)))), code(ret(i(0)))));
        String text = funs(doc(m));
        assertTrue(text.contains("  let sel1 := _root_.Java.iadd x 1#32\n  if _root_.Java.icmpeq sel1 1#32 then\n"), text);
        assertEquals(1, count(text, "Java.iadd x 1#32"));
    }

    @Test
    void aSwitchWithNoCaseIsItsDefault() throws Exception {
        Ir.Lifted m = method("p.A#sw(I)I", params("x", "I"), Ir.Type.I, List.of(), sw(v("x"), List.of(), code(ret(i(5)))));
        assertTrue(funs(doc(m)).contains("def p.A.sw (x : " + I + ") : " + R + I + " := do\n  .ok 5#32\n"));
    }

    // ---- outlines, calls and recursion ----

    @Test
    void anOutlinedBlockIsAFunctionOfItsOwn() throws Exception {
        List<Ir.Code> body = code(when(cmp(Ir.CmpOp.icmpgt, v("x"), i(3)), code(outlined(0)), code(set("r", i(1)))), ret(v("r")));
        Ir.Lifted m = method("p.A#o(I)I", params("x", "I"), Ir.Type.I, List.of(local("r", Ir.Type.I)), body,
                List.of(new Ir.Outline(0, code(set("r", add(v("x"), i(5)))))));
        String text = funs(doc(m));
        assertTrue(text.contains("-- p.A#o(I)I outline 0\ndef p.A.o.outline0 (x : " + I + ") : " + R + I + " := do\n  let r := _root_.Java.iadd x 5#32\n  .ok r\n"), text);
        assertTrue(text.contains("  let r ← _root_.p.A.o.outline0 x\n"), text);
        assertFalse(text.contains("partial_fixpoint"), "an outline calls nothing that calls it back");
    }

    @Test
    void anOutlineThatEndsInALoopNothingLeavesCanOnlyReturn() throws Exception {
        // outline 0 is loop 0, which only a return leaves: the outline cannot complete, so its one way out is the return
        List<Ir.Code> loop = code(loop(0, when(cmp(Ir.CmpOp.icmpge, v("k"), v("x")), code(ret(v("k")))), set("k", add(v("k"), i(1)))));
        Ir.Lifted m = method("p.A#o(I)I", params("x", "I"), Ir.Type.I, List.of(local("k", Ir.Type.I)), code(set("k", i(0)), outlined(0)),
                List.of(new Ir.Outline(0, loop)));
        String text = funs(doc(m));
        assertTrue(text.contains("def p.A.o.outline0 (x : " + I + ") (k : " + I + ") : " + R + I + " := do\n"), text);
        assertFalse(text.contains("_root_.Nat"), "one way out, no tag:\n" + text);
    }

    @Test
    void aChainOfAThousandOutlinesIsEmittedWithoutAStackOverflow() throws Exception {
        int n = 1000;
        List<Ir.Outline> outlines = new ArrayList<>();
        for (int k = 0; k < n; k++) {
            List<Ir.Code> body = k + 1 < n
                    ? code(when(cmp(Ir.CmpOp.icmpgt, v("x"), i(k)), code(outlined(k + 1)), code(ret(i(k)))))
                    : code(ret(i(n)));
            outlines.add(new Ir.Outline(k, body));
        }
        // the body: one outline; the outlines are a chain, each cut from the arm of the one before
        Ir.Lifted m = method("p.A#chain(I)I", params("x", "I"), Ir.Type.I, List.of(), code(outlined(0)), outlines);
        // the first outline has to be hung from the body: an outline is a statement of the body
        String text = funs(doc(m));
        assertEquals(n, count(text, "\ndef p.A.chain.outline"), "one function for each outline");
        assertTrue(text.indexOf("def p.A.chain.outline999 ") < text.indexOf("def p.A.chain.outline0 "), "the callee comes first");
    }

    @Test
    void mutualRecursionIsOneBlockAndOtherFunctionsComeInDependencyOrder() throws Exception {
        Ir.Lifted even = method("p.A#even(I)I", params("n", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)),
                when(cmp(Ir.CmpOp.icmpeq, v("n"), i(0)), code(ret(i(1)))), setCall("t", "p.A#odd(I)I", sub(v("n"), i(1))), ret(v("t")));
        Ir.Lifted odd = method("p.A#odd(I)I", params("n", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)),
                when(cmp(Ir.CmpOp.icmpeq, v("n"), i(0)), code(ret(i(0)))), setCall("t", "p.A#even(I)I", sub(v("n"), i(1))), ret(v("t")));
        Ir.Lifted use = method("p.A#a(I)I", params("n", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)), setCall("t", "p.A#even(I)I", v("n")), ret(v("t")));
        String text = funs(doc(use, even, odd));
        // `a` calls `even`, which is in a block: the block first, then `a`; inside the block the functions name each other as they are made
        int block = text.indexOf("mutual\n-- p.A#even(I)I (javac)\ndef p.A.even ");
        assertTrue(block > 0, text);
        assertTrue(text.indexOf("\nend\n") > block && text.indexOf("def p.A.a ") > text.indexOf("\nend\n"), text);
        assertTrue(text.contains("  let t ← p.A.odd (_root_.Java.isub n 1#32)\n"), "inside the block: no _root_\n" + text);
        assertTrue(text.contains("  let t ← _root_.p.A.even n\n"), "outside it: from the root\n" + text);
        assertEquals(2, count(text, "\npartial_fixpoint\n"));
    }

    @Test
    void aParameterThatIsTheFirstComponentOfARecursiveNameIsRenamed() throws Exception {
        // `p.A.f` is called in its own definition without _root_; a local `p` would be read as the variable first
        Ir.Lifted f = method("p.A#f(II)I", params("p", "I", "q", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)),
                when(cmp(Ir.CmpOp.icmple, v("p"), i(0)), code(ret(v("q")))), setCall("t", "p.A#f(II)I", sub(v("p"), i(1)), add(v("q"), i(1))), ret(v("t")));
        Ir.Lifted g = method("p.A#g(II)I", params("p", "I", "q", "I"), Ir.Type.I, List.of(), ret(add(v("p"), v("q"))));
        String text = funs(doc(f, g));
        assertTrue(text.contains("def p.A.f (p_ : " + I + ") (q : " + I + ")"), "renamed in a recursive function:\n" + text);
        assertTrue(text.contains("def p.A.g (p : " + I + ") (q : " + I + ")"), "and only there:\n" + text);
    }

    // ---- fuel ----

    @Test
    void fuelModeGivesAFunctionInACycleItsFuelAndNoPartialFixpoint() throws Exception {
        Ir.Lifted m = method("p.A#sum(I)I", params("n", "I"), Ir.Type.I, List.of(local("s", Ir.Type.I), local("k", Ir.Type.I)),
                set("s", i(0)), set("k", i(0)),
                loop(0, when(cmp(Ir.CmpOp.icmpge, v("k"), v("n")), code(brk(0))), set("s", add(v("s"), v("k"))), set("k", add(v("k"), i(1)))),
                ret(v("s")));
        String text = funs(doc(m), LeanEmitter.Recursion.FUEL);
        assertTrue(text.contains("def «#fuel» : _root_.Nat := 1099511627776\n"), text);
        assertTrue(text.contains("def p.A.sum.loop0 (fuel : _root_.Nat) (n : " + I + ") (s : " + I + ") (k : " + I + ") : " + R + I
                + " :=\n  match fuel with\n  | 0 => _root_.JResult.div\n  | fuel + 1 => do\n"), text);
        assertTrue(text.contains("      p.A.sum.loop0 fuel n s k\n"), "a call inside the cycle passes what is left\n" + text);
        assertTrue(text.contains("  let s ← _root_.p.A.sum.loop0 _root_.«#fuel» n s k\n"), "a call from outside passes the constant\n" + text);
        assertFalse(text.contains("partial_fixpoint"));
    }

    @Test
    void aVariableCalledFuelIsRenamedInFuelMode() throws Exception {
        Ir.Lifted m = method("p.A#f(I)I", params("fuel", "I"), Ir.Type.I, List.of(), ret(v("fuel")));
        assertTrue(funs(doc(m), LeanEmitter.Recursion.FUEL).contains("def p.A.f (fuel_ : " + I + ")"));
        assertTrue(funs(doc(m), LeanEmitter.Recursion.FIXPOINT).contains("def p.A.f (fuel : " + I + ")"), "and only in fuel mode");
    }

    // ---- names ----

    /**
     * The function of a loop, of an outline and of a join is a name under the function of its method. A method that has the
     * name of one of them, or one under it, is a name under the function of that method too, so the rule of M1 (a function
     * may not lie under another, because Lean keeps those names for what it derives) refuses it first.
     */
    @Test
    void aMethodNamedLikeAFunctionOfALoopOrOfAnOutlineIsRefused() throws Exception {
        Ir.Lifted a = method("p.A#f(I)I", params("n", "I"), Ir.Type.I, List.of(), loop(0, when(cmp(Ir.CmpOp.icmple, v("n"), i(0)), code(brk(0))), set("n", sub(v("n"), i(1)))), ret(v("n")));
        // class p.A.f, method loop0: the function p.A.f.loop0, which is also the loop of p.A#f
        Ir.Lifted b = method("p.A.f#loop0(I)I", params("n", "I"), Ir.Type.I, List.of(), ret(v("n")));
        EmitException ex = assertThrows(EmitException.class, () -> LeanEmitter.emit(doc(a, b)));
        assertTrue(ex.getMessage().contains("would be p.A.f.loop0, a name under p.A.f, the function of p.A#f(I)I"), ex.getMessage());
        // one under the function of a loop
        Ir.Lifted c = method("p.A.f.loop0#eq_1(I)I", params("n", "I"), Ir.Type.I, List.of(), ret(v("n")));
        ex = assertThrows(EmitException.class, () -> LeanEmitter.emit(doc(a, c)));
        assertTrue(ex.getMessage().contains("a name under p.A.f"), ex.getMessage());
        // the same with an outline, and with a join in a cycle
        Ir.Lifted d = method("p.A.g#outline0(I)I", params("n", "I"), Ir.Type.I, List.of(), ret(v("n")));
        Ir.Lifted e = method("p.A#g(I)I", params("n", "I"), Ir.Type.I, List.of(), code(outlined(0)), List.of(new Ir.Outline(0, code(ret(v("n"))))));
        ex = assertThrows(EmitException.class, () -> LeanEmitter.emit(doc(d, e)));
        assertTrue(ex.getMessage().contains("would be p.A.g.outline0, a name under p.A.g"), ex.getMessage());
        // the loop is under its own method, which is no error
        LeanEmitter.emit(doc(a));
    }

    // ---- what is refused ----

    @Test
    void splitFilesIsStillRefused() throws Exception {
        EmitException ex = assertThrows(EmitException.class, () -> LeanEmitter.emit(Cf.doc(method("p.A#f()I", List.of(), Ir.Type.I, List.of(), ret(i(1)))),
                new LeanEmitter.Options(true)));
        assertTrue(ex.getMessage().contains("--split-files"), ex.getMessage());
    }

    @Test
    void theMapOfTheFilesIsInAFixedOrderAndTheTextIsAFunctionOfTheDocument() throws Exception {
        for (SpecExamples.Example ex : SpecExamples.loadM2().values()) {
            for (LeanEmitter.Recursion mode : LeanEmitter.Recursion.values()) {
                Map<String, String> one = LeanEmitter.emit(ex.document(), new LeanEmitter.Options(false, mode)).files();
                Map<String, String> two = LeanEmitter.emit(ex.document(), new LeanEmitter.Options(false, mode)).files();
                assertEquals(one, two);
                List<String> expected = new ArrayList<>(List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean", "Bridge.lean", "Main.lean"));
                // The hand-written m2-calls document records an absent Math.abs target, irrespective of today's lifter.
                if (ex.name().equals("m2-calls")) {
                    expected.add("JdkExternal_Template.lean");
                    assertEquals("""
                            -- Achates external template; entries are comments for user models.
                            -- callee detail: java.lang.Math#abs(I)I
                            -- reason: UNKNOWN_EXTERNAL
                            -- site: caller=p.A#hyp(I)I at=1 line=9
                            -- model: user supplies receiver, types, reads and writes
                            """, one.get("JdkExternal_Template.lean"));
                }
                assertEquals(expected, new ArrayList<>(one.keySet()));
            }
        }
    }

    private static int count(String text, String part) {
        int n = 0;
        for (int at = text.indexOf(part); at >= 0; at = text.indexOf(part, at + part.length())) {
            n++;
        }
        return n;
    }
}
