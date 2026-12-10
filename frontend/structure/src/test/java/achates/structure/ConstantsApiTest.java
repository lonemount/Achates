package achates.structure;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** M5-S3's document contract: no list API silently loses a static read's batch. */
@Tag("fast")
class ConstantsApiTest {
    @Test void completeListApiCarriesConstantsAndLegacyApiFailsClosed() throws Exception {
        Ir.FieldKey key=new Ir.FieldKey("p.H","N",Ir.Type.I);
        Ir.Constant value=new Ir.ScalarConstant(key,"23");
        BlockForm.Lifted method=new BlockForm.Lifted("p.H#read()I",Ir.Compiler.assembler,List.of(),new Ir.Ret(Ir.Type.I,false,false),
                List.of(new Ir.Local("n",Ir.Type.I)),List.of(new BlockForm.Block(0,0,Optional.empty(),List.of(
                        new Ir.Assign("n",new Ir.Load(new Ir.StaticPlace(key)),Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("n")),Optional.empty())),new BlockForm.Exit())));
        assertEquals(List.of(value),Structurer.structure(List.of(method),List.of(),List.of(value)).constants());
        assertThrows(StructureFailure.class,()->Structurer.structure(List.of(method)));
    }
}
