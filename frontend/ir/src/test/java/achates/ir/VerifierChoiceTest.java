package achates.ir;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class VerifierChoiceTest {
    @Test
    void classAndInstructionReasonsRoundTripWithoutDetail() throws Exception {
        MiniSchema schema = new MiniSchema(SpecDoc.MAPPER.readTree(VerifierChoiceTest.class.getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")));
        for (Optional<Integer> at : List.of(Optional.<Integer>empty(), Optional.of(0), Optional.of(65535))) {
            Ir.Document doc = new Ir.Document(List.of(new Ir.Refused("v.C#m()I", Ir.Compiler.assembler,
                    List.of(new Ir.Reason("VERIFIER_CHOICE", Optional.empty(), at, Optional.empty())))));
            byte[] bytes = IrWriter.write(doc);
            assertEquals(List.of(), IrValidator.validate(bytes));
            assertTrue(schema.accepts(SpecDoc.MAPPER.readTree(bytes)));
            assertEquals(doc, IrReader.read(bytes));
            String json = new String(bytes, StandardCharsets.UTF_8);
            assertTrue(IrValidator.validate(json.replace("\"code\":\"VERIFIER_CHOICE\"", "\"code\":\"VERIFIER_CHOICE\",\"detail\":\"50\"").getBytes(StandardCharsets.UTF_8))
                    .stream().anyMatch(e -> e.rule().equals("V-RSN-3")));
        }
    }
}
