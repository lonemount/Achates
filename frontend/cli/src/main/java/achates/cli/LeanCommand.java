package achates.cli;

import achates.emit.EmitException;
import achates.emit.Emitted;
import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.verify.LakeRoute;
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
 * {@code achates lean} (PLAN §6.3): an IR document to a Lake package. The emitter is {@code achates.emit}; this command reads
 * and validates the document, and writes the seven modules with the package files around them ({@link LeanPackage}).
 */
@Command(
        name = "lean",
        mixinStandardHelpOptions = true,
        description = "Writes the Lean model of an IR document as a Lake package (docs/naming.md, \"Generated code\"); --manifest is required (`achates check`). Exit 0 when written; 1 when"
                + " the document is not valid; 2 when the manifest is not the one of this document (digest, methods, an entry that differs from the checker's, an accepted entry's lean name), or the emitter refuses it (a name that cannot be written, --split-files).")
public final class LeanCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Parameters(index = "0", paramLabel = "IR.JSON", description = "The document (`achates extract`).")
    Path file;

    @Option(names = "--manifest", required = true, paramLabel = "M.JSON", description = "The assumption manifest of this document (`achates check`, from M3: required). It must be the manifest of these bytes: its ir_sha256 is the SHA-256 of IR.JSON.")
    Path manifest;

    @Option(names = "--out", required = true, paramLabel = "DIR", description = "The package directory.")
    Path out;

    @Option(names = "--split-files", description = "One module for each class (not yet built: it comes with M7; the emitter refuses it).")
    boolean splitFiles;

    @Option(names = "--ir-rewrite", hidden = true, paramLabel = "NAME", description = "The mutation harness (M2-T11): plant the bug NAME in the document before it is emitted (docs/notes/mutation.md).")
    String irRewrite;

    @Option(names = "--lean-rewrite", hidden = true, paramLabel = "NAME", description = "The mutation harness (M2-T11): plant the bug NAME in the Lean that is written.")
    String leanRewrite;

    @Option(names = "--rewrite-report", hidden = true, paramLabel = "FILE", description = "Where to write what the rewrites matched (one line).")
    Path rewriteReport;

    @Option(names = "--lean-dir", paramLabel = "DIR", description = "The directory of the Lean library `Achates` (default: lean/ of the checkout).")
    Path leanDir;

    @Override
    public Integer call() {
        PrintWriter stdout = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        Rewrites planted;
        try {
            planted = new Rewrites(irRewrite, leanRewrite);
        } catch (IllegalArgumentException e) {
            err.println("achates lean: " + e.getMessage());
            return 2;
        }
        byte[] bytes;
        try {
            bytes = Files.readAllBytes(file);
        } catch (IOException e) {
            err.println("achates lean: cannot read " + file + ": " + e.getMessage());
            return 2;
        }
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) {
            for (IrError e : errors) {
                err.println(file + ": " + e);
            }
            err.println(file + ": " + errors.size() + " error(s), nothing is emitted");
            return 1;
        }
        Ir.Document doc;
        try {
            doc = IrReader.read(bytes);
        } catch (IrException e) {
            throw new IllegalStateException("the validator accepted a document that the reader rejects: " + e.getMessage(), e);
        }
        byte[] manifestBytes;
        try {
            manifestBytes = Files.readAllBytes(manifest);
        } catch (IOException e) {
            err.println("achates lean: cannot read " + manifest + ": " + e.getMessage());
            return 2;
        }
        try {
            Manifests.require(manifestBytes, bytes, doc);
        } catch (Manifests.Refused e) {
            err.println("achates lean: " + manifest + ": " + e.getMessage() + "; nothing is emitted");
            return 2;
        }
        Path lean = LeanPackage.leanDir(leanDir);
        if (!Files.isRegularFile(lean.resolve("lean-toolchain"))) {
            err.println("achates lean: no Lean library at " + lean + " (--lean-dir)");
            return 2;
        }
        try {
            LakeRoute.checkedLeanDir(lean);   // the package names this directory in its lakefile: plain ASCII, before anything is emitted or written
        } catch (IOException e) {
            err.println("achates lean: --lean-dir: " + e.getMessage());
            return 2;
        }
        Emitted emitted;
        try {
            emitted = LeanEmitter.emit(planted.ir(doc), new LeanEmitter.Options(splitFiles), Manifests.sha256(bytes));   // the bytes read, those Manifests.require matched (Ir.sha256, docs/notes/m12-t1.md section 7)
        } catch (EmitException e) {
            NodeFailures.rethrow(e);
            PipelineFailures.root(e);
            PipelineFailures.rethrowInternal(e);
            err.println("achates lean: " + e.getMessage());
            return 2;
        }
        try {
            Manifests.requireLeanNames(manifestBytes, emitted.methods());
            Manifests.requireEntries(manifestBytes, bytes);
        } catch (Manifests.Refused e) {
            err.println("achates lean: " + manifest + ": " + e.getMessage() + "; nothing is emitted");
            return 2;
        }
        try {
            LeanPackage.write(out.toAbsolutePath().normalize(),
                    new Emitted(planted.lean(emitted.files()), emitted.methods(), emitted.notEmitted()), lean);
            planted.write(rewriteReport);
        } catch (IOException e) {
            err.println("achates lean: cannot write " + out + ": " + e.getMessage());
            return 2;
        }
        stdout.println(out + ": " + emitted.methods().size() + " method(s) modeled, " + emitted.notEmitted().size() + " not emitted (refused by the lifter or the checker), library " + lean);
        // The manifest names this document and every entry of it is the checker's (Manifests.requireEntries); the emitter judges the document itself (docs/ownership.md section 9).
        stdout.println("manifest " + manifest + " names this document (ir_sha256 " + Manifests.sha256(bytes) + ")");
        for (Emitted.NotEmitted n : emitted.notEmitted()) {
            stdout.println("not emitted " + n.id() + ": " + n.reasons().stream().map(Ir.Reason::code).sorted().distinct().toList());
        }
        return 0;
    }
}
