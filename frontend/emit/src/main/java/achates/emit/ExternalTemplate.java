package achates.emit;

import achates.ir.Ir;
import achates.own.Manifest;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.SortedSet;
import java.util.TreeMap;
import java.util.TreeSet;

/** IR 7.2 and naming.md: metadata only; no descriptor-derived signatures or executable declarations. */
final class ExternalTemplate {
    static final String FILE = "JdkExternal_Template.lean";
    private ExternalTemplate() {}

    private static final Comparator<String> BYTES = (a, b) -> Arrays.compareUnsigned(
            a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
    private record Site(String caller, Optional<Integer> at, Optional<Integer> line) {}
    private static final Comparator<Site> SITES = Comparator.comparing(Site::caller, BYTES)
            .thenComparing(s -> s.at().orElse(-1)).thenComparing(s -> s.line().orElse(-1));

    static String render(Ir.Document doc, Manifest manifest) {
        Set<String> recorded = new HashSet<>();
        doc.methods().forEach(m -> recorded.add(replace(m.id())));
        TreeMap<String, SortedSet<Site>> sites = new TreeMap<>(BYTES);
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Refused r) add(sites, recorded, r.id(), r.reasons());
        }
        for (Manifest.Entry e : manifest.methods()) {
            if (e instanceof Manifest.Rejected r) add(sites, recorded, r.id(), r.reasons());
        }
        if (sites.isEmpty()) return null;
        StringBuilder out = new StringBuilder("-- Achates external template; entries are comments for user models.\n");
        sites.forEach((key, entries) -> {
            out.append("-- callee detail: ").append(escape(key)).append("\n-- reason: UNKNOWN_EXTERNAL\n");
            for (Site site : entries) {
                out.append("-- site: caller=").append(escape(site.caller())).append(" at=")
                        .append(position(site.at())).append(" line=").append(position(site.line())).append('\n');
            }
            out.append("-- model: user supplies receiver, types, reads and writes\n");
        });
        return out.toString();
    }

    private static String position(Optional<Integer> p) { return p.map(Object::toString).orElse("-"); }

    private static void add(TreeMap<String, SortedSet<Site>> sites, Set<String> recorded, String caller, List<Ir.Reason> reasons) {
        for (Ir.Reason reason : reasons) {
            if (!reason.code().equals("UNKNOWN_EXTERNAL") || reason.detail().isEmpty()) continue;
            String key = replace(reason.detail().get());
            if (!recorded.contains(key)) sites.computeIfAbsent(key, k -> new TreeSet<>(SITES)).add(new Site(caller, reason.at(), reason.line()));
        }
    }

    private static String replace(String s) {
        StringBuilder out = new StringBuilder();
        s.codePoints().forEach(c -> out.appendCodePoint(c <= 0x1f || c >= 0x7f && c <= 0x9f ? 0xfffd : c));
        return out.toString();
    }

    private static String escape(String s) {
        StringBuilder out = new StringBuilder();
        s.codePoints().forEach(c -> {
            if (c == '\\') out.append("\\\\");
            else if (c >= 0x20 && c <= 0x7e) out.appendCodePoint(c);
            else out.append("\\u{").append(Integer.toHexString(c).toUpperCase(java.util.Locale.ROOT)).append('}');
        });
        return out.toString();
    }
}
