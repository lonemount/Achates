package achates.own;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.util.List;

/**
 * Writes a {@link Manifest} in the form of {@code docs/ownership.md} section 8, "Form": UTF-8 with no byte-order mark, {@code \n} line ends, no tabs,
 * no trailing spaces, one {@code \n} after the closing brace. The document, {@code methods} and each entry are expanded (each member or element on
 * its own line, two spaces of indentation for each enclosing container, {@code "key": value}); {@code reasons} is expanded and each reason compact;
 * everything else is compact ({@code {"kind":"void","updated":["m"]}}). A string is escaped as {@code docs/ir-spec.md} section 9, rule 3.
 */
public final class ManifestWriter {
    private ManifestWriter() {}

    /** The bytes of {@code m}. */
    public static byte[] write(Manifest m) {
        return text(m).getBytes(StandardCharsets.UTF_8);
    }

    /** The text of {@code m}. */
    public static String text(Manifest m) {
        StringBuilder sb = new StringBuilder();
        sb.append("{\n");
        member(sb, 1, "schema").append(string(Manifest.SCHEMA)).append(",\n");
        member(sb, 1, "ir_sha256").append(string(m.irSha256())).append(",\n");
        member(sb, 1, "methods");
        if (m.methods().isEmpty()) {
            sb.append("[]");
        } else {
            sb.append("[\n");
            for (int i = 0; i < m.methods().size(); i++) {
                indent(sb, 2);
                entry(sb, m.methods().get(i));
                sb.append(i + 1 < m.methods().size() ? ",\n" : "\n");
            }
            indent(sb, 1).append(']');
        }
        sb.append("\n}\n");
        return sb.toString();
    }

    private static void entry(StringBuilder sb, Manifest.Entry e) {
        sb.append("{\n");
        switch (e) {
            case Manifest.Accepted a -> {
                member(sb, 3, "id").append(string(a.id())).append(",\n");
                member(sb, 3, "lean").append(string(a.lean())).append(",\n");
                member(sb, 3, "status").append(string("ACCEPTED")).append(",\n");
                member(sb, 3, "reads").append(strings(a.reads())).append(",\n");
                member(sb, 3, "writes").append(strings(a.writes())).append(",\n");
                member(sb, 3, "returns").append("{\"kind\":").append(string(a.returns().kind())).append(",\"updated\":").append(strings(a.returns().updated()))
                        .append("},\n");
                member(sb, 3, "assumes").append(strings(a.assumes())).append(",\n");
                member(sb, 3, "externals").append(strings(a.externals())).append(",\n");
                member(sb, 3, "callees").append(strings(a.callees())).append(",\n");
                member(sb, 3, "hazards").append(strings(a.hazards())).append('\n');
            }
            case Manifest.Rejected r -> {
                member(sb, 3, "id").append(string(r.id())).append(",\n");
                member(sb, 3, "status").append(string("REJECTED")).append(",\n");
                member(sb, 3, "reasons");
                if (r.reasons().isEmpty()) {
                    sb.append("[]\n");
                } else {
                    sb.append("[\n");
                    for (int i = 0; i < r.reasons().size(); i++) {
                        indent(sb, 4).append(reason(r.reasons().get(i))).append(i + 1 < r.reasons().size() ? ",\n" : "\n");
                    }
                    indent(sb, 3).append("]\n");
                }
            }
        }
        indent(sb, 2).append('}');
    }

    private static StringBuilder indent(StringBuilder sb, int depth) {
        return sb.append("  ".repeat(depth));
    }

    private static StringBuilder member(StringBuilder sb, int depth, String key) {
        return indent(sb, depth).append(string(key)).append(": ");
    }

    private static String strings(List<String> xs) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < xs.size(); i++) {
            sb.append(i == 0 ? "" : ",").append(string(xs.get(i)));
        }
        return sb.append(']').toString();
    }

    private static String reason(Ir.Reason r) {
        StringBuilder sb = new StringBuilder("{\"code\":").append(string(r.code()));
        r.detail().ifPresent(d -> sb.append(",\"detail\":").append(string(d)));
        r.at().ifPresent(a -> sb.append(",\"at\":").append(a));
        r.line().ifPresent(l -> sb.append(",\"line\":").append(l));
        return sb.append('}').toString();
    }

    /**
     * A string as {@code docs/ir-spec.md} section 9, rule 3 writes it: escapes for the quote, the backslash and U+0000-U+001F (as a u00xx escape with a
     * backslash, lower-case hex), nothing else. A string with an unpaired surrogate cannot be written: {@code String.getBytes} would give it the bytes of
     * {@code ?}, the text of another string.
     */
    static String string(String s) {
        StringBuilder sb = new StringBuilder("\"");
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isHighSurrogate(c) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) {
                sb.append(c).append(s.charAt(++i));
            } else if (Character.isSurrogate(c)) {
                throw new IllegalArgumentException("a string with an unpaired surrogate (u" + Integer.toHexString(c) + " at index " + i + ") cannot be written");
            } else if (c == '"') {
                sb.append("\\\"");
            } else if (c == '\\') {
                sb.append("\\\\");
            } else if (c < 0x20) {
                sb.append("\\u00").append(Character.forDigit(c >> 4, 16)).append(Character.forDigit(c & 15, 16));
            } else {
                sb.append(c);
            }
        }
        return sb.append('"').toString();
    }
}
