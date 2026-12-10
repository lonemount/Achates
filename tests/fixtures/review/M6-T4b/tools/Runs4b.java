package review;

import java.io.OutputStreamWriter;
import java.io.PrintStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.Charset;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;

/**
 * Round 2 of M6-T4b's review: the {@code achates run} calls of run.sh's checks 3 and 5 in one JVM (the CLI's own command line,
 * {@code achates.cli.Main.commandLine()}, as {@code bin/achates run} executes it), so that the set's cost does not grow by one JVM per
 * method. Usage: {@code Runs4b <list>}, each line {@code <ir>\t<lean exe>\t<method id>\t<inputs>\t<out>}: writes the command's stdout
 * to {@code <out>}, its stderr to {@code <out>.err}, and prints {@code <exit code> <out>}. The limits are run.sh's (generous: a loaded
 * gate must not turn a model call into a timeout line).
 *
 * <p>M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): {@code Runs4b --cli <list>} runs the {@code achates check} and
 * {@code achates lean} calls of the same checks the same way, so that twelve documents cost two JVMs and not twenty-four. Each line is
 * {@code <log>\t<argument>...}: the command line's stdout and stderr go to {@code <log>} as one stream in the order written (what
 * {@code > log 2>&1} gives; {@code System.out} and {@code System.err} too, in stdout's charset), its exit code to {@code <log>.rc}.
 * {@code Main.main} selects the image record store from {@code --cache}, {@code --root} and {@code --no-cache} before it executes; no
 * line of run.sh has one of them, so the store is the default one, as in a process of its own. A line this JVM does not reach
 * leaves no {@code <log>.rc}, and run.sh then runs that command alone through bin/achates as before.
 */
public final class Runs4b {
    private Runs4b() {}

    public static void main(String[] args) throws Exception {
        if (args.length == 2 && args[0].equals("--cli")) { cli(args[1]); return; }
        for (String line : Files.readAllLines(Path.of(args[0]))) {
            if (line.isEmpty()) continue;
            String[] f = line.split("\t", -1);
            StringWriter out = new StringWriter();
            StringWriter err = new StringWriter();
            int rc = achates.cli.Main.commandLine().setOut(new PrintWriter(out, true)).setErr(new PrintWriter(err, true))
                    .execute("run", "--ir", f[0], "--lean-exe", f[1], "--method", f[2], "--inputs", f[3], "--timeout", "60000", "--startup-timeout", "120000");
            Files.writeString(Path.of(f[4]), out.toString());
            Files.writeString(Path.of(f[4] + ".err"), err.toString());
            System.out.println(rc + " " + f[4]);
        }
    }

    private static void cli(String list) throws Exception {
        PrintStream stdout = System.out, stderr = System.err;
        Charset cs = stdout.charset();
        for (String line : Files.readAllLines(Path.of(list))) {
            if (line.isEmpty()) continue;
            String[] f = line.split("\t", -1);
            int rc;
            try (PrintStream both = new PrintStream(Files.newOutputStream(Path.of(f[0])), true, cs)) {
                PrintWriter w = new PrintWriter(new OutputStreamWriter(both, cs), true);
                System.setOut(both);
                System.setErr(both);
                try {
                    rc = achates.cli.Main.commandLine().setOut(w).setErr(w).execute(Arrays.copyOfRange(f, 1, f.length));
                } finally {
                    w.flush();
                    System.setOut(stdout);
                    System.setErr(stderr);
                }
            }
            Files.writeString(Path.of(f[0] + ".rc"), rc + "\n");
            stdout.println(rc + " " + f[0]);
        }
    }
}
