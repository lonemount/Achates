import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

class Compare {
    record Row(Map<String,String> methods, Set<String> initializes, Set<String> clones, String verdict) {}
    static String[] splitId(String line) { return line.split(": ", 2); }
    static String verdict(String s) {
        if (s.startsWith("in G") || s.equals("in-G")) return "in-G";
        if (s.contains("named native") || s.equals("System.arraycopy")) return "System.arraycopy";
        var m = Pattern.compile("instruction[= ](\\d+).*new (\\S+)").matcher(s);
        if (m.find()) return "outside-G instruction=" + m.group(1) + " new " + m.group(2);
        throw new IllegalArgumentException(s);
    }
    static Map<String,Row> listing(Path file) throws Exception {
        List<String> lines = Files.readAllLines(file);
        Map<String,String> roots = new TreeMap<>();
        Map<String,Row> rows = new TreeMap<>();
        for (String line : lines) if (line.startsWith("root ")) {
            String[] p = line.split(" "); roots.put(p[1], p[2]);
            rows.put(p[2], new Row(new TreeMap<>(), new TreeSet<>(), new TreeSet<>(), ""));
        }
        for (String line : lines) {
            String[] p = line.split(" ", 4);
            if (p.length < 3 || !roots.containsKey(p[1])) continue;
            String id = roots.get(p[1]); Row row = rows.get(id);
            switch (p[0]) {
                case "method" -> row.methods.put(p[2], verdict(p[3]));
                case "initialize" -> row.initializes.add(p[2]);
                case "clone" -> row.clones.add(p[3].substring(p[3].indexOf(' ') + 1).split("#")[0]);
                case "verdict" -> rows.put(id, new Row(row.methods, row.initializes, row.clones, p[2]));
            }
        }
        return rows;
    }
    static void addClasses(Set<String> target, String csv) {
        if (!csv.isEmpty()) target.addAll(Arrays.asList(csv.split(", ")));
    }
    static Map<String,Row> raw(Path file) throws Exception {
        Map<String,Row> rows = new TreeMap<>(); String root = null;
        for (String line : Files.readAllLines(file)) {
            if (line.startsWith("== ")) {
                root = line.substring(3);
                if (!root.startsWith("java/")) root = null;
                else rows.put(root, new Row(new TreeMap<>(), new TreeSet<>(), new TreeSet<>(), ""));
            } else if (root != null && line.startsWith("  G: ")) {
                Row row = rows.get(root); String text = line.substring(5);
                if (text.startsWith("java/")) {
                    String[] parts = splitId(text);
                    row.methods.put(parts[0], verdict(parts[1]));
                } else {
                    String status = text.startsWith("ADMITTED") ? "admitted" : "blocked";
                    var init = Pattern.compile("; initializes \\[(.*?)\\], after their superclasses \\[(.*?)\\]").matcher(text);
                    if (!init.find()) throw new AssertionError(line);
                    addClasses(row.initializes, init.group(1)); addClasses(row.initializes, init.group(2));
                    var clone = Pattern.compile("; clones \\[(.*?)\\];").matcher(text);
                    if (!clone.find()) throw new AssertionError(line);
                    addClasses(row.clones, clone.group(1));
                    rows.put(root, new Row(row.methods, row.initializes, row.clones, status));
                }
            }
        }
        return rows;
    }
    static Map<String,Map<String,String>> asm(Path file) throws Exception {
        Map<String,Map<String,String>> rows = new TreeMap<>(); String root = null;
        for (String line : Files.readAllLines(file)) {
            if (line.startsWith("== ")) {
                root = splitId(line.substring(3))[0];
                rows.put(root, new TreeMap<>());
            } else if (root != null) {
                Map<String,String> methods = rows.get(root);
                if (line.startsWith("  in G: ")) methods.put(line.substring(8).split(" ")[0], "in-G");
                if (line.startsWith("  native (named) ")) methods.put(line.substring(17), "System.arraycopy");
                if (line.startsWith("  outside G: ")) {
                    String[] parts = splitId(line.substring(13));
                    String id = parts[0].split(" at instruction ")[0];
                    methods.put(id, verdict(parts[0] + ": " + parts[1]));
                }
            }
        }
        return rows;
    }
    public static void main(String[] args) throws Exception {
        var current = listing(Path.of(args[0])); var independent = raw(Path.of(args[1]));
        if (current.size() != 35 || !current.equals(independent)) {
            for (var e : current.entrySet()) if (!e.getValue().equals(independent.get(e.getKey()))) {
                System.err.println(e.getKey() + "\nlisting " + e.getValue() + "\nraw " + independent.get(e.getKey()));
            }
            throw new AssertionError("raw comparison differs");
        }
        var measured = asm(Path.of(args[2]));
        for (var e : current.entrySet()) if (!e.getValue().methods.equals(measured.get(e.getKey()))) {
            throw new AssertionError(e.getKey() + "\nlisting " + e.getValue().methods + "\nasm " + measured.get(e.getKey()));
        }
        System.out.println("35/35 roots agree with raw Probe2a: methods, method verdicts/first outside instruction, clones, initialization classes, row verdicts");
        System.out.println("35/35 roots agree with architect GClosure: methods and method verdicts/first outside instruction");
    }
}
