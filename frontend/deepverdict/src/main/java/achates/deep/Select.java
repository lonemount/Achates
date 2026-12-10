package achates.deep;

import java.io.File;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Stream;
import org.junit.platform.engine.DiscoveryIssue;
import org.junit.platform.engine.UniqueId;
import org.junit.platform.engine.discovery.DiscoverySelectors;
import org.junit.platform.launcher.EngineFilter;
import org.junit.platform.launcher.LauncherDiscoveryListener;
import org.junit.platform.launcher.TagFilter;
import org.junit.platform.launcher.TestIdentifier;
import org.junit.platform.launcher.TestPlan;
import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;
import org.junit.platform.launcher.core.LauncherFactory;

/**
 * R1: discover on the task's classes, class path, engine filters and tag filters. Roots are never entries;
 * every other leaf is an entry. Every discovery issue, including warnings, fails the task.
 * args: <out file> <classes dirs> <include tags> <exclude tags> <include engines> <exclude engines> (lists comma-separated)
 */
public final class Select {
    public static void main(String[] a) throws Exception {
        List<String> names = new ArrayList<>();
        for (String dir : a[1].split(File.pathSeparator)) {
            Path root = Path.of(dir);
            if (!Files.isDirectory(root)) continue;
            try (Stream<Path> s = Files.walk(root)) {
                s.filter(f -> f.toString().endsWith(".class")).sorted().forEach(f -> {
                    String rel = root.relativize(f).toString();
                    names.add(rel.substring(0, rel.length() - 6).replace(File.separatorChar, '.'));
                });
            }
        }
        var b = LauncherDiscoveryRequestBuilder.request();
        for (String n : names) b.selectors(DiscoverySelectors.selectClass(n));
        if (!list(a[2]).isEmpty()) b.filters(TagFilter.includeTags(list(a[2])));
        if (!list(a[3]).isEmpty()) b.filters(TagFilter.excludeTags(list(a[3])));
        if (!list(a[4]).isEmpty()) b.filters(EngineFilter.includeEngines(list(a[4])));
        if (!list(a[5]).isEmpty()) b.filters(EngineFilter.excludeEngines(list(a[5])));
        List<String> issues = new ArrayList<>();
        b.listeners(new LauncherDiscoveryListener() {
            @Override public void issueEncountered(UniqueId engine, DiscoveryIssue issue) {
                issues.add(issue.severity() + "\t" + issue.message().replace('\n', ' '));
            }
        });
        TestPlan plan = LauncherFactory.create().discover(b.build());
        for (String i : issues) System.err.println("issue\t" + i);
        try (PrintWriter w = new PrintWriter(Files.newBufferedWriter(Path.of(a[0]), StandardCharsets.UTF_8))) {
            w.println("classes\t" + names.size());
            for (TestIdentifier r : plan.getRoots().stream().sorted(java.util.Comparator.comparing(TestIdentifier::getUniqueId)).toList()) walk(plan, r, w, true);
            for (String i : issues) w.println("issue\t" + i);
            if (w.checkError()) throw new java.io.IOException("Failed to write selection: " + a[0]);
        }
        if (!issues.isEmpty()) System.exit(1);
    }
    private static List<String> list(String s) {
        return s.isEmpty() ? List.of() : Arrays.asList(s.split(","));
    }
    private static void walk(TestPlan plan, TestIdentifier id, PrintWriter w, boolean root) {
        var kids = plan.getChildren(id);
        if (id.isTest() && id.isContainer()) throw new IllegalStateException("DEEP_UNSUPPORTED_KIND: " + id.getUniqueId());
        if (root) w.println("root\t" + (id.isTest() ? "TEST" : "CONTAINER") + "\t" + id.getUniqueId());
        else if (kids.isEmpty()) w.println("leaf\t" + (id.isTest() ? "TEST" : "CONTAINER") + "\t" + id.getUniqueId());
        for (TestIdentifier c : kids.stream().sorted(java.util.Comparator.comparing(TestIdentifier::getUniqueId)).toList()) walk(plan, c, w, false);
    }
}
