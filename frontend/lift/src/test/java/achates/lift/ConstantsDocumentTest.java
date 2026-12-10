package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** M5-S3's three whole-document leftovers: no API may silently omit the constants it was given. */
@Tag("fast")
class ConstantsDocumentTest {
    private static final Optional<Integer> NONE = Optional.empty();
    private static final Ir.FieldKey A = new Ir.FieldKey("p.C", "A", Ir.Type.I);
    private static final Ir.FieldKey B = new Ir.FieldKey("p.C", "B", Ir.Type.I);

    private static Ir.Assign read(Ir.FieldKey key) {
        return new Ir.Assign("t", new Ir.Load(new Ir.StaticPlace(key)), NONE);
    }

    private static Ir.Lifted reader(String name, Ir.FieldKey key, String returnedLocal) {
        return new Ir.Lifted("p.C#" + name + "()I", Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("t", Ir.Type.I)), List.of(read(key), new Ir.Return(new Ir.Load(new Ir.LocalPlace(returnedLocal)), NONE)));
    }

    @Test void culpritValidatesEachStaticReaderWithExactlyItsOwnConstants() {
        Ir.Lifted good = reader("a", A, "t");
        Ir.Lifted bad = reader("b", B, "missing");
        List<Ir.Constant> constants = List.of(new Ir.ScalarConstant(A, "17"), new Ir.ScalarConstant(B, "18"));
        Ir.Document doc = new Ir.Document(List.of(good, bad), List.of(), constants);
        List<Ir.Document> alone = new ArrayList<>();
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.validate(doc, d -> {
            if (d.methods().size() > 1) { return List.of(new IrError("V-SYN-1", "-", "", "document error")); }
            alone.add(d);
            return IrValidator.validate(IrWriter.write(d));
        }));
        assertEquals(bad.id(), failure.methodId(), "the valid static reader must not mask the actual invalid method");
        assertFalse(failure.internal());
        assertEquals(List.of(List.of(constants.get(0)), List.of(constants.get(1))), alone.stream().map(Ir.Document::constants).toList());
        assertTrue(IrValidator.validate(IrWriter.write(alone.getFirst())).isEmpty());
    }

    @Test void readKeysIncludesEveryRegionAndOutlineAndUsesTheFullTriple() {
        Ir.Code loadA = read(A), loadB = read(B);
        Ir.Code choice = new Ir.Switch(new Ir.Const(Ir.Type.I, "0"), List.of(new Ir.Case(List.of(0), List.of(loadB))),
                List.of(read(new Ir.FieldKey("p.Other", "A", Ir.Type.J))), NONE);
        Ir.Code branch = new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpeq, new Ir.Const(Ir.Type.I, "0"), new Ir.Const(Ir.Type.I, "1")),
                List.of(loadA), List.of(choice), NONE);
        Ir.Code regions = new Ir.Block(0, List.of(new Ir.Loop(1, List.of(branch))));
        Ir.FieldKey outlined = new Ir.FieldKey("p.C", "A", Ir.Type.J);
        Ir.Lifted m = new Ir.Lifted("p.C#a()I", Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false),
                List.of(), List.of(regions), List.of(new Ir.Outline(0, List.of(read(outlined)))));
        assertEquals(Set.of(A, B, outlined, new Ir.FieldKey("p.Other", "A", Ir.Type.J)), ExtractedConstants.readKeys(List.of(m)));
    }

    @Test void historicalLiftTakesAndValidatesConstantsInsteadOfDiscardingThem() throws Exception {
        var classes = Compile.java("p.C", "package p; public class C { public static int f() { return 17; } }");
        var cp = ClassPath.ofClasses(classes);
        var entries = List.of("p.C#f()I");
        Ir.Document old = Lifter.lift(cp, entries, Ir.Compiler.javac);
        assertEquals(old, Lifter.lift(cp, entries, Ir.Compiler.javac, List.of()));
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.lift(cp, entries, Ir.Compiler.javac,
                List.of(new Ir.ScalarConstant(A, "17"))));
        assertTrue(failure.getMessage().contains("V-CST-1"));
        assertFalse(failure.internal());
    }
}
