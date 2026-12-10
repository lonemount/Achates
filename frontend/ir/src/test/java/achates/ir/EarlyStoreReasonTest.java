package achates.ir;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class EarlyStoreReasonTest {
    @Test void theClassWideReasonRoundTripsWithDetailAndNoInstruction() throws Exception {
        MiniSchema schema = new MiniSchema(SpecDoc.MAPPER.readTree(getClass().getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")));
        Ir.Document doc = new Ir.Document(List.of(new Ir.Refused("p.Pair#<init>()V", Ir.Compiler.assembler,
                List.of(new Ir.Reason("CTOR_EARLY_STORE", Optional.of("p.Pair#<init>([I)V"), Optional.empty(), Optional.empty())))));
        byte[] bytes = IrWriter.write(doc);
        assertEquals(List.of(), IrValidator.validate(bytes));
        assertTrue(schema.accepts(SpecDoc.MAPPER.readTree(bytes)));
        assertEquals(doc, IrReader.read(bytes));
        String json = new String(bytes, StandardCharsets.UTF_8);
        for (String bad : List.of(json.replace(",\"detail\":\"p.Pair#<init>([I)V\"", ""),
                json.replace("\"detail\":\"p.Pair#<init>([I)V\"", "\"detail\":\"\""),
                json.replace("\"code\":\"CTOR_EARLY_STORE\"", "\"code\":\"CTOR_EARLY_STORE\",\"at\":0"))) {
            assertFalse(IrValidator.validate(bad.getBytes(StandardCharsets.UTF_8)).isEmpty(), bad);
            assertFalse(schema.accepts(SpecDoc.MAPPER.readTree(bad)), bad);
        }
    }
}
