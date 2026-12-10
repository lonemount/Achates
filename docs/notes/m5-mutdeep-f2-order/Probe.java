import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeMap;

/**
 * The tenth note's probe (architect, 2026-10-14). The text that PackPlanTest's fixture helper writes for
 * fixturesOfADirectoryShareAPackageUpToTheChunkAndEachGoldenBlockIsInIt's eighteen stand-ins, as the helper
 * is on main and on the branch ("as-is": methods.forEach over the Map.of the caller passes) and repaired
 * ("sorted": the same entries written in the order of their names). HEADER and the helper's lines are copied
 * from main's PackPlanTest.java:99 and :102-111 (probe.sh checks the copy).
 */
public final class Probe {
    private static final String HEADER = "// achates-fixture\n// source: %s\n// feature: %s\n// compilers: javac\n// milestone: M1\n// verdict: ACCEPT\n// evidence: diff+monitor\n%s\n";

    static String text(String dir, String pkg, String name, Map<String, String> methods, boolean sorted) {
        StringBuilder src = new StringBuilder(HEADER.formatted(dir.equals("spec") ? "jvm-spec" : dir, name, dir.equals("spec") ? "" : "// covers: pitfall:overflow@int\n"));
        if (!pkg.isEmpty()) {
            src.append("package ").append(pkg).append(";\n\n");
        }
        src.append("public final class ").append(name).append(" {\n");
        Map<String, String> order = sorted ? new TreeMap<>(methods) : methods;
        order.forEach((m, body) -> src.append("    static int ").append(m).append("(int a) { return ").append(body).append("; }\n"));
        src.append("}\n");
        return src.toString();
    }

    static String sha(String s) throws Exception {
        return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(s.getBytes(StandardCharsets.UTF_8)));
    }

    public static void main(String[] args) throws Exception {
        boolean sorted = args[0].equals("sorted");
        StringBuilder all = new StringBuilder();
        String first17 = "";
        for (int i = 0; i < 18; i++) {
            String t = text("spec", "spec", "F%02d".formatted(i), Map.of("inc", "a + " + i, "dbl", "a * 2"), sorted);
            all.append(t);
            if (i == 17) {
                first17 = t.substring(t.indexOf("static int ") + 11, t.indexOf("(int a)"));
            }
        }
        var c = Class.forName("java.util.ImmutableCollections");
        var salt = c.getDeclaredField("SALT32L");
        salt.setAccessible(true);
        var reverse = c.getDeclaredField("REVERSE");
        reverse.setAccessible(true);
        // The planted reordering: the same two entries handed over in the two orders.
        var ab = new LinkedHashMap<String, String>();
        ab.put("inc", "a + 17");
        ab.put("dbl", "a * 2");
        var ba = new LinkedHashMap<String, String>();
        ba.put("dbl", "a * 2");
        ba.put("inc", "a + 17");
        boolean same = text("spec", "spec", "F17", ab, sorted).equals(text("spec", "spec", "F17", ba, sorted));
        System.out.printf("%s\tF17-first=%s\tall18=%s\tREVERSE=%s\tSALT32L-low-bit=%d\treordered-input-same-bytes=%s%n",
                args[0], first17, sha(all.toString()).substring(0, 16), reverse.get(null), ((long) salt.get(null)) & 1, same);
    }
}
