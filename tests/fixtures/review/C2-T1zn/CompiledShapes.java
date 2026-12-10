package achates.cli;

import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Two whole units satisfy k for the common shape. The third program's different
 * proof must survive selection, or this input must stop the reduction. */
record CompiledShapes(Path root, Path work) {
    boolean selected(String compiler) throws Exception {
        boolean kotlin = compiler.equals("kotlinc");
        Path scratch = Files.createDirectories(work.resolve("compiled-" + compiler));
        var programs = List.of("G0000", "G0001", "G0002");
        var sources = new ArrayList<Path>();
        for (String p : programs) {
            Path source = scratch.resolve(p + (kotlin ? ".kt" : ".java"));
            String argument = p.equals("G0002") ? "v" + p : "vG";
            Files.writeString(source, kotlin ? """
                    @file:JvmName("%s")
                    package gen
                    fun h(x: Int = 7): Int = x
                    fun h(y: Long, z: Int = 9): Int = z
                    fun use(): Int = h()
                    fun other(x: Long): Int = h(x) + h(4)
                    """.formatted(p) : """
                    package gen;
                    public class %s {
                        public static int value(int vG, int v%s) { return %s; }
                        public static int control(int x, int y) { return x; }
                    }
                    """.formatted(p, p, argument));
            sources.add(source);
        }
        Path classes = Files.createDirectories(scratch.resolve("classes"));
        var built = SourceSet.compile(compiler, sources, classes, null);
        if (!built.errors().isEmpty()) throw new AssertionError(built.errors());
        var paths = new GoldenIr.GeneratedClassPaths(Compilers.classPath(compiler, classes));
        String target = kotlin ? "use()I" : "value(II)I";
        Path lean = scratch.resolve("units");
        for (int i = 0; i < programs.size(); i++) {
            String cls = "gen." + programs.get(i);
            List<String> ids = new ArrayList<>(List.of(cls + "#" + target));
            if (kotlin) {
                // Keep BOTH ordinary h overloads in every document. Only the presence
                // of the second default-argument helper changes the first helper's name.
                ids.add(cls + "#h(JI)I");
                if (i == 2) ids.add(cls + "#other(J)I");
            }
            var made = GoldenIr.generated(null, Rewrites.NONE, compiler, paths.chunk(List.of(cls)), null, ids, true);
            String name = GeneratedTvCoverPlan.numbered("c", i);
            Path pkg = lean.resolve(compiler).resolve(name);
            LeanPackage.write(pkg, made.files(), root.resolve("lean"));
            DiffUnits.writeGeneratedArtifact(pkg, "gen/" + compiler + "/s7/" + name, compiler,
                    made.document(), made.manifest(), ids, Map.of());
            // Use the same three compiled programs for the honest run. The Kotlin
            // twin has the same helper binding everywhere; Java uses plain parameter names.
            var twinIds = kotlin ? List.of(cls + "#use()I", cls + "#h(JI)I") : List.of(cls + "#control(II)I");
            var twin = GoldenIr.generated(null, Rewrites.NONE, compiler, paths.chunk(List.of(cls)), null, twinIds, true);
            Path control = scratch.resolve("honest").resolve(compiler).resolve(name);
            LeanPackage.write(control, twin.files(), root.resolve("lean"));
            DiffUnits.writeGeneratedArtifact(control, "gen/" + compiler + "/s7/" + name, compiler,
                    twin.document(), twin.manifest(), twinIds, Map.of());
            if (kotlin) {
                String helper = cls + "#h$default(IILjava/lang/Object;)I";
                String binding = Files.readAllLines(pkg.resolve("Tv.lean")).stream().filter(line ->
                        line.startsWith("achates_tv_helper ") && line.contains("\"" + helper + "\"")).findFirst().orElseThrow();
                String model = i == 2 ? "«h$default_IILjava/lang/Object;_I»" : "«h$default»";
                if (!binding.endsWith("." + model)) throw new AssertionError(binding);
            } else {
                String model = Files.readString(pkg.resolve("Funs.lean"));
                if (!model.contains(".ok " + (i == 2 ? "vG0002 " : "vG "))) throw new AssertionError(model);
            }
        }
        var control = GeneratedTvCoverPlan.read(scratch.resolve("honest"), 7, 3, 2, compiler);
        if (!control.documents().isEmpty() || !Review.audit(control, List.of(), passes(control.whole())).passed()) {
            throw new AssertionError("the honest " + compiler + " twins did not pass the same reduction");
        }
        System.out.println("PASS " + compiler + " compiled honest twins pass the reduction");
        String id = "gen.G0002#" + target;
        if (!kotlin) {
            var first = lean.resolve(compiler).resolve("c0000");
            var last = lean.resolve(compiler).resolve("c0002");
            String left = GeneratedTvShapes.read(first, compiler).theorems().get("gen.G0000#" + target).shape();
            String right = GeneratedTvShapes.read(last, compiler).theorems().get(id).shape();
            if (left.equals(right)) return false;
        }
        try {
            var plan = GeneratedTvCoverPlan.read(lean, 7, 3, 2, compiler);
            var packages = new ArrayList<>(plan.whole());
            var covers = new ArrayList<GeneratedTvCoverPlan.PlannedPackage>();
            for (int i = 0; i < plan.documents().size(); i++) {
                var doc = plan.documents().get(i);
                var names = doc.programs().stream().map(p -> p.substring(p.indexOf(':') + 1)).toList();
                var made = GoldenIr.generated(null, Rewrites.NONE, compiler, paths.chunk(names), null, doc.entries(), true);
                String name = GeneratedTvCoverPlan.numbered("d", i);
                String unit = "cover/" + compiler + "/s7-n3/" + name;
                Path pkg = scratch.resolve("cover").resolve(compiler).resolve(name);
                LeanPackage.write(pkg, made.files(), root.resolve("lean"));
                DiffUnits.writeGeneratedArtifact(pkg, unit, compiler, made.document(), made.manifest(), doc.entries(), Map.of());
                var actual = GeneratedTvCoverPlan.onlyShapes(GeneratedTvShapes.read(pkg, compiler).theorems());
                GeneratedTvCoverCommand.requireShapes(unit, doc.theorems(), actual);
                covers.add(new GeneratedTvCoverPlan.PlannedPackage(GeneratedTvCoverPlan.input(pkg, unit, compiler), actual));
            }
            packages.addAll(covers);
            return !Review.audit(plan, covers, passes(packages)).passed() ||
                    packages.stream().anyMatch(pkg -> pkg.theorems().containsKey(id));
        } catch (IOException stopped) {
            return true;
        }
    }

    private static Map<Path, GeneratedTvCoverWorkers.Result> passes(List<GeneratedTvCoverPlan.PlannedPackage> packages) {
        var results = new HashMap<Path, GeneratedTvCoverWorkers.Result>();
        for (var pkg : packages) {
            int n = pkg.theorems().size();
            results.put(pkg.input().path(), Review.result(pkg, "ok\tUNIT\t" + n + "\t" + n));
        }
        return results;
    }
}
