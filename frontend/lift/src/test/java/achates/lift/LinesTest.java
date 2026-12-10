package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * {@code docs/ir-spec.md} L10: a statement's line is the line of the LineNumberTable entry with the greatest offset not
 * above the instruction's (the later of two entries at one offset); lines need not increase; line 0, which a class file may
 * hold and {@code javac} never writes, means no line (the lifter's reading of the silent point, {@code docs/notes/lift.md}).
 */
@Tag("fast")
class LinesTest {
    private static Asm lines() {
        return new Asm("a.L").method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); // offset 0: before the first entry
            Label l1 = new Label();
            mv.visitLabel(l1);
            mv.visitLineNumber(10, l1);
            mv.visitLineNumber(20, l1); // two entries at one offset: the later one
            mv.visitVarInsn(Opcodes.ISTORE, 1); // offset 1
            Label l2 = new Label();
            mv.visitLabel(l2);
            mv.visitLineNumber(5, l2); // lines need not increase
            mv.visitVarInsn(Opcodes.ILOAD, 1); // offset 2
            mv.visitVarInsn(Opcodes.ILOAD, 0); // offset 3
            mv.visitInsn(Opcodes.IADD); // offset 4
            Label l3 = new Label();
            mv.visitLabel(l3);
            mv.visitLineNumber(0, l3);
            mv.visitVarInsn(Opcodes.ISTORE, 2); // offset 5: line 0 is no line
            mv.visitVarInsn(Opcodes.ILOAD, 2); // offset 6
            Label l4 = new Label();
            mv.visitLabel(l4);
            mv.visitLineNumber(65535, l4);
            mv.visitInsn(Opcodes.IRETURN); // offset 7
        });
    }

    @Test
    void linesPerInstruction() throws Exception {
        byte[] classFile = lines().classes().get("a.L");
        ClassNode cn = new ClassNode();
        new ClassReader(classFile).accept(cn, ClassReader.EXPAND_FRAMES);
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals("m")).findFirst().orElseThrow();
        Code code = Code.read("a.L#m(I)I", classFile, mn);
        assertEquals(List.of(0, 20, 5, 5, 5, 0, 0, 65535), java.util.stream.IntStream.of(code.line).boxed().toList());
    }

    @Test
    void statementsCarryTheLineOfTheirInstruction() throws Exception {
        Asm asm = lines();
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)I"));
        assertEquals(List.of(Optional.of(20), Optional.empty(), Optional.of(65535)), m.body().stream().map(Ir.Stmt::line).toList());
        assertEquals("l1 := p0; l2 := (l1 + p0); return l2", Lift.show(m));
    }

    @Test
    void aTemporaryHasTheLineOfTheStoreThatForcedIt() throws Exception {
        Asm asm = new Asm("a.T").method("m", "(I)I", mv -> {
            Label l1 = new Label();
            mv.visitLabel(l1);
            mv.visitLineNumber(7, l1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            Label l2 = new Label();
            mv.visitLabel(l2);
            mv.visitLineNumber(9, l2);
            mv.visitIincInsn(0, 1); // the pending load of the parameter is stored first: t1 has line 9
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)I"));
        assertEquals("t1 := p0; p0 := (p0 + 1); return t1", Lift.show(m));
        assertEquals(List.of(Optional.of(9), Optional.of(9), Optional.of(9)), m.body().stream().map(Ir.Stmt::line).toList());
    }
}
