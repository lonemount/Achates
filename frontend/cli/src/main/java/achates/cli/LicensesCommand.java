package achates.cli;

import achates.license.JarLicenses;
import achates.license.LicenseMatcher;
import achates.license.PublicLicenses;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/**
 * {@code achates licenses}: the license rules of {@code docs/promise/licenses.md} (M4-T8a; {@code docs/licenses.md}).
 *
 * <p>{@code match FILE...} says which listed license each file's text is, by the SPDX License List Matching Guidelines at the pinned version, or that the
 * matcher does not decide (exit 1). {@code check} is the gate's check of {@code tests/fixtures/public/<set>/<OrigClass>/}: a license file that the matcher
 * decides, and a {@code SOURCE.md} that names the same licenses, which are on the allowlist (exit 1 when one does not). {@code jar JAR...} applies rules 1 to 4
 * to each released jar of an M7 library (M7-T1b; {@code docs/licenses.md} section 4.1).
 */
@Command(
        name = "licenses",
        mixinStandardHelpOptions = true,
        description = "The license rules of docs/promise/licenses.md: the matcher and the check of the public fixtures.")
public final class LicensesCommand implements Runnable {
    @Spec CommandSpec spec;

    @Override
    public void run() {
        spec.commandLine().usage(spec.commandLine().getOut());
    }

    @Command(name = "match", mixinStandardHelpOptions = true, description = "Which listed license each file's text is (exit 1 when the matcher does not decide one).")
    public static final class Match implements Callable<Integer> {
        @Spec CommandSpec spec;

        @Parameters(arity = "1..*", paramLabel = "FILE", description = "License files.")
        List<Path> files;

        @Override
        public Integer call() {
            PrintWriter out = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            LicenseMatcher matcher = LicenseMatcher.pinned();
            int exit = 0;
            for (Path f : files) {
                String text;
                try {
                    text = decode(Files.readAllBytes(f));
                } catch (IOException e) {
                    err.println("achates licenses: cannot read " + f + ": " + e.getMessage());
                    return 2;
                }
                if (text == null) {
                    out.println(f + ": unclear: not valid UTF-8");
                    exit = Math.max(exit, 1);
                    continue;
                }
                switch (matcher.decide(text)) {
                    case LicenseMatcher.Listed l -> out.println(f + ": " + l.id());
                    case LicenseMatcher.Unclear u -> {
                        out.println(f + ": unclear: " + u.reason());
                        exit = Math.max(exit, 1);
                    }
                }
            }
            return exit;
        }

        private static String decode(byte[] bytes) {
            try {
                return StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT)
                        .decode(ByteBuffer.wrap(bytes)).toString();
            } catch (CharacterCodingException e) {
                return null;
            }
        }
    }

    @Command(name = "check", mixinStandardHelpOptions = true, description = "The gate's check of tests/fixtures/public/<set>/<OrigClass>/ (exit 1 when one fails).")
    public static final class Check implements Callable<Integer> {
        @Spec CommandSpec spec;

        @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
        Path root;

        @Override
        public Integer call() {
            PrintWriter out = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
            List<PublicLicenses.Entry> entries;
            try {
                entries = PublicLicenses.check(repo);
            } catch (IOException e) {
                err.println("achates licenses: " + e.getMessage());
                return 2;
            }
            int bad = 0;
            for (PublicLicenses.Entry e : entries) {
                if (e.ok()) {
                    out.println("ok   " + e.dir() + " (" + String.join(", ", e.ids()) + ")");
                } else {
                    bad++;
                    for (String m : e.errors()) {
                        out.println("FAIL " + e.dir() + ": " + m);
                    }
                }
            }
            if (entries.isEmpty()) {
                out.println("licenses: no public fixtures, nothing to check");
                return 0;
            }
            out.println("licenses: " + entries.size() + " program(s), " + bad + " failing");
            return bad == 0 ? 0 : 1;
        }
    }

    @Command(name = "jar", mixinStandardHelpOptions = true,
            description = "Rules 1 to 4 of docs/promise/licenses.md section 2 on each jar: the license files that cover its class files, each through the matcher, and its"
                    + " texts of rule 3 through their reviewed readings (exit 1 when a jar is refused, with the deciding file and the rule; 2 when one cannot be read).")
    public static final class Jar implements Callable<Integer> {
        /** The reasons printed for one jar; the rest are counted. */
        private static final int SHOWN = 20;

        @Spec CommandSpec spec;

        @Parameters(arity = "1..*", paramLabel = "JAR", description = "Released jars of M7 libraries.")
        List<Path> jars;

        @Override
        public Integer call() {
            PrintWriter out = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            LicenseMatcher matcher = LicenseMatcher.pinned();
            int exit = 0;
            for (Path jar : jars) {
                JarLicenses.Result r;
                try {
                    r = JarLicenses.check(jar, matcher);
                } catch (IOException e) {
                    err.println("achates licenses: cannot read " + jar + ": " + e.getMessage());
                    exit = 2;
                    continue;
                }
                if (r.clear()) {
                    out.println(jar + ": clear: " + String.join(" AND ", r.ids()) + " (" + r.classFiles() + " class files; license files: "
                            + String.join(", ", r.licenseFiles()) + "; rule 3 read: " + (r.read().isEmpty() ? "nothing" : String.join(", ", r.read())) + ")");
                    continue;
                }
                exit = Math.max(exit, 1);
                int shown = Math.min(SHOWN, r.reasons().size());
                for (JarLicenses.Reason reason : r.reasons().subList(0, shown)) {
                    out.println(jar + ": refused: " + reason);
                }
                if (r.reasons().size() > shown) {
                    out.println(jar + ": refused: and " + (r.reasons().size() - shown) + " more");
                }
            }
            return exit;
        }
    }
}
