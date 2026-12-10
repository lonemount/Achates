package achates.own;

import java.util.Optional;
import java.util.SortedMap;
import java.util.TreeMap;

/**
 * What the checker tells the emitter about one statement of an accepted method, in the state of the fixpoint ({@code docs/ownership.md} section 9).
 *
 * @param uses the binding of each reference local that the statement uses (section 4, "Uses"), before the statement, by the local's name
 * @param allocates for an allocation statement, its root {@code A(s)}
 * @param moves for a {@code store} of a reference into a row or a field that is the move of a fresh array or object, the root {@code A(s)} that it places
 * @param copies true for a {@code store} of a reference into a slot of a value class's type: the copy, the tree at the value's path, nothing rebound
 */
public record StatementFacts(SortedMap<String, Bound> uses, Optional<Root> allocates, Optional<Root> moves, boolean copies) {
    public StatementFacts {
        uses = java.util.Collections.unmodifiableSortedMap(new TreeMap<>(uses));
    }

    /** The binding of {@code local} at this statement, if the statement uses it. */
    public Optional<Bound> use(String local) {
        return Optional.ofNullable(uses.get(local));
    }
}
