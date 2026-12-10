package achates.cli;

import achates.diff.Unit;
import achates.verify.LakeRoute;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/**
 * A stand-in for the product's {@code achates.cli.LeanBuild}, for the probe of M4-T11a only: as the product's, and when the system property
 * {@code probe.leancargs} is set, the package's lakefile gets {@code moreLeancArgs} with those flags (blank-separated) before {@code lake build}.
 * Lake runs through {@link LakeRoute} (M8-T5y; decision "M8-T5b", round 11): the call of {@code scripts/lake.sh} of the checkout that holds {@code leanDir}.
 */
final class LeanBuild {
    private LeanBuild() {}

    private static final Set<Path> LIBRARIES = new HashSet<>();

    static Path exe(Path pkg) {
        return pkg.resolve(".lake/build/bin/main");
    }

    static void library(Path leanDir) throws IOException, InterruptedException {
        synchronized (LIBRARIES) {
            if (LIBRARIES.contains(leanDir)) {
                return;
            }
            lake(leanDir, leanDir, "build", "AchatesExec");
            LIBRARIES.add(leanDir);
        }
    }

    static Unit.Prepared prepare(Path pkg, Path leanDir) throws IOException, InterruptedException {
        library(leanDir);
        String flags = System.getProperty("probe.leancargs", "");
        if (!flags.isBlank()) {
            Path lakefile = pkg.resolve("lakefile.toml");
            String text = Files.readString(lakefile);
            StringBuilder list = new StringBuilder();
            for (String f : flags.trim().split("\\s+")) {
                list.append(list.length() == 0 ? "" : ", ").append('"').append(f).append('"');
            }
            Files.writeString(lakefile, "moreLeancArgs = [" + list + "]\n" + text);
        }
        lake(leanDir, pkg, "build");
        Path exe = exe(pkg);
        Process p = new ProcessBuilder(exe.toString(), "--list").redirectErrorStream(true).start();
        String listed = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (p.waitFor() != 0) {
            throw new IOException(exe + " --list failed: " + listed.strip());
        }
        return new Unit.Prepared(exe, new HashSet<>(Arrays.asList(listed.split("\n"))));
    }

    private static void lake(Path leanDir, Path dir, String... args) throws IOException, InterruptedException {
        Process p = new ProcessBuilder(LakeRoute.command(LakeRoute.rootOf(leanDir), dir, args)).directory(dir.toFile()).redirectErrorStream(true).start();
        String log = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (p.waitFor() != 0) {
            String tail = log.length() > 3000 ? "..." + log.substring(log.length() - 3000) : log;
            throw new IOException("`lake " + String.join(" ", args) + "` failed in " + dir + ":\n" + tail.strip());
        }
    }
}
