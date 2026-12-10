package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The contract of {@link Structurer}: a refusal of the lifter passes through, {@code IRREDUCIBLE_CFG} is the only refusal it
 * writes, a block form that is not the lifter's is a {@link StructureFailure} (never a wrong method), and a document that does
 * not pass the validator is a failure too.
 */
@Tag("fast")
class StructurerTest {
    private static final String ID = "g.T#f(II)I";

    private static BlockForm.Lifted form(List<BlockForm.Block> blocks, List<Ir.Local> locals) {
        return new BlockForm.Lifted(ID, Ir.Compiler.assembler, List.of(Forms.S, Forms.Y), Forms.RET, locals, blocks);
    }

    private static BlockForm.Block block(int number, List<Ir.Code> statements, BlockForm.Terminator t) {
        return new BlockForm.Block(number, 10 * number, Optional.of(number + 1), statements, t);
    }

    private static Ir.Code ret() {
        return new Ir.Return(Forms.load("s"), Optional.of(1));
    }

    private static List<Ir.Code> returns() {
        return List.of(ret());
    }

    @Test
    void aMethodTheLifterRefusedIsTheSameRecord() throws Exception {
        Ir.Refused r = new Ir.Refused(ID, Ir.Compiler.javac, List.of(new Ir.Reason("FLOAT", Optional.of("F"), Optional.empty(), Optional.empty())));
        assertSame(r, Structurer.structure(new BlockForm.Refused(r)));
        Ir.Document doc = Structurer.structure(List.of(new BlockForm.Refused(r)));
        assertEquals(List.of(r), doc.methods());
    }

    @Test
    void aSingleBlockThatReturnsIsTheBodyAndHasNoOutlines() throws Exception {
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, Structurer.structure(form(List.of(block(0, returns(), new BlockForm.Exit())), List.of())));
        assertEquals(returns(), m.code());
        assertEquals(List.of(), m.outlines());
        assertEquals(List.of(Forms.S, Forms.Y), m.params());
    }

    @Test
    void anIrreducibleGraphIsRefusedWithTheOffsetAndLineOfTheBlockThatTheSpecNames() throws Exception {
        // 0 branches to 1 and 2, which go to each other: two entries to the cycle {1, 2}. The search from 0 goes 0, 1, 2, 3, so the
        // reverse postorder is 0, 1, 2, 3 and the edge 2 -> 1 retreats without being a back edge (1 does not dominate 2): block 1
        BlockForm.Lifted f = form(List.of(
                block(0, List.of(), new BlockForm.Branch(Forms.cmp(Ir.CmpOp.icmpeq, Forms.load("s"), Forms.k(0)), 1, 2, Optional.of(1))),
                block(1, List.of(), new BlockForm.Branch(Forms.cmp(Ir.CmpOp.icmpeq, Forms.load("y"), Forms.k(0)), 2, 3, Optional.of(2))),
                block(2, List.of(), new BlockForm.Branch(Forms.cmp(Ir.CmpOp.icmpeq, Forms.load("y"), Forms.k(1)), 1, 3, Optional.of(3))),
                block(3, returns(), new BlockForm.Exit())), List.of());
        Ir.Refused r = assertInstanceOf(Ir.Refused.class, Structurer.structure(f));
        assertEquals(List.of(new Ir.Reason("IRREDUCIBLE_CFG", Optional.empty(), Optional.of(10), Optional.of(2))), r.reasons());
        assertEquals(Ir.Compiler.assembler, r.compiler());
        assertEquals(ID, r.id());
    }

    @Test
    void aBlockFormThatIsNotTheLifters_isAFailureOfTheTool() {
        // an arm to a block that does not exist
        assertFailure(form(List.of(block(0, List.of(), new BlockForm.Goto(5))), List.of()), "block 5");
        // a block numbered wrongly
        assertFailure(form(List.of(block(1, returns(), new BlockForm.Exit())), List.of()), "numbered");
        // no block at all
        assertFailure(form(List.of(), List.of()), "no block");
        // a control statement inside a block
        assertFailure(form(List.of(block(0, List.of(new Ir.Break(0), ret()), new BlockForm.Exit())), List.of()), "control statement");
        // a local that the statements never assign, and an assignment to a name that is no local
        assertFailure(form(List.of(block(0, returns(), new BlockForm.Exit())), List.of(new Ir.Local("v", Ir.Type.I))), "assigned by no statement");
        assertFailure(form(List.of(block(0, List.of(Forms.assign("v", Forms.k(1)), ret()), new BlockForm.Exit())), List.of()), "neither a parameter nor a local");
        // a local listed twice
        assertFailure(form(List.of(block(0, List.of(Forms.assign("v", Forms.k(1)), ret()), new BlockForm.Exit())),
                List.of(new Ir.Local("v", Ir.Type.I), new Ir.Local("v", Ir.Type.I))), "listed twice");
    }

    @Test
    void aDocumentThatDoesNotPassTheValidatorIsAFailureNamingTheMethod() {
        // a division with no check.divisor: V-DIV-1
        Ir.Code div = Forms.assign("v", Forms.bin(Ir.BinOp.idiv, Forms.load("s"), Forms.load("y")));
        BlockForm.Lifted f = form(List.of(block(0, List.of(div, ret()), new BlockForm.Exit())), List.of(new Ir.Local("v", Ir.Type.I)));
        StructureFailure e = assertThrows(StructureFailure.class, () -> Structurer.structure(List.of(f)));
        assertEquals(ID, e.methodId());
        assertTrue(e.getMessage().contains("V-DIV-1"), e.getMessage());
        assertTrue(e.getMessage().startsWith(ID), e.getMessage());
        // the single method is not validated alone (a call in it is valid beside its callee only)
        assertInstanceOf(Ir.Lifted.class, assertDoesNotThrow(f));
    }

    private static Ir.Method assertDoesNotThrow(BlockForm.Lifted f) {
        try {
            return Structurer.structure(f);
        } catch (StructureFailure e) {
            throw new AssertionError(e);
        }
    }

    private static void assertFailure(BlockForm.Lifted f, String text) {
        StructureFailure e = assertThrows(StructureFailure.class, () -> Structurer.structure(f), text);
        assertTrue(e.getMessage().contains(text), "'" + text + "' is not in: " + e.getMessage());
        assertEquals(ID, e.methodId());
        assertThrows(StructureFailure.class, () -> Structurer.structure(List.of(f)));
    }

    @Test
    void aBlockWithStatementsThatNoPathReachesIsAFailureAndATrivialOneIsDropped() throws Exception {
        // the lifter never writes either (section 7, step 2 refuses dead code): 13.8 says no statement is lost, so the first is a failure
        // of the tool; 13.1 says a trivial block that no arm reaches is dropped, so the second is the form of a method without it
        assertFailure(form(List.of(
                block(0, returns(), new BlockForm.Exit()),
                block(1, List.of(Forms.assign("v", Forms.k(9)), ret()), new BlockForm.Exit())), List.of(new Ir.Local("v", Ir.Type.I))), "no arm reaches it");
        BlockForm.Lifted f = form(List.of(
                block(0, returns(), new BlockForm.Exit()),
                block(1, List.of(), new BlockForm.Goto(0))), List.of());
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, Structurer.structure(f));
        assertEquals(returns(), m.code());
    }

    @Test
    void theDocumentIsInTheOrderGivenAndEveryMethodIsOneRecord() throws Exception {
        List<BlockForm.Method> in = new ArrayList<>();
        in.add(new BlockForm.Lifted("g.T#a(II)I", Ir.Compiler.assembler, List.of(Forms.S, Forms.Y), Forms.RET, List.of(), List.of(block(0, returns(), new BlockForm.Exit()))));
        in.add(new BlockForm.Lifted("g.T#b(II)I", Ir.Compiler.assembler, List.of(Forms.S, Forms.Y), Forms.RET, List.of(), List.of(block(0, returns(), new BlockForm.Exit()))));
        Ir.Document doc = Structurer.structure(in);
        assertEquals(List.of("g.T#a(II)I", "g.T#b(II)I"), doc.methods().stream().map(Ir.Method::id).toList());
        assertEquals(IrWriter.text(doc), IrWriter.text(Structurer.structure(in)), "deterministic");
    }
}
