package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * Section 7, step 3, the stack-entry row (L15): a block entered with a stack entry that is none of an {@code int}, a {@code long}, a
 * primitive array and {@code null} is refused, with {@code UNSUPPORTED_INSN:<mnemonic>} of the first instruction of every such block, and
 * the method gets no body. The row is {@link TypeRows}', asked before the translator is. The class below is one that reaches the row
 * only through a call's result (a reference, from a callee that has no model), so the test stands a reference in for the top entry of
 * every frame that has one, and checks what the row says of the analysis it is given.
 */
@Tag("fast")
class BlockRefusalTest {
    private static final String SOURCE = """
            package p;
            public class R {
                public static int joins(int a, int b) { return (a > 0 ? 1 : 2) + (b > 0 ? 3 : 4); }
            }
            """;

    @Test
    void aReferenceOnTheStackAtAJoinRefusesTheMethodAtEveryBlockThatStartsWithOne() throws Exception {
        String id = "p.R#joins(II)I";
        Map<String, byte[]> classes = Compile.java("p.R", SOURCE);
        byte[] classFile = classes.get("p.R");
        ClassNode cn = new ClassNode();
        new ClassReader(classFile).accept(cn, ClassReader.EXPAND_FRAMES);
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals("joins")).findFirst().orElseThrow();
        Code code = Code.read(id, classFile, mn);

        // the method as it is: which blocks start with a value on the stack
        Frame<BasicValue>[] frames = TypeAnalysis.analyze(id, cn, mn);
        BlockForm.Lifted plain = (BlockForm.Lifted) Translator.liftBlocks(id, Ir.Compiler.javac, mn, code, frames);
        List<Integer> expectedAt = new ArrayList<>();
        for (BlockForm.Block b : plain.blocks()) {
            if (frames[code.listIndex[code.indexAtOffset(b.at())]].getStackSize() > 0) {
                expectedAt.add(b.at());
            }
        }
        assertTrue(expectedAt.size() >= 2, "several blocks start with a value on the stack: " + expectedAt);

        // the same analysis with a reference as the top entry of every frame that has one
        Frame<BasicValue>[] withReferences = TypeAnalysis.analyze(id, cn, mn);
        BasicValue reference = new BasicValue(Type.getObjectType("java/lang/Object"));
        for (Frame<BasicValue> f : withReferences) {
            if (f != null && f.getStackSize() > 0) {
                f.pop();
                f.push(reference);
            }
        }
        List<Ir.Reason> reasons = TypeRows.reasons(id, cn, mn, code, withReferences);
        assertEquals(expectedAt, reasons.stream().map(r -> r.at().orElseThrow()).toList(), "one reason for each such block, in order of offset");
        for (Ir.Reason r : reasons) {
            assertEquals("UNSUPPORTED_INSN", r.code());
            int i = code.indexAtOffset(r.at().get());
            assertEquals(java.util.Optional.of(Refusal.mnemonic(code.insns[i].getOpcode())), r.detail(), "the mnemonic of the first instruction of the block");
            assertEquals(code.line[i] == 0 ? java.util.Optional.empty() : java.util.Optional.of(code.line[i]), r.line());
        }
    }

    @Test
    void aValueOfNoOneTypeIsRefusedToo() throws Exception {
        // an entry that the paths disagree on (the analysis' uninitialized value) is no int and no long either
        String id = "p.R#joins(II)I";
        byte[] classFile = Compile.java("p.R", SOURCE).get("p.R");
        ClassNode cn = new ClassNode();
        new ClassReader(classFile).accept(cn, ClassReader.EXPAND_FRAMES);
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals("joins")).findFirst().orElseThrow();
        Code code = Code.read(id, classFile, mn);
        Frame<BasicValue>[] frames = TypeAnalysis.analyze(id, cn, mn);
        for (Frame<BasicValue> f : frames) {
            if (f != null && f.getStackSize() > 0) {
                f.pop();
                f.push(BasicValue.UNINITIALIZED_VALUE);
            }
        }
        assertTrue(!TypeRows.reasons(id, cn, mn, code, frames).isEmpty());
        // and the translator, which is never asked about such a method, fails and does not guess
        assertThrows(LiftFailure.class, () -> Translator.liftBlocks(id, Ir.Compiler.javac, mn, code, frames));
    }
}
