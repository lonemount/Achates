package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.fixture.Compilers;
import achates.fixture.Fixture;
import achates.fixture.FixtureBuild;
import achates.fixture.FixtureError;
import achates.fixture.FixtureSet;
import achates.fixture.Part;
import achates.fixture.Resolver;
import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * M2-T2b's acceptance on the fixtures of the test writer: every fixture of {@code tests/fixtures/java} and {@code tests/fixtures/kotlin}
 * (the ones that wait for M2-T2c, M2-T3b and M2-T3c included: this reads them as the pipeline will, {@code --with-waiting}), built
 * with each compiler of its header as the fixture build does and lifted with the closure (7.1) and structured in process, the way
 * {@code achates extract} will once M2-T2c wires the structurer in. Each part of milestone M3 or earlier is checked against its header (M3-T1c: the lifter's share of it):
 * <ul>
 *   <li>{@code ACCEPT}: every judged method is lifted and structured (valid: {@code Lifter.liftDocument} validates), and runs in the
 *       structured interpreter ({@link Interp}) as it does on the JVM, callees and exceptions included, on the edge values of its
 *       parameters inside the part's {@code bound}s;</li>
 *   <li>{@code REJECT}: every judged method is refused, with the reasons that the header says (docs/fixture-format.md 3.2: the codes
 *       are the same set, a bare code takes any detail, a detail must occur and no other may).</li>
 * </ul>
 * A mismatch is a finding for the reviewer and the architect, never a fixture to edit. Deep tier: it builds about 400 variants, which
 * the memo store of the compiles ({@code $ACHATES_CACHE}) makes cheap the second time.
 */
@Tag("deep")
class FixtureTreeTest {
    private static final int MILESTONE = 3;
    private static final int INPUTS = 300;

    /**
     * The disagreements between a fixture and the pipeline that are filed and not resolved (STATUS.md, "Findings"), each with the part
     * and the method that the line of {@code failures} starts with. A fixture is not edited and the pipeline is not relaxed for a test:
     * the test reports these, expects them, and fails when one is gone, so the entry comes out with the resolution.
     * M2-T2b's test-writer step emptied it (the fifteen entries of the third merge, decided from the approved text of L21 and section 7).
     * M3-T1c filed 39 and its test-writer step resolved all of them, so the list is empty again. (1) 34 headers of the {@code Unsup…}
     * fixtures of {@code java/spec} and {@code kotlin/spec} listed {@code UNSUPPORTED_INSN:aload} and {@code :astore}, which M3's lifter
     * translates (section 6, L22; section 7 has no row of step 1 for either, and its type rows are asked only of a method that steps 1
     * and 2 let through): the headers are derived again from the text. (2) Four methods of {@code ArrEnhancedFor.kt} and
     * {@code ArrPrefixSum.kt} ({@code for (row in m)} over an {@code Array<IntArray>} is {@code aload; checkcast [Ljava/lang/Object;;
     * arraylength}): decision "M3-S2" item 9 keeps {@code checkcast} refused in M3, and the fixtures carry them as {@code REJECT} parts.
     * (3) {@code PitNullCompare#nullFirst} ({@code null == a} is {@code aconst_null; aload; if_acmpne} under {@code javac}): decision
     * "M3-T1c-nullcmp" keeps L16 and section 7 refusing {@code if_acmp<cond>} in M3 (the rule is M4's), and the method is
     * {@code java/pitfall/PitNullFirst.java}, javac only, {@code REJECT}. A new disagreement is filed in STATUS.md, then listed here.
     */
    private static final List<String> OPEN_FINDINGS = List.of();

    private static Path repo() {
        String p = System.getProperty("achates.repo");
        if (p == null) {
            throw new IllegalStateException("-Dachates.repo is not set: run this test through Gradle (frontend/structure/build.gradle.kts)");
        }
        return Path.of(p);
    }

    /** The class files of {@code dir} by binary name. */
    private static Map<String, byte[]> classesOf(Path dir) {
        Map<String, byte[]> out = new HashMap<>();
        try (Stream<Path> walk = Files.walk(dir)) {
            for (Path f : walk.filter(x -> x.toString().endsWith(".class")).toList()) {
                String rel = dir.relativize(f).toString();
                out.put(rel.substring(0, rel.length() - ".class".length()).replace('/', '.'), Files.readAllBytes(f));
            }
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
        return out;
    }

    private static Map<Integer, long[]> bounds(Part part, Ir.Lifted m) {
        return bounds(part, m, false);
    }

    /** The bounds of the part by parameter index; with {@code lengths}, those of the form {@code len(<parameter>)} instead of the others. */
    private static Map<Integer, long[]> bounds(Part part, Ir.Lifted m, boolean lengths) {
        Map<Integer, long[]> out = new HashMap<>();
        for (Part.Bound b : part.bounds()) {
            boolean length = b.target().startsWith("len(") && b.target().endsWith(")");
            if (length != lengths) {
                continue;
            }
            String target = length ? b.target().substring(4, b.target().length() - 1) : b.target();
            int index = -1;
            if (target.startsWith("#")) {
                index = Integer.parseInt(target.substring(1));
            } else {
                for (int i = 0; i < m.params().size(); i++) {
                    if (m.params().get(i).name().equals(target)) {
                        index = i;
                    }
                }
            }
            if (index >= 0 && index < m.params().size()) {
                out.put(index, new long[] {b.lo(), b.hi()});
            }
        }
        return out;
    }

    /** The codes that the lifter and the structurer give (docs/ir-spec.md section 7); the others are the checker's (PLAN §7, M3-T3b). */
    private static final Set<String> LIFTER_CODES = Set.of("FLOAT", "INVOKEDYNAMIC", "UNSUPPORTED_INSN", "IRREDUCIBLE_CFG", "EXCEPTION_HANDLER",
            "NULL_ELEMENTS", "MONITOR", "UNSUPPORTED_TYPE", "UNKNOWN_EXTERNAL");

    /** The reasons of a refused method as {@code CODE} or {@code CODE:detail}. */
    private static List<String> reasons(Ir.Refused r) {
        return r.reasons().stream().map(x -> x.detail().map(d -> x.code() + ":" + d).orElse(x.code())).toList();
    }

    /** docs/fixture-format.md 3.2: whether {@code actual} (the manifest's reasons) is what {@code expected} (the header's) says. */
    private static String compareReasons(List<Part.Reason> expected, List<String> actual) {
        Set<String> actualCodes = new TreeSet<>();
        Map<String, Set<String>> details = new java.util.TreeMap<>();
        for (String a : actual) {
            int colon = a.indexOf(':');
            String code = colon < 0 ? a : a.substring(0, colon);
            actualCodes.add(code);
            details.computeIfAbsent(code, k -> new TreeSet<>()).add(colon < 0 ? "" : a.substring(colon + 1));
        }
        Set<String> expectedCodes = new TreeSet<>();
        for (Part.Reason e : expected) {
            expectedCodes.add(e.code());
        }
        if (!expectedCodes.equals(actualCodes)) {
            return "the codes are " + actualCodes + ", the header says " + expectedCodes + " (reasons " + actual + ")";
        }
        for (String code : expectedCodes) {
            Set<String> listed = new TreeSet<>();
            boolean bare = false;
            for (Part.Reason e : expected) {
                if (e.code().equals(code)) {
                    if (e.detail() == null) {
                        bare = true;
                    } else {
                        listed.add(e.detail());
                    }
                }
            }
            if (!bare && !listed.equals(details.get(code))) {
                return "the details of " + code + " are " + details.get(code) + ", the header says " + listed;
            }
        }
        return null;
    }

    private static final class Tally {
        int parts;
        int accepted;
        int rejected;
        int runs;
        int mixed;
        int checkerRejects;
        int inconclusive;
        final Map<String, Integer> inconclusiveBy = new java.util.TreeMap<>();
        final List<String> failures = new ArrayList<>();
    }

    private static void check(Tally tally, Fixture f, String compiler, Path dir, Resolver.Resolved resolved) {
        Part part = resolved.part();
        String at = f.key() + "::" + part.selectorText() + " [" + compiler + "]";
        List<String> ids = resolved.entries().stream().map(Resolver.Entry::id).toList();
        if (ids.isEmpty()) {
            return;
        }
        tally.parts++;
        Pipeline.Built built;
        Ir.Document doc;
        try {
            ClassPath cp = ClassPath.of(Compilers.classPath(compiler, dir));
            built = new Pipeline.Built(compiler, Ir.Compiler.valueOf(compiler), classesOf(dir), cp);
            doc = Lifter.liftDocument(cp, ids, built.compiler(), true, Structurer::structure);
        } catch (Exception | StackOverflowError e) {
            tally.failures.add(at + ": the tool failed: " + e);
            return;
        }
        Map<String, Ir.Method> byId = new HashMap<>();
        Map<String, Ir.Lifted> program = new HashMap<>();
        for (Ir.Method m : doc.methods()) {
            byId.put(m.id(), m);
            if (m instanceof Ir.Lifted l) {
                program.put(l.id(), l);
            }
        }
        for (String id : ids) {
            Ir.Method m = byId.get(id);
            if (m == null) {
                tally.failures.add(at + ": " + id + " has no record in the document");
                continue;
            }
            if (part.accept()) {
                if (m instanceof Ir.Refused r) {
                    tally.failures.add(at + ": " + id + " is ACCEPT and the pipeline refuses it: " + reasons(r));
                    continue;
                }
                try {
                    tally.accepted++;
                    runAgainstJvm(tally, built, program, (Ir.Lifted) m, part, at);
                } catch (AssertionError | Exception | StackOverflowError e) {
                    tally.failures.add(at + ": " + id + ": " + e.getMessage());
                }
            } else {
                // A reason is the lifter's when the lifter can give it: its code is one of section 7's, except that NULL_ELEMENTS is also the
                // checker's (a null stored in an array, a maybe-null local) and UNKNOWN_EXTERNAL also stands for a callee that the checker rejected
                // (a callee that the lifter lifts has a model; the checker's verdict on it is M3-T3b's).
                boolean refused = m instanceof Ir.Refused;
                List<Part.Reason> lifterLevel = part.reasons().stream().filter(r -> {
                    if (!LIFTER_CODES.contains(r.code())) {
                        return false;
                    }
                    if (r.code().equals("NULL_ELEMENTS")) {
                        return refused;
                    }
                    if (r.code().equals("UNKNOWN_EXTERNAL") && r.detail() != null && byId.get(r.detail()) instanceof Ir.Lifted) {
                        return false;
                    }
                    return true;
                }).toList();
                if (!refused) {
                    if (lifterLevel.isEmpty()) {
                        tally.checkerRejects++; // the checker's REJECT: the lifter lifts the method and M3-T3b says no
                        continue;
                    }
                } else if (lifterLevel.isEmpty()) {
                    tally.failures.add(at + ": " + id + " is REJECT " + part.reasons() + " (the checker's) and the lifter refuses it: " + reasons((Ir.Refused) m));
                    continue;
                } else if (lifterLevel.size() < part.reasons().size()) {
                    tally.mixed++; // the lifter's and the checker's reasons together: the lifter's share is not separable from the header
                    continue;
                }
                if (m instanceof Ir.Lifted) {
                    tally.failures.add(at + ": " + id + " is REJECT " + part.reasons() + " and the pipeline lifts it");
                    continue;
                }
                tally.rejected++;
                String why = compareReasons(part.reasons(), reasons((Ir.Refused) m));
                if (why != null) {
                    tally.failures.add(at + ": " + id + ": " + why);
                }
            }
        }
    }

    private static void runAgainstJvm(Tally tally, Pipeline.Built built, Map<String, Ir.Lifted> program, Ir.Lifted m, Part part, String at) throws Exception {
        boolean scalars = m.params().stream().allMatch(p -> p.type() == Ir.Type.I || p.type() == Ir.Type.J || p.type() == Ir.Type.Z);
        if (!scalars) {
            // arrays and narrow types (M3): the arrays' contents after the run are compared too
            int[] r = ArrayChecks.againstJvm(built, program, m, INPUTS, bounds(part, m), bounds(part, m, true));
            tally.runs += r[0];
            tally.inconclusive += r[1];
            if (r[1] > 0) {
                tally.inconclusiveBy.merge(at + " " + m.id(), r[1], Integer::sum);
            }
            return;
        }
        Method jvm = Jvm.method(built.classes(), m.id());
        for (Object[] args : Jvm.inputs(m.params(), INPUTS, m.id().hashCode(), bounds(part, m))) {
            Interp.Outcome want = Jvm.invoke(jvm, args);
            Interp.Run got = Interp.run(m, program, 2_000_000, 400_000_000, args);
            if (got.outcome().equals(Interp.Outcome.CAP) || got.outcome().equals(Interp.Outcome.SPIN)) {
                tally.inconclusive++; // the interpreter's budget ran out: neither agreement nor a mismatch
                tally.inconclusiveBy.merge(at + " " + m.id(), 1, Integer::sum);
                continue;
            }
            tally.runs++;
            assertEquals(want, got.outcome(), m.id() + " on " + Arrays.toString(args) + ": the JVM and the structured method");
        }
    }

    @Test
    void everyFixtureOfTheJavaAndKotlinTreesIsLiftedAndStructuredAsItsHeaderSays() throws Exception {
        Path repo = repo();
        Path fixtures = repo.resolve("tests/fixtures");
        FixtureSet set = FixtureSet.load(repo, List.of(fixtures.resolve("java"), fixtures.resolve("kotlin")), true);
        assertEquals(List.of(), set.errors().stream().map(FixtureError::toString).toList(), "the fixtures lint");
        Path out = Files.createTempDirectory("achates-fixture-tree-");
        String env = System.getenv("ACHATES_CACHE");
        Path cache = env == null || env.isBlank() ? out.resolve("cache") : Path.of(env);
        FixtureBuild.Report report = FixtureBuild.build(set, MILESTONE, out.resolve("build"), cache);
        assertEquals(List.of(), report.errors().stream().map(FixtureError::toString).toList(), "the fixtures build");

        Tally tally = new Tally();
        for (Fixture f : set.fixtures()) {
            if (!f.active(MILESTONE)) {
                continue; // the fixture build deferred this file: it has no applicable part to resolve
            }
            for (String compiler : new LinkedHashSet<>(f.compilers())) {
                if (!FixtureBuild.wired(compiler, MILESTONE)) {
                    continue;
                }
                Path dir = FixtureBuild.classDir(out.resolve("build"), compiler, f);
                List<FixtureError> errors = new ArrayList<>();
                List<Resolver.Resolved> resolved = new Resolver(f, dir).resolve("tests/fixtures/" + f.key(), MILESTONE, errors);
                assertEquals(List.of(), errors.stream().map(FixtureError::toString).toList(), f.key() + " resolves");
                for (Resolver.Resolved r : resolved) {
                    if (r.part().milestone() <= MILESTONE) {
                        check(tally, f, compiler, dir, r);
                    }
                }
            }
        }
        System.out.println("fixture tree: " + set.fixtures().size() + " fixtures, " + tally.parts + " parts, "
                + tally.accepted + " ACCEPT methods, " + tally.rejected + " REJECT methods of the lifter, " + tally.checkerRejects
                + " REJECT methods of the checker (lifted), " + tally.mixed + " with both, " + tally.runs + " runs, " + tally.inconclusive + " runs past the interpreter's budget, "
                + tally.failures.size() + " failures");
        tally.inconclusiveBy.forEach((k, v) -> System.out.println("  past the budget: " + k + " on " + v + " inputs"));
        tally.failures.forEach(f -> System.out.println("  failure: " + f));
        assertTrue(tally.parts > 300, "parts: " + tally.parts);
        List<String> open = tally.failures.stream().filter(OPEN_FINDINGS::contains).toList();
        System.out.println("  open findings (STATUS.md): " + open.size());
        assertEquals(OPEN_FINDINGS, open, "an open finding is gone or has changed: take it out of OPEN_FINDINGS with its resolution");
        assertEquals(List.of(), tally.failures.stream().filter(f -> !OPEN_FINDINGS.contains(f)).toList(), "findings: a fixture and the pipeline disagree");
        assertTrue(tally.inconclusive * 20 < tally.runs + tally.inconclusive, "runs past the budget: " + tally.inconclusive + " of " + (tally.runs + tally.inconclusive));
    }
}
