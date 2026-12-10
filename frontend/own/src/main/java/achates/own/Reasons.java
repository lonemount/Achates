package achates.own;

import achates.ir.Ir;
import java.util.Comparator;
import java.util.Optional;

/** The reasons that the checker writes ({@code docs/ownership.md} section 7): a code, a {@code detail} where the code has one, a {@code line}, never an {@code at}. */
final class Reasons {
    private Reasons() {}

    /**
     * The order of section 7, with {@code at} always absent: by {@code line} ascending, the ones without a {@code line} first (a line is 1 to 65535);
     * ties by {@code code}, then by {@code detail} (the UTF-8 bytes, an absent {@code detail} first). Two reasons that this order does not tell
     * apart are one reason: the same code and detail on the same line.
     */
    static final Comparator<Ir.Reason> ORDER = Comparator.comparing((Ir.Reason r) -> r.line().orElse(-1))
            .thenComparing(Ir.Reason::code, Scan.BYTES)
            .thenComparing(r -> r.detail().orElse(null), Comparator.nullsFirst(Scan.BYTES));

    static Ir.Reason of(String code, Optional<Integer> line) {
        return new Ir.Reason(code, Optional.empty(), Optional.empty(), line);
    }

    static Ir.Reason of(String code, String detail, Optional<Integer> line) {
        return new Ir.Reason(code, Optional.of(sanitize(detail)), Optional.empty(), line);
    }

    /** The lifter's spelling (ir-spec 7), before comparison/deduplication, without changing any method id. */
    private static String sanitize(String detail) {
        StringBuilder out = null;
        for (int i = 0; i < detail.length(); ) {
            int cp = detail.codePointAt(i);
            boolean bad = Character.isISOControl(cp) || cp >= 0xD800 && cp <= 0xDFFF;
            if (bad && out == null) {
                out = new StringBuilder(detail.length()).append(detail, 0, i);
            }
            if (out != null) {
                out.appendCodePoint(bad ? 0xFFFD : cp);
            }
            i += Character.charCount(cp);
        }
        return out == null ? detail : out.toString();
    }
}
