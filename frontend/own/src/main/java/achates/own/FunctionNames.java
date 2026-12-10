package achates.own;

import achates.ir.Ir;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The Lean name of the function of a method ({@code docs/naming.md}, "Names", "Overloads" and "Functions under functions"), which the manifest
 * records as {@code lean} ({@code docs/ownership.md} section 8). It is the name that the emitter writes, and {@code achates lean} fails when the two
 * differ (M3-T3c), so this is a second implementation of {@code achates.emit.LeanNames.functionComponents} and of the document-level rules of
 * {@code LeanEmitter}, written from the same text and compared with it over the goldens by a test of {@code frontend/emit}. The emitter will read it
 * from here (M3-T4b), since it reads the resolution from this module.
 *
 * <p>A name that the text refuses is an {@link OwnException}: a document for which {@code docs/naming.md} refuses a name has no manifest.
 * The names are those of the methods that the checker accepts, and only those are compared with one another; whether a name needs the suffix of an
 * overload depends on every method of the document, accepted or not, lifted or not ("lifted or not", {@code docs/naming.md}).
 */
public final class FunctionNames {
    private FunctionNames() {}

    /** The words that D7 keeps out of generated text. */
    private static final List<String> FORBIDDEN = List.of("sorry", "axiom", "implemented_by", "unsafe");

    /** Components that Lean's machinery reads whatever their quoting; each gets a {@code _} appended (rule 4 of "Names"). */
    private static final Set<String> SYNTAX = Set.of("_hyg", "_root_");

    /** The two functions that the emitter writes under names of its own ({@code Main}); no function of the document may be under either. */
    private static final List<String> OWN_FUNCTIONS = List.of("registry", "main");

    private static final char OPEN = (char) 0xab;
    private static final char CLOSE = (char) 0xbb;

    /** The tokens of Lean that look like identifiers: the emitter's {@code lean-reserved.txt}, which a test compares with this copy. */
    private static final Set<String> RESERVED = loadReserved();

    private static Set<String> loadReserved() {
        Set<String> words = new HashSet<>();
        try (InputStream in = FunctionNames.class.getResourceAsStream("lean-reserved.txt")) {
            if (in == null) {
                throw new IllegalStateException("resource lean-reserved.txt is missing");
            }
            BufferedReader r = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8));
            for (String line = r.readLine(); line != null; line = r.readLine()) {
                if (!line.isEmpty()) {
                    words.add(line);
                }
            }
        } catch (IOException e) {
            throw new IllegalStateException("cannot read lean-reserved.txt", e);
        }
        if (words.isEmpty()) {
            throw new IllegalStateException("lean-reserved.txt is empty");
        }
        return Set.copyOf(words);
    }

    /** The reserved words, for the test that compares them with the emitter's. */
    static Set<String> reserved() {
        return RESERVED;
    }

    /**
     * The Lean name of each of the methods {@code accepted}, by id, in the order of the document.
     *
     * @throws OwnException a name of an accepted method that {@code docs/naming.md} refuses, two that would be one, or one under another
     */
    public static Map<String, String> of(Ir.Document doc, Set<String> accepted) throws OwnException {
        Map<String, Integer> overloads = new HashMap<>();
        for (Ir.Method m : doc.methods()) {
            IdParts p = split(m.id());
            overloads.merge(p.cls() + "#" + (p.name().equals("<init>") ? "new" : p.name()), 1, Integer::sum);
        }
        Map<String, String> byId = new LinkedHashMap<>();
        Map<String, String> taken = new HashMap<>(); // Lean name -> id
        List<String> ids = new ArrayList<>();
        List<List<String>> components = new ArrayList<>();
        for (Ir.Method m : doc.methods()) {
            if (!accepted.contains(m.id())) {
                continue;
            }
            IdParts p = split(m.id());
            String suffix = overloads.get(p.cls() + "#" + (p.name().equals("<init>") ? "new" : p.name())) > 1 ? overloadSuffix(p.descriptor()) : "";
            List<String> parts = functionComponents(p, suffix, m.id());
            String name = String.join(".", parts);
            String other = taken.put(name, m.id());
            if (other != null) {
                throw new OwnException(m.id() + " and " + other + " would both be " + name
                        + ": their names differ only in what the emitter changes (docs/naming.md)");
            }
            byId.put(m.id(), name);
            ids.add(m.id());
            components.add(parts);
        }
        refuseFunctionsUnderFunctions(ids, components, taken);
        return byId;
    }

    /**
     * A function whose name is a proper prefix of another function's name is refused, and so is one under {@code registry} or {@code main}
     * ("Functions under functions").
     */
    private static void refuseFunctionsUnderFunctions(List<String> ids, List<List<String>> components, Map<String, String> taken) throws OwnException {
        for (int i = 0; i < ids.size(); i++) {
            List<String> parts = components.get(i);
            String name = String.join(".", parts);
            if (OWN_FUNCTIONS.contains(parts.get(0))) {
                throw new OwnException(ids.get(i) + " would be " + name + ", a name under " + parts.get(0)
                        + ", the function that the emitter writes in Main.lean: Lean keeps the names under a function for what it derives from it"
                        + " (`eq_1`, `induct`, `_closed_1`, ...), and the emitter does not guess another spelling (docs/naming.md)");
            }
            for (int k = 1; k < parts.size(); k++) {
                String prefix = String.join(".", parts.subList(0, k));
                String above = taken.get(prefix);
                if (above != null) {
                    throw new OwnException(ids.get(i) + " would be " + name + ", a name under " + prefix + ", the function of " + above
                            + ": Lean keeps the names under a function for what it derives from it (`eq_1`, `induct`, `_closed_1`, ...), and the emitter"
                            + " does not guess another spelling (docs/naming.md)");
                }
            }
        }
    }

    // ---- components --------------------------------------------------------------------------------------------------------

    /** The parts of a method id {@code <class>#<name><descriptor>}. The id was validated, so it has this shape. */
    record IdParts(String cls, String name, String descriptor) {}

    static IdParts split(String id) {
        int hash = id.indexOf('#');
        int paren = id.indexOf('(', hash + 1);
        if (hash <= 0 || paren <= hash + 1) {
            throw new IllegalArgumentException("not a method id: " + id);
        }
        return new IdParts(id.substring(0, hash), id.substring(hash + 1, paren), id.substring(paren));
    }

    /** The raw descriptor suffix of docs/naming.md: every parameter descriptor, then the return descriptor. */
    static String overloadSuffix(String descriptor) throws OwnException {
        int close = descriptor.indexOf(')');
        String params = descriptor.substring(1, close);
        String ret = descriptor.substring(close + 1);
        return "_" + params + "_" + ret;
    }

    /**
     * The components of the Lean name of a method's function: the components of the class name, then the method name with {@code suffix}
     * appended. A method name that starts with {@code _} is refused (rule 5 of "Names").
     */
    static List<String> functionComponents(IdParts id, String suffix, String what) throws OwnException {
        if (id.name().startsWith("_")) {
            throw new OwnException(what + ": the method name starts with `_`: Lean's compiler names the auxiliary definitions of a function f as"
                    + " `f._cstage1`, `f._closed_1`, ..., so a function with such a name could be one of them, and the emitter does not guess"
                    + " another spelling (docs/naming.md)");
        }
        List<String> parts = new ArrayList<>();
        for (String c : id.cls().split("\\.", -1)) {
            parts.add(component(c, what));
        }
        parts.add(component((id.name().equals("<init>") ? "new" : id.name()) + suffix, what));
        return List.copyOf(parts);
    }

    /**
     * One component of a Lean name: {@code c} itself when it is a plain identifier that is not a token of Lean, else {@code c} between
     * guillemets. The four words are broken first, and {@code _hyg} and {@code _root_} get a {@code _}.
     */
    static String component(String c, String what) throws OwnException {
        if (c.isEmpty()) {
            throw new OwnException(what + ": an empty name");
        }
        if (!writable(c)) {
            throw new OwnException(what + ": the name \"" + printable(c) + "\" has a character that the emitter does not write into a Lean name"
                    + " (only ASCII 0x21-0x7E and Unicode letters and digits)");
        }
        String s = breakForbidden(c);
        if (SYNTAX.contains(s)) {
            s = s + "_";
        }
        if (isBare(s) && !RESERVED.contains(s)) {
            return s;
        }
        return OPEN + s + CLOSE;
    }

    private static String asciiLower(String s) {
        char[] cs = s.toCharArray();
        for (int i = 0; i < cs.length; i++) {
            if (cs[i] >= 'A' && cs[i] <= 'Z') {
                cs[i] = (char) (cs[i] + ('a' - 'A'));
            }
        }
        return new String(cs);
    }

    /** {@code s} with a {@code _} after the second character of each occurrence of a forbidden word, in any capitalization. */
    private static String breakForbidden(String s) {
        String cur = s;
        for (int round = 0; round < 8; round++) {
            String low = asciiLower(cur);
            StringBuilder out = new StringBuilder();
            int i = 0;
            boolean changed = false;
            while (i < cur.length()) {
                String hit = null;
                for (String w : FORBIDDEN) {
                    if (low.startsWith(w, i)) {
                        hit = w;
                        break;
                    }
                }
                if (hit == null) {
                    out.append(cur.charAt(i));
                    i++;
                } else {
                    out.append(cur, i, i + 2).append('_').append(cur, i + 2, i + hit.length());
                    i += hit.length();
                    changed = true;
                }
            }
            cur = out.toString();
            if (!changed) {
                return cur;
            }
        }
        throw new IllegalStateException("cannot remove the forbidden words from " + s);
    }

    private static boolean isBare(String c) {
        if (c.isEmpty() || !isAsciiLetter(c.charAt(0))) {
            return false;
        }
        for (int i = 1; i < c.length(); i++) {
            char ch = c.charAt(i);
            if (!isAsciiLetter(ch) && !(ch >= '0' && ch <= '9') && ch != '_') {
                return false;
            }
        }
        return true;
    }

    private static boolean isAsciiLetter(char ch) {
        return (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z');
    }

    /** Whether every character of {@code c} may stand between guillemets: printable ASCII, or a letter or digit that no ASCII letter folds to. */
    private static boolean writable(String c) {
        for (int i = 0; i < c.length(); ) {
            int cp = c.codePointAt(i);
            i += Character.charCount(cp);
            boolean ascii = cp >= 0x21 && cp <= 0x7e;
            if (!ascii && !(cp > 0x7f && Character.isLetterOrDigit(cp) && !foldsToAscii(cp))) {
                return false;
            }
        }
        return true;
    }

    /** Whether a non-ASCII {@code cp} has an ASCII upper- or lower-case form (U+017F, U+0130, U+0131, U+212A). */
    private static boolean foldsToAscii(int cp) {
        return Character.toLowerCase(cp) < 0x80 || Character.toUpperCase(cp) < 0x80;
    }

    private static String printable(String s) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < s.length(); ) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp >= 0x20 && cp <= 0x7e) {
                out.appendCodePoint(cp);
            } else {
                out.append("\\u{").append(Integer.toHexString(cp)).append('}');
            }
        }
        return out.toString();
    }
}
