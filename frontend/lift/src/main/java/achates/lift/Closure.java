package achates.lift;

import achates.ir.Ir;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * Which methods of a run have a model ({@code docs/ir-spec.md} 7.1, section 7 step 4): the set {@code M*}, and the reasons of the
 * methods that are not in it.
 *
 * <p>A method of the run is a {@link Candidate}: the reasons that steps 1 to 3 gave it (none: it is in {@code S0}), the calls
 * it makes and, for a method in {@code S0}, its body. {@code M*} is the largest subset of {@code S0} in which every call has a
 * callee that is in the subset and is linked to the caller ({@link Linking}); a method leaves {@code S0} when one of its calls
 * does not, and the callers of a method that leaves leave after it, until nothing changes. A method that is not in {@code M*}
 * is refused: its reasons are those of steps 1 to 3 and, for each call that the rule above does not satisfy,
 * {@code UNKNOWN_EXTERNAL:<callee id>} at the instruction, in the order of V-RSN-2. This holds for every method of the run,
 * refused or not, as 7.1 says.
 *
 * <p>The work is one pass over the calls and one over the callers of each method that leaves: linear in their number, and
 * iterative, so the length of a chain of calls, or of a cycle, is not a depth of recursion.
 */
final class Closure {
    private Closure() {}

    /**
     * A call of a method of the run, with what {@code M*} needs of it: the callee's id, the instruction's place, and whether the
     * callee can have a model for this caller at all ({@code linked}: it is a method of the run, of a shape that can have a model,
     * and linked to the caller's class). A callee that is not linked is never in {@code M*} for this call.
     */
    record Link(String callee, int at, int line, boolean linked, boolean external) {
        Link(String callee, int at, int line, boolean linked) { this(callee, at, line, linked, false); }
    }

    /**
     * A method of the run. {@code reasons} are those of steps 1 to 3 (the structurer's included, when it has run); {@code body} is
     * what the method is lifted to. A method with no reason has a body, unless it makes a call to a callee that cannot have a model
     * and so is not translated (a link that is not {@code linked} then keeps it out of {@code M*}); the reasons of such a method are
     * those of steps 1 to 3 all the same, the structurer's included (it is asked about the shape of the blocks, {@link Translator#shape}).
     */
    record Candidate<T>(String id, Ir.Compiler compiler, List<Ir.Reason> reasons, List<Link> links, T body) {
        Candidate {
            reasons = List.copyOf(reasons);
            links = List.copyOf(links);
        }
    }

    /** The outcome for one method: {@code body} when it is in {@code M*} (no reason), else no body and the reasons of 7.1. */
    record Resolved<T>(String id, Ir.Compiler compiler, T body, List<Ir.Reason> reasons) {
        boolean modeled() {
            return body != null;
        }
    }

    /** {@code M*} and the reasons of the others, for the candidates in the order given (which is the order of the result). */
    static <T> List<Resolved<T>> resolve(List<Candidate<T>> candidates) {
        Map<String, Candidate<T>> byId = new HashMap<>();
        for (Candidate<T> c : candidates) {
            if (byId.put(c.id(), c) != null) {
                throw new IllegalStateException("a method twice in a run: " + c.id());
            }
        }
        Set<String> in = new HashSet<>(); // S0, shrinking to M*
        for (Candidate<T> c : candidates) {
            if (c.reasons().isEmpty()) {
                in.add(c.id());
            }
        }
        // callers.get(m): the members of S0 that make a linked call to m. A member that has a call that is not linked, or whose
        // callee is not in S0, leaves at once.
        Map<String, List<String>> callers = new HashMap<>();
        Deque<String> leaving = new ArrayDeque<>();
        Set<String> queued = new HashSet<>();
        for (Candidate<T> c : candidates) {
            if (!in.contains(c.id())) {
                continue;
            }
            for (Link l : c.links()) {
                if (l.linked() && l.external() && !byId.containsKey(l.callee())) {
                    continue; // E2 admitted terminal; a method record always has precedence.
                }
                if (l.linked() && in.contains(l.callee())) {
                    callers.computeIfAbsent(l.callee(), k -> new ArrayList<>()).add(c.id());
                } else if (queued.add(c.id())) {
                    leaving.add(c.id());
                }
            }
        }
        while (!leaving.isEmpty()) {
            String gone = leaving.poll();
            in.remove(gone);
            for (String caller : callers.getOrDefault(gone, List.of())) {
                if (queued.add(caller)) {
                    leaving.add(caller);
                }
            }
        }

        List<Resolved<T>> out = new ArrayList<>();
        for (Candidate<T> c : candidates) {
            if (in.contains(c.id())) {
                if (c.body() == null) {
                    throw new IllegalStateException("a method with no reason and no body is in M*: " + c.id());
                }
                out.add(new Resolved<>(c.id(), c.compiler(), c.body(), List.of()));
                continue;
            }
            List<Ir.Reason> reasons = new ArrayList<>(c.reasons());
            for (Link l : c.links()) {
                if (!(l.linked() && (in.contains(l.callee()) || l.external() && !byId.containsKey(l.callee())))) {
                    reasons.add(Refusal.unknownExternal(l.callee(), l.at(), l.line()));
                }
            }
            out.add(new Resolved<>(c.id(), c.compiler(), null, Refusal.ordered(reasons)));
        }
        return out;
    }

    /** The reasons of a refused method as the record of 2.4. */
    static Ir.Refused refused(Resolved<?> r) {
        return new Ir.Refused(r.id(), r.compiler(), r.reasons());
    }

    /** {@code Optional.of(line)} for a line, empty for none (0). */
    static Optional<Integer> line(int line) {
        return line == 0 ? Optional.empty() : Optional.of(line);
    }
}
