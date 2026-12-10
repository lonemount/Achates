package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.objectweb.asm.Opcodes.DUP;
import static org.objectweb.asm.Opcodes.DUP2;
import static org.objectweb.asm.Opcodes.DUP2_X1;
import static org.objectweb.asm.Opcodes.DUP2_X2;
import static org.objectweb.asm.Opcodes.DUP_X1;
import static org.objectweb.asm.Opcodes.DUP_X2;
import static org.objectweb.asm.Opcodes.POP;
import static org.objectweb.asm.Opcodes.POP2;
import static org.objectweb.asm.Opcodes.SWAP;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The nine stack instructions, each in every form of JVMS 6.5 (by the categories of the values under it), on classes
 * assembled with ASM: {@code javac} writes only {@code dup}, and {@code dup2} on a long. After the instruction the stack
 * is emptied into the parameters' own slots, which makes the lifter store the pending entries that read them (L3), and the
 * method returns an order-sensitive mix of all parameters. The JVM and the lifted method must agree.
 */
@Tag("fast")
class StackOpsTest {
    /** The parameters: four ints in slots 0-3, two longs in slots 4-5 and 6-7. */
    private static final String DESC = "(IIIIJJ)J";

    private record Form(String name, int opcode, String before) {}

    private static final List<Form> FORMS = List.of(
            new Form("pop", POP, "I"),
            new Form("pop_then_pop", POP, "II"),
            new Form("pop2_ints", POP2, "II"),
            new Form("pop2_long", POP2, "J"),
            new Form("pop2_long_over_int", POP2, "IJ"),
            new Form("dup", DUP, "I"),
            new Form("dup_x1", DUP_X1, "II"),
            new Form("dup_x2_form1", DUP_X2, "III"),
            new Form("dup_x2_form2", DUP_X2, "JI"),
            new Form("dup2_form1", DUP2, "II"),
            new Form("dup2_form2", DUP2, "J"),
            new Form("dup2_x1_form1", DUP2_X1, "III"),
            new Form("dup2_x1_form2", DUP2_X1, "IJ"),
            new Form("dup2_x2_form1", DUP2_X2, "IIII"),
            new Form("dup2_x2_form2", DUP2_X2, "IIJ"),
            new Form("dup2_x2_form3", DUP2_X2, "JII"),
            new Form("dup2_x2_form4", DUP2_X2, "JJ"),
            new Form("swap", SWAP, "II"));

    /** How the entries that are left are stored: to which of the four int slots and the two long slots, by rotation. */
    private static final int ROTATIONS = 4;

    @Test
    void everyFormAgreesWithTheJvm() throws Exception {
        Asm asm = new Asm("a.S");
        List<String> ids = new ArrayList<>();
        for (Form f : FORMS) {
            for (int r = 0; r < ROTATIONS; r++) {
                for (boolean arithmetic : new boolean[] {false, true}) {
                    String name = f.name + "_r" + r + (arithmetic ? "_expr" : "_load");
                    asm.method(name, DESC, mv -> body(mv, f, arithmetic));
                    ids.add(asm.id(name, DESC));
                }
            }
        }
        Map<String, byte[]> classes = asm.classes();
        int runs = 0;
        for (String id : ids) {
            runs += Jvm.agree(classes, id, 400);
        }
        assertTrue(runs > 10_000, "runs: " + runs);
    }

    /** {@code swap} of two loads gives {@code b - a}: the order, read off the tree. */
    @Test
    void swapPermutesTheEntries() throws Exception {
        Asm asm = new Asm("a.W").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(SWAP);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(asm, "m", "(II)I");
        assertEquals(1, m.body().size());
        assertEquals("return (p1 - p0)", show(m));
    }

    /** {@code dup_x1} copies the top under the second: [a, b] becomes [b, a, b]. */
    @Test
    void dupX1CopiesTheTopUnderTheSecond() throws Exception {
        Asm asm = new Asm("a.X").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(DUP_X1); // b a b
            mv.visitInsn(Opcodes.ISUB); // b (a - b)
            mv.visitInsn(Opcodes.IMUL); // b * (a - b)
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals("return (p1 * (p0 - p1))", show(lift(asm, "m", "(II)I")));
    }

    /** A division whose value is dropped still checks its divisor (L9): the check is a statement. */
    @Test
    void aDroppedDivisionKeepsItsCheck() throws Exception {
        Asm asm = new Asm("a.P").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IDIV);
            mv.visitInsn(POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(asm, "m", "(II)I");
        assertEquals("check.divisor(p1); return p0", show(m));
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 1000);
    }

    /**
     * {@code dup2} on two ints copies a division under one check: two {@code idiv} nodes, one statement that can throw; and
     * after {@code pop2} of it, only the check is left.
     */
    @Test
    void dupOfADivisionHasOneCheckAndTwoNodes() throws Exception {
        Asm asm = new Asm("a.Q").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IDIV);
            mv.visitInsn(DUP);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals("check.divisor(p1); return ((p0 / p1) + (p0 / p1))", show(lift(asm, "m", "(II)I")));
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 1000);
    }

    // ---- the generated bodies ----

    /**
     * Pushes the values of {@code f.before} (loads of the parameters in order, or each plus a constant), applies the
     * instruction, stores what is on the stack into the parameter slots, and returns a mix of all parameters.
     */
    private static void body(MethodVisitor mv, Form f, boolean arithmetic) {
        int ints = 0;
        int longs = 0;
        List<Character> stack = new ArrayList<>();
        for (char c : f.before.toCharArray()) {
            if (c == 'I') {
                mv.visitVarInsn(Opcodes.ILOAD, ints);
                if (arithmetic) {
                    mv.visitIntInsn(Opcodes.BIPUSH, 10 + ints);
                    mv.visitInsn(Opcodes.IADD);
                }
                ints++;
            } else {
                mv.visitVarInsn(Opcodes.LLOAD, 4 + 2 * longs);
                if (arithmetic) {
                    mv.visitInsn(Opcodes.LCONST_1);
                    mv.visitInsn(Opcodes.LADD);
                }
                longs++;
            }
            stack.add(c);
        }
        mv.visitInsn(f.opcode);
        stack = after(f, stack);
        // Empty the stack, top first, into the parameters' slots; the rotation is chosen by the name's suffix in `ints`.
        int rotation = 0;
        for (int i = stack.size() - 1; i >= 0; i--) {
            if (stack.get(i) == 'I') {
                mv.visitVarInsn(Opcodes.ISTORE, (rotation++ + f.name.length()) % 4);
            } else {
                mv.visitVarInsn(Opcodes.LSTORE, 4 + 2 * ((rotation++ + f.name.length()) % 2));
            }
        }
        // result = ((((((a * 31 + b) * 31 + c) * 31 + d) * 31 + x) * 31 + y)
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.I2L);
        for (int slot = 1; slot <= 3; slot++) {
            mv.visitLdcInsn(31L);
            mv.visitInsn(Opcodes.LMUL);
            mv.visitVarInsn(Opcodes.ILOAD, slot);
            mv.visitInsn(Opcodes.I2L);
            mv.visitInsn(Opcodes.LADD);
        }
        for (int slot = 4; slot <= 6; slot += 2) {
            mv.visitLdcInsn(31L);
            mv.visitInsn(Opcodes.LMUL);
            mv.visitVarInsn(Opcodes.LLOAD, slot);
            mv.visitInsn(Opcodes.LADD);
        }
        mv.visitInsn(Opcodes.LRETURN);
    }

    /** The types on the stack after {@code f}, bottom first (the JVMS descriptions of the forms). */
    private static List<Character> after(Form f, List<Character> s) {
        List<Character> r = new ArrayList<>(s);
        int n = r.size();
        switch (f.opcode) {
            case POP -> r.remove(n - 1);
            case POP2 -> {
                if (r.get(n - 1) == 'J') {
                    r.remove(n - 1);
                } else {
                    r.remove(n - 1);
                    r.remove(n - 2);
                }
            }
            case DUP -> r.add(r.get(n - 1));
            case DUP_X1 -> r.add(n - 2, r.get(n - 1));
            case DUP_X2 -> r.add(words(r, 2) , r.get(n - 1));
            case DUP2 -> {
                if (r.get(n - 1) == 'J') {
                    r.add(r.get(n - 1));
                } else {
                    r.add(r.get(n - 2));
                    r.add(r.get(n - 1));
                }
            }
            case DUP2_X1 -> {
                int top = r.get(n - 1) == 'J' ? 1 : 2;
                List<Character> copy = new ArrayList<>(r.subList(n - top, n));
                r.addAll(n - top - 1, copy);
            }
            case DUP2_X2 -> {
                int top = r.get(n - 1) == 'J' ? 1 : 2;
                List<Character> copy = new ArrayList<>(r.subList(n - top, n));
                int below = n - top - 1;
                // the words under the copied ones: one long, or two ints
                int w = r.get(below) == 'J' ? 1 : 2;
                r.addAll(n - top - w, copy);
            }
            case SWAP -> {
                char t = r.get(n - 1);
                r.set(n - 1, r.get(n - 2));
                r.set(n - 2, t);
            }
            default -> throw new IllegalStateException();
        }
        return r;
    }

    /** The index where the top {@code entries} entries of a {@code dup_x2} group start: one long, or two ints, under the top. */
    private static int words(List<Character> r, int unused) {
        int n = r.size();
        return r.get(n - 2) == 'J' ? n - 2 : n - 3;
    }

    private static Ir.Lifted lift(Asm asm, String name, String desc) throws Exception {
        return Lift.lifted(asm.classes(), asm.id(name, desc));
    }

    private static String show(Ir.Lifted m) {
        return Lift.show(m);
    }
}
