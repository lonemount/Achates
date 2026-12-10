import java.io.File;
import java.io.PrintStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.stream.Collectors;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

/**
 * M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): the set's seven plants are seven versions of one file
 * (IrReader.java), and run.sh started javac once for each. This is the same compiler with the same options in one JVM, started as
 * {@code java tools/PlantCompile.java <lib dir> <list>}; each line of the list is {@code <source>\t<classes dir>\t<log>}. For a
 * line it runs {@code javac -nowarn -proc:none -cp <lib dir>/* -d <classes dir> <source>}, the compiler's output to {@code <log>},
 * and writes {@code <classes dir>.ok} when the compiler returned 0. The {@code javac} command's launcher expands {@code <lib dir>/*}
 * to the directory's jars; the compiler in a JVM does not, so the jars are listed here (sorted: no two of the install's jars hold
 * one class, so the order decides nothing). run.sh's {@code planted} takes a directory that has its
 * {@code .ok}; for any other plant it runs plants.py and javac alone as before, so a plant that does not apply or compile is still
 * that plant's own line. Not product code.
 */
public final class PlantCompile {
    private PlantCompile() {}

    public static void main(String[] args) throws Exception {
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        String cp;
        try (var jars = Files.list(Path.of(args[0]))) {
            cp = jars.map(Path::toString).filter(j -> j.endsWith(".jar") || j.endsWith(".JAR")).sorted().collect(Collectors.joining(File.pathSeparator));
        }
        for (String line : Files.readAllLines(Path.of(args[1]))) {
            if (line.isEmpty()) continue;
            String[] f = line.split("\t", -1);
            Files.createDirectories(Path.of(f[1]));
            int rc;
            try (PrintStream log = new PrintStream(Files.newOutputStream(Path.of(f[2])), true)) {
                rc = javac.run(null, log, log, "-nowarn", "-proc:none", "-cp", cp, "-d", f[1], f[0]);
            }
            if (rc == 0) Files.writeString(Path.of(f[1] + ".ok"), "");
            System.out.println(rc + " " + f[1]);
        }
    }
}
