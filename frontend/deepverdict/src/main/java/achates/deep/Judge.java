package achates.deep;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** R4: a verdict outside the worker; no display names, XML or pooled results. Also runnable with Java 21 source launch. */
public final class Judge {
    private int entries;
    private int files;
    private int tests;
    private String first;
    private final Set<String> workers = new HashSet<>();
    private static final String WORKER = "org.gradle.api.internal.tasks.testing.junitplatform.";
    private record End(String kind, String status) { }
    private record Selection(int classes, Map<String, String> roots, Map<String, String> leaves) { }

    private void red(String rule, Path module, String id) {
        if (first == null) first = "(" + rule + ") " + module + ": " + id;
    }
    private static boolean below(String id, String parent) {
        return id.equals(parent) || id.startsWith(parent + "/");
    }
    private static String id(String value) {
        // UniqueId.toString() escapes brackets in values. Compare complete segments, never a display/legacy name.
        if (!value.matches("\\[[^:\\[\\]/]+:[^\\[\\]]*\\](?:/\\[[^:\\[\\]/]+:[^\\[\\]]*\\])*")) {
            throw new IllegalArgumentException("invalid unique id: " + value);
        }
        return value;
    }
    private static String kind(String value) {
        if (!value.equals("TEST") && !value.equals("CONTAINER")) throw new IllegalArgumentException("invalid kind: " + value);
        return value;
    }
    private static List<String> lines(Path file) throws IOException {
        String text = Files.readString(file, StandardCharsets.UTF_8);
        if (!text.endsWith("\n")) throw new IllegalArgumentException("cut final line in " + file);
        return text.lines().toList();
    }
    private static Selection selection(Path module) throws IOException {
        Integer classes = null;
        Map<String, String> roots = new LinkedHashMap<>(), leaves = new LinkedHashMap<>();
        for (String line : lines(module.resolve("build/deep-selection.tsv"))) {
            String[] p = line.split("\t", -1);
            if (p.length == 2 && p[0].equals("classes") && classes == null) {
                classes = Integer.valueOf(p[1]);
                if (classes < 0) throw new IllegalArgumentException("negative class count");
            } else if (p.length == 3 && (p[0].equals("root") || p[0].equals("leaf"))) {
                String key = id(p[2]);
                if (roots.containsKey(key) || leaves.containsKey(key)) throw new IllegalArgumentException("duplicate selection id: " + key);
                (p[0].equals("root") ? roots : leaves).put(key, kind(p[1]));
            } else throw new IllegalArgumentException("selection issue or invalid line: " + line);
        }
        if (classes == null) throw new IllegalArgumentException("missing class count");
        for (String leaf : leaves.keySet()) {
            if (roots.keySet().stream().filter(r -> below(leaf, r)).count() != 1
                    || leaves.keySet().stream().anyMatch(e -> !leaf.equals(e) && below(leaf, e))) {
                throw new IllegalArgumentException("selection leaves/roots overlap or lack a root: " + leaf);
            }
        }
        return new Selection(classes, roots, leaves);
    }
    private void module(Path module) {
        Selection s;
        try { s = selection(module); }
        catch (IOException | IllegalArgumentException e) { red("b", module, e.getMessage()); return; }
        entries += s.leaves.size();
        Set<String> covered = new HashSet<>();
        List<Path> records;
        try {
            Path dir = module.resolve("build/deep-record");
            if (!Files.exists(dir)) records = List.of();
            else try (var stream = Files.list(dir)) { records = stream.sorted().toList(); }
        } catch (IOException e) { red("c", module, e.getMessage()); return; }
        if (records.isEmpty() && s.classes != 0) red("c", module, "no worker record");
        for (Path file : records) {
            files++;
            try { record(module, file, s, covered); }
            catch (IOException | IllegalArgumentException | java.time.DateTimeException e) { red("c", module, file.getFileName() + ": " + e.getMessage()); }
        }
        for (String entry : s.leaves.keySet()) if (!covered.contains(entry)) red("f", module, "entry incomplete in one file: " + entry);
    }
    private void record(Path module, Path file, Selection s, Set<String> covered) throws IOException {
        List<String> lines = lines(file);
        if (lines.size() < 2) throw new IllegalArgumentException("no complete plan");
        String[] header = lines.getFirst().split("\t", -1);
        if (header.length != 5 || !header[0].equals("plan") || !header[1].equals("started")
                || !header[2].matches("[1-9][0-9]*") || !header[4].startsWith(WORKER)) {
            throw new IllegalArgumentException("invalid plan start");
        }
        Instant.parse(header[3]);
        if (!workers.add(header[2] + "\t" + header[3])) red("c", module, "second file from worker JVM: " + header[2] + " " + header[3]);
        if (!lines.getLast().equals("plan\tfinished")) throw new IllegalArgumentException("no plan end");
        Set<String> opened = new HashSet<>();
        Map<String, End> ends = new LinkedHashMap<>();
        Map<String, String> kinds = new HashMap<>();
        for (String line : lines.subList(1, lines.size() - 1)) {
            String[] p = line.split("\t", -1);
            if (p.length != 4) throw new IllegalArgumentException("invalid event: " + line);
            String key = id(p[3]), k = kind(p[1]);
            boolean start = p[0].equals("started") || p[0].equals("registered");
            boolean finish = p[0].equals("finished"), skip = p[0].equals("skipped");
            if (!(start && p[2].equals("-") || finish && Set.of("SUCCESSFUL", "FAILED", "ABORTED").contains(p[2])
                    || skip && p[2].equals("SKIPPED"))) throw new IllegalArgumentException("invalid event/status: " + line);
            String previous = kinds.putIfAbsent(key, k);
            if (previous != null && !previous.equals(k) || s.leaves.containsKey(key) && !s.leaves.get(key).equals(k)
                    || s.roots.containsKey(key) && !s.roots.get(key).equals(k)) red("c", module, "identifier kind changed: " + key);
            if (start) {
                opened.add(key);
                if (ends.containsKey(key)) red("c", module, "event after identifier end: " + key);
            } else {
                if (ends.putIfAbsent(key, new End(k, p[2])) != null) red("c", module, "two ends: " + key);
                if (!finish || !p[2].equals("SUCCESSFUL")) red("d", module, p[0] + " " + p[2] + " " + key);
            }
            long mine = s.leaves.keySet().stream().filter(e -> below(key, e)).count();
            boolean above = s.leaves.keySet().stream().anyMatch(e -> !e.equals(key) && below(e, key));
            if (mine > 1 || k.equals("TEST") && mine != 1
                    || k.equals("CONTAINER") && mine == 0 && !above && !s.roots.containsKey(key)) {
                red("e", module, "identifier outside selection: " + key);
            }
        }
        for (String key : opened) if (!ends.containsKey(key)) red("c", module, "started/registered without end: " + key);
        List<String> passed = ends.entrySet().stream().filter(e -> e.getValue().equals(new End("TEST", "SUCCESSFUL")))
                .map(Map.Entry::getKey).toList();
        tests += passed.size();
        for (var end : ends.entrySet()) {
            String key = end.getKey();
            if (end.getValue().kind.equals("CONTAINER") && s.leaves.keySet().stream().anyMatch(e -> below(key, e))
                    && passed.stream().noneMatch(t -> below(t, key))) red("g", module, "container ran no test: " + key);
        }
        for (String entry : s.leaves.keySet()) {
            boolean complete = ends.containsKey(entry) && passed.stream().anyMatch(t -> below(t, entry));
            String ancestor = entry;
            while (ancestor.contains("]/")) {
                ancestor = ancestor.substring(0, ancestor.lastIndexOf("]/" ) + 1);
                complete &= ends.containsKey(ancestor);
            }
            if (complete) covered.add(entry);
        }
    }
    public static int judge(int exit, List<Path> modules) {
        Judge judge = new Judge();
        if (exit != 0) judge.first = "(a) Gradle exited " + exit;
        for (Path module : modules) judge.module(module);
        if (judge.entries == 0 && judge.first == null) judge.first = "(h) empty selection union";
        System.out.println("deep verdict: modules=" + modules.size() + " entries=" + judge.entries + " files=" + judge.files
                + " passing-tests=" + judge.tests + " exit=" + exit + " -> " + (judge.first == null ? "ok" : "RED " + judge.first));
        return judge.first == null ? 0 : 1;
    }
    public static void main(String[] args) throws IOException {
        if (args.length == 1 && args[0].equals("--self-test")) { selfTest(); return; }
        if (args.length < 3 || !args[0].equals("--exit")) throw new IllegalArgumentException("usage: Judge --exit <Gradle exit> <module dirs>... | --self-test");
        System.exit(judge(Integer.parseInt(args[1]), java.util.Arrays.stream(args).skip(2).map(Path::of).toList()));
    }
    private static void selfTest() throws IOException {
        Path scratch = Files.createTempDirectory("deep-judge-");
        String root = "[engine:junit-jupiter]", cls = root + "/[class:p.C]", leaf = cls + "/[test-factory:f()]";
        String test = leaf + "/[dynamic-test:#1]", empty = leaf + "/[dynamic-container:#2]";
        String sel = "classes\t1\nroot\tCONTAINER\t" + root + "\nleaf\tCONTAINER\t" + leaf + "\n";
        String header = "plan\tstarted\t42\t2026-10-10T00:00:00Z\t" + WORKER + "Worker\n";
        String body = event("started", "CONTAINER", "-", root) + event("started", "CONTAINER", "-", cls)
                + event("started", "CONTAINER", "-", leaf) + event("registered", "TEST", "-", test)
                + event("started", "TEST", "-", test) + event("finished", "TEST", "SUCCESSFUL", test)
                + event("finished", "CONTAINER", "SUCCESSFUL", leaf) + event("finished", "CONTAINER", "SUCCESSFUL", cls)
                + event("finished", "CONTAINER", "SUCCESSFUL", root);
        String green = header + body + "plan\tfinished\n";
        int checks = 0;
        try {
            checks += probe(scratch, "green", sel, List.of(green), 0, true);
            checks += probe(scratch, "exit", sel, List.of(green), 1, false);
            checks += probe(scratch, "no-file", sel, List.of(), 0, false);
            checks += probe(scratch, "cut-plan", sel, List.of(header + body), 0, false);
            checks += probe(scratch, "cut-line", sel, List.of(green.substring(0, green.length() - 1)), 0, false);
            checks += probe(scratch, "missing-entry-end", sel, List.of(green.replace(event("finished", "CONTAINER", "SUCCESSFUL", leaf), "")), 0, false);
            checks += probe(scratch, "missing-ancestor-end", sel, List.of(green.replace(event("finished", "CONTAINER", "SUCCESSFUL", cls), "")), 0, false);
            checks += probe(scratch, "duplicate-end", sel, List.of(green.replace("plan\tfinished", event("finished", "TEST", "SUCCESSFUL", test) + "plan\tfinished")), 0, false);
            checks += probe(scratch, "second-worker-file", sel, List.of(green, green), 0, false);
            for (String status : List.of("FAILED", "ABORTED")) checks += probe(scratch, status, sel, List.of(green.replace(event("finished", "TEST", "SUCCESSFUL", test), event("finished", "TEST", status, test))), 0, false);
            checks += probe(scratch, "skip", sel, List.of(green.replace(event("finished", "TEST", "SUCCESSFUL", test), event("skipped", "TEST", "SKIPPED", test))), 0, false);
            checks += probe(scratch, "unreported", sel, List.of(green.replace(event("finished", "TEST", "SUCCESSFUL", test), "")), 0, false);
            checks += probe(scratch, "empty-container", sel, List.of(green.replace(event("finished", "CONTAINER", "SUCCESSFUL", leaf), event("finished", "CONTAINER", "SUCCESSFUL", empty) + event("finished", "CONTAINER", "SUCCESSFUL", leaf))), 0, false);
            checks += probe(scratch, "wrong-id", sel, List.of(green.replace("[test-factory:f()]", "[test-factory:g()]")), 0, false);
            checks += probe(scratch, "issue", sel + "issue\tWARNING\tbad method\n", List.of(green), 0, false);
            checks += probe(scratch, "duplicate-leaf", sel + "leaf\tCONTAINER\t" + leaf + "\n", List.of(green), 0, false);
            checks += probe(scratch, "empty-alone", "classes\t0\n", List.of(), 0, false);
            checks += probe(scratch, "bad-event", sel, List.of(green.replace("started\tCONTAINER", "bogus\tCONTAINER")), 0, false);
            checks += probe(scratch, "bad-id", sel.replace(leaf, "broken"), List.of(green), 0, false);
            checks += probe(scratch, "unsupported-kind", sel.replace("leaf\tCONTAINER", "leaf\tCONTAINER_AND_TEST"), List.of(green), 0, false);
            Path a = scratch.resolve("green"), b = scratch.resolve("no-file"), e = scratch.resolve("empty-alone");
            if (judge(0, List.of(a, b)) != 1) throw new IllegalStateException("pooled modules accepted");
            if (judge(0, List.of(a, e)) != 0) throw new IllegalStateException("empty companion rejected");
            checks += 2;
            System.out.println("deep judge self-test: " + checks + " checks passed");
        } finally {
            try (var stream = Files.walk(scratch)) {
                for (Path p : stream.sorted(java.util.Comparator.reverseOrder()).toList()) Files.delete(p);
            }
        }
    }
    private static String event(String event, String kind, String status, String id) { return event + "\t" + kind + "\t" + status + "\t" + id + "\n"; }
    private static int probe(Path scratch, String name, String selection, List<String> records, int exit, boolean pass) throws IOException {
        Path module = scratch.resolve(name), dir = module.resolve("build/deep-record");
        Files.createDirectories(dir);
        Files.writeString(module.resolve("build/deep-selection.tsv"), selection);
        for (int i = 0; i < records.size(); i++) Files.writeString(dir.resolve(i + ".tsv"), records.get(i));
        if ((judge(exit, List.of(module)) == 0) != pass) throw new IllegalStateException("wrong verdict for " + name);
        return 1;
    }
}
