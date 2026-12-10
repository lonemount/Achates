package achates.cli;

import achates.gen.Generator;
import achates.ir.JsonTree;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The entries of the generated seed set as the generator's {@code gen-manifest.json} lists them (docs/generator.md sections 5 and 14): the ids of each
 * program, in the manifest's order, and for a method that one source language alone writes, that language. A compiler reads its own language's entries:
 * {@code javac} and {@code ecj} the Java twin's, {@code kotlinc} the Kotlin source's. The manifest names the entries the comparison is about, so the
 * synthetic helpers a compiler adds ({@code $default} functions, {@code copy$default}, the object methods of a data class) are not selected.
 */
final class GeneratedEntries {
    /**
     * The names that follow a program's number in the classes the generator writes beside its file class {@code G0042}: the object of {@code m4}, and
     * the data class, the constants holder and the closed hierarchy (a sealed class and its three variants) of {@code m6}. The pattern of an id, and
     * the family check of the compiled classes ({@code GoldenIr.GeneratedClassPaths}), read the same list.
     */
    static final String CLASS_SUFFIXES = "Obj|Data|Constants|Shape|Point|Pair|Empty";

    /** An id of the seed set: {@code gen.G0042#m0(II)I}, or a method of the program's own classes: {@code gen.G0042Data#component1()I}. */
    static final Pattern ID = Pattern.compile("gen\\.(G[0-9]{4})(?:" + CLASS_SUFFIXES + ")?#.+");

    private record Entry(String id, String lang) {}

    private final Map<String, List<Entry>> programs;

    private GeneratedEntries(Map<String, List<Entry>> programs) {
        this.programs = programs;
    }

    /** The language of the source that a compiler of the seed set reads, as the manifest's {@code lang} names it. */
    static String language(String compiler) {
        String extension = DiffUnits.SEED_SET_COMPILERS.get(compiler);
        if (extension == null) throw new IllegalArgumentException("not a compiler of the seed set: " + compiler);
        return extension.equals(".kt") ? "kotlin" : "java";
    }

    /** Reads the manifest of a run of {@code achates gen}; a manifest that the generator could not have written is refused. */
    static GeneratedEntries read(Path manifest) throws IOException {
        return read(manifest, Files.readAllBytes(manifest));
    }

    static GeneratedEntries read(Path manifest, byte[] source) throws IOException {
        JsonTree.Node root;
        try {
            root = JsonTree.parse(source);
        } catch (JsonTree.SyntaxException e) {
            throw new IOException("generated manifest " + manifest + ": " + e.getMessage(), e);
        }
        if (!(root instanceof JsonTree.Obj top) || !(top.members().get("schema") instanceof JsonTree.Str schema)
                || !schema.value().equals(Generator.SCHEMA) || !(top.members().get("methods") instanceof JsonTree.Arr methods)) {
            throw new IOException("generated manifest " + manifest + ": not an " + Generator.SCHEMA + " manifest");
        }
        Map<String, List<Entry>> programs = new LinkedHashMap<>();
        Set<String> seen = new LinkedHashSet<>();
        for (JsonTree.Node n : methods.items()) {
            if (!(n instanceof JsonTree.Obj o) || !(o.members().get("id") instanceof JsonTree.Str id)) {
                throw new IOException("generated manifest " + manifest + ": a method without an id");
            }
            Matcher m = ID.matcher(id.value());
            if (!m.matches()) throw new IOException("generated manifest " + manifest + ": the id " + id.value() + " is outside the seed set's programs");
            if (!seen.add(id.value())) throw new IOException("generated manifest " + manifest + ": the id " + id.value() + " is listed twice");
            String lang = null;
            if (o.members().containsKey("lang")) {
                if (!(o.members().get("lang") instanceof JsonTree.Str l) || !(l.value().equals("java") || l.value().equals("kotlin"))) {
                    throw new IOException("generated manifest " + manifest + ": the language of " + id.value() + " is neither java nor kotlin");
                }
                lang = l.value();
            }
            programs.computeIfAbsent("gen." + m.group(1), k -> new ArrayList<>()).add(new Entry(id.value(), lang));
        }
        return new GeneratedEntries(programs);
    }

    Set<String> programs() {
        return Set.copyOf(programs.keySet());
    }

    /**
     * The entries of {@code program} ({@code gen.G0042}) that {@code compiler} reads, in the manifest's order. A program the manifest does not list is
     * an error, not an empty chunk: the sources and the manifest of one run come from one generator call.
     */
    List<String> ids(String program, String compiler) throws IOException {
        List<Entry> entries = programs.get(program);
        if (entries == null) throw new IOException("generated manifest lists no method of " + program);
        String language = language(compiler);
        List<String> ids = new ArrayList<>();
        for (Entry e : entries) {
            if (e.lang() == null || e.lang().equals(language)) ids.add(e.id());
        }
        return ids;
    }
}
