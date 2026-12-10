package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;
import java.util.concurrent.TimeUnit;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The runtime part of every key is the hash of the whole runtime and "what it imports" (decision "M3-T13a split", item 3): that is the toolchain and the Lake
 * files, because the runtime imports only itself and Lean core. This asks Lean (`lake env lean --deps`), not the text: no module of the runtime may import a
 * module of {@code lean/} outside the runtime, or of a package, and then {@code RuntimeKey} no longer stands for what the runtime reads.
 */
@Tag("fast")
class RuntimeImportsTest {
    private static Path leanDir() {
        return Path.of(System.getProperty("achates.lean.dir"));
    }

    /** Lake in {@code dir}, the {@code lean/} of a checkout, by the route (M8-T5s): the script checks the checkout first. */
    private static String lean(Path dir, String... lakeArguments) throws IOException, InterruptedException {
        List<String> command = achates.verify.LakeRoute.command(achates.verify.LakeRoute.rootOf(dir), dir, lakeArguments);
        Process p = new ProcessBuilder(command).redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertTrue(p.waitFor(5, TimeUnit.MINUTES), String.join(" ", command));
        assertEquals(0, p.exitValue(), String.join(" ", command) + ":\n" + out);
        return out;
    }

    @Test
    void noModuleOfTheRuntimeImportsAModuleOutsideTheRuntimeAndLeanCore() throws Exception {
        Path lean = leanDir();
        lean(lean, "build", "AchatesExec");   // `--deps` finds an import by its .olean
        Path core = Path.of(lean(lean, "env", "lean", "--print-prefix").strip()).resolve("lib/lean").toRealPath();
        Path built = lean.resolve(".lake/build/lib/lean").toRealPath();
        List<Path> files = new ArrayList<>(List.of(lean.resolve("AchatesExec.lean")));
        try (Stream<Path> s = Files.walk(lean.resolve("AchatesExec"))) {
            s.filter(p -> p.toString().endsWith(".lean")).sorted().forEach(files::add);
        }
        assertTrue(files.size() > 2, "the runtime's modules: " + files);
        TreeSet<String> inside = new TreeSet<>();
        TreeSet<String> outside = new TreeSet<>();
        int core0 = 0;
        for (Path file : files) {
            for (String line : lean(lean, "env", "lean", "--deps", file.toString()).lines().map(String::strip).filter(l -> !l.isEmpty()).toList()) {
                Path dep = Path.of(line).toRealPath();
                if (dep.startsWith(core)) {
                    core0++;
                } else if (dep.equals(built.resolve("AchatesExec.olean")) || dep.startsWith(built.resolve("AchatesExec"))) {
                    inside.add(built.relativize(dep).toString());
                } else {
                    outside.add(file.getFileName() + " imports " + dep);
                }
            }
        }
        assertEquals(new TreeSet<String>(), outside, "a module of the runtime imports what RuntimeKey does not hash");
        assertTrue(core0 > 0, "the runtime imports Lean core (Init): the check saw its imports");
        assertTrue(inside.size() > 2, "and its own modules: " + inside);
    }
}
