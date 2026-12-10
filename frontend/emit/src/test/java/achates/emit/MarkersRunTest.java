package achates.emit;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.*;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import org.junit.jupiter.api.Test;

/** Build both pure and heap-writing marker helpers; neither helper is an executable entry. */
class MarkersRunTest {
    @Test void markerHelpersCompileInTheRealPackage() throws Exception {
        List<Ir.Method> methods=new ArrayList<>();
        for(String resource:List.of("/m6-default.json","/m6-marker-write.json")) {
            try(var in=getClass().getResourceAsStream(resource)) { methods.addAll(IrReader.read(in.readAllBytes()).methods()); }
        }
        methods.sort(Comparator.comparing(Ir.Method::id));
        Emitted result=LeanEmitter.emit(new Ir.Document(methods));
        assertEquals(List.of("p.A#fillUse([I)V","p.A#use(I)I"),result.methods().stream().map(Emitted.Method::id).toList());
        try(LeanScratch scratch=LeanScratch.build(result)) {
            assertTrue(scratch.buildOutput.contains("Build completed successfully"),scratch.buildOutput);
        }
    }
}
