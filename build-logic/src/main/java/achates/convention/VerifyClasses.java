package achates.convention;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.stream.Stream;
import javax.inject.Inject;
import org.gradle.api.DefaultTask;
import org.gradle.api.GradleException;
import org.gradle.api.file.ConfigurableFileCollection;
import org.gradle.api.file.RegularFileProperty;
import org.gradle.api.tasks.InputFile;
import org.gradle.api.tasks.InputFiles;
import org.gradle.api.tasks.OutputFile;
import org.gradle.api.tasks.PathSensitive;
import org.gradle.api.tasks.PathSensitivity;
import org.gradle.api.tasks.TaskAction;
import org.gradle.process.ExecOperations;

/**
 * Refuses a build output that lacks classes its sources declare ({@code scripts/jar-complete.sh}; M3-T13d): the build fails instead of going on
 * with a jar that holds the inner classes of one file and nothing else (docs/notes/build-cache-incident.md).
 *
 * <p>It checks each of {@link #getClasses}, a directory of class files or a jar, against the Java files under {@link #getSources}. It is not
 * cacheable, so a result is never taken from a cache; it is up to date when the output and the sources are the same as at the last pass.
 */
public abstract class VerifyClasses extends DefaultTask {
    /** The class directories or the jar to check. */
    @InputFiles
    @PathSensitive(PathSensitivity.RELATIVE)
    public abstract ConfigurableFileCollection getClasses();

    /** The source directories the classes are made from. */
    @InputFiles
    @PathSensitive(PathSensitivity.RELATIVE)
    public abstract ConfigurableFileCollection getSources();

    @InputFile
    @PathSensitive(PathSensitivity.NONE)
    public abstract RegularFileProperty getScript();

    /** Written when the check passes. */
    @OutputFile
    public abstract RegularFileProperty getStamp();

    @Inject
    protected abstract ExecOperations getExec();

    @TaskAction
    public void verify() throws IOException {
        Files.deleteIfExists(getStamp().get().getAsFile().toPath());
        boolean anySource = false;
        for (File dir : getSources().getFiles()) {
            if (dir.isDirectory()) {
                try (Stream<Path> s = Files.walk(dir.toPath())) {
                    anySource |= s.anyMatch(p -> p.toString().endsWith(".java"));
                }
            }
        }
        if (anySource) {
            for (File target : getClasses().getFiles()) {
                var result = getExec().exec(spec -> {
                    spec.commandLine("bash", getScript().get().getAsFile().getPath(), target.getPath());
                    spec.args(getSources().getFiles().stream().map(File::getPath).sorted().toList());
                    spec.setIgnoreExitValue(true);
                });
                if (result.getExitValue() != 0) {
                    throw new GradleException(getPath() + ": " + target + " lacks classes that its sources declare (output above). A build output restored from a"
                            + " cache can be the cause: run the task again with --no-build-cache.");
                }
            }
        }
        Files.writeString(getStamp().get().getAsFile().toPath(), "ok\n");
    }
}
