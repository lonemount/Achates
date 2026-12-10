package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.*;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ConstantApiTest {
    @Test void culpritChecksEachRecordsOwnConstantInsteadOfBlamingTheFirstReader() {
        Ir.FieldKey key=new Ir.FieldKey("p.H","N",Ir.Type.I);
        Ir.Lifted reader=new Ir.Lifted("p.A#read()I",Ir.Compiler.assembler,List.of(),new Ir.Ret(Ir.Type.I,false,false),
                List.of(new Ir.Local("n",Ir.Type.I)),List.of(new Ir.Assign("n",new Ir.Load(new Ir.StaticPlace(key)),Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("n")),Optional.empty())));
        Ir.Lifted broken=new Ir.Lifted("p.B#broken()I",Ir.Compiler.assembler,List.of(),reader.ret(),List.of(),
                List.of(new Ir.Return(new Ir.Const(Ir.Type.J,"0"),Optional.empty())));
        Ir.Document doc=new Ir.Document(List.of(reader,broken),List.of(),List.of(new Ir.ScalarConstant(key,"23")));
        LiftFailure failure=assertThrows(LiftFailure.class,()->Lifter.validate(doc,d->{
            if(d.methods().size()==2) return List.of(new IrError("V-DOC-2","-","/", "document error"));
            return IrValidator.validate(IrWriter.write(d));
        }));
        assertEquals(broken.id(),failure.methodId());
    }

    @Test void historicalM1ApiStillRefusesStaticReadsRatherThanLosingConstants() throws Exception {
        var classes=Compile.java("p.T","package p; public class T { static final int[] A={1}; public static int f(){return A.length;} }");
        Ir.Document doc=Lifter.lift(ClassPath.ofClasses(classes),List.of("p.T#f()I"),Ir.Compiler.javac);
        assertInstanceOf(Ir.Refused.class,doc.methods().getFirst());
        assertTrue(doc.constants().isEmpty());
    }
}
