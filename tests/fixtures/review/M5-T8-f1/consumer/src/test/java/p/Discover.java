package p;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;
import org.junit.platform.engine.discovery.DiscoverySelectors;
import org.junit.platform.launcher.LauncherDiscoveryRequest;
import org.junit.platform.launcher.TagFilter;
import org.junit.platform.launcher.TestIdentifier;
import org.junit.platform.launcher.TestPlan;
import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;
import org.junit.platform.launcher.core.LauncherFactory;

/**
 * F1 as a reviewer reads it: the JUnit Platform's own discovery, with one class selector per class file of the task's classes
 * directories (what Gradle's JUnitPlatformTestClassProcessor builds) and the task's tag filter. Prints every identifier of the
 * plan: type, unique id, legacy reporting name, display name, and the parent's unique id. The selection F1 asks for is the set
 * of entries a judge would take from this; what a judge can match against Gradle's XML is the question of the probes.
 */
public final class Discover {
    public static void main(String[] args) throws Exception {
        List<String> names = new ArrayList<>();
        for (String dir : args[0].split(File.pathSeparator)) {
            Path root = Path.of(dir);
            if (!Files.isDirectory(root)) continue;
            try (Stream<Path> s = Files.walk(root)) {
                s.filter(f -> f.toString().endsWith(".class")).sorted().forEach(f -> {
                    String rel = root.relativize(f).toString();
                    names.add(rel.substring(0, rel.length() - ".class".length()).replace(File.separatorChar, '.'));
                });
            }
        }
        var b = LauncherDiscoveryRequestBuilder.request();
        for (String n : names) b.selectors(DiscoverySelectors.selectClass(n));
        String tags = System.getProperty("tags", "deep");
        if (!tags.isEmpty()) b.filters(TagFilter.includeTags(tags));
        LauncherDiscoveryRequest req = b.build();
        TestPlan plan = LauncherFactory.create().discover(req);
        for (TestIdentifier root : plan.getRoots()) walk(plan, root, 0);
    }

    private static void walk(TestPlan plan, TestIdentifier id, int depth) {
        String type = id.isTest() ? (id.isContainer() ? "CONTAINER_AND_TEST" : "TEST") : "CONTAINER";
        System.out.println("  ".repeat(depth) + type + " | " + id.getLegacyReportingName() + " | " + id.getDisplayName()
                + " | " + id.getUniqueId() + " | tags=" + id.getTags());
        for (TestIdentifier c : plan.getChildren(id)) walk(plan, c, depth + 1);
    }
}
