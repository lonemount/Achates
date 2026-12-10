package achates.cli;

import achates.ir.IrError;
import achates.ir.IrException;
import achates.ir.IrValidator;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.own.OwnException;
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

/**
 * {@code achates check} (PLAN §6.5): the ownership checker of {@code docs/ownership.md} on an IR document, and the assumption manifest it writes. The
 * checker is {@code achates.own}; this command reads the document, validates it, and writes the bytes the checker gives ({@link Checked#manifestBytes()}).
 * {@code achates lean} takes the manifest ({@link Manifests}).
 */
@Command(
        name = "check",
        mixinStandardHelpOptions = true,
        description = "Checks the ownership rules of an IR document (docs/ownership.md) and writes its assumption manifest (achates-manifest/0.1, section 8). Exit 0 when"
                + " the manifest is written (a method the checker rejects is an entry of it, not a failure); 1 when the document is not valid; 2 when the checker"
                + " writes no manifest for it (a name that docs/naming.md refuses, a limit of the analysis) or the file cannot be read or written.")
public final class CheckCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Parameters(index = "0", paramLabel = "IR.JSON", description = "The document (`achates extract`).")
    Path file;

    @Option(names = "--out", required = true, paramLabel = "M.JSON", description = "Where to write the manifest.")
    Path out;

    @Override
    public Integer call() {
        PrintWriter stdout = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        byte[] bytes;
        try {
            bytes = Files.readAllBytes(file);
        } catch (IOException e) {
            err.println("achates check: cannot read " + file + ": " + e.getMessage());
            return 2;
        }
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) {
            for (IrError e : errors) {
                err.println(file + ": " + e);
            }
            err.println(file + ": " + errors.size() + " error(s), no manifest is written");
            return 1;
        }
        Checked checked;
        try {
            checked = OwnChecker.check(bytes);
        } catch (IrException e) {
            throw new IllegalStateException("the validator accepted a document that the reader rejects: " + e.getMessage(), e);
        } catch (OwnException e) {
            NodeFailures.rethrow(e);
            PipelineFailures.root(e);
            PipelineFailures.rethrowInternal(e);
            err.println("achates check: " + file + ": " + e.getMessage());
            return 2;
        }
        try {
            Path target = out.toAbsolutePath().normalize();
            if (target.getParent() != null) {
                Files.createDirectories(target.getParent());
            }
            Files.write(target, checked.manifestBytes());
        } catch (IOException e) {
            err.println("achates check: cannot write " + out + ": " + e.getMessage());
            return 2;
        }
        long accepted = checked.manifest().methods().stream().filter(e -> e instanceof Manifest.Accepted).count();
        stdout.println(out + ": " + checked.manifest().methods().size() + " method(s), " + accepted + " accepted, "
                + (checked.manifest().methods().size() - accepted) + " rejected, ir_sha256 " + checked.manifest().irSha256());
        return 0;
    }
}
