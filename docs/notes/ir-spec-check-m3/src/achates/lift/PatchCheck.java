package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * SCRATCH, M2-T1a, M3-T1a: applies every patch of the "Violation" column of section 10 (and 10a, 10b) to its example and validates.
 * Standalone (needs only Json and Validator). Under M3 the first V-TYP-1 patch of section 10 is reported by V-SIG-1 (10b says so).
 */
final class PatchCheck {
    @SuppressWarnings("unchecked")
    static Object apply(Object root, String op, String pointer, String json) {
        String[] tokens = pointer.substring(1).split("/", -1);
        Object parent = root;
        for (int i = 0; i < tokens.length - 1; i++) {
            String t = tokens[i].replace("~1", "/").replace("~0", "~");
            parent = parent instanceof List ? ((List<Object>) parent).get(Integer.parseInt(t)) : ((Map<String, Object>) parent).get(t);
        }
        String last = tokens[tokens.length - 1].replace("~1", "/").replace("~0", "~");
        Object value = json == null ? null : Json.parse(json);
        switch (op) {
            case "set" -> {
                if (parent instanceof Map) {
                    ((Map<String, Object>) parent).put(last, value);
                } else {
                    ((List<Object>) parent).set(Integer.parseInt(last), value);
                }
            }
            case "delete" -> {
                if (parent instanceof Map) {
                    ((Map<String, Object>) parent).remove(last);
                } else {
                    ((List<Object>) parent).remove(Integer.parseInt(last));
                }
            }
            default -> ((List<Object>) parent).add(Integer.parseInt(last), value);
        }
        return root;
    }

    /** The fenced block after each marker line `<marker>NAME -->`, by name. */
    static Map<String, String> blocks(List<String> lines, String marker) {
        Map<String, String> out = new LinkedHashMap<>();
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (l.startsWith(marker) && l.endsWith(" -->")) {
                String name = l.substring(marker.length(), l.length() - 4);
                StringBuilder sb = new StringBuilder();
                int j = i + 2;
                while (!lines.get(j).startsWith("```")) {
                    sb.append(lines.get(j)).append('\n');
                    j++;
                }
                out.put(name, sb.toString());
            }
        }
        return out;
    }

    /** Both markers: the examples of M1 and M2, and the `example-m3` ones (the text does not give that marker's exact form: guessed). */
    static Map<String, String> examples(List<String> lines) {
        Map<String, String> ex = blocks(lines, "<!-- example: valid/");
        ex.putAll(blocks(lines, "<!-- example-m3: valid/"));
        return ex;
    }

    /** The rule that reports a patch when it is not the rule of its row (10b). */
    static String expected(String rule, String patch) {
        if (rule.equals("V-TYP-1") && patch.equals("add: set /methods/0/params/0/type \"B\"")) {
            return "V-SIG-1";
        }
        return rule;
    }

    public static void main(String[] args) throws Exception {
        List<String> lines = Files.readAllLines(Path.of(args[0]));
        String sections = args.length > 1 ? args[1] : "10.";
        Map<String, String> examples = examples(lines);
        Pattern span = Pattern.compile("`([a-z0-9-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`");
        boolean in = false;
        int ok = 0, bad = 0;
        for (String line : lines) {
            if (line.startsWith("## ")) {
                in = sections.contains(line.substring(3, line.indexOf(' ', 3)));
            }
            if (!in || !(line.startsWith("| V-") || line.startsWith("| `V-"))) {
                continue;
            }
            String[] cells = line.split(" \\| ");
            String rule = cells[0].substring(2).replace("`", ""); // 10b writes the rule id in backticks
            Matcher m = span.matcher(cells[cells.length - 1]);
            while (m.find()) {
                String ex = m.group(1);
                String text = examples.get(ex);
                if (text == null) {
                    System.out.println("NO EXAMPLE " + ex + " for " + rule);
                    bad++;
                    continue;
                }
                Object root = Json.parse(text);
                try {
                    apply(root, m.group(2), m.group(3), m.group(4));
                } catch (RuntimeException e) {
                    System.out.println("PATCH FAILS " + rule + " " + m.group() + ": " + e);
                    bad++;
                    continue;
                }
                List<String> errs = Validator.validate(Json.m(root));
                String want = expected(rule, m.group().replace("`", ""));
                boolean found = Validator.rules(errs).contains(want);
                if (found) {
                    ok++;
                    if (args.length > 2 && args[2].equals("-v") && !Validator.rules(errs).equals(java.util.Set.of(want))) {
                        System.out.println("also " + Validator.rules(errs) + " for " + want + " by " + m.group().replace("`", ""));
                    }
                } else {
                    bad++;
                    System.out.println("NOT REPORTED " + want + " by " + m.group() + " -> " + Validator.rules(errs) + " " + errs.stream().limit(3).toList());
                }
            }
        }
        System.out.println("patches reported: " + ok + ", not: " + bad);
    }
}
