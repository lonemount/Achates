package achates.lift;

import achates.fixture.Compilers;
import achates.ir.Ir;
import achates.ir.IrReader;
import java.nio.file.Files;
import java.nio.file.Path;

/** One-time step-1c audit: observe V2 even when its preserved step-1 value leaves a refused record unchanged. */
public final class ValueSiteAudit {
    private ValueSiteAudit() {}

    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]);
        Path expected = root.resolve("tests/fixtures/expected/ir");
        int documents = 0;
        int[] flows = {0}, caught = {0};
        try (var files = Files.walk(expected)) {
            for (Path file : files.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList()) {
                Path rel = expected.relativize(file);
                String compiler = rel.getName(0).toString();
                String stem = rel.subpath(1, rel.getNameCount()).toString().replaceFirst("\\.ir\\.json$", "");
                Ir.Document doc = IrReader.read(file);
                ClassPath cp = ClassPath.of(Compilers.classPath(compiler, root.resolve("build/fixtures").resolve(compiler).resolve(stem)));
                Lifter.candidates(cp, doc.methods().stream().map(Ir.Method::id).toList(), Ir.Compiler.valueOf(compiler), true,
                        new World(cp, true), (owner, method) -> {
                            flows[0]++;
                            Statics.Writes result = Statics.writes(owner, method);
                            if (result.failure() != null) {
                                caught[0]++;
                                System.out.println("V2 " + rel + " " + owner.replace('/', '.') + "#" + method.name + method.desc
                                        + " caught=" + result.failure());
                            }
                            return result;
                        });
                documents++;
            }
        }
        System.out.println("value-site audit: documents=" + documents + " static-flows=" + flows[0] + " V2-catches=" + caught[0]);
        if (caught[0] != 0) { System.exit(1); }
    }
}
