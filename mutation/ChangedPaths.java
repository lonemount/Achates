import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/** K(b), I3: only the three supplied files are read; one exact build-file replacement. */
public final class ChangedPaths {
    public static final String BUILD = "frontend/cli/build.gradle.kts";
    public static final String R0 = """
// MutateCommandTest source-launches this runner; gate/deep-tagged tests do not read it.
tasks.named<Test>("test") {
    inputs.file(rootProject.layout.projectDirectory.file("mutation/RunCatalog.java"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
}
""";
    // J8's exact R2 bytes with W's one parent, recorded once. The decision record refers to this literal.
    public static final String R2 = """
// Decision: M5-mutdeep-f2, step 1, the CLI tests' inputs (I3, R1).
// Approved by the person's answer on the CLI tests' build file, 2026-10-13.
tasks.withType<Test>().configureEach {
    inputs.dir(rootProject.layout.projectDirectory.dir("mutation")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(rootProject.layout.projectDirectory.dir("conformance/cases")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.files(tasks.named("installDist")).withPathSensitivity(PathSensitivity.RELATIVE)
    val privateDirectory = temporaryDir.resolve("achates")
    val privateStore = privateDirectory.resolve("store")
    val privateWork = privateDirectory.resolve("work")
    environment("ACHATES_CACHE", privateStore.absolutePath)
    doFirst {
        check(privateDirectory.deleteRecursively()) { "cannot empty $privateDirectory" }
        check(privateStore.mkdirs()) { "cannot make $privateStore" }
        check(privateWork.mkdirs()) { "cannot make $privateWork" }
    }
    environment.remove("ACHATES_CACHE_BELOW")
    workingDir(privateWork)
    inputs.dir(rootProject.layout.projectDirectory.dir("bin")).withPathSensitivity(PathSensitivity.RELATIVE)
}
""";
    static int match(byte[] bytes, byte[] needle, int from) {
        outer: for (int i = from; i <= bytes.length - needle.length; i++) {
            for (int j = 0; j < needle.length; j++) if (bytes[i + j] != needle[j]) continue outer;
            return i;
        }
        return -1;
    }
    public static List<String> check(Path listing, Path baseFile, Path branchFile) throws IOException {
        List<String> paths = Files.readAllLines(listing, StandardCharsets.UTF_8);
        byte[] base = Files.readAllBytes(baseFile), branch = Files.readAllBytes(branchFile);
        byte[] before = R0.getBytes(StandardCharsets.UTF_8), after = R2.getBytes(StandardCharsets.UTF_8);
        int at = match(base, before, 0);
        var expected = new ByteArrayOutputStream();
        if (at >= 0 && match(base, before, at + 1) < 0) {
            expected.write(base, 0, at); expected.write(after); expected.write(base, at + before.length, base.length - at - before.length);
        } else {
            int ready = match(base, after, 0);
            if (at >= 0 || ready < 0 || match(base, after, ready + 1) >= 0)
                throw new IOException("base build file must hold R0 exactly once, or no R0 and R2 exactly once; to the architect");
            expected.write(base);
        }
        if (!Arrays.equals(base, branch) && !paths.contains(BUILD)) throw new IOException("build files differ but the path is absent from the listing");
        List<String> refused = new ArrayList<>();
        for (String path : paths) {
            if (path.isEmpty()) continue;
            if (path.equals("STATUS.md") || path.equals(BUILD) || List.of("mutation/", "frontend/cli/src/", "docs/", "plan/", "tests/fixtures/review/")
                    .stream().anyMatch(path::startsWith)) continue;
            refused.add(path);
        }
        if (!Arrays.equals(expected.toByteArray(), branch)) refused.add(BUILD + ": not the declared change");
        return List.copyOf(refused);
    }
    public static void main(String[] args) {
        try {
            if (args.length != 3) throw new IOException("K(b) takes the git changed-path listing, base build file and B build file");
            List<String> refused = check(Path.of(args[0]), Path.of(args[1]), Path.of(args[2]));
            refused.forEach(path -> System.out.println("DIFF outside the paths B may change: " + path));
            System.out.println("K(b): " + refused.size() + " differences");
            if (!refused.isEmpty()) System.exit(1);
        } catch (Throwable e) { System.out.println("STOP: K(b): " + e); System.exit(2); }
    }
}
