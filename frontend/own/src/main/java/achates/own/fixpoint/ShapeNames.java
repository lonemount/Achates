package achates.own.fixpoint;

// Independent IR layout interpreter for FixpointCheck. This copy never writes a package.
// Keep its expansion rules synchronized with docs/notes/c2-t1w.md; the emitter checks its counts.


import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * How the names of the IR are written as Lean text ({@code docs/naming.md}, "Generated names"). Everything here is a
 * function of its argument alone, so equal IR gives equal bytes, and every name that cannot be written safely is an
 * {@link ShapeException}, not a guess.
 *
 * <p>Five hazards are closed here:
 * <ul>
 *   <li><b>Words of Lean.</b> A name that is a token of Lean (the file {@code lean-reserved.txt} lists them, and a test
 *       checks the list against the installed Lean) or that starts with {@code _} is written between guillemets,
 *       {@code <<end>>} with the guillemets U+00AB and U+00BB, which is an identifier whatever it holds.
 *   <li><b>Names that mean something to Lean's machinery.</b> A component {@code _hyg} ends a name that carries macro
 *       scopes (a panic, or {@code Unknown identifier}), and {@code _root_} is the root namespace ({@link #SYNTAX}): each
 *       gets a {@code _} appended. A method whose name starts with {@code _} is refused, because the auxiliary
 *       definitions of a function {@code f} are {@code f._cstage1}, {@code f._closed_1}, ... ({@link #functionComponents}).
 *   <li><b>Capture.</b> Every global that the generated text names is written {@code _root_.Java.idiv} and so on
 *       ({@link #ROOT}), so no namespace that a function opens can change what it means. A local named like one of
 *       them ({@link #CAPTURED}) would be read before the qualified name, so it gets a {@code _} appended (and more
 *       if that is taken).
 *   <li><b>Constructors.</b> A parameter or local named like a constructor of a type that the emitter gives to one ({@code none},
 *       {@code true}, {@link #CONSTRUCTORS}) gets {@code j_} before and {@code _} after ({@link #constructorSpelling}), because Lean's
 *       linter {@code constructorNameAsVariable} warns about a binder of that name and the build of generated code allows no warning.
 *   <li><b>The four words.</b> D7: generated text holds none of {@code sorry}, {@code axiom}, {@code implemented_by},
 *       {@code unsafe}, in any capitalization, as a substring, so that a plain {@code grep} can check it. A name that
 *       holds one gets a {@code _} after its second character ({@code un_safe}); in a string literal or a comment the
 *       first character is written as {@code \xHH}.
 * </ul>
 */
final class ShapeNames {
    private ShapeNames() {}

    /** The words that D7 keeps out of generated text. */
    static final List<String> FORBIDDEN = List.of("sorry", "axiom", "implemented_by", "unsafe");

    /**
     * The globals that the text of a method refers to by their first component: the runtime namespace, the types of
     * parameters and results. The text writes them with {@link #ROOT}, so a local of the same name cannot hide them in it;
     * the local still gets another name, so that no reader takes it for the global.
     */
    static final Set<String> CAPTURED =
            Set.of("Java", "JResult", "JExn", "JInt", "JLong", "JByte", "JShort", "JChar", "JBool", "Bool", "Unit", "Bridge");

    /**
     * Components that Lean's own machinery reads whatever their quoting: {@code _hyg} as the last component marks a
     * name with macro scopes (a declaration or a binder of that name is a Lean panic, or {@code Unknown identifier ✝}),
     * and {@code _root_} as the first component is the root namespace ({@code def «_root_».C.f} declares {@code C.f}; a
     * local of that name hides {@code _root_.Java.idiv}). Each is written with a {@code _} appended.
     */
    static final Set<String> SYNTAX = Set.of("_hyg", "_root_");

    /**
     * The prefix of every global name in generated text. Lean elaborates {@code def p.A.f} as {@code namespace p.A}, and
     * inside it a name is looked up in the open namespaces, innermost first, before the root: {@code Java.idiv} is
     * {@code a.Java.idiv} when that exists. {@code _root_.Java.idiv} is the root's whatever namespace is open.
     */
    static final String ROOT = "_root_.";

    /** The guillemets that quote a name in Lean: U+00AB and U+00BB. */
    static final char OPEN = (char) 0xab;

    static final char CLOSE = (char) 0xbb;

    /** The tokens of Lean that look like identifiers, from {@code lean-reserved.txt}. */
    static final Set<String> RESERVED = loadWords("lean-reserved.txt");

    /**
     * The names of the constructors of the Lean types that the emitter gives to a parameter or a local, from {@code lean-constructors.txt}
     * (a test derives the file from the installed Lean). A variable of one of these names gets {@link #constructorSpelling}.
     */
    static final Set<String> CONSTRUCTORS = loadWords("lean-constructors.txt");

    private static Set<String> loadWords(String resource) {
        Set<String> words = new HashSet<>();
        try (InputStream in = ShapeNames.class.getResourceAsStream("/achates/own/" + resource)) {
            if (in == null) {
                throw new IllegalStateException("resource " + resource + " is missing");
            }
            BufferedReader r = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8));
            for (String line = r.readLine(); line != null; line = r.readLine()) {
                if (!line.isEmpty()) {
                    words.add(line);
                }
            }
        } catch (IOException e) {
            throw new IllegalStateException("cannot read " + resource, e);
        }
        if (words.isEmpty()) {
            throw new IllegalStateException(resource + " is empty");
        }
        return Set.copyOf(words);
    }

    /**
     * The spelling of a variable named like a constructor: {@code j_} before and {@code _} after ({@code none} is {@code j_none_}), so that
     * Lean's linter {@code constructorNameAsVariable} (a local {@code none} of type {@code Option _} "resembles constructor Option.none") has
     * nothing to say about a binder of the generated text, and no reader takes the variable for the constructor.
     */
    static String constructorSpelling(String irName) {
        return "j_" + irName + "_";
    }

    // ---- the four words --------------------------------------------------------------------------------------------

    /** {@code s} with A-Z as a-z and every other character unchanged, so that indices stay aligned. */
    static String asciiLower(String s) {
        char[] cs = s.toCharArray();
        for (int i = 0; i < cs.length; i++) {
            if (cs[i] >= 'A' && cs[i] <= 'Z') {
                cs[i] = (char) (cs[i] + ('a' - 'A'));
            }
        }
        return new String(cs);
    }

    /** Whether {@code s} holds one of the four words, in any capitalization. */
    static boolean holdsForbidden(String s) {
        String low = asciiLower(s);
        for (String w : FORBIDDEN) {
            if (low.contains(w)) {
                return true;
            }
        }
        return false;
    }

    /**
     * Whether {@code s} holds a letter that a case-insensitive {@code grep} may take for an ASCII letter (U+0130,
     * U+0131, U+017F, U+212A; {@link #foldsToAscii}). The emitter writes none of them.
     */
    static boolean holdsFoldingLetter(String s) {
        for (int i = 0; i < s.length(); ) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp > 0x7f && foldsToAscii(cp)) {
                return true;
            }
        }
        return false;
    }

    /** {@code s} with a {@code _} after the second character of each occurrence of a forbidden word. */
    static String breakForbidden(String s) {
        String cur = s;
        // Inserting `_` cannot make a new occurrence across the insertion (no forbidden word starts or ends with `_`
        // next to a letter that completes another), but loop until stable so that this stays true if the list changes.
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

    /** {@code s} as text for a comment or a string literal: a forbidden word has its first character as {@code \xHH}. */
    private static String hideForbidden(String s) {
        String low = asciiLower(s);
        StringBuilder out = new StringBuilder();
        int i = 0;
        while (i < s.length()) {
            String hit = null;
            for (String w : FORBIDDEN) {
                if (low.startsWith(w, i)) {
                    hit = w;
                    break;
                }
            }
            if (hit == null) {
                out.append(s.charAt(i));
                i++;
            } else {
                out.append(String.format("\\x%02x", (int) s.charAt(i))).append(s, i + 1, i + hit.length());
                i += hit.length();
            }
        }
        return out.toString();
    }

    // ---- components and qualified names -----------------------------------------------------------------------------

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

    /** Whether every character of {@code c} may stand between guillemets: printable ASCII, or a letter or digit. */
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

    /**
     * Whether a non-ASCII {@code cp} has an ASCII upper- or lower-case form (U+017F, U+0130, U+0131, U+212A): a
     * case-insensitive {@code grep} can take it for that letter, so it is not written (see the four words, above).
     */
    private static boolean foldsToAscii(int cp) {
        return Character.toLowerCase(cp) < 0x80 || Character.toUpperCase(cp) < 0x80;
    }

    /**
     * One component of a Lean name: {@code c} itself when it is a plain identifier that is not a token of Lean, else
     * {@code c} between guillemets. The four words are broken first ({@link #breakForbidden}).
     */
    static String component(String c, String what) throws ShapeException {
        if (c.isEmpty()) {
            throw new ShapeException(what + ": an empty name");
        }
        if (!writable(c)) {
            throw new ShapeException(what + ": the name \"" + printable(c)
                    + "\" has a character that the emitter does not write into a Lean name (only ASCII 0x21-0x7E"
                    + " and Unicode letters and digits)");
        }
        String s = breakForbidden(c);
        if (SYNTAX.contains(s)) {
            s = s + "_";
        }
        if (s.indexOf(OPEN) >= 0 || s.indexOf(CLOSE) >= 0) {
            // Unreachable while `writable` holds (the guillemets are not letters), kept as the guard that explains why.
            throw new ShapeException(what + ": the name contains a guillemet");
        }
        if (isBare(s) && !RESERVED.contains(s)) {
            return s;
        }
        return OPEN + s + CLOSE;
    }

    /** {@code s} for an error message: non-printable characters as {@code \\u{hex}}. */
    static String printable(String s) {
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
    static String overloadSuffix(String descriptor) throws ShapeException {
        int close = descriptor.indexOf(')');
        String params = descriptor.substring(1, close);
        String ret = descriptor.substring(close + 1);
        return "_" + params + "_" + ret;
    }

    /**
     * The components of the Lean name of a method's function: the components of the class name, then the method name,
     * with {@code suffix} appended to the method name.
     *
     * <p>A method name that starts with {@code _} is refused. Lean and its compiler name the auxiliary definitions of a
     * function {@code f} as {@code f._cstage1}, {@code f._spec_1}, {@code f._closed_1}, {@code f._lambda_1},
     * {@code f._boxed}, ... and a function that is named like one (a class {@code f} with a method {@code _cstage1}, where
     * {@code f} is a function of the package, of the runtime or of Lean's library) is a clash that Lean reports as a panic
     * in the build, or does not report. The emitter cannot see the library's names, but it can see the shape of every
     * one of these.
     */
    static List<String> functionComponents(IdParts id, String suffix, String what) throws ShapeException {
        if (id.name().startsWith("_")) {
            throw new ShapeException(what + ": the method name starts with `_`: Lean's compiler names the auxiliary definitions"
                    + " of a function f as `f._cstage1`, `f._closed_1`, ..., so a function with such a name could be one of"
                    + " them, and the emitter does not guess another spelling (docs/naming.md)");
        }
        List<String> parts = new ArrayList<>();
        for (String c : id.cls().split("\\.", -1)) {
            parts.add(component(c, what));
        }
        parts.add(component((id.name().equals("<init>") ? "new" : id.name()) + suffix, what));
        return List.copyOf(parts);
    }

    // ---- literals and comments -----------------------------------------------------------------------------------------

    /**
     * A Lean string literal holding {@code s}. A quote and a backslash are escaped, and the first character of a forbidden
     * word is written as a hex escape (\\xHH).
     */
    static String literal(String s) {
        String low = asciiLower(s);
        StringBuilder out = new StringBuilder("\"");
        int hidden = -1; // the end of the forbidden word whose first character was just written
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (i >= hidden && startsForbidden(low, i)) {
                out.append(String.format("\\x%02x", (int) ch));
                hidden = i + 1;
            } else if (ch == '"' || ch == '\\') {
                out.append('\\').append(ch);
            } else {
                out.append(ch);
            }
        }
        return out.append('"').toString();
    }

    private static boolean startsForbidden(String low, int i) {
        for (String w : FORBIDDEN) {
            if (low.startsWith(w, i)) {
                return true;
            }
        }
        return false;
    }

    /**
     * Text for a {@code --} comment: one line, non-printable characters written out as {@code \\u{hex}} (so are the
     * letters of {@link #holdsFoldingLetter}, which a reader of the comment gets as their code point), the four words
     * hidden.
     */
    static String comment(String s) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < s.length(); ) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp >= 0x20 && cp <= 0x7e) {
                out.appendCodePoint(cp);
            } else if (cp > 0x7f && Character.isLetterOrDigit(cp) && !foldsToAscii(cp)) {
                out.appendCodePoint(cp);
            } else {
                out.append("\\u{").append(Integer.toHexString(cp)).append('}');
            }
        }
        return hideForbidden(out.toString());
    }
}
