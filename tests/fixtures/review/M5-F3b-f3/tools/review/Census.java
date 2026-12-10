package review;

import java.io.IOException;
import java.io.StringWriter;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Stream;
import javax.tools.ToolProvider;

/**
 * The census plant (R7): each module's own census test (frontend/<m>/src/test/java/achates/<m>/CatchCensusTest.java, compiled
 * here against the pinned JUnit API) run on a copy of the module's src/main/java, whose location the test reads from
 * ACHATES_CATCH_SOURCES (the run's environment names a scratch directory; the copy is put there for each module in turn). On the
 * copy as it is the test passes; with one catch clause added to a class, or one caught type changed, it fails. Round 2 (decision
 * "M5-F3b-f3, round 1's F1"): the lift module's where-check fails on each of {@link #WHERE}, a change of L13's answer tries or of
 * OnlyD that the census list does not see.
 * Usage: {@code ACHATES_CATCH_SOURCES=<dir> java -cp <this>:<junit jars> review.Census <root> <scratch>}.
 */
public final class Census {
    private Census() {}

    static final String[] MODULES = {"ir", "lift", "structure", "own", "emit"};

    record Where(String id, String what, String old, String neu) {}

    static final String EXTRACTION = "achates/lift/ConstantExtraction.java";

    /** The where-check's plants, each on a copy of the lift module's sources: the test must fail on each. */
    static final List<Where> WHERE = List.of(
            new Where("W1", "the getter's type made inside findStaticGetter's try",
                    "getter = lookup.findStaticGetter(c, name, type);",
                    "getter = lookup.findStaticGetter(c, name, MethodType.fromMethodDescriptorString(\"()\" + key.type().descriptor(), loader).returnType());"),
            new Where("W2", "the walk called inside invoke's try (a second statement)",
                    "value = getter.invoke();",
                    "value = getter.invoke();\n                    result[0] = walk.apply(values);"),
            new Where("W3", "OnlyD overrides loadClass and throws there",
                    "            return defineClass(binary, bytes, 0, bytes.length);\n        }\n",
                    "            return defineClass(binary, bytes, 0, bytes.length);\n        }\n\n        @Override\n"
                            + "        protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {\n"
                            + "            throw new IllegalStateException(name);\n        }\n"),
            new Where("W4", "define's body holds a second statement",
                    "            return defineClass(binary, bytes, 0, bytes.length);",
                    "            Objects.requireNonNull(bytes);\n            return defineClass(binary, bytes, 0, bytes.length);"),
            new Where("W5", "an operand of forName that is a call",
                    "c = Class.forName(binary, true, loader);",
                    "c = Class.forName(binary.intern(), true, loader);"),
            new Where("W6", "invoke on main's chained receiver (findStaticGetter inside invoke's try)",
                    "value = getter.invoke();",
                    "value = lookup.findStaticGetter(c, name, type).invoke();"),
            new Where("W7", "D's loader constructed inside define's try",
                    "            try {\n                loader.define();",
                    "            try {\n                new OnlyD(binary, bytes).define();"),
            new Where("W8", "a finally block on forName's try",
                    "                c = Class.forName(binary, true, loader);\n            } catch (Throwable failure) {\n                answer[0] = failure;\n                throw failure;\n            }",
                    "                c = Class.forName(binary, true, loader);\n            } catch (Throwable failure) {\n                answer[0] = failure;\n                throw failure;\n            } finally {\n                MethodHandles.lookup();\n            }"),
            new Where("W9", "define's call with another length",
                    "return defineClass(binary, bytes, 0, bytes.length);",
                    "return defineClass(binary, bytes, 0, bytes.length - 0);"),
            new Where("W10", "forName's try holds a declaration and an assignment",
                    "                c = Class.forName(binary, true, loader);\n",
                    "                Class<?> d = Class.forName(binary, true, loader);\n                c = d;\n"),
            new Where("W11", "forName's and privateLookupIn's calls swapped between their tries (the census's order of answers)",
                    "                c = Class.forName(binary, true, loader);\n            } catch (Throwable failure) {\n                answer[0] = failure;\n"
                            + "                throw failure;\n            }\n            Objects.requireNonNull(c);\n"
                            + "            MethodHandles.Lookup caller = Objects.requireNonNull(MethodHandles.lookup());\n            MethodHandles.Lookup lookup;\n"
                            + "            try {\n                lookup = MethodHandles.privateLookupIn(c, caller);\n",
                    "                lookup = MethodHandles.privateLookupIn(c, caller);\n            } catch (Throwable failure) {\n                answer[0] = failure;\n"
                            + "                throw failure;\n            }\n            Objects.requireNonNull(c);\n"
                            + "            MethodHandles.Lookup caller = Objects.requireNonNull(MethodHandles.lookup());\n            MethodHandles.Lookup lookup;\n"
                            + "            try {\n                c = Class.forName(binary, true, loader);\n"));


    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]).toAbsolutePath();
        Path scratch = Path.of(args[1]).toAbsolutePath();
        Path src = Path.of(System.getenv("ACHATES_CATCH_SOURCES")).toAbsolutePath();
        Path cls = Files.createDirectories(scratch.resolve("census-classes"));
        List<String> opts = new ArrayList<>(List.of("-d", cls.toString(), "-cp", System.getProperty("java.class.path"), "-proc:none",
                "-nowarn", "-encoding", "UTF-8", "--release", "21"));
        for (String m : MODULES) { opts.add(root.resolve("frontend/" + m + "/src/test/java/achates/" + m + "/CatchCensusTest.java").toString()); }
        StringWriter err = new StringWriter();
        int rc = ToolProvider.getSystemJavaCompiler().run(null, null, new java.io.PrintStream(new java.io.OutputStream() {
            @Override public void write(int b) { err.write(b); }
        }), opts.toArray(new String[0]));
        if (rc != 0) {
            System.out.println("FAIL the modules' census tests do not compile:\n" + err);
            System.exit(1);
        }
        int fails = 0;
        for (String m : MODULES) {
            Path resources = root.resolve("frontend/" + m + "/src/test/resources");
            URLClassLoader loader = new URLClassLoader(new URL[] {cls.toUri().toURL(), resources.toUri().toURL()}, Census.class.getClassLoader());
            Class<?> test = Class.forName("achates." + m + ".CatchCensusTest", true, loader);
            Constructor<?> make = test.getDeclaredConstructor();
            make.setAccessible(true);
            Method census = test.getDeclaredMethod("everyCatchHasItsRecordedForm");
            census.setAccessible(true);
            Path module = root.resolve("frontend/" + m + "/src/main/java");

            copy(module, src);
            String control = run(census, make);
            Path first;
            try (Stream<Path> s = Files.walk(src)) {
                first = s.filter(p -> p.toString().endsWith(".java") && read(p).contains("final class "))
                        .sorted(Comparator.comparing(Path::toString)).findFirst().orElseThrow();
            }
            String text = Files.readString(first, StandardCharsets.UTF_8);
            int end = text.lastIndexOf('}');
            Files.writeString(first, text.substring(0, end) + "    static void reviewCensusPlant() { try { } catch (RuntimeException e) { } }\n}\n",
                    StandardCharsets.UTF_8);
            String added = run(census, make);

            copy(module, src);
            Path changed = null;
            String was = null;
            try (Stream<Path> s = Files.walk(src)) {
                for (Path p : s.filter(p -> p.toString().endsWith(".java")).sorted(Comparator.comparing(Path::toString)).toList()) {
                    String t = Files.readString(p, StandardCharsets.UTF_8);
                    java.util.regex.Matcher x = java.util.regex.Pattern.compile("catch \\(([A-Za-z.]+) ").matcher(t);
                    // the first catch whose type is not Throwable already: the branch of M5-T2-f1 put AnalysisThread.java, whose first
                    // catch is `catch (Throwable thrown)` (J4's worker), first in lift's file order, and a no-op rewrite shows nothing
                    boolean found = false;
                    while (x.find()) {
                        if (!x.group(1).equals("Throwable")) { found = true; break; }
                    }
                    if (found) {
                        was = x.group(1);
                        Files.writeString(p, t.substring(0, x.start(1)) + "Throwable" + t.substring(x.end(1)), StandardCharsets.UTF_8);
                        changed = p;
                        break;
                    }
                }
            }
            String altered = changed == null ? "no catch to change" : run(census, make);
            boolean ok = control.equals("passes") && added.startsWith("fails") && altered.startsWith("fails");
            if (!ok) { fails++; }
            System.out.println((ok ? "ok   " : "FAIL ") + "census " + m + ": the copy " + control + "; a catch added to "
                    + src.relativize(first) + " " + added + "; catch (" + was + " made catch (Throwable in "
                    + (changed == null ? "-" : src.relativize(changed)) + " " + altered);
            if (m.equals("lift")) {
                for (Where w : WHERE) {
                    copy(module, src);
                    Path f = src.resolve(EXTRACTION);
                    String t = Files.readString(f, StandardCharsets.UTF_8);
                    int at = t.indexOf(w.old());
                    if (at < 0 || t.indexOf(w.old(), at + 1) >= 0) {
                        fails++;
                        System.out.println("FAIL census lift, where-check " + w.id() + ": its old text is " + (at < 0 ? "not in " : "more than once in ")
                                + EXTRACTION + " (the source moved: re-plant)");
                        continue;
                    }
                    Files.writeString(f, t.substring(0, at) + w.neu() + t.substring(at + w.old().length()), StandardCharsets.UTF_8);
                    String r = run(census, make);
                    boolean bit = r.startsWith("fails");
                    if (!bit) { fails++; }
                    System.out.println((bit ? "ok   " : "FAIL ") + "census lift, where-check " + w.id() + " (" + w.what() + "): " + r);
                }
            }
        }
        System.out.println(fails == 0 ? "census: all ok" : "census: " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    static String run(Method census, Constructor<?> make) throws Exception {
        try {
            census.invoke(make.newInstance());
            return "passes";
        } catch (InvocationTargetException e) {
            Throwable t = e.getCause();
            return (t.getClass().getName().equals("org.opentest4j.AssertionFailedError") ? "fails (" : "breaks (") + t.getClass().getSimpleName()
                    + (t instanceof LinkageError ? ": " + t.getMessage() : "") + ")";
        }
    }

    static String read(Path p) {
        try { return Files.readString(p, StandardCharsets.UTF_8); } catch (IOException e) { throw new java.io.UncheckedIOException(e); }
    }

    static void copy(Path from, Path to) throws IOException {
        if (Files.exists(to)) {
            try (Stream<Path> s = Files.walk(to)) {
                for (Path p : s.sorted(Comparator.reverseOrder()).toList()) { Files.delete(p); }
            }
        }
        try (Stream<Path> s = Files.walk(from)) {
            for (Path p : s.toList()) {
                Path q = to.resolve(from.relativize(p).toString());
                if (Files.isDirectory(p)) { Files.createDirectories(q); } else { Files.copy(p, q); }
            }
        }
    }
}
