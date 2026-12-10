package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.diff.Unit;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The once-per-process build of the library (M4-T14, {@code docs/notes/m3-close-lake-race.md}): against a copy of {@code lean/} with no {@code .lake}, units built
 * at once must not each build the library's object files.
 */
@Tag("fast")
@Tag("gate")
class LeanBuildTest {
    @TempDir Path tmp;

    @Test void aRealRefusedPackCountsByIdentityAndAnEarlierShapeErrorDoesNot() throws Exception {
        Path lean = Path.of(System.getProperty("achates.lean.dir"));
        Path pack = pkg(lean, "refused");
        Files.writeString(pack.resolve("Main.lean"), "import AchatesExec\ndef bad : Nat := true\n");
        Path cp = Files.createDirectory(tmp.resolve("empty-cp"));
        var recorder = new DiffUnits.PreparationFailures();
        var unit = new Unit("refused", List.of(cp), "refused", List.of("p.A#f(I)I", "p.A#g([I)V", "p.A#h(I)I"),
                recorder.record(() -> LeanBuild.prepare(pack, lean)));
        var results = new achates.diff.Diff(DiffPreparationTest.config(), DiffPreparationTest.NO_SIDES).run(List.of(unit));
        assertEquals(3, results.size());
        assertEquals(LeanBuild.FailureKind.L1, recorder.kind(results.get(0)), results.get(0).note());
        org.junit.jupiter.api.Assertions.assertNull(recorder.kind(results.get(1)));
        org.junit.jupiter.api.Assertions.assertSame(results.get(0).note(), results.get(2).note());
        assertEquals("mutation-close\tdiff\terror\t1\t3\t0\t2\t1\t", DiffPreparationTest.close(results, recorder, true, 1));
        assertEquals("mutation-close\tdiff\tfail\t1\t2\t0\t2\t0\t",
                DiffPreparationTest.close(List.of(results.get(0), results.get(2)), recorder, true, 1));
    }

    /**
     * A cold copy of main's declared Lean inputs, each addressed by its declared path, in a root the Lake route admits (M8-T5s): the script of the checkout and
     * the copies of the three configuration files under {@code lean/AchatesProof/BuildConfig/} that its check compares.
     */
    private Path freshLean() throws IOException {
        Path from = Path.of(System.getProperty("achates.lean.dir"));
        Path to = tmp.resolve("lean");
        Files.createDirectories(to);
        for (String part : List.of("AchatesExec", "AchatesExec.lean", "Conformance", "AchatesProof/BuildConfig", "lakefile.toml", "lake-manifest.json", "lean-toolchain")) {
            try (Stream<Path> files = Files.walk(from.resolve(part))) {
                for (Path f : (Iterable<Path>) files::iterator) {
                    Path target = to.resolve(from.relativize(f).toString());
                    if (Files.isDirectory(f)) {
                        Files.createDirectories(target);
                    } else {
                        Files.copy(f, target);
                    }
                }
            }
        }
        Files.createDirectories(tmp.resolve("scripts"));
        Files.copy(from.getParent().resolve("scripts/lake.sh"), tmp.resolve("scripts/lake.sh"), StandardCopyOption.COPY_ATTRIBUTES);
        return to;
    }

    /** A package shaped like a generated one that links the library: what {@code lake build} of a unit does. */
    private Path pkg(Path lean, String name) throws IOException {
        Path d = tmp.resolve(name);
        Files.createDirectories(d);
        Files.copy(lean.resolve("lean-toolchain"), d.resolve("lean-toolchain"));
        Files.writeString(
                d.resolve("lakefile.toml"),
                "name = \"gen\"\ndefaultTargets = [\"main\"]\nleanOptions = { autoImplicit = false }\n\n[[require]]\nname = \"Achates\"\npath = \""
                        + lean
                        + "\"\n\n[[lean_exe]]\nname = \"main\"\nroot = \"Main\"\n");
        Files.writeString(d.resolve("Main.lean"), "import AchatesExec\n\ndef main (args : List String) : IO UInt32 := do\n  IO.println \"" + name + "\"\n  pure 0\n");
        return d;
    }

    /** What the default facet of {@code AchatesExec} leaves out, and the executable of a package links. */
    private static Path object(Path lean) {
        return lean.resolve(".lake/build/ir/AchatesExec/Java/Bool.c.o.export");
    }

    /**
     * The library step leaves the object files (without the change it leaves none, deterministically), and four units built at once after it do not race
     * on them: before the change the first {@code lake build} of each package built them in the same files (2 of 6 runs of four packages failed with
     * {@code no such file or directory: ...c.o.export}).
     */
    @Test
    void theLibraryStepBuildsTheObjectFilesAndUnitsBuiltAtOnceDoNotRace() throws Exception {
        Path lean = freshLean();
        assertTrue(Files.notExists(lean.resolve(".lake")));
        LeanBuild.library(lean);
        assertTrue(Files.exists(object(lean)), "the library step leaves no object file: the first package would build them");
        assertTrue(Files.exists(lean.resolve(".lake/build/ir/AchatesExec.c.o.export")));
        List<Path> pkgs = new ArrayList<>();
        for (String n : List.of("a", "b", "c", "d")) {
            pkgs.add(pkg(lean, n));
        }
        ExecutorService pool = Executors.newFixedThreadPool(pkgs.size());
        try {
            List<Future<Unit.Prepared>> built = new ArrayList<>();
            for (Path p : pkgs) {
                built.add(pool.submit(() -> LeanBuild.prepare(p, lean)));
            }
            for (int i = 0; i < pkgs.size(); i++) {
                Unit.Prepared prepared = built.get(i).get();
                assertEquals(Set.of(pkgs.get(i).getFileName().toString()), prepared.registry());
                assertTrue(Files.exists(LeanBuild.exe(pkgs.get(i))));
            }
        } finally {
            pool.shutdownNow();
        }
    }
}
