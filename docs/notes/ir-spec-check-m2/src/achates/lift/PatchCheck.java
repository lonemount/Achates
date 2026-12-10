package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** SCRATCH, M2-T1a: applies every patch of the "Violation" column of section 10 (and 10a) to its example and validates. */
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

    public static void main(String[] args) throws Exception {
        List<String> lines = Files.readAllLines(Path.of(args[0]));
        String sections = args.length > 1 ? args[1] : "10.";
        Map<String, String> examples = SpecCheck.blocks(lines, "<!-- example: valid/", "json");
        Pattern span = Pattern.compile("`([a-z0-9-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`");
        boolean in = false;
        int ok = 0, bad = 0;
        for (String line : lines) {
            if (line.startsWith("## ")) {
                in = sections.contains(line.substring(3, line.indexOf(' ', 3)));
            }
            if (!in || !line.startsWith("| V-")) {
                continue;
            }
            String[] cells = line.split(" \\| ");
            String rule = cells[0].substring(2);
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
                boolean found = Validator.rules(errs).contains(rule);
                if (found) {
                    ok++;
                } else {
                    bad++;
                    System.out.println("NOT REPORTED " + rule + " by " + m.group() + " -> " + Validator.rules(errs) + " " + errs.stream().limit(3).toList());
                }
            }
        }
        System.out.println("patches reported: " + ok + ", not: " + bad);
    }
}
