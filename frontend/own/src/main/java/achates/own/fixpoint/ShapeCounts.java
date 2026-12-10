package achates.own.fixpoint;

import achates.own.FixpointCheck;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.regex.Pattern;

/** Counts the layout's steps, references and tokens, including signatures and binding patterns. */
final class ShapeCounts {
    private ShapeCounts() {}
    private static final String SEGMENT = "(?:«[^»]+»|[A-Za-z_][A-Za-z_0-9']*)";
    private static final Pattern TOKEN = Pattern.compile("-?\\d+(?:#\\d+)?|" + SEGMENT + "(?:\\." + SEGMENT + ")*|\\|\\||&&|==|!=");

    static List<String> nameParts(String name) {
        List<String> out = new ArrayList<>();
        boolean quoted = false;
        int start = 0;
        for (int i = 0; i < name.length(); i++) {
            if (name.charAt(i) == '«') quoted = true;
            if (name.charAt(i) == '»') quoted = false;
            if (name.charAt(i) == '.' && !quoted) { out.add(name.substring(start, i)); start = i + 1; }
        }
        out.add(name.substring(start));
        return List.copyOf(out);
    }

    static FixpointCheck.Function function(String method, String name, String text, List<String> members,
                                           int parameters, int resultWidth) {
        var names = new HashSet<>(members);
        long steps = 0, binds = 0, nodes = 0, references = 0;
        for (String line : text.split("\n")) {
            String s = withoutComment(line).strip();
            if (s.startsWith("def ")) {
                nodes += tokenCount(s.substring(4 + name.length(), s.lastIndexOf(" :=")));
                continue;
            }
            if (s.isEmpty() || s.equals("partial_fixpoint") || s.equals("else")) continue;
            steps++;
            var refs = TOKEN.matcher(s);
            while (refs.find()) if (names.contains(refs.group())) references++;
            int binding = binding(s);
            boolean assignment = s.startsWith("let ") && binding >= 0 && s.startsWith(":=", binding);
            boolean pure = assignment && s.indexOf('←') < 0;
            if (!pure) binds++;
            if (s.startsWith("let ") && binding >= 0) {
                nodes += tokenCount(s.substring(4, binding));
                s = s.substring(binding + (assignment ? 2 : 1)).stripLeading();
            }
            if (s.startsWith("else if ")) s = s.substring(8);
            else if (s.startsWith("if ")) s = s.substring(3);
            if (s.endsWith(" then")) s = s.substring(0, s.length() - 5);
            if (s.startsWith(".ok ")) s = s.substring(4);
            nodes += tokenCount(s);
        }
        return new FixpointCheck.Function(method, name, steps, binds, nodes + steps, references, parameters, resultWidth);
    }

    private static long tokenCount(String text) {
        long count = 0;
        var tokens = TOKEN.matcher(text);
        while (tokens.find()) count++;
        return count;
    }

    private static int binding(String s) {
        boolean quoted = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '«') quoted = true;
            if (c == '»') quoted = false;
            if (!quoted && (c == '←' || s.startsWith(":=", i))) return i;
        }
        return -1;
    }

    private static String withoutComment(String s) {
        boolean quoted = false, string = false, escaped = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (string) {
                if (escaped) escaped = false;
                else if (c == '\\') escaped = true;
                else if (c == '"') string = false;
            } else if (quoted) {
                if (c == '»') quoted = false;
            } else if (c == '«') quoted = true;
            else if (c == '"') string = true;
            else if (s.startsWith("--", i)) return s.substring(0, i);
        }
        return s;
    }
}
