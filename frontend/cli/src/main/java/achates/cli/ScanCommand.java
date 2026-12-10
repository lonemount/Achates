package achates.cli;

import achates.ir.Ir;
import achates.scan.ScanReport;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/**
 * {@code achates scan} (PLAN §6.5, D14; {@code docs/scan.md}): the readiness report for the owners of a class path. It lifts every method (or the
 * entries) with the closure and runs the checker on the result, as {@code extract --closure} and {@code check} do, and stops there: no Lean is
 * written. The analysis is {@link Scanner}; the report and its two formats are {@link ScanReport}.
 */
@Command(
        name = "scan",
        mixinStandardHelpOptions = true,
        description = "Readiness report over a class path (docs/scan.md): the verdict and the reason codes with source lines of each method, a reason-code histogram, the"
                + " near-misses, hazard flags, closed_world outside constraints and a class-file cross-check. Analysis only, no Lean. Exit 0 when the report"
                + " is written; 1 when the request cannot be answered as given (an entry that is not on the class path, no compiler, no --entry or --all); 2 when the class path"
                + " is malformed, the report is written and some class could not be analysed (listed under Failures), or it cannot be written.")
public final class ScanCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--classpath", required = true, paramLabel = "DIR|JAR", description = "Directories and jars, separated by ':' or given by repeating the option. Empty elements are refused. A directory of class files laid out as"
            + " the output of `achates fixtures build` is scanned unit by unit (docs/scan.md section 2).")
    List<String> classpathValues = new ArrayList<>();

    @Option(names = "--all", description = "Scan every method that has code, of every class of the class path.")
    boolean all;

    @Option(names = "--entry", paramLabel = "ID", description = "Scan this method, <Class>#<name><descriptor>, and what it calls (repeat the option for each method).")
    List<String> entries = new ArrayList<>();

    @Option(names = "--compiler", description = "The compiler that produced the class files: ${COMPLETION-CANDIDATES}. Required unless a class path element names it by its place in the"
            + " build directory of `achates fixtures build` (<out>/<compiler>/...).")
    Ir.Compiler compiler;

    @Option(names = "--report", paramLabel = "REPORT.MD", description = "Write the Markdown report here (default: standard output, when --json is not given either).")
    Path report;

    @Option(names = "--json", paramLabel = "SCAN.JSON", description = "Write the report as JSON, schema achates-scan/0.2 (docs/scan.md section 4).")
    Path json;

    @Override
    public Integer call() {
        PrintWriter stdout = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (all == !entries.isEmpty()) {
            err.println("achates scan: give --all or at least one --entry, not both and not neither");
            return 1;
        }
        List<Path> classpath;
        try {
            classpath = ClassPathOption.parse(classpathValues, "--classpath");
        } catch (IllegalArgumentException e) {
            err.println("achates scan: " + e.getMessage());
            return 2;
        }
        ScanReport r;
        try {
            r = Scanner.scan(classpath, compiler, all ? List.of() : entries);
        } catch (Scanner.UsageException e) {
            err.println("achates scan: " + e.getMessage());
            return 1;
        } catch (IOException e) {
            err.println("achates scan: " + e);
            return 2;
        }
        try {
            write(json, r.toJson());
            if (report != null || json == null) {
                byte[] md = r.toMarkdown().getBytes(java.nio.charset.StandardCharsets.UTF_8);
                if (report != null) {
                    write(report, md);
                } else {
                    stdout.print(new String(md, java.nio.charset.StandardCharsets.UTF_8));
                }
            }
        } catch (IOException e) {
            err.println("achates scan: cannot write: " + e.getMessage());
            return 2;
        }
        ScanReport.Summary s = r.summary();
        stdout.println("scan: " + r.units().size() + " unit(s), " + s.methods() + " method(s): " + s.accepted() + " accepted, " + s.rejected() + " rejected, " + s.nearMisses()
                + " near-miss(es); " + r.outside().size() + " closed_world entry constraint(s), " + r.closedWorld().size() + " cross-check finding(s), " + s.failures() + " failure(s)");
        return s.failures() == 0 ? 0 : 2;
    }

    private static void write(Path file, byte[] bytes) throws IOException {
        if (file == null) {
            return;
        }
        Path parent = file.toAbsolutePath().getParent();
        if (parent != null) {
            Files.createDirectories(parent);
        }
        Files.write(file, bytes);
    }
}
