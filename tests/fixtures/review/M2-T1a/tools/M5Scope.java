import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/**
 * M5-T1d's dry run (reviewer, 2026-10-10): where the M2 readings of the review sets stop since the lifter of M5 (M5-T1d) decides a
 * {@code getstatic} by docs/ir-spec.md L38 and translates an extracted read as a {@code load} of a {@code static} place (3.1, 2.7). The
 * readings are those of {@link M4Scope}'s comment; Relift2 (M2) refuses every {@code getstatic} with the generic row
 * {@code UNSUPPORTED_INSN:getstatic} at the instruction, as the text of M2 did, and L38.1 keeps that row for a read it does not link. A
 * record of the trusted document is M5's, outside the M2 readings, when
 * <ul>
 *   <li>it holds a {@code static} place (section 9 spells it {@code "k":"static"}: a lifted method with an extracted read);</li>
 *   <li>it has a {@code CLINIT_SIDE_EFFECT} row (a code that only M5 gives: L38.2's class clauses, L38.3, L38.4, 2.7's sharing);</li>
 *   <li>or the second reading's record has the generic row at an instruction where the trusted record has not: L38 links that read (a
 *       stage's row there, {@code MUTABLE_STATIC}, {@code FLOAT:<descriptor>}, {@code UNSUPPORTED_TYPE:<descriptor>}, {@code CLINIT_SIDE_EFFECT};
 *       the walk's {@code NULL_ELEMENTS}; or no row for an extracted read in a method refused for something else).</li>
 * </ul>
 * Every other record must still be the M2 reading's byte for byte: an unlinked read has the generic row on both sides. Which reads L38
 * links is not an M2 reading's to say; review/M2-T6a's {@code tools/l38/Reads6a.java} judges the rows at every {@code getstatic} of every
 * golden, and the document's {@code constants}, by review/M1-S1's {@code Statics5} (the reviewer's reading of L38 and 2.7), so a record
 * that this class leaves out is checked there from the text.
 */
final class M5Scope {
    private M5Scope() {}

    /** The ids of the trusted records that are M5's (the class comment), given the second reading's document and the trusted records by id. */
    static Set<String> ids(Map<String, Object> second, Map<String, Map<String, Object>> trusted) {
        Map<String, Map<String, Object>> secondById = new HashMap<>();
        for (Object x : Spec2.l(second.get("methods"))) secondById.put((String) Spec2.m(x).get("id"), Spec2.m(x));
        Set<String> out = new TreeSet<>();
        for (Map<String, Object> t : trusted.values()) {
            String id = (String) t.get("id");
            if (M4Scope.compact(t).contains("\"k\":\"static\"")) { out.add(id); continue; }
            Set<String> generic = new HashSet<>();
            boolean clinit = false;
            for (Object o : Spec2.l(t.get("refused"))) {
                Map<String, Object> r = Spec2.m(o);
                if ("CLINIT_SIDE_EFFECT".equals(r.get("code"))) clinit = true;
                if (genericAt(r) != null) generic.add(genericAt(r));
            }
            if (clinit) { out.add(id); continue; }
            Map<String, Object> s = secondById.get(id);
            if (s != null) for (Object o : Spec2.l(s.get("refused"))) {
                String at = genericAt(Spec2.m(o));
                if (at != null && !generic.contains(at)) { out.add(id); break; }
            }
        }
        return out;
    }

    /** The offset of a generic row {@code UNSUPPORTED_INSN:getstatic} at an instruction, as text, or null. */
    static String genericAt(Map<String, Object> r) {
        return "UNSUPPORTED_INSN".equals(r.get("code")) && "getstatic".equals(r.get("detail")) && r.get("at") != null ? String.valueOf(r.get("at")) : null;
    }
}
