package achates.cli;

import achates.emit.EmitException;
import achates.emit.LeanEmitter;
import achates.fixture.Compilers;
import achates.fixture.Fixture;
import achates.fixture.FixtureBuild;
import achates.fixture.FixtureError;
import achates.fixture.FixtureSet;
import achates.fixture.Milestone;
import achates.fixture.Resolver;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import achates.own.OwnChecker;
import achates.own.OwnException;
import achates.structure.StructureFailure;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;

/**
 * The golden IR of the fixtures (docs/testing.md section 3). For each active fixture and each wired compiler, the document
 * of all the judged methods of the fixture's active parts, with the methods they call (the closure, docs/ir-spec.md 7.1), is extracted from the build output of {@code achates fixtures
 * build} and compared with {@code tests/fixtures/expected/ir/<compiler>/<fixture stem>.ir.json}.
 */
final class GoldenIr {
    private GoldenIr() {}

    /** Directory of the goldens under {@code tests/fixtures}; the IR is in {@link #IR}, the Lean modules in {@link #LEAN} of it. */
    static final String EXPECTED = "expected";

    static final String IR = "ir";
    static final String LEAN = "lean";
    /** The manifests of the checker ({@code docs/ownership.md} section 8), a directory of {@code expected} of their own (M3-T3c). */
    static final String MANIFEST = "manifest";

    /** {@code <compiler>/<stem>.ir.json}: the path of a document under a goldens directory or an output directory. */
    static String relative(String compiler, Fixture f) {
        return compiler + "/" + f.stem() + ".ir.json";
    }

    /**
     * The documents of all active fixtures, by {@link #relative} path (in fixture order), their manifests by {@link #relativeManifest} path (the checker's
     * output for the bytes of the document, between the lifter and the emitter), and their Lean modules by {@code <compiler>/<stem>/<Module>.lean}, with the
     * fixtures that could not be lifted, checked or emitted, and the memo of the extraction that made them ({@code null}: none, {@link PackagePlan} keeps its packs there too).
     */
    record Extraction(
            Map<String, byte[]> documents,
            Map<String, Fixture> owners,
            Map<String, byte[]> lean,
            Map<String, Fixture> leanOwners,
            Map<String, Ir.Document> parsed,
            Map<String, byte[]> manifests,
            Map<String, Fixture> manifestOwners,
            List<FixtureError> errors,
            ExtractionMemo memo) {}

    /** {@code <compiler>/<stem>.manifest.json}: the path of a manifest, as {@link #relative} is of a document. */
    static String relativeManifest(String compiler, Fixture f) {
        return compiler + "/" + f.stem() + ".manifest.json";
    }

    /** {@code <compiler>/<stem>}: the directory of a fixture's package, under the Lean goldens or an output directory. */
    static String packageDir(String compiler, Fixture f) {
        return compiler + "/" + f.stem();
    }

    /** Extracts every active fixture of {@code set} for each compiler that is wired and built under {@code built}. */
    static Extraction extract(FixtureSet set, int milestone, Path built) {
        return extract(set, milestone, built, Rewrites.NONE);
    }

    /** As above, with the planted bugs of {@code rewrites} in the documents and the Lean modules (the mutation harness, M2-T11). */
    static Extraction extract(FixtureSet set, int milestone, Path built, Rewrites rewrites) {
        return extract(set, milestone, built, rewrites, (ExtractionMemo) null);
    }

    /**
     * As above; with a {@code store} the extraction of each unit is kept under the hash of everything it reads and read back when nothing it reads changed
     * ({@link ExtractionMemo}); what is not kept is made on the cores the container has, a fixture under a compiler at a time. A planted bug keeps nothing.
     */
    static Extraction extract(FixtureSet set, int milestone, Path built, Rewrites rewrites, MemoCache store) {
        return extract(set, milestone, built, rewrites, ExtractionMemo.of(store, rewrites));
    }

    /** As above, with the memo itself ({@code null}: nothing is kept). */
    static Extraction extract(FixtureSet set, int milestone, Path built, Rewrites rewrites, ExtractionMemo memo) {
        return extract(set, milestone, built, rewrites, memo, DocumentInput::read);
    }

    static Extraction extract(FixtureSet set, int milestone, Path built, Rewrites rewrites, ExtractionMemo memo, DocumentInput.Reader reader) {
        // the units, in the order of the fixtures and their compilers; a unit whose entries do not resolve is an outcome with its errors and nothing to extract
        List<Outcome> units = new ArrayList<>();
        for (Fixture f : set.fixtures()) {
            if (!f.active(milestone)) {
                continue;
            }
            String shown = FixtureSet.DIRECTORY + "/" + f.key();
            for (String c : f.compilers()) {
                Path dir = FixtureBuild.classDir(built, c, f);
                if (!FixtureBuild.wired(c, milestone)) {
                    continue;
                }
                if (!Files.isDirectory(dir) || f.document() && !achates.fixture.DocumentFixture.built(dir)) {
                    units.add(Outcome.failed(f, c, new FixtureError(shown, 1, "not-built", c + ": no build output at " + dir + " (run `achates fixtures build`)")));
                    continue;
                }
                List<FixtureError> own = new ArrayList<>();
                List<Resolver.Resolved> resolved = f.stop() ? List.of() : new Resolver(f, dir).resolve(shown, milestone, own);
                if (!own.isEmpty()) {
                    units.add(Outcome.failed(f, c, own.toArray(FixtureError[]::new)));
                    continue;
                }
                units.add(Outcome.todo(f, c, shown, dir, resolved));
            }
        }
        List<Outcome> done = Parallel.map(units, u -> u.todo() ? extractUnit(u, rewrites, memo, reader) : u);
        for (Fixture f : set.fixtures()) if (f.stop() && f.active(milestone)) {
            List<FixtureError> stale = staleStopArtifacts(set.root(), f);
            if (!stale.isEmpty()) {
                done = new ArrayList<>(done);
                done.add(Outcome.failed(f, "assembler", stale.toArray(FixtureError[]::new)));
            }
        }
        return collect(done, memo);
    }

    private static List<FixtureError> staleStopArtifacts(Path root, Fixture f) {
        List<FixtureError> errors = new ArrayList<>();
        Path expected = root.resolve(FixtureSet.DIRECTORY).resolve(EXPECTED);
        for (String kind : List.of(IR, MANIFEST, LEAN, "evidence")) {
            Path file = expected.resolve(kind).resolve(kind.equals(IR) ? relative("assembler", f)
                    : kind.equals(MANIFEST) ? relativeManifest("assembler", f)
                    : kind.equals(LEAN) ? packageDir("assembler", f) : "assembler/" + f.stem() + ".evidence.json");
            if (Files.exists(file)) errors.add(new FixtureError(FixtureSet.DIRECTORY + "/" + f.key(), 0,
                    "stale-stop-artifact", "a stop fixture has no golden or evidence result: " + file));
        }
        return errors;
    }

    static Extraction collect(List<Outcome> done, ExtractionMemo memo) {
        Map<String, byte[]> documents = new LinkedHashMap<>();
        Map<String, Fixture> owners = new LinkedHashMap<>();
        Map<String, byte[]> lean = new LinkedHashMap<>();
        Map<String, Fixture> leanOwners = new LinkedHashMap<>();
        Map<String, Ir.Document> parsed = new LinkedHashMap<>();
        Map<String, byte[]> manifests = new LinkedHashMap<>();
        Map<String, Fixture> manifestOwners = new LinkedHashMap<>();
        List<FixtureError> errors = new ArrayList<>();
        for (Outcome o : done) {
            errors.addAll(o.errors());
            if (o.document() == null) {
                continue;
            }
            String c = o.compiler();
            Fixture f = o.fixture();
            documents.put(relative(c, f), o.bytes());
            owners.put(relative(c, f), f);
            parsed.put(relative(c, f), o.document());
            manifests.put(relativeManifest(c, f), o.manifest());
            manifestOwners.put(relativeManifest(c, f), f);
            for (Map.Entry<String, String> m : o.lean().entrySet()) {
                String key = packageDir(c, f) + "/" + m.getKey();
                lean.put(key, m.getValue().getBytes(StandardCharsets.UTF_8));
                leanOwners.put(key, f);
            }
        }
        return new Extraction(documents, owners, lean, leanOwners, parsed, manifests, manifestOwners, errors, memo);
    }

    /** One unit of {@link #extract}: a fixture under a compiler, with what became of it. */
    record Outcome(
            Fixture fixture,
            String compiler,
            String shown,
            Path dir,
            List<Resolver.Resolved> resolved,
            Ir.Document document,
            byte[] bytes,
            byte[] manifest,
            Map<String, String> lean,
            List<FixtureError> errors) {
        static Outcome failed(Fixture f, String c, FixtureError... errors) {
            return new Outcome(f, c, null, null, null, null, null, null, null, List.of(errors));
        }

        static Outcome todo(Fixture f, String c, String shown, Path dir, List<Resolver.Resolved> resolved) {
            return new Outcome(f, c, shown, dir, resolved, null, null, null, null, List.of());
        }

        boolean todo() {
            return resolved != null;
        }

        Outcome made(Ir.Document doc, byte[] bytes, byte[] manifest, Map<String, String> lean) {
            return new Outcome(fixture, compiler, shown, dir, null, doc, bytes, manifest, lean, List.of());
        }

        /** The unit has no document: every judged method lacks code. */
        Outcome none() {
            return new Outcome(fixture, compiler, shown, dir, null, null, null, null, null, List.of());
        }
    }

    /** The extraction of one unit: read from {@code memo} when what it reads is kept, else made (and kept). */
    private static Outcome extractUnit(Outcome u, Rewrites rewrites, ExtractionMemo memo, DocumentInput.Reader reader) {
        if (u.fixture().stop()) return unit(u, () -> {
            Ir.Document doc = Lifting.document(ClassPath.of(Compilers.classPath(u.compiler(), u.dir())),
                    u.fixture().header().entry(), Ir.Compiler.assembler, true);
            return stopMismatch(u, "a document of " + doc.methods().size() + " method(s)");
        });
        if (u.fixture().document()) return unit(u, () -> documentWork(u, memo, reader));
        return unit(u, () -> extractWork(u, rewrites, memo));
    }

    @FunctionalInterface
    interface UnitExtraction {
        Outcome extract() throws EntryException, LiftFailure, StructureFailure, IOException, EmitException, IrException, OwnException;
    }

    /** One unit may fail while the other units still produce their documents. Failures are never memoized. */
    static Outcome unit(Outcome u, UnitExtraction extraction) {
        String c = u.compiler();
        try {
            return extraction.extract();
        } catch (EntryException | LiftFailure | StructureFailure | IOException e) {
            PipelineFailures.root(e);
            return decided(u, e, "ir-extract-failed");
        } catch (EmitException e) {
            PipelineFailures.root(e);
            return decided(u, e, "lean-emit-failed");
        } catch (IrException | OwnException | DocumentInput.Refusal e) {
            PipelineFailures.root(e);
            return decided(u, e, "manifest-failed");
        } catch (RuntimeException e) {
            PipelineFailures.root(e);
            if (e instanceof DocumentInput.Mismatch)
                return Outcome.failed(u.fixture(), c, new FixtureError(u.shown(), 1, "document-mismatch", c + ": " + e.getMessage()));
            return Outcome.failed(u.fixture(), c, new FixtureError(u.shown(), 1, "internal-error", c + ": " + PipelineFailures.internal(e)));
        }
    }

    private static Outcome decided(Outcome u, Exception failure, String ordinaryRule) {
        if (PipelineFailures.isInternal(failure))
            return Outcome.failed(u.fixture(), u.compiler(), new FixtureError(u.shown(), 1, "internal-failure", u.compiler() + ": " + failure.getMessage()));
        if (u.fixture() == null || !u.fixture().stop())
            return Outcome.failed(u.fixture(), u.compiler(), new FixtureError(u.shown(), 1, ordinaryRule, u.compiler() + ": " + failure.getMessage()));
        var stop = u.fixture().header().stop();
        if (failure instanceof LiftFailure lift) {
            String subject = lift.methodId();
            boolean named = stop.cls().equals(subject) || u.fixture().header().entry().stream()
                    .anyMatch(id -> id.equals(subject) && id.substring(0, id.indexOf('#')).equals(stop.cls()));
            String prefix = subject + ": the class file cannot be read: " + stop.rule() + ": ";
            String message = lift.getMessage();
            if (named && message != null && message.startsWith(prefix) && message.length() > prefix.length()) return u.none();
        }
        return stopMismatch(u, failure.getMessage());
    }

    private static Outcome stopMismatch(Outcome u, String what) {
        var stop = u.fixture().header().stop();
        String message = (u.compiler() + ": expected the stop " + stop.cls() + " " + stop.rule() + "; got " + what)
                .replaceAll("[\\r\\n\\u0085\\u2028\\u2029]", " ");
        if (message.length() > 1000) message = message.substring(0, 1000);
        return Outcome.failed(u.fixture(), u.compiler(), new FixtureError(u.shown(), 1, "stop-mismatch", message));
    }

    private static Outcome extractWork(Outcome u, Rewrites rewrites, ExtractionMemo memo)
            throws EntryException, LiftFailure, StructureFailure, IOException, EmitException, IrException, OwnException {
        String c = u.compiler();
        List<Path> dirs = Compilers.classPath(c, u.dir());
        CacheKey key = null;
        if (memo != null) {
            List<String> entries = new ArrayList<>();
            for (Resolver.Resolved r : u.resolved()) {
                for (Resolver.Entry e : r.entries()) {
                    entries.add(e.cls() + "|" + e.id());
                }
            }
            try {
                key = memo.unitKey("fixture", c, ExtractionMemo.classPathHash(dirs), entries);
            } catch (IOException e) {
                key = null;   // a class path that cannot be read is no key: the lifter says what is wrong with it
            }
            Optional<Outcome> kept = key == null ? Optional.empty() : memo.read(key).flatMap(parts -> unpack(u, parts));
            if (kept.isPresent()) {
                return kept.get();
            }
        }
        Ir.Document doc = lift(dirs, u.resolved(), Ir.Compiler.valueOf(c));
        if (doc == null) {
            if (key != null) {
                memo.write(key, Map.of());
            }
            return u.none();
        }
        doc = rewrites.ir(doc);
        byte[] bytes = IrWriter.write(doc);
        // the checker runs between the lifter and the emitter, on the bytes that are written (the digest of its manifest is theirs)
        byte[] manifest = OwnChecker.check(bytes).manifestBytes();
        Map<String, String> files = rewrites.lean(LeanEmitter.emit(doc).files());
        if (key != null) {
            memo.write(key, pack(bytes, manifest, files));
        }
        return u.made(doc, bytes, manifest, files);
    }

    private static Outcome documentWork(Outcome u, ExtractionMemo memo, DocumentInput.Reader reader)
            throws IrException, OwnException, IOException {
        List<String> entries = u.resolved().stream().flatMap(r -> r.entries().stream()).map(achates.fixture.Resolver.Entry::id).toList();
        CacheKey key = memo == null ? null : memo.unitKey("fixture", "document", ExtractionMemo.classPathHash(List.of(u.dir())), entries);
        if (key != null) {
            Optional<Outcome> kept = memo.read(key).flatMap(parts -> unpack(u, parts));
            if (kept.isPresent()) return kept.get();
        }
        byte[] source = Files.readAllBytes(u.dir().resolve(achates.fixture.DocumentFixture.COPY));
        Ir.Document doc = reader.read(source);
        byte[] bytes = IrWriter.write(doc);
        DocumentInput.same(source, bytes);
        byte[] manifest = OwnChecker.check(bytes).manifestBytes();
        if (key != null) memo.write(key, pack(bytes, manifest, Map.of()));
        return u.made(doc, bytes, manifest, Map.of());
    }

    /** What the pipeline made of a chunk of generated programs. */
    record Generated(Ir.Document document, String manifest, Map<String, String> files) {}

    /**
     * The IR document of the {@code ids} (without their closure), its manifest and its Lean modules, for {@code achates diff}'s generated programs: read from {@code
     * memo} when what they read is kept, else made (and kept). {@code classPathHash} is {@link ExtractionMemo#classPathHash} of {@code classPath} ({@code null}: not kept).
     */
    static Generated generated(ExtractionMemo memo, Rewrites rewrites, String compiler, List<Path> path, String classPathHash, List<String> ids)
            throws EntryException, LiftFailure, StructureFailure, EmitException, IrException, OwnException, IOException {
        return generated(memo, rewrites, compiler, ClassPath.of(path), classPathHash, ids);
    }

    static Generated generated(ExtractionMemo memo, Rewrites rewrites, String compiler, ClassPath classPath, String classPathHash, List<String> ids)
            throws EntryException, LiftFailure, StructureFailure, EmitException, IrException, OwnException, IOException {
        return generated(memo, rewrites, compiler, classPath, classPathHash, ids, false);
    }

    /**
     * As above, and with {@code closure} the methods that the {@code ids} call join the run, as a fixture's do: the seed set since {@code m6} lifts this
     * way, because the generator's manifest lists the entries of the comparison and not their callees (Java's {@code Data(int)} and accessors, Kotlin's
     * {@code $default} functions and marker constructor). The callees are in the document and the Lean package; the unit judges the {@code ids} alone.
     */
    static Generated generated(ExtractionMemo memo, Rewrites rewrites, String compiler, ClassPath classPath, String classPathHash, List<String> ids,
            boolean closure) throws EntryException, LiftFailure, StructureFailure, EmitException, IrException, OwnException, IOException {
        CacheKey key = memo == null || classPathHash == null ? null : memo.unitKey(closure ? "generated-closure" : "generated", compiler, classPathHash, ids);
        if (key != null) {
            Optional<Generated> kept = memo.read(key).flatMap(GoldenIr::unpackGenerated);
            if (kept.isPresent()) {
                return kept.get();
            }
        }
        Ir.Document doc = rewrites.ir(Lifting.document(classPath, ids, Ir.Compiler.valueOf(compiler), closure));
        byte[] bytes = IrWriter.write(doc);
        // between the lifter and the emitter: the checker, on the bytes of the document
        byte[] manifest = OwnChecker.check(bytes).manifestBytes();
        Map<String, String> files = rewrites.lean(LeanEmitter.emit(doc).files());
        if (key != null) {
            memo.write(key, pack(bytes, manifest, files));
        }
        return new Generated(doc, new String(manifest, StandardCharsets.UTF_8), files);
    }

    private static Optional<Generated> unpackGenerated(Map<String, byte[]> parts) {
        byte[] bytes = parts.get("ir");
        byte[] manifest = parts.get("manifest");
        if (bytes == null || manifest == null) {
            return Optional.empty();
        }
        Map<String, String> files = new LinkedHashMap<>();
        parts.forEach((name, text) -> {
            if (name.startsWith(LEAN_PART)) {
                files.put(name.substring(LEAN_PART.length()), new String(text, StandardCharsets.UTF_8));
            }
        });
        try {
            return Optional.of(new Generated(IrReader.read(bytes), new String(manifest, StandardCharsets.UTF_8), files));
        } catch (IrException e) {
            return Optional.empty();
        }
    }

    private static final String LEAN_PART = "lean/";

    /** The parts of a kept extraction: the document, the manifest and the modules in the order the emitter wrote them; none at all for a unit with no document. */
    static Map<String, byte[]> pack(byte[] document, byte[] manifest, Map<String, String> files) {
        Map<String, byte[]> parts = new LinkedHashMap<>();
        parts.put("ir", document);
        parts.put("manifest", manifest);
        files.forEach((name, text) -> parts.put(LEAN_PART + name, text.getBytes(StandardCharsets.UTF_8)));
        return parts;
    }

    /** The outcome that a kept extraction stands for, or empty when it does not read back as a document (it is made again). */
    private static Optional<Outcome> unpack(Outcome u, Map<String, byte[]> parts) {
        if (parts.isEmpty()) {
            return Optional.of(u.none());
        }
        byte[] bytes = parts.get("ir");
        byte[] manifest = parts.get("manifest");
        if (bytes == null || manifest == null) {
            return Optional.empty();
        }
        Map<String, String> files = new LinkedHashMap<>();
        parts.forEach((name, text) -> {
            if (name.startsWith(LEAN_PART)) {
                files.put(name.substring(LEAN_PART.length()), new String(text, StandardCharsets.UTF_8));
            }
        });
        try {
            return Optional.of(u.made(IrReader.read(bytes), bytes, manifest, files));
        } catch (IrException e) {
            return Optional.empty();
        }
    }

    private static Ir.Document lift(List<Path> dirs, List<Resolver.Resolved> resolved, Ir.Compiler compiler) throws EntryException, LiftFailure, StructureFailure, IOException {
        ClassPath classPath = ClassPath.of(dirs);
        Set<String> ids = new LinkedHashSet<>();
        Set<String> noCode = new LinkedHashSet<>();
        Set<String> seen = new LinkedHashSet<>();
        for (Resolver.Resolved r : resolved) {
            for (Resolver.Entry e : r.entries()) {
                String cls = e.cls().replace('/', '.');
                if (seen.add(cls)) {
                    for (Lifter.MethodInfo m : Lifter.methods(classPath, cls)) {
                        if (m.hasNoCode()) {
                            noCode.add(m.id());
                        }
                    }
                }
                // An abstract or native method has no body to lift (docs/ir-spec.md A2): it is no entry.
                if (!noCode.contains(e.id())) {
                    ids.add(e.id());
                }
            }
        }
        if (ids.isEmpty()) {
            return null;   // every judged method lacks code: no document (it needs at least one method)
        }
        return Lifting.document(classPath, ids, compiler, true);   // the judged methods with their closure (docs/testing.md section 3)
    }

    /** What a comparison found. */
    record Report(List<String> lines, int failures, int matched, int missingCurrent) {}

    /** One kind of golden: the files found, who owns each, the directory of the goldens, the suffix of a golden's name. */
    private record Kind(Map<String, byte[]> files, Map<String, Fixture> owners, Path golden, String suffix, boolean byPackage) {
        /** What a missing golden is called in a message: the file, or its package directory. */
        String unit(String key) {
            return byPackage ? key.substring(0, key.lastIndexOf('/')) : key;
        }
    }

    private static Kind irKind(Extraction found, Path expected) {
        return new Kind(found.documents(), found.owners(), expected.resolve(IR), ".ir.json", false);
    }

    private static Kind manifestKind(Extraction found, Path expected) {
        return new Kind(found.manifests(), found.manifestOwners(), expected.resolve(MANIFEST), ".manifest.json", false);
    }

    private static Kind leanKind(Extraction found, Path expected) {
        return new Kind(found.lean(), found.leanOwners(), expected.resolve(LEAN), ".lean", true);
    }

    /**
     * Compares the IR of {@code found} with the goldens under {@code expected/ir} ({@code expected} is {@code
     * tests/fixtures/expected}). A missing golden fails for a fixture of an earlier milestone and is only listed for one of
     * {@code milestone} (decision M1-plan: until that milestone's S1 step commits them). A golden with no document (its
     * fixture is gone, inactive or its compiler is not wired) fails, unless {@code partial}: only some fixtures were extracted.
     */
    static Report compare(Extraction found, Path expected, int milestone, boolean partial) {
        return compare(irKind(found, expected), milestone, partial);
    }

    /** The same for the Lean modules, under {@code expected/lean/<compiler>/<fixture stem>/<Module>.lean}; a missing package is one line. */
    static Report compareLean(Extraction found, Path expected, int milestone, boolean partial) {
        Report report = compare(leanKind(found, expected), milestone, partial);
        if (!partial) return report;
        List<String> lines = new ArrayList<>(report.lines());
        List<Path> stale = documentLean(found, expected);
        stale.forEach(p -> lines.add("STALE golden: " + expected.resolve(LEAN).relativize(p) + " (a document fixture has no Lean)"));
        return new Report(lines, report.failures() + stale.size(), report.matched(), report.missingCurrent());
    }

    /** The same for the manifests, under {@code expected/manifest/<compiler>/<fixture stem>.manifest.json}. */
    static Report compareManifests(Extraction found, Path expected, int milestone, boolean partial) {
        return compare(manifestKind(found, expected), milestone, partial);
    }

    private static Report compare(Kind k, int milestone, boolean partial) {
        List<String> lines = new ArrayList<>();
        Set<String> reported = new LinkedHashSet<>();
        int failures = 0;
        int matched = 0;
        int missingCurrent = 0;
        for (Map.Entry<String, byte[]> e : k.files().entrySet()) {
            Path file = k.golden().resolve(e.getKey());
            Fixture f = k.owners().get(e.getKey());
            if (!Files.isRegularFile(file)) {
                if (!reported.add(k.unit(e.getKey()))) {
                    continue;
                }
                if (Milestone.isAtLeast(f.header().parts().get(0).milestone(), milestone)) {
                    lines.add("missing golden (listed, not failing: a fixture of M" + milestone + "): " + k.unit(e.getKey()));
                    missingCurrent++;
                } else {
                    lines.add("MISSING golden: " + k.unit(e.getKey()) + " (fixture of M" + f.header().parts().get(0).milestone() + "; `achates fixtures golden --update`)");
                    failures++;
                }
                continue;
            }
            byte[] want = read(file);
            if (Arrays.equals(want, e.getValue())) {
                matched++;
            } else {
                lines.add("DIFFERS from the golden: " + e.getKey() + ": " + firstDifference(want, e.getValue()));
                failures++;
            }
        }
        if (!partial) {
            for (String g : goldens(k.golden(), k.suffix())) {
                if (!k.files().containsKey(g)) {
                    lines.add("STALE golden: " + g + " (no active fixture and wired compiler produces it)");
                    failures++;
                }
            }
        }
        return new Report(lines, failures, matched, missingCurrent);
    }

    /** Writes the IR and the Lean modules that differ from the goldens, and removes stale goldens unless {@code partial}; returns what it did. */
    static List<String> update(Extraction found, Path expected, boolean partial) {
        List<String> lines = new ArrayList<>();
        if (partial) for (Path p : documentLean(found, expected)) {
            try { Files.delete(p); }
            catch (IOException e) { throw new UncheckedIOException(e); }
            lines.add("removed " + expected.resolve(LEAN).relativize(p));
        }
        for (Kind k : List.of(irKind(found, expected), manifestKind(found, expected), leanKind(found, expected))) {
            for (Map.Entry<String, byte[]> e : k.files().entrySet()) {
                Path file = k.golden().resolve(e.getKey());
                boolean exists = Files.isRegularFile(file);
                if (exists && Arrays.equals(read(file), e.getValue())) {
                    continue;
                }
                write(file, e.getValue());
                lines.add((exists ? "updated " : "wrote ") + e.getKey());
            }
            if (!partial) {
                for (String g : goldens(k.golden(), k.suffix())) {
                    if (!k.files().containsKey(g)) {
                        try {
                            Files.delete(k.golden().resolve(g));
                        } catch (IOException ex) {
                            throw new UncheckedIOException(ex);
                        }
                        lines.add("removed " + g);
                    }
                }
            }
        }
        return lines;
    }

    private static List<Path> documentLean(Extraction found, Path expected) {
        List<Path> stale = new ArrayList<>();
        for (Fixture f : new LinkedHashSet<>(found.owners().values())) if (f.document()) {
            Path dir = expected.resolve(LEAN).resolve(packageDir("document", f));
            for (String name : goldens(dir, ".lean")) stale.add(dir.resolve(name));
        }
        return stale;
    }

    /** Writes every document under {@code out} at its relative path, and every manifest beside it. */
    static void writeAll(Extraction found, Path out) {
        for (Map.Entry<String, byte[]> e : found.documents().entrySet()) {
            write(out.resolve(e.getKey()), e.getValue());
        }
        for (Map.Entry<String, byte[]> e : found.manifests().entrySet()) {
            write(out.resolve(e.getKey()), e.getValue());
        }
    }

    /** The list of the packages that {@link #writeLean} wrote, in {@code out}: one directory relative to {@code out} on each line, sorted. */
    static final String PACKAGES = ".packages";

    /**
     * Writes the packages under {@code out}: the fixtures of a compiler and a directory, sixteen to a package at most, as one
     * package {@code <compiler>/<directory>/_pack-<first fixture>/}, and a fixture that is not in such a pack as
     * {@code <compiler>/<stem>/} ({@link PackagePlan}); each with the seven modules and the package files. Then {@link #PACKAGES}, the list
     * that the build of generated code builds. Nothing under {@code out} is removed: {@code out} is {@code build/fixtures-lean}, where a
     * differential or evidence run over some of the fixtures writes and builds the package of each of its units too ({@code DiffUnits}),
     * and a package that this plan does not hold (a single fixture's, where the plan has a pack) is such a unit's, which may be building
     * in it (M6-flake9).
     */
    static void writeLean(Extraction found, Path out, Path leanDir) throws IOException {
        List<String> packages = new ArrayList<>();
        for (PackagePlan.Pack p : PackagePlan.plan(found)) {
            LeanPackage.write(out.resolve(p.dir()), p.modules(), leanDir);
            packages.add(p.dir());
        }
        java.util.Collections.sort(packages);
        Files.createDirectories(out);
        Path list = Files.createTempFile(out, PACKAGES, ".tmp");   // a reader sees the whole list of one run, or the list of an earlier run
        try {
            Files.write(list, packages.stream().map(d -> d + "\n").collect(java.util.stream.Collectors.joining()).getBytes(StandardCharsets.UTF_8));
            Files.move(list, out.resolve(PACKAGES), java.nio.file.StandardCopyOption.ATOMIC_MOVE);
        } finally {
            Files.deleteIfExists(list);
        }
    }

    private static List<String> goldens(Path golden, String suffix) {
        if (!Files.isDirectory(golden)) {
            return List.of();
        }
        try (Stream<Path> s = Files.walk(golden)) {
            return s.filter(Files::isRegularFile)
                    .map(p -> golden.relativize(p).toString().replace('\\', '/'))
                    .filter(n -> n.endsWith(suffix))
                    .sorted()
                    .toList();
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

    private static void write(Path file, byte[] bytes) {
        try {
            Files.createDirectories(file.getParent());
            Files.write(file, bytes);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    /** "line N: golden <...> / now <...>" for the first line where the two texts differ. */
    static String firstDifference(byte[] want, byte[] got) {
        String[] a = new String(want, java.nio.charset.StandardCharsets.UTF_8).split("\n", -1);
        String[] b = new String(got, java.nio.charset.StandardCharsets.UTF_8).split("\n", -1);
        for (int i = 0; i < Math.max(a.length, b.length); i++) {
            String x = i < a.length ? a[i] : "<end>";
            String y = i < b.length ? b[i] : "<end>";
            if (!x.equals(y)) {
                return "line " + (i + 1) + ": golden " + clip(x) + " / now " + clip(y);
            }
        }
        return "the bytes differ";
    }

    private static String clip(String s) {
        return s.length() <= 120 ? s : s.substring(0, 117) + "...";
    }

    /**
     * Generated programs have disjoint class families. Check that fact on every compiled class before using a family subset as the
     * analysed world of a chunk. In particular, a subclass in another program must never disappear from a leaf-class decision.
     * Only file names survive the check; only the current chunk's bytes and parsed classes survive during extraction.
     */
    static final class GeneratedClassPaths {
        private static final Pattern FAMILY = Pattern.compile("gen/(G[0-9]+)(?:" + GeneratedEntries.CLASS_SUFFIXES + ")?(?:\\$[A-Za-z0-9_$]+)?");
        private static final Pattern REFERENCE = Pattern.compile("gen/[^;<>\\[():\\s]+");
        private final Map<String, List<Path>> families = new LinkedHashMap<>();
        private final ClassPath platform;

        GeneratedClassPaths(List<Path> path) throws IOException {
            // DiffUnits supplies one compiler's generated directory, followed only by its pinned platform library.
            platform = ClassPath.of(path.subList(1, path.size()));
            var pinned = ClassPath.pinnedKotlinStdlib();
            for (Path p : path.subList(1, path.size())) {
                if (pinned.isEmpty() || !Files.isSameFile(p, pinned.orElseThrow())) {
                    throw new IOException("generated-classpath: unexpected non-platform element " + p);
                }
            }
            try (var files = Files.walk(path.getFirst())) {
                for (var it = files.filter(p -> p.toString().endsWith(".class")).sorted().iterator(); it.hasNext();) {
                    Path file = it.next();
                    byte[] classBytes = Files.readAllBytes(file);
                    ClassReader reader = new ClassReader(classBytes);
                    String name = reader.getClassName();
                    String family = family(name);
                    String relative = path.getFirst().relativize(file).toString().replace('\\', '/');
                    if (!relative.equals(name + ".class")) throw new IOException("generated-classpath: class name differs from path " + file);
                    // All class names and descriptors (including code, stack maps, annotations, signatures and bootstrap arguments)
                    // are CONSTANT_Utf8 entries. Inspecting even unused strings is conservative: uncertainty rejects, never hides an edge.
                    for (int i = 1; i < reader.getItemCount(); i++) {
                        int offset = reader.getItem(i);
                        if (offset == 0 || reader.readByte(offset - 1) != 1) continue;
                        String value = new java.io.DataInputStream(new java.io.ByteArrayInputStream(classBytes, offset,
                                2 + reader.readUnsignedShort(offset))).readUTF();
                        var refs = REFERENCE.matcher(value);
                        while (refs.find()) {
                            if (!family(refs.group()).equals(family)) {
                                throw new IOException("generated-cross-program: " + name + " references " + refs.group());
                            }
                        }
                    }
                    families.computeIfAbsent("gen." + family, k -> new java.util.ArrayList<>()).add(file);
                }
            } catch (java.io.UncheckedIOException e) {
                throw e.getCause();
            }
        }

        private static String family(String name) throws IOException {
            var matcher = FAMILY.matcher(name);
            if (!matcher.matches()) throw new IOException("generated-class-name: unexpected generated name " + name);
            return matcher.group(1);
        }

        ClassPath chunk(List<String> programs) throws IOException {
            Map<String, byte[]> bytes = new LinkedHashMap<>();
            for (String program : programs) {
                List<Path> files = families.get(program);
                if (files == null) throw new IOException("generated-classpath: missing program " + program);
                for (Path file : files) {
                    byte[] value = Files.readAllBytes(file);
                    bytes.put(new ClassReader(value).getClassName().replace('/', '.'), value);
                }
            }
            return ClassPath.chain(ClassPath.ofClasses(bytes), platform);
        }
    }
}
