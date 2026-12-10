package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * What the structurer does with the constructs of M4 (M4-T1c; decision "M4-plan", item 3): it moves statements and reads no type, so a {@code throw}
 * (which ends its block as a {@code return} does, 13.1), a class type in a signature, a local or a condition, and a call of any descriptor are handled
 * like the statements and expressions of M2 and M3. The documents here are validated, as {@link Structurer#structure(List, List)} does before it
 * returns: a {@code throw} that the structurer took for a statement that completes would leave a statement after it, which V-BODY-1 refuses.
 */
@Tag("fast")
class ObjectsStructureTest {
    private static final Optional<Integer> NONE = Optional.empty();
    private static final Ir.Type A = Ir.Type.valueOf("Lp/A;");
    private static final List<Ir.ClassRecord> CLASSES = List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", List.of()));

    private static BlockForm.Block block(int n, List<Ir.Code> statements, BlockForm.Terminator t) {
        return new BlockForm.Block(n, n * 3, NONE, statements, t);
    }

    private static Ir.Param param(String name, Ir.Type type) {
        return new Ir.Param(name, type, false, false);
    }

    /** {@code int f(A a) { if (a == null) throw new IllegalStateException(); return 1; }} as the block form: the branch, a block that throws, a block that returns. */
    private static BlockForm.Lifted nullCheck() {
        Ir.Cond cond = new Ir.NullCmp(Ir.NullOp.isnull, new Ir.Load(new Ir.LocalPlace("a")));
        return new BlockForm.Lifted("p.A#f(Lp/A;)I", Ir.Compiler.javac, List.of(param("a", A)), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(
                block(0, List.of(), new BlockForm.Branch(cond, 2, 1, NONE)),
                block(1, List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "1"), NONE)), new BlockForm.Exit()),
                block(2, List.of(new Ir.Throw("java.lang.IllegalStateException", NONE)), new BlockForm.Exit())));
    }

    @Test
    void aThrowEndsItsBlockAndTheDocumentIsValid() throws Exception {
        Ir.Document doc = Structurer.structure(List.of(nullCheck()), CLASSES);
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
        assertEquals(List.of("p.A"), doc.classes().stream().map(Ir.ClassRecord::name).toList());
        long throwsFound = m.code().stream().filter(c -> c instanceof Ir.If i && (i.then().stream().anyMatch(s -> s instanceof Ir.Throw) || i.els().stream().anyMatch(s -> s instanceof Ir.Throw))).count()
                + m.code().stream().filter(c -> c instanceof Ir.Throw).count();
        assertEquals(1, throwsFound, m.code().toString());
    }

    @Test
    void aMethodThatOnlyThrowsIsOneStatement() throws Exception {
        BlockForm.Lifted m = new BlockForm.Lifted("p.A#t()V", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(block(0, List.of(new Ir.Throw("java.lang.IllegalStateException", NONE)), new BlockForm.Exit())));
        Ir.Lifted s = assertInstanceOf(Ir.Lifted.class, Structurer.structure(List.of(m)).methods().get(0));
        assertEquals(List.of(new Ir.Throw("java.lang.IllegalStateException", NONE)), s.code());
    }

    @Test
    void aClassTypeInTheSignatureAndTheConditionIsStructuredWithItsRecords() throws Exception {
        Ir.Document doc = Structurer.structure(List.of(nullCheck()), CLASSES);
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
        assertEquals(A, m.params().get(0).type());
        assertTrue(m.code().get(0) instanceof Ir.If, m.code().toString());
        assertEquals(CLASSES, doc.classes());
    }

    @Test
    void aStructureOfASingleMethodStaysUnvalidatedAndIsTheSameMethod() throws Exception {
        // the record of one method is not validated alone (a call is valid beside its callee): the structure is the same as in the document
        Ir.Method alone = Structurer.structure(nullCheck());
        Ir.Method inDocument = Structurer.structure(List.of(nullCheck()), CLASSES).methods().get(0);
        assertEquals(inDocument, alone);
    }

    @Test
    void aCallIsOnlyMovedWhateverItsDescriptor() throws Exception {
        // the lifter also gives the block form of a caller whose callee has no model, with the call as it read it
        BlockForm.Lifted m = new BlockForm.Lifted("p.A#g([I)V", Ir.Compiler.javac, List.of(param("a", Ir.Type.valueOf("[I"))), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(block(0, List.of(new Ir.CallStmt(new Ir.Call("p.A#f([I)V", List.of(new Ir.Load(new Ir.LocalPlace("a")))), NONE), new Ir.ReturnVoid(NONE)),
                        new BlockForm.Exit())));
        Ir.Method structured = Structurer.structure(m);
        assertTrue(structured instanceof Ir.Lifted, structured.toString());
    }

    @Test
    void aTerminatorWithNoObjectIsStructuredAsBefore() throws Exception {
        BlockForm.Lifted viaCmp = new BlockForm.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(param("a", Ir.Type.I)), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(
                block(0, List.of(), new BlockForm.Branch(new Ir.Cmp(Ir.CmpOp.icmpeq, new Ir.Load(new Ir.LocalPlace("a")), new Ir.Const(Ir.Type.I, "0")), 1, 2, NONE)),
                block(1, List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "1"), NONE)), new BlockForm.Exit()),
                block(2, List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), NONE)), new BlockForm.Exit())));
        assertTrue(Structurer.structure(viaCmp) instanceof Ir.Lifted);
    }
}
