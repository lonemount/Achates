package achates.cli;

import achates.emit.Emitted;
import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/**
 * The package that {@link LeanEmitter#emit} writes, which the CLI writes as it is: the tests that name or count its modules read them from here
 * (and compare the bytes of each with what the CLI wrote), so that a module the emitter adds is not a number in a test.
 */
final class EmittedPackage {
    private EmittedPackage() {}

    private static final String DOC = """
            {
              "schema": "achates-ir/0.1",
              "methods": [
                {
                  "id": "%s",
                  "compiler": "javac",
                  "params": [],
                  "ret": {"type":"I","nullable":false,"unsigned":false},
                  "locals": [],
                  "body": [
                    {"k":"return","value":{"k":"const","type":"I","value":"1"},"line":1}
                  ]
                }
              ]
            }
            """;

    /** The document of one method {@code id}, which returns 1. */
    static Ir.Document document(String id) throws Exception {
        return IrReader.read(DOC.formatted(id).getBytes(StandardCharsets.UTF_8));
    }

    /** The package of {@code doc}. */
    static Emitted of(Ir.Document doc) throws Exception {
        return LeanEmitter.emit(doc);
    }

    /** The package of the document in {@code ir}, a file that a command wrote. */
    static Emitted of(Path ir) throws Exception {
        return of(IrReader.read(Files.readAllBytes(ir)));
    }

    /** The package of a small document. */
    static Emitted small() throws Exception {
        return of(document("spec.A#f()I"));
    }

    /** The modules of {@code emitted} as {@code Name.lean}, in the order it wrote them, without the template of the external functions. */
    static List<String> modules(Emitted emitted) {
        return emitted.files().keySet().stream().filter(f -> !f.equals("JdkExternal_Template.lean")).toList();
    }
}
