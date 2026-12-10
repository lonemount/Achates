package achates.cli;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The rewrites of the emitter's output that {@code mutation/catalog.toml} names (kind {@code lean-rewrite}, M2-T11), on the text of
 * a generated module. The exact matching of each is in {@code docs/notes/mutation.md}; the shapes they match are those of
 * {@code docs/naming.md}, "Control flow (M2)".
 */
final class LeanRewrites {
    private LeanRewrites() {}

    static final List<String> NAMES = List.of("exit-tag-swap", "tuple-swap");

    /** The modules after the rewrite, and the number of places changed. */
    record Applied(Map<String, String> files, int places, int filesChanged) {}

    static Applied apply(Map<String, String> files, String name) {
        if (!NAMES.contains(name)) {
            throw new IllegalArgumentException("no lean-rewrite " + name + " (" + String.join(", ", NAMES) + ")");
        }
        Map<String, String> out = new LinkedHashMap<>();
        int places = 0;
        int changed = 0;
        for (Map.Entry<String, String> f : files.entrySet()) {
            String[] lines = f.getValue().split("\n", -1);
            int n = name.equals("exit-tag-swap") ? exitTagSwap(lines) : tupleSwap(lines);
            out.put(f.getKey(), n == 0 ? f.getValue() : String.join("\n", lines));
            places += n;
            changed += n == 0 ? 0 : 1;
        }
        return new Applied(out, places, changed);
    }

    // ---- exit-tag-swap

    /** {@code let (s, k, tag2) ← _root_.p.A.f.loop1 ...} or {@code let tag2 ← ...}: the call of a loop, and its tag. */
    private static final Pattern LOOP_CALL = Pattern.compile("^\\s*let (?:\\((?:.*, )?(tag\\d+)\\)|(tag\\d+)) ← (?:_root_\\.)?\\S+\\.loop\\d+(?: .*)?$");

    /** The code after a call is the lines up to the next line that starts at the margin (the next definition or comment). */
    private static int endOfDefinition(String[] lines, int from) {
        int j = from;
        while (j < lines.length && (lines[j].isEmpty() ? true : Character.isWhitespace(lines[j].charAt(0)))) {
            j++;
        }
        return j;
    }

    /** Where a loop is called, its exits 0 and 1 are exchanged in the chain of tests on its tag. Returns the places changed. */
    private static int exitTagSwap(String[] lines) {
        int places = 0;
        for (int i = 0; i < lines.length; i++) {
            Matcher m = LOOP_CALL.matcher(lines[i]);
            if (!m.matches()) {
                continue;
            }
            String tag = m.group(1) != null ? m.group(1) : m.group(2);
            Pattern test = Pattern.compile("\\b" + Pattern.quote(tag) + " = ([01])\\b");
            boolean changed = false;
            for (int j = i + 1, end = endOfDefinition(lines, i + 1); j < end; j++) {
                Matcher t = test.matcher(lines[j]);
                if (t.find()) {
                    lines[j] = t.replaceAll(r -> tag + " = " + (r.group(1).equals("0") ? "1" : "0"));
                    changed = true;
                }
            }
            places += changed ? 1 : 0;
        }
        return places;
    }

    // ---- tuple-swap

    private static final Pattern LOOP_DEF = Pattern.compile("^def \\S+\\.loop\\d+ .* : _root_\\.JResult (\\(.*\\)) := do\\s*$");
    private static final Pattern OK_TUPLE = Pattern.compile("^(\\s*\\.ok \\()(.*)(\\)\\s*(?:--.*)?)$");

    /** In a loop function, two components of the same type of its result are exchanged at each exit. Returns the places changed. */
    private static int tupleSwap(String[] lines) {
        int places = 0;
        for (int i = 0; i < lines.length; i++) {
            Matcher d = LOOP_DEF.matcher(lines[i]);
            if (!d.matches()) {
                continue;
            }
            String inner = d.group(1).substring(1, d.group(1).length() - 1);
            List<String> types = split(inner, " × ");
            int a = -1;
            int b = -1;
            for (int x = 0; x < types.size() && a < 0; x++) {
                for (int y = x + 1; y < types.size(); y++) {
                    if (types.get(x).equals(types.get(y)) && !types.get(x).equals("_root_.Nat")) {
                        a = x;
                        b = y;
                        break;
                    }
                }
            }
            if (a < 0) {
                continue;
            }
            for (int j = i + 1, end = endOfDefinition(lines, i + 1); j < end; j++) {
                Matcher ok = OK_TUPLE.matcher(lines[j]);
                if (!ok.matches()) {
                    continue;
                }
                List<String> parts = split(ok.group(2), ", ");
                if (parts.size() != types.size() || parts.get(a).equals(parts.get(b))) {
                    continue;
                }
                String keep = parts.get(a);
                parts.set(a, parts.get(b));
                parts.set(b, keep);
                lines[j] = ok.group(1) + String.join(", ", parts) + ok.group(3);
                places++;
            }
        }
        return places;
    }

    /** Splits at {@code sep} where no parenthesis is open. */
    static List<String> split(String s, String sep) {
        List<String> out = new ArrayList<>();
        int depth = 0;
        int from = 0;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '(') {
                depth++;
            } else if (c == ')') {
                depth--;
            } else if (depth == 0 && s.startsWith(sep, i)) {
                out.add(s.substring(from, i));
                from = i + sep.length();
                i += sep.length() - 1;
            }
        }
        out.add(s.substring(from));
        return out;
    }
}
