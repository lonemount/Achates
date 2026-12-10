package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Random;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * A caller of a callee that cannot have a model is not translated, and section 7 step 3 (L19, "steps 1 to 3 still look at it") still
 * asks the structurer about its blocks: {@code IRREDUCIBLE_CFG} is a reason of such a method beside {@code UNKNOWN_EXTERNAL}, at the
 * offset that 13.2 names for the graph of its blocks after jump threading (13.1).
 *
 * <p>The oracle is a twin. Each call of such a callee has a twin of the same length that has the same effect on the stack and one
 * statement (an {@code iinc}, or a call of a callee that has a model), so the twin is translated and structured as the method would be
 * if its callees had models; the caller must be refused for {@code IRREDUCIBLE_CFG} exactly when its twin is, at the same offset, and
 * for nothing else but one {@code UNKNOWN_EXTERNAL} at each call. The graphs are random, with blocks that are only a call (which a
 * wrong shape would thread away), blocks that have no statement and arms to anywhere, so many are irreducible.
 */
@Tag("fast")
class UntranslatedCallerTest {
    private static Ir.Method run(String listing, String entry, boolean closure) throws Exception {
        Map<String, byte[]> classes = Listing.assemble(listing);
        Ir.Document doc = Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(entry), Ir.Compiler.assembler, closure, Structurer::structure, Lifter.Dialect.M3);
        return doc.methods().stream().filter(m -> m.id().equals(entry)).findFirst().orElseThrow();
    }

    private static List<String> reasons(Ir.Method m) {
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : assertInstanceOf(Ir.Refused.class, m).reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    /** The class {@code r/R}: the callees of every signature that the tests call, each of them a method that returns at once. */
    private static final String CALLEES = """
            .method public static v ()V
              return
            .end
            .method public static u (I)V
              return
            .end
            .method public static i ()I
              iconst_0
              ireturn
            .end
            .method public static l ()J
              lconst_0
              lreturn
            .end
            .method public static f ()F
              fconst_0
              freturn
            .end
            .method public static d ()D
              dconst_0
              dreturn
            .end
            .method public static c ()C
              iconst_0
              ireturn
            .end
            .method public static r ()Ljava/lang/Object;
              aconst_null
              areturn
            .end
            """;

    /** Two entries into the loop A/B (13.2: irreducible) with {@code call} in the block B, the shape of the reviewer's {@code IrreducibleCaller.asm}. */
    private static String twoEntryLoop(String call) {
        return """
                .class r/R 49
                .method public static m (I)I
                  iload_0
                  ifeq B
                A:
                  iinc 0 -1
                  iload_0
                  ifle R
                B:
                """ + call + """
                  iinc 0 -1
                  iload_0
                  ifgt A
                R:
                  iload_0
                  ireturn
                .end
                """ + CALLEES;
    }

    private static String oneEntryLoop(String call) {
        return """
                .class r/R 49
                .method public static m (I)I
                A:
                  iinc 0 -1
                """ + call + """
                  iload_0
                  ifgt A
                  iload_0
                  ireturn
                .end
                """ + CALLEES;
    }

    private static final String M = "r.R#m(I)I";

    // ---- the case of the review: the same reasons whether or not the callee has a model ----

    @Test
    void aCallerOfAVoidCalleeWithAnIrreducibleGraphHasBothReasonsAsItsTwinWithAModeledCalleeHasItsOwn() throws Exception {
        assertEquals(List.of("IRREDUCIBLE_CFG@4", "UNKNOWN_EXTERNAL:r.R#v()V@11"), reasons(run(twoEntryLoop("  invokestatic r/R v ()V\n"), M, true)));
        assertEquals(List.of("IRREDUCIBLE_CFG@4", "UNKNOWN_EXTERNAL:java.lang.System#gc()V@11"), reasons(run(twoEntryLoop("  invokestatic java/lang/System gc ()V\n"), M, true)));
        // the callee has a model (an int method of the class): the caller is translated, and has the one reason
        assertEquals(List.of("IRREDUCIBLE_CFG@4"), reasons(run(twoEntryLoop("  invokestatic r/R i ()I\n  pop\n"), M, true)));
        // and without the closure the callee has none, and the reasons are the two again
        assertEquals(List.of("IRREDUCIBLE_CFG@4", "UNKNOWN_EXTERNAL:r.R#i()I@11"), reasons(run(twoEntryLoop("  invokestatic r/R i ()I\n  pop\n"), M, false)));
    }

    @Test
    void aReducibleCallerOfAVoidCalleeHasTheCalleesReasonAlone() throws Exception {
        assertEquals(List.of("UNKNOWN_EXTERNAL:r.R#v()V@3"), reasons(run(oneEntryLoop("  invokestatic r/R v ()V\n"), M, true)));
    }

    /** Each signature that no model has, the call as it is written, and the twin that is translated (the same length and effect). */
    private static final String[][] CALLS = {
        {"  invokestatic r/R v ()V\n", "  iinc 0 1\n"},
        {"  iload_0\n  invokestatic r/R u (I)V\n", "  iload_0\n  iload_0\n  iadd\n  istore_1\n"},
        {"  invokestatic r/R r ()Ljava/lang/Object;\n  pop\n", "  invokestatic r/R i ()I\n  pop\n"},
        {"  invokestatic r/R f ()F\n  pop\n", "  invokestatic r/R i ()I\n  pop\n"},
        {"  invokestatic r/R d ()D\n  pop2\n", "  invokestatic r/R l ()J\n  pop2\n"},
        {"  invokestatic r/R c ()C\n  istore_1\n", "  invokestatic r/R i ()I\n  istore_1\n"},
        {"  invokestatic r/R r ()Ljava/lang/Object;\n  invokestatic r/R r ()Ljava/lang/Object;\n  swap\n  pop\n  pop\n",
            "  invokestatic r/R i ()I\n  invokestatic r/R i ()I\n  swap\n  pop\n  pop\n"},
        {"  invokestatic r/R d ()D\n  dup2\n  pop2\n  pop2\n", "  invokestatic r/R l ()J\n  dup2\n  pop2\n  pop2\n"},
    };

    @Test
    void everySignatureOfACalleeThatHasNoModelGivesTheVerdictOfItsTwin() throws Exception {
        for (String[] call : CALLS) {
            for (boolean loop : new boolean[] {false, true}) {
                String variant = loop ? twoEntryLoop(call[0]) : oneEntryLoop(call[0]);
                String twin = loop ? twoEntryLoop(call[1]) : oneEntryLoop(call[1]);
                List<String> v = reasons(run(variant, M, true));
                int unknown = sites(call[0]);
                if (loop) {
                    assertEquals("IRREDUCIBLE_CFG@4", v.get(0), call[0]);
                    assertEquals(List.of("IRREDUCIBLE_CFG@4"), reasons(run(twin, M, true)), "the twin of " + call[0]);
                    assertEquals(1 + unknown, v.size(), v.toString());
                } else {
                    assertEquals(unknown, v.size(), v.toString());
                    assertInstanceOf(Ir.Lifted.class, run(twin, M, true), "the twin of " + call[0]);
                }
                assertTrue(v.stream().skip(loop ? 1 : 0).allMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:r.R#")), v.toString());
            }
        }
    }

    // ---- random graphs ----

    /** One piece of a block: the text of the variant, and of the twin; {@code calls} counts the calls with no model in the variant. */
    private record Piece(String variant, String twin, int calls) {}

    private static final List<Piece> PIECES = new ArrayList<>();

    /** The number of calls in a piece of text: each is a reason of 7.1 when its callee has no model. */
    private static int sites(String text) {
        return text.split("invokestatic", -1).length - 1;
    }

    static {
        PIECES.add(new Piece("", "", 0));
        PIECES.add(new Piece("  iload_0\n  pop\n", "  iload_0\n  pop\n", 0));
        PIECES.add(new Piece("  iinc 0 1\n", "  iinc 0 1\n", 0));
        PIECES.add(new Piece("  iconst_1\n  iconst_2\n  swap\n  pop\n  pop\n", "  iconst_1\n  iconst_2\n  swap\n  pop\n  pop\n", 0));
        for (String[] call : CALLS) {
            PIECES.add(new Piece(call[0], call[1], sites(call[0])));
        }
    }

    /** A random control-flow graph of {@code n} blocks, as text: the variant, the twin, and the number of calls with no model. */
    private record Program(String variant, String twin, int calls) {}

    private static final String[] BRANCHES = {"ifeq", "ifne", "iflt", "ifge", "ifgt", "ifle"};

    /** Null when some block is not reached from the first (step 2 would refuse the method for dead code, which is not what is tested). */
    private static Program program(Random rnd) {
        int n = 3 + rnd.nextInt(6);
        List<StringBuilder> variant = new ArrayList<>();
        List<StringBuilder> twin = new ArrayList<>();
        List<List<Integer>> arms = new ArrayList<>();
        int calls = 0;
        for (int k = 0; k < n; k++) {
            StringBuilder v = new StringBuilder("L" + k + ":\n");
            StringBuilder t = new StringBuilder("L" + k + ":\n");
            List<Integer> a = new ArrayList<>();
            int pieces = rnd.nextInt(3);
            for (int p = 0; p < pieces; p++) {
                Piece piece = PIECES.get(rnd.nextInt(PIECES.size()));
                v.append(piece.variant());
                t.append(piece.twin());
                calls += piece.calls();
            }
            int kind = rnd.nextInt(10);
            if (kind < 3) { // goto
                int target = rnd.nextInt(n);
                v.append("  goto L").append(target).append('\n');
                t.append("  goto L").append(target).append('\n');
                a.add(target);
            } else if (kind < 9 && k + 1 < n) { // conditional branch, falls into the next block
                int target = rnd.nextInt(n);
                String branch = "  iload_0\n  " + BRANCHES[rnd.nextInt(BRANCHES.length)] + " L" + target + "\n";
                v.append(branch);
                t.append(branch);
                a.add(target);
                a.add(k + 1);
            } else if (kind < 9 || k + 1 == n) {
                v.append("  iload_0\n  ireturn\n");
                t.append("  iload_0\n  ireturn\n");
            } else { // falls into the next block
                a.add(k + 1);
            }
            variant.add(v);
            twin.add(t);
            arms.add(a);
        }
        boolean[] reached = new boolean[n];
        List<Integer> work = new ArrayList<>(List.of(0));
        reached[0] = true;
        while (!work.isEmpty()) {
            for (int t : arms.get(work.remove(work.size() - 1))) {
                if (!reached[t]) {
                    reached[t] = true;
                    work.add(t);
                }
            }
        }
        for (boolean r : reached) {
            if (!r) {
                return null;
            }
        }
        if (calls == 0) {
            return null;
        }
        return new Program(wrap(variant), wrap(twin), calls);
    }

    private static String wrap(List<StringBuilder> blocks) {
        StringBuilder out = new StringBuilder(".class r/R 49\n.method public static m (I)I\n");
        blocks.forEach(out::append);
        out.append(".end\n").append(CALLEES);
        return out.toString();
    }

    @Test
    void aCallerThatIsNotTranslatedIsRefusedForIrreducibleCfgExactlyWhenItsTwinIsAndAtTheSameOffset() throws Exception {
        Random rnd = new Random(20261002L);
        int irreducible = 0;
        int reducible = 0;
        int threaded = 0; // programs with a block that is only a goto: threading is part of what the shape must get right
        for (int tried = 0; irreducible + reducible < 300 && tried < 20000; tried++) {
            Program p = program(rnd);
            if (p == null) {
                continue;
            }
            Ir.Method twin = run(p.twin(), M, true);
            Ir.Method variant = run(p.variant(), M, true);
            List<String> v = reasons(variant);
            List<String> unknown = v.stream().filter(r -> r.startsWith("UNKNOWN_EXTERNAL:")).toList();
            List<String> others = v.stream().filter(r -> !r.startsWith("UNKNOWN_EXTERNAL:")).toList();
            assertEquals(p.calls(), unknown.size(), p.variant() + "\n" + v);
            int previous = -1;
            for (String r : v) {
                int at = Integer.parseInt(r.substring(r.indexOf('@') + 1));
                assertTrue(at >= previous, "V-RSN-2: the reasons ascend by offset: " + v);
                previous = at;
            }
            if (twin instanceof Ir.Refused) {
                assertEquals(reasons(twin), others, "the verdict of the twin\n" + p.variant() + "\n" + p.twin());
                irreducible++;
            } else {
                assertEquals(List.of(), others, "a reducible caller has the reasons of its calls alone\n" + p.variant());
                reducible++;
            }
            if (p.variant().contains("goto") && p.variant().matches("(?s).*L\\d+:\\n  goto.*")) {
                threaded++;
            }
        }
        assertTrue(irreducible >= 40, "irreducible graphs in the sample: " + irreducible);
        assertTrue(reducible >= 40, "reducible graphs in the sample: " + reducible);
        assertTrue(threaded >= 40, "graphs with a block that is only a goto: " + threaded);
    }
}
