package achates.cli;

import achates.fixture.Compilers;
import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.structure.StructureFailure;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/**
 * {@code achates extract} (PLAN §6.5): class files to an IR document. The lifter ({@code achates.lift}) translates the methods to the block form, the
 * structurer ({@code achates.structure}) makes statements of it, and {@code Lifter.liftDocument} computes the run of
 * {@code docs/ir-spec.md} 7.1 over both; this command names the compiler, writes the canonical bytes and validates them first.
 */
@Command(
        name = "extract",
        mixinStandardHelpOptions = true,
        description = "Lifts methods to an IR document (docs/ir-spec.md). Exit 0 when written; 1 when an entry or a nonempty class path element is wrong; 2 when the tool"
                + " cannot give an answer (a malformed class path, a lifter or structurer failure, an unwritable output) or an option is not built.")
public final class ExtractCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--classpath", required = true, paramLabel = "DIR|JAR", description = "Directories and jars, searched in order, separated by ':' or given by repeating the option. Empty elements are refused.")
    List<String> classpathValues = new ArrayList<>();

    @Option(names = "--entry", required = true, paramLabel = "ID", description = "A method id, <Class>#<name><descriptor>; repeat the option for each method.")
    List<String> entries = new ArrayList<>();

    @Option(
            names = "--compiler",
            description =
                    "The compiler that produced the class files: ${COMPLETION-CANDIDATES}. Required, unless a class path element names it by its place in the"
                            + " build directory of `achates fixtures build` (<out>/<compiler>/<fixture>): class files carry no reliable mark of their compiler, so there is no default.")
    Ir.Compiler compiler;

    @Option(names = "--closure", description = "Add the callees of the entries, and theirs (docs/ir-spec.md 7.1): the document holds every method of the run.")
    boolean closure;

    @Option(names = "--unstructured", description = "Not built: decision \"M2-plan\", item 13 (docs/decisions.md).")
    boolean unstructured;

    @Option(names = "--out", required = true, paramLabel = "IR.JSON", description = "The document to write.")
    Path out;

    @Override
    public Integer call() {
        PrintWriter stdout = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (unstructured) {
            err.println("achates extract: --unstructured is not built: decision \"M2-plan\", item 13 in docs/decisions.md (the structurer's reviewer works from the spec and programs)");
            return 2;
        }
        List<Path> classpath;
        try {
            classpath = ClassPathOption.parse(classpathValues, "--classpath");
        } catch (IllegalArgumentException e) {
            err.println("achates extract: " + e.getMessage());
            return 2;
        }
        Ir.Compiler c;
        try {
            Ir.Compiler named = compiler != null ? compiler : BuildDirectory.compilerOf(classpath).orElse(null);
            if (named == null) {
                err.println("achates extract: --compiler is required (javac, ecj or kotlinc): no class path element is in a build directory (.../fixtures/<compiler>/...) that names it");
                return 2;
            }
            c = named;
        } catch (IllegalArgumentException e) {
            err.println("achates extract: " + e.getMessage());
            return 2;
        }
        List<Path> path = new ArrayList<>(classpath);
        if (c == Ir.Compiler.kotlinc && !path.contains(Compilers.kotlinStdlib())) {
            path.add(Compilers.kotlinStdlib());   // the pinned library Kotlin classes call (docs/fixture-format.md section 5)
        }
        byte[] bytes;
        Ir.Document doc;
        try {
            doc = Lifting.document(ClassPath.of(path), entries, c, closure);
            bytes = IrWriter.write(doc);
        } catch (EntryException | NoSuchFileException e) {
            err.println("achates extract: " + e.getMessage());
            return 1;
        } catch (LiftFailure | StructureFailure | IOException e) {
            NodeFailures.rethrow(e);
            PipelineFailures.root(e);
            PipelineFailures.rethrowInternal(e);
            err.println("achates extract: " + e.getMessage());
            return 2;
        }
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) {
            for (IrError e : errors) {
                err.println("achates extract: the lifter produced an invalid document: " + e);
            }
            return 2;
        }
        try {
            Path parent = out.toAbsolutePath().getParent();
            if (parent != null) {
                Files.createDirectories(parent);
            }
            Files.write(out, bytes);
        } catch (IOException e) {
            err.println("achates extract: cannot write " + out + ": " + e.getMessage());
            return 2;
        }
        long refused = doc.methods().stream().filter(m -> m instanceof Ir.Refused).count();
        stdout.println(out + ": " + doc.methods().size() + " method(s), " + refused + " refused, compiler " + c);
        return 0;
    }
}
