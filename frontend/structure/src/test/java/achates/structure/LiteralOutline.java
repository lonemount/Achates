package achates.structure;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 13.6 read literally and slowly, to judge what {@code Finish} cuts: {@link #inline} puts every outline back in place of its
 * {@code outlined} statement (the nest the structurer built before it cut), and {@link #cut} applies the rule to that nest as the
 * text says: the statements of a root walked in pre-order with their levels, and each array that a statement at level 31 holds,
 * that is not empty and has height at least 2, moved to a new outline.
 */
final class LiteralOutline {
    private LiteralOutline() {}

    /** The method's statements with every {@code outlined} statement replaced by the body of its outline, recursively. */
    static List<Ir.Code> inline(Ir.Lifted m) {
        Map<Integer, List<Ir.Code>> outlines = new HashMap<>();
        m.outlines().forEach(o -> outlines.put(o.id(), o.body()));
        return inline(m.code(), outlines);
    }

    private static List<Ir.Code> inline(List<Ir.Code> array, Map<Integer, List<Ir.Code>> outlines) {
        List<Ir.Code> out = new ArrayList<>();
        for (Ir.Code c : array) {
            switch (c) {
                case Ir.Outlined o -> out.addAll(inline(outlines.get(o.outline()), outlines));
                case Ir.If i -> out.add(new Ir.If(i.cond(), inline(i.then(), outlines), inline(i.els(), outlines), i.line()));
                case Ir.Switch s -> {
                    List<Ir.Case> cases = new ArrayList<>();
                    s.cases().forEach(k -> cases.add(new Ir.Case(k.keys(), inline(k.body(), outlines))));
                    out.add(new Ir.Switch(s.selector(), cases, inline(s.dflt(), outlines), s.line()));
                }
                case Ir.Loop l -> out.add(new Ir.Loop(l.id(), inline(l.body(), outlines)));
                case Ir.Block b -> out.add(new Ir.Block(b.id(), inline(b.body(), outlines)));
                default -> out.add(c);
            }
        }
        return out;
    }

    /** What {@code cut} gives: the body and the outlines' bodies, in id order. */
    record Cut(List<Ir.Code> body, List<List<Ir.Code>> outlines) {}

    static Cut cut(List<Ir.Code> body) {
        List<List<Ir.Code>> pending = new ArrayList<>();
        List<Ir.Code> newBody = walk(body, 1, pending);
        List<List<Ir.Code>> done = new ArrayList<>();
        for (int i = 0; i < pending.size(); i++) { // the list grows: each outline is a root
            done.add(walk(pending.get(i), 1, pending));
        }
        return new Cut(newBody, done);
    }

    private static List<Ir.Code> walk(List<Ir.Code> array, int level, List<List<Ir.Code>> pending) {
        List<Ir.Code> out = new ArrayList<>();
        for (Ir.Code c : array) {
            out.add(switch (c) {
                case Ir.If i -> new Ir.If(i.cond(), held(i.then(), level, pending), held(i.els(), level, pending), i.line());
                case Ir.Switch s -> {
                    List<Ir.Case> cases = new ArrayList<>();
                    for (Ir.Case k : s.cases()) {
                        cases.add(new Ir.Case(k.keys(), held(k.body(), level, pending)));
                    }
                    yield new Ir.Switch(s.selector(), cases, held(s.dflt(), level, pending), s.line());
                }
                case Ir.Loop l -> new Ir.Loop(l.id(), held(l.body(), level, pending));
                case Ir.Block b -> new Ir.Block(b.id(), held(b.body(), level, pending));
                default -> c;
            });
        }
        return out;
    }

    private static List<Ir.Code> held(List<Ir.Code> array, int level, List<List<Ir.Code>> pending) {
        if (level == 31 && !array.isEmpty() && height(array) >= 2) {
            pending.add(array);
            return List.of(new Ir.Outlined(pending.size() - 1));
        }
        return walk(array, level + 1, pending);
    }

    /** The greatest, over the statements, of 1 for one that holds no non-empty array and else 1 plus the height of the highest array it holds. */
    static int height(List<Ir.Code> array) {
        int h = 0;
        for (Ir.Code c : array) {
            int best = 0;
            for (List<Ir.Code> held : arrays(c)) {
                best = Math.max(best, height(held));
            }
            h = Math.max(h, best == 0 ? 1 : 1 + best);
        }
        return h;
    }

    private static List<List<Ir.Code>> arrays(Ir.Code c) {
        List<List<Ir.Code>> out = new ArrayList<>();
        switch (c) {
            case Ir.If i -> {
                out.add(i.then());
                out.add(i.els());
            }
            case Ir.Switch s -> {
                s.cases().forEach(k -> out.add(k.body()));
                out.add(s.dflt());
            }
            case Ir.Loop l -> out.add(l.body());
            case Ir.Block b -> out.add(b.body());
            default -> { }
        }
        return out;
    }

    /** The statements nested deepest: the level of the most deeply nested statement of the array (3.5), 0 when it is empty. */
    static int levels(List<Ir.Code> array) {
        return height(array);
    }
}
