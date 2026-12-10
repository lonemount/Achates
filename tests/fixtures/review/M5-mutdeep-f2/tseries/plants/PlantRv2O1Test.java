package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant, written by the reviewer's helper t-notes: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** O1's plant (t-notes, reviewer step 2), in Θ1's and Θ2's form. For ONE T run of a series, then removed.
 *  Under T: delegates /usr/bin/true through NativeTrace (so T keeps a copy), takes T's record from its tracer's
 *  cmdline, lists the record's directory and the copies' directory, and opens the first copy by name, read-only.
 *  Prints its expected rows (Z3) as Z3-EXPECTED lines; the series driver extracts them from the test's XML.
 *  At the head (after R2 and Π) the expected set is SIX rows: five red-T-own and the tracer's cmdline, red-process. */
@Tag("fast")
class PlantRv2O1Test {
    @TempDir Path scratch;

    static long tracerPid() throws Exception {
        for (String line : Files.readAllLines(Path.of("/proc/self/status")))
            if (line.startsWith("TracerPid:")) return Long.parseLong(line.substring(10).strip());
        throw new IllegalStateException("TracerPid missing");
    }
    static void expect(String kind, String call, long flags, Path path) {
        System.out.println("Z3-EXPECTED\t" + kind + "\t" + call + "\t" + flags + "\topened\t" + path.toUri().toASCIIString());
    }
    /** The plant's compile: class path and source path one new empty directory, -d and every source absolute (Θ1). */
    Path compile() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path classes = Files.createDirectory(scratch.resolve("classes")), empty = Files.createDirectory(scratch.resolve("empty"));
        var errors = new ByteArrayOutputStream();
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, errors, errors, "--enable-preview", "--release", "21",
                "--class-path", empty.toString(), "--source-path", empty.toString(), "-d", classes.toString(),
                repo.resolve("mutation/NativeDomain.java").toString(), repo.resolve("mutation/NativeTrace.java").toString()), errors.toString());
        return classes;
    }

    @Test
    void readsTheOwnersCopyAfterDelegatingTrue() throws Exception {
        long tracer = tracerPid();
        assertNotEquals(0L, tracer, "O1's plant runs under T only");
        System.out.println("O1-test-process\t" + ProcessHandle.current().pid() + "\ttracer\t" + tracer + "\tscratch\t" + scratch);
        Path classes = compile();
        Path record = scratch.resolve("delegated.tsv");
        var command = List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview", "--enable-native-access=ALL-UNNAMED",
                "-XX:-UsePerfData", "--class-path", classes.toString(), "NativeTrace", "--record", record.toString(), "--", "/usr/bin/true");
        Process delegation = new ProcessBuilder(command).directory(scratch.toFile()).redirectErrorStream(true).start();   // Θ2
        String text = new String(delegation.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertEquals(0, delegation.waitFor(), text);
        System.out.println("O1-process\t" + delegation.pid());
        Path cmdline = Path.of("/proc/" + tracer + "/cmdline");
        List<String> words = List.of(new String(Files.readAllBytes(cmdline), StandardCharsets.UTF_8).split("\0"));
        expect("red-process", "openat", 0, cmdline);
        Path owner = Path.of(words.get(words.indexOf("--record") + 1));
        Path copies = null;
        try (var listing = Files.newDirectoryStream(owner.getParent())) {   // openat(O_RDONLY)=0, then getdents64
            for (Path entry : listing) if (entry.getFileName().toString().startsWith(owner.getFileName() + ".copies-")) copies = entry;
        }
        expect("red-T-own", "openat", 0, owner.getParent()); expect("red-T-own", "getdents64", 65536, owner.getParent());
        assertNotNull(copies, "no copies directory beside " + owner);
        var names = new ArrayList<Path>();
        try (var listing = Files.newDirectoryStream(copies)) { for (Path entry : listing) names.add(entry); }
        expect("red-T-own", "openat", 0, copies); expect("red-T-own", "getdents64", 65536, copies);
        Collections.sort(names);
        Path first = names.getFirst();
        try (var input = Files.newInputStream(first)) { System.out.println("O1-read\t" + first + "\t" + input.read()); }
        expect("red-T-own", "openat", 0, first);
    }
}
