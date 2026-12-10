package achates.cli;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/** Option S under rule Q (decision C2-T1zp). */
final class GeneratedTvCoverPlan {
    static final int COPIES = 2;
    static final int CAP = 300;
    static final List<String> COMPILERS = List.of("ecj", "javac", "kotlinc");

    record Input(Path path, String unit, String digest, int methodRecords, GeneratedTvCoverLake lake) {
        void requireUnchanged() throws IOException {
            var files = packageFiles(path);
            requireUnchanged(files);
            if (lake != null) readLiveLake(lake.dependency(), files);
        }

        void requireUnchanged(Map<String, byte[]> files) throws IOException {
            if (!digest.equals(packageDigest(files))) throw new IOException("package inputs changed: " + path);
        }

        GeneratedTvCoverLake readLiveLake(Path library, Map<String, byte[]> files) throws IOException {
            var current = GeneratedTvCoverLake.read(path, library, files);
            return lake == null ? current : lake.advanceTo(current, path);
        }
    }

    record PlannedPackage(Input input, Map<String, String> theorems) {}
    record Document(List<String> programs, List<String> entries, Map<String, String> theorems, int bodyBytes) {}

    record Plan(String compiler, int stockTheorems, Map<String, Integer> shapes, List<Input> stock,
                List<PlannedPackage> whole, List<Document> documents, String partition, Map<String, String> proofInputs,
                Set<String> outsideWhole) {
        Plan(String compiler, int stockTheorems, Map<String, Integer> shapes, List<Input> stock,
             List<PlannedPackage> whole, List<Document> documents, String partition) {
            this(compiler, stockTheorems, shapes, stock, whole, documents, partition, Map.of(), Set.of());
        }

        String documentsDigest() {
            var digest = sha256();
            for (int i = 0; i < documents.size(); i++) {
                Document doc = documents.get(i);
                add(digest, i + "\t" + String.join(" ", doc.programs()) + "\t" + String.join(" ", doc.entries())
                        + "\t" + doc.theorems().size() + "\t" + doc.bodyBytes() + "\n");
            }
            return HexFormat.of().formatHex(digest.digest());
        }
    }

    private record Stock(String name, Map<String, GeneratedTvShapes.Method> methods) {}

    private final Map<String, Integer> identities = new HashMap<>();
    private final Set<String> documentShapes = new HashSet<>();
    private final List<Document> documents = new ArrayList<>();
    private final List<String> programs = new ArrayList<>();
    private final List<String> entries = new ArrayList<>();
    private final Map<String, String> theorems = new LinkedHashMap<>();
    private int bodyBytes;

    static Plan read(Path lean, long seed, int units, int wholeUnits, String compiler) throws IOException {
        return read(lean, seed, units, wholeUnits, compiler, null, false);
    }

    static Plan read(Path lean, long seed, int units, int wholeUnits, String compiler,
                     List<GeneratedTvCoverInventory.Unit> inventory, boolean verifyWriter) throws IOException {
        return read(lean, seed, units, wholeUnits, compiler, inventory, verifyWriter, null);
    }

    static Plan readActive(Path lean, long seed, int units, int wholeUnits, String compiler,
                           List<GeneratedTvCoverInventory.Unit> inventory, Path library) throws IOException {
        return read(lean, seed, units, wholeUnits, compiler, inventory, true, library);
    }

    private static Plan read(Path lean, long seed, int units, int wholeUnits, String compiler,
                             List<GeneratedTvCoverInventory.Unit> inventory, boolean verifyWriter, Path library) throws IOException {
        int wholeCount = Math.min(wholeUnits, units);
        var plan = new GeneratedTvCoverPlan();
        var stock = new ArrayList<Input>();
        var whole = new ArrayList<PlannedPackage>();
        var prefix = new ArrayList<Stock>();
        var stockIds = new HashSet<String>();
        var shapes = new HashMap<String, Integer>();
        var outsideWhole = new HashSet<String>();
        var proofInputs = new HashMap<String, String>();
        var partition = sha256();
        // Whole units are credited before any of their programs are considered for covering documents.
        for (int index = 0; index < units; index++) {
            String name = numbered("c", index);
            Path path = lean.resolve(compiler).resolve(name);
            String unit = "gen/" + compiler + "/s" + seed + "/" + name;
            var files = packageFiles(path);
            if (inventory != null) inventory.get(index).require(files);
            var lake = library == null ? null : GeneratedTvCoverLake.read(path, library, files);
            Input input = input(path, unit, compiler, files, lake);
            stock.add(input);
            var saved = GeneratedTvShapes.read(path, compiler, files, verifyWriter);
            if (input.methodRecords() != saved.methodIds().size()) {
                throw new IOException("artifact and IR method counts disagree: " + path);
            }
            for (var method : saved.theorems().entrySet()) {
                if (!stockIds.add(method.getKey())) throw new IOException("duplicate stock theorem " + method.getKey() + " in " + path);
                String shape = method.getValue().shape();
                String prior = proofInputs.putIfAbsent(shape, method.getValue().proofInputs());
                if (prior != null && !prior.equals(method.getValue().proofInputs())) {
                    throw new IOException("stock R1 shape has different proof inputs: " + unit + " " + method.getKey() + " (" + shape + ")");
                }
                shapes.merge(shape, 1, Integer::sum);
                if (index >= wholeCount) outsideWhole.add(shape);
                add(partition, name + "\t" + method.getKey() + "\t" + shape + "\n");
            }
            var group = new Stock(name, saved.theorems());
            if (index < wholeCount) {
                var wholeTheorems = onlyShapes(saved.theorems());
                whole.add(new PlannedPackage(input, wholeTheorems));
                prefix.add(group);
                new HashSet<>(wholeTheorems.values()).forEach(plan::credit);
                if (index + 1 == wholeCount) {
                    for (Stock first : prefix) plan.select(first);
                    prefix.clear();
                }
            } else {
                plan.select(group);
            }
        }
        plan.closeDocument();
        return new Plan(compiler, stockIds.size(), Map.copyOf(shapes), List.copyOf(stock), List.copyOf(whole),
                List.copyOf(plan.documents), HexFormat.of().formatHex(partition.digest()), Map.copyOf(proofInputs),
                Set.copyOf(outsideWhole));
    }

    private void select(Stock stock) throws IOException {
        var byProgram = new LinkedHashMap<String, List<String>>();
        var methods = stock.methods();
        for (String id : methods.keySet()) {
            byProgram.computeIfAbsent(GeneratedTvShapes.program(id), ignored -> new ArrayList<>()).add(id);
        }
        for (var program : byProgram.entrySet()) {
            // Choose against the package identities already held, before this program adds any.
            List<String> selected = program.getValue().stream()
                    .filter(id -> needsIdentity(methods.get(id).shape())).toList();
            if (selected.isEmpty()) continue;
            Set<String> closure = new HashSet<>(selected);
            for (String id : selected) {
                for (String reached : methods.get(id).reachedMethods()) {
                    if (!methods.containsKey(reached)) continue;
                    if (!GeneratedTvShapes.program(reached).equals(program.getKey())) {
                        throw new IOException("generated method reaches another program: " + id + " -> " + reached);
                    }
                    closure.add(reached);
                }
            }
            if (closure.size() > CAP) throw new IOException("program exceeds " + CAP + " theorems: " + program.getKey());
            if (theorems.size() + closure.size() > CAP || closure.stream().map(id -> methods.get(id).shape())
                    .anyMatch(shape -> documentShapes.contains(shape) && needsIdentity(shape))) {
                closeDocument();
            }
            programs.add(stock.name() + ":gen." + program.getKey());
            entries.addAll(selected);
            for (String id : closure.stream().sorted().toList()) {
                var method = methods.get(id);
                if (theorems.putIfAbsent(id, method.shape()) != null) throw new IOException("duplicate covering theorem " + id);
                if (documentShapes.add(method.shape())) credit(method.shape());
                bodyBytes += method.bodyBytes();
            }
        }
    }

    private void closeDocument() {
        if (theorems.isEmpty()) return;
        documents.add(new Document(List.copyOf(programs), List.copyOf(entries), Map.copyOf(theorems), bodyBytes));
        programs.clear();
        entries.clear();
        theorems.clear();
        documentShapes.clear();
        bodyBytes = 0;
    }

    private boolean needsIdentity(String shape) {
        return identities.getOrDefault(shape, 0) < COPIES;
    }

    private void credit(String shape) {
        identities.merge(shape, 1, Integer::sum);
    }

    static Input input(Path path, String unit, String compiler) throws IOException {
        return input(path, unit, compiler, packageFiles(path));
    }

    static Input input(Path path, String unit, String compiler, Map<String, byte[]> files) throws IOException {
        return input(path, unit, compiler, files, null);
    }

    private static Input input(Path path, String unit, String compiler, Map<String, byte[]> files,
                               GeneratedTvCoverLake lake) throws IOException {
        var artifact = DiffUnits.readGeneratedArtifact(new String(files.get(DiffUnits.GENERATED_UNIT_FILE), StandardCharsets.UTF_8).lines().toList());
        if (!unit.equals(artifact.unit()) || !compiler.equals(artifact.compiler())) {
            throw new IOException("unexpected generated unit or compiler: " + path);
        }
        return new Input(path, unit, packageDigest(files), artifact.methodsInDocument(), lake);
    }

    private static String packageDigest(Map<String, byte[]> files) {
        var filesByDigest = new HashMap<String, String>();
        files.forEach((name, bytes) -> filesByDigest.put(name, Manifests.sha256(bytes)));
        return DiffUnits.hash(filesByDigest);
    }

    static Map<String, byte[]> packageFiles(Path path) throws IOException {
        var inputs = new LinkedHashMap<String, byte[]>();
        try (var files = Files.list(path)) {
            for (Path file : files.sorted().toList()) {
                String name = file.getFileName().toString();
                if (name.endsWith(".lean") || name.equals("lakefile.toml") || name.equals("lean-toolchain")
                        || name.equals(DiffUnits.GENERATED_IR_FILE) || name.equals(DiffUnits.GENERATED_MANIFEST_FILE)
                        || name.equals(DiffUnits.GENERATED_UNIT_FILE)) {
                    inputs.put(name, Files.readAllBytes(file));
                }
            }
        }
        for (String name : List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean", "lakefile.toml", "lean-toolchain",
                DiffUnits.GENERATED_IR_FILE, DiffUnits.GENERATED_MANIFEST_FILE, DiffUnits.GENERATED_UNIT_FILE)) {
            if (!inputs.containsKey(name)) throw new IOException("missing package input: " + path.resolve(name));
        }
        return inputs;
    }

    static Map<String, String> onlyShapes(Map<String, GeneratedTvShapes.Method> methods) {
        var shapes = new LinkedHashMap<String, String>();
        methods.forEach((id, method) -> shapes.put(id, method.shape()));
        return shapes;
    }

    static String numbered(String prefix, int index) {
        return String.format(Locale.ROOT, "%s%04d", prefix, index);
    }

    private static MessageDigest sha256() {
        try {
            return MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }

    private static void add(MessageDigest digest, String text) {
        digest.update(text.getBytes(StandardCharsets.UTF_8));
    }
}
