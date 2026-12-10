import java.io.*;
import java.nio.file.*;
import java.util.*;

/** C1-S5-f1 acceptance (b), using the unchanged K helpers and their native trace tables. */
public final class KChecks {
    static Path repo, scratch, cp, a, b, owner, traces;
    static Set<Path> declared;
    static Map<String,String> environment;
    static void check(String label, String main, List<String> args, String reader) throws Exception {
        var java = Path.of(System.getProperty("java.home"), "bin/java").toString();
        var command = new ArrayList<>(List.of(java, "--enable-preview", "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData",
                "--class-path", cp.toString(), "NativeTrace", "--record", traces.resolve(label + ".tsv").toString(), "--",
                java, "--class-path", cp.toString(), main));
        command.addAll(args);
        Files.write(scratch.resolve(label + ".argv"), command);
        RunCatalog.Result result = RunCatalog.run(owner, command, environment, 60);
        Files.writeString(scratch.resolve(label + ".stdout"), result.stdout());
        Files.writeString(scratch.resolve(label + ".stderr"), result.stderr());
        System.out.print(result.stdout());
        System.err.print(result.stderr());
        String allowed = RunCatalog.traceAllowed(main, result.exit());
        var config = new TraceKinds.Config(repo, scratch, traces, Path.of("/cache/achates"), Path.of(System.getProperty("java.home")), null,
                List.of(a), List.of(b), List.of(cp), declared, List.of(), List.of(), Set.of(allowed.split(",")),
                result.exit() == 0 ? reader : "any");
        try (var out = new PrintWriter(Files.newBufferedWriter(scratch.resolve(label + ".kinds")))) {
            var judged = TraceKinds.judge(traces.resolve(label + ".tsv"), config, row -> out.println("RED\t" + row));
            judged.opened().forEach((kind, paths) -> out.println("kind\t" + kind + "\t" + paths.size()));
            judged.refused().forEach((kind, paths) -> out.println("refused\t" + kind + "\t" + paths.size()));
            out.println("red\t" + judged.red());
            out.println("nest reader\t" + judged.readerOpened());
            out.println("end\t" + judged.trace().end());
            out.println("sha256\t" + judged.trace().digest());
            if (out.checkError() || judged.red() != 0) throw new IOException(label + " trace is red; see " + label + ".kinds");
        }
        System.out.println(label + ": exit " + result.exit());
        if (result.exit() != 0) throw new IOException(label + " stopped; no later check or acceptance step run");
    }
    public static void main(String[] args) throws Exception {
        repo = Path.of(args[0]); scratch = Path.of(args[1]); cp = scratch.resolve("classes");
        a = scratch.resolve("A/lib"); b = scratch.resolve("B/lib");
        owner = Files.createDirectory(scratch.resolve("owner")); traces = Files.createDirectory(scratch.resolve("traces"));
        RunCatalog.makeOwnerDirectories(owner);
        Path jdk = Path.of(System.getProperty("java.home"));
        environment = RunCatalog.environmentForOwner(owner, owner.resolve("store"), jdk, jdk, Map.of("LANG", "C.UTF-8"));
        Path nests = scratch.resolve("nests.txt"), brackets = scratch.resolve("brackets.tsv");
        declared = Set.of(nests, brackets, scratch.resolve("changed-paths"), scratch.resolve("A-build.gradle.kts"), scratch.resolve("B-build.gradle.kts"));
        check("Ka", "KeyCode", List.of(a.toString(), b.toString(), nests.toString()), "present");
        check("Kb", "ChangedPaths", List.of(scratch.resolve("changed-paths").toString(), scratch.resolve("A-build.gradle.kts").toString(), scratch.resolve("B-build.gradle.kts").toString()), "absent");
        check("Kc-shape", "ShapeCode", List.of(a.toString(), b.toString(), brackets.toString()), "absent");
        check("Kc-keep", "KeepCode", List.of(a.toString(), b.toString(), nests.toString()), "present");
    }
}
