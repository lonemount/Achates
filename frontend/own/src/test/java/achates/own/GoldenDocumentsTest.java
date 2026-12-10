package achates.own;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.JsonTree;
import java.math.BigInteger;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The checker over every IR document of the goldens (the lifter's output for the fixtures, tests/fixtures/expected/ir): it reads each, and what it says
 * about a method that has no reference type is what docs/ownership.md says: no rule of sections 4 to 6 applies to a scalar, so a lifted method is accepted
 * (its callees are lifted too, V-CALL-2) and reads and writes nothing, with two exceptions.
 * A method with a function in a mutual block above the bound (section 7, "Mutual-block bound"; decision "C2-T1v", item (b)) is rejected with
 * FIXPOINT_BLOCK without a line: its detail names the block's first function and gives counts that lie above the bound. This one rule is held on
 * every method, with references or without: the reason passes only on the methods that the fixtures' headers and tests/fixtures/CATALOG.md
 * section 3.17 give it to, and each of them has it. In those fixtures a method has one such block and no marker, so the reason stands alone (a
 * method of two such blocks has a reason for each, and a marker record has its entry-only reason and its closure reasons beside it, section 7:
 * a fixture of either kind needs its own expectation here).
 * A method with a callee outside S* (section 8, "Callees") has UNKNOWN_EXTERNAL reasons only, each naming a method of the document that has no
 * callable model. A method has a callable model when it is accepted, or is a marker method whose entry has the entry-only reason alone (section
 * 5.1: a marker in S*; a marker method's entry is REJECTED and has that reason once, in S* or not). These are the methods of the checker's own
 * callable map and resolutions, from which the emitter writes a marker's function. S* is the largest set: every method that is rejected through
 * its callees only, with references or without (its reasons, a marker's entry-only reason aside, are all UNKNOWN_EXTERNAL), reaches by its calls
 * one that is rejected for a reason of its own (a lifted method with another reason); methods that only call each other are a callable cycle and
 * do not pass.
 * The calls are read from the document's own text, not from the manifest (the checker's closure, its reasons and its `callees` come from one
 * scan of the calls, so none of them holds another): a method with a callable model calls methods with a callable model only. On a lifted method
 * every UNKNOWN_EXTERNAL is the checker's and stands for a call of a method of the document without a callable model, by the callee's id as a
 * detail spells it (section 7), at the line of the call's statement. Section 8 gives it to two kinds of method, which have exactly one for each
 * such call: an ordinary method rejected through its callees only, and a marker record, with reasons of its own or without. An ordinary method
 * with a reason of its own has none: the closure adds none to it.
 * A refused method is rejected with the lifter's reasons as they are.
 * From M4, an accepted constructor returns fresh, and its receiver is the result rather than a borrowed parameter (section 8).
 */
@Tag("fast")
class GoldenDocumentsTest {
    private static boolean scalar(Ir.Lifted l) {
        return l.params().stream().noneMatch(p -> p.type().isReference()) && l.locals().stream().noneMatch(x -> x.type().isReference())
                && !l.ret().type().isReference();
    }

    // C2-T1x's fixture headers and CATALOG.md section 3.17 give the verdict and shape independently of the manifest: the fifteen fixtures with a
    // block above the bound, six without a reference type and nine with an array parameter.
    // The loop blocks belong to run. In each ring or cycle its members are in the same block, and entry calls the first from outside it
    // (in MutualBoundThroughPast through mid).
    // One method of such a fixture has one reason: its code, and what its detail says. For FIXPOINT_BLOCK, the block's first function; n and a are
    // the block's n (and R) and A where the catalog's shape gives them, or -1. For UNKNOWN_EXTERNAL, the callee's id.
    private record Expected(String code, String detail, long n, long a) {}

    private static final Pattern BLOCK_DETAIL = Pattern.compile("(.+): n=(\\d+), R=(\\d+), N=(\\d+), Q=(\\d+), P=(\\d+), A=(\\d+)");

    // Section 7: the detail names the first function and gives n, R, N, Q, P and A, and the block is above
    // J / 16,384 + N / 16,384 + Q / 8,388,608 + P / 1,048,576 + A / 131,072 <= 1, J = nR.
    private static void assertBlockDetail(Expected expected, Optional<String> detail, String where) {
        Matcher d = BLOCK_DETAIL.matcher(detail.orElse(""));
        assertTrue(d.matches(), where + ": the detail is " + detail);
        assertEquals(expected.detail(), d.group(1), where + ": the block's first function");
        BigInteger[] v = new BigInteger[7];
        for (int i = 2; i <= 7; i++) {
            v[i - 1] = new BigInteger(d.group(i));
        }
        BigInteger sum = v[1].multiply(v[2]).add(v[3]).multiply(BigInteger.valueOf(512)).add(v[4]).add(v[5].multiply(BigInteger.valueOf(8)))
                .add(v[6].multiply(BigInteger.valueOf(64)));
        assertTrue(sum.compareTo(BigInteger.valueOf(8_388_608)) > 0, where + ": the counts of the detail lie within the bound: " + detail);
        if (expected.n() >= 0) {
            assertEquals(BigInteger.valueOf(expected.n()), v[1], where + ": n");
            assertEquals(BigInteger.valueOf(expected.n()), v[2], where + ": R");
            assertEquals(BigInteger.valueOf(expected.a()), v[6], where + ": A");
        }
    }

    private static Map<String, Expected> blockFixtureReasons(Path golden) {
        String file = golden.getFileName().toString();
        String stem = file.replace(".ir.json", "");
        String owner = "ownership." + stem + (golden.startsWith("kotlinc") ? "Kt" : "");
        return switch (file) {
            case "MutualBoundLocalsChgPast.ir.json", "MutualBoundLocalsRoPast.ir.json", "MutualBoundOutputsPast.ir.json" ->
                    Map.of(owner + "#run(II)I", new Expected("FIXPOINT_BLOCK", owner + ".run.loop0", -1, -1));
            case "MutualBoundLoopJoinsPast.ir.json" -> Map.of(owner + "#run(II[I)I", new Expected("FIXPOINT_BLOCK", owner + ".run.loop0", -1, -1));
            // A member of a scalar ring is one function with one call and one result: n = R = members, A = members x parameters squared.
            case "MutualBoundRingMaxPast.ir.json" -> cycleReasons(owner, ring(32), "(" + "I".repeat(50) + ")I", "(II)I", 32, 32L * 50 * 50);
            case "MutualBoundWidePast.ir.json" -> cycleReasons(owner, ring(24), "(" + "I".repeat(61) + ")I", "(II)I", 24, 24L * 61 * 61);
            case "MutualBoundWideParamsPast.ir.json" -> cycleReasons(owner, ring(6), "(" + "I".repeat(140) + ")I", "(II)I", 6, 6L * 140 * 140);
            case "MutualBoundBetweenPast.ir.json" -> cycleReasons(owner, ring(8), "(" + "I".repeat(56) + "[I)I", "(II[I)I", -1, -1);
            case "MutualBoundRingPast.ir.json", "MutualBoundExprsPast.ir.json", "MutualBoundExprsOnePast.ir.json" ->
                    cycleReasons(owner, ring(3), "(II[I)I", "(II[I)I", -1, -1);
            case "MutualBoundThroughPast.ir.json" -> {
                Map<String, Expected> reasons = cycleReasons(owner, ring(3), "(II[I)I", "(II[I)I", -1, -1);
                reasons.put(owner + "#mid(II[I)I", new Expected("UNKNOWN_EXTERNAL", owner + "#f0(II[I)I", -1, -1));
                reasons.put(owner + "#entry(II[I)I", new Expected("UNKNOWN_EXTERNAL", owner + "#mid(II[I)I", -1, -1));
                yield reasons;
            }
            case "MutualBoundCheckedArrPast.ir.json" -> cycleReasons(owner, List.of("a", "b"), "(II[I)I", "(II[I)I", -1, -1);
            case "MutualBoundCheckedDivPast.ir.json", "MutualBoundCheckedLongPast.ir.json" ->
                    cycleReasons(owner, List.of("a", "b"), "(III[I)I", "(III[I)I", -1, -1);
            default -> Map.of();
        };
    }

    private static List<String> ring(int members) {
        List<String> names = new ArrayList<>();
        for (int i = 0; i < members; i++) {
            names.add("f" + i);
        }
        return names;
    }

    // The members, each with the descriptor, are one block whose first function is the first member's; entry calls the first member.
    private static Map<String, Expected> cycleReasons(String owner, List<String> members, String descriptor, String entryDescriptor, long n, long a) {
        Map<String, Expected> reasons = new HashMap<>();
        Expected member = new Expected("FIXPOINT_BLOCK", owner + "." + members.get(0), n, a);
        for (String name : members) {
            reasons.put(owner + "#" + name + descriptor, member);
        }
        reasons.put(owner + "#entry" + entryDescriptor, new Expected("UNKNOWN_EXTERNAL", owner + "#" + members.get(0) + descriptor, -1, -1));
        return reasons;
    }

    // Section 8, "Callees": the callees of a method are the targets of every `call` of its IR, a statement or the whole value of an assign, in the
    // body and every outline, reachable or not. Read here from the document's text, wherever the node stands; the line is its statement's
    // (section 5: the call's own as a statement, the assign's as its value), absent when the statement has none.
    private record Call(String target, Optional<Integer> line) {}

    private static void calls(JsonTree.Node node, JsonTree.Obj parent, List<Call> out) {
        switch (node) {
            case JsonTree.Obj o -> {
                if (o.members().get("k") instanceof JsonTree.Str k && k.value().equals("call")) {
                    boolean value = parent != null && parent.members().get("k") instanceof JsonTree.Str pk && pk.value().equals("assign")
                            && parent.members().get("value") == o;
                    JsonTree.Node line = (value ? parent : o).members().get("line");
                    out.add(new Call(((JsonTree.Str) o.members().get("target")).value(),
                            line == null ? Optional.empty() : Optional.of(((JsonTree.Int) line).value().intValueExact())));
                }
                o.members().values().forEach(x -> calls(x, o, out));
            }
            case JsonTree.Arr a -> a.items().forEach(x -> calls(x, parent, out));
            default -> { }
        }
    }

    // Section 7 and docs/ir-spec.md 7 (V-RSN-1): a detail that the checker writes has U+FFFD for each control character, U+0000 to U+001F and
    // U+007F to U+009F; a method id holds no unpaired surrogate (docs/ir-spec.md 2.2).
    private static String spelled(String id) {
        StringBuilder out = new StringBuilder();
        id.codePoints().forEach(cp -> out.appendCodePoint(cp <= 0x1F || cp >= 0x7F && cp <= 0x9F ? 0xFFFD : cp));
        return out.toString();
    }

    @Test
    void everyGoldenDocumentIsCheckedAgainstTheScalarRules() throws Exception {
        Path dir = Path.of(System.getProperty("achates.golden.ir"));
        List<Path> files;
        try (Stream<Path> s = Files.walk(dir)) {
            files = s.filter(p -> p.toString().endsWith(".json")).sorted().toList();
        }
        assertTrue(files.size() > 100, "goldens: " + files.size());
        int methods = 0, accepted = 0, refused = 0, references = 0, constructors = 0, closed = 0, oversized = 0;
        List<String> noManifest = new ArrayList<>();
        for (Path f : files) {
            byte[] bytes = Files.readAllBytes(f);
            Ir.Document doc = IrReader.read(bytes);
            Checked c;
            try {
                c = OwnChecker.check(bytes);
            } catch (OwnException e) {
                noManifest.add(dir.relativize(f) + ": " + e.getMessage());
                continue;
            }
            T.assertCallableAssumptions(c);
            assertEquals(HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes)), c.manifest().irSha256(), f.toString());
            assertEquals(doc.methods().stream().map(Ir.Method::id).toList(), c.manifest().methods().stream().map(Manifest.Entry::id).toList(), f.toString());
            Map<String, Manifest.Entry> byId = new HashMap<>();
            c.manifest().methods().forEach(x -> byId.put(x.id(), x));
            Map<String, Expected> fixtureReasons = blockFixtureReasons(dir.relativize(f));
            assertTrue(byId.keySet().containsAll(fixtureReasons.keySet()), () -> f + " is missing block fixture methods");
            // Sections 5.1 and 8: a method has a callable model when it is accepted, or is a marker method in S*, whose entry has the entry-only reason
            // alone. A marker method's entry is REJECTED, in S* or not ("the accepted entries are exactly the ordinary (unmarked) methods of S*"),
            // and has the entry-only reason once, beside its own and its closure reasons (section 7).
            Set<String> callable = new HashSet<>();
            for (Ir.Method m : doc.methods()) {
                Manifest.Entry e = byId.get(m.id());
                if (m instanceof Ir.Lifted l && l.marker().isPresent()) {
                    Ir.Reason entryOnly = new Ir.Reason("UNSUPPORTED_TYPE", Optional.of(l.marker().orElseThrow().type().descriptor()), Optional.empty(),
                            Optional.empty());
                    Manifest.Rejected r = assertInstanceOf(Manifest.Rejected.class, e, f + ": " + m.id() + " is a marker method, and its entry is not REJECTED");
                    assertEquals(1, r.reasons().stream().filter(entryOnly::equals).count(),
                            () -> f + ": " + m.id() + " is a marker method, and its entry-only reason is not once in " + r.reasons());
                    if (r.reasons().size() == 1) {
                        callable.add(m.id());
                    }
                } else if (e instanceof Manifest.Accepted) {
                    callable.add(m.id());
                }
            }
            // Section 8: the methods of S* are the ones the checker keeps a callable model and a resolution for, after the second S* of section 7
            // too. The emitter writes a marker method's function when the callable map has it, whatever its entry says.
            assertEquals(callable, c.callable().keySet(), f + ": the checker's callable map against the methods with a callable model");
            assertEquals(callable, c.resolutions().keySet(), f + ": the checker's resolutions against the methods with a callable model");
            // Section 8, "Callees": the calls of each method, from the document's text
            Map<String, List<Call>> callsOf = new HashMap<>();
            for (JsonTree.Node n : ((JsonTree.Arr) ((JsonTree.Obj) JsonTree.parse(bytes)).members().get("methods")).items()) {
                List<Call> found = new ArrayList<>();
                calls(n, null, found);
                callsOf.put(((JsonTree.Str) ((JsonTree.Obj) n).members().get("id")).value(), found);
            }
            assertEquals(byId.keySet(), callsOf.keySet(), f.toString());
            // Section 8: a method with a callable model, an accepted one or a marker in S*, calls methods with a callable model only
            for (String id : callable) {
                for (Call call : callsOf.get(id)) {
                    assertTrue(!byId.containsKey(call.target()) || callable.contains(call.target()),
                            f + ": " + id + " has a callable model and calls " + call.target() + ", which has none");
                }
            }
            for (int k = 0; k < doc.methods().size(); k++) {
                Ir.Method m = doc.methods().get(k);
                Manifest.Entry e = c.manifest().methods().get(k);
                Expected expected = fixtureReasons.get(m.id());
                if (expected != null) {
                    String where = f + ": " + m.id();
                    assertTrue(m instanceof Ir.Lifted, where);
                    Manifest.Rejected rejected = assertInstanceOf(Manifest.Rejected.class, e, where);
                    // the fixture's header: the set of codes is this one code; sections 7 and 8: one block, or one call, so one reason
                    assertEquals(1, rejected.reasons().size(), () -> where + " expected " + expected.code() + " alone, got " + rejected.reasons());
                    Ir.Reason only = rejected.reasons().get(0);
                    assertEquals(expected.code(), only.code(), () -> where + " expected " + expected.code() + ", got " + rejected.reasons());
                    assertEquals(Optional.empty(), only.at(), where);
                    if (expected.code().equals("FIXPOINT_BLOCK")) {
                        assertEquals(Optional.empty(), only.line(), where + ": FIXPOINT_BLOCK has no line");
                        assertBlockDetail(expected, only.detail(), where);
                    } else {
                        assertEquals(Optional.of(expected.detail()), only.detail(), where + ": the callee");
                        assertTrue(only.line().isPresent(), where + ": the line of the call");
                    }
                }
                if (e instanceof Manifest.Rejected rejected && !(expected != null && expected.code().equals("FIXPOINT_BLOCK"))) {
                    // section 7: with references or without, a refused record too: the reason is on the methods of the table only
                    assertTrue(rejected.reasons().stream().noneMatch(why -> why.code().equals("FIXPOINT_BLOCK")),
                            () -> f + ": " + m.id() + " has unexpected FIXPOINT_BLOCK: " + rejected.reasons());
                }
                methods++;
                switch (m) {
                    case Ir.Refused r -> {
                        refused++;
                        assertEquals(r.reasons(), ((Manifest.Rejected) e).reasons(), m.id());
                    }
                    case Ir.Lifted l -> {
                        if (scalar(l) && e instanceof Manifest.Rejected rejected) {
                            assertFalse(rejected.reasons().isEmpty(), m.id());
                            if (expected != null && expected.code().equals("FIXPOINT_BLOCK")) {
                                oversized++; // its one reason is judged above
                            } else {
                                // no reason of its own, so it is rejected through its callees only: UNKNOWN_EXTERNAL:<callee id> for each call of a rejected method
                                closed++;
                                for (Ir.Reason why : rejected.reasons()) {
                                    assertEquals("UNKNOWN_EXTERNAL", why.code(), () -> f + ": " + m.id() + " has unexpected " + why);
                                    String callee = why.detail().orElseThrow(() -> new AssertionError(m.id() + ": a reason without the callee's id"));
                                    assertTrue(byId.get(callee) instanceof Manifest.Rejected && !callable.contains(callee),
                                            m.id() + " names " + callee + ", which the document does not reject or which has a callable model");
                                }
                            }
                        } else if (scalar(l)) {
                            Manifest.Accepted a = (Manifest.Accepted) e;
                            accepted++;
                            assertEquals(List.of(), a.reads(), m.id());
                            assertEquals(List.of(), a.writes(), m.id());
                            assertEquals(List.of(), a.returns().updated(), m.id());
                            assertEquals(l.ret().type() == Ir.Type.V ? "void" : "value", a.returns().kind(), m.id());
                            assertTrue(a.assumes().containsAll(List.of("clinit_ok", "no_stack_overflow", "no_oom")), m.id());
                            assertFalse(a.assumes().stream().anyMatch(w -> w.startsWith("nonnull(") || w.startsWith("unshared(") || w.startsWith("disjoint(")), m.id());
                        } else {
                            references++;
                            if (l.id().contains("#<init>(") && e instanceof Manifest.Accepted a) {
                                constructors++;
                                assertEquals("fresh", a.returns().kind(), m.id());
                                String receiver = l.params().get(0).name();
                                assertFalse(a.reads().contains(receiver), m.id());
                                assertFalse(a.writes().contains(receiver), m.id());
                                assertEquals(a.writes(), a.returns().updated(), m.id());
                                assertFalse(a.assumes().contains("nonnull(" + receiver + ")"), m.id());
                                assertFalse(a.assumes().contains("unshared(" + receiver + ")"), m.id());
                                assertFalse(a.assumes().stream().anyMatch(w -> w.startsWith("disjoint(" + receiver + ", ")
                                        || w.startsWith("disjoint(") && w.endsWith(", " + receiver + ")")), m.id());
                            }
                        }
                    }
                }
            }
            // Section 8: S* is the largest set. A lifted method, with references or without, is rejected through its callees only when its reasons (a
            // marker's entry-only reason aside) are all UNKNOWN_EXTERNAL: on a lifted method that code is the closure's alone, whatever it names
            // (the comparison with the calls is below). Such a method reaches, by the calls of its IR of methods without a callable model, one
            // that is rejected for a reason of its own; methods that only call each other are a callable cycle that was dropped, and a method
            // with no such call was dropped for nothing.
            Map<String, List<String>> through = new HashMap<>();
            Set<String> grounded = new HashSet<>();
            for (Ir.Method m : doc.methods()) {
                if (callable.contains(m.id())) {
                    continue;
                }
                List<Ir.Reason> rest = new ArrayList<>(((Manifest.Rejected) byId.get(m.id())).reasons());
                if (m instanceof Ir.Lifted l && l.marker().isPresent()) {
                    String marker = l.marker().orElseThrow().type().descriptor();
                    rest.removeIf(why -> why.code().equals("UNSUPPORTED_TYPE") && why.detail().equals(Optional.of(marker)) && why.at().isEmpty()
                            && why.line().isEmpty());
                }
                if (m instanceof Ir.Lifted && rest.stream().allMatch(why -> why.code().equals("UNKNOWN_EXTERNAL"))) {
                    through.put(m.id(), callsOf.get(m.id()).stream().map(Call::target).filter(t -> byId.containsKey(t) && !callable.contains(t)).toList());
                } else {
                    grounded.add(m.id());
                }
            }
            for (boolean grew = true; grew;) {
                grew = false;
                for (Map.Entry<String, List<String>> t : through.entrySet()) {
                    if (!grounded.contains(t.getKey()) && t.getValue().stream().anyMatch(grounded::contains)) {
                        grounded.add(t.getKey());
                        grew = true;
                    }
                }
            }
            for (Map.Entry<String, List<String>> t : through.entrySet()) {
                assertTrue(grounded.contains(t.getKey()), f + ": " + t.getKey() + " is rejected through " + t.getValue()
                        + ", and none of them leads to a method rejected for a reason of its own");
            }
            // Sections 7 and 8: the closure reasons, against the calls of the document's text. On a lifted method every UNKNOWN_EXTERNAL is the
            // checker's (the lifter's are on refused records), and a call of a valid document has a lifted method of it or an admitted JDK row as
            // its target (V-CALL-2). So each stands for a call of the method's IR of a method of the document without a callable model, with the
            // callee's id as a detail spells it, at the line of the call's statement, each once: none for a call that the IR does not have, none
            // that names no method, none for a JDK row. An ordinary method that is rejected through its callees only has exactly one for every
            // such call, and so has a marker record, with reasons of its own too; an ordinary method with a reason of its own (outside S, or
            // with a function in a block above the bound) has exactly its own reasons: the closure adds none to it.
            for (Ir.Method m : doc.methods()) {
                if (!(m instanceof Ir.Lifted l) || callable.contains(m.id())) {
                    continue;
                }
                List<Ir.Reason> named = ((Manifest.Rejected) byId.get(m.id())).reasons().stream().filter(why -> why.code().equals("UNKNOWN_EXTERNAL")).toList();
                Set<Ir.Reason> owed = new HashSet<>();
                for (Call call : callsOf.get(m.id())) {
                    if (byId.containsKey(call.target()) && !callable.contains(call.target())) {
                        owed.add(new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of(spelled(call.target())), Optional.empty(), call.line()));
                    }
                }
                assertTrue(owed.containsAll(named), f + ": " + m.id() + " has " + named + ", and its calls of methods without a callable model are " + owed);
                assertEquals(new HashSet<>(named).size(), named.size(), f + ": " + m.id() + " has a reason twice: " + named);
                if (through.containsKey(m.id()) || l.marker().isPresent()) {
                    assertEquals(owed, new HashSet<>(named), f + ": " + m.id() + " has no reason for a call of a method without a callable model");
                } else {
                    assertEquals(List.of(), named, f + ": " + m.id() + " has a reason of its own, and the closure adds none to it");
                }
            }
            // Section 8: an accepted method has callable callees only (the manifest's own list; the calls of the IR are held above)
            for (Manifest.Entry x : c.manifest().methods()) {
                if (x instanceof Manifest.Accepted a) {
                    for (String callee : a.callees()) {
                        assertTrue(callable.contains(callee), f + ": " + x.id() + " is accepted and calls " + callee + ", which has no callable model");
                    }
                }
            }
            // the text is JSON, and its members are in the order of section 8
            JsonTree.Obj top = (JsonTree.Obj) JsonTree.parse(c.manifestBytes());
            assertEquals(List.of("schema", "ir_sha256", "methods"), List.copyOf(top.members().keySet()), f.toString());
            for (JsonTree.Node n : ((JsonTree.Arr) top.members().get("methods")).items()) {
                List<String> keys = List.copyOf(((JsonTree.Obj) n).members().keySet());
                assertTrue(keys.equals(List.of("id", "status", "reasons"))
                        || keys.equals(List.of("id", "lean", "status", "reads", "writes", "returns", "assumes", "externals", "callees", "hazards")), keys.toString());
            }
        }
        System.out.println("goldens: " + files.size() + " documents, " + methods + " methods (" + accepted + " scalar accepted, " + refused + " refused, " + references
                + " with references, " + constructors + " accepted constructors, " + closed + " scalar rejected through a callee, " + oversized
                + " scalar rejected by the mutual-block bound), no manifest for " + noManifest.size());
        assertTrue(constructors > 0, "M4 goldens exercise the constructor result and receiver rules");
        assertTrue(oversized > 0, "C2-T1x's goldens exercise the mutual-block bound");
        // A document that docs/naming.md refuses a name in has no manifest, which is what the emitter does too: none of the goldens is such a document
        assertEquals(List.of(), noManifest);
    }
}
