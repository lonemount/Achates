import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.verify.Profile;
import achates.conformance.Rows;
import achates.verify.MemoCache;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/**
 * Limit7 <repo> <startup ms> <jdk home> <scratch>: the first run of the limit mode of MutationKeepOutcomesTest's
 * p44ConformanceFailureIsKeptAndCrashAndLimitAreNotKept, as its helper conformance(...) makes it (operation iadd, profile SMOKE,
 * the default seed, 2,000 ms a call, one job, a runner that is `exec /bin/sleep infinity`), with the start limit and the JDK
 * home given. Prints the result's status, the two sides' limits reached and the conformance results the store holds after it.
 * A driver of the reviewer's set, not a fixture.
 */
public final class Limit7 {
    public static void main(String[] args) throws Exception {
        Path repo = Path.of(args[0]).toAbsolutePath().normalize();
        long startup = Long.parseLong(args[1]);
        Path jdk = Path.of(args[2]).toAbsolutePath().normalize(), scratch = Path.of(args[3]).toAbsolutePath().normalize();
        Path runner = scratch.resolve("runner-limit"), a = Files.createDirectories(scratch.resolve("limit-A"));
        Files.writeString(runner, "#!/bin/sh\nexec /bin/sleep infinity\n");
        if (!runner.toFile().setExecutable(true)) throw new IllegalStateException("runner not executable");
        var harness = new Harness(new Harness.Config(repo, repo.resolve("conformance/cases"), jdk, Profile.SMOKE, Rows.DEFAULT_SEED,
                new MemoCache(a.resolve("conformance")), 2_000, startup, 1, runner, List.of()));
        long t0 = System.nanoTime();
        OpResult r = harness.runOperation("iadd");
        long kept = 0;
        try (var files = Files.walk(a)) {
            for (Path file : files.filter(Files::isRegularFile).toList()) {
                try (var in = Files.newInputStream(file)) {
                    if (new String(in.readNBytes(64), StandardCharsets.UTF_8).startsWith("achates-conformance-result/")) kept++;
                }
            }
        }
        System.out.println("passed=" + r.passed() + " jvmTimeouts=" + (r.jvmTimeouts() > 0 ? ">0" : "0") + " modelTimeouts=" + (r.modelTimeouts() > 0 ? ">0" : "0")
                + " crashes=" + r.crashes() + " kept=" + kept);
        System.err.println("Limit7: " + (System.nanoTime() - t0) / 1_000_000 + " ms, jvm side " + r.jvmMillis() + " ms, note: " + r.note());
        System.exit(0);
    }
}
