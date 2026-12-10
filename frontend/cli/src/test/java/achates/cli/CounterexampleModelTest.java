package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.value.Value;
import achates.value.ValueCodec;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/**
 * {@code achates counterexample} on a built model (M8-T6): the model of a method of a small jar is built by {@code lake}, the command finds no disagreement; a
 * copy of its package, edited so that the model is wrong on one edge input, is found by the command, by the input alone, and by no other input.
 */
@Tag("gate")
class CounterexampleModelTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        return new Result(cl.execute(args), out.toString(), err.toString());
    }

    private static Result run(List<String> args, String... more) {
        List<String> all = new ArrayList<>(args);
        all.addAll(List.of(more));
        return run(all.toArray(String[]::new));
    }

    private static void copyWithoutLake(Path from, Path to) throws IOException {
        try (Stream<Path> files = Files.walk(from)) {
            for (Path file : (Iterable<Path>) files::iterator) {
                Path relative = from.relativize(file);
                if (relative.startsWith(".lake")) {
                    continue;
                }
                if (Files.isDirectory(file)) {
                    Files.createDirectories(to.resolve(relative));
                } else {
                    Files.copy(file, to.resolve(relative));
                }
            }
        }
    }

    @Test
    void anEditedModelThatDisagreesOnOneEdgeInputIsFoundAndAnUnchangedOneIsNot() throws Exception {
        Path jar = CorpusTestJars.compiledJar(Files.createDirectories(tmp.resolve("jars")), "lib-1.jar", Map.of("p/A.java", """
                package p;
                public class A {
                    public static int add(int a, int b) { return a + b; }
                    public static int sub(int a, int b) { return a - b; }
                }
                """));
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        String id = "p.A#add(II)I";
        List<String> base = List.of("counterexample", "--method", id, "--class-path", jar.toString(), "--out", tmp.resolve("lean").toString(),
                "--cache", tmp.resolve("cache").toString(), "--root", repo.toString());

        Result unchanged = run(base);
        assertEquals(0, unchanged.exit(), unchanged.out() + unchanged.err());
        assertTrue(unchanged.out().contains("seed 20260930"), "the seed is printed: " + unchanged.out());
        assertTrue(unchanged.out().contains("model package " + tmp.resolve("lean/c0000")), unchanged.out());
        assertTrue(unchanged.out().strip().endsWith("no disagreement in 200 inputs"), unchanged.out());

        // a copy of the printed package, edited: the model is wrong when both arguments are Integer.MAX_VALUE, an edge input, and nowhere else
        Path copy = tmp.resolve("copy");
        copyWithoutLake(tmp.resolve("lean/c0000"), copy);
        String funs = Files.readString(copy.resolve("Funs.lean"));
        // the parameters are called a and b with the debug names and p0 and p1 without them
        String wrong = funs.replaceAll("\\.ok \\(_root_\\.Java\\.iadd (\\w+) (\\w+)\\)", ".ok (if $1 == 2147483647 && $2 == 2147483647 then 0 else _root_.Java.iadd $1 $2)");
        assertNotEquals(funs, wrong, "the edit found the model of add: " + funs);
        Files.writeString(copy.resolve("Funs.lean"), wrong);
        String line = ValueCodec.encodeInput(List.of(new Value.Int(Integer.MAX_VALUE), new Value.Int(Integer.MAX_VALUE)));

        Result edited = run(base, "--package", copy.toString());
        assertEquals(1, edited.exit(), edited.out() + edited.err());
        assertTrue(edited.out().contains("model package " + copy), edited.out());
        assertTrue(edited.out().contains(": " + line + "\n"), edited.out());
        assertTrue(edited.out().contains("    jvm:   {\"v\":\"achates-value/0.1\",\"ok\":-2,\"post\":[]}\n    model: {\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}\n"), edited.out());
        assertTrue(edited.out().strip().endsWith("1 disagreement(s) in 200 inputs"), edited.out());

        // the input alone, from a file, and one that the edit does not touch
        Path file = tmp.resolve("in.ndjson");
        String fine = ValueCodec.encodeInput(List.of(new Value.Int(1), new Value.Int(2)));
        Files.writeString(file, fine + "\n" + line + "\n");
        Result again = run(base, "--package", copy.toString(), "--inputs", file.toString());
        assertEquals(1, again.exit(), again.out() + again.err());
        assertTrue(again.out().contains("  row 2 mismatch: " + line), again.out());
        assertTrue(again.out().strip().endsWith("1 disagreement(s) in 2 inputs"), again.out());
        Files.writeString(file, fine + "\n");
        Result onlyFine = run(base, "--package", copy.toString(), "--inputs", file.toString());
        assertEquals(0, onlyFine.exit(), onlyFine.out() + onlyFine.err());
        assertTrue(onlyFine.out().strip().endsWith("no disagreement in 1 inputs"), onlyFine.out());

        // a model that lacks the method is exit 2: sub is not in add's package
        Result noModel = run(List.of("counterexample", "--method", "p.A#sub(II)I", "--class-path", jar.toString(), "--out", tmp.resolve("lean-sub").toString(),
                "--cache", tmp.resolve("cache").toString(), "--root", repo.toString()), "--package", copy.toString());
        assertEquals(2, noModel.exit(), noModel.out() + noModel.err());
        assertTrue(noModel.err().contains("no model: the registry of"), noModel.err());
    }
}
