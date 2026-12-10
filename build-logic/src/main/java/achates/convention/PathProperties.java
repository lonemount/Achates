package achates.convention;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.gradle.api.tasks.Internal;
import org.gradle.process.CommandLineArgumentProvider;

/**
 * System properties that carry a location (the spec, a directory of fixtures, {@code lean/}) to a test JVM.
 *
 * <p>{@code Test.systemProperty} makes its value an input of the task, so a path under the checkout, which is absolute, gives every checkout its own
 * cache key: a worktree at another path would never find a test result in the shared build cache and would run the tests for real (M2-budget4:
 * 150 to 380 s). Here the arguments are not an input. What the tests read at those paths is declared on the task by content and relative path
 * ({@code inputs.dir(...).withPathSensitivity(PathSensitivity.RELATIVE)}), which is what decides whether a result may be reused.
 */
public final class PathProperties implements CommandLineArgumentProvider {
    private final Map<String, String> properties;

    public PathProperties(Map<String, String> properties) {
        this.properties = new LinkedHashMap<>(properties);
    }

    @Internal
    public Map<String, String> getProperties() {
        return properties;
    }

    @Override
    public Iterable<String> asArguments() {
        List<String> args = new ArrayList<>();
        properties.forEach((name, value) -> args.add("-D" + name + "=" + value));
        return args;
    }
}
