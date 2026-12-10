package achates.ir;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Runs every executable violation of 10e without changing the older readers' patch counts. */
@Tag("fast")
class MarkersTest {
    @Test void textExampleAndEveryNamedViolation() throws Exception {
        String spec = Files.readString(SpecDoc.spec());
        var example = Pattern.compile("<!-- example-m6-default: valid/m6-default -->\\n```json\\n(.*?)\\n```", Pattern.DOTALL).matcher(spec);
        assertTrue(example.find());
        byte[] bytes = example.group(1).getBytes(StandardCharsets.UTF_8);
        assertEquals(List.of(), IrValidator.validate(bytes));
        Ir.Document doc = IrReader.read(bytes);
        assertTrue(((Ir.Lifted) doc.methods().getFirst()).params().getLast().marker());
        assertEquals(doc, IrReader.read(IrWriter.write(doc)));
        assertTrue(new MiniSchema(SpecDoc.MAPPER.readTree(getClass().getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")))
                .accepts(SpecDoc.MAPPER.readTree(bytes)));
        String table = spec.substring(spec.indexOf("## 10e."), spec.indexOf("## 10f."));
        int count = 0;
        for (String row : table.split("\n")) {
            if (!row.startsWith("| `V-")) continue;
            String rule = row.split(" \\| ")[0].substring(2).replace("`", "");
            var patch = Pattern.compile("`(m6-default): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`").matcher(row);
            while (patch.find()) {
                byte[] changed = SpecDoc.apply(new SpecDoc.Patch(rule, patch.group(1), patch.group(2), patch.group(3), patch.group(4), ++count, "10e"), Map.of("m6-default", bytes));
                var errors = IrValidator.validate(changed);
                assertTrue(errors.stream().anyMatch(e -> e.rule().equals(rule)), patch.group() + ": " + errors);
            }
        }
        assertEquals(9, count);
        assertDoesNotThrow(() -> IrValidator.validate(new String(bytes, StandardCharsets.UTF_8).replace("p.A#d$default(ILjava/lang/Object;)I", "broken#id").getBytes(StandardCharsets.UTF_8)));
    }
}
