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
 * R1 (the reviewer's round-2 stand-in, with the second redesign's two corrections: every root is listed, so an empty plan's
 * engine root is a root and never an entry; and the number of class files read is written). One class selector per class file of the task's classes directories, the task's tag and
 * engine filters, on the task's class path; every identifier with no children ("leaf", the engine root of an empty plan
 * included, marked "root"), by unique id. Every discovery issue is printed with its severity; any issue exits 1 unless
 * -Dissues=critical, which only stops on what JUnit itself makes critical (the narrower reading).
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
        TestPlan plan = LauncherFactory.create().discover(b.build());   // round-3 scratch: the count of class files read is written too
        for (String i : issues) System.err.println("issue\t" + i);
        try (PrintWriter w = new PrintWriter(Files.newBufferedWriter(Path.of(a[0]), StandardCharsets.UTF_8))) {
            w.println("classes\t" + names.size());
            for (TestIdentifier r : plan.getRoots()) walk(plan, r, w, true);
            for (String i : issues) w.println("issue\t" + i);
        }
        if (!issues.isEmpty() && !"critical".equals(System.getProperty("issues"))) System.exit(1);
    }
    private static List<String> list(String s) {
        return s.isEmpty() ? List.of() : Arrays.asList(s.split(","));
    }
    private static void walk(TestPlan plan, TestIdentifier id, PrintWriter w, boolean root) {
        var kids = plan.getChildren(id);   // round-3 scratch: every root is listed; a leaf is an identifier below a root with no children
        if (root) w.println("root\t" + (id.isTest() ? "TEST" : "CONTAINER") + "\t" + id.getUniqueId());
        else if (kids.isEmpty()) w.println("leaf\t" + (id.isTest() ? "TEST" : "CONTAINER") + "\t" + id.getUniqueId());
        for (TestIdentifier c : kids) walk(plan, c, w, false);
    }
}
