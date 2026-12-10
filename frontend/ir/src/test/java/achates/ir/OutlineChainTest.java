package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * A chain of outlines (3.5): outline i runs outline i + 1 at the deepest level of its own nest. V-SYN-3 allows 65,536
 * outlines and V-NEST-1 32 levels in each, so a valid method has up to two million levels of statements along one
 * chain, and no rule says otherwise: the validator has to follow it with a stack of its own (M3-R2, finding 1). The
 * tests run on a stack of 256 KiB, which a walk that recurses along the chain overflows at a few hundred levels.
 */
@Tag("fast")
class OutlineChainTest {
    private static final String LOAD_D = ControlFlowTest.load("d");
    private static final String LOAD_T = ControlFlowTest.load("t");

    /** {@code levels} switches (empty {@code cases}), each with the next in its {@code default}, and {@code innermost} in the last. */
    private static String nest(int levels, String innermost) {
        StringBuilder open = new StringBuilder();
        for (int i = 0; i < levels; i++) {
            open.append("{\"k\":\"switch\",\"selector\":").append(DeepDocs.LOAD_A).append(",\"cases\":[],\"default\":[");
        }
        return open + innermost + "]}".repeat(levels);
    }

    private static String outlined(int id) {
        return "{\"k\":\"outlined\",\"outline\":" + id + "}";
    }

    /**
     * {@code d := b; check.divisor d; <chain>; return a / d + t} (or {@code return a / d}), the chain being {@code outlines}
     * outlines of {@code levels} switches each, the last one assigning {@code assigned}: {@code t} (a local only the chain
     * assigns, used after it) or {@code d} (the divisor of the division after the check).
     */
    static String chain(int outlines, int levels, String assigned) {
        boolean t = assigned.equals("t");
        List<String> outlineList = new ArrayList<>();
        for (int i = 0; i < outlines; i++) {
            String innermost = i + 1 < outlines ? outlined(i + 1) : ControlFlowTest.assign(assigned, DeepDocs.LOAD_A);
            outlineList.add("{\"id\":" + i + ",\"body\":[" + nest(levels, innermost) + "]}");
        }
        String div = "{\"k\":\"binop\",\"op\":\"idiv\",\"left\":" + DeepDocs.LOAD_A + ",\"right\":" + LOAD_D + "}";
        String value = t ? "{\"k\":\"binop\",\"op\":\"iadd\",\"left\":" + div + ",\"right\":" + LOAD_T + "}" : div;
        String body = String.join(",",
                ControlFlowTest.assign("d", ControlFlowTest.load("b")),
                "{\"k\":\"check.divisor\",\"divisor\":" + LOAD_D + "}",
                nest(levels, outlined(0)),
                ControlFlowTest.ret(value));
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f(II)I\",\"compiler\":\"javac\","
                + "\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false},{\"name\":\"b\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[{\"name\":\"d\",\"type\":\"I\"}" + (t ? ",{\"name\":\"t\",\"type\":\"I\"}" : "") + "],"
                + "\"body\":[" + body + "],\"outlines\":[" + String.join(",", outlineList) + "]}]}\n";
    }

    private static <T> T onSmallStack(java.util.function.Supplier<T> r) throws Throwable {
        AtomicReference<Object> result = new AtomicReference<>();
        Thread t = new Thread(null, () -> {
            try {
                result.set(r.get());
            } catch (Throwable x) {
                result.set(x);
            }
        }, "small-stack", 256 * 1024);
        t.start();
        t.join();
        if (result.get() instanceof Throwable x) {
            throw x;
        }
        @SuppressWarnings("unchecked")
        T value = (T) result.get();
        return value;
    }

    private static List<String> rules(String text) throws Throwable {
        byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
        return onSmallStack(() -> IrValidator.validate(bytes).stream().map(IrError::rule).toList());
    }

    @Test
    void aLongChainOfFullOutlinesIsValid() throws Throwable {
        // 400 outlines of 31 switches and the outlined statement at level 32: 12,400 levels of statements along the chain
        String text = chain(400, 31, "t");
        assertEquals(List.of(), rules(text));
        // the document reads and writes back, on the stack of the caller too
        byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
        assertEquals(List.of(), onSmallStack(() -> {
            try {
                return IrValidator.validate(IrWriter.write(IrReader.read(bytes)));
            } catch (IrException e) {
                throw new AssertionError(e);
            }
        }));
    }

    @Test
    void theChainIsTheChainOfTheLevelsOfEveryOutline() throws Throwable {
        for (int[] ol : new int[][] {{1, 1}, {1, 31}, {2, 31}, {50, 1}, {50, 31}, {300, 7}}) {
            assertEquals(List.of(), rules(chain(ol[0], ol[1], "t")), ol[0] + " outlines of " + ol[1] + " levels");
        }
    }

    @Test
    void anAssignmentAtTheEndOfTheChainIsSeenByTheGuardOfTheDivision() throws Throwable {
        // d is checked before the chain and divided by after it; the last outline assigns d: V-DIV-1, once
        assertEquals(List.of("V-DIV-1"), rules(chain(1, 3, "d")));
        assertEquals(List.of("V-DIV-1"), rules(chain(400, 31, "d")));
    }

    @Test
    void aLocalAssignedAtTheEndOfTheChainIsAssignedAfterIt() throws Throwable {
        // t is assigned only at the end of the last outline and used after the chain (V-USE-2 holds), at any length;
        // a chain that ends without assigning it would leave the use unassigned
        assertEquals(List.of(), rules(chain(400, 31, "t")));
        String text = chain(3, 4, "t");
        String lastAssign = ControlFlowTest.assign("t", DeepDocs.LOAD_A);
        // replace the assignment of t by one of d: t is then never assigned (V-LOC-1) and its use is not assigned on a path (V-USE-2)
        String broken = text.replace(lastAssign, ControlFlowTest.assign("d", DeepDocs.LOAD_A));
        assertTrue(broken.length() < text.length() + 10 && !broken.equals(text));
        List<String> rules = rules(broken);
        assertTrue(rules.contains("V-USE-2") && rules.contains("V-LOC-1"), rules.toString());
    }

    @Test
    void aChainThatCyclesIsRefusedNotFollowedForever() throws Throwable {
        // outline 0 runs outline 1 and outline 1 runs outline 0, and body runs outline 0 between the check of d and its use
        // as a divisor (the guard asks what the outlined statement writes): the walks cut the cycle, and V-OUT-1 says it
        String div = "{\"k\":\"binop\",\"op\":\"idiv\",\"left\":" + DeepDocs.LOAD_A + ",\"right\":" + LOAD_D + "}";
        String cyc = "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f(II)I\",\"compiler\":\"javac\","
                + "\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false},{\"name\":\"b\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[{\"name\":\"d\",\"type\":\"I\"}],"
                + "\"body\":[" + ControlFlowTest.assign("d", ControlFlowTest.load("b")) + ",{\"k\":\"check.divisor\",\"divisor\":" + LOAD_D + "}," + outlined(0) + "," + ControlFlowTest.ret(div) + "],"
                + "\"outlines\":[{\"id\":0,\"body\":[" + outlined(1) + "]},{\"id\":1,\"body\":[" + outlined(0) + "]}]}]}\n";
        List<String> rules = rules(cyc);
        assertTrue(rules.contains("V-OUT-1"), rules.toString());
    }
}
