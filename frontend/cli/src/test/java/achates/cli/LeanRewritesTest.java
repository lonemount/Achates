package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** The Lean rewrites of {@code docs/notes/mutation.md} on text in the shape of {@code docs/naming.md}, and the options that carry them. */
@Tag("fast")
class LeanRewritesTest {
    @TempDir Path tmp;

    /** What the emitter writes for a loop with two exits called from a method, and a loop with three (docs/naming.md, "Control flow (M2)"). */
    private static final String FUNS = String.join("\n",
            "import AchatesExec",
            "",
            "-- q.C#f(II)I loop 1",
            "def q.C.f.loop1 (m : _root_.JInt) (s : _root_.JInt) (k : _root_.JInt) (j : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.JInt × _root_.Nat) := do",
            "  if _root_.Java.icmpge j m then",
            "    .ok (s, k, 0)",
            "  else",
            "    let s := _root_.Java.iadd s j",
            "    .ok (_root_.Java.iadd s 1#32, 0#32, 1)",
            "",
            "-- q.C#f(II)I loop 0",
            "def q.C.f.loop0 (n : _root_.JInt) (m : _root_.JInt) (s : _root_.JInt) (i : _root_.JInt) : _root_.JResult _root_.JInt := do",
            "  if _root_.Java.icmpge i n then",
            "    .ok s",
            "  else",
            "    let k := 1#32",
            "    let (s, k, tag2) ← _root_.q.C.f.loop1 m s k 0#32",
            "    if tag2 = 0 then",
            "      q.C.f.loop0 n m s i",
            "    else",
            "      .ok s",
            "partial_fixpoint",
            "",
            "-- q.C#g(I)I loop 0",
            "def q.C.g.loop0 (n : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.Nat) := do",
            "  if _root_.Java.icmpge n 0#32 then",
            "    .ok (n, 2)",
            "  else",
            "    .ok (n, 0)",
            "partial_fixpoint",
            "",
            "-- q.C#g(I)I (javac)",
            "def q.C.g (n : _root_.JInt) : _root_.JResult _root_.JInt := do",
            "  let (n, tag1) ← _root_.q.C.g.loop0 n",
            "  if tag1 = 0 then",
            "    .ok n",
            "  else if tag1 = 1 then",
            "    .ok 1#32",
            "  else",
            "    .ok 2#32",
            "");

    private static Map<String, String> files() {
        Map<String, String> m = new LinkedHashMap<>();
        m.put("Funs.lean", FUNS);
        m.put("Types.lean", "import AchatesExec\n-- tag0 = 0\n");
        return m;
    }

    @Test
    void exitTagSwapExchangesTheTestsOfExits0And1WhereALoopIsCalledAndNowhereElse() {
        LeanRewrites.Applied a = LeanRewrites.apply(files(), "exit-tag-swap");
        assertEquals(2, a.places());
        assertEquals(1, a.filesChanged());
        String want = FUNS.replace("    if tag2 = 0 then", "    if tag2 = 1 then")
                .replace("  if tag1 = 0 then\n    .ok n\n  else if tag1 = 1 then", "  if tag1 = 1 then\n    .ok n\n  else if tag1 = 0 then");
        assertEquals(want, a.files().get("Funs.lean"));
        assertEquals(files().get("Types.lean"), a.files().get("Types.lean"));
    }

    @Test
    void exitTagSwapIsNotApplicableToALoopWithOneExitAndTestsOfTags10() {
        String one = "def a.b.f (n : _root_.JInt) : _root_.JResult _root_.JInt := do\n  let s ← _root_.a.b.f.loop0 n\n  .ok s\n";
        String ten = "def a.b.f (n : _root_.JInt) : _root_.JResult _root_.JInt := do\n  let (s, tag1) ← _root_.a.b.f.loop0 n\n  if tag1 = 10 then\n    .ok s\n  else\n    .ok s\n";
        LeanRewrites.Applied a = LeanRewrites.apply(Map.of("Funs.lean", one + ten), "exit-tag-swap");
        assertEquals(0, a.places());
        assertEquals(one + ten, a.files().get("Funs.lean"));
    }

    @Test
    void tupleSwapExchangesTheFirstTwoComponentsOfTheSameTypeAtEachExitOfALoopFunction() {
        LeanRewrites.Applied a = LeanRewrites.apply(files(), "tuple-swap");
        assertEquals(2, a.places());
        // loop1 returns (JInt × JInt × Nat): its two ints are exchanged at both exits; loop0 (a single int) and g.loop0 (one int and the tag) have no pair
        String want = FUNS.replace("    .ok (s, k, 0)", "    .ok (k, s, 0)").replace("    .ok (_root_.Java.iadd s 1#32, 0#32, 1)", "    .ok (0#32, _root_.Java.iadd s 1#32, 1)");
        assertEquals(want, a.files().get("Funs.lean"));
    }

    @Test
    void tupleSwapLeavesAnExitWhoseTwoComponentsAreTheSameTextAndAMethodWhoseResultIsATuple() {
        String text = "def a.f.loop0 (x : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.JInt × _root_.Nat) := do\n  .ok (0#32, 0#32, 1)\n"
                + "partial_fixpoint\n\ndef a.f (x : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.JInt) := do\n  .ok (x, 0#32)\n";
        LeanRewrites.Applied a = LeanRewrites.apply(Map.of("Funs.lean", text), "tuple-swap");
        assertEquals(0, a.places());
        assertEquals(text, a.files().get("Funs.lean"));
    }

    @Test
    void tupleSwapSplitsAtTheCommasOutsideParentheses() {
        assertEquals(List.of("(a, b)", "c", "f (x, y) z"), LeanRewrites.split("(a, b), c, f (x, y) z", ", "));
        String text = "def a.f.loop0 (x : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.JInt × _root_.Nat) := do\n  .ok (_root_.Java.iadd (x, y) 1#32, x, 1)  -- line 4\n";
        LeanRewrites.Applied a = LeanRewrites.apply(Map.of("Funs.lean", text), "tuple-swap");
        assertEquals(1, a.places());
        assertTrue(a.files().get("Funs.lean").contains("  .ok (x, _root_.Java.iadd (x, y) 1#32, 1)  -- line 4"), a.files().get("Funs.lean"));
    }

    @Test
    void anUnknownRewriteIsRefused() {
        try {
            LeanRewrites.apply(files(), "swap-everything");
            throw new AssertionError("an unknown rewrite is refused");
        } catch (IllegalArgumentException e) {
            assertTrue(e.getMessage().contains("no lean-rewrite swap-everything"), e.getMessage());
        }
    }

    // ---- the options of `achates lean`

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString(), err.toString());
    }

    /** One method with an {@code if} that has two arms, so that {@code swap-arms} has a place and the Lean text has a branch to show it. */
    private Path document() throws IOException {
        Path ir = tmp.resolve("ir.json");
        Files.writeString(ir, String.join("\n",
                "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f(II)I\",\"compiler\":\"javac\",",
                "\"params\":[{\"name\":\"n\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false},{\"name\":\"m\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],",
                "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[{\"name\":\"r\",\"type\":\"I\"}],",
                "\"body\":[{\"k\":\"assign\",\"local\":\"r\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}},",
                "{\"k\":\"if\",\"cond\":{\"k\":\"cmp\",\"op\":\"icmplt\",\"left\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"n\"}},\"right\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"m\"}}},",
                "\"then\":[{\"k\":\"assign\",\"local\":\"r\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"1\"}}],",
                "\"else\":[{\"k\":\"assign\",\"local\":\"r\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"2\"}}]},",
                "{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"r\"}}}]}]}"));
        return ir;
    }

    private Result lean(String out, String... more) throws IOException {
        Path ir = document();
        Path manifest = tmp.resolve("ir.manifest.json");
        Result checked = run("check", ir.toString(), "--out", manifest.toString());
        assertEquals(0, checked.exit(), checked.err());
        String[] args = new String[more.length + 7];
        args[0] = "lean";
        args[1] = ir.toString();
        args[2] = "--manifest";
        args[3] = manifest.toString();
        args[4] = "--out";
        args[5] = tmp.resolve(out).toString();
        args[6] = "--lean-dir=" + Path.of(System.getProperty("achates.lean.dir"));
        System.arraycopy(more, 0, args, 7, more.length);
        return run(args);
    }

    @Test
    void anIrRewriteChangesTheLeanThatIsWrittenAndTheReportSaysWhatItMatched() throws IOException {
        Result base = lean("plain");
        assertEquals(0, base.exit(), base.err());
        Path report = tmp.resolve("report");
        Result r = lean("swapped", "--ir-rewrite", "swap-arms", "--rewrite-report", report.toString());
        assertEquals(0, r.exit(), r.err());
        assertEquals("rewrite=ir-rewrite:swap-arms places=1 units=1 changed=1 skipped=0\n", Files.readString(report));
        String plain = Files.readString(tmp.resolve("plain/Funs.lean"));
        String swapped = Files.readString(tmp.resolve("swapped/Funs.lean"));
        assertFalse(plain.equals(swapped));
        assertTrue(plain.contains("Java.icmplt n m") && swapped.contains("Java.icmplt n m"), "the condition is kept");
        assertTrue(plain.indexOf("1#32") < plain.indexOf("2#32") && swapped.indexOf("2#32") < swapped.indexOf("1#32"), swapped);
        // nothing else of the package differs
        for (String f : List.of("Types.lean", "Consts.lean", "Bridge.lean", "Main.lean", "lakefile.toml")) {
            assertEquals(Files.readString(tmp.resolve("plain").resolve(f)).replace(tmp.resolve("plain").toString(), "@"), Files.readString(tmp.resolve("swapped").resolve(f)).replace(tmp.resolve("swapped").toString(), "@"), f);
        }
    }

    @Test
    void aRewriteThatMatchesNothingWritesTheSameBytesAndSaysSoInTheReport() throws IOException {
        Path report = tmp.resolve("report");
        Result base = lean("plain");
        assertEquals(0, base.exit(), base.err());
        Result r = lean("same", "--lean-rewrite", "tuple-swap", "--rewrite-report", report.toString());
        assertEquals(0, r.exit(), r.err());
        assertEquals("rewrite=lean-rewrite:tuple-swap places=0 units=0 changed=0 skipped=0\n", Files.readString(report));
        assertEquals(Files.readString(tmp.resolve("plain/Funs.lean")), Files.readString(tmp.resolve("same/Funs.lean")));
    }

    @Test
    void anUnknownRewriteNameIsAUsageErrorAndWritesNothing() throws IOException {
        Result r = lean("out", "--ir-rewrite", "nonsense");
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("no rewrite nonsense"), r.err());
        assertFalse(Files.exists(tmp.resolve("out")));
    }
}
