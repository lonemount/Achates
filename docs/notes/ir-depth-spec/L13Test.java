package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Scratch: the examples and formulas of docs/ir-spec.md L13, and three mutants of the rule that must be caught. */
class L13Test {
    private static void negs(MethodVisitor mv, int n) {
        for (int i = 0; i < n; i++) {
            mv.visitInsn(Opcodes.INEG);
        }
    }

    private static Ir.Lifted liftChain(int n, String desc) throws Exception {
        Asm asm = new Asm("c.C").method("m", desc, mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            negs(mv, n);
            mv.visitInsn(desc.endsWith("J") ? Opcodes.I2L : Opcodes.NOP);
            mv.visitInsn(desc.endsWith("J") ? Opcodes.LRETURN : Opcodes.IRETURN);
        });
        return Lift.lifted(asm.classes(), asm.id("m", desc));
    }

    @Test
    void aChainOfNegGetsFloorNMinusOneOver63Temporaries() throws Exception {
        int[] ns = {1, 2, 62, 63, 64, 65, 126, 127, 128, 189, 190, 191, 500, 1000, 4095, 65000};
        for (int n : ns) {
            Asm asm = new Asm("c.C").method("m", "(I)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                negs(mv, n);
                mv.visitInsn(Opcodes.IRETURN);
            });
            Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)I"));
            long temps = m.locals().stream().filter(l -> l.name().startsWith("t")).count();
            assertEquals((n - 1) / 63, temps, "n = " + n);
            assertTrue(DeepRandomTest.maxDepth(m) <= 64, "n = " + n);
            assertEquals(temps + 1, m.body().size(), "n = " + n);
            assertTrue(IrValidator.validate(IrWriter.write(new Ir.Document(List.of(m)))).isEmpty());
            if (n <= 1000 || n == 65000) {
                Jvm.agree(asm.classes(), asm.id("m", "(I)I"), 40);
            }
        }
    }

    @Test
    void exampleOneDeepDivisorIsStoredThenChecked() throws Exception {
        Asm asm = new Asm("c.C").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            negs(mv, 63);
            mv.visitInsn(Opcodes.IDIV);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(II)I"));
        assertEquals(3, m.body().size());
        Ir.Assign store = (Ir.Assign) m.body().get(0);
        assertEquals("t1", store.local());
        assertEquals(64, DeepRandomTest.depth(store.value()));
        Ir.CheckDivisor check = (Ir.CheckDivisor) m.body().get(1);
        assertEquals(new Ir.Load(new Ir.LocalPlace("t1")), check.divisor());
        Ir.Binop node = (Ir.Binop) ((Ir.Return) m.body().get(2)).value();
        assertEquals(new Ir.Load(new Ir.LocalPlace("p0")), node.left());
        assertEquals(check.divisor(), node.right());
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 1000);
    }

    @Test
    void exampleOneBDeepDividendShallowDivisor() throws Exception {
        Asm asm = new Asm("c.C").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            negs(mv, 63);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IDIV);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(II)I"));
        assertEquals(3, m.body().size());
        assertEquals("t1", ((Ir.Assign) m.body().get(0)).local());
        assertEquals(new Ir.Load(new Ir.LocalPlace("p1")), ((Ir.CheckDivisor) m.body().get(1)).divisor());
        Ir.Binop node = (Ir.Binop) ((Ir.Return) m.body().get(2)).value();
        assertEquals(new Ir.Load(new Ir.LocalPlace("t1")), node.left());
        assertEquals(new Ir.Load(new Ir.LocalPlace("p1")), node.right());
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 1000);
    }

    @Test
    void bothOperandsDeepLeftStoredFirst() throws Exception {
        Asm asm = new Asm("c.C").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            negs(mv, 63);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            negs(mv, 63);
            mv.visitInsn(Opcodes.IDIV);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(II)I"));
        assertEquals(4, m.body().size());
        Ir.Assign first = (Ir.Assign) m.body().get(0);
        Ir.Assign second = (Ir.Assign) m.body().get(1);
        assertEquals("t1", first.local());
        assertEquals("t2", second.local());
        assertEquals(new Ir.Load(new Ir.LocalPlace("p0")), leaf(first.value()));
        assertEquals(new Ir.Load(new Ir.LocalPlace("p1")), leaf(second.value()));
        assertEquals(new Ir.Load(new Ir.LocalPlace("t2")), ((Ir.CheckDivisor) m.body().get(2)).divisor());
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 1000);
    }

    private static Ir.Expr leaf(Ir.Expr e) {
        while (e instanceof Ir.Unop u) {
            e = u.arg();
        }
        return e;
    }

    @Test
    void exampleThreeToBoolOverADeepEntry() throws Exception {
        Asm asm = new Asm("c.C").method("m", "(I)Z", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            negs(mv, 63);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)Z"));
        assertEquals(2, m.body().size());
        assertEquals("t1", ((Ir.Assign) m.body().get(0)).local());
        Ir.Return r = (Ir.Return) m.body().get(1);
        assertEquals(new Ir.Conv(Ir.ConvOp.toBool, new Ir.Load(new Ir.LocalPlace("t1"))), r.value());
        Jvm.agree(asm.classes(), asm.id("m", "(I)Z"), 100);
        // depth 63 is not stored
        Asm asm63 = new Asm("c.C").method("m", "(I)Z", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            negs(mv, 62);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals(1, Lift.lifted(asm63.classes(), asm63.id("m", "(I)Z")).body().size());
    }

    // ---- mutants of the rule: each must be caught by the lifter's own validation or by the examples above ----

    @Test
    void mutantNoStoresIsCaught() throws Exception {
        Translator.MUTANT_SKIP_L13 = true;
        try {
            Asm asm = new Asm("c.C").method("m", "(I)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                negs(mv, 100);
                mv.visitInsn(Opcodes.IRETURN);
            });
            // 100 negs = depth 101 without stores: V-SYN-4
            assertThrows(LiftFailure.class, () -> Lift.lifted(asm.classes(), asm.id("m", "(I)I")));
        } finally {
            Translator.MUTANT_SKIP_L13 = false;
        }
    }
}
