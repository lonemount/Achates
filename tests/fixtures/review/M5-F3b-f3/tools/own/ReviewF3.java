package achates.own;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import review.Hooks;

/** The checker's sites O1 and O2 (the census), each both ways; lines as achates.lift.ReviewF3's. */
public final class ReviewF3 {
    private ReviewF3() {}

    public static List<String> checks() { return List.of("O1.decided", "O1.crash", "O1.runtime", "O2.interrupt"); }

    public static String run(String check) throws Throwable {
        Hooks.reset();
        return switch (check) {
            // O1 the large stack's worker: a check's OwnException as it is; a StackOverflowError internal; a RuntimeException rethrown
            case "O1.decided" -> {
                Throwable t = thrown(() -> OwnChecker.check(doc("p.T#_f()I")));
                yield line(t instanceof OwnException o && !o.internal(), obs(t));
            }
            case "O1.crash" -> hooked("achates/own/OwnChecker.run", new StackOverflowError("planted"), p -> {
                Throwable t = thrown(() -> OwnChecker.check(doc("p.T#f()I")));
                return line(t instanceof OwnException o && o.internal() && o.getCause() == p, obs(t));
            });
            case "O1.runtime" -> hooked("achates/own/OwnChecker.run", new IllegalStateException("planted crash"), p -> {
                Throwable t = thrown(() -> OwnChecker.check(doc("p.T#f()I")));
                return line(t == p, "the same unchecked throwable: " + obs(t));
            });
            // O2 an interrupted wait is internal
            case "O2.interrupt" -> {
                java.util.concurrent.CountDownLatch gate = new java.util.concurrent.CountDownLatch(1);
                Hooks.hold("achates/own/OwnChecker.run", gate); // the worker waits: the join is still waiting when interrupted
                try {
                    Thread.currentThread().interrupt();
                    Throwable t = thrown(() -> OwnChecker.check(doc("p.T#f()I")));
                    yield line(t instanceof OwnException o && o.internal() && o.getCause() instanceof InterruptedException, obs(t));
                } finally {
                    Thread.interrupted();
                    gate.countDown();
                }
            }
            default -> throw new IllegalArgumentException("no check " + check);
        };
    }

    interface Call { Object call() throws Throwable; }

    static Throwable thrown(Call c) {
        try { c.call(); return null; } catch (Throwable t) { return t; }
    }

    static String obs(Throwable t) {
        if (t == null) { return "no failure"; }
        String flag = t instanceof OwnException f ? " internal=" + f.internal() : "";
        return t.getClass().getSimpleName() + flag + " \"" + String.valueOf(t.getMessage()).replaceAll("[\\r\\n]+", " ") + "\" cause " + chain(t.getCause());
    }

    static String chain(Throwable t) {
        if (t == null) { return "-"; }
        List<String> names = new ArrayList<>();
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable x = t; x != null && seen.add(x); x = x.getCause()) { names.add(x.getClass().getSimpleName()); }
        return String.join(" < ", names);
    }

    static String line(boolean ok, String text) { return (ok ? "ok   " : "FAIL ") + text; }

    interface Check { String check(Throwable planted) throws Throwable; }

    static String hooked(String key, Throwable planted, Check check) throws Throwable {
        Hooks.arm(key, planted);
        String out = check.check(planted);
        if (!Hooks.fired(key)) { return line(false, out.substring(5) + " (the hook " + key + " was not reached)"); }
        return out;
    }

    static Ir.Document doc(String id) {
        return new Ir.Document(List.of(new Ir.Lifted(id, Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty())))));
    }
}
