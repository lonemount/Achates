package achates.cli;

import achates.emit.EmitException;
import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.ir.IrException;
import achates.ir.IrWriter;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.own.OwnException;
import achates.structure.StructureFailure;
import achates.verify.MemoCache;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import picocli.CommandLine;

/** The seed set's extraction documents, using the differential's existing defaults and chunk selection. */
final class GeneratedDump {
    private GeneratedDump() {}

    static DiffCommand defaults() {
        DiffCommand command = new DiffCommand();
        new CommandLine(command).parseArgs("--method", "all");
        return command;
    }

    static long write(Path repo, MemoCache store, Path out) throws IOException {
        return write(repo, store, out, defaults());
    }

    static long write(Path repo, MemoCache store, Path out, DiffCommand selection) throws IOException {
        Path directory = repo.resolve("build/gen").resolve("s" + selection.genSeed + "-n" + selection.generated);
        try {
            GenRun.run(new Generator.Options(selection.genSeed, selection.generated,
                    DiffUnits.KOTLIN_SEED_SET ? "both" : "java", DiffUnits.SEED_SET_FEATURES, false), directory, store);
        } catch (Generator.GenException e) {
            throw new IOException("generated dump: generator failed", e);
        }
        GeneratedEntries entries = GeneratedEntries.read(directory.resolve(Generator.MANIFEST));
        long units = 0;
        for (String compiler : DiffUnits.seedSetCompilers()) {
            String extension = DiffUnits.SEED_SET_COMPILERS.get(compiler);
            List<Path> sources;
            try (var files = Files.list(directory.resolve("src/gen"))) {
                sources = files.filter(p -> p.toString().endsWith(extension)).sorted().toList();
            }
            Path classes = directory.resolve("classes").resolve(compiler);
            if (Files.exists(classes)) try (var files = Files.walk(classes)) {
                for (Path file : files.sorted(java.util.Comparator.reverseOrder()).toList()) Files.delete(file);
            }
            Files.createDirectories(classes);
            var built = SourceSet.compile(compiler, sources, classes, store.root());
            if (!built.errors().isEmpty()) throw new IOException("generated dump: " + compiler + ": " + built.errors());
            List<Path> path = Compilers.classPath(compiler, classes);
            GoldenIr.GeneratedClassPaths classPaths = new GoldenIr.GeneratedClassPaths(path);
            ExtractionMemo memo = ExtractionMemo.of(store, Rewrites.NONE);
            String hash = memo == null ? null : ExtractionMemo.classPathHash(path);
            List<String> names = sources.stream().map(p -> p.getFileName().toString())
                    .map(n -> "gen." + n.substring(0, n.length() - extension.length())).toList();
            for (int from = 0, chunk = 0; from < names.size(); from += selection.genChunk, chunk++) {
                String relative = "gen/" + compiler + "/s" + selection.genSeed + "/c" + String.format(java.util.Locale.ROOT, "%04d", chunk);
                List<String> group = names.subList(from, Math.min(names.size(), from + selection.genChunk));
                try {
                    var classPath = classPaths.chunk(group);
                    List<String> ids = DiffUnits.generatedIds(classPath, group, compiler, entries);
                    if (ids.isEmpty()) continue;
                    units++;
                    GoldenIr.Generated made = GoldenIr.generated(memo, Rewrites.NONE, compiler, classPath, hash, ids, true);
                    write(out.resolve(relative + ".ir.json"), IrWriter.write(made.document()));
                    write(out.resolve(relative + ".manifest.json"), made.manifest().getBytes(StandardCharsets.UTF_8));
                    for (var module : made.files().entrySet()) write(out.resolve(relative).resolve(module.getKey()), module.getValue().getBytes(StandardCharsets.UTF_8));
                } catch (EntryException | LiftFailure | StructureFailure | EmitException | IrException | OwnException e) {
                    PipelineFailures.root(e);
                    String code = e instanceof EmitException ? "lean-emit-failed" : e instanceof IrException || e instanceof OwnException ? "manifest-failed" : "ir-extract-failed";
                    write(out.resolve(relative + ".error"), (code + ": " + compiler + ": " + e.getMessage() + "\n").getBytes(StandardCharsets.UTF_8));
                } catch (RuntimeException e) {
                    write(out.resolve(relative + ".error"), ("internal-error: " + compiler + ": " + PipelineFailures.internal(e) + "\n").getBytes(StandardCharsets.UTF_8));
                }
            }
        }
        return units;
    }

    private static void write(Path file, byte[] bytes) throws IOException {
        Files.createDirectories(file.getParent());
        Files.write(file, bytes);
    }
}
