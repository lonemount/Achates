package achates.cli;

import achates.emit.LeanEmitter;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.own.OwnChecker;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static achates.cli.GeneratedTvCoverPlan.*;

public class Review {
    private final Path work;
    private final Path root;
    private int failures;

    Review(Path work, Path root) { this.work = work; this.root = root; }

    Input emit(String source, Path path, String unit) throws Exception {
        var doc = IrReader.read(work.resolve("sources/" + source + ".json"));
        byte[] ir = IrWriter.write(doc);
        String manifest = new String(OwnChecker.check(ir).manifestBytes(), StandardCharsets.UTF_8);
        LeanPackage.write(path, LeanEmitter.emit(doc).files(), root.resolve("lean"));
        String compiler = doc.methods().getFirst().compiler().name();
        DiffUnits.writeGeneratedArtifact(path, unit, compiler, doc, manifest,
                doc.methods().stream().map(m -> m.id()).toList(), Map.of());
        return input(path, unit, compiler);
    }

    Input sample(String source) throws Exception {
        return emit(source, work.resolve(source), "gen/javac/s7/c0000");
    }

    static String shape(Input pkg, String id) throws IOException {
        var method = GeneratedTvShapes.read(pkg.path(), pkg.unit().split("/")[1]).theorems().get(id);
        if (method == null) throw new AssertionError("honest package has no theorem for " + id);
        return method.shape();
    }

    // Substitute the stock shape of just the root. Keep every other theorem (including a
    // callee's own theorem) at its passing shape, so it cannot cause a false positive.
    static boolean credits(String stockRoot, Input sample, String target) throws IOException {
        String compiler = sample.unit().split("/")[1];
        var in = input(sample.path(), sample.unit(), compiler);
        var expected = onlyShapes(GeneratedTvShapes.read(in.path(), compiler).theorems());
        if (!expected.containsKey(target)) throw new AssertionError("missing root: " + target);
        expected.put(target, stockRoot);
        var counts = new HashMap<String, Integer>();
        expected.values().forEach(shape -> counts.merge(shape, 1, Integer::sum));
        var whole = new PlannedPackage(in, expected);
        var plan = new Plan(compiler, expected.size(), counts, List.of(in), List.of(whole), List.of(), "");
        String count = Integer.toString(expected.size());
        return audit(plan, List.of(), Map.of(in.path(), result(whole, "ok\tUNIT\t" + count + "\t" + count))).passed();
    }

    interface Trial { boolean run() throws Exception; }

    void judge(String name, Trial trial) {
        try {
            if (trial.run()) { System.out.println("PASS " + name); return; }
        } catch (Exception | AssertionError error) {
            System.out.println("DETAIL " + name + " " + error);
        }
        failures++;
        System.out.println("FAIL " + name);
    }

    static boolean refused(Trial trial) throws Exception {
        try { return !trial.run(); } catch (IOException stopped) { return true; }
    }

    void shapes() throws Exception {
        String value = "gen.G0000#value()I";
        var alone = sample("alone");
        var beside = sample("beside");
        var changed = sample("changed");
        judge("FieldKey resolves each BIAS and ignores the other program's BIAS", () ->
                credits(shape(alone, value), beside, value) &&
                refused(() -> credits(shape(beside, value), beside, value.replace("0000", "0001"))) &&
                refused(() -> credits(shape(beside, value), changed, value)) &&
                credits(shape(alone, value), changed, value.replace("0000", "0001")));
        for (String family : List.of("local", "call")) {
            var first = sample(family + "1");
            var second = sample(family + "2");
            judge(family + " difference reaches the root theorem", () ->
                    credits(shape(first, value), first, value) &&
                    refused(() -> credits(shape(first, value), second, value)));
        }
        String arg = "gen.G0000#value(Lgen/G0000Data;)I";
        var descriptor = sample("descriptor");
        String original = shape(descriptor, arg);
        judge("descriptor-only field changes the theorem shape", () ->
                credits(original, descriptor, arg) && refused(() -> credits(original, sample("field"), arg)));
        var leaf = sample("leaf");
        judge("present subclass differs from missing subclass", () ->
                credits(shape(leaf, value), leaf, value) &&
                refused(() -> credits(shape(leaf, value), sample("subclass"), value)));
        Path manifest = descriptor.path().resolve(DiffUnits.GENERATED_MANIFEST_FILE);
        String good = Files.readString(manifest);
        judge("changed manifest assumption cannot supply the original theorem", () -> {
            if (!credits(original, descriptor, arg)) return false;
            String altered = good.replace("\"assumes\": [", "\"assumes\": [\"closed_world\",");
            if (good.equals(altered)) throw new AssertionError("assumption plant missing");
            Files.writeString(manifest, altered);
            return refused(() -> credits(original, descriptor, arg));
        });
        Files.writeString(manifest, good);
        var compiled = new CompiledShapes(root, work);
        judge("different parameter reads survive program-token replacement", () -> compiled.selected("javac"));
        judge("an unrelated overload cannot silently change the reached Kotlin helper", () -> compiled.selected("kotlinc"));
        judge("ordinary program rename preserves the proof inputs", () ->
                credits(shape(sample("unit0"), value), sample("unit1"), value.replace("0000", "0001")));

    }

    record Checked(boolean passed, String text) {}

    static Checked audit(Plan plan, List<PlannedPackage> docs, Map<Path, GeneratedTvCoverWorkers.Result> results)
            throws IOException {
        var buffer = new StringWriter();
        boolean passed = GeneratedTvCoverCommand.check(plan, docs, results, new PrintWriter(buffer));
        return new Checked(passed, buffer.toString());
    }

    static GeneratedTvCoverWorkers.Result result(PlannedPackage pkg, String record) {
        return GeneratedTvCoverWorkers.result(pkg, record.replace("UNIT", pkg.input().unit()), pkg.input().path());
    }

    void auditTrials() throws Exception {
        Path lean = work.resolve("stock");
        for (int i = 0; i < 3; i++) {
            String unit = numbered("c", i);
            emit("unit" + i, lean.resolve("javac").resolve(unit), "gen/javac/s7/" + unit);
        }
        var plan = read(lean, 7, 3, 1, "javac");
        var whole = plan.whole().getFirst();
        var cover = new PlannedPackage(emit("unit0", work.resolve("cover/javac/d0000"), "cover/javac/s7-n3/d0000"),
                plan.documents().getFirst().theorems());
        var docs = List.of(cover);
        var results = new HashMap<Path, GeneratedTvCoverWorkers.Result>();
        results.put(whole.input().path(), result(whole, "ok\tUNIT\t1\t1"));
        results.put(cover.input().path(), result(cover, "ok\tUNIT\t1\t1"));
        var honest = audit(plan, docs, results);
        judge("two passes of one stock ID leave the other two IDs unbuilt", () ->
                honest.passed() && honest.text().contains("validated theorems 2 (1 whole units, 1 covering documents)") &&
                honest.text().contains("not built 2 (validated 1 distinct stock method IDs)"));
        judge("one passing occurrence of a repeated shape is insufficient even without a worker failure", () ->
                honest.passed() && !audit(plan, List.of(), results).passed());
        var extra = emit("unit1", work.resolve("cover/javac/d0001"), "cover/javac/s7-n3/d0001");
        var redundant = new PlannedPackage(extra, onlyShapes(GeneratedTvShapes.read(extra.path(), "javac").theorems()));
        results.put(extra.path(), result(redundant, "fail\tUNIT\tvalidation check"));
        judge("a failed covering document still fails after two passing occurrences", () ->
                honest.passed() && !audit(plan, List.of(cover, redundant), results).passed());
        results.put(cover.input().path(), result(cover, "fail\tUNIT\tvalidation check"));
        judge("failed covering worker and one held copy make the row red", () ->
                honest.passed() && !audit(plan, docs, results).passed());
        results.remove(cover.input().path());
        judge("missing worker result makes the row red", () -> honest.passed() && !audit(plan, docs, results).passed());
        results.put(cover.input().path(), result(cover, "ok\tUNIT\t1\t0"));
        judge("zero built by the worker cannot count as a passing theorem", () ->
                honest.passed() && refused(() -> audit(plan, docs, results).passed()));
        results.put(cover.input().path(), result(cover, "ok\tUNIT\t2\t2"));
        judge("a worker count that includes an extra theorem cannot pass", () ->
                honest.passed() && refused(() -> audit(plan, docs, results).passed()));
        results.put(cover.input().path(), result(cover, "ok\tUNIT\t1\t1"));
        Files.move(cover.input().path(), work.resolve("removed-cover"));
        judge("missing passing package makes the row red", () ->
                honest.passed() && refused(() -> audit(plan, docs, results).passed()));

        var last = plan.stock().getLast();
        Path ir = last.path().resolve(DiffUnits.GENERATED_IR_FILE);
        String original = Files.readString(ir);
        Path manifest = last.path().resolve(DiffUnits.GENERATED_MANIFEST_FILE);
        String goodManifest = Files.readString(manifest);
        String digest = Manifests.sha256(Files.readAllBytes(ir));
        for (String bad : List.of(original.replace("\"k\":\"return\"", "\"k\":\"future-return\""),
                original.replace("\"k\":\"return\"", "\"k\":\"return\",\"future\":1"), "{")) {
            if (original.equals(bad)) throw new AssertionError("IR plant did not apply");
            Files.writeString(ir, bad);
            Files.writeString(manifest, goodManifest.replace(digest, Manifests.sha256(Files.readAllBytes(ir))));
            judge(bad.equals("{") ? "unreadable stock unit" : bad.contains("future-return") ? "unknown IR kind" : "unknown IR member",
                    () -> honest.passed() && refused(() -> read(lean, 7, 3, 1, "javac") != null));
        }
        Files.writeString(ir, original);
        Files.writeString(manifest, goodManifest.replace("\"status\":", "\"newProofInput\":true, \"status\":"));
        judge("unknown manifest member", () -> honest.passed() && refused(() -> read(lean, 7, 3, 1, "javac") != null));
        Files.writeString(manifest, goodManifest);
        Files.move(last.path(), work.resolve("removed-stock"));
        judge("missing stock package stops planning", () ->
                honest.passed() && refused(() -> read(lean, 7, 3, 1, "javac") != null));
    }

    void roundTwo() throws Exception {
        Path lean = work.resolve("round-two");
        for (int i = 0; i < 2; i++) {
            String c = numbered("c", i);
            emit("inline" + i, lean.resolve("javac").resolve(c), "gen/javac/s7/" + c);
        }
        var twins = read(lean, 7, 2, 2, "javac", null, true);
        judge("class-named nullableLet locals share one writer-checked shape", () ->
                twins.shapes().size() == 1 && twins.documents().isEmpty() && checkPlan(twins));
        var percent = sample("percent0");
        String shape = shape(percent, "gen.G0000#value%G()I");
        judge("literal percent in a method name stays distinct from the replaced program token", () ->
                credits(shape, sample("percent1"), "gen.G0001#value%G()I") &&
                refused(() -> credits(shape, sample("percent2"), "gen.G0002#valueG0002()I")));

        // These payloads cannot pass the IR grammar. Check the shape encoder
        // separately before exercising the real input boundary with an invalid literal.
        judge("program tokens remain literal in const values, static values and array elements", () -> {
            var kind = Class.forName("achates.cli.GeneratedTvShapes$RecordKind");
            var json = GeneratedTvShapes.class.getDeclaredMethod("json", achates.ir.JsonTree.Node.class, String.class, kind);
            json.setAccessible(true);
            for (String record : List.of("{\"k\":\"const\",\"value\":\"G0000\"}", "{\"name\":\"G0000\",\"value\":\"G0000\"}",
                    "{\"name\":\"G0000\",\"arrays\":[{\"elements\":[\"G0000\"]}]}")) {
                boolean constant = record.contains("\"name\"");
                var node = achates.ir.JsonTree.parse(record.getBytes(StandardCharsets.UTF_8));
                String encoded = (String) json.invoke(null, node, "G0000", kind.getField(constant ? "CONSTANT" : "OTHER").get(null));
                if (!encoded.contains("\"G0000\"") || (constant && !encoded.contains("\"%G\""))) return false;
            }
            var ctl = sample("unit0");
            var ir = ctl.path().resolve(DiffUnits.GENERATED_IR_FILE);
            String ordinary = Files.readString(ir);
            if (!credits(shape(ctl, "gen.G0000#value()I"), ctl, "gen.G0000#value()I")) return false;
            Files.writeString(ir, ordinary.replace("\"value\":\"7\"", "\"value\":\"G0000\""));
            return !ordinary.equals(Files.readString(ir)) && refused(() -> GeneratedTvShapes.read(ctl.path(), "javac") != null);
        });

        Path model = lean.resolve("javac/c0001/Funs.lean");
        String original = Files.readString(model);
        String changed = original.replace("1#32", "2#32");
        if (changed.equals(original)) throw new AssertionError("model plant did not apply");
        Files.writeString(model, changed);
        judge("different emitted model in one R1 class stops the proof-input guard", () ->
                refused(() -> read(lean, 7, 2, 2, "javac") != null));
        Files.writeString(model, original);

        Path pair = work.resolve("pair");
        var paired = emit("wholepair", pair.resolve("javac/c0000"), "gen/javac/s7/c0000");
        emit("unit2", pair.resolve("javac/c0001"), "gen/javac/s7/c0001");
        var plan = read(pair, 7, 2, 1, "javac", null, true);
        var whole = plan.whole().getFirst();
        var pass = result(whole, "ok\tUNIT\t2\t2");
        var receipts = new HashMap<Path, GeneratedTvCoverWorkers.Result>();
        receipts.put(paired.path(), pass);
        var copy = new PlannedPackage(emit("unit0", work.resolve("pair-cover"), "cover/javac/s7-n3/d0000"),
                plan.documents().getFirst().theorems());
        receipts.put(copy.input().path(), result(copy, "ok\tUNIT\t1\t1"));
        boolean honest = checkPlan(plan) && audit(plan, List.of(copy), receipts).passed();
        judge("two occurrences in one whole unit select one covering copy", () ->
                honest && plan.documents().size() == 1 && copy.theorems().size() == 1);
        judge("two passing theorems sharing one package identity fail the final check", () ->
                honest && !audit(plan, List.of(), receipts).passed());
    }

    static boolean checkPlan(Plan plan) {
        return GeneratedTvCoverCommand.checkPlan(plan, new PrintWriter(new StringWriter()));
    }

    void firstLockAfterPass() throws Exception {
        Path stock = work.resolve("first-lock-stock");
        Path pkg = stock.resolve("javac/c0000");
        Path library = root.resolve("lean").toRealPath();
        emit("unit0", pkg, "gen/javac/s7/c0000");
        var plan = readActive(stock, 7, 1, 1, "javac", null, library);
        var whole = plan.whole().getFirst();
        var initial = whole.input().lake();
        if (initial.lock() != null) throw new AssertionError("expected a fresh generated package");
        var results = Map.of(pkg, new GeneratedTvCoverWorkers.Result(whole, 1, null, initial));
        if (!audit(plan, List.of(), results).passed()) throw new AssertionError("fresh control did not pass");
        Path log = work.resolve("first-lock-lake.log");
        var lake = new ProcessBuilder(root.resolve("scripts/lake.sh").toString(), "--root", root.toString(),
                "-C", pkg.toString(), "env", "true").redirectErrorStream(true).redirectOutput(log.toFile());
        if (lake.start().waitFor() != 0) throw new AssertionError(Files.readString(log));
        Path lock = pkg.resolve("lake-manifest.json");
        String honest = Files.readString(lock);
        whole.input().requireUnchanged();
        judge("final count accepts the matching first lock after a whole unit passed",
                () -> audit(plan, List.of(), results).passed());
        var files = packageFiles(pkg);
        var observed = Map.of(pkg, results.get(pkg).recheckLiveInputs(whole.input(), files));
        judge("whole unit counts with the first lock observed by the stock recheck",
                () -> audit(plan, List.of(), observed).passed());
        Files.writeString(lock, honest + "\n");
        judge("changing only whitespace in an observed lock stops the count",
                () -> refused(() -> audit(plan, List.of(), observed).passed()));
        Files.delete(lock);
        judge("removing the lock observed by the stock recheck stops the count",
                () -> refused(() -> audit(plan, List.of(), observed).passed()));
        String stale = honest.replace(library.toString(), work.resolve("previous-checkout/lean").toString());
        if (stale.equals(honest)) throw new AssertionError("missing library in Lake lock");
        Files.writeString(lock, stale);
        judge("final count refuses a first lock pointing to an unavailable library",
                () -> refused(() -> audit(plan, List.of(), results).passed()));
    }

    public static void main(String[] args) throws Exception {
        var review = new Review(Path.of(args[0]), Path.of(args[1]));
        review.shapes();
        review.auditTrials();
        review.roundTwo();
        review.firstLockAfterPass();
        if (review.failures != 0) System.exit(1);
    }
}
