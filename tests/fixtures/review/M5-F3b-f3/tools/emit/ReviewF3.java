package achates.emit;

import achates.ir.Ir;
import achates.own.OwnException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import review.Hooks;

/** The emitter's sites E1 and E2 (the census), each both ways; lines as achates.lift.ReviewF3's. */
public final class ReviewF3 {
    private ReviewF3() {}

    public static List<String> checks() { return List.of("E1.decided", "E1.crash", "E2.decided", "E2.crash"); }

    public static String run(String check) throws Throwable {
        Hooks.reset();
        return switch (check) {
            // E1 the large stack's worker: a check's EmitException as it is; a StackOverflowError internal
            case "E1.decided" -> hooked("achates/emit/LeanEmitter.program", new EmitException("planted decided"), p -> {
                Throwable t = thrown(() -> LeanEmitter.emit(doc("p.T#f()I")));
                return line(t == p && !((EmitException) t).internal(), "the same object: " + obs(t));
            });
            case "E1.crash" -> hooked("achates/emit/LeanEmitter.program", new StackOverflowError("planted"), p -> {
                Throwable t = thrown(() -> LeanEmitter.emit(doc("p.T#f()I")));
                return line(t instanceof EmitException e && e.internal() && e.getCause() == p, obs(t));
            });
            // E2 the checker's failure: internal exactly when the OwnException is
            case "E2.decided" -> {
                Throwable t = thrown(() -> LeanEmitter.emit(doc("p.T#_f()I")));
                yield line(t instanceof EmitException e && !e.internal(), obs(t));
            }
            case "E2.crash" -> hooked("achates/own/OwnChecker.run", new StackOverflowError("planted"), p -> {
                Throwable t = thrown(() -> LeanEmitter.emit(doc("p.T#f()I")));
                return line(t instanceof EmitException e && e.internal() && e.getCause() instanceof OwnException o && o.internal()
                        && o.getCause() == p, obs(t));
            });
            default -> throw new IllegalArgumentException("no check " + check);
        };
    }

    interface Call { Object call() throws Throwable; }

    static Throwable thrown(Call c) {
        try { c.call(); return null; } catch (Throwable t) { return t; }
    }

    static String obs(Throwable t) {
        if (t == null) { return "no failure"; }
        String flag = t instanceof EmitException f ? " internal=" + f.internal() : "";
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
