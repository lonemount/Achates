package achates.structure;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.IdentityHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The end of the structurer: the outlining of 13.6, then the numbering of the labels and the order of {@code locals} of 13.7,
 * which make a lifted method of the statements of {@link Build}.
 *
 * <p>Outlining cuts the nest to {@link Ir#MAX_NESTING} levels (3.5). The roots are {@code body} and then each outline as it is
 * made. The statements of a root are walked in pre-order with their levels; when a statement at level 31 holds an array that is
 * not empty and has height at least 2, the array moves, whole and in order, to a new outline (the next id, in the order of the
 * cuts) and is replaced by {@code outlined}. A statement at level 31 then holds only arrays of height at most 1, so none is at
 * level 33. The walk does not enter a cut array: the outline is a root of its own, walked later.
 */
final class Finish {
    private final String id;
    private final Map<Ir.Code, Integer> heights = new IdentityHashMap<>();
    private final List<List<Ir.Code>> cut = new ArrayList<>();
    private final int[] labelIds;
    private int nextLabel;
    private final Set<String> assigned = new LinkedHashSet<>();

    private Finish(String id, int symbols) {
        this.id = id;
        this.labelIds = new int[symbols];
        Arrays.fill(labelIds, -1);
    }

    /** The lifted method for a block form and the statements built from it; {@code symbols} is the number of labels {@link Build} made. */
    static Ir.Lifted finish(BlockForm.Lifted m, List<Ir.Code> body, int symbols) throws StructureFailure {
        Finish f = new Finish(m.id(), symbols);
        List<Ir.Code> root = f.process(body);
        List<List<Ir.Code>> outlineBodies = new ArrayList<>();
        for (int i = 0; i < f.cut.size(); i++) { // the list grows while the roots are processed
            outlineBodies.add(f.process(f.cut.get(i)));
        }
        List<Ir.Code> numbered = f.number(root);
        List<Ir.Outline> outlines = new ArrayList<>();
        for (int i = 0; i < outlineBodies.size(); i++) {
            outlines.add(new Ir.Outline(i, f.number(outlineBodies.get(i))));
        }
        return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), f.locals(m), numbered, outlines);
    }

    // ---- 13.6

    private List<Ir.Code> process(List<Ir.Code> root) {
        return heightOf(root) <= Ir.MAX_NESTING ? root : walk(root, 1);
    }

    /** The height of an array (13.6): the greatest height of its statements, 0 when it is empty. */
    private int heightOf(List<Ir.Code> array) {
        int h = 0;
        for (Ir.Code s : array) {
            h = Math.max(h, heightOf(s));
        }
        return h;
    }

    /** 1 for a statement that holds no non-empty array, else 1 plus the height of the highest array it holds. */
    private int heightOf(Ir.Code s) {
        List<List<Ir.Code>> held = held(s);
        if (held.isEmpty()) {
            return 1;
        }
        Integer known = heights.get(s);
        if (known != null) {
            return known;
        }
        int best = 0;
        for (List<Ir.Code> a : held) {
            best = Math.max(best, heightOf(a));
        }
        int h = best == 0 ? 1 : 1 + best;
        heights.put(s, h);
        return h;
    }

    private static List<List<Ir.Code>> held(Ir.Code s) {
        if (s instanceof Ir.If i) {
            return List.of(i.then(), i.els());
        } else if (s instanceof Ir.Switch sw) {
            List<List<Ir.Code>> out = new ArrayList<>();
            for (Ir.Case c : sw.cases()) {
                out.add(c.body());
            }
            out.add(sw.dflt());
            return out;
        } else if (s instanceof Ir.Loop l) {
            return List.of(l.body());
        } else if (s instanceof Ir.Block b) {
            return List.of(b.body());
        }
        return List.of();
    }

    /** The array of statements at {@code level}, with the arrays below it cut; the same list when nothing in it changes. */
    private List<Ir.Code> walk(List<Ir.Code> array, int level) {
        List<Ir.Code> out = new ArrayList<>(array.size());
        boolean changed = false;
        for (Ir.Code s : array) {
            Ir.Code t = walk(s, level);
            changed |= t != s;
            out.add(t);
        }
        return changed ? out : array;
    }

    private Ir.Code walk(Ir.Code s, int level) {
        if (s instanceof Ir.If i) {
            List<Ir.Code> then = held(i.then(), level);
            List<Ir.Code> els = held(i.els(), level);
            return then == i.then() && els == i.els() ? i : new Ir.If(i.cond(), then, els, i.line());
        } else if (s instanceof Ir.Switch sw) {
            boolean changed = false;
            List<Ir.Case> cases = new ArrayList<>();
            for (Ir.Case c : sw.cases()) {
                List<Ir.Code> body = held(c.body(), level);
                changed |= body != c.body();
                cases.add(body == c.body() ? c : new Ir.Case(c.keys(), body));
            }
            List<Ir.Code> dflt = held(sw.dflt(), level);
            return !changed && dflt == sw.dflt() ? sw : new Ir.Switch(sw.selector(), cases, dflt, sw.line());
        } else if (s instanceof Ir.Loop l) {
            List<Ir.Code> body = held(l.body(), level);
            return body == l.body() ? l : new Ir.Loop(l.id(), body);
        } else if (s instanceof Ir.Block b) {
            List<Ir.Code> body = held(b.body(), level);
            return body == b.body() ? b : new Ir.Block(b.id(), body);
        }
        return s;
    }

    /** An array held by a statement at {@code level}: cut when it is at the last level that may nest and holds a nest. */
    private List<Ir.Code> held(List<Ir.Code> array, int level) {
        if (array.isEmpty()) {
            return array;
        }
        if (level == Ir.MAX_NESTING - 1 && heightOf(array) >= 2) {
            cut.add(array);
            return List.of(new Ir.Outlined(cut.size() - 1));
        }
        return walk(array, level + 1);
    }

    // ---- 13.7

    /** The labels in the order of the text (the root first, a statement before the statements it holds), and the locals as they are assigned. */
    private List<Ir.Code> number(List<Ir.Code> array) throws StructureFailure {
        List<Ir.Code> out = new ArrayList<>(array.size());
        for (Ir.Code s : array) {
            if (s instanceof Ir.Loop l) {
                int label = label(l.id());
                out.add(new Ir.Loop(label, number(l.body())));
            } else if (s instanceof Ir.Block b) {
                int label = label(b.id());
                out.add(new Ir.Block(label, number(b.body())));
            } else if (s instanceof Ir.Break b) {
                out.add(new Ir.Break(target(b.target())));
            } else if (s instanceof Ir.Continue c) {
                out.add(new Ir.Continue(target(c.target())));
            } else if (s instanceof Ir.If i) {
                List<Ir.Code> then = number(i.then());
                out.add(new Ir.If(i.cond(), then, number(i.els()), i.line()));
            } else if (s instanceof Ir.Switch sw) {
                List<Ir.Case> cases = new ArrayList<>();
                for (Ir.Case c : sw.cases()) {
                    cases.add(new Ir.Case(c.keys(), number(c.body())));
                }
                out.add(new Ir.Switch(sw.selector(), cases, number(sw.dflt()), sw.line()));
            } else {
                if (s instanceof Ir.Assign a) {
                    assigned.add(a.local());
                } else if (s instanceof Ir.AssignCall a) {
                    assigned.add(a.local());
                }
                out.add(s);
            }
        }
        return out;
    }

    private int label(int symbol) throws StructureFailure {
        if (symbol < 0 || symbol >= labelIds.length || labelIds[symbol] != -1) {
            throw new StructureFailure(id, "the label symbol " + symbol + " is out of range or met twice");
        }
        labelIds[symbol] = nextLabel++;
        return labelIds[symbol];
    }

    private int target(int symbol) throws StructureFailure {
        if (symbol < 0 || symbol >= labelIds.length || labelIds[symbol] == -1) {
            throw new StructureFailure(id, "a jump to the label symbol " + symbol + ", which no statement before it holds");
        }
        return labelIds[symbol];
    }

    /** The lifter's locals in the order of their first assignment in the text (V-LOC-1). */
    private List<Ir.Local> locals(BlockForm.Lifted m) throws StructureFailure {
        Map<String, Ir.Local> byName = new java.util.HashMap<>();
        for (Ir.Local l : m.locals()) {
            if (byName.put(l.name(), l) != null) {
                throw new StructureFailure(id, "the local " + l.name() + " is listed twice");
            }
        }
        Set<String> params = new java.util.HashSet<>();
        for (Ir.Param p : m.params()) {
            params.add(p.name());
        }
        List<Ir.Local> out = new ArrayList<>();
        for (String name : assigned) {
            if (params.contains(name)) {
                continue;
            }
            Ir.Local l = byName.remove(name);
            if (l == null) {
                throw new StructureFailure(id, "a statement assigns " + name + ", which is neither a parameter nor a local of the block form");
            }
            out.add(l);
        }
        if (!byName.isEmpty()) {
            throw new StructureFailure(id, "the locals " + byName.keySet() + " are assigned by no statement of the structured body");
        }
        return out;
    }
}
