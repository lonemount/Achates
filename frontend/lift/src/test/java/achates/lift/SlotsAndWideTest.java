package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Opcodes;

/**
 * One IR local for each pair (slot, type) (L1): a slot that holds another type later is another local, a {@code long}
 * that overwrites the half of a neighbour ends it, and {@code wide} slots and deltas are no different. Assembled classes
 * carry no debug names, so the names are the fallbacks ({@code l<slot>}, made unique).
 */
@Tag("fast")
class SlotsAndWideTest {
    @Test
    void aSlotUsedAtTwoTypesIsTwoLocals() throws Exception {
        Asm asm = new Asm("a.S").method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ISTORE, 1); // (1, int)
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.I2L);
            mv.visitVarInsn(Opcodes.LSTORE, 1); // (1, long): slots 1 and 2; the int in slot 1 is gone on the JVM
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ISTORE, 2); // (2, int): the second half of the long, overwritten
            mv.visitVarInsn(Opcodes.LLOAD, 1); // illegal now! slot 2 was overwritten: not used below
            mv.visitInsn(Opcodes.POP2);
            mv.visitVarInsn(Opcodes.ILOAD, 2);
            mv.visitInsn(Opcodes.IRETURN);
        });
        // The method above does not verify (the lload of a long whose second half was overwritten): a failure, not a model.
        org.junit.jupiter.api.Assertions.assertThrows(LiftFailure.class, () -> Lift.method(asm.classes(), asm.id("m", "(I)I")));

        Asm ok = new Asm("a.S").method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ISTORE, 1); // (1, int)
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.I2L);
            mv.visitVarInsn(Opcodes.LSTORE, 1); // (1, long)
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ISTORE, 2); // (2, int)
            mv.visitVarInsn(Opcodes.ILOAD, 2);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IADD);
            mv.visitVarInsn(Opcodes.ISTORE, 1); // (1, int) again: the first local
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 2);
            mv.visitInsn(Opcodes.IMUL);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(ok.classes(), ok.id("m", "(I)I"));
        assertEquals(List.of("l1:I", "l1_1:J", "l2:I"), Lift.locals(m));
        assertEquals("l1 := p0; l1_1 := i2l(p0); l2 := p0; l1 := (l2 + p0); return (l1 * l2)", Lift.show(m));
        Jvm.agree(ok.classes(), ok.id("m", "(I)I"), 100);
    }

    @Test
    void aLongThatOverwritesTheHalfOfANeighbourEndsIt() throws Exception {
        // long at slots 1-2, then a long at slots 2-3: the first long is gone; its IR local keeps its value and is not read
        Asm asm = new Asm("a.S").method("m", "(JJ)J", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitVarInsn(Opcodes.LSTORE, 4); // (4, long)
            mv.visitVarInsn(Opcodes.LLOAD, 2);
            mv.visitVarInsn(Opcodes.LSTORE, 5); // (5, long): slots 5-6, overwriting the second half of the long at 4-5
            mv.visitVarInsn(Opcodes.LLOAD, 5);
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitInsn(Opcodes.LADD);
            mv.visitInsn(Opcodes.LRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(JJ)J"));
        assertEquals(List.of("l4:J", "l5:J"), Lift.locals(m));
        Jvm.agree(asm.classes(), asm.id("m", "(JJ)J"), 500);
    }

    @Test
    void aBooleanParametersSlotIsTheIntCopy() throws Exception {
        // a store into the slot of a Z parameter targets its copy, never the parameter (L7)
        Asm asm = new Asm("a.Z").method("m", "(ZI)Z", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ISTORE, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(ZI)Z"));
        assertEquals(List.of("p0_1:I"), Lift.locals(m));
        assertEquals("p0_1 := ofBool(p0); p0_1 := p1; return toBool(p0_1)", Lift.show(m));
        Jvm.agree(asm.classes(), asm.id("m", "(ZI)Z"), 200);
    }

    @Test
    void wideSlotsAndDeltas() throws Exception {
        Asm asm = new Asm("a.W").method("m", "(IJ)J", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ISTORE, 300); // istore_w
            mv.visitIincInsn(300, 1000); // iinc_w
            mv.visitIincInsn(300, -129); // iinc_w: the delta does not fit a byte
            mv.visitIincInsn(300, -128); // iinc: a wide slot needs the wide form whatever the delta
            mv.visitVarInsn(Opcodes.LLOAD, 1);
            mv.visitVarInsn(Opcodes.LSTORE, 301); // lstore_w
            mv.visitVarInsn(Opcodes.LLOAD, 301); // lload_w
            mv.visitVarInsn(Opcodes.ILOAD, 300); // iload_w
            mv.visitInsn(Opcodes.I2L);
            mv.visitInsn(Opcodes.LADD);
            mv.visitInsn(Opcodes.LRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(IJ)J"));
        assertEquals(List.of("l300:I", "l301:J"), Lift.locals(m));
        assertEquals("l300 := p0; l300 := (l300 + 1000); l300 := (l300 + -129); l300 := (l300 + -128); l301 := p1; return (l301 + i2l(l300))", Lift.show(m));
        Jvm.agree(asm.classes(), asm.id("m", "(IJ)J"), 500);
    }

    @Test
    void theImmediatesOfIincAreSignExtended() throws Exception {
        Asm asm = new Asm("a.I").method("m", "(I)I", mv -> {
            for (int d : new int[] {127, -128, 128, -129, 32767, -32768, 0, 1, -1}) {
                mv.visitIincInsn(0, d);
            }
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)I"));
        List<String> deltas = new java.util.ArrayList<>();
        for (Ir.Stmt s : m.body()) {
            if (s instanceof Ir.Assign a && a.value() instanceof Ir.Binop b && b.right() instanceof Ir.Const c) {
                deltas.add(c.value());
            }
        }
        assertEquals(List.of("127", "-128", "128", "-129", "32767", "-32768", "0", "1", "-1"), deltas);
        Jvm.agree(asm.classes(), asm.id("m", "(I)I"), 100);
    }

    @Test
    void constantsAreSpelledAsTheirDecimalValueAtBothEndsOfEveryRange() throws Exception {
        Asm asm = new Asm("a.C").method("m", "()J", mv -> {
            int[] ints = {-1, 0, 5, 6, -128, 127, -129, 128, -32768, 32767, -32769, 32768, Integer.MIN_VALUE, Integer.MAX_VALUE};
            mv.visitInsn(Opcodes.LCONST_0);
            for (int v : ints) {
                pushInt(mv, v);
                mv.visitInsn(Opcodes.I2L);
                mv.visitInsn(Opcodes.LADD);
            }
            for (long v : new long[] {0, 1, 2, -1, Long.MIN_VALUE, Long.MAX_VALUE, 4294967296L}) {
                if (v == 0 || v == 1) {
                    mv.visitInsn(Opcodes.LCONST_0 + (int) v);
                } else {
                    mv.visitLdcInsn(v);
                }
                mv.visitInsn(Opcodes.LADD);
            }
            mv.visitInsn(Opcodes.LRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "()J"));
        String shown = Lift.show(m);
        for (String c : List.of("-1", "0", "5", "6", "-128", "127", "-129", "128", "-32768", "32767", "-32769", "32768", "-2147483648", "2147483647",
                "9223372036854775807L", "-9223372036854775808L", "4294967296L")) {
            assertTrue(shown.contains(c), c + " in " + shown);
        }
        assertEquals(1, Jvm.agree(asm.classes(), asm.id("m", "()J"), 1));
    }

    private static void pushInt(org.objectweb.asm.MethodVisitor mv, int v) {
        if (v >= -1 && v <= 5) {
            mv.visitInsn(Opcodes.ICONST_0 + v);
        } else if (v >= Byte.MIN_VALUE && v <= Byte.MAX_VALUE) {
            mv.visitIntInsn(Opcodes.BIPUSH, v);
        } else if (v >= Short.MIN_VALUE && v <= Short.MAX_VALUE) {
            mv.visitIntInsn(Opcodes.SIPUSH, v);
        } else {
            mv.visitLdcInsn(v);
        }
    }

    @Test
    void theJvmFactsTheseTestsRestOn() {
        Map<String, byte[]> c = new Asm("a.K").method("m", "()I", mv -> {
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        }).classes();
        assertEquals(1, c.size());
    }
}
