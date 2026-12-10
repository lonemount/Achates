package achates.cli;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.util.Properties;
import picocli.CommandLine.Command;
import picocli.CommandLine.IVersionProvider;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Spec;

/** The root command. CommandIndex generates its registration metadata at build time. */
@Command(
        name = "achates",
        mixinStandardHelpOptions = true,
        versionProvider = AchatesCommand.Version.class,
        description = "Turns a supported subset of JVM bytecode into Lean models.")
public final class AchatesCommand implements Runnable {
    @Spec CommandSpec spec;

    @Override
    public void run() {
        spec.commandLine().usage(spec.commandLine().getOut());
    }

    /** Prints {@code achates <project version>}. */
    public static final class Version implements IVersionProvider {
        @Override
        public String[] getVersion() {
            return new String[] {"achates " + projectVersion()};
        }
    }

    static String projectVersion() {
        Properties p = new Properties();
        try (InputStream in = AchatesCommand.class.getResourceAsStream("/achates-version.properties")) {
            if (in == null) {
                throw new IllegalStateException("achates-version.properties missing from the jar");
            }
            p.load(in);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
        return p.getProperty("version");
    }
}
