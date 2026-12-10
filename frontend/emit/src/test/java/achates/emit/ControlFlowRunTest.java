package achates.emit;

import static achates.emit.Cf.add;
import static achates.emit.Cf.brk;
import static achates.emit.Cf.call;
import static achates.emit.Cf.cmp;
import static achates.emit.Cf.code;
import static achates.emit.Cf.i;
import static achates.emit.Cf.kase;
import static achates.emit.Cf.local;
import static achates.emit.Cf.loop;
import static achates.emit.Cf.method;
import static achates.emit.Cf.params;
import static achates.emit.Cf.ret;
import static achates.emit.Cf.set;
import static achates.emit.Cf.setCall;
import static achates.emit.Cf.sub;
import static achates.emit.Cf.sw;
import static achates.emit.Cf.v;
import static achates.emit.Cf.when;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.value.Value;
import achates.value.ValueCodec;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * Control flow built against {@code lean/} and run, one package for each mode ({@code partial_fixpoint} and fuel): the
 * examples of M2 in {@code docs/ir-spec.md} (branches, switches, loops with several exits, recursion, outlined blocks), run on
 * edge and small values and compared with the JVM (the Java source of an example is compiled here) and with the interpreter of
 * section 4; and the shapes that the text tests cannot show (docs/notes/emitter-m2.md):
 * <ul>
 *   <li>a method with no parameter that never ends, next to methods that answer: a function without a parameter is a constant
 *       of the compiled program, evaluated when it starts, so without the unit parameter the executable would stop before it read
 *       a line, for every method of the package;
 *   <li>a recursive method whose parameter is the first component of its name ({@code p} in {@code p.A.f}), which a recursive
 *       reference without {@code _root_} would read as the variable;
 *   <li>eighteen if/else in a row in a loop: with a local function for each join point Lean's proof of monotonicity copies each
 *       one at every jump (twelve in a row 8 s, eighteen minutes); a function of the block for each makes no copy, and the
 *       build of the whole package is limited to 150 s;
 *   <li>two million iterations in 256 KB of stack: every jump is a tail call;
 *   <li>a switch of 200 cases;
 *   <li>a {@code continue} of an outer loop from an inner loop that writes a variable which only the head of the outer loop reads,
 *       and a variable that one branch assigns and the join after the next branch reads (the two shapes of {@link ControlFlowTest}).
 * </ul>
 */
class ControlFlowRunTest {
    @Test
    void controlFlowRunsWithPartialFixpoint(@TempDir Path work) throws Exception {
        run(work, LeanEmitter.Recursion.FIXPOINT);
    }

    @Test
    void controlFlowRunsWithFuel(@TempDir Path work) throws Exception {
        run(work, LeanEmitter.Recursion.FUEL);
    }

    // ---- the shapes ----

    private static Ir.Lifted spin() {
        return method("h.H#spin()I", List.of(), Ir.Type.I, List.of(), loop(0));
    }

    private static Ir.Lifted viaSpin() {
        return method("h.H#viaSpin()I", List.of(), Ir.Type.I, List.of(local("t", Ir.Type.I)), setCall("t", "h.H#spin()I"), ret(v("t")));
    }

    private static Ir.Lifted id() {
        return method("h.H#id(I)I", params("x", "I"), Ir.Type.I, List.of(), ret(v("x")));
    }

    private static Ir.Lifted guarded() {
        return method("h.H#guarded(I)I", params("x", "I"), Ir.Type.I, List.of(),
                when(cmp(Ir.CmpOp.icmpeq, v("x"), i(0)), code(call("h.H#spin()I"))), ret(v("x")));
    }

    /** {@code p.A.f} is named in its own definition: the parameter {@code p} must not hide it. */
    private static Ir.Lifted recursiveWithP() {
        return method("p.A#f(II)I", params("p", "I", "q", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)),
                when(cmp(Ir.CmpOp.icmple, v("p"), i(0)), code(ret(v("q")))),
                setCall("t", "p.A#f(II)I", sub(v("p"), i(1)), add(v("q"), v("p"))), ret(v("t")));
    }

    private static Ir.Lifted diamonds() {
        List<Ir.Code> body = new ArrayList<>();
        body.add(when(cmp(Ir.CmpOp.icmpge, v("k"), v("n")), code(brk(0))));
        for (int c = 0; c < 18; c++) {
            body.add(when(cmp(Ir.CmpOp.icmpgt, v("x"), i(c)), code(set("x", add(v("x"), i(c + 1)))), code(set("x", sub(v("x"), i(1))))));
        }
        body.add(set("k", add(v("k"), i(1))));
        return method("h.H#diamonds(II)I", params("n", "I", "x", "I"), Ir.Type.I, List.of(local("k", Ir.Type.I)),
                set("k", i(0)), new Ir.Loop(0, body), ret(v("x")));
    }

    /** {@code for (k = 0; k < n; k++) { if (k % 3 != 0) s += k; }} */
    private static Ir.Lifted count() {
        return method("h.H#count(I)I", params("n", "I"), Ir.Type.I, List.of(local("s", Ir.Type.I), local("k", Ir.Type.I), local("r", Ir.Type.I)),
                set("s", i(0)), set("k", i(0)),
                loop(0, when(cmp(Ir.CmpOp.icmpge, v("k"), v("n")), code(brk(0))),
                        Cf.check(i(3)), set("r", Samples.bin(Ir.BinOp.irem, v("k"), i(3))),
                        when(cmp(Ir.CmpOp.icmpne, v("r"), i(0)), code(set("s", add(v("s"), v("k"))))),
                        set("k", add(v("k"), i(1)))),
                ret(v("s")));
    }

    private static Ir.Lifted switch200() {
        List<Ir.Case> cases = new ArrayList<>();
        for (int k = 0; k < 200; k++) {
            cases.add(kase(List.of(k * 3 - 100), ret(i(k + 1000))));
        }
        return method("h.H#sw(I)I", params("x", "I"), Ir.Type.I, List.of(), sw(v("x"), cases, code(ret(i(-1)))));
    }

    private void run(Path work, LeanEmitter.Recursion mode) throws Exception {
        Map<String, Ir.Method> methods = new HashMap<>();
        Map<String, Method> jvm = new HashMap<>();
        int k = 0;
        for (SpecExamples.Example ex : SpecExamples.loadM2().values()) {
            // Each example is a class p.A; several of them are in one package here, under classes of their own.
            String cls = "e" + k++ + ".A#";
            Ir.Document doc = IrReader.read(ex.json().replace("\"p.A#", "\"" + cls).getBytes(StandardCharsets.UTF_8));
            Class<?> compiled = ex.source().isEmpty() ? null : Harness.compile(work, ex.name(), ex.source());
            for (Ir.Method m : doc.methods()) {
                assertTrue(methods.put(m.id(), m) == null, "duplicate id " + m.id());
                if (m instanceof Ir.Lifted l && compiled != null) {
                    jvm.put(l.id(), Harness.jvmMethod(compiled, l));
                }
            }
        }
        List<Ir.Lifted> shapes = List.of(spin(), viaSpin(), id(), guarded(), recursiveWithP(), diamonds(), count(), switch200(),
                ControlFlowTest.continueOfAnOuterLoop(), ControlFlowTest.assignedInABranchAndReadAfterAnother());
        for (Ir.Lifted m : shapes) {
            assertTrue(methods.put(m.id(), m) == null, "duplicate id " + m.id());
        }
        Ir.Document doc = Samples.document(new ArrayList<>(methods.values()));
        Emitted emitted = LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode));
        List<String> liftedIds = doc.methods().stream().filter(m -> m instanceof Ir.Lifted).map(Ir.Method::id).toList();
        assertEquals(liftedIds, emitted.methods().stream().map(Emitted.Method::id).toList());

        try (LeanScratch scratch = LeanScratch.build(emitted, 150)) {
            assertEquals(liftedIds, scratch.list());
            int rows = 0;
            int[] threw = new int[1];
            for (Ir.Method im : doc.methods()) {
                if (!(im instanceof Ir.Lifted m) || m.id().equals("h.H#spin()I") || m.id().equals("h.H#viaSpin()I")) {
                    continue; // these two do not end: only the others show that the package starts
                }
                List<List<Value>> r = Harness.loopsOrCalls(m)
                        ? Samples.smallRows(Harness.paramTypes(m), 400, 0xC0DE + m.id().hashCode(), Harness.calls(m))
                        : Samples.rows(Harness.paramTypes(m), 400, 0xC0DE + m.id().hashCode());
                if (m.id().equals("h.H#count(I)I")) {
                    r = List.of(List.of(new Value.Int(0)), List.of(new Value.Int(1)), List.of(new Value.Int(10)), List.of(new Value.Int(1000)));
                } else if (m.id().equals("h.H#guarded(I)I")) {
                    r = List.of(List.of(new Value.Int(1)), List.of(new Value.Int(-1)), List.of(new Value.Int(99))); // not 0: that calls spin
                } else if (m.id().equals("h.H#sw(I)I")) {
                    r = new ArrayList<>();
                    for (int x = -105; x < 500; x += 7) {
                        r.add(List.of(new Value.Int(x)));
                    }
                }
                rows += Harness.compare(scratch, doc, m, jvm.get(m.id()), r, threw);
            }
            assertTrue(rows > 1000, "rows run: " + rows);

            // 2,000,000 iterations in 256 KB of stack: a frame for each iteration would need 100 MB
            LeanScratch.Proc p = scratch.serveOnStack("h.H#count(I)I", List.of(ValueCodec.encodeInput(List.of(new Value.Int(2_000_000)))), 256, 120);
            long s = 0;
            for (int q = 0; q < 2_000_000; q++) {
                s += q % 3 != 0 ? q : 0;
            }
            assertEquals(0, p.exit(), mode + ": " + p.err());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + (int) s + ",\"post\":[]}\n", p.out(), mode.toString());
        }
    }
}
