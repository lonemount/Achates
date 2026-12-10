package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.diff.DiffInputs;
import achates.diff.Unit;
import achates.ir.Ir;
import achates.ir.IrReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** The shapes that {@link DiffUnits#shapes} gives the methods of a fixture unit that have an array parameter (the manifest's {@code writes}, as positions). */
@Tag("fast")
class DiffUnitsShapesTest {
    @TempDir Path tmp;

    private static int run(String... args) {
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(new StringWriter(), true));
        cl.setErr(new PrintWriter(new StringWriter(), true));
        return cl.execute(args);
    }

    private static final String SOURCE =
            "package p;\n"
                    + "public class A {\n"
                    + "  public static void fill(int[] a, int[] b, int n) { b[0] = n; }\n"
                    + "  public static void both(int[] a, int[] b) { a[0] = 1; b[0] = 2; }\n"
                    + "  public static int sum(int[] a) { return a[0]; }\n"
                    + "  public static int plain(int x) { return x + 1; }\n"
                    + "}\n";

    private static final List<String> IDS = List.of("p.A#fill([I[II)V", "p.A#both([I[I)V", "p.A#sum([I)I", "p.A#plain(I)I");

    @Test
    void anArrayMethodGetsTheParametersTheManifestSaysItWrites() throws Exception {
        Path src = tmp.resolve("src/p/A.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, SOURCE);
        Path classes = Files.createDirectories(tmp.resolve("classes"));
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-g", "--release", "21", "-d", classes.toString(), src.toString()));
        Path ir = tmp.resolve("ir.json");
        assertEquals(0, run(extractArgs(classes, ir)));
        Path manifest = tmp.resolve("m.json");
        assertEquals(0, run("check", ir.toString(), "--out", manifest.toString()));

        Ir.Document doc = IrReader.read(ir);
        String text = Files.readString(manifest, StandardCharsets.UTF_8);
        Map<String, Unit.Shape> shapes = DiffUnits.shapes(text, doc, IDS);

        assertEquals(List.of("p.A#both([I[I)V", "p.A#fill([I[II)V", "p.A#sum([I)I"), shapes.keySet().stream().sorted().toList(), "only the methods with an array parameter");
        assertEquals(List.of(1), shapes.get("p.A#fill([I[II)V").writes(), "the parameter b, as a position");
        assertEquals(List.of(0, 1), shapes.get("p.A#both([I[I)V").writes(), "ascending");
        assertEquals(List.of(), shapes.get("p.A#sum([I)I").writes(), "a method that writes none");
        assertEquals(DiffInputs.ArrayOptions.NONE, shapes.get("p.A#fill([I[II)V").arrays());
        Map<String, Unit.Shape> bounded = DiffUnits.shapes(text, doc, IDS, Map.of(
                "p.A#fill([I[II)V", java.util.Arrays.asList(null, new DiffInputs.Range(2, 4), null),
                "p.A#sum([I)I", java.util.Arrays.asList((DiffInputs.Range) null)));
        assertEquals(java.util.Arrays.asList(null, new DiffInputs.Range(2, 4), null), bounded.get("p.A#fill([I[II)V").arrays().lengths());
        assertEquals(shapes.get("p.A#fill([I[II)V").writes(), bounded.get("p.A#fill([I[II)V").writes());
        assertEquals(shapes.get("p.A#fill([I[II)V").run(), bounded.get("p.A#fill([I[II)V").run());
        assertEquals(DiffInputs.ArrayOptions.NONE, bounded.get("p.A#sum([I)I").arrays(), "an unbounded part keeps the default recipe");
        assertEquals(List.of("p.A#sum([I)I"), List.copyOf(DiffUnits.shapes(text, doc, List.of("p.A#sum([I)I")).keySet()), "only the ids asked for");
    }

    /** {@code extract --compiler javac --classpath <classes> (--entry id)* --out <file>}. */
    private static String[] extractArgs(Path classes, Path out) {
        List<String> args = new java.util.ArrayList<>(List.of("extract", "--compiler", "javac", "--classpath", classes.toString()));
        for (String id : IDS) {
            args.add("--entry");
            args.add(id);
        }
        args.add("--out");
        args.add(out.toString());
        return args.toArray(new String[0]);
    }
}
