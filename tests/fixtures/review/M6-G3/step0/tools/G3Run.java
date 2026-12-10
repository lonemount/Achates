package achates.cli;

import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.structure.StructureFailure;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import picocli.CommandLine;

/**
 * M6-G3 step 0 (reviewer): SF2's judge as the note describes it, over G3Gen's cases. For each case: the in-process `achates extract`
 * through Main.commandLine() with its execution-exception handler wrapped (SF2), the reading of SF3 and SF4 as the note writes them,
 * and, beside it, how GoldenIr.unit reads the same class path today (Lifting.document, the fixture readers' path, with --closure).
 * Usage: G3Run <cases dir> <scratch dir> [case...]
 */
public final class G3Run {
    record Obs(int exit, List<String> out, List<String> err, Throwable recorded, Throwable escaped, boolean wrote, long micros) {}

    static Obs extract(Path cp, List<String> entries, Path scratch) {
        Path p = scratch.resolve("x").resolve("y.json");
        List<String> args = new ArrayList<>(List.of("extract", "--classpath", cp.toString(), "--compiler", "assembler", "--closure"));
        for (String e : entries) { args.add("--entry"); args.add(e); }
        args.add("--out"); args.add(p.toString());
        CommandLine cl = Main.commandLine();
        StringWriter out = new StringWriter(), err = new StringWriter();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        CommandLine.IExecutionExceptionHandler h = cl.getExecutionExceptionHandler();
        Throwable[] rec = new Throwable[1];
        cl.setExecutionExceptionHandler((ex, cmd, parsed) -> { rec[0] = ex; return h.handleExecutionException(ex, cmd, parsed); });
        int exit = -1;
        Throwable escaped = null;
        long t = System.nanoTime();
        try {
            exit = cl.execute(args.toArray(String[]::new));
        } catch (Throwable x) {
            escaped = x;
        }
        long micros = (System.nanoTime() - t) / 1000;
        boolean wrote = Files.exists(p.getParent());
        return new Obs(exit, lines(out.toString()), lines(err.toString()), rec[0], escaped, wrote, micros);
    }

    static List<String> lines(String s) {
        if (s.isEmpty()) return List.of();
        return Arrays.asList(s.split("\n", -1)).subList(0, s.endsWith("\n") ? s.split("\n", -1).length - 1 : s.split("\n", -1).length);
    }

    /** SF3 then SF4, as the note writes them (the recorded throwable read as GoldenIr.unit reads it). */
    static String judge(Obs o, String cls, String rule, List<String> entries) {
        Throwable t = o.recorded() != null ? o.recorded() : o.escaped();
        if (t != null) {
            try {
                PipelineFailures.root(t);
            } catch (Throwable stop) {
                return "SF4(1) MACHINE-STOP " + t.getClass().getName();
            }
            if (PipelineFailures.isInternal(t)) return "SF4(2) internal-failure";
            String payload = t instanceof RuntimeException r ? PipelineFailures.internal(r) : t.getClass().getName();
            Throwable c = t.getCause();
            String unwrapped = c != null && PipelineFailures.isInternal(c) ? " [cause isInternal: today's unit says internal-failure]" : "";
            return "SF4(2) internal-error: " + payload + unwrapped + " [PartFailures.status=" + PartFailures.status(new achates.fixture.FixtureError("x/y", 1, "internal-error", "assembler: " + payload)) + "]";
        }
        List<String> subjects = new ArrayList<>();
        subjects.add(cls);
        for (String e : entries) if (e.startsWith(cls + "#")) subjects.add(e);
        boolean five = false;
        if (o.err().size() == 1) {
            for (String s : subjects) {
                String head = "achates extract: " + s + ": the class file cannot be read: " + rule + ": ";
                if (o.err().get(0).startsWith(head) && o.err().get(0).length() > head.length()) five = true;
            }
        }
        boolean pass = o.exit() == 2 && !o.wrote() && o.out().isEmpty() && five;
        return pass ? "SF3 PASS" : "SF4(3) stop-mismatch";
    }

    /** How the fixture readers read this class path today (GoldenIr.unit over Lifting.document with the closure). */
    static String today(Path cp, List<String> entries) {
        try {
            Ir.Document doc = Lifting.document(ClassPath.of(List.of(cp)), entries, Ir.Compiler.assembler, true);
            long refused = doc.methods().stream().filter(m -> m instanceof Ir.Refused).count();
            return "document (" + doc.methods().size() + " method(s), " + refused + " refused)";
        } catch (EntryException | LiftFailure | StructureFailure | IOException e) {
            try { PipelineFailures.root(e); } catch (Throwable stop) { return "MACHINE-STOP"; }
            String m = e.getMessage() == null ? "" : e.getMessage().replaceAll("[\\r\\n\\u0085\\u2028\\u2029]", " ");
            return (e instanceof EntryException ? "ir-extract-failed(entry)" : PipelineFailures.isInternal(e) ? "internal-failure" : "ir-extract-failed") + ": " + clip(m);
        } catch (RuntimeException e) {
            return "internal-error: " + clip(PipelineFailures.internal(e));
        }
    }

    static String clip(String s) { return s.length() > 170 ? s.substring(0, 170) + "..." : s; }

    public static void main(String[] args) throws Exception {
        Path cases = Path.of(args[0]);
        Path scratch = Path.of(args[1]);
        List<String> only = Arrays.asList(args).subList(2, args.length);
        List<Path> dirs;
        try (Stream<Path> s = Files.list(cases)) { dirs = s.filter(Files::isDirectory).sorted().toList(); }
        int n = 0;
        for (Path d : dirs) {
            String name = d.getFileName().toString();
            if (!only.isEmpty() && only.stream().noneMatch(name::startsWith)) continue;
            Map<String, String> kv = new LinkedHashMap<>();
            for (String line : Files.readAllLines(d.resolve("case.txt"))) { int i = line.indexOf('='); kv.put(line.substring(0, i), line.substring(i + 1)); }
            List<String> entries = List.of(kv.get("entries").split(","));
            Obs o = extract(d.resolve("cp"), entries, scratch.resolve(name + "-" + (n++)));
            String verdict = kv.get("kind").equals("stop") ? judge(o, kv.get("cls"), kv.get("rule"), entries) : (o.exit() == 0 ? "verdict-kind: document" : "verdict-kind: exit " + o.exit());
            String err1 = o.err().isEmpty() ? "-" : clip(o.err().get(0).replace('\r', ' ').replace('\u0085', ' ').replace(' ', ' ').replace(' ', ' '));
            System.out.printf("%-48s | %-24s | exit %d, %s, out %d, err %d line(s) | %s | rec %s | %d us%n    err: %s%n    today: %s%n",
                    name, verdict.length() > 24 && !verdict.startsWith("SF4(2)") ? verdict : verdict.startsWith("SF4(2)") ? "SF4(2)" : verdict,
                    o.exit(), o.wrote() ? "WROTE" : "nothing written", o.out().size(), o.err().size(), kv.get("kind"),
                    o.recorded() == null ? (o.escaped() == null ? "-" : "ESCAPED " + o.escaped()) : o.recorded().getClass().getName(), o.micros(), err1, today(d.resolve("cp"), entries));
            if (verdict.startsWith("SF4(2)")) System.out.println("    sf4: " + verdict);
        }
    }
}
