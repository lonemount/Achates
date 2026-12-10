package achates.own;

import java.util.Collections;
import java.util.Optional;
import java.util.SortedMap;
import java.util.TreeMap;

/**
 * The resolution of one accepted method ({@code docs/ownership.md} section 9): for each statement that uses a reference local, allocates or moves, in
 * a reachable state, its {@link StatementFacts}. A statement in the unreachable state {@code ⊥} has no entry, and neither has one that uses no
 * reference local, allocates nothing and moves nothing. It is the output of the analysis that wrote the manifest, never of another one.
 */
public record MethodResolution(String id, SortedMap<StmtAddr, StatementFacts> statements) {
    public MethodResolution {
        statements = Collections.unmodifiableSortedMap(new TreeMap<>(statements));
    }

    /** The facts of the statement at {@code addr}, if it has any. */
    public Optional<StatementFacts> at(StmtAddr addr) {
        return Optional.ofNullable(statements.get(addr));
    }
}
