package achates.own;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** KN4's partition laws, independently of the statement transfers. */
@Tag("fast")
class StateTest {
    private static final Path P = new Path(Root.param(0), List.of());
    private static final Path F = P.plus(PathStep.field("v"));
    private static final Binding M = Binding.ref(P).join(Binding.NULL);

    @Test void copiesRefineTogetherButEqualBindingsDoNot() {
        State entry = State.of(Map.of("a", M)).read("a", M);
        State copies = entry.copy("b", "a").with("c", M);
        State yes = copies.refine("b", true);
        assertEquals(Binding.ref(P), yes.get("a"));
        assertEquals(Binding.ref(P), yes.get("b"));
        assertEquals(M, yes.get("c"));
        assertEquals(Binding.NULL, copies.refine("a", false).get("b"));
        State split = copies.with("a", Binding.NULL).refine("b", true);
        assertEquals(Binding.NULL, split.get("a"));
        assertEquals(Binding.ref(P), split.get("b"));
    }

    @Test void aHeldSlotKeepsItsBindingWithoutAnyLocals() {
        Binding field = Binding.ref(F).join(Binding.NULL);
        State st = State.of(Map.of()).read("x", field).refine("x", true).with("x", Binding.NULL);
        assertEquals(Binding.ref(F), st.read("y", field).get("y"));
        State written = st.invalidate(p -> MethodAnalysis.covered(F, p));
        assertEquals(field, written.read("y", field).get("y"));
        assertEquals(field, st.join(written).read("y", field).get("y"));
    }

    @Test void joinsIntersectCopiesAndHoldsAndKeepBottomAsIdentity() {
        State st = State.of(Map.of("a", M)).read("a", M).copy("b", "a");
        State split = st.with("b", Binding.NULL);
        State joined = st.join(split);
        assertEquals(M, joined.get("b"));
        assertEquals(M, joined.refine("a", true).get("b"));
        assertEquals(joined, split.join(st));
        assertEquals(st, st.join(State.BOT));
        assertEquals(st, State.BOT.join(st));
        assertEquals(st, st.join(st));
        assertNotEquals(st, joined);
    }

    @Test void invalidationStalesAllCopiesAndDropsTheirHolds() {
        State st = State.of(Map.of()).read("x", Binding.ref(F)).copy("y", "x");
        State out = st.invalidate(p -> MethodAnalysis.covered(F, p));
        assertTrue(out.get("x").stale());
        assertEquals(out.get("x"), out.get("y"));
        assertEquals(Binding.ref(F), out.read("z", Binding.ref(F)).get("z"));
        assertTrue(out.read("z", Binding.ref(F)).get("x").stale());
    }

    @Test void aConditionalMoveRebindsCopiesAndStalesIndependentAliases() {
        Root root = Root.alloc(0);
        Binding fresh = Binding.ref(new Path(root, List.of())).join(Binding.NULL);
        State st = State.of(Map.of()).read("x", fresh).copy("copy", "x").with("independent", fresh);
        State moved = st.maybeMove("x", root, F);
        assertEquals(Binding.ref(F).join(Binding.NULL), moved.get("x"));
        assertEquals(moved.get("x"), moved.get("copy"));
        assertTrue(moved.get("independent").stale());
        assertEquals(moved.get("x"), moved.read("reread", Binding.ref(F).join(Binding.NULL)).get("reread"));
    }
}
