package review;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The reviewer's second reading of {@code docs/ir-spec.md} 3.2.3 ("In range") and L19 (d) for M4-T2a, on IR documents (parsed JSON): for each
 * lifted method, the T-locals of each narrow type {@code T} ({@code Z}, {@code B}, {@code S}, {@code C}) as the largest set of non-parameter
 * {@code I} locals whose every assignment has a value in range of {@code T} given the set (rules 1 to 7), and then every argument of a call
 * for a parameter of a narrow type: it must be in range of that type. A call that the document holds with an argument that is not is a call
 * that L19 (d) does not link, written as a call node: the callee's model would take a value outside its type (A1: the JVM does not narrow an
 * argument), so the method's model can differ from the JVM.
 */
final class Range2a {
    private Range2a() {}

    /** The narrow types and their ranges; the nesting of the text ("the range of Z lies in all four; that of B in B and S; ..."). */
    static final String NARROW = "ZBSC";

    static boolean within(char inner, char outer) {
        if (inner == 'Z') return true;
        if (inner == 'B') return outer == 'B' || outer == 'S';
        return inner == outer;   // S in S, C in C
    }

    static long lo(char t) { return t == 'Z' ? 0 : t == 'B' ? -128 : t == 'S' ? -32768 : 0; }

    static long hi(char t) { return t == 'Z' ? 1 : t == 'B' ? 127 : t == 'S' ? 32767 : 65535; }

    /** What one document gives: the calls with a narrow parameter that were judged, and the problems. */
    record Result(int calls, List<String> problems) {}

    @SuppressWarnings("unchecked")
    static Result judge(Map<String, Object> doc) {
        Map<String, Map<String, String>> fieldTypes = new HashMap<>();   // class (binary) -> field -> descriptor
        for (Object c : list(doc.get("classes"))) {
            Map<String, Object> cr = (Map<String, Object>) c;
            Map<String, String> fs = new HashMap<>();
            for (Object f : list(cr.get("fields"))) fs.put((String) ((Map<String, Object>) f).get("name"), (String) ((Map<String, Object>) f).get("type"));
            fieldTypes.put((String) cr.get("name"), fs);
        }
        int calls = 0;
        List<String> problems = new ArrayList<>();
        for (Object m : list(doc.get("methods"))) {
            Map<String, Object> rec = (Map<String, Object>) m;
            if (rec.containsKey("refused")) continue;
            String id = (String) rec.get("id");
            Map<String, String> types = new HashMap<>();
            Set<String> params = new HashSet<>();
            for (Object p : list(rec.get("params"))) { types.put(name(p), type(p)); params.add(name(p)); }
            for (Object l : list(rec.get("locals"))) types.put(name(l), type(l));
            List<Map<String, Object>> assigns = new ArrayList<>(), callNodes = new ArrayList<>();
            List<Object> bodies = new ArrayList<>();
            bodies.add(rec.get("body"));
            for (Object o : list(rec.get("outlines"))) bodies.add(((Map<String, Object>) o).get("body"));
            for (Object b : bodies) walk(list(b), assigns, callNodes);
            Ctx ctx = new Ctx(types, fieldTypes);
            Map<Character, Set<String>> xs = new LinkedHashMap<>();
            for (char t : NARROW.toCharArray()) {
                Set<String> x = new HashSet<>();
                for (Map<String, Object> a : assigns) {
                    String l = (String) a.get("local");
                    if (!params.contains(l) && "I".equals(types.get(l))) x.add(l);
                }
                boolean changed = true;
                while (changed) {
                    changed = false;
                    for (Map<String, Object> a : assigns) {
                        String l = (String) a.get("local");
                        if (x.contains(l) && !assignInRange((Map<String, Object>) a.get("value"), t, x, ctx)) { x.remove(l); changed = true; }
                    }
                }
                xs.put(t, x);
            }
            for (Map<String, Object> c : callNodes) {
                String target = (String) c.get("target");
                List<Object> args = list(c.get("args"));
                boolean instance = c.containsKey("dispatch");
                List<String> ps = descriptorParams(target.substring(target.indexOf('(')));
                for (int i = 0; i < ps.size(); i++) {
                    String p = ps.get(i);
                    if (p.length() != 1 || NARROW.indexOf(p.charAt(0)) < 0) continue;
                    calls++;
                    char t = p.charAt(0);
                    Object arg = args.get(instance ? i + 1 : i);
                    if (!inRange((Map<String, Object>) arg, t, xs.get(t), ctx)) {
                        problems.add(id + ": the call of " + target + " passes " + compact(arg) + " for its parameter " + i + " of type " + t
                                + ", which 3.2.3 does not show in range (T-locals of " + t + ": " + new java.util.TreeSet<>(xs.get(t)) + ")");
                    }
                }
            }
        }
        return new Result(calls, problems);
    }

    record Ctx(Map<String, String> types, Map<String, Map<String, String>> fieldTypes) {}

    @SuppressWarnings("unchecked")
    static void walk(List<Object> stmts, List<Map<String, Object>> assigns, List<Map<String, Object>> calls) {
        for (Object o : stmts) {
            Map<String, Object> s = (Map<String, Object>) o;
            String k = (String) s.get("k");
            switch (k) {
                case "assign" -> {
                    assigns.add(s);
                    Map<String, Object> v = (Map<String, Object>) s.get("value");
                    if ("call".equals(v.get("k"))) calls.add(v);
                }
                case "call" -> calls.add(s);
                case "if" -> { walk(list(s.get("then")), assigns, calls); walk(list(s.get("else")), assigns, calls); }
                case "loop", "block" -> walk(list(s.get("body")), assigns, calls);
                case "switch" -> {
                    for (Object c : list(s.get("cases"))) walk(list(((Map<String, Object>) c).get("body")), assigns, calls);
                    walk(list(s.get("default")), assigns, calls);
                }
                default -> { }
            }
        }
    }

    /** The value of an assignment in range of {@code t} given {@code x}: rules 1 to 5 on the expression, 6 and 7 on a call node or a heap read. */
    @SuppressWarnings("unchecked")
    static boolean assignInRange(Map<String, Object> v, char t, Set<String> x, Ctx ctx) {
        String k = (String) v.get("k");
        if ("call".equals(k)) {                                                                   // rule 6
            String target = (String) v.get("target");
            String ret = target.substring(target.indexOf(')') + 1);
            return ret.length() == 1 && NARROW.indexOf(ret.charAt(0)) >= 0 && within(ret.charAt(0), t);
        }
        if ("load".equals(k)) {                                                                   // rule 7, else rule 5
            Map<String, Object> place = (Map<String, Object>) v.get("place");
            String elemType = placeType(place, ctx);
            if (!"local".equals(place.get("k"))) return elemType != null && elemType.length() == 1 && NARROW.indexOf(elemType.charAt(0)) >= 0 && within(elemType.charAt(0), t);
        }
        return inRange(v, t, x, ctx);
    }

    /** The type of a place: a local's, an element's (the array's element type), a field's (its record's descriptor). */
    @SuppressWarnings("unchecked")
    static String placeType(Map<String, Object> place, Ctx ctx) {
        String k = (String) place.get("k");
        if ("local".equals(k)) return ctx.types().get(place.get("name"));
        if ("elem".equals(k)) {
            String a = placeType((Map<String, Object>) place.get("array"), ctx);
            return a != null && a.startsWith("[") ? a.substring(1) : null;
        }
        if ("field".equals(k)) {
            Map<String, String> fs = ctx.fieldTypes().get(place.get("class"));
            return fs == null ? null : fs.get(place.get("name"));
        }
        return null;
    }

    /** An expression in range of {@code t} given {@code x} (rules 1 to 5). */
    @SuppressWarnings("unchecked")
    static boolean inRange(Map<String, Object> e, char t, Set<String> x, Ctx ctx) {
        String k = (String) e.get("k");
        switch (k) {
            case "const" -> {                                                                     // rule 1
                if (!"I".equals(e.get("type"))) return false;
                long v = Long.parseLong((String) e.get("value"));
                return lo(t) <= v && v <= hi(t);
            }
            case "conv" -> {                                                                      // rule 2
                String op = (String) e.get("op");
                return switch (op) {
                    case "i2b", "ofByte" -> t == 'B' || t == 'S';
                    case "i2s", "ofShort" -> t == 'S';
                    case "i2c", "ofChar" -> t == 'C';
                    case "ofBool" -> true;
                    default -> false;
                };
            }
            case "binop" -> {
                String op = (String) e.get("op");
                Map<String, Object> l = (Map<String, Object>) e.get("left"), r = (Map<String, Object>) e.get("right");
                if (op.equals("iand")) {                                                          // rule 4
                    for (Map<String, Object> c : List.of(l, r)) {
                        if ("const".equals(c.get("k")) && "I".equals(c.get("type"))) {
                            long v = Long.parseLong((String) c.get("value"));
                            if (0 <= v && v <= hi(t) && lo(t) <= v) return true;
                        }
                    }
                }
                if (op.equals("iand") || op.equals("ior") || op.equals("ixor")) return inRange(l, t, x, ctx) && inRange(r, t, x, ctx);   // rule 3
                return false;
            }
            case "load" -> {                                                                      // rule 5
                Map<String, Object> place = (Map<String, Object>) e.get("place");
                return "local".equals(place.get("k")) && x.contains(place.get("name"));
            }
            default -> { return false; }
        }
    }

    /** The parameter descriptors of a method descriptor, in order. */
    static List<String> descriptorParams(String desc) {
        List<String> out = new ArrayList<>();
        String p = desc.substring(1, desc.indexOf(')'));
        int i = 0;
        while (i < p.length()) {
            int s = i;
            while (p.charAt(i) == '[') i++;
            if (p.charAt(i) == 'L') i = p.indexOf(';', i);
            i++;
            out.add(p.substring(s, i));
        }
        return out;
    }

    @SuppressWarnings("unchecked")
    static List<Object> list(Object o) { return o == null ? List.of() : (List<Object>) o; }

    @SuppressWarnings("unchecked")
    static String name(Object o) { return (String) ((Map<String, Object>) o).get("name"); }

    @SuppressWarnings("unchecked")
    static String type(Object o) { return (String) ((Map<String, Object>) o).get("type"); }

    static String compact(Object o) {
        try { return new com.fasterxml.jackson.databind.ObjectMapper().writeValueAsString(o); }
        catch (Exception e) { return String.valueOf(o); }
    }
}
