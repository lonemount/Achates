package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Random;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * {@link Closure#resolve}, the set {@code M*} of {@code docs/ir-spec.md} 7.1, against two readings of its definition written here:
 * "the largest subset of S0 in which every call has its callee in the subset" by brute force over every subset (small graphs), and
 * "remove a method with an unsatisfied call until none is left" by repeated passes (larger graphs, with the long chains and cycles
 * that a worklist could get wrong). The reasons of the refused are checked against 7.1's last paragraph for every method.
 */
@Tag("fast")
class ClosureResolveTest {
    private static Closure.Candidate<String> candidate(String id, boolean clean, List<Closure.Link> links) {
        List<Ir.Reason> reasons = clean ? List.of() : List.of(new Ir.Reason("FLOAT", Optional.of("fadd"), Optional.of(3), Optional.of(1)));
        return new Closure.Candidate<>(id, Ir.Compiler.javac, reasons, links, clean ? "body of " + id : null);
    }

    private static Closure.Link link(String callee, int at, boolean linked) {
        return new Closure.Link(callee, at, 10 + at, linked);
    }

    private static Set<String> modeled(List<Closure.Resolved<String>> r) {
        Set<String> out = new HashSet<>();
        r.stream().filter(Closure.Resolved::modeled).forEach(x -> out.add(x.id()));
        return out;
    }

    // ---- examples ----

    @Test
    void aChainOfCleanMethodsIsModeledAndALeakAtTheEndTakesTheWholeChain() {
        List<Closure.Candidate<String>> all = new ArrayList<>();
        int n = 5_000;
        for (int k = 0; k < n; k++) {
            all.add(candidate("m" + k, true, List.of(link("m" + (k + 1), 1, k + 1 < n)))); // the last one's callee is not in the run
        }
        // m(n-1) calls something that is not linked: it leaves, and so does every caller after it, in a chain 5,000 long
        assertEquals(Set.of(), modeled(Closure.resolve(all)));
        all.set(n - 1, candidate("m" + (n - 1), true, List.of()));
        assertEquals(n, modeled(Closure.resolve(all)).size());
    }

    @Test
    void aCycleIsInOrOutAsAWholeAndAnUnlinkedCallToAMemberKeepsTheCallerOut() {
        List<Closure.Candidate<String>> cycle = List.of(
                candidate("a", true, List.of(link("b", 1, true))),
                candidate("b", true, List.of(link("c", 1, true))),
                candidate("c", true, List.of(link("a", 1, true))),
                candidate("d", true, List.of(link("a", 1, false))));
        assertEquals(Set.of("a", "b", "c"), modeled(Closure.resolve(cycle)));
        List<Closure.Resolved<String>> r = Closure.resolve(cycle);
        // d's callee is modeled, but the call is not linked: UNKNOWN_EXTERNAL at the call
        assertEquals(List.of(Refusal.unknownExternal("a", 1, 11)), r.get(3).reasons());
        List<Closure.Candidate<String>> broken = new ArrayList<>(cycle);
        broken.set(2, candidate("c", false, List.of(link("a", 1, true))));
        assertEquals(Set.of(), modeled(Closure.resolve(broken)));
    }

    @Test
    void theReasonsOfARefusedMethodAreItsOwnAndOneForEachCallThatIsNotSatisfiedInTheOrderOfTheOffsets() {
        List<Closure.Candidate<String>> all = List.of(
                candidate("ok", true, List.of()),
                candidate("bad", false, List.of()),
                new Closure.Candidate<>("x", Ir.Compiler.javac, List.of(new Ir.Reason("FLOAT", Optional.of("fadd"), Optional.of(3), Optional.of(1))),
                        List.of(link("ok", 20, true), link("bad", 9, true), link("outside", 5, false), link("bad", 9, true), link("bad", 30, true)), null));
        List<Closure.Resolved<String>> r = Closure.resolve(all);
        // by offset: the scan's FLOAT at 3, then the calls at 5, 9 and 30; the call at 9 twice is one reason (the reasons are a set)
        assertEquals(List.of(
                new Ir.Reason("FLOAT", Optional.of("fadd"), Optional.of(3), Optional.of(1)),
                Refusal.unknownExternal("outside", 5, 15),
                Refusal.unknownExternal("bad", 9, 19),
                Refusal.unknownExternal("bad", 30, 40)), r.get(2).reasons());
    }

    @Test
    void aMethodWithNoReasonAndNoBodyThatStaysInIsABug() {
        assertThrows(IllegalStateException.class, () -> Closure.resolve(List.of(new Closure.Candidate<String>("a", Ir.Compiler.javac, List.of(), List.of(), null))));
    }

    @Test
    void aMethodTwiceIsABug() {
        assertThrows(IllegalStateException.class, () -> Closure.resolve(List.of(candidate("a", true, List.of()), candidate("a", true, List.of()))));
    }

    // ---- against the definition ----

    /** The largest subset of S0 in which every link of every member is linked and goes to a member: the union of all that are closed. */
    private static Set<String> byDefinition(List<Closure.Candidate<String>> all) {
        int n = all.size();
        List<Integer> s0 = new ArrayList<>();
        for (int k = 0; k < n; k++) {
            if (all.get(k).reasons().isEmpty()) {
                s0.add(k);
            }
        }
        Set<String> union = new HashSet<>();
        for (long mask = 0; mask < (1L << s0.size()); mask++) {
            Set<String> subset = new HashSet<>();
            for (int b = 0; b < s0.size(); b++) {
                if ((mask >> b & 1) != 0) {
                    subset.add(all.get(s0.get(b)).id());
                }
            }
            boolean closed = true;
            for (String id : subset) {
                Closure.Candidate<String> c = all.stream().filter(x -> x.id().equals(id)).findFirst().get();
                for (Closure.Link l : c.links()) {
                    closed &= l.linked() && subset.contains(l.callee());
                }
            }
            if (closed) {
                union.addAll(subset); // closed subsets are closed under union, so the union is the largest
            }
        }
        return union;
    }

    /** Remove a member with an unsatisfied call, over and over, until none is left. */
    private static Set<String> byPasses(List<Closure.Candidate<String>> all) {
        Set<String> in = new HashSet<>();
        all.stream().filter(c -> c.reasons().isEmpty()).forEach(c -> in.add(c.id()));
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Closure.Candidate<String> c : all) {
                if (in.contains(c.id()) && c.links().stream().anyMatch(l -> !(l.linked() && in.contains(l.callee())))) {
                    in.remove(c.id());
                    changed = true;
                }
            }
        }
        return in;
    }

    private static List<Closure.Candidate<String>> random(Random rnd, int n, int maxCalls, double refused, double unlinked) {
        List<Closure.Candidate<String>> all = new ArrayList<>();
        for (int k = 0; k < n; k++) {
            List<Closure.Link> links = new ArrayList<>();
            int calls = rnd.nextInt(maxCalls + 1);
            for (int c = 0; c < calls; c++) {
                // a callee in the run most of the time, now and then one that is not
                String callee = rnd.nextInt(10) == 0 ? "outside" + rnd.nextInt(3) : "m" + rnd.nextInt(n);
                links.add(link(callee, 2 * c + 1, callee.startsWith("m") && rnd.nextDouble() >= unlinked));
            }
            all.add(candidate("m" + k, rnd.nextDouble() >= refused, links));
        }
        return all;
    }

    private static void check(List<Closure.Candidate<String>> all, Set<String> expected, String what) {
        List<Closure.Resolved<String>> r = Closure.resolve(all);
        assertEquals(all.stream().map(Closure.Candidate::id).toList(), r.stream().map(Closure.Resolved::id).toList(), what + ": the order");
        assertEquals(expected, modeled(r), what);
        for (int k = 0; k < all.size(); k++) {
            Closure.Candidate<String> c = all.get(k);
            Closure.Resolved<String> x = r.get(k);
            if (expected.contains(c.id())) {
                assertEquals("body of " + c.id(), x.body(), what + ": body of " + c.id());
                assertTrue(x.reasons().isEmpty(), what);
                continue;
            }
            // 7.1: the reasons of steps 1 to 3, and one UNKNOWN_EXTERNAL for each call whose callee is not in M* or is not linked
            Set<Ir.Reason> want = new HashSet<>(c.reasons());
            for (Closure.Link l : c.links()) {
                if (!(l.linked() && expected.contains(l.callee()))) {
                    want.add(Refusal.unknownExternal(l.callee(), l.at(), l.line()));
                }
            }
            assertEquals(want, new HashSet<>(x.reasons()), what + ": reasons of " + c.id());
            assertEquals(x.reasons().size(), new HashSet<>(x.reasons()).size(), what + ": a set");
            assertTrue(!x.reasons().isEmpty(), what + ": a refused method has a reason");
            for (int i = 1; i < x.reasons().size(); i++) {
                assertTrue(x.reasons().get(i - 1).at().get() <= x.reasons().get(i).at().get(), what + ": ordered by offset (V-RSN-2)");
            }
        }
    }

    @Test
    void theWorklistIsTheLargestClosedSubsetOnEverySmallGraph() {
        Random rnd = new Random(20261002);
        for (int round = 0; round < 3_000; round++) {
            int n = 1 + rnd.nextInt(9);
            List<Closure.Candidate<String>> all = random(rnd, n, 3, rnd.nextDouble() * 0.5, rnd.nextDouble() * 0.3);
            check(all, byDefinition(all), "round " + round);
        }
    }

    @Test
    void theWorklistIsWhatRepeatedPassesLeaveOnLargerGraphs() {
        Random rnd = new Random(7);
        for (int round = 0; round < 300; round++) {
            int n = 20 + rnd.nextInt(200);
            List<Closure.Candidate<String>> all = random(rnd, n, 3, rnd.nextDouble() * 0.1, rnd.nextDouble() * 0.05);
            check(all, byPasses(all), "round " + round);
        }
    }
}
