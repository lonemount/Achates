package achates.cli;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.IntPredicate;

/**
 * The rewrites of the structurer's output that {@code mutation/catalog.toml} names (kind {@code ir-rewrite}, M2-T11). Each takes
 * a method and changes the statements it matches, in a way that is a plausible structurer bug. The exact matching of each is in
 * {@code docs/notes/mutation.md}; the table is {@code plan/M2-tasks.md}, M2-T11.
 *
 * <p>A <em>place</em> is one match, numbered in the order of a traversal that does not depend on which places are chosen (the arms
 * of an {@code if} first, the body of an outline where its {@code outlined} statement stands). {@link #apply(Ir.Document, String)}
 * applies every place, then every place that keeps the document valid when the whole does not: a place whose result is not a valid
 * document (the validator of {@code docs/ir-spec.md} sections 10 and 10a decides: a statement after one that cannot complete, a
 * local read before it is assigned) is not a place.
 */
final class IrRewrites {
    private IrRewrites() {}

    static final List<String> NAMES = List.of("break-outer", "continue-as-break", "drop-else", "swap-arms", "cmp-strict", "fallthrough-break");

    /** What a rewrite did to a document. */
    record Applied(Ir.Document document, int places, int methods, int skipped) {}

    /** What a rewrite did to one method: the new method, the places there are, the places applied. */
    record Done(Ir.Lifted method, int total, int applied) {}

    /** Applies {@code name} at every place of every lifted method of {@code doc} that leaves the method valid. */
    static Applied apply(Ir.Document doc, String name) {
        if (!NAMES.contains(name)) {
            throw new IllegalArgumentException("no ir-rewrite " + name + " (" + String.join(", ", NAMES) + ")");
        }
        List<Ir.Method> out = new ArrayList<>(doc.methods());
        int places = 0;
        int methods = 0;
        int skipped = 0;
        for (int i = 0; i < out.size(); i++) {
            if (!(out.get(i) instanceof Ir.Lifted m)) {
                continue;
            }
            int total = run(m, name, k -> false).total();
            if (total == 0) {
                continue;
            }
            Done all = run(m, name, k -> true);
            if (valid(doc, out, i, all.method())) {
                out.set(i, all.method());
                places += all.applied();
                methods += all.applied() > 0 ? 1 : 0;
                continue;
            }
            // not every place keeps the method valid: take them one at a time, in order, each kept when the method stays valid
            Set<Integer> chosen = new HashSet<>();
            for (int k = 0; k < total; k++) {
                Set<Integer> with = new HashSet<>(chosen);
                with.add(k);
                if (valid(doc, out, i, run(m, name, with::contains).method())) {
                    chosen = with;
                }
            }
            Done some = run(m, name, chosen::contains);
            skipped += total - chosen.size();
            if (some.applied() > 0) {
                out.set(i, some.method());
                places += some.applied();
                methods++;
            }
        }
        return new Applied(DocumentDerivation.withMethods(doc, out), places, methods, skipped);
    }

    private static boolean valid(Ir.Document doc, List<Ir.Method> current, int index, Ir.Lifted replaced) {
        List<Ir.Method> ms = new ArrayList<>(current);
        ms.set(index, replaced);
        return IrValidator.validate(IrWriter.write(DocumentDerivation.withMethods(doc, ms))).isEmpty();
    }

    /** One method through one rewrite, applying the places that {@code chosen} holds. */
    static Done run(Ir.Lifted m, String name, IntPredicate chosen) {
        Walker w = new Walker(m, name, chosen);
        List<Ir.Code> code = w.body(m.code());
        List<Ir.Outline> outlines = new ArrayList<>();
        for (Ir.Outline o : m.outlines()) {
            outlines.add(w.outlineBodies.containsKey(o.id()) ? new Ir.Outline(o.id(), w.outlineBodies.get(o.id())) : o);
        }
        return new Done(new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), code, outlines), w.next, w.applied);
    }

    /** A loop or a block that encloses the statement being visited. */
    private static final class Scope {
        final int id;
        final boolean loop;
        /** The id of the nearest loop outside this loop, or -1. */
        final int outerLoop;
        boolean sawBreak;

        Scope(int id, boolean loop, int outerLoop) {
            this.id = id;
            this.loop = loop;
            this.outerLoop = outerLoop;
        }
    }

    private static final class Walker {
        final Ir.Lifted method;
        final String name;
        final IntPredicate chosen;
        final Map<Integer, List<Ir.Code>> outlineBodies = new HashMap<>();
        final Map<Integer, Ir.Outline> outlineById = new HashMap<>();
        /** The enclosing loops and blocks, outermost first. */
        final List<Scope> scopes = new ArrayList<>();
        /** For {@code fallthrough-break}: the blocks whose {@code break} inside the switch being visited is retargeted, to what. */
        Map<Integer, Integer> fall = Map.of();
        int next;
        int applied;
        /** Above 0, the code visited is being thrown away (the {@code else} that {@code drop-else} drops): its places are numbered, never applied. */
        int dry;

        Walker(Ir.Lifted method, String name, IntPredicate chosen) {
            this.method = method;
            this.name = name;
            this.chosen = chosen;
            for (Ir.Outline o : method.outlines()) {
                outlineById.put(o.id(), o);
            }
        }

        /** Numbers a place and says whether it is applied. */
        boolean take() {
            int k = next++;
            if (dry > 0 || !chosen.test(k)) {
                return false;
            }
            applied++;
            return true;
        }

        List<Ir.Code> body(List<Ir.Code> a) {
            List<Ir.Code> out = new ArrayList<>(a.size());
            for (int i = 0; i < a.size(); i++) {
                out.add(code(a.get(i), i < a.size() - 1));
            }
            return out;
        }

        /** {@code followed}: a statement comes after this one in its array. */
        Ir.Code code(Ir.Code c, boolean followed) {
            switch (c) {
                case Ir.If s -> {
                    Ir.Cond cond = s.cond();
                    if (name.equals("cmp-strict") && s.cond() instanceof Ir.Cmp cmp && flips(cmp.op()) && take()) {
                        cond = new Ir.Cmp(flip(cmp.op()), cmp.left(), cmp.right());
                    }
                    boolean drop = name.equals("drop-else") && !s.els().isEmpty() && take();
                    boolean swap = name.equals("swap-arms") && !s.then().equals(s.els()) && take();
                    List<Ir.Code> then = body(s.then());
                    List<Ir.Code> els;
                    if (drop) {
                        // the dropped arm is still numbered, so that the numbers do not depend on the choice
                        dry++;
                        body(s.els());
                        dry--;
                        els = List.of();
                    } else {
                        els = body(s.els());
                    }
                    return swap ? new Ir.If(cond, els, then, s.line()) : new Ir.If(cond, then, els, s.line());
                }
                case Ir.Switch s -> {
                    List<Ir.Case> cases = new ArrayList<>();
                    for (Ir.Case k : s.cases()) {
                        cases.add(new Ir.Case(k.keys(), body(k.body())));
                    }
                    return new Ir.Switch(s.selector(), cases, body(s.dflt()), s.line());
                }
                case Ir.Loop s -> {
                    int outer = -1;
                    for (Scope sc : scopes) {
                        if (sc.loop) {
                            outer = sc.id;
                        }
                    }
                    scopes.add(new Scope(s.id(), true, outer));
                    List<Ir.Code> b = body(s.body());
                    scopes.remove(scopes.size() - 1);
                    return new Ir.Loop(s.id(), b);
                }
                case Ir.Block s -> {
                    // fallthrough-break: a break of this block from a switch that is a statement of its body, when code follows the block and
                    // something encloses it, leaves that enclosing statement instead
                    Integer around = followed && !scopes.isEmpty() ? scopes.get(scopes.size() - 1).id : null;
                    scopes.add(new Scope(s.id(), false, -1));
                    List<Ir.Code> out = new ArrayList<>();
                    for (int i = 0; i < s.body().size(); i++) {
                        Ir.Code inner = s.body().get(i);
                        if (around != null && name.equals("fallthrough-break") && inner instanceof Ir.Switch) {
                            Map<Integer, Integer> saved = fall;
                            Map<Integer, Integer> now = new HashMap<>(saved);
                            now.put(s.id(), around);
                            fall = now;
                            out.add(code(inner, i < s.body().size() - 1));
                            fall = saved;
                        } else {
                            out.add(code(inner, i < s.body().size() - 1));
                        }
                    }
                    scopes.remove(scopes.size() - 1);
                    return new Ir.Block(s.id(), out);
                }
                case Ir.Break s -> {
                    if (name.equals("break-outer")) {
                        Scope target = find(s.target());
                        if (target != null && target.loop && target.outerLoop >= 0) {
                            boolean first = !target.sawBreak;
                            target.sawBreak = true;
                            // the first break of an inner loop stays, so that the loop can still end where it did
                            if (!first && take()) {
                                return new Ir.Break(target.outerLoop);
                            }
                        }
                    } else if (name.equals("fallthrough-break") && fall.containsKey(s.target()) && take()) {
                        return new Ir.Break(fall.get(s.target()));
                    }
                    return s;
                }
                case Ir.Continue s -> {
                    if (name.equals("continue-as-break") && take()) {
                        return new Ir.Break(s.target());
                    }
                    return s;
                }
                case Ir.Outlined s -> {
                    // the body of the outline is visited here, in the scope of the statement (3.5)
                    Ir.Outline o = outlineById.get(s.outline());
                    if (o != null && !outlineBodies.containsKey(o.id())) {
                        outlineBodies.put(o.id(), body(o.body()));
                    }
                    return s;
                }
                default -> {
                    return c;
                }
            }
        }

        private Scope find(int id) {
            for (int i = scopes.size() - 1; i >= 0; i--) {
                if (scopes.get(i).id == id) {
                    return scopes.get(i);
                }
            }
            return null;
        }
    }

    private static boolean flips(Ir.CmpOp op) {
        return op != Ir.CmpOp.icmpeq && op != Ir.CmpOp.icmpne;
    }

    /** A strict comparison becomes non-strict and the reverse. */
    static Ir.CmpOp flip(Ir.CmpOp op) {
        return switch (op) {
            case icmplt -> Ir.CmpOp.icmple;
            case icmple -> Ir.CmpOp.icmplt;
            case icmpgt -> Ir.CmpOp.icmpge;
            case icmpge -> Ir.CmpOp.icmpgt;
            default -> op;
        };
    }
}
