package achates.cli;

import achates.emit.EmitException;
import achates.fixture.Compilers;
import achates.fixture.FixtureError;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.own.OwnException;
import achates.structure.StructureFailure;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Stream;

/**
 * M6-G3 step 0, round 2 (reviewer): the judge of docs/notes/m6-g3.md round 2, SF2 to SF4, written from the note alone.
 * The stop unit's extraction is SF2's call (Lifting.document over Compilers.classPath("assembler", D), the header's entries, assembler,
 * closure); it runs inside {@link #unit2}, a copy of GoldenIr.unit's one body in which only the reading of a decided failure is passed
 * in (SF4, "By construction"). Beside it: the real GoldenIr.unit on the same extraction (today's reading of a decided failure,
 * ir-extract-failed), and P4's comparison: for every throwable that is not decided the two outcomes must be equal.
 * Usage: G3Judge <cases dir> [case-prefix...]   (cases: <case>/cp and <case>/case.txt, as round 1's G3Gen writes them)
 *        G3Judge --chains                        (P1/P4/P9: synthetic throwables through both readings)
 */
public final class G3Judge {
    static final int CLIP = 400;

    /** GoldenIr.unit's body, with the reading of a decided failure passed in (the one place an ordinary unit writes ir-extract-failed). */
    static GoldenIr.Outcome unit2(GoldenIr.Outcome u, GoldenIr.UnitExtraction extraction, Function<Exception, GoldenIr.Outcome> decided) {
        String c = u.compiler();
        try {
            return extraction.extract();
        } catch (EntryException | LiftFailure | StructureFailure | IOException e) {
            PipelineFailures.root(e);
            return PipelineFailures.isInternal(e)
                    ? GoldenIr.Outcome.failed(u.fixture(), c, new FixtureError(u.shown(), 1, "internal-failure", c + ": " + e.getMessage()))
                    : decided.apply(e);
        } catch (EmitException e) {
            PipelineFailures.root(e);
            return GoldenIr.Outcome.failed(u.fixture(), c, new FixtureError(u.shown(), 1, PipelineFailures.isInternal(e) ? "internal-failure" : "lean-emit-failed", c + ": " + e.getMessage()));
        } catch (IrException | OwnException e) {
            PipelineFailures.root(e);
            return GoldenIr.Outcome.failed(u.fixture(), c, new FixtureError(u.shown(), 1, PipelineFailures.isInternal(e) ? "internal-failure" : "manifest-failed", c + ": " + e.getMessage()));
        } catch (RuntimeException e) {
            return GoldenIr.Outcome.failed(u.fixture(), c, new FixtureError(u.shown(), 1, "internal-error", c + ": " + PipelineFailures.internal(e)));
        }
    }

    static String oneLine(String s) {
        String t = s.replaceAll("[\\r\\n\\u0085\\u2028\\u2029]", " ");
        return t.length() > CLIP ? t.substring(0, CLIP) + "..." : t;
    }

    static GoldenIr.Outcome mismatch(GoldenIr.Outcome u, String cls, String rule, String what) {
        return GoldenIr.Outcome.failed(u.fixture(), u.compiler(), new FixtureError(u.shown(), 1, "stop-mismatch",
                oneLine(u.compiler() + ": expected the stop " + cls + " " + rule + "; got " + what)));
    }

    /** SF3, clauses 2 and 3 (clause 1 is unit2's: the reading is called only for a decided failure). Subjects from the header alone. */
    static boolean sf3(Exception t, String cls, String rule, List<String> entries) {
        if (!(t instanceof LiftFailure lf)) return false;
        Set<String> subjects = new LinkedHashSet<>();
        subjects.add(cls);
        for (String e : entries) if (e.indexOf('#') > 0 && e.substring(0, e.indexOf('#')).equals(cls)) subjects.add(e);
        if (!subjects.contains(lf.methodId())) return false;
        String head = lf.methodId() + ": the class file cannot be read: " + rule + ": ";
        String m = lf.getMessage();
        return m != null && m.startsWith(head) && m.length() > head.length();
    }

    static Function<Exception, GoldenIr.Outcome> stopReading(GoldenIr.Outcome u, String cls, String rule, List<String> entries) {
        return e -> sf3(e, cls, rule, entries) ? u.none() : mismatch(u, cls, rule, String.valueOf(e.getMessage()));
    }

    static Function<Exception, GoldenIr.Outcome> ordinaryReading(GoldenIr.Outcome u) {
        return e -> GoldenIr.Outcome.failed(u.fixture(), u.compiler(), new FixtureError(u.shown(), 1, "ir-extract-failed", u.compiler() + ": " + e.getMessage()));
    }

    /** SF2's call; a returned document is SF4 (3)'s line. */
    static GoldenIr.UnitExtraction stopExtraction(GoldenIr.Outcome u, Path d, String cls, String rule, List<String> entries) {
        return () -> {
            Ir.Document doc = Lifting.document(ClassPath.of(Compilers.classPath("assembler", d)), entries, Ir.Compiler.assembler, true);
            return mismatch(u, cls, rule, "a document of " + doc.methods().size() + " method(s)");
        };
    }

    /** What an outcome is: END (the command ends: the throwable escapes), PASS (no document, no error), or the unit's first line. */
    static String show(Function<Void, GoldenIr.Outcome> run) {
        try {
            GoldenIr.Outcome o = run.apply(null);
            if (!o.errors().isEmpty()) {
                FixtureError e = o.errors().get(0);
                return e.rule() + ": " + e.message() + " [PartFailures.status=" + PartFailures.status(e) + "]";
            }
            return o.document() == null ? "PASS" : "document";
        } catch (Throwable t) {
            return "END " + t.getClass().getName() + ": " + oneLine(String.valueOf(t.getMessage()));
        }
    }

    static String code(String shown) {
        return shown.startsWith("END ") ? "END" : shown.startsWith("PASS") ? "PASS" : shown.substring(0, shown.indexOf(':'));
    }

    public static void main(String[] args) throws Exception {
        if (args.length > 0 && args[0].equals("--chains")) {
            Chains.run();
            return;
        }
        Path cases = Path.of(args[0]);
        List<String> only = Arrays.asList(args).subList(1, args.length);
        List<Path> dirs;
        try (Stream<Path> s = Files.list(cases)) { dirs = s.filter(Files::isDirectory).sorted().toList(); }
        int p4bad = 0, mirrorBad = 0;
        for (Path d : dirs) {
            String name = d.getFileName().toString();
            if (!only.isEmpty() && only.stream().noneMatch(name::startsWith)) continue;
            Map<String, String> kv = new LinkedHashMap<>();
            for (String line : Files.readAllLines(d.resolve("case.txt"))) { int i = line.indexOf('='); kv.put(line.substring(0, i), line.substring(i + 1)); }
            List<String> entries = List.of(kv.get("entries").split(","));
            String cls = kv.get("cls"), rule = kv.get("rule");
            Path cp = d.resolve("cp");
            GoldenIr.Outcome u = GoldenIr.Outcome.todo(null, "assembler", "tests/fixtures/review/" + name, cp, List.of());
            long t0 = System.nanoTime();
            String stop = show(x -> unit2(u, stopExtraction(u, cp, cls, rule, entries), stopReading(u, cls, rule, entries)));
            long us = (System.nanoTime() - t0) / 1000;
            // the ordinary reading on the same extraction, through the real GoldenIr.unit and through the mirror
            String real = show(x -> GoldenIr.unit(u, stopExtraction(u, cp, cls, rule, entries)));
            String mirror = show(x -> unit2(u, stopExtraction(u, cp, cls, rule, entries), ordinaryReading(u)));
            if (!real.equals(mirror)) mirrorBad++;
            // P4: where the throwable is not decided (the ordinary reading does not give ir-extract-failed), the outcomes are equal;
            // a returned document is SF4 (3)'s own line in both
            boolean decided = code(real).equals("ir-extract-failed");
            boolean equal = decided || real.equals(stop) || code(real).equals("stop-mismatch");
            if (!equal) p4bad++;
            String verdict = kv.get("kind").equals("stop") ? code(stop) : "verdict-kind";
            System.out.printf("%-52s | %-16s | %s | %d us%n    stop:     %s%n    ordinary: %s%s%n", name, verdict, kv.get("kind"), us, stop, real,
                    equal ? "" : "\n    P4-DIFF (not decided, the readings differ)");
        }
        System.out.println("mirror vs GoldenIr.unit differences: " + mirrorBad + "; P4 differences: " + p4bad);
    }

    /** P1, P4 and P9 on synthetic throwables, through both readings (the stop unit's and the real GoldenIr.unit's). */
    static final class Chains {
        interface Make { Exception make() throws Exception; }

        static void run() {
            Map<String, Object> chains = new LinkedHashMap<>();
            String id = "p.Bad";
            String cf = "p.Bad: the class file cannot be read: CF2: duplicate field x:I";
            chains.put("P1 pass: decided LiftFailure p.Bad CF2", (Make) () -> new LiftFailure("p.Bad", "the class file cannot be read: CF2: duplicate field x:I", new IllegalArgumentException("CF2: duplicate field x:I")));
            chains.put("P1 internal LiftFailure, same message", (Make) () -> LiftFailure.internal("p.Bad", "the class file cannot be read: CF2: duplicate field x:I", new IllegalArgumentException("x")));
            chains.put("P1 decided LiftFailure over IOException, same message", (Make) () -> new LiftFailure("p.Bad", "the class file cannot be read: CF2: duplicate field x:I", new IOException("disk")));
            chains.put("P1 decided StructureFailure, same message", (Make) () -> new StructureFailure("p.Bad", "the class file cannot be read: CF2: duplicate field x:I"));
            chains.put("P1 subject of another class", (Make) () -> new LiftFailure("p.Other", "the class file cannot be read: CF2: duplicate field x:I"));
            chains.put("P1 entry of another class", (Make) () -> new LiftFailure("p.Entry#f()I", "the class file cannot be read: CF2: duplicate field x:I"));
            chains.put("P1 entry of the class (pass)", (Make) () -> new LiftFailure("p.Bad#f()I", "the class file cannot be read: CF2: duplicate field x:I"));
            chains.put("P1 another rule", (Make) () -> new LiftFailure("p.Bad", "the class file cannot be read: CF1: CONSTANT_Utf8 #5 is not standard modified UTF-8"));
            chains.put("P1 empty detail", (Make) () -> new LiftFailure("p.Bad", "the class file cannot be read: CF2: "));
            chains.put("P1 another message", (Make) () -> new LiftFailure("p.Bad", "the class file cannot be read: a structure is cut short or its lengths are inconsistent"));
            chains.put("P1 detail with LF and U+2028 (pass)", (Make) () -> new LiftFailure("p.Bad", "the class file cannot be read: CF2: duplicate field a\nb c:I"));
            chains.put("P3 EntryException", (Make) () -> new EntryException("no such method: p.Entry#g()I"));
            chains.put("P4 RuntimeException", (Make) () -> new IllegalStateException("planted"));
            chains.put("P4 internal LiftFailure plain", (Make) () -> LiftFailure.internal("p.Bad", "the class file cannot be read: Index 127 out of bounds", new ArrayIndexOutOfBoundsException(127)));
            chains.put("P4 internal StructureFailure", (Make) () -> StructureFailure.internal("p.Entry#f()I", "planted", new IllegalStateException("x")));
            chains.put("P4 IOException", (Make) () -> new IOException("planted"));
            chains.put("P4 decided LiftFailure over UncheckedIOException", (Make) () -> new LiftFailure(id, "x", new java.io.UncheckedIOException(new IOException("u"))));
            chains.put("P4 decided LiftFailure over InterruptedException", (Make) () -> new LiftFailure(id, "x", new InterruptedException("i")));
            chains.put("P9 decided over VerifyError", (Make) () -> new LiftFailure("p.Bad#f()I", "the class p.Bad does not verify on this JVM: java.lang.VerifyError: x", new VerifyError("x")));
            chains.put("P9 decided over ClassFormatError", (Make) () -> new LiftFailure("p.Bad#f()I", "the class p.Bad cannot be linked: java.lang.ClassFormatError: Duplicate field", new ClassFormatError("Duplicate field")));
            chains.put("P9 decided over NoClassDefFoundError(CNFE)", (Make) () -> new LiftFailure("p.Bad#f()I", "cannot be linked", (Throwable) new NoClassDefFoundError("p/Missing").initCause(new ClassNotFoundException("p.Missing"))));
            chains.put("P9 decided over IllegalAccessException(VerifyError)", (Make) () -> new LiftFailure("p.Bad#f()I", "does not verify", (Throwable) new IllegalAccessException("no such method").initCause(new VerifyError("v"))));
            chains.put("P9 decided over CNFE alone", (Make) () -> new LiftFailure("p.Bad#f()I", "cannot be linked", new ClassNotFoundException("p.Bad")));
            chains.put("P9 decided over ExceptionInInitializerError(NPE)", (Make) () -> new LiftFailure("p.Bad#f()I", "cannot be linked", new ExceptionInInitializerError(new NullPointerException("npe"))));
            chains.put("P9 decided over VerifyError over OutOfMemoryError", (Make) () -> new LiftFailure(id, "x", (Throwable) new VerifyError("v").initCause(new OutOfMemoryError("oom"))));
            chains.put("P9 decided over StackOverflowError", (Make) () -> new LiftFailure(id, "x", new StackOverflowError("so")));
            chains.put("P9 decided over InternalError", (Make) () -> new LiftFailure(id, "x", new InternalError("ie")));
            chains.put("P9 decided over LinkageError over InternalError", (Make) () -> new LiftFailure(id, "x", new LinkageError("l", new InternalError("ie"))));
            chains.put("P9 decided over LinkageError, OOM suppressed in it", (Make) () -> { LinkageError l = new LinkageError("l"); l.addSuppressed(new OutOfMemoryError("oom")); return new LiftFailure(id, "x", l); });
            chains.put("P9 decided over LinkageError, OOM suppressed two deep", (Make) () -> { LinkageError l = new LinkageError("l"); RuntimeException r = new RuntimeException("r"); r.addSuppressed(new OutOfMemoryError("oom")); l.addSuppressed(r); return new LiftFailure(id, "x", l); });
            chains.put("P9 decided, OOM suppressed in the LiftFailure itself", (Make) () -> { LiftFailure f = new LiftFailure(id, "x", new VerifyError("v")); f.addSuppressed(new OutOfMemoryError("oom")); return f; });
            chains.put("P9 decided over AssertionError", (Make) () -> new LiftFailure(id, "x", new AssertionError("a")));
            chains.put("P9 decided over LinkageError over AssertionError", (Make) () -> new LiftFailure(id, "x", new LinkageError("l", new AssertionError("a"))));
            chains.put("P9 decided over IOException", (Make) () -> new LiftFailure(id, "x", new IOException("io")));
            chains.put("P9 decided over LinkageError over IOException", (Make) () -> new LiftFailure(id, "x", new LinkageError("l", new IOException("io"))));
            chains.put("P9 decided StructureFailure over VerifyError", (Make) () -> new StructureFailure("p.Entry#f()I", "x", new VerifyError("v")));
            chains.put("P9 internal LiftFailure over LinkageError", (Make) () -> LiftFailure.internal(id, "x", new LinkageError("l")));
            chains.put("P9 RuntimeException over LinkageError", (Make) () -> new IllegalStateException("r", new LinkageError("l")));
            chains.put("P9 decided over RuntimeException over LinkageError", (Make) () -> new LiftFailure(id, "x", new IllegalStateException("r", new LinkageError("l"))));
            chains.put("P9 decided over LinkageError over internal LiftFailure", (Make) () -> new LiftFailure(id, "x", new NoClassDefFoundError("n").initCause(new IllegalStateException("the reader failed during a link", LiftFailure.internal("p.Other", "crash", new ArrayIndexOutOfBoundsException(1))))));
            chains.put("P9 decided over a cause loop through a LinkageError", (Make) () -> { LinkageError l = new LinkageError("l"); RuntimeException r = new RuntimeException("r", l); l.initCause(r); return new LiftFailure(id, "x", l); });
            chains.put("P9 decided over ThreadDeath", (Make) () -> new LiftFailure(id, "x", new ThreadDeath()));
            int bad = 0;
            for (var e : chains.entrySet()) {
                Make m = (Make) e.getValue();
                GoldenIr.Outcome u = GoldenIr.Outcome.todo(null, "assembler", "tests/fixtures/review/chain", Path.of("."), List.of());
                GoldenIr.UnitExtraction x = () -> {
                    Exception t;
                    try { t = m.make(); } catch (Exception z) { throw new IllegalStateException(z); }
                    if (t instanceof EntryException ee) throw ee;
                    if (t instanceof LiftFailure lf) throw lf;
                    if (t instanceof StructureFailure sf) throw sf;
                    if (t instanceof IOException io) throw io;
                    throw (RuntimeException) t;
                };
                String stop = show(z -> unit2(u, x, stopReading(u, "p.Bad", "CF2", List.of("p.Bad#f()I", "p.Entry#f()I"))));
                String real = show(z -> GoldenIr.unit(u, x));
                boolean decided = code(real).equals("ir-extract-failed");
                boolean equal = decided || real.equals(stop);
                if (!equal) bad++;
                System.out.printf("%-58s | stop %-16s | ordinary %-17s%s%n    stop:     %s%n    ordinary: %s%n", e.getKey(), code(stop), code(real), equal ? "" : " | P4-DIFF", stop, real);
            }
            System.out.println("P4 differences: " + bad);
        }
    }
}
