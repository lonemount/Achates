package achates.convention;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.util.Comparator;
import java.util.List;
import org.gradle.api.Action;
import org.gradle.api.GradleException;
import org.gradle.api.JavaVersion;
import org.gradle.api.Plugin;
import org.gradle.api.Project;
import org.gradle.api.Task;
import org.gradle.api.artifacts.VersionCatalog;
import org.gradle.api.artifacts.VersionCatalogsExtension;
import org.gradle.api.plugins.JavaPluginExtension;
import org.gradle.api.tasks.SourceSetContainer;
import org.gradle.api.tasks.compile.JavaCompile;
import org.gradle.api.tasks.testing.Test;
import org.gradle.api.tasks.testing.junitplatform.JUnitPlatformOptions;
import org.gradle.api.tasks.testing.logging.TestExceptionFormat;

/**
 * Convention plugin for every Achates Gradle module (PLAN §5, D0).
 *
 * <p>Tests: {@code test} runs tests tagged neither {@code deep} nor {@code gate}, including untagged tests.
 * Unless {@code -Pachates.t0=true}, it also depends on {@code gateTest}, which runs the non-deep {@code gate} tests.
 * The ordinary test task has identical inputs in T0 and the gate, so the gate's cached result warms a fresh T0.
 * {@code deepTest} runs the tests tagged {@code deep}.
 * {@code check} and {@code build} do not run {@code deepTest}; {@code make deep} does.
 *
 * <p>{@code -Pachates.solo=defer} makes {@code test} and {@code gateTest} leave out the tests tagged {@code solo} (they start a child JVM
 * and wait a fixed time for it); {@code -Pachates.solo=only} makes them run those tests and no others. The gate passes {@code defer} to its
 * pool build and {@code only} to a step of its own that runs alone after the pool (C2-T1f). Without the property, nothing changes.
 */
public class JavaModulePlugin implements Plugin<Project> {
    @Override
    public void apply(Project project) {
        if (JavaVersion.current().compareTo(JavaVersion.VERSION_21) < 0) {
            throw new IllegalStateException("Achates needs Java 21, found " + JavaVersion.current()
                    + "; no toolchain is downloaded (versions.toml [java])");
        }
        project.getPluginManager().apply("java-library");

        VersionCatalog libs = project.getExtensions().getByType(VersionCatalogsExtension.class).named("libs");
        project.getDependencies().add("testImplementation",
                project.getDependencies().platform(libs.findLibrary("junit-bom").orElseThrow()));
        project.getDependencies().add("testImplementation", libs.findLibrary("junit-jupiter").orElseThrow());
        project.getDependencies().add("testRuntimeOnly", libs.findLibrary("junit-platform-launcher").orElseThrow());

        project.getTasks().withType(JavaCompile.class).configureEach(compile -> {
            compile.getOptions().getRelease().set(21);
            compile.getOptions().setEncoding("UTF-8");
            compile.getOptions().getCompilerArgs().addAll(List.of("-Xlint:all", "-Werror"));
        });

        // The child-JVM tests (tag `solo`, C2-T1f): -Pachates.solo=defer leaves them out of `test` and `gateTest`, and -Pachates.solo=only runs
        // nothing else, so the gate runs them in a step of their own after its pool (scripts/gate.sh). Without the property, nothing changes.
        String solo = project.getProviders().gradleProperty("achates.solo").getOrElse("");
        if (!List.of("", "defer", "only").contains(solo)) {
            throw new GradleException("-Pachates.solo is defer or only, not '" + solo + "'");
        }
        SourceSetContainer sourceSets = project.getExtensions().getByType(JavaPluginExtension.class).getSourceSets();
        var gateTest = project.getTasks().register("gateTest", Test.class, test -> {
            test.setDescription("Runs the non-deep tests tagged `gate` (normal test and build).");
            test.setGroup("verification");
            test.setTestClassesDirs(sourceSets.getByName("test").getOutput().getClassesDirs());
            test.setClasspath(sourceSets.getByName("test").getRuntimeClasspath());
            test.useJUnitPlatform(options -> {
                options.includeTags(solo.equals("only") ? "gate & solo" : "gate");
                options.excludeTags("deep");
                if (solo.equals("defer")) options.excludeTags("solo");
            });
        });
        boolean t0 = project.getProviders().gradleProperty("achates.t0").map(Boolean::parseBoolean).getOrElse(false);
        project.getTasks().named("test", Test.class).configure(test -> {
            test.useJUnitPlatform(options -> {
                options.excludeTags("deep", "gate");
                if (solo.equals("defer")) options.excludeTags("solo");
                if (solo.equals("only")) options.includeTags("solo");
            });
            if (!t0) {
                test.dependsOn(gateTest);
            }
        });

        var recorder = project.getConfigurations().create("deepRecorder");
        recorder.setCanBeConsumed(false);
        var recordDir = project.getLayout().getBuildDirectory().dir("deep-record");
        var deepTask = project.getTasks().register("deepTest", Test.class, deepTest -> {
            // The recorder module has no test sources. Its own main output already supplies the selector;
            // do not create a dependency from its jar back to itself.
            if (!project.getPath().equals(":frontend:deepverdict")) {
                project.getDependencies().add("deepRecorder", project.getDependencies().project(
                        java.util.Map.of("path", ":frontend:deepverdict")));
            }
            deepTest.setDescription("Runs the tests tagged `deep` (make deep).");
            deepTest.setGroup("verification");
            deepTest.setTestClassesDirs(sourceSets.getByName("test").getOutput().getClassesDirs());
            deepTest.setClasspath(sourceSets.getByName("test").getRuntimeClasspath().plus(recorder));
            deepTest.useJUnitPlatform(options -> options.includeTags("deep"));
            // A harness setting uses the environment, outside the tool JVM's closed argument list (L38.4).
            // Test.environment is not an input, so this checkout's absolute path stays out of the cache key.
            deepTest.environment("ACHATES_DEEP_RECORD", recordDir.get().getAsFile().getAbsolutePath());
            // Test outputs are not cleared before a direct execution. Without this action an earlier worker's
            // record joins this execution's output snapshot and can later be restored from the build cache.
            deepTest.doFirst("remove records from other deepTest executions",
                    new CleanDeepRecord());
            // The named input makes cache entries written before the execution-only contract unreachable even
            // if Gradle's implementation snapshot of this convention plugin changes independently.
            deepTest.getInputs().property("achates.deepRecord.contract", "execution-only-v1");
            deepTest.getOutputs().dir(recordDir).withPropertyName("deepRecord");
        });
        var selection = project.getTasks().register("deepSelection", DeepSelection.class, task -> {
            task.setGroup("verification");
            task.getSelection().set(project.getLayout().getBuildDirectory().file("deep-selection.tsv"));
        });
        deepTask.configure(t -> t.dependsOn(selection));
        project.afterEvaluate(p -> selection.configure(task -> {
            Test test = deepTask.get();
            JUnitPlatformOptions options = (JUnitPlatformOptions) test.getOptions();
            task.getTestClasses().from(test.getTestClassesDirs());
            task.getTestClasspath().from(test.getClasspath());
            task.getIncludeTags().set(List.copyOf(options.getIncludeTags()));
            task.getExcludeTags().set(List.copyOf(options.getExcludeTags()));
            task.getIncludeEngines().set(List.copyOf(options.getIncludeEngines()));
            task.getExcludeEngines().set(List.copyOf(options.getExcludeEngines()));
            task.getJavaExecutable().set(test.getJavaLauncher().map(l -> l.getExecutablePath()));
            task.getJavaRuntime().set(test.getJavaLauncher().map(l -> l.getMetadata().getJavaRuntimeVersion()));
            task.getJavaVm().set(test.getJavaLauncher().map(l -> l.getMetadata().getJvmVersion()));
            task.getJavaVendor().set(test.getJavaLauncher().map(l -> l.getMetadata().getVendor()));
        }));

        registerVerification(project, sourceSets);

        if (List.of(":frontend:cli", ":frontend:conformance", ":frontend:emit").contains(project.getPath())) {
            // These tests start Lake through scripts/lake.sh (the one route, M8-T5s), which finds lake on PATH and checks the
            // checkout first. elan resolves environment and directory overrides before lean-toolchain, so the pin alone cannot
            // identify the Lean they run. ProviderFactory.exec keeps the resolved output tracked under configuration caching
            // too. The exit value is ignored and the text is standard output then standard error, as `2>&1` gave it: a
            // refusal of the route (or a missing Lake) is the property's text, and the tests that start Lake refuse through
            // the same route. bash reads the script, so a script without its mode bit is a text too, not a configuration error.
            var lakeVersion = project.getProviders().exec(spec -> {
                spec.setWorkingDir(project.getRootProject().file("lean"));
                spec.commandLine("bash", project.getRootProject().file("scripts/lake.sh").getAbsolutePath(),
                        "--root", project.getRootProject().getProjectDir().getAbsolutePath(), "--version");
                spec.setIgnoreExitValue(true);
            });
            var leanVersion = lakeVersion.getStandardOutput().getAsText()
                    .zip(lakeVersion.getStandardError().getAsText(), (out, err) -> out + err);
            project.getTasks().withType(Test.class).configureEach(test ->
                    test.getInputs().property("achates.lean.version", leanVersion));
        }

        project.getTasks().withType(Test.class).configureEach(test -> {
            // Gradle's launcher input records only the language version and toolchain selection. Our tests compare with
            // the actual JVM, so a different patch/build or vendor must not reuse an earlier JVM's pass.
            test.getInputs().property("achates.java.runtime", test.getJavaLauncher()
                    .map(launcher -> launcher.getMetadata().getJavaRuntimeVersion()));
            test.getInputs().property("achates.java.vm", test.getJavaLauncher()
                    .map(launcher -> launcher.getMetadata().getJvmVersion()));
            test.getInputs().property("achates.java.vendor", test.getJavaLauncher()
                    .map(launcher -> launcher.getMetadata().getVendor()));
            if (project.getPath().equals(":frontend:ir")) {
                // Test.environment is @Internal. A missing variable is distinct from every supplied value, including
                // an empty/invalid value: the fuzz test parses the supplied text and can fail before running any edits.
                for (String name : List.of("ACHATES_FUZZ_N", "ACHATES_FUZZ_SEED")) {
                    test.getInputs().property(name, project.getProviders().environmentVariable(name)
                            .map(value -> "set:" + value).orElse("unset"));
                }
            }
            test.getTestLogging().events("failed");
            test.getTestLogging().setExceptionFormat(TestExceptionFormat.FULL);
            // Short test JVMs use C1 alone to save startup CPU in T0 and the gate (M2-budget3).
            // Deep workers live for much longer: keep the default tiered compiler and its larger code cache
            // (M5-T8; docs/notes/m5-t8-codecache.md). The collector and heap settings stay the same.
            if (!test.getName().equals("deepTest")) {
                test.jvmArgs("-XX:TieredStopAtLevel=1");
            }
            test.jvmArgs("-XX:+UseSerialGC", "-XX:-UsePerfData");
        });
    }

    private static final class CleanDeepRecord implements Action<Task> {
        @Override
        public void execute(Task task) {
            Object configured = ((Test) task).getEnvironment().get("ACHATES_DEEP_RECORD");
            if (!(configured instanceof String directory)) {
                throw new GradleException("deepTest has no ACHATES_DEEP_RECORD directory");
            }
            Path root = Path.of(directory);
            if (!Files.exists(root, LinkOption.NOFOLLOW_LINKS)) {
                return;
            }
            try (var paths = Files.walk(root)) {
                for (Path path : paths.sorted(Comparator.reverseOrder()).toList()) {
                    Files.delete(path);
                }
            } catch (IOException e) {
                throw new GradleException("cannot clear deepTest records in " + root, e);
            }
        }
    }

    /**
     * A module's classes and its jar are checked against its sources before anything uses them ({@link VerifyClasses}): the jar is not made from an
     * incomplete output, a test does not run on one, and a jar that is incomplete fails the build.
     */
    private static void registerVerification(Project project, SourceSetContainer sourceSets) {
        File script = project.getRootProject().file("scripts/jar-complete.sh");
        var main = sourceSets.getByName("main");
        var test = sourceSets.getByName("test");
        var verifyMain = project.getTasks().register("verifyMainClasses", VerifyClasses.class, t -> {
            t.setDescription("Fails when the main classes lack a class that a source declares.");
            t.setGroup("verification");
            t.getClasses().from(main.getOutput().getClassesDirs());
            t.getSources().from(main.getJava().getSourceDirectories());
            t.getScript().set(script);
            t.getStamp().set(project.getLayout().getBuildDirectory().file("tmp/verify/main.ok"));
        });
        var verifyTest = project.getTasks().register("verifyTestClasses", VerifyClasses.class, t -> {
            t.setDescription("Fails when the test classes lack a class that a test source declares.");
            t.setGroup("verification");
            t.getClasses().from(test.getOutput().getClassesDirs());
            t.getSources().from(test.getJava().getSourceDirectories());
            t.getScript().set(script);
            t.getStamp().set(project.getLayout().getBuildDirectory().file("tmp/verify/test.ok"));
        });
        var jar = project.getTasks().named("jar", org.gradle.api.tasks.bundling.Jar.class);
        var verifyJar = project.getTasks().register("verifyJar", VerifyClasses.class, t -> {
            t.setDescription("Fails when the jar lacks a class that a main source declares.");
            t.setGroup("verification");
            t.getClasses().from(jar.flatMap(org.gradle.api.tasks.bundling.AbstractArchiveTask::getArchiveFile));
            t.getSources().from(main.getJava().getSourceDirectories());
            t.getScript().set(script);
            t.getStamp().set(project.getLayout().getBuildDirectory().file("tmp/verify/jar.ok"));
        });
        jar.configure(j -> {
            j.dependsOn(verifyMain);
            j.finalizedBy(verifyJar);
        });
        project.getTasks().withType(Test.class).configureEach(t -> t.dependsOn(verifyMain, verifyTest));
    }
}
