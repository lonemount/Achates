package achates.emit;

import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The examples of {@code docs/ir-spec.md} section 11: for each name, the Java source and the IR document that was
 * written from it. Read from the spec itself, so the emitter's tests cannot drift from it.
 */
final class SpecExamples {
    private SpecExamples() {}

    record Example(String name, String source, String json) {
        Ir.Document document() {
            try {
                return IrReader.read(json.getBytes(StandardCharsets.UTF_8));
            } catch (IrException e) {
                throw new AssertionError("example " + name + " is not valid: " + e.errors(), e);
            }
        }
    }

    private static final Pattern SOURCE = Pattern.compile("<!-- source: (\\S+) -->\\R```java\\R(.*?)```", Pattern.DOTALL);
    private static final Pattern EXAMPLE = Pattern.compile("<!-- example: valid/(\\S+) -->\\R```json\\R(.*?)```", Pattern.DOTALL);
    private static final Pattern SOURCE_M3 = Pattern.compile("<!-- source-m3: (\\S+) -->\\R```(java|kotlin)\\R(.*?)```", Pattern.DOTALL);
    private static final Pattern EXAMPLE_M3 = Pattern.compile("<!-- example-m3: valid/(\\S+) -->\\R```json\\R(.*?)```", Pattern.DOTALL);

    /** The ten examples of M1, whose methods are straight-line. */
    static Map<String, Example> load() throws IOException {
        Map<String, Example> out = new LinkedHashMap<>();
        for (Example e : read().values()) {
            if (!e.name().startsWith("m2-")) {
                out.put(e.name(), e);
            }
        }
        if (out.size() != 10) {
            throw new AssertionError("expected the 10 examples of docs/ir-spec.md section 11, found " + out.keySet());
        }
        return out;
    }

    /**
     * The examples of M2 (branches, switches, loops, calls, outlines): the Java source of each, which the JVM runs, and the
     * document that the lifter and the structurer write from it. {@code m2-irreducible} has no Java source (it is an
     * assembler listing, and its only method is refused), so its source is empty.
     */
    static Map<String, Example> loadM2() throws IOException {
        Map<String, Example> out = new LinkedHashMap<>();
        for (Example e : read().values()) {
            if (e.name().startsWith("m2-")) {
                out.put(e.name(), e);
            }
        }
        if (out.size() != 8) {
            throw new AssertionError("expected the 8 examples of M2 in docs/ir-spec.md section 11, found " + out.keySet());
        }
        return out;
    }

    /**
     * The examples of M3 (arrays, narrow types, null tests, {@code void}): the Java source of each, which the JVM runs, and the document that
     * the lifter and the structurer write from it. The source of {@code m3-kotlin} is Kotlin: its source is empty here (javac does not compile it).
     */
    static Map<String, Example> loadM3() throws IOException {
        String text = Files.readString(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        Map<String, String> sources = new LinkedHashMap<>();
        Matcher s = SOURCE_M3.matcher(text);
        while (s.find()) {
            sources.put(s.group(1), s.group(2).equals("java") ? s.group(3) : "");
        }
        Map<String, Example> out = new LinkedHashMap<>();
        Matcher e = EXAMPLE_M3.matcher(text);
        while (e.find()) {
            String src = sources.get(e.group(1));
            if (src == null) {
                throw new AssertionError("example " + e.group(1) + " has no source block");
            }
            out.put(e.group(1), new Example(e.group(1), src, e.group(2)));
        }
        if (out.size() != 7) {
            throw new AssertionError("expected the 7 examples of M3 in docs/ir-spec.md section 11, found " + out.keySet());
        }
        return out;
    }

    /** Objects, constructors, instance calls, throws and general descriptors (M4). */
    static Map<String, Example> loadM4() throws IOException {
        String text = Files.readString(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        Map<String, String> sources = new LinkedHashMap<>();
        Matcher source = Pattern.compile("<!-- source-m4: (\\S+) -->\\R```java\\R(.*?)```", Pattern.DOTALL).matcher(text);
        while (source.find()) sources.put(source.group(1), source.group(2));
        Map<String, Example> out = new LinkedHashMap<>();
        Matcher example = Pattern.compile("<!-- example-m4: valid/(\\S+) -->\\R```json\\R(.*?)```", Pattern.DOTALL).matcher(text);
        while (example.find()) {
            String name = example.group(1);
            if (!sources.containsKey(name)) throw new AssertionError("missing M4 source: " + name);
            out.put(name, new Example(name, sources.get(name), example.group(2)));
        }
        if (out.size() != 6) throw new AssertionError("expected six M4 examples, found " + out.keySet());
        return out;
    }

    private static Map<String, Example> read() throws IOException {
        String text = Files.readString(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        Map<String, String> sources = new LinkedHashMap<>();
        Matcher s = SOURCE.matcher(text);
        while (s.find()) {
            sources.put(s.group(1), s.group(2));
        }
        Map<String, Example> out = new LinkedHashMap<>();
        Matcher e = EXAMPLE.matcher(text);
        while (e.find()) {
            String name = e.group(1);
            String src = sources.get(name);
            if (src == null && !name.equals("m2-irreducible")) {
                throw new AssertionError("example " + name + " has no source block");
            }
            out.put(name, new Example(name, src == null ? "" : src, e.group(2)));
        }
        return out;
    }
}
