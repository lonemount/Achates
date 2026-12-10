package achates.convention;

import java.io.File;
import java.util.List;
import javax.inject.Inject;
import org.gradle.api.DefaultTask;
import org.gradle.api.file.ConfigurableFileCollection;
import org.gradle.api.file.RegularFileProperty;
import org.gradle.api.provider.ListProperty;
import org.gradle.api.provider.Property;
import org.gradle.api.tasks.CacheableTask;
import org.gradle.api.tasks.Classpath;
import org.gradle.api.tasks.Input;
import org.gradle.api.tasks.InputFile;
import org.gradle.api.tasks.OutputFile;
import org.gradle.api.tasks.PathSensitive;
import org.gradle.api.tasks.PathSensitivity;
import org.gradle.api.tasks.TaskAction;
import org.gradle.process.ExecOperations;

/** A separate JVM discovers the leaves using the deep test task's class path and platform filters. */
@CacheableTask
public abstract class DeepSelection extends DefaultTask {
    @Classpath public abstract ConfigurableFileCollection getTestClasses();
    @Classpath public abstract ConfigurableFileCollection getTestClasspath();
    @Input public abstract ListProperty<String> getIncludeTags();
    @Input public abstract ListProperty<String> getExcludeTags();
    @Input public abstract ListProperty<String> getIncludeEngines();
    @Input public abstract ListProperty<String> getExcludeEngines();
    @Input public abstract Property<String> getJavaRuntime();
    @Input public abstract Property<String> getJavaVm();
    @Input public abstract Property<String> getJavaVendor();
    @InputFile @PathSensitive(PathSensitivity.NONE) public abstract RegularFileProperty getJavaExecutable();
    @OutputFile public abstract RegularFileProperty getSelection();
    @Inject protected abstract ExecOperations getExecOperations();

    @TaskAction public void discover() {
        File output = getSelection().get().getAsFile();
        if (!output.getParentFile().isDirectory() && !output.getParentFile().mkdirs()) {
            throw new IllegalStateException("Cannot create selection directory: " + output.getParent());
        }
        getExecOperations().exec(exec -> {
            exec.setExecutable(getJavaExecutable().get().getAsFile());
            exec.args("-XX:+UseSerialGC", "-XX:-UsePerfData", "-cp", getTestClasspath().getAsPath(),
                    "achates.deep.Select", output.getAbsolutePath(), getTestClasses().getAsPath(),
                    String.join(",", getIncludeTags().get()), String.join(",", getExcludeTags().get()),
                    String.join(",", getIncludeEngines().get()), String.join(",", getExcludeEngines().get()));
        }).assertNormalExitValue();
    }
}
