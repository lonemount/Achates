package achates.cli;

import achates.diff.DiffInputs;
import achates.fixture.ClassFile;
import achates.fixture.Part;
import achates.fixture.Resolver;
import achates.lift.ClassPath;
import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * The per-method bounds of a library of {@code realworld/libs.toml} (M7-T7; decision "M7-T4", item 5): a library method has no header to carry a {@code bound}
 * (docs/fixture-format.md 9.2), so the file carries it, under {@code [[library.bounds]]}, and {@code achates eval-corpus} applies it to that method's inputs
 * exactly as the harness applies a header's: the same checks of the target and the range ({@link Resolver#checkBound}, the build check of 9.2), the same
 * ranges and length options ({@link DiffUnits#addRanges}, which the edge values folded into the range and the random values folded into it follow). Pinned
 * inputs stay unbounded. A bound is not an assumption of the verdict (9.2, "What a bound is not").
 */
final class CorpusBounds {
    private CorpusBounds() {}

    /** The ranges and the length options of the bounded methods of a library, by method id, in the form {@link achates.diff.Unit} takes them. */
    record Resolved(Map<String, List<DiffInputs.Range>> ranges, Map<String, List<DiffInputs.Range>> lengths) {
        static final Resolved NONE = new Resolved(Map.of(), Map.of());

        /** This library's bounds for the methods in {@code ids} only. */
        Resolved restrictedTo(Set<String> ids) {
            Map<String, List<DiffInputs.Range>> r = new LinkedHashMap<>();
            Map<String, List<DiffInputs.Range>> l = new LinkedHashMap<>();
            ranges.forEach((k, v) -> {
                if (ids.contains(k)) {
                    r.put(k, v);
                }
            });
            lengths.forEach((k, v) -> {
                if (ids.contains(k)) {
                    l.put(k, v);
                }
            });
            return new Resolved(r, l);
        }
    }

    /**
     * Resolves the bounds of {@code lib} against the class files of its own jar. Stops, naming {@code libsFile} and the line, at a method whose class or whose
     * name and descriptor the jar does not have, and at a target or a range that 9.2's build check refuses for that method.
     *
     * @param libsFile the libs file as shown in a message
     * @param ownJar the library's own jar (a bound names a method of the library, never of a dependency)
     */
    static Resolved resolve(String libsFile, CorpusLibs.Library lib, Path ownJar) throws IOException, CorpusLibs.LibsException {
        if (lib.bounds().isEmpty()) {
            return Resolved.NONE;
        }
        ClassPath own = ClassPath.of(List.of(ownJar));
        Map<String, Resolver.Entry> entries = new LinkedHashMap<>();
        Map<String, List<Part.Bound>> bounds = new LinkedHashMap<>();
        for (CorpusLibs.Bound b : lib.bounds()) {
            Resolver.Entry entry = entries.get(b.method());
            if (entry == null) {
                entry = find(libsFile, lib, own, b);
                entries.put(b.method(), entry);
            }
            Resolver.BoundError error = Resolver.checkBound(entry, b.parsed());
            if (error != null) {
                throw new CorpusLibs.LibsException(libsFile + ":" + b.boundLine() + ": " + lib.name() + ": " + error.rule() + ": " + error.message());
            }
            bounds.computeIfAbsent(b.method(), k -> new ArrayList<>()).add(b.parsed());
        }
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        Map<String, List<DiffInputs.Range>> lengths = new LinkedHashMap<>();
        bounds.forEach((method, list) -> DiffUnits.addRanges(ranges, lengths, entries.get(method), list));
        return new Resolved(ranges, lengths);
    }

    private static Resolver.Entry find(String libsFile, CorpusLibs.Library lib, ClassPath own, CorpusLibs.Bound b) throws IOException, CorpusLibs.LibsException {
        int hash = b.method().indexOf('#');
        String cls = b.method().substring(0, hash);
        String member = b.method().substring(hash + 1);
        Optional<byte[]> bytes = own.find(cls);
        if (bytes.isEmpty()) {
            throw new CorpusLibs.LibsException(libsFile + ":" + b.methodLine() + ": " + lib.name() + ": the jar " + lib.jar().file() + " has no class " + cls);
        }
        ClassFile file;
        try {
            file = ClassFile.parse(bytes.get());
        } catch (IOException e) {
            throw new CorpusLibs.LibsException(libsFile + ":" + b.methodLine() + ": " + lib.name() + ": the class file of " + cls + " does not read: " + e.getMessage());
        }
        for (ClassFile.Method m : file.methods()) {
            if ((m.name() + m.desc()).equals(member)) {
                return new Resolver.Entry(cls.replace('.', '/'), m);
            }
        }
        throw new CorpusLibs.LibsException(libsFile + ":" + b.methodLine() + ": " + lib.name() + ": " + cls + " has no method " + member);
    }
}
