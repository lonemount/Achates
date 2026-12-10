import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.List;
import java.util.Optional;

/**
 * M6-T4b reviewer step (the sets brought to the IR as docs/ir-spec.md 2.6.1, 3.2.4 and 3.3 now define it): the forms of M6 that
 * {@link Blocks} prints, measures and keeps out of its M1/M2 interpreter, on hand-built nodes, since no lifter writes them before the
 * activation (M6-T4c). The expected texts are read from the text: a tag test prints its members {@code k}, {@code class}, {@code arg} in
 * 3.2.4's order; its depth is 1 plus its operand's; a narrowing assign prints {@code narrow} after the value and before the line, where
 * section 9 places the member; both put a block form outside the M2 readings ({@link Blocks#m3Form}); the interpreter names the test as
 * M6's instead of evaluating it, since its state holds no object. Prints {@code ok} lines and {@code FAIL} lines, then the count.
 */
public final class M6Forms {
    private M6Forms() {}

    static int fails = 0;
    static void check(String what, Object got, Object want) {
        if (want.equals(got)) System.out.println("ok   " + what);
        else { System.out.println("FAIL " + what + ": got " + got + ", want " + want); fails++; }
    }

    public static void main(String[] args) {
        Ir.Expr s = new Ir.Load(new Ir.LocalPlace("s"));
        Ir.Test test = new Ir.Test("p.A", s);
        check("a tag test prints (test <class> <arg>)", Blocks.expr(test), "(test p.A (load s))");
        check("a tag test in a comparison", Blocks.cond(new Ir.Cmp(Ir.CmpOp.icmpeq, new Ir.Const(Ir.Type.I, "1"), test)), "(icmpeq (const I 1) (test p.A (load s)))");
        check("3.2.4: the depth of a test is 1 plus the depth of arg", Blocks.depth(test), 2);
        check("3.2.4: the depth through a negation", Blocks.depth(new Ir.Test("p.A", new Ir.Unop(Ir.UnOp.ineg, s))), 3);
        Ir.Assign narrow = new Ir.Assign("y", new Ir.Load(new Ir.LocalPlace("x")), true, Optional.of(3));
        check("3.3: a narrowing assign prints narrow after the value and before the line", Blocks.stmt(narrow), "assign y := (load x) narrow line 3");
        check("an ordinary assign prints as before", Blocks.stmt(new Ir.Assign("y", new Ir.Load(new Ir.LocalPlace("x")), Optional.of(3))), "assign y := (load x) line 3");
        Ir.Assign t = new Ir.Assign("t", test, Optional.empty());
        check("a test assigned prints as a statement", Blocks.stmt(t), "assign t := (test p.A (load s))");
        // the forms are M6's: outside the interpreter and the checks written for M1 and M2 (a class-typed local puts the method outside already;
        // the statement and the word are named so that the boundary is the text's)
        BlockForm.Lifted withTest = lifted(List.of(new Ir.Local("s", Ir.Type.valueOf("Lp/A;")), new Ir.Local("t", Ir.Type.I)), List.of(t, new Ir.Return(new Ir.Load(new Ir.LocalPlace("t")), Optional.empty())));
        check("a block form with a test is outside the M2 readings", Blocks.m3Form(withTest), true);
        BlockForm.Lifted withNarrow = lifted(List.of(new Ir.Local("x", Ir.Type.I), new Ir.Local("y", Ir.Type.I)), List.of(narrow, new Ir.Return(new Ir.Load(new Ir.LocalPlace("y")), Optional.empty())));
        check("a block form with a narrowing is outside the M2 readings (by the statement, whatever the types)", Blocks.m3Form(withNarrow), true);
        BlockForm.Lifted plain = lifted(List.of(new Ir.Local("x", Ir.Type.I), new Ir.Local("y", Ir.Type.I)), List.of(new Ir.Assign("y", new Ir.Load(new Ir.LocalPlace("x")), Optional.empty()), new Ir.Return(new Ir.Load(new Ir.LocalPlace("y")), Optional.empty())));
        check("the same block form without the narrowing is M2's", Blocks.m3Form(plain), false);
        String msg;
        try { Blocks.eval(test, new java.util.HashMap<>()); msg = "no exception"; }
        catch (IllegalStateException e) { msg = e.getMessage(); }
        check("the M1/M2 interpreter names a test as M6's", msg.startsWith("a construct of M6 (3.2.4"), true);
        System.out.println("M6Forms: " + fails + " failed");
        if (fails != 0) System.exit(1);
    }

    static BlockForm.Lifted lifted(List<Ir.Local> locals, List<Ir.Code> statements) {
        return new BlockForm.Lifted("p.A#f()I", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.I, false, false), locals,
                List.of(new BlockForm.Block(0, 0, Optional.empty(), statements, new BlockForm.Exit())));
    }
}
