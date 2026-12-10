import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/**
 * The runner half of review/M5-F3b-f2 (a helper program, no marker): what mutation/RunCatalog.java makes of the part lines that
 * tools/Cause7.java took from the CLI, and which entries --one-per-path takes from the catalog. Compiled with RunCatalog.java (javac), in
 * its unnamed package:
 *   java -cp <classes> Plant7 lines <dump dir of Cause7> <scratch dir>     ok/FAIL per check, exit 1 when one fails
 *   java -cp <classes> Plant7 paths <catalog.toml>                         "<kind> <component> <id>" per entry --one-per-path takes
 *
 * <p>The property of the lines (decision "M5-F3b-guards", items 1 and 5, as on main; P2's amendment is void, decision "M5-F3b-f2, F1"):
 * a reason-coded failure of the lifter or the structurer, with or without a cause, is F1, a changed part at the dump and a catch by error
 * in a suite. Round 2 (decisions "M5-F3b-f3", item 3, and "M5-F3b-f2, round 2"): an internal-failure part, the crash form of any of the
 * four types, is a harness error by its kind alone, under a patch of any component, beside any other line (CF2's decided lines, a
 * mismatch), at the dump, in a control's dump and in every judge of the long run; never caught, never kept. The four cases of step 1r-a
 * (LiftCrash and StructureCrash, each under lift and structure) come back in that form.
 */
public final class Plant7 {
    static int fails;

    static void check(String what, boolean ok, String detail) {
        System.out.println((ok ? "ok   " : "FAIL ") + what + (ok || detail.isEmpty() ? "" : ": " + detail));
        if (!ok) {
            fails++;
        }
    }

    public static void main(String[] args) throws Exception {
        if (args[0].equals("paths")) {
            List<RunCatalog.Mutant> all = RunCatalog.parse(Files.readString(Path.of(args[1])));
            List<RunCatalog.Mutant> selected = RunCatalog.select(all, "all", null);
            if (selected.size() != all.size()) System.out.println("select all keeps " + selected.size() + " of " + all.size());
            for (RunCatalog.Mutant m : RunCatalog.onePerPath(selected)) System.out.println(m.kind() + " " + m.component() + " " + m.id());
            return;
        }
        Path dump = Path.of(args[1]);
        Path scratch = Path.of(args[2]);
        RunCatalog.Suite smoke = new RunCatalog.Suite("diff", "smoke");
        String summary = "\n2 method(s) in 1 unit(s): 1 pass, 0 fail, 0 not modeled, 1 error(s); 40 row(s), 0 mismatch(es); 0 memoized\n";
        record Case(String stem, String component, String dumpReading, String suiteReading) {}
        // dumpReading: "changed" (F1 or F2: a changed part, the entry passes the check), "F3", "harness" (a harness error by the kind);
        // suiteReading: "catch" (null), "F3", "harness"
        for (Case c : List.of(
                new Case("Cf2Method", "lift", "changed", "catch"),
                new Case("Cf2Field", "lift", "changed", "catch"),
                new Case("Reason", "lift", "changed", "catch"),
                new Case("DecidedLift", "lift", "changed", "catch"),
                new Case("DecidedStructure", "structure", "changed", "catch"),
                // round 2: the retired four, rebuilt from the crash form's lines, and the crash form of every type under every patch
                new Case("LiftCrash", "lift", "harness", "harness"),
                new Case("LiftCrash", "structure", "harness", "harness"),
                new Case("StructureCrash", "structure", "harness", "harness"),
                new Case("StructureCrash", "lift", "harness", "harness"),
                new Case("LiftCrashOther", "lift", "harness", "harness"),
                new Case("LiftCrashOther", "emit", "harness", "harness"),
                new Case("StructureCrashOther", "own", "harness", "harness"),
                new Case("LinkTool", "lift", "harness", "harness"),
                new Case("OwnCrash", "own", "harness", "harness"),
                new Case("EmitCrash", "emit", "harness", "harness"),
                new Case("EmitCrash", "ir", "harness", "harness"))) {
            Path error = dump.resolve("javac/review/" + c.stem() + ".error");
            String line = Files.readString(error).strip();
            Path alone = scratch.resolve(c.stem() + "-" + c.component()).resolve("javac/review");
            Files.createDirectories(alone);
            Files.writeString(alone.resolve(c.stem() + ".error"), line + "\n");
            RunCatalog.DumpFailures read = RunCatalog.dumpFailures(c.component(), alone.getParent().getParent(), false);
            String got = read.problem() == null ? "changed" : reading(read.problem(), line);
            check("the dump of a " + c.component() + " patch with the part \"" + line + "\" reads " + c.dumpReading(), got.equals(c.dumpReading()), "reads " + got);
            RunCatalog.Mutant m = mutant(c.component());
            String problem = RunCatalog.suiteProblem(m, smoke, "tests/fixtures/review/x/" + c.stem() + ".java:1: " + line + summary);
            String suite = problem == null ? "catch" : reading(problem, line);
            check("a diff run of a " + c.component() + " patch with that part line reads " + c.suiteReading(), suite.equals(c.suiteReading()), "reads " + suite);
        }
        beside(dump, scratch, smoke);
        kept(dump, smoke);
        System.out.println(fails == 0 ? "Plant7: all checks pass" : "Plant7: " + fails + " check(s) fail");
        System.exit(fails == 0 ? 0 : 1);
    }

    static RunCatalog.Mutant mutant(String component) {
        return new RunCatalog.Mutant("review-" + component, component, "frontend/" + component, "java-patch", "", "", "diff:smoke", null,
                "a planted bug", "docs/mutation.md");
    }

    /** "harness" for a harness error that shows the part's line, "F3" for an F3, else the problem ("none" for no problem). */
    static String reading(String problem, String line) {
        if (problem == null) return "none";
        if (problem.startsWith("harness error: ") && problem.contains(line)) return "harness";
        return problem.startsWith("F3: ") ? "F3" : problem;
    }

    static String line(Path dump, String stem) throws Exception {
        return Files.readString(dump.resolve("javac/review/" + stem + ".error")).strip();
    }

    /**
     * lift-cf2-name-only's dump on today's trees (decision "M5-F3b-f2, round 2"): CF2's decided lines in some parts and L15's TOOL, an
     * internal-failure part, in others. The decided lines beside it never make it a catch or a change: the entry is a harness error.
     */
    static void beside(Path dump, Path scratch, RunCatalog.Suite smoke) throws Exception {
        String cf2 = line(dump, "Cf2Method");
        String cf2f = line(dump, "Cf2Field");
        String link = line(dump, "LinkTool");
        for (List<String> order : List.of(List.of("A", "B", "C"), List.of("C", "A", "B"))) {
            Path d = scratch.resolve("beside-" + String.join("", order)).resolve("javac/review");
            Files.createDirectories(d);
            Files.writeString(d.resolve(order.get(0) + ".error"), cf2 + "\n");
            Files.writeString(d.resolve(order.get(1) + ".error"), cf2f + "\n");
            Files.writeString(d.resolve(order.get(2) + ".error"), link + "\n");
            RunCatalog.DumpFailures read = RunCatalog.dumpFailures("lift", d.getParent().getParent(), false);
            check("the dump of a lift patch with CF2's decided parts (" + order.get(0) + ", " + order.get(1) + ") beside an internal-failure part ("
                    + order.get(2) + ") is a harness error by that part", reading(read.problem(), link).equals("harness"), "reads " + read.problem());
            RunCatalog.DumpFailures control = RunCatalog.dumpFailures("lift", d.getParent().getParent(), true);
            check("a control's dump with it stops the run (" + String.join("", order) + ")", control.problem() != null && control.problem().contains(link), "reads " + control.problem());
        }
        String out = "tests/fixtures/review/x/A.java:1: " + cf2 + "\ntests/fixtures/review/x/C.java:1: " + link + "\ntests/fixtures/review/x/B.java:1: " + cf2f
                + "\n4 method(s) in 3 unit(s): 1 pass, 0 fail, 0 not modeled, 3 error(s); 40 row(s), 0 mismatch(es); 0 memoized\n";
        check("a diff run with CF2's decided parts beside an internal-failure part reads harness",
                reading(RunCatalog.suiteProblem(mutant("lift"), smoke, out), link).equals("harness"), "reads " + RunCatalog.suiteProblem(mutant("lift"), smoke, out));
    }

    /**
     * The long run (decision "M5-F3b-f3", item 3): a suite's output with an internal-failure part is a harness error beside any other
     * line, a mismatch or CF2's decided lines included; never caught, never kept. Each judge of the run: a patch's, a rewrite's, a
     * replacement's.
     */
    static void kept(Path dump, RunCatalog.Suite smoke) throws Exception {
        String cf2 = line(dump, "Cf2Method");
        for (String stem : List.of("LinkTool", "LiftCrashOther", "EmitCrash")) {
            String crash = line(dump, stem);
            String out = "tests/fixtures/review/x/A.java:1: " + cf2 + "\ntests/fixtures/review/x/C.java:1: " + crash + "\n"
                    + "p.A#f(I)I (javac/p): fail: 3 mismatch(es)\n"
                    + "3 method(s) in 2 unit(s): 0 pass, 1 fail, 0 not modeled, 2 error(s); 40 row(s), 3 mismatch(es); 0 memoized\n";
            RunCatalog.Result r = new RunCatalog.Result(1, out);
            String component = stem.startsWith("Emit") ? "emit" : "lift";
            RunCatalog.Verdict patch = RunCatalog.judgePatch(mutant(component), List.of(smoke), List.of(r), 5, 1);
            RunCatalog.Mutant rewrite = new RunCatalog.Mutant("review-rewrite", "structure", "", "ir-rewrite", "", "", "diff:smoke", "drop-else", "", "");
            RunCatalog.Verdict rw = RunCatalog.judge(rewrite, smoke, r, new RunCatalog.Matched("ir-rewrite:drop-else", 2, 1, 1, 0), 1);
            RunCatalog.Mutant runtime = new RunCatalog.Mutant("review-runtime", "runtime", "Java.okop", "replace-def", "def Java.okop (a : Int) : Int := a", "", "diff:smoke", null, "", "");
            RunCatalog.Verdict one = RunCatalog.judgeOne(runtime, smoke, "smoke", r, 1);
            for (var v : List.of(patch, rw, one)) {
                check("the long run's " + v.m().kind() + " judge: a diff with CF2's decided part, the part \"" + crash + "\" and 3 mismatches is a harness error, never kept",
                        v.status().equals("harness error") && !RunCatalog.KEPT.contains(v.status()), "status " + v.status() + ": " + v.detail());
            }
            check("the suite reading of that output (" + stem + ") is a harness error", RunCatalog.suiteOutcome(smoke, r) == RunCatalog.Outcome.HARNESS_ERROR,
                    "reads " + RunCatalog.suiteOutcome(smoke, r));
        }
    }
}
