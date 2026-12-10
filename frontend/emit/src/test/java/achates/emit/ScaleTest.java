package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Large methods: how many statements, how many divisions and how many of the deepest expressions the generated code can have
 * before Lean's elaborator gives up (the option {@code maxRecDepth} of a generated {@code Funs}). An expression is at most
 * {@link #MAX_DEPTH} deep, the bound of docs/ir-spec.md (decision "IR expression depth", rule V-SYN-4): a longer formula is
 * many statements, as the lifter writes it, so the tests spread the work over statements too. The sizes are the largest
 * that were tried and built (docs/notes/emitter.md has the limits found). Deep tier: each build takes seconds.
 */
@Tag("deep")
class ScaleTest {
    /** N of the decision "IR expression depth": the deepest expression a valid document has. */
    static final int MAX_DEPTH = 64;
    /** Divisions in one statement's expression: a chain of this many has depth this + 1, inside the bound. */
    static final int DIVISIONS_PER_STATEMENT = 60;

    static int statements = Integer.getInteger("achates.scale.statements", 3000);
    /** Statements that each assign an expression of the greatest valid depth. */
    static int deepStatements = Integer.getInteger("achates.scale.deep", 40);
    static int divisions = Integer.getInteger("achates.scale.divisions", 600);

    /** Depth as the decision defines it: a constant or a load is 1, a node is 1 plus its deepest operand. */
    static int depth(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> 1;
            case Ir.Load l -> 1;
            case Ir.Unop u -> 1 + depth(u.arg());
            case Ir.Conv c -> 1 + depth(c.arg());
            case Ir.Binop b -> 1 + Math.max(depth(b.left()), depth(b.right()));
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    private static Ir.Stmt checked(Ir.Stmt s) {
        Ir.Expr e = switch (s) {
            case Ir.Assign a -> a.value();
            case Ir.CheckDivisor c -> c.divisor();
            case Ir.Return r -> r.value();
            case Ir.Throw t -> throw new IllegalStateException("a construct of M4 reaches a test written for M1 and M2: " + t);
        };
        assertTrue(depth(e) <= MAX_DEPTH, "an expression of depth " + depth(e) + " is over the bound of " + MAX_DEPTH);
        return s;
    }

    private static Ir.Lifted longChain() {
        // x := x + 1; x := x * 3 ^ y; ... n statements, then return x
        List<Ir.Stmt> body = new ArrayList<>();
        for (int i = 0; i < statements; i++) {
            Ir.BinOp op = switch (i % 4) {
                case 0 -> Ir.BinOp.iadd;
                case 1 -> Ir.BinOp.imul;
                case 2 -> Ir.BinOp.ixor;
                default -> Ir.BinOp.ishl;
            };
            body.add(new Ir.Assign("x", new Ir.Binop(op, Samples.load("x"), i % 4 == 3 ? Samples.ci(i % 40) : Samples.load("y")), Optional.of(1 + i % 60000)));
        }
        body.add(Samples.ret(Samples.load("x")));
        body.forEach(ScaleTest::checked);
        return new Ir.Lifted("s.Big#chain(II)I", Ir.Compiler.javac, List.of(Samples.param("x", Ir.Type.I), Samples.param("y", Ir.Type.I)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(), body);
    }

    /** An expression of the greatest valid depth over x and y; it leans left for an even k and right for an odd one. */
    private static Ir.Expr deepTree(int k) {
        Ir.Expr e = Samples.load("x");
        for (int i = 0; i < MAX_DEPTH - 1; i++) {
            Ir.BinOp op = i % 2 == 0 ? Ir.BinOp.iadd : Ir.BinOp.ixor;
            Ir.Expr other = i % 3 == 0 ? Samples.load("y") : Samples.ci(i + k);
            e = k % 2 == 0 ? new Ir.Binop(op, e, other) : new Ir.Binop(op, other, e);
        }
        assertEquals(MAX_DEPTH, depth(e));
        return e;
    }

    /** {@code n} statements x := tree of depth 64, then return x. */
    private static Ir.Lifted deepExpr(String id, int n) {
        List<Ir.Stmt> body = new ArrayList<>();
        for (int k = 0; k < n; k++) {
            body.add(new Ir.Assign("x", deepTree(k), Optional.of(1 + k)));
        }
        body.add(Samples.ret(Samples.load("x")));
        body.forEach(ScaleTest::checked);
        return new Ir.Lifted(id, Ir.Compiler.javac, List.of(Samples.param("x", Ir.Type.I), Samples.param("y", Ir.Type.I)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(), body);
    }

    private static Ir.Lifted manyDivisions() {
        // one check of y, then t := ((x / y) % y) / y ... of 60 divisions, t := ((t / y) % y) ... and so on: 600 divisions in 10 statements
        List<Ir.Stmt> body = new ArrayList<>();
        body.add(Samples.check(Samples.load("y")));
        for (int start = 0; start < divisions; start += DIVISIONS_PER_STATEMENT) {
            Ir.Expr e = Samples.load(start == 0 ? "x" : "t");
            for (int i = start; i < Math.min(divisions, start + DIVISIONS_PER_STATEMENT); i++) {
                e = new Ir.Binop(i % 2 == 0 ? Ir.BinOp.idiv : Ir.BinOp.irem, e, Samples.load("y"));
            }
            body.add(Samples.set("t", e));
        }
        body.add(Samples.ret(Samples.load("t")));
        body.forEach(ScaleTest::checked);
        return new Ir.Lifted("s.Big#divs(II)I", Ir.Compiler.javac, List.of(Samples.param("x", Ir.Type.I), Samples.param("y", Ir.Type.I)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("t", Ir.Type.I)), body);
    }

    private static Emitted emit(List<Ir.Lifted> ms) throws Exception {
        return LeanEmitter.emit(new Ir.Document(new ArrayList<>(ms.stream().map(m -> (Ir.Method) m).sorted((a, b) -> Samples.UTF8.compare(a.id(), b.id())).toList())));
    }

    /** Every method of {@code ms} on five rows, through the built executable, against the interpreter of the spec. */
    private static void agree(LeanScratch s, List<Ir.Lifted> ms) throws Exception {
        for (Ir.Lifted m : ms) {
            List<String> in = new ArrayList<>();
            List<List<Value>> rows = new ArrayList<>();
            for (int[] xy : new int[][] {{5, 3}, {-7, 2}, {Integer.MIN_VALUE, -1}, {123456789, 0}, {1, 1}}) {
                List<Value> r = List.of(new Value.Int(xy[0]), new Value.Int(xy[1]));
                rows.add(r);
                in.add(ValueCodec.encodeInput(r));
            }
            LeanScratch.Proc p = s.serve(m.id(), in);
            assertEquals(0, p.exit(), p.err());
            String[] out = p.out().split("\n");
            for (int i = 0; i < rows.size(); i++) {
                Outcome expected = IrInterp.run(m, rows.get(i));
                assertEquals(ValueCodec.encodeOutcome(expected), out[i], m.id() + " on " + in.get(i));
            }
        }
    }

    @Test
    void largeMethodsBuildAndAgreeWithTheInterpreter() throws Exception {
        List<Ir.Lifted> ms = List.of(manyDivisions(), deepExpr("s.Big#deep(II)I", deepStatements), longChain());
        Emitted e = emit(ms);
        long t0 = System.nanoTime();
        try (LeanScratch s = LeanScratch.build(e)) {
            System.out.println("large methods: built in " + (System.nanoTime() - t0) / 1_000_000 + " ms");
            agree(s, ms);
        }
    }

    /**
     * The bound of 64 is chosen so that an expression needs no option (docs/notes/ir-depth-lean.md): the file is built with
     * the {@code maxRecDepth} line of {@code Funs} removed, which leaves Lean's default of 512.
     */
    @Test
    void theGreatestValidDepthBuildsAtLeansDefaultOption() throws Exception {
        List<Ir.Lifted> ms = List.of(deepExpr("s.Big#deep(II)I", 4));
        Emitted e = emit(ms);
        Map<String, String> files = new LinkedHashMap<>(e.files());
        String option = "set_option maxRecDepth " + LeanEmitter.MAX_REC_DEPTH + "\n";
        assertTrue(files.get("Funs.lean").contains(option));
        files.put("Funs.lean", files.get("Funs.lean").replace(option, ""));
        try (LeanScratch s = LeanScratch.build(new Emitted(files, e.methods(), e.notEmitted()))) {
            agree(s, ms);
        }
    }
}
