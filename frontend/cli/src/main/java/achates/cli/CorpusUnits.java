package achates.cli;

import achates.diff.Unit;
import achates.emit.EmitException;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.JsonTree;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.own.OwnException;
import achates.structure.StructureFailure;
import achates.verify.MemoCache;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.atomic.AtomicLong;

/**
 * The units of {@code achates eval-corpus}'s differential (docs/scan.md section 8): the accepted methods of a library, in chunks, each chunk lifted with its callee
 * closure from the library's class path, checked, emitted and written as a Lake package under {@code build/eval-corpus/<library>/} (never under
 * {@code build/fixtures-lean}: {@code docs/notes/m6-flake9.md}, "Not changed, seen"). It is {@link DiffUnits}' generated chunk for methods that come from a jar:
 * the pipeline is {@link GoldenIr#generated} with the closure, the unit's hash is the one of the package, its manifest and the build settings, and the shapes
 * are the manifest's, so a result is memoized under the same key as any differential result. A chunk the pipeline stops on is tried again method by method,
 * so that one method's failure is that method's line and the others still run.
 */
final class CorpusUnits {
    /** A method or a unit the run could not take to the differential: {@code kind} is a short code, {@code message} one line. */
    record Failure(String subject, String kind, String message) {}

    /** What {@link #build} made: the units, the callee-closure size of each method in them, and the failures. */
    record Built(List<Unit> units, Map<String, Integer> closure, List<Failure> failures) {}

    private final Path leanDir;
    private final MemoCache store;
    private final DiffUnits.PreparationFailures preparation;
    private final AtomicLong leanBuildMillis = new AtomicLong();
    /** The builder of each unit made so far, by unit name: {@code achates counterexample} builds the model of one unit without running {@link achates.diff.Diff}. */
    final Map<String, Callable<Unit.Prepared>> preparers = new java.util.concurrent.ConcurrentHashMap<>();

    CorpusUnits(Path leanDir, MemoCache store, DiffUnits.PreparationFailures preparation) {
        this.leanDir = leanDir;
        this.store = store;
        this.preparation = preparation;
    }

    /** The wall time of the Lean builds that the units have made so far (a unit builds when its first method has no memoized result). */
    long leanBuildMillis() {
        return leanBuildMillis.get();
    }

    /**
     * @param library the name shown in the unit names
     * @param compiler {@code javac} or {@code kotlinc}
     * @param path the class path: the library's jar, its dependencies', and for Kotlin the pinned standard library
     * @param accepted the ids of the methods the scan accepted
     * @param out the directory of this library's packages
     * @param chunk methods in one package
     */
    Built build(String library, String compiler, List<Path> path, List<String> accepted, Path out, int chunk) throws IOException {
        return build(library, compiler, path, accepted, out, chunk, CorpusBounds.Resolved.NONE);
    }

    /** As above, with the per-method bounds of the library's inputs ({@code realworld/libs.toml}, {@link CorpusBounds}). */
    Built build(String library, String compiler, List<Path> path, List<String> accepted, Path out, int chunk, CorpusBounds.Resolved bounds) throws IOException {
        List<Unit> units = new ArrayList<>();
        Map<String, Integer> closure = new LinkedHashMap<>();
        List<Failure> failures = new ArrayList<>();
        if (accepted.isEmpty()) {
            return new Built(units, closure, failures);
        }
        ClassPath classPath = ClassPath.of(path);
        ExtractionMemo memo = ExtractionMemo.of(store, Rewrites.NONE);
        String classPathHash = memo == null ? null : ExtractionMemo.classPathHash(path);
        List<String> sorted = accepted.stream().sorted().toList();
        for (int from = 0, index = 0; from < sorted.size(); from += chunk, index++) {
            List<String> ids = sorted.subList(from, Math.min(sorted.size(), from + chunk));
            String name = String.format("c%04d", index);
            if (!attempt(library, compiler, classPath, classPathHash, path, memo, ids, out, name, bounds, units, closure, failures) && ids.size() > 1) {
                int k = 0;
                for (String id : ids) {
                    attempt(library, compiler, classPath, classPathHash, path, memo, List.of(id), out, String.format("%s-%02d", name, k++), bounds, units, closure, failures);
                }
            }
        }
        return new Built(units, closure, failures);
    }

    /** One package; false when the pipeline stopped on it (the failure is recorded unless the caller will try the methods one by one). */
    private boolean attempt(String library, String compiler, ClassPath classPath, String classPathHash, List<Path> path, ExtractionMemo memo, List<String> ids, Path out,
            String name, CorpusBounds.Resolved bounds, List<Unit> units, Map<String, Integer> closure, List<Failure> failures) throws IOException {
        GoldenIr.Generated made;
        try {
            made = GoldenIr.generated(memo, Rewrites.NONE, compiler, classPath, classPathHash, ids, true);
        } catch (EntryException | LiftFailure | StructureFailure | EmitException | IrException | OwnException e) {
            PipelineFailures.root(e);
            if (ids.size() == 1) {
                failures.add(new Failure(ids.get(0), PipelineFailures.isInternal(e) ? "internal-failure" : kind(e), oneLine(e.getMessage())));
            }
            return false;
        } catch (RuntimeException e) {
            if (ids.size() == 1) {
                failures.add(new Failure(ids.get(0), "internal-error", oneLine(PipelineFailures.internal(e))));
            }
            return false;
        }
        Set<String> verdict = acceptedByManifest(made.manifest());
        List<String> kept = new ArrayList<>();
        for (String id : ids) {
            if (verdict.contains(id)) {
                kept.add(id);
            } else {
                failures.add(new Failure(id, "verdict-differs", "the scan accepted the method and the checker, on this unit's document, does not"));
            }
        }
        if (kept.isEmpty()) {
            return true;
        }
        Ir.Document doc = made.document();
        Map<String, Integer> sizes = closureSizes(Lifting.calls(doc), kept);
        closure.putAll(sizes);
        Path pkg = out.resolve(name);
        Map<String, String> files = made.files();
        try {
            LeanPackage.write(pkg, files, leanDir);
        } catch (IOException e) {
            failures.add(new Failure("corpus/" + library + "/" + name, "package-not-written", oneLine(e.toString())));
            return true;
        }
        List<String> names = List.copyOf(files.keySet());
        String manifest = made.manifest();
        CorpusBounds.Resolved mine = bounds.restrictedTo(new HashSet<>(kept));
        Callable<Unit.Prepared> prepare = preparation.record(() -> {
            long start = System.nanoTime();
            try {
                return LeanBuild.prepare(pkg, leanDir);
            } finally {
                leanBuildMillis.addAndGet((System.nanoTime() - start) / 1_000_000);
            }
        });
        preparers.put("corpus/" + library + "/" + name, prepare);
        units.add(new Unit("corpus/" + library + "/" + name, path, DiffUnits.hash(DiffUnits.withManifest(files, manifest)), kept, prepare,
                () -> readModules(pkg, names), null, null, Map.of(), mine.ranges(), allocating(DiffUnits.shapes(manifest, doc, kept, mine.lengths()))));
        return true;
    }

    /**
     * The corpus option of {@code docs/fixture-format.md} 9.1's object rule: a library class with no {@code gen(int)} hook and no no-argument constructor is
     * allocated without running a constructor and its fields are set from the generator (decision "M7-T4", item 5 (b)). It is part of each shape's wire, so of
     * each memo key; a fixture's shapes never carry it.
     */
    static Map<String, Unit.Shape> allocating(Map<String, Unit.Shape> shapes) {
        Map<String, Unit.Shape> out = new LinkedHashMap<>();
        shapes.forEach((id, s) -> out.put(id, new Unit.Shape(s.writes(), s.arrays(), s.run().allocatingWithoutConstructors())));
        return out;
    }

    private static String kind(Exception e) {
        return e instanceof EmitException ? "lean-emit-failed" : e instanceof IrException || e instanceof OwnException ? "manifest-failed"
                : e instanceof StructureFailure ? "structure-failed" : "ir-extract-failed";
    }

    static String oneLine(String s) {
        String t = String.valueOf(s).replaceAll("[\\r\\n\\u0085\\u2028\\u2029]+", " ").strip();
        return t.length() > 400 ? t.substring(0, 400) + "..." : t;
    }

    /** The ids that the manifest of a unit's document lists as {@code ACCEPTED}. */
    static Set<String> acceptedByManifest(String manifest) {
        try {
            JsonTree.Obj top = (JsonTree.Obj) JsonTree.parse(manifest.getBytes(StandardCharsets.UTF_8));
            Set<String> out = new LinkedHashSet<>();
            for (JsonTree.Node n : ((JsonTree.Arr) top.members().get("methods")).items()) {
                JsonTree.Obj o = (JsonTree.Obj) n;
                if (o.members().get("status") instanceof JsonTree.Str status && status.value().equals("ACCEPTED")) {
                    out.add(((JsonTree.Str) o.members().get("id")).value());
                }
            }
            return out;
        } catch (RuntimeException | JsonTree.SyntaxException e) {
            throw new IllegalStateException("a manifest that does not read: " + e, e);
        }
    }

    /** For each of {@code ids}: how many methods it reaches through the calls of the document, itself not counted. */
    static Map<String, Integer> closureSizes(Map<String, Set<String>> calls, List<String> ids) {
        Map<String, Integer> out = new LinkedHashMap<>();
        for (String id : ids) {
            Set<String> seen = new HashSet<>();
            ArrayDeque<String> work = new ArrayDeque<>(List.of(id));
            while (!work.isEmpty()) {
                for (String callee : calls.getOrDefault(work.pop(), Set.of())) {
                    if (seen.add(callee)) {
                        work.push(callee);
                    }
                }
            }
            seen.remove(id);
            out.put(id, seen.size());
        }
        return out;
    }

    private static Map<String, String> readModules(Path pkg, List<String> names) {
        Map<String, String> modules = new LinkedHashMap<>();
        try {
            for (String n : names) {
                modules.put(n, Files.readString(pkg.resolve(n), StandardCharsets.UTF_8));
            }
        } catch (IOException e) {
            throw new java.io.UncheckedIOException(e);
        }
        return modules;
    }
}
