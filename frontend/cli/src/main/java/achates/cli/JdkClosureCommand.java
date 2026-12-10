package achates.cli;

import achates.jdkclosure.ClosureListing;
import achates.jdkclosure.JdkImage;
import achates.jdkclosure.ListingCheck;
import achates.jdkclosure.ModelRoots;
import achates.fixture.Compilers;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.Callable;
import java.util.regex.Pattern;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/** E3's evidence renderer; it does not admit models or change the trusted pipeline. */
@Command(name = "jdk-closure", mixinStandardHelpOptions = true,
        description = "Renders 42 JDK and 7 Kotlin model candidates and Kotlin jar facts; --check compares bytes.")
public final class JdkClosureCommand implements Callable<Integer> {
    @Spec CommandSpec spec;
    @Option(names = "--check", description = "Compare a fresh render with --listing (exit 1 on mismatch).") boolean check;
    @Option(names = "--listing", defaultValue = "docs/jdk-model-closure.txt", description = "Committed listing to check.") Path listing;
    @Option(names = "--versions", defaultValue = "versions.toml", description = "JDK version and vendor pins.") Path versions;

    @Override public Integer call() {
        try {
            String pins = Files.readString(versions);
            verifyPin(pins);
            JdkImage image = JdkImage.withKotlin(Compilers.kotlinStdlib());
            verifyKotlinPin(pins, image.kotlinVersion());
            var roots = new java.util.ArrayList<>(ModelRoots.all());
            roots.addAll(ModelRoots.kotlin());
            byte[] fresh = new ClosureListing(image).render(roots);
            if (check) {
                int mismatch = ListingCheck.mismatch(listing, fresh);
                if (mismatch >= 0) {
                    spec.commandLine().getErr().println("achates jdk-closure: JDK_CLOSURE_MISMATCH: " + listing
                            + " differs at byte " + mismatch);
                    return 1;
                }
                spec.commandLine().getOut().println("jdk-closure: " + roots.size() + " roots (42 JDK, 7 Kotlin), fresh listing equals " + listing);
            } else {
                spec.commandLine().getOut().print(new String(fresh, StandardCharsets.UTF_8));
            }
            spec.commandLine().getOut().flush();
            return 0;
        } catch (IOException | IllegalArgumentException e) {
            spec.commandLine().getErr().println("achates jdk-closure: JDK_CLOSURE_UNRESOLVED: " + e.getMessage());
            return 2;
        }
    }

    static void verifyPin(String toml) throws IOException {
        var section = Pattern.compile("(?ms)^\\[java]\\s*$(.*?)(?=^\\[|\\z)").matcher(toml);
        if (!section.find()) throw new IOException("versions.toml has no [java] section");
        String java = section.group(1);
        var version = Pattern.compile("(?m)^jdk\\s*=\\s*\"([^\"]+)\"").matcher(java);
        var vendor = Pattern.compile("(?m)^vendor\\s*=\\s*\"([^\"]+)\"").matcher(java);
        if (!version.find() || !vendor.find()) throw new IOException("versions.toml has no JDK version/vendor pin");
        // Temurin's runtime appends the packaging marker "-LTS"; versions.toml pins version + build.
        if (!(Runtime.version().toString().equals(version.group(1))
                || Runtime.version().toString().equals(version.group(1) + "-LTS"))
                || !System.getProperty("java.vendor.version", System.getProperty("java.vendor")).contains(vendor.group(1))) {
            throw new IOException("running JDK differs from pinned " + vendor.group(1) + " " + version.group(1));
        }
    }

    static void verifyKotlinPin(String toml, String actual) throws IOException {
        var section = Pattern.compile("(?ms)^\\[kotlin]\\s*$(.*?)(?=^\\[|\\z)").matcher(toml);
        if (!section.find()) throw new IOException("versions.toml has no [kotlin] section");
        var version = Pattern.compile("(?m)^kotlinc\\s*=\\s*\"([^\"]+)\"").matcher(section.group(1));
        if (!version.find() || !version.group(1).equals(actual)) throw new IOException("Kotlin jar differs from pinned kotlinc version");
    }
}
