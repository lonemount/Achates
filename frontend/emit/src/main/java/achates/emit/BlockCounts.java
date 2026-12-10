package achates.emit;

import achates.own.FixpointCheck;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/** Independent count of the actual function text, checked before a mutual command is returned. */
final class BlockCounts {
    private BlockCounts() {}
    private static final String ID = "(?:«[^»]+»|[A-Za-z_][A-Za-z_0-9']*)";
    private static final Pattern TOKENS = Pattern.compile("-?\\d+(?:#\\d+)?|" + ID + "(?:\\." + ID + ")*|\\|\\||&&|==|!=");
    private static final Pattern SIGNATURE_TOKENS = Pattern.compile(TOKENS.pattern() + "|[():×]");

    static void verify(List<String> names, List<String> bodies, Map<String, FixpointCheck.Block> allowances) throws EmitException {
        verify(names, bodies, allowances, true);
    }

    static void verify(List<String> names, List<String> bodies, Map<String, FixpointCheck.Block> allowances, boolean fixpoint) throws EmitException {
        String first = names.getFirst();
        FixpointCheck.Block expected = allowances.get(first);
        if (expected == null) throw error(first, "the checker has no counts");
        Set<String> members = Set.copyOf(names);
        Map<String, FixpointCheck.Function> allowed = new HashMap<>();
        expected.functions().forEach(f -> allowed.put(f.name(), f));
        List<FixpointCheck.Function> actual = new ArrayList<>();
        for (int i = 0; i < names.size(); i++) {
            FixpointCheck.Function a = count(names.get(i), bodies.get(i), members);
            FixpointCheck.Function e = allowed.get(a.name());
            if (e == null || a.steps() > e.steps() || a.binds() > e.binds() || a.nodes() > e.nodes()
                    || a.references() > e.references() || a.parameters() > e.parameters() || a.resultWidth() > e.resultWidth()) {
                throw error(first, "function " + a.name() + " exceeds the checker's counts: " + a + "; allowance " + e);
            }
            actual.add(a);
        }
        BigInteger r = BigInteger.ZERO, n = BigInteger.ZERO, q = BigInteger.ZERO, p = BigInteger.ZERO;
        BigInteger a = BigInteger.ZERO;
        for (FixpointCheck.Function f : actual) {
            r = r.add(BigInteger.valueOf(f.references()));
            n = n.add(BigInteger.valueOf(f.nodes()));
            q = q.add(BigInteger.valueOf(f.steps()).pow(2));
            p = p.add(BigInteger.valueOf(f.binds()).multiply(BigInteger.valueOf(f.nodes())));
            a = a.add(BigInteger.valueOf(f.parameters()).multiply(BigInteger.valueOf(Math.max(f.parameters(), f.resultWidth()))));
        }
        BigInteger j = r.multiply(BigInteger.valueOf(names.size()));
        if (names.size() > expected.n() || r.compareTo(expected.references()) > 0
                || n.compareTo(expected.nodes()) > 0 || q.compareTo(expected.q()) > 0
                || p.compareTo(expected.p()) > 0 || a.compareTo(expected.a()) > 0 || fixpoint && !FixpointCheck.within(j, n, q, p, a)) {
            throw error(first, "the actual block exceeds the checker's counts or the measured bound");
        }
    }

    private static EmitException error(String first, String detail) {
        String message = "internal: fixpoint block " + first + ": " + detail;
        return EmitException.internal(message, new IllegalStateException(message));
    }

    static FixpointCheck.Function count(String name, String body, Set<String> members) {
        long steps = 0, binds = 0, nodes = 0, refs = 0;
        long parameters = 0, resultWidth = 1;
        for (String raw : body.split("\n")) {
            String line = code(raw).trim();
            if (line.startsWith("def ")) {
                // Each parameter is one parenthesized binder before the outer colon. The result product
                // is enclosed in parentheses after that colon. Quoted identifiers are indivisible tokens.
                int depth = 0;
                boolean result = false;
                var signature = SIGNATURE_TOKENS.matcher(line).region(4 + name.length(), line.lastIndexOf(" :="));
                while (signature.find()) {
                    switch (signature.group()) {
                        case "(" -> {
                            if (!result && depth == 0) parameters++;
                            depth++;
                        }
                        case ")" -> depth--;
                        case ":" -> {
                            if (depth == 0) result = true;
                        }
                        case "×" -> {
                            if (result && depth == 1) resultWidth++;
                        }
                        default -> nodes++;
                    }
                }
                continue;
            }
            if (line.isEmpty() || line.equals("else") || line.equals("partial_fixpoint")) continue;
            steps++;
            var tokens = TOKENS.matcher(line);
            while (tokens.find()) if (members.contains(tokens.group())) refs++;
            int arrow = -1, assign = -1;
            boolean quote = false;
            if (line.startsWith("let ")) {
                for (int k = 4; k < line.length(); k++) {
                    char c = line.charAt(k);
                    if (c == '«') quote = true;
                    else if (c == '»') quote = false;
                    else if (!quote && c == '←') { arrow = k; break; }
                    else if (!quote && line.startsWith(":=", k)) { assign = k; break; }
                }
            }
            if (assign >= 0) {
                if (line.indexOf('←') >= 0) binds++;
                nodes += TOKENS.matcher(line).region(4, assign).results().count();
                line = line.substring(assign + 2).trim();
            }
            else {
                binds++;
                if (arrow >= 0) {
                    nodes += TOKENS.matcher(line).region(4, arrow).results().count();
                    line = line.substring(arrow + 1).trim();
                }
            }
            line = line.replaceFirst("^(?:else )?if\\s+", "").replaceFirst("\\s+then$", "").replaceFirst("^\\.ok\\s+", "");
            tokens = TOKENS.matcher(line);
            while (tokens.find()) nodes++;
        }
        return new FixpointCheck.Function("", name, steps, binds, nodes + steps, refs, parameters, resultWidth);
    }

    /** Source comments cannot start inside quoted identifiers or string literals. */
    private static String code(String line) {
        int state = 0;
        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (state == 1) { if (c == '»') state = 0; }
            else if (state == 2) {
                if (c == '\\') i++;
                else if (c == '"') state = 0;
            } else if (c == '«') state = 1;
            else if (c == '"') state = 2;
            else if (c == '-' && i + 1 < line.length() && line.charAt(i + 1) == '-') return line.substring(0, i);
        }
        return line;
    }
}
