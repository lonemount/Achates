package review;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeMap;

/**
 * Two readings of docs/ir-spec.md written from the text alone, for the M4-T16b review.
 *
 * <p><b>The class set of 2.6</b> ({@link #classSet}): over a universe of analysed classes (a name, a kind, a superclass, fields,
 * and whether the name or a field holds a character that 2.2 forbids), the words of 2.6 (throwable, object class, modeled
 * exception class, a class that cannot be written with its upward closure) and the smallest set of rules 1 to 4 from the roots
 * that the methods name. {@link #document} writes the document that the lifter must write for those roots: the records of
 * the set, the methods that name the roots, and the refusals of section 7 for the classes that are not object classes.
 *
 * <p><b>The reach of V-CLS-2</b> (10c, {@link #reach}): over the records of any document, the records reached from the named
 * classes by {@code super}, by the type of a field, and by rule 4 (a reached record of kind {@code class} whose chain of
 * {@code super} members through records does not end at a predefined class reaches the records whose {@code super} it is, which
 * are roots of the same reach in turn). The {@link Variant}s are the other readings the brief or a slip would give, for the
 * power checks: they must disagree with the validator somewhere.
 */
public final class ClassSet16 {
    private ClassSet16() {}

    static final String OBJECT = "java.lang.Object";
    static final Set<String> PREDEFINED = Set.copyOf(Probes4.PREDEFINED);
    /** Platform classes that are throwable and not predefined: no class below them is modeled. */
    static final Set<String> PLATFORM_THROWABLE = Set.of("java.io.IOException", "java.lang.Error");
    /** A class whose class file is not on the class path of the run: not analysed; what is below it has no record. */
    static final String OUTSIDE = "q.Out";

    // ---- the universe ----

    record Field(String name, String type, boolean fin) {}

    /** An analysed class. {@code name} is the binary name as the class file spells it (it may hold a character 2.2 forbids). */
    record Cls(String name, String kind, String sup, List<Field> fields) {}

    enum Chain { OBJECT, PREDEFINED, OTHER_THROWABLE, UNKNOWN }

    static boolean fitsName(String name) {
        for (String part : name.split("\\.", -1)) {
            if (part.isEmpty()) {
                return false;
            }
            for (int i = 0; i < part.length(); i++) {
                char ch = part.charAt(i);
                if (ch <= 0x20 || ch == 0x7F || ".;[/#()<>\"\\".indexOf(ch) >= 0) {
                    return false;
                }
            }
        }
        return true;
    }

    static boolean fitsDescriptor(String d) {
        String s = d;
        while (s.startsWith("[")) {
            s = s.substring(1);
        }
        if (s.length() == 1) {
            return "ZBSCIJFD".contains(s);
        }
        return s.startsWith("L") && s.endsWith(";") && fitsName(s.substring(1, s.length() - 1).replace('/', '.'));
    }

    /** What the superclass chain of {@code c} is, followed through analysed classes until a class that is not analysed. */
    static Chain chain(Map<String, Cls> u, String c) {
        Set<String> seen = new HashSet<>();
        String x = c;
        while (u.containsKey(x)) {
            if (!seen.add(x)) {
                return Chain.UNKNOWN; // a cycle of class files links nowhere; never written
            }
            x = u.get(x).sup();
        }
        if (x.equals(OBJECT) || x.equals("java.lang.Record") || x.startsWith("java.util.")) {
            return Chain.OBJECT;
        }
        if (PREDEFINED.contains(x)) {
            return Chain.PREDEFINED;
        }
        if (PLATFORM_THROWABLE.contains(x)) {
            return Chain.OTHER_THROWABLE;
        }
        return Chain.UNKNOWN;
    }

    /** The classes that cannot be written (2.6): the least set that holds the base cases and the analysed superclass of each of its members. */
    static Set<String> unwritable(Map<String, Cls> u) {
        Set<String> bad = new HashSet<>();
        for (Cls c : u.values()) {
            boolean b = !fitsName(c.name()) || (u.containsKey(c.sup()) ? !fitsName(c.sup()) : false);
            for (Field f : c.fields()) {
                b |= !fitsName(f.name()) || !fitsDescriptor(f.type());
            }
            if (b) {
                bad.add(c.name());
            }
        }
        Deque<String> todo = new ArrayDeque<>(bad);
        while (!todo.isEmpty()) {
            String s = u.get(todo.pop()).sup();
            if (u.containsKey(s) && bad.add(s)) {
                todo.push(s);
            }
        }
        return bad;
    }

    static boolean objectClass(Map<String, Cls> u, Set<String> unwritable, String c) {
        return u.containsKey(c) && !unwritable.contains(c) && chain(u, c) == Chain.OBJECT;
    }

    /** A modeled exception class: analysed, writable, throwable, with a chain through writable analysed classes to a predefined class. */
    static boolean modeledException(Map<String, Cls> u, Set<String> unwritable, String c) {
        if (!u.containsKey(c) || unwritable.contains(c)) {
            return false;
        }
        String x = c;
        Set<String> seen = new HashSet<>();
        while (u.containsKey(x)) {
            if (unwritable.contains(x) || !seen.add(x)) {
                return false;
            }
            x = u.get(x).sup();
        }
        return PREDEFINED.contains(x);
    }

    /** The roots: the object classes that a type names (rule 1) and the classes that a throw names (a modeled exception class, or a predefined one). */
    record Roots(List<String> types, List<String> throwsOf) {}

    /** The class set of a document (2.6, rules 1 to 4) as the text states it. */
    static Set<String> classSet(Map<String, Cls> u, Roots roots) {
        Set<String> unw = unwritable(u);
        Set<String> set = new HashSet<>();
        for (String t : roots.types()) {
            if (!objectClass(u, unw, t)) {
                throw new IllegalArgumentException("a type names no object class: " + t);
            }
            set.add(t);
        }
        for (String e : roots.throwsOf()) {
            if (PREDEFINED.contains(e)) {
                continue;
            }
            if (!modeledException(u, unw, e)) {
                throw new IllegalArgumentException("a throw names no modeled exception class: " + e);
            }
            set.add(e);
        }
        boolean more = true;
        while (more) {
            more = false;
            for (String m : new ArrayList<>(set)) {
                Cls c = u.get(m);
                // rule 2: the superclass of a member, when analysed (and it can be written: the set is of such classes)
                if (u.containsKey(c.sup()) && !unw.contains(c.sup())) {
                    more |= set.add(c.sup());
                }
                // rule 3: each object class that the type of a field names
                for (Field f : c.fields()) {
                    if (f.type().startsWith("L")) {
                        String n = f.type().substring(1, f.type().length() - 1).replace('/', '.');
                        if (objectClass(u, unw, n)) {
                            more |= set.add(n);
                        }
                    }
                }
                // rule 4: each analysed class (that can be written) whose super is a member that is an object class of kind class
                if (c.kind().equals("class") && objectClass(u, unw, m)) {
                    for (Cls d : u.values()) {
                        if (d.sup().equals(m) && !unw.contains(d.name())) {
                            more |= set.add(d.name());
                        }
                    }
                }
            }
        }
        return set;
    }

    static String idx(int i) {
        return (i < 10 ? "0" : "") + i;
    }

    static String desc(String name) {
        return "L" + name.replace('.', '/') + ";";
    }

    /** Each control character and each unpaired surrogate of a detail replaced by U+FFFD (section 7). */
    static String replaced(String s) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            b.append(Character.isISOControl(ch) || Character.isSurrogate(ch) ? '�' : ch);
        }
        return b.toString();
    }

    static String jsonEscape(String s) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch == '"' || ch == '\\') {
                b.append('\\').append(ch);
            } else if (ch < 0x20) {
                b.append(String.format("\\u%04x", (int) ch));
            } else {
                b.append(ch);
            }
        }
        return b.toString();
    }

    /** The record of a member of the class set. */
    static String record(Cls c) {
        List<String> fs = new ArrayList<>();
        for (Field f : c.fields()) {
            fs.add(Probes4.fld(f.name(), f.type(), f.fin()));
        }
        return Probes4.cls(c.name(), c.kind(), c.sup(), fs.toArray(new String[0]));
    }

    /**
     * The document the lifter must write for the roots: the records of the class set (sorted by name), one static method of
     * {@code p.M} for each root (a parameter of the type; a throw), and a refused method for each class of {@code refusedTypes}
     * (a parameter whose type is not an object class: {@code UNSUPPORTED_TYPE:<descriptor>}, with the replacement) and, when
     * {@code dispatchRefusal}, one with {@code UNRESOLVED_DISPATCH}.
     */
    static String document(Map<String, Cls> u, Roots roots, Set<String> set, List<String> refusedTypes, boolean dispatchRefusal) {
        TreeMap<String, String> records = new TreeMap<>();
        for (String m : set) {
            records.put(m, record(u.get(m)));
        }
        List<String> methods = new ArrayList<>();
        int i = 0;
        for (String t : roots.types()) {
            methods.add(Probes.lifted("p.M#m" + idx(i++) + "(" + desc(t) + ")V", Probes.param("x", desc(t)), "V", "", Probes.RET_VOID, null));
        }
        for (String e : roots.throwsOf()) {
            methods.add(Probes.lifted("p.M#m" + idx(i++) + "()V", "", "V", "", Probes4.thr(e), null));
        }
        for (String r : refusedTypes) {
            String d = desc(r);
            if (fitsName(r)) {
                // the type row: a parameter whose class is not an object class (the id keeps the name, 2.2 allows it; the detail replaces U+0080 to U+009F)
                methods.add(Probes.refusedM("p.M#m" + idx(i++) + "(" + jsonEscape(d) + ")V", Probes16.rsn("UNSUPPORTED_TYPE", jsonEscape(replaced(d)), null, null)));
            } else {
                // a name that 2.2 forbids is in no id (such a method is no entry): the getfield row names the class, with the replacement
                methods.add(Probes.refusedM("p.M#m" + idx(i++) + "()V", Probes16.rsn("UNSUPPORTED_TYPE", jsonEscape(replaced(d)), 2, 7)));
            }
        }
        if (dispatchRefusal) {
            methods.add(Probes.refusedM("p.M#m" + idx(i++) + "()V", Probes16.rsn("UNRESOLVED_DISPATCH", null, 3, 9)));
        }
        return Probes4.docC(records.isEmpty() ? null : String.join(",", records.values()), methods.toArray(new String[0]));
    }

    // ---- a random universe ----

    static Map<String, Cls> randomUniverse(Random r) {
        int n = 3 + r.nextInt(10);
        Map<String, Cls> u = new LinkedHashMap<>();
        List<String> names = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            String name = "p.C" + (i < 10 ? "0" : "") + i;
            int bn = r.nextInt(100);
            if (bn < 3) {
                name += "#";
            } else if (bn < 6) {
                name += "\u0001";
            } else if (bn < 8) {
                name += "\u0085"; // allowed by 2.2 (not below U+0021, not U+007F): the class can be written
            }
            String kind;
            int k = r.nextInt(100);
            kind = k < 40 ? "class" : k < 75 ? "final" : k < 90 ? "abstract" : "interface";
            String sup;
            if (kind.equals("interface")) {
                sup = OBJECT;
            } else {
                int s = r.nextInt(100);
                List<String> open = new ArrayList<>();
                for (String m : names) {
                    String mk = u.get(m).kind();
                    if (mk.equals("class") || mk.equals("abstract")) {
                        open.add(m);
                    }
                }
                if (s < 50 && !open.isEmpty()) {
                    sup = open.get(r.nextInt(open.size()));
                } else if (s < 58) {
                    sup = "java.lang.RuntimeException";
                } else if (s < 61) {
                    sup = "java.lang.Exception";
                } else if (s < 64) {
                    sup = "java.io.IOException";
                } else if (s < 67) {
                    sup = "java.lang.Error";
                } else if (s < 71) {
                    sup = OUTSIDE;
                } else if (s < 73) {
                    sup = "java.util.AbstractList";
                } else {
                    sup = OBJECT;
                }
            }
            List<Field> fields = new ArrayList<>();
            int nf = r.nextInt(4);
            for (int j = 0; j < nf; j++) {
                int t = r.nextInt(100);
                String type;
                if (t < 30) {
                    type = "I";
                } else if (t < 40) {
                    type = "[I";
                } else if (t < 45) {
                    type = "J";
                } else if (t < 80 && !names.isEmpty()) {
                    type = desc(names.get(r.nextInt(names.size())));
                } else if (t < 85) {
                    type = desc(name); // its own type
                } else if (t < 90) {
                    type = "Ljava/lang/String;";
                } else if (t < 95) {
                    type = desc(OUTSIDE);
                } else {
                    type = "Lp/Nowhere;";
                }
                String fname = "f" + j;
                if (r.nextInt(100) < 3) {
                    fname = "f " + j;
                }
                fields.add(new Field(fname, type, r.nextBoolean()));
            }
            u.put(name, new Cls(name, kind, sup, fields));
            names.add(name);
        }
        return u;
    }

    /** Roots for a universe: 1 to 3 object classes, 0 to 2 throws; null when the universe has no object class. */
    static Roots randomRoots(Map<String, Cls> u, Random r) {
        Set<String> unw = unwritable(u);
        List<String> objects = new ArrayList<>();
        List<String> exns = new ArrayList<>();
        for (String c : u.keySet()) {
            if (objectClass(u, unw, c)) {
                objects.add(c);
            } else if (modeledException(u, unw, c)) {
                exns.add(c);
            }
        }
        if (objects.isEmpty()) {
            return null;
        }
        List<String> types = new ArrayList<>();
        int nt = 1 + r.nextInt(3);
        for (int i = 0; i < nt; i++) {
            String t = objects.get(r.nextInt(objects.size()));
            if (!types.contains(t)) {
                types.add(t);
            }
        }
        List<String> throwsOf = new ArrayList<>();
        int ne = r.nextInt(3);
        for (int i = 0; i < ne; i++) {
            String e = exns.isEmpty() || r.nextInt(4) == 0 ? "java.lang.IllegalStateException" : exns.get(r.nextInt(exns.size()));
            if (!throwsOf.contains(e)) {
                throwsOf.add(e);
            }
        }
        return new Roots(types, throwsOf);
    }

    // ---- the reach of V-CLS-2 (10c) over the records of a document ----

    record Rec(String name, String kind, String sup, List<String> fieldTypes) {}

    enum Variant {
        TEXT,
        /** the brief's plain form: a reached record of kind class reaches its subclasses whatever its chain */
        PLAIN,
        /** rule 4 does not close under itself: a record reached by rule 4 reaches nothing by rule 4 */
        NO_CLOSURE,
        /** rule 4 from a record of kind abstract too */
        ABSTRACT_TOO,
        /** a record reached by rule 4 is not a root of super and field types */
        NO_FIELDS_BELOW,
    }

    static boolean endsAtPredefined(Map<String, Rec> recs, String c) {
        Set<String> seen = new HashSet<>();
        String x = c;
        while (recs.containsKey(x)) {
            if (!seen.add(x)) {
                return false;
            }
            x = recs.get(x).sup();
        }
        return PREDEFINED.contains(x);
    }

    /** The records reached from the named classes, under a reading. */
    static Set<String> reach(Map<String, Rec> recs, Set<String> named, Variant v) {
        Map<String, List<String>> subs = new HashMap<>();
        for (Rec r : recs.values()) {
            subs.computeIfAbsent(r.sup(), k -> new ArrayList<>()).add(r.name());
        }
        Set<String> seen = new HashSet<>();
        Set<String> byRuleFour = new HashSet<>();
        Deque<String> todo = new ArrayDeque<>();
        for (String n : named) {
            if (recs.containsKey(n)) {
                todo.push(n);
            }
        }
        while (!todo.isEmpty()) {
            String c = todo.pop();
            Rec r = recs.get(c);
            if (r == null || !seen.add(c)) {
                continue;
            }
            boolean fromFour = byRuleFour.contains(c);
            if (!(v == Variant.NO_FIELDS_BELOW && fromFour)) {
                todo.push(r.sup());
                for (String t : r.fieldTypes()) {
                    if (t.startsWith("L")) {
                        todo.push(t.substring(1, t.length() - 1).replace('/', '.'));
                    }
                }
            }
            boolean kindOk = r.kind().equals("class") || (v == Variant.ABSTRACT_TOO && r.kind().equals("abstract"));
            boolean chainOk = v == Variant.PLAIN || !endsAtPredefined(recs, c);
            boolean closureOk = v != Variant.NO_CLOSURE || !fromFour;
            if (kindOk && chainOk && closureOk) {
                for (String s : subs.getOrDefault(c, List.of())) {
                    byRuleFour.add(s);
                    todo.push(s);
                }
            }
        }
        return seen;
    }

    /** Random records for the reach differential: any shape, cycles and unknown names included. */
    static Map<String, Rec> randomRecords(Random r) {
        int n = 2 + r.nextInt(9);
        List<String> names = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            names.add("p.R" + i);
        }
        Map<String, Rec> recs = new LinkedHashMap<>();
        for (String name : names) {
            int k = r.nextInt(100);
            String kind = k < 45 ? "class" : k < 70 ? "final" : k < 85 ? "abstract" : "interface";
            int s = r.nextInt(100);
            String sup;
            if (s < 45) {
                sup = names.get(r.nextInt(names.size()));
            } else if (s < 55) {
                sup = Probes4.PREDEFINED.get(r.nextInt(Probes4.PREDEFINED.size()));
            } else if (s < 60) {
                sup = "java.io.IOException";
            } else if (s < 65) {
                sup = "p.Unknown";
            } else if (s < 68) {
                sup = name;
            } else {
                sup = OBJECT;
            }
            List<String> fts = new ArrayList<>();
            int nf = r.nextInt(3);
            for (int j = 0; j < nf; j++) {
                int t = r.nextInt(100);
                fts.add(t < 40 ? "I" : t < 85 ? desc(names.get(r.nextInt(names.size()))) : t < 92 ? "Lp/Unknown;" : "[I");
            }
            recs.put(name, new Rec(name, kind, sup, fts));
        }
        return recs;
    }

    /** The document of the records, with one method that names {@code named} by parameter types (every named class has a record). */
    static String recordsDocument(Map<String, Rec> recs, List<String> named) {
        TreeMap<String, String> records = new TreeMap<>();
        for (Rec r : recs.values()) {
            List<String> fs = new ArrayList<>();
            int j = 0;
            for (String t : r.fieldTypes()) {
                fs.add(Probes4.fld("f" + j++, t, false));
            }
            records.put(r.name(), Probes4.cls(r.name(), r.kind(), r.sup(), fs.toArray(new String[0])));
        }
        StringBuilder params = new StringBuilder();
        StringBuilder sig = new StringBuilder();
        int i = 0;
        for (String n : named) {
            if (params.length() > 0) {
                params.append(',');
            }
            params.append(Probes.param("x" + i++, desc(n)));
            sig.append(desc(n));
        }
        String m = Probes.lifted("p.M#u(" + sig + ")V", params.toString(), "V", "", Probes.RET_VOID, null);
        return Probes4.docC(String.join(",", records.values()), m);
    }
}
