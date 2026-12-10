package achates.emit;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.IrReader;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class MarkersTest {
    @Test void callableHelperHasAFunctionAndNoBridgeOrRegistryEntry() throws Exception {
        try (var input = getClass().getResourceAsStream("/m6-default.json")) {
            Emitted result = LeanEmitter.emit(IrReader.read(input.readAllBytes()));
            String funs = result.files().get("Funs.lean");
            assertTrue(funs.contains("def p.A.«d$default»"), funs);
            assertTrue(funs.contains("_root_.p.A.«d$default»"), funs);
            assertFalse(funs.contains("marker"), funs);
            assertFalse(result.files().get("Bridge.lean").contains("d$default"));
            assertFalse(result.files().get("Main.lean").contains("d$default"));
            assertEquals(List.of("p.A#use(I)I"), result.methods().stream().map(Emitted.Method::id).toList());
        }
    }
}
