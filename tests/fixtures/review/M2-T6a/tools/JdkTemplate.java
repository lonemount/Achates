import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/**
 * The M5-T2c reviewer step's second reading of the external template, written from docs/ir-spec.md 7.2 ("The external template") and
 * docs/naming.md ("The external template (M5)") alone: the text of {@code JdkExternal_Template.lean} for an IR document and the checker's
 * manifest of it, or null when no key is selected (a package with no selected key needs no template file).
 * <ul>
 *   <li>R: each U+0000 to U+001F and U+007F to U+009F becomes U+FFFD, every other scalar stays.</li>
 *   <li>D: R of the id of every record of {@code methods}, lifted or refused. U: R of the detail of every {@code UNKNOWN_EXTERNAL} reason
 *       of a refused record and of a REJECTED manifest entry. One entry for each key of U that is not in D, with every caller and reason
 *       site whose detail has that key.</li>
 *   <li>Sites: deduplicated by the original caller id, {@code at} and {@code line}; sorted by caller id (UTF-8 bytes), {@code at},
 *       {@code line}, an absent position before a present one, positions by number. Entries: by key (UTF-8 bytes, before escaping).</li>
 *   <li>The form: the header line, then per entry {@code -- callee detail: <key>}, {@code -- reason: UNKNOWN_EXTERNAL}, one
 *       {@code -- site: caller=<id> at=<n> line=<n>} line per site ({@code -} for an absent position), and
 *       {@code -- model: user supplies receiver, types, reads and writes}. A backslash is doubled and every scalar outside U+0020 to
 *       U+007E is a backslash, {@code u}, and the hexadecimal in braces, upper-case hexadecimal without leading zeros. No separator between entries; one final LF (the text's
 *       example shows one entry: M5-T2a's note N10).</li>
 * </ul>
 */
public final class JdkTemplate {
    private JdkTemplate() {}

    static final String FILE = "JdkExternal_Template.lean";
    static final String HEADER = "-- Achates external template; entries are comments for user models.\n";
    /**
     * A planted wrong reading, for review/M5-T2c's power check (null: the text's): {@code no-r} (keys without R), {@code d-unreplaced} (D
     * without R), {@code utf16} (keys in UTF-16 order), {@code hex-lower}, {@code no-dedup} (a site per reason), {@code absent-last} (an absent
     * position after a present one), {@code callers-replaced} (R on the printed caller).
     */
    static String PLANT = null;
    static boolean plant(String p) { return p.equals(PLANT); }
    static final String MODEL = "-- model: user supplies receiver, types, reads and writes\n";

    static final Comparator<String> UTF8 = (a, b) -> Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));

    /** A site: the original caller id and the reason's positions (null when absent). */
    record Site(String caller, Long at, Long line) {}

    static final Comparator<Long> POS = (a, b) -> a == null ? (b == null ? 0 : plant("absent-last") ? 1 : -1) : b == null ? (plant("absent-last") ? -1 : 1) : Long.compare(a, b);
    static final Comparator<Site> SITES = Comparator.comparing(Site::caller, UTF8).thenComparing(Site::at, POS).thenComparing(Site::line, POS);

    static String r(String s) {
        if (plant("no-r")) return s;
        StringBuilder sb = new StringBuilder();
        s.codePoints().forEach(c -> sb.appendCodePoint(c <= 0x1f || (c >= 0x7f && c <= 0x9f) ? 0xfffd : c));
        return sb.toString();
    }

    static String escape(String s) {
        StringBuilder sb = new StringBuilder();
        s.codePoints().forEach(c -> {
            if (c == '\\') sb.append("\\\\");
            else if (c >= 0x20 && c <= 0x7e) sb.append((char) c);
            else sb.append("\\u{").append(plant("hex-lower") ? Integer.toHexString(c) : Integer.toHexString(c).toUpperCase(java.util.Locale.ROOT)).append('}');
        });
        return sb.toString();
    }

    @SuppressWarnings("unchecked")
    static String render(Map<String, Object> doc, List<?> manifestEntries) {
        Set<String> d = new HashSet<>();
        List<Map<String, Object>> methods = (List<Map<String, Object>>) doc.get("methods");
        for (Map<String, Object> m : methods) d.add(plant("d-unreplaced") ? (String) m.get("id") : r((String) m.get("id")));
        TreeMap<String, List<Site>> entries = new TreeMap<>(plant("utf16") ? Comparator.<String>naturalOrder() : UTF8);
        for (Map<String, Object> m : methods) if (m.containsKey("refused")) add(entries, d, (String) m.get("id"), (List<Object>) m.get("refused"));
        if (manifestEntries != null) for (Object o : manifestEntries) {
            Map<String, Object> e = (Map<String, Object>) o;
            if ("REJECTED".equals(e.get("status"))) add(entries, d, (String) e.get("id"), (List<Object>) e.get("reasons"));
        }
        if (entries.isEmpty()) return null;
        StringBuilder sb = new StringBuilder(HEADER);
        for (var e : entries.entrySet()) {
            sb.append("-- callee detail: ").append(escape(e.getKey())).append('\n');
            sb.append("-- reason: UNKNOWN_EXTERNAL\n");
            List<Site> sites = new ArrayList<>(e.getValue());
            sites.sort(SITES);
            for (Site s : sites) sb.append("-- site: caller=").append(escape(plant("callers-replaced") ? r(s.caller()) : s.caller())).append(" at=").append(s.at() == null ? "-" : s.at().toString())
                    .append(" line=").append(s.line() == null ? "-" : s.line().toString()).append('\n');
            sb.append(MODEL);
        }
        return sb.toString();
    }

    @SuppressWarnings("unchecked")
    private static void add(TreeMap<String, List<Site>> entries, Set<String> d, String caller, List<Object> reasons) {
        if (reasons == null) return;
        for (Object o : reasons) {
            Map<String, Object> reason = (Map<String, Object>) o;
            if (!"UNKNOWN_EXTERNAL".equals(reason.get("code")) || !(reason.get("detail") instanceof String detail)) continue;
            String key = r(detail);
            if (d.contains(key)) continue;
            Site site = new Site(caller, number(reason.get("at")), number(reason.get("line")));
            List<Site> list = entries.computeIfAbsent(key, k -> new ArrayList<>());
            if (plant("no-dedup") || !list.contains(site)) list.add(site);
        }
    }

    private static Long number(Object o) { return o == null ? null : o instanceof Number n ? n.longValue() : Long.parseLong(o.toString()); }
}
