package achates.cli;

import achates.fixture.Fixture;
import achates.fixture.Milestone;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Stream;

/**
 * The comparison of a kind of result with the files kept under {@code tests/fixtures/expected/<kind>/}, and their update: the rules of
 * {@link GoldenIr#compare} for files that the extraction does not make (the results of {@code achates evidence}). A file the run produced and the directory
 * lacks fails for a fixture of an earlier milestone and is listed for one of {@code milestone}; one that differs fails; one the directory has and no run
 * produced is stale and fails, unless {@code partial} (only some fixtures were run).
 */
final class ExpectedResults {
    private ExpectedResults() {}

    /**
     * What a kind of result is called in a message, and the command that fixes it.
     *
     * @param noun {@code evidence result}
     * @param fix the command that writes the files, in backticks
     */
    record Kind(String noun, String fix, String suffix) {}

    static GoldenIr.Report compare(Map<String, byte[]> files, Map<String, Fixture> owners, Set<String> failedMethods, Path dir, Kind kind, int milestone, boolean partial) {
        List<String> lines = new ArrayList<>();
        int failures = 0;
        int matched = 0;
        int missingCurrent = 0;
        for (Map.Entry<String, byte[]> e : files.entrySet()) {
            Path file = dir.resolve(e.getKey());
            Fixture f = owners.get(e.getKey());
            if (!Files.isRegularFile(file)) {
                if (Milestone.isAtLeast(f.header().parts().get(0).milestone(), milestone)) {
                    lines.add("missing " + kind.noun() + " (listed, not failing: a fixture of M" + milestone + "): " + e.getKey());
                    missingCurrent++;
                } else {
                    lines.add("MISSING " + kind.noun() + ": " + e.getKey() + " (fixture of M" + f.header().parts().get(0).milestone() + "; " + kind.fix() + ")");
                    failures++;
                }
                continue;
            }
            byte[] want = read(file);
            if (Arrays.equals(want, e.getValue())) {
                matched++;
            } else {
                lines.add("DIFFERS from the " + kind.noun() + ": " + e.getKey() + ": " + GoldenIr.firstDifference(want, e.getValue()));
                failures++;
            }
        }
        if (!partial) {
            for (String g : existing(dir, kind.suffix())) {
                if (!files.containsKey(g)) {
                    lines.add("STALE " + kind.noun() + ": " + g + (failedMethods.contains(g)
                            ? " (an active fixture's method failed, so this run produced no result)"
                            : " (no active fixture and wired compiler produces it)"));
                    failures++;
                }
            }
        }
        return new GoldenIr.Report(lines, failures, matched, missingCurrent);
    }

    /** Writes the files that differ from the directory's, and removes the stale ones unless {@code partial}; returns what it did. */
    static List<String> update(Map<String, byte[]> files, Path dir, Kind kind, boolean partial) {
        List<String> lines = new ArrayList<>();
        for (Map.Entry<String, byte[]> e : files.entrySet()) {
            Path file = dir.resolve(e.getKey());
            boolean exists = Files.isRegularFile(file);
            if (exists && Arrays.equals(read(file), e.getValue())) {
                continue;
            }
            try {
                Files.createDirectories(file.getParent());
                Files.write(file, e.getValue());
            } catch (IOException ex) {
                throw new UncheckedIOException(ex);
            }
            lines.add((exists ? "updated " : "wrote ") + e.getKey());
        }
        if (!partial) {
            for (String g : existing(dir, kind.suffix())) {
                if (!files.containsKey(g)) {
                    try {
                        Files.delete(dir.resolve(g));
                    } catch (IOException ex) {
                        throw new UncheckedIOException(ex);
                    }
                    lines.add("removed " + g);
                }
            }
        }
        return lines;
    }

    private static Set<String> existing(Path dir, String suffix) {
        if (!Files.isDirectory(dir)) {
            return Set.of();
        }
        try (Stream<Path> s = Files.walk(dir)) {
            Set<String> out = new LinkedHashSet<>();
            s.filter(Files::isRegularFile).map(p -> dir.relativize(p).toString().replace('\\', '/')).filter(n -> n.endsWith(suffix)).sorted().forEach(out::add);
            return out;
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    private static byte[] read(Path file) {
        try {
            return Files.readAllBytes(file);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }
}
