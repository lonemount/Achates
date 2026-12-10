package achates.structure;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The list API validates the complete document, with the constants its methods read (2.7, V-CST-1). */
@Tag("fast")
class ConstantsDocumentTest {
    private static final Ir.FieldKey KEY = new Ir.FieldKey("p.C", "T", Ir.Type.I);
    private static final Ir.Constant VALUE = new Ir.ScalarConstant(KEY, "17");

    private static BlockForm.Lifted reader() {
        return new BlockForm.Lifted("p.C#f()I", Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("t", Ir.Type.I)), List.of(new BlockForm.Block(0, 0, Optional.empty(), List.of(
                        new Ir.Assign("t", new Ir.Load(new Ir.StaticPlace(KEY)), Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("t")), Optional.empty())), new BlockForm.Exit())));
    }

    @Test void aStaticReaderCarriesItsConstantAndMissingOrUnusedRecordsFailClosed() throws Exception {
        Ir.Document doc = Structurer.structure(List.of(reader()), List.of(), List.of(VALUE));
        assertEquals(List.of(VALUE), doc.constants());
        assertTrue(IrValidator.validate(IrWriter.write(doc)).isEmpty());
        assertEquals(Structurer.structure(reader()), doc.methods().getFirst());
        assertTrue(assertThrows(StructureFailure.class, () -> Structurer.structure(List.of(reader())))
                .getMessage().contains("V-STATIC-1"));
        Ir.Constant unused = new Ir.ScalarConstant(new Ir.FieldKey("p.C", "U", Ir.Type.I), "18");
        assertTrue(assertThrows(StructureFailure.class, () -> Structurer.structure(List.of(reader()), List.of(), List.of(VALUE, unused)))
                .getMessage().contains("V-CST-1"));
    }
}
