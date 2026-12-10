package achates.lift;

import java.util.HashSet;
import java.util.Set;

/**
 * The names of a method's parameters, locals and temporaries, {@code docs/ir-spec.md} 2.5: a base, sanitized, then made
 * unique. One instance per method; every name it gives is taken for the rest of the method.
 */
final class Names {
    private final Set<String> used = new HashSet<>();

    /** The name for a variable whose base (a debug name, {@code p<i>}, {@code l<slot>}, {@code t<k>}) is {@code base}. */
    String fresh(String base) {
        String s = sanitize(base);
        if (used.add(s)) {
            return s;
        }
        for (int n = 1; ; n++) {
            String candidate = s + "_" + n;
            if (used.add(candidate)) {
                return candidate;
            }
        }
    }

    /**
     * Each Unicode scalar value outside {@code [A-Za-z0-9_]} becomes one {@code _} (a supplementary character is one
     * {@code _}, a lone surrogate too); an empty result, or one that starts with a digit, gets a {@code _} in front.
     */
    static String sanitize(String raw) {
        StringBuilder sb = new StringBuilder();
        raw.codePoints().forEach(cp -> {
            boolean ok = (cp >= 'A' && cp <= 'Z') || (cp >= 'a' && cp <= 'z') || (cp >= '0' && cp <= '9') || cp == '_';
            sb.append(ok ? (char) cp : '_');
        });
        if (sb.isEmpty() || (sb.charAt(0) >= '0' && sb.charAt(0) <= '9')) {
            sb.insert(0, '_');
        }
        return sb.toString();
    }
}
