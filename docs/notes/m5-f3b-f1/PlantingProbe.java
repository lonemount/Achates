import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/** Run just one catalog rewrite's smoke planting path, without controls or mutation-verdict memo writes. */
class PlantingProbe {
    public static void main(String[] args) throws Exception {
        RunCatalog.root = Path.of("").toAbsolutePath();
        RunCatalog.scratch = Path.of(args[1]).toAbsolutePath();
        RunCatalog.keep = true;
        var mutant = RunCatalog.parse(Files.readString(RunCatalog.root.resolve("mutation/catalog.toml"))).stream()
                .filter(m -> m.id().equals(args[0]) && m.isRewrite()).findFirst().orElseThrow();
        Path dir = RunCatalog.scratch.resolve(mutant.id());
        RunCatalog.copyLean(dir);
        Path report = dir.resolve("rewrite-smoke.report");
        String option = mutant.kind().equals("ir-rewrite") ? "--ir-rewrite" : "--lean-rewrite";
        long started = System.nanoTime();
        var result = RunCatalog.diff(dir, "smoke", 4,
                RunCatalog.mutantDiff(List.of(option, mutant.rewrite(), "--rewrite-report", report.toString())));
        System.out.print(result.out());
        var hit = Files.isRegularFile(report) ? RunCatalog.matched(Files.readString(report)) : null;
        var verdict = RunCatalog.judge(mutant, new RunCatalog.Suite("diff", "smoke"), result, hit, RunCatalog.secs(started));
        System.out.println("planting: " + mutant.id() + " exit=" + result.exit() + " status=" + verdict.status()
                + " seconds=" + verdict.seconds() + " matched=" + hit);
        if (result.out().contains("error(s) before any run") || verdict.status().equals("harness error") || hit == null || hit.places() == 0) {
            throw new AssertionError("smoke planting failed: " + verdict.detail());
        }
    }
}
