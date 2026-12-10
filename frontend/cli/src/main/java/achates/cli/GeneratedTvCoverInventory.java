package achates.cli;

import achates.ir.JsonTree;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

import static achates.cli.DiffUnits.GENERATED_IR_FILE;
import static achates.cli.DiffUnits.GENERATED_UNIT_FILE;
import static achates.cli.GeneratedTvCoverPlan.numbered;

record GeneratedTvCoverInventory(String manifestHash, Map<String, List<Unit>> units) {
    record Unit(Path path, String artifactHash, String irHash) {
        void require(Map<String, byte[]> files) throws IOException {
            if (!artifactHash.equals(Manifests.sha256(files.get(GENERATED_UNIT_FILE)))
                    || !irHash.equals(Manifests.sha256(files.get(GENERATED_IR_FILE)))) {
                throw new IOException("generated inventory changed: " + path);
            }
        }
    }

    static GeneratedTvCoverInventory read(Path run, long seed, int count, int chunk) throws IOException {
        Path manifest = run.resolve("gen-manifest.json");
        byte[] source = Files.readAllBytes(manifest);
        var entries = GeneratedEntries.read(manifest, source);
        var top = object(parse(source, manifest), manifest);
        if (!new JsonTree.Int(java.math.BigInteger.valueOf(seed)).equals(top.get("seed")) || !new JsonTree.Int(java.math.BigInteger.valueOf(count)).equals(top.get("count"))
                || !new JsonTree.Str("both").equals(top.get("lang"))) {
            throw new IOException("generator manifest does not match seed, count and languages: " + manifest);
        }
        var programs = new ArrayList<String>();
        for (int i = 0; i < count; i++) programs.add("gen." + numbered("G", i));
        if (!entries.programs().equals(Set.copyOf(programs))) {
            throw new IOException("generator manifest does not list the expected program families: " + manifest);
        }
        var sourceNames = new HashSet<String>();
        for (JsonTree.Node file : array(top.get("files"), manifest)) {
            if (!(file instanceof JsonTree.Str name) || !sourceNames.add(name.value())) {
                throw new IOException("missing or duplicate generator source name: " + manifest);
            }
        }
        var units = new LinkedHashMap<String, List<Unit>>();
        for (String compiler : GeneratedTvCoverPlan.COMPILERS) {
            String extension = DiffUnits.SEED_SET_COMPILERS.get(compiler);
            List<String> names = programs.stream().map(program -> program.substring("gen.".length()) + extension).toList();
            requireSources(run, sourceNames, names, extension);
            var compilerUnits = new ArrayList<Unit>();
            Path lean = run.resolve("lean").resolve(compiler);
            for (int from = 0, index = 0; from < count; index++) {
                int end = from + Math.min(chunk, count - from);
                var expected = new ArrayList<String>();
                for (String program : programs.subList(from, end)) expected.addAll(entries.ids(program, compiler));
                String name = numbered("c", index);
                compilerUnits.add(readUnit(lean.resolve(name), "gen/" + compiler + "/s" + seed + "/" + name, compiler, expected));
                from = end;
            }
            units.put(compiler, List.copyOf(compilerUnits));
        }
        return new GeneratedTvCoverInventory(Manifests.sha256(source), Map.copyOf(units));
    }

    private static void requireSources(Path run, Set<String> manifest, List<String> expected, String extension) throws IOException {
        Path sources = run.resolve("src/gen");
        try (var files = Files.list(sources)) {
            List<String> actual = files.filter(Files::isRegularFile).map(path -> path.getFileName().toString())
                    .filter(name -> name.endsWith(extension)).sorted().toList();
            var listed = manifest.stream().filter(name -> name.startsWith("src/gen/") && name.endsWith(extension))
                    .map(name -> name.substring("src/gen/".length())).sorted().toList();
            if (!expected.equals(actual) || !expected.equals(listed)) {
                throw new IOException("generator source inventory differs for " + extension + ": " + sources);
            }
        }
    }

    private static Unit readUnit(Path path, String unit, String compiler, List<String> expected) throws IOException {
        byte[] metadata = Files.readAllBytes(path.resolve(GENERATED_UNIT_FILE));
        var artifact = DiffUnits.readGeneratedArtifact(new String(metadata, StandardCharsets.UTF_8).lines().toList());
        if (!artifact.unit().equals(unit) || !artifact.compiler().equals(compiler) || !artifact.methods().equals(expected)) {
            throw new IOException("generated chunk entries differ from the active inventory: " + path);
        }
        Path irFile = path.resolve(GENERATED_IR_FILE);
        byte[] ir = Files.readAllBytes(irFile);
        var ids = new HashSet<String>();
        for (JsonTree.Node method : array(object(parse(ir, irFile), irFile).get("methods"), irFile)) {
            if (!(object(method, irFile).get("id") instanceof JsonTree.Str id) || !ids.add(id.value())) {
                throw new IOException("missing or duplicate IR method ID: " + irFile);
            }
        }
        if (artifact.methodsInDocument() != ids.size() || !ids.containsAll(expected)) {
            throw new IOException("generated chunk entries lack matching IR method records: " + path);
        }
        return new Unit(path, Manifests.sha256(metadata), Manifests.sha256(ir));
    }

    private static JsonTree.Node parse(byte[] source, Path path) throws IOException {
        try {
            return JsonTree.parse(source);
        } catch (JsonTree.SyntaxException e) {
            throw new IOException("cannot read generated inventory: " + path, e);
        }
    }

    private static Map<String, JsonTree.Node> object(JsonTree.Node node, Path path) throws IOException {
        if (node instanceof JsonTree.Obj object) return object.members();
        throw new IOException("expected object in generated inventory: " + path);
    }

    private static List<JsonTree.Node> array(JsonTree.Node node, Path path) throws IOException {
        if (node instanceof JsonTree.Arr array) return array.items();
        throw new IOException("expected array in generated inventory: " + path);
    }
}
