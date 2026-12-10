import java.nio.file.*;
import java.util.*;

/**
 * M6-flake5 round 1: every structural check JVM starts with -XX:-UsePerfData, and its row of table C requires the flag (C8: one starter,
 * one row per check). Compiled beside the thirteen units the self-test compiles (mutation/RunCatalog.java the branch's or a plant), in the
 * same unnamed package, so it calls the product's own package-private starter and matcher.
 *
 *   Perf5 <scratch> <words|trace|all> [<main>...]
 *
 *   words: W1 the exact words of every check's command (the ordinary form and the native form); W2 each command's row of table C (both
 *          References modes); W3 the form without the flag, and the flag after the class (an argument, not a JVM option), are no check row.
 *   trace: T1 each named check (all eleven when none is named) run by RunCatalog.structuralCommand, as the self-test's E1 runs it: the real
 *          tracer and judge, a missing input, exit 2 and a STOP line; T2 its record holds no row whose path or real path is under
 *          /tmp/hsperfdata_ (the traced tree opened no perf file: not its own, not another JVM's), and T3 rows of the JDK (the record is
 *          the JVM's). T2 holds at every order (Ξ1): without the flag a JVM always makes and opens its own file.
 *
 * Prints "ok ..." per check and "FAIL ..." per failure; exit 0 only when no check failed.
 */
public final class Perf5 {
    static int failures = 0;
    static void check(boolean ok, String what) { System.out.println((ok ? "ok   " : "FAIL ") + what); if (!ok) failures++; }
    static final List<String> ORDINARY = List.of("ClassFiles", "References", "ControlCheck", "KeyCode", "ChangedPaths", "ShapeCode", "KeepCode", "StoreWalk");
    static final List<String> NATIVE = List.of("NativeDomain", "NativeTrace", "TraceKinds");
    static final Map<String, String> ROW = Map.ofEntries(Map.entry("ClassFiles", "CHECK_READER"), Map.entry("References", "CHECK_REFERENCES"),
            Map.entry("ControlCheck", "CHECK_CONTROL"), Map.entry("KeyCode", "CHECK_KEY_CODE"), Map.entry("ChangedPaths", "CHECK_CHANGED_PATHS"),
            Map.entry("ShapeCode", "CHECK_SHAPE"), Map.entry("KeepCode", "CHECK_KEEP_CODE"), Map.entry("StoreWalk", "CHECK_STORE_WALK"),
            Map.entry("NativeDomain", "CHECK_DOMAIN"), Map.entry("NativeTrace", "CHECK_TRACE"), Map.entry("TraceKinds", "CHECK_TRACE_KINDS"));
    static String java() { return Path.of(System.getProperty("java.home"), "bin/java").toString(); }

    /** E1's arguments (RunCatalog.crashChecks), one row per main; References and StoreWalk in their first mode. */
    static List<String> arguments(String main, Path owner) {
        Path missing = owner.resolve("missing-input"); String absent = missing.toString();
        return switch (main) {
            case "ClassFiles" -> List.of(absent, "ExtractionMemo");
            case "ControlCheck" -> List.of(absent);
            case "KeyCode", "ChangedPaths", "ShapeCode", "KeepCode" -> List.of(absent, absent, absent);
            case "References" -> List.of("check", absent, absent, absent, absent);
            case "StoreWalk" -> List.of("list", absent, absent);
            case "NativeDomain" -> List.of("--scratch", absent, "--store", absent, "--", "/usr/bin/true");
            case "NativeTrace" -> List.of("--record", missing.resolve("record").toString(), "--", "/usr/bin/true");
            case "TraceKinds" -> List.of("--record", absent, "--co", owner.toString(), "--scratch", owner.toString(), "--traces", absent, "--shared", absent,
                    "--jdk", System.getProperty("java.home"), "--allowed", "system", "--reader", "any");
            default -> throw new IllegalArgumentException(main);
        };
    }

    static String row(List<String> words) {
        try { return RunCatalog.commandRow(words).toString(); } catch (java.io.IOException e) { return "refused"; }
    }

    static void words(Path cp) {
        List<String> args = List.of("check", "input");
        for (String main : ORDINARY) {
            List<String> words = RunCatalog.structuralCheckCommand(cp, main, args);
            List<String> want = new ArrayList<>(List.of(java(), "-XX:-UsePerfData", "--class-path", cp.toString(), main)); want.addAll(args);
            check(words.equals(want), "W1 " + main + " words " + words);
            check(row(words).equals(ROW.get(main)), "W2 " + main + " row " + row(words));
            List<String> without = new ArrayList<>(List.of(java(), "--class-path", cp.toString(), main)); without.addAll(args);
            check(!row(without).startsWith("CHECK_"), "W3 " + main + " without the flag is no check row: " + row(without));
            List<String> after = new ArrayList<>(List.of(java(), "--class-path", cp.toString(), main, "-XX:-UsePerfData")); after.addAll(args);
            check(!row(after).startsWith("CHECK_"), "W3 " + main + " with the flag after its class is no check row: " + row(after));
        }
        List<String> reflective = RunCatalog.structuralCheckCommand(cp, "References", List.of("reflective", "input"));
        check(row(reflective).equals("CHECK_REFLECTIVE"), "W2 References reflective row " + row(reflective));
        List<String> oldReflective = List.of(java(), "--class-path", cp.toString(), "References", "reflective", "input");
        check(!row(oldReflective).startsWith("CHECK_"), "W3 References reflective without the flag is no check row: " + row(oldReflective));
        for (String main : NATIVE) {
            List<String> words = RunCatalog.structuralCheckCommand(cp, main, args);
            List<String> want = new ArrayList<>(List.of(java(), "--enable-preview", "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData",
                    "--class-path", cp.toString(), main)); want.addAll(args);
            check(words.equals(want), "W1 " + main + " words " + words);
            check(row(words).equals(ROW.get(main)), "W2 " + main + " row " + row(words));
        }
    }

    static void trace(Path scratch, Path cp, List<String> mains) throws Exception {
        Path owner = scratch.resolve("owner"); RunCatalog.makeOwnerDirectories(owner);
        Path traces = Files.createDirectories(scratch.resolve("traces")), shared = Files.createDirectories(scratch.resolve("shared")),
                install = Files.createDirectories(scratch.resolve("install")), checkout = Files.createDirectories(scratch.resolve("checkout"));
        Path jdk = Path.of(System.getProperty("java.home"));
        Map<String, String> environment = RunCatalog.environmentForOwner(owner, owner.resolve("store"), jdk, jdk, RunCatalog.localEnvironment());
        RunCatalog.traceContext = new RunCatalog.TraceContext(checkout, scratch, traces, shared, install, Set.of());
        try {
            for (String main : mains) {
                Set<Path> before;
                try (var files = Files.list(traces)) { before = new HashSet<>(files.toList()); }
                // The record is read whatever the judge said: a plant's perf rows are in it at every order, also when a raced row made the judge red.
                try {
                    RunCatalog.Result result = RunCatalog.structuralCommand(owner, environment, cp, main, arguments(main, owner));
                    check(result.exit() == 2 && result.out().contains("STOP:"), "T1 " + main + " ran to its own STOP under the tracer and judge (exit " + result.exit() + ")");
                } catch (java.io.IOException e) { check(false, "T1 " + main + " traced and judged: " + e.getMessage().lines().findFirst().orElse("")); }
                List<Path> records;
                try (var files = Files.list(traces)) { records = files.filter(p -> !before.contains(p)).toList(); }
                if (records.size() != 1) { check(false, "T2 " + main + " one new record, found " + records.size()); continue; }
                List<String> perf = new ArrayList<>(); long[] jdkRows = {0}, rows = {0};
                TraceRecord.scan(records.getFirst(), open -> {
                    rows[0]++;
                    if (open.path().startsWith(jdk) || open.real().startsWith(jdk)) jdkRows[0]++;
                    if (open.path().toString().startsWith("/tmp/hsperfdata_") || open.real().toString().startsWith("/tmp/hsperfdata_"))
                        perf.add(open.call() + " " + open.flags() + " " + open.result() + " " + open.path() + " " + open.type() + " " + open.command());
                });
                check(perf.isEmpty(), "T2 " + main + " opened no perf file: " + perf.size() + " row(s) under /tmp/hsperfdata_ of " + rows[0]
                        + (perf.isEmpty() ? "" : "; first: " + perf.getFirst()));
                check(jdkRows[0] > 0, "T3 " + main + " record holds the JVM's rows: " + jdkRows[0] + " under java.home");
            }
        } finally { RunCatalog.traceContext = null; }
    }

    public static void main(String[] args) throws Exception {
        Path scratch = Path.of(args[0]).toAbsolutePath(); String mode = args[1];
        Files.createDirectories(scratch);
        Path cp = Path.of(System.getProperty("java.class.path").split(java.io.File.pathSeparator)[0]).toAbsolutePath();
        if (mode.equals("words") || mode.equals("all")) words(cp);
        if (mode.equals("trace") || mode.equals("all")) {
            List<String> mains = args.length > 2 ? List.of(args).subList(2, args.length) : new ArrayList<>(ORDINARY);
            if (args.length == 2) mains.addAll(NATIVE);
            trace(scratch, cp, mains);
        }
        System.out.println(failures == 0 ? "Perf5: all checks pass" : "Perf5: " + failures + " check(s) failed");
        System.exit(failures == 0 ? 0 : 1);
    }
}
