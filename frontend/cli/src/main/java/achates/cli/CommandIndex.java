package achates.cli;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;
import picocli.CommandLine.Command;

/** Build-time command registration: help metadata is a resource, not a runtime class reference. */
public final class CommandIndex {
    private CommandIndex() {}

    private static final List<String> CLASSES = List.of(
            "AdaptCommand", "AffectedCommand", "CheckCommand", "ConformanceCommand", "CounterexampleCommand", "CoverageCommand",
            "DiffCommand", "EvalCorpusCommand", "EvidenceCommand", "ExtractCommand", "FixturesCommand", "GenCommand", "GeneratedTvCoverCommand", "JdkClosureCommand",
            "JvmRunCommand", "LeanCommand", "LicensesCommand", "MutateCommand", "MutationToolCommand", "NearMissCommand", "ReduceCommand", "RunCommand", "ScanCommand", "ValidateIrCommand",
            "FixturesCommand$Lint", "FixturesCommand$Build", "FixturesCommand$ListCmd", "FixturesCommand$Golden",
            "FixturesCommand$WriteIr", "FixturesCommand$WriteLean", "FixturesCommand$Dump", "LicensesCommand$Match", "LicensesCommand$Check", "LicensesCommand$Jar");

    public static void main(String[] args) throws Exception {
        List<String> rows = new ArrayList<>();
        for (String name : CLASSES) {
            Class<?> type = Class.forName("achates.cli." + name, false, CommandIndex.class.getClassLoader());
            Command command = type.getAnnotation(Command.class);
            String parent = type.getEnclosingClass() == null ? "" : type.getEnclosingClass().getAnnotation(Command.class).name() + "/";
            String description = Base64.getEncoder().encodeToString(String.join("\0", command.description()).getBytes(StandardCharsets.UTF_8));
            rows.add(String.join("\t", parent + command.name(), type.getName(), "" + command.hidden(),
                    Base64.getEncoder().encodeToString(String.join("\0", command.aliases()).getBytes(StandardCharsets.UTF_8)), description));
        }
        Path out = Path.of(args[0]);
        Files.createDirectories(out.getParent());
        Files.writeString(out, String.join("\n", rows) + "\n", StandardCharsets.UTF_8);
    }
}
