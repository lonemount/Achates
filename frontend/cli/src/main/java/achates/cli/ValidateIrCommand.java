package achates.cli;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrException;
import achates.ir.IrLeanWriter;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/** {@code achates validate-ir}: checks a document against {@code docs/ir-spec.md} (PLAN §6.5). */
@Command(
        name = "validate-ir",
        mixinStandardHelpOptions = true,
        description = "Validates an IR document (schema achates-ir/0.1). Exit 0 when valid; otherwise prints every error, one per line, and exits 1.")
public final class ValidateIrCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Parameters(index = "0", paramLabel = "IR.JSON", description = "The document.")
    Path file;

    @Option(names = "--projection", description = "Print the canonical executable projection after validation.")
    boolean projection;

    @Option(names = "--lean-term", description = "Print the trusted IR writer's Lean module after validation.")
    boolean leanTerm;

    @Override
    public Integer call() {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        byte[] bytes;
        try {
            bytes = Files.readAllBytes(file);
        } catch (IOException e) {
            err.println("achates validate-ir: cannot read " + file + ": " + e.getMessage());
            return 2;
        }
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) {
            for (IrError e : errors) {
                err.println(file + ": " + e);
            }
            err.println(file + ": " + errors.size() + " error(s)");
            return 1;
        }
        try {
            Ir.Document doc = IrReader.read(bytes);
            if (leanTerm) {
                out.print(IrLeanWriter.text(doc, Manifests.sha256(bytes)));
                out.flush();
                return 0;
            }
            if (projection) {
                out.print(IrWriter.projectionText(doc));
                out.flush();
                return 0;
            }
            long refused = doc.methods().stream().filter(m -> m instanceof Ir.Refused).count();
            out.println(file + ": valid, " + doc.methods().size() + " method(s), " + refused + " refused");
            return 0;
        } catch (IrException e) {
            throw new IllegalStateException("the validator accepted a document that the reader rejects: " + e.getMessage(), e);
        }
    }
}
