package achates.cli;

import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;

public class MiniRow {
    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]);
        Path run = root.resolve("build/gen/s7-n3");
        Path src = Files.createDirectories(run.resolve("src/gen"));
        List<String> programs = List.of("G0000", "G0001", "G0002");
        for (String p : programs) {
            Files.writeString(src.resolve(p + ".java"), "package gen; public class " + p +
                    " { public static int value() { return 7; } }\n");
            Files.writeString(src.resolve(p + ".kt"), "@file:JvmName(\"" + p + "\")\npackage gen\nfun value(): Int = 7\n");
        }
        var entries = programs.stream().map(p -> "{\"id\":\"gen." + p + "#value()I\",\"focus\":\"scalar\"}").toList();
        var sources = programs.stream().flatMap(p -> List.of("\"src/gen/" + p + ".java\"", "\"src/gen/" + p + ".kt\"").stream()).toList();
        Files.writeString(run.resolve("gen-manifest.json"), """
                {"schema":"achates-gen/0.1","seed":7,"count":3,"lang":"both","features":"m6","files":[%s],"methods":[%s]}
                """.formatted(String.join(",", sources), String.join(",", entries)));
        for (String compiler : GeneratedTvCoverPlan.COMPILERS) {
            Path classes = Files.createDirectories(run.resolve("classes").resolve(compiler));
            String ext = compiler.equals("kotlinc") ? ".kt" : ".java";
            var built = SourceSet.compile(compiler, programs.stream().map(p -> src.resolve(p + ext)).toList(), classes, null);
            if (!built.errors().isEmpty()) throw new AssertionError(built.errors());
            var paths = new GoldenIr.GeneratedClassPaths(Compilers.classPath(compiler, classes));
            for (int i = 0; i < programs.size(); i++) {
                String cls = "gen." + programs.get(i);
                List<String> ids = List.of(cls + "#value()I");
                var made = GoldenIr.generated(null, Rewrites.NONE, compiler, paths.chunk(List.of(cls)), null, ids, true);
                String name = GeneratedTvCoverPlan.numbered("c", i);
                Path pkg = run.resolve("lean").resolve(compiler).resolve(name);
                LeanPackage.write(pkg, made.files(), Path.of(args[1]).resolve("lean"));
                DiffUnits.writeGeneratedArtifact(pkg, "gen/" + compiler + "/s7/" + name, compiler,
                        made.document(), made.manifest(), ids, Map.of());
            }
        }
        Path state = Files.createDirectories(root.resolve("build/gen-step"));
        Files.writeString(state.resolve("seed"), "7\n");
        Files.writeString(state.resolve("count"), "3\n");
        Files.writeString(state.resolve("chunk"), "1\n");
    }
}
