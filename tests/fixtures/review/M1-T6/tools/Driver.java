import achates.emit.EmitException;
import achates.emit.Emitted;
import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * The reviewer's driver for M1-T6 (not a fixture: no marker). One case is a directory with
 * <ul>
 *   <li>{@code doc.ir.json}: a valid IR document;
 *   <li>{@code expect}: {@code build} (the emitter must accept it, the package must build with no warning and every
 *       call must answer as listed), {@code refuse-ok} (an {@code EmitException} is also fine: the emitter may refuse a
 *       document it cannot write safely, but it must never write it wrongly), or {@code refuse} (it must refuse);
 *   <li>{@code calls.tsv}: {@code <method id> TAB <args json> TAB ok <value json> | throw}, the outcome the JVM gives;
 *   <li>{@code protocol} (optional): {@code <method id> TAB <args json>} of one call that returns; the executable's
 *       edges are then exercised with it (docs/naming.md "The registry protocol").
 * </ul>
 * Usage: {@code Driver <case dir> <lean dir> <work dir>}. Exit 0 when the case passes; the reasons go to stdout.
 */
public final class Driver {
    static final String V = "{\"v\":\"achates-value/0.1\",";
    static final String ARITH = V + "\"throw\":\"java.lang.ArithmeticException\"}";
    static int failures = 0;
    static String name;

    public static void main(String[] args) throws Exception {
        Path caseDir = Path.of(args[0]).toAbsolutePath();
        Path leanDir = Path.of(args[1]).toAbsolutePath();
        Path work = Path.of(args[2]).toAbsolutePath();
        name = caseDir.getFileName().toString();
        String expect = Files.readString(caseDir.resolve("expect")).trim();
        byte[] bytes = Files.readAllBytes(caseDir.resolve("doc.ir.json"));
        Ir.Document doc;
        try {
            doc = IrReader.read(bytes);
        } catch (IrException e) {
            fail("the case document is not valid (a fault of the fixture): " + e.getMessage());
            System.exit(1);
            return;
        }
        Emitted em;
        try {
            em = LeanEmitter.emit(doc);
        } catch (EmitException e) {
            if (expect.equals("build")) {
                fail("refused, but the document must be emitted: " + e.getMessage());
            } else {
                ok("refused (allowed): " + e.getMessage().replace('\n', ' '));
            }
            System.exit(failures == 0 ? 0 : 1);
            return;
        }
        if (expect.equals("refuse")) {
            fail("emitted, but the document must be refused: functions " + em.methods());
            System.exit(1);
            return;
        }
        textChecks(em);
        if (!build(em, leanDir, work)) {
            System.exit(1);
            return;
        }
        Path exe = work.resolve(".lake/build/bin/main");
        // --list is the lifted ids in document order.
        List<String> ids = new ArrayList<>();
        for (Emitted.Method m : em.methods()) {
            ids.add(m.id());
        }
        Proc list = run(List.of(exe.toString(), "--list"), work, "", 60);
        List<String> listed = lines(list.out());
        if (list.exit() != 0 || !listed.equals(ids)) {
            fail("--list: exit " + list.exit() + ", ids " + listed + ", expected " + ids);
        } else {
            ok("--list: " + ids.size() + " ids in order");
        }
        // The calls, grouped by id, each group one process.
        Map<String, List<String[]>> calls = new LinkedHashMap<>();
        for (String line : Files.readAllLines(caseDir.resolve("calls.tsv"), StandardCharsets.UTF_8)) {
            if (line.isBlank() || line.startsWith("#")) {
                continue;
            }
            String[] f = line.split("\t", -1);
            if (f.length != 3) {
                fail("calls.tsv: not three fields: " + line);
                continue;
            }
            calls.computeIfAbsent(f[0], k -> new ArrayList<>()).add(f);
        }
        for (Map.Entry<String, List<String[]>> g : calls.entrySet()) {
            StringBuilder in = new StringBuilder();
            List<String> want = new ArrayList<>();
            for (String[] f : g.getValue()) {
                in.append(V).append("\"args\":").append(f[1]).append("}\n");
                want.add(f[2].equals("throw") ? ARITH
                        : V + "\"ok\":" + f[2].substring("ok ".length()).trim() + ",\"post\":[]}");
            }
            Proc p = run(List.of(exe.toString(), g.getKey()), work, in.toString(), 120);
            List<String> got = lines(p.out());
            if (p.exit() != 0 || !got.equals(want)) {
                fail(g.getKey() + ": exit " + p.exit() + "\n    stdin:  " + in.toString().replace("\n", " | ")
                        + "\n    stdout: " + String.join(" | ", got) + "\n    wanted: " + String.join(" | ", want)
                        + (p.err().isEmpty() ? "" : "\n    stderr: " + p.err().trim()));
            } else {
                ok(g.getKey() + ": " + want.size() + " calls as the JVM");
            }
        }
        Path protocol = caseDir.resolve("protocol");
        if (Files.exists(protocol)) {
            String[] f = Files.readString(protocol).trim().split("\t", -1);
            protocol(exe, work, f[0], V + "\"args\":" + f[1] + "}");
        }
        System.exit(failures == 0 ? 0 : 1);
    }

    /**
     * docs/naming.md "The package" (seven modules since M12-T4), its column Imports: each module's imports; Funs also the
     * `AchatesExec.Jdk.<Class>` modules its calls need (M5-T2c). Tv, outside the executable, may import AchatesProof.
     */
    static final Map<String, List<String>> IMPORTS = Map.of(
            "Types.lean", List.of("AchatesExec"), "Consts.lean", List.of("AchatesExec"),
            "Funs.lean", List.of("AchatesExec", "Types", "Consts"), "Ir.lean", List.of("AchatesExec.Sem"),
            "Tv.lean", List.of("AchatesProof", "Ir", "Funs"), "Bridge.lean", List.of("AchatesExec", "Funs"),
            "Main.lean", List.of("AchatesExec", "Bridge", "Ir"));

    /** What the naming document promises about the text, checked on the text (D7; decision M1-T6 item 5). */
    static void textChecks(Emitted em) {
        for (Map.Entry<String, String> f : em.files().entrySet()) {
            String text = f.getValue();
            String low = text.toLowerCase(java.util.Locale.ROOT);
            for (String w : List.of("sorry", "axiom", "implemented_by", "unsafe")) {
                if (low.contains(w)) {
                    fail(f.getKey() + " holds the word " + w + " (D7)");
                }
            }
            for (int cp : new int[] {0x17f, 0x131, 0x130, 0x212a}) {
                int at = text.indexOf(new String(Character.toChars(cp)));
                if (at >= 0) {
                    int ls = text.lastIndexOf('\n', at) + 1;
                    int le = text.indexOf('\n', at);
                    fail(f.getKey() + " holds U+" + Integer.toHexString(cp).toUpperCase() + ", a letter that a"
                            + " case-insensitive grep may take for an ASCII one (decision M1-T6 item 5 says the emitter"
                            + " does not write them): " + text.substring(ls, le < 0 ? text.length() : le));
                }
            }
            for (String line : text.split("\n", -1)) {
                if (line.startsWith("import ") && !IMPORTS.getOrDefault(f.getKey(), List.of()).contains(line.substring(7))
                        && !(f.getKey().equals("Funs.lean") && line.startsWith("import AchatesExec.Jdk."))) {
                    fail(f.getKey() + " imports " + line.substring(7) + " (D7; docs/naming.md \"The package\" gives " + IMPORTS.get(f.getKey()) + ")");
                }
            }
        }
    }

    static boolean build(Emitted em, Path leanDir, Path work) throws IOException, InterruptedException {
        Files.createDirectories(work);
        em.writeTo(work);
        Files.writeString(work.resolve("lean-toolchain"), Files.readString(leanDir.resolve("lean-toolchain")));
        Files.writeString(work.resolve("lakefile.toml"), """
                name = "gen"
                defaultTargets = ["main"]
                leanOptions = { autoImplicit = false }

                [[require]]
                name = "Achates"
                path = "%s"

                [[lean_lib]]
                name = "Gen"
                roots = ["Types", "Consts", "Funs", "Ir", "Tv", "Bridge"]

                [[lean_exe]]
                name = "main"
                root = "Main"
                """.formatted(leanDir));
        String root = leanDir.getParent().toString();
        Proc p = run(List.of(root + "/scripts/lake.sh", "--root", root, "-C", work.toString(), "build"), work, "", 900);
        String all = p.out() + p.err();
        // A Lean panic (a name Lean cannot digest) prints a backtrace and may leave the build hanging or broken.
        if (p.exit() != 0 || all.contains("warning") || all.contains("error") || all.contains("PANIC")
                || all.contains("backtrace")) {
            StringBuilder sb = new StringBuilder("lake build of the generated package: exit " + p.exit());
            for (String line : all.split("\n")) {
                if (line.contains("warning") || line.contains("error") || line.contains("PANIC")
                        || line.contains("unreachable") || line.contains("Error")) {
                    sb.append("\n    ").append(line.length() > 300 ? line.substring(0, 300) : line);
                }
            }
            fail(sb.toString());
            return false;
        }
        ok("the package builds with no warning");
        return true;
    }

    /** The executable's edges, with one call that returns (docs/naming.md, "The registry protocol"). */
    static void protocol(Path exe, Path work, String id, String line) throws IOException, InterruptedException {
        Proc p = run(List.of(exe.toString(), id), work, line + "\n" + line, 60);
        check("a last line without a newline", p, 0, 2);
        p = run(List.of(exe.toString(), id), work, line + "\r\n" + line + "\r\n", 60);
        check("lines that end in \\r\\n", p, 0, 2);
        p = run(List.of(exe.toString(), id), work, "", 60);
        check("no input", p, 0, 0);
        p = run(List.of(exe.toString(), id), work, line + "\n\n" + line + "\n", 60);
        check("a blank line after one call", p, 1, 1);
        if (!p.err().startsWith("input line 2:")) {
            fail("a blank line: stderr does not start with 'input line 2:': " + p.err().trim());
        }
        p = run(List.of(exe.toString(), id), work, V + "\"args\":[]}\n" + line + "\n", 60);
        check("the wrong arity first", p, 1, 0);
        p = run(List.of(exe.toString(), id), work, line + "\n" + "{\n" + line + "\n", 60);
        check("a syntax error after one call", p, 1, 1);
        p = run(List.of(exe.toString(), "no.Such#m()I"), work, line + "\n", 60);
        check("an unknown id", p, 2, 0);
        p = run(List.of(exe.toString()), work, line + "\n", 60);
        check("no argument", p, 2, 0);
        p = run(List.of(exe.toString(), "--list", id), work, "", 60);
        check("--list with an id", p, 2, 0);
        p = run(List.of(exe.toString(), id, id), work, line + "\n", 60);
        check("an id twice", p, 2, 0);
    }

    static void check(String what, Proc p, int exit, int outLines) {
        List<String> got = lines(p.out());
        boolean canonical = true;
        for (String l : got) {
            canonical &= l.startsWith(V) && !l.contains("\n");
        }
        if (p.exit() != exit || got.size() != outLines || !canonical) {
            fail("protocol, " + what + ": exit " + p.exit() + " (wanted " + exit + "), " + got.size()
                    + " output lines (wanted " + outLines + ")" + (p.err().isEmpty() ? "" : "; stderr: " + p.err().trim()));
        } else {
            ok("protocol, " + what + ": exit " + exit + ", " + outLines + " output lines");
        }
    }

    static List<String> lines(String s) {
        List<String> out = new ArrayList<>();
        if (s.isEmpty()) {
            return out;
        }
        if (!s.endsWith("\n")) {
            out.add("<no newline at the end>");
        }
        for (String l : s.split("\n", -1)) {
            out.add(l);
        }
        out.remove(out.size() - 1);
        return out;
    }

    static void ok(String msg) {
        System.out.println("ok   " + name + ": " + msg);
    }

    static void fail(String msg) {
        failures++;
        System.out.println("FAIL " + name + ": " + msg);
    }

    record Proc(int exit, String out, String err) {}

    static Proc run(List<String> cmd, Path cwd, String stdin, int timeoutSeconds) throws IOException, InterruptedException {
        Path err = Files.createTempFile("m1t6-err-", ".txt");
        try {
            Process proc = new ProcessBuilder(cmd).directory(cwd.toFile()).redirectError(err.toFile()).start();
            Thread writer = new Thread(() -> {
                try (var os = proc.getOutputStream()) {
                    os.write(stdin.getBytes(StandardCharsets.UTF_8));
                } catch (IOException ignored) {
                    // the process stopped reading: its exit code says why
                }
            });
            writer.start();
            String out = new String(proc.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            if (!proc.waitFor(timeoutSeconds, TimeUnit.SECONDS)) {
                proc.destroyForcibly();
                return new Proc(-1, out, "timeout after " + timeoutSeconds + " s: " + cmd);
            }
            writer.join();
            return new Proc(proc.exitValue(), out, Files.readString(err, StandardCharsets.UTF_8));
        } finally {
            Files.deleteIfExists(err);
        }
    }
}
