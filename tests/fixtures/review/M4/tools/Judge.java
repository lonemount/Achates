package review;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The judge of the M4-R2 review set, in one JVM: for each fixture file of the set and each compiler it names, every method of the
 * fixture's class files (ASM, {@code <clinit>} and abstract methods left out) goes through the CLI's own {@code extract --closure} and
 * {@code check} ({@code achates.cli.Main.commandLine()}, what {@code bin/achates} runs), and the manifest is written as one line per
 * method: the verdict, the reason codes with their details and lines, the reads, the writes, the kind of the result, whether
 * {@code closed_world} is listed (which no header field can say) and the number of callees. The lines are compared byte for byte with
 * {@code expected/<Stem>.<compiler>.txt} (the reviewer's reading of docs/ownership.md for every method, the helpers and the compilers'
 * synthetic methods included), and each judged part of the fixture's header (verdict, reason codes) with the manifest's entry.
 *
 * <p>Usage: {@code Judge <built dir> <fixtures dir> <scratch dir> <expected dir> [--update] [--compilers c1,c2] [stems...]}.
 * Prints {@code ok}/{@code FAIL} lines; exits 1 on any FAIL.
 */
public final class Judge {
    private Judge() {}

    public static void main(String[] args) throws Exception {
        Path built = Path.of(args[0]);
        Path fixtures = Path.of(args[1]);
        Path scratch = Path.of(args[2]);
        Path expected = Path.of(args[3]);
        boolean update = false;
        List<String> compilers = List.of("javac", "ecj", "kotlinc");
        List<String> only = new ArrayList<>();
        for (int i = 4; i < args.length; i++) {
            if (args[i].equals("--update")) {
                update = true;
            } else if (args[i].equals("--compilers")) {
                compilers = List.of(args[++i].split(","));
            } else {
                only.add(args[i]);
            }
        }
        Files.createDirectories(scratch);
        int fails = 0;
        int judged = 0;
        List<Path> files = new ArrayList<>();
        try (var s = Files.list(fixtures)) {
            s.filter(p -> p.toString().endsWith(".java") || p.toString().endsWith(".kt")).sorted().forEach(files::add);
        }
        for (Path f : files) {
            String name = f.getFileName().toString();
            String stem = name.substring(0, name.lastIndexOf('.'));
            if (!only.isEmpty() && !only.contains(stem)) {
                continue;
            }
            Header h = Header.read(f);
            for (String c : h.compilers) {
                if (!compilers.contains(c)) {
                    continue;
                }
                Path classes = built.resolve(c).resolve("review").resolve("M4").resolve(stem);
                if (!Files.isDirectory(classes)) {
                    System.out.println("FAIL " + stem + " [" + c + "]: no class files under " + classes);
                    fails++;
                    continue;
                }
                List<String> ids = ids(classes);
                Path ir = scratch.resolve(stem + "." + c + ".ir.json");
                Path mf = scratch.resolve(stem + "." + c + ".manifest.json");
                List<String> cmd = new ArrayList<>(List.of("extract", "--closure", "--compiler", c, "--classpath", classes.toString(), "--out", ir.toString()));
                ids.forEach(id -> cmd.add("--entry=" + id));
                String log = cli(cmd);
                if (!log.endsWith("exit 0\n")) {
                    System.out.println("FAIL " + stem + " [" + c + "]: extract: " + log.strip().replace('\n', ' '));
                    fails++;
                    continue;
                }
                log = cli(List.of("check", ir.toString(), "--out", mf.toString()));
                if (!log.endsWith("exit 0\n")) {
                    System.out.println("FAIL " + stem + " [" + c + "]: check: " + log.strip().replace('\n', ' '));
                    fails++;
                    continue;
                }
                Map<String, String> entries = Manifest.lines(Files.readString(mf));
                StringBuilder sb = new StringBuilder();
                entries.values().forEach(l -> sb.append(l).append('\n'));
                Path pin = expected.resolve(stem + "." + c + ".txt");
                if (update) {
                    Files.createDirectories(expected);
                    Files.writeString(pin, sb.toString());
                }
                String want = Files.exists(pin) ? Files.readString(pin) : null;
                if (want == null) {
                    System.out.println("FAIL " + stem + " [" + c + "]: no pin " + pin);
                    fails++;
                } else if (!want.equals(sb.toString())) {
                    System.out.println("FAIL " + stem + " [" + c + "]: the manifest differs from " + pin.getFileName() + ":");
                    diff(want, sb.toString());
                    fails++;
                } else {
                    System.out.println("ok   " + stem + " [" + c + "]: " + entries.size() + " methods as pinned");
                }
                // The header's parts against the manifest.
                String primary = ids.stream().anyMatch(id -> id.startsWith("review." + stem + "#")) ? stem : stem + "Kt";
                for (Header.Part p : h.parts) {
                    String id = "review." + (p.selector.contains("#") ? p.selector : primary + "#" + p.selector);
                    String line = entries.get(id);
                    judged++;
                    if (line == null) {
                        System.out.println("FAIL " + stem + " [" + c + "]: the part " + p.selector + " names no method of the manifest (" + id + ")");
                        fails++;
                        continue;
                    }
                    String status = line.startsWith("ACCEPT") ? "ACCEPT" : "REJECT";
                    if (!status.equals(p.verdict)) {
                        System.out.println("FAIL " + stem + " [" + c + "]: " + id + ": the header says " + p.verdict + ", the manifest " + line);
                        fails++;
                        continue;
                    }
                    if (status.equals("REJECT")) {
                        TreeSet<String> codes = new TreeSet<>();
                        for (String r : line.substring(line.indexOf("  ", 8) + 2).split(", ")) {
                            codes.add(r.replaceAll("[:@].*$", ""));
                        }
                        if (!codes.equals(p.reasons)) {
                            System.out.println("FAIL " + stem + " [" + c + "]: " + id + ": the header says " + p.reasons + ", the manifest " + codes);
                            fails++;
                        }
                    }
                }
            }
        }
        System.out.println("judge: " + judged + " header parts, " + fails + " failures");
        System.exit(fails == 0 ? 0 : 1);
    }

    private static void diff(String want, String got) {
        TreeSet<String> w = new TreeSet<>(List.of(want.split("\n")));
        TreeSet<String> g = new TreeSet<>(List.of(got.split("\n")));
        for (String l : w) {
            if (!g.contains(l)) {
                System.out.println("   - " + l);
            }
        }
        for (String l : g) {
            if (!w.contains(l)) {
                System.out.println("   + " + l);
            }
        }
    }

    private static String cli(List<String> cmd) {
        StringWriter out = new StringWriter();
        int code;
        try (PrintWriter w = new PrintWriter(out)) {
            picocli.CommandLine cl = achates.cli.Main.commandLine();
            cl.setOut(w);
            cl.setErr(w);
            try {
                code = cl.execute(cmd.toArray(new String[0]));
            } catch (RuntimeException e) {
                e.printStackTrace(w);
                code = 99;
            }
        }
        return out + "exit " + code + "\n";
    }

    /** Every method of the class files under {@code dir}, as ids, sorted: {@code <clinit>} and abstract methods left out. */
    static List<String> ids(Path dir) throws Exception {
        TreeSet<String> out = new TreeSet<>();
        try (var s = Files.walk(dir)) {
            for (Path p : (Iterable<Path>) s.filter(f -> f.toString().endsWith(".class")).sorted()::iterator) {
                new ClassReader(Files.readAllBytes(p)).accept(new ClassVisitor(Opcodes.ASM9) {
                    String cls;

                    @Override
                    public void visit(int v, int acc, String name, String sig, String sup, String[] itf) {
                        cls = name.replace('/', '.');
                    }

                    @Override
                    public MethodVisitor visitMethod(int acc, String name, String desc, String sig, String[] ex) {
                        if (!name.equals("<clinit>") && (acc & Opcodes.ACC_ABSTRACT) == 0) {
                            out.add(cls + "#" + name + desc);
                        }
                        return null;
                    }
                }, 0);
            }
        }
        return new ArrayList<>(out);
    }

    /** The header of a fixture: its compilers and its method parts with verdict and reason codes (the file part's as the default). */
    record Header(List<String> compilers, List<Part> parts) {
        record Part(String selector, String verdict, TreeSet<String> reasons) {}

        static Header read(Path f) throws Exception {
            List<String> compilers = List.of();
            String fileVerdict = null;
            TreeSet<String> fileReasons = new TreeSet<>();
            List<Part> parts = new ArrayList<>();
            String sel = null;
            String verdict = null;
            TreeSet<String> reasons = null;
            for (String line : Files.readAllLines(f, StandardCharsets.UTF_8)) {
                if (!line.startsWith("//")) {
                    break;
                }
                if (!line.startsWith("// ") || !line.contains(":")) {
                    continue;
                }
                String key = line.substring(3, line.indexOf(':')).strip();
                String value = line.substring(line.indexOf(':') + 1).strip();
                switch (key) {
                    case "compilers" -> compilers = List.of(value.split(",\\s*"));
                    case "method" -> {
                        if (sel != null) {
                            parts.add(new Part(sel, verdict != null ? verdict : fileVerdict, reasons != null ? reasons : fileReasons));
                        }
                        sel = value;
                        verdict = null;
                        reasons = null;
                    }
                    case "verdict" -> {
                        if (sel == null) {
                            fileVerdict = value;
                        } else {
                            verdict = value;
                        }
                    }
                    case "reason" -> {
                        TreeSet<String> rs = new TreeSet<>();
                        for (String r : value.split(",\\s*")) {
                            rs.add(r.replaceAll(":.*$", ""));
                        }
                        if (sel == null) {
                            fileReasons = rs;
                        } else {
                            reasons = rs;
                        }
                    }
                    default -> { }
                }
            }
            if (sel != null) {
                parts.add(new Part(sel, verdict != null ? verdict : fileVerdict, reasons != null ? reasons : fileReasons));
            }
            return new Header(compilers, parts);
        }
    }

    /** The manifest's entries as lines, by id, in the order of the ids' bytes. */
    static final class Manifest {
        static Map<String, String> lines(String json) {
            Map<String, String> out = new TreeMap<>();
            // The manifest is written expanded, one entry member per line (docs/ownership.md section 8, "Form"): read it line by line.
            Map<String, String> e = null;
            List<String> reasons = null;
            for (String raw : json.split("\n")) {
                String l = raw.strip();
                if (l.equals("{") && e == null && !raw.startsWith("{")) {
                    e = new LinkedHashMap<>();
                    reasons = new ArrayList<>();
                } else if (e != null && (l.equals("}") || l.equals("},"))) {
                    if (raw.startsWith("    }")) {
                        out.put(unq(e.get("id")), line(e, reasons));
                        e = null;
                    }
                } else if (e != null && l.startsWith("\"")) {
                    String k = l.substring(1, l.indexOf('"', 1));
                    String v = l.substring(l.indexOf(':') + 1).strip();
                    if (v.endsWith(",")) {
                        v = v.substring(0, v.length() - 1);
                    }
                    e.put(k, v);
                } else if (e != null && l.startsWith("{\"code\"")) {
                    reasons.add(l.endsWith(",") ? l.substring(0, l.length() - 1) : l);
                }
            }
            return out;
        }

        private static String line(Map<String, String> e, List<String> reasons) {
            String id = unq(e.get("id"));
            if (e.get("status").equals("\"ACCEPTED\"")) {
                String assumes = e.get("assumes");
                String cw = assumes.contains("\"closed_world\"") ? "cw" : "-";
                int callees = e.get("callees").equals("[]") ? 0 : e.get("callees").split(",").length;
                String ret = e.get("returns").replaceAll(".*\"kind\":\"([a-z]+)\".*", "$1");
                return "ACCEPT  " + id + "  reads=" + e.get("reads") + " writes=" + e.get("writes") + " ret=" + ret + " " + cw + " callees=" + callees;
            }
            StringBuilder sb = new StringBuilder("REJECT  " + id + "  ");
            String sep = "";
            for (String r : reasons) {
                String code = r.replaceAll(".*\"code\":\"([A-Z_]+)\".*", "$1");
                String detail = r.contains("\"detail\"") ? ":" + unq(r.replaceAll(".*\"detail\":(\"(?:[^\"\\\\]|\\\\.)*\").*", "$1")) : "";
                String line = r.contains("\"line\"") ? "@" + r.replaceAll(".*\"line\":([0-9]+).*", "$1") : "";
                sb.append(sep).append(code).append(detail).append(line);
                sep = ", ";
            }
            return sb.toString();
        }

        private static String unq(String s) {
            return s.substring(1, s.length() - 1).replace("\\\"", "\"").replace("\\\\", "\\");
        }
    }
}
