package achates.lift;

import achates.ir.IrError;
import achates.ir.IrValidator;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;

/** SCRATCH, M3-T1b: frontend/ir's IrValidator against the kit's Validator (written from the text) on the kit's cases and on mutants. */
public final class Diff {
    static Set<String> mine(String json) {
        Set<String> out = new TreeSet<>();
        for (IrError e : IrValidator.validate(json.getBytes(StandardCharsets.UTF_8))) {
            out.add(e.rule());
        }
        return out;
    }

    static String toJson(Object o) {
        if (o instanceof Map<?, ?> m) {
            StringBuilder sb = new StringBuilder("{");
            boolean first = true;
            for (var e : m.entrySet()) {
                sb.append(first ? "" : ",").append(toJson(e.getKey())).append(':').append(toJson(e.getValue()));
                first = false;
            }
            return sb.append('}').toString();
        }
        if (o instanceof List<?> l) {
            StringBuilder sb = new StringBuilder("[");
            for (int i = 0; i < l.size(); i++) {
                sb.append(i == 0 ? "" : ",").append(toJson(l.get(i)));
            }
            return sb.append(']').toString();
        }
        if (o instanceof String s) {
            StringBuilder sb = new StringBuilder("\"");
            for (char c : s.toCharArray()) {
                if (c == '"' || c == '\\') {
                    sb.append('\\').append(c);
                } else if (c < 0x20) {
                    sb.append(String.format("\\u%04x", (int) c));
                } else {
                    sb.append(c);
                }
            }
            return sb.append('"').toString();
        }
        return String.valueOf(o);
    }

    @SuppressWarnings("unchecked")
    public static void main(String[] args) throws Exception {
        List<String> lines = Files.readAllLines(Path.of(args[0]));
        int n = args.length > 1 ? Integer.parseInt(args[1]) : 30000;
        Map<String, String> examples = PatchCheck.blocks(lines, "<!-- example: valid/");
        examples.putAll(PatchCheck.blocks(lines, "<!-- example-m3: valid/"));
        for (var e : examples.entrySet()) {
            ValidatorCases.check("example " + e.getKey(), "", e.getValue());
        }
        ValidatorCases.validCases();
        MoreCases.run();
        int cases = 0;
        int disagree = 0;
        for (String[] c : ValidatorCases.SEEN) {
            cases++;
            Set<String> want = c[1].isEmpty() ? Set.of() : new TreeSet<>(Arrays.asList(c[1].split(",")));
            Set<String> got = mine(c[2]);
            if (!got.equals(want)) {
                disagree++;
                System.out.println("CASE " + c[0] + ": the kit wants " + want + ", frontend/ir says " + got);
            }
        }
        System.out.println("cases: " + cases + ", disagreements with the expected rule sets: " + disagree);

        List<String> seeds = new ArrayList<>(ValidatorCases.VALID);
        seeds.addAll(examples.values());
        Random r = new Random(Long.getLong("seed", 7));
        int comparable = 0;
        int differ = 0;
        int both = 0;
        Map<String, Integer> shapes = new TreeMap<>();
        List<String> samples = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            Map<String, Object> doc = (Map<String, Object>) ValidatorFuzz.copy(Json.parse(seeds.get(r.nextInt(seeds.size()))));
            for (int k = 0, muts = 1 + r.nextInt(3); k < muts; k++) {
                List<Object> nodes = new ArrayList<>();
                ValidatorFuzz.collect(doc, nodes);
                Object t = nodes.get(r.nextInt(nodes.size()));
                if (t instanceof Map<?, ?> m0) {
                    Map<String, Object> m = (Map<String, Object>) m0;
                    List<String> keys = new ArrayList<>(m.keySet());
                    switch (r.nextInt(4)) {
                        case 0 -> {
                            if (!keys.isEmpty()) {
                                m.remove(keys.get(r.nextInt(keys.size())));
                            }
                        }
                        case 1 -> {
                            if (!keys.isEmpty()) {
                                m.put(keys.get(r.nextInt(keys.size())), ValidatorFuzz.junk(r, nodes));
                            }
                        }
                        case 2 -> m.put("k", ValidatorFuzz.KINDS[r.nextInt(ValidatorFuzz.KINDS.length)]);
                        default -> m.put("x" + r.nextInt(3), ValidatorFuzz.junk(r, nodes));
                    }
                } else if (t instanceof List<?> l0) {
                    List<Object> l = (List<Object>) l0;
                    switch (r.nextInt(3)) {
                        case 0 -> {
                            if (!l.isEmpty()) {
                                l.remove(r.nextInt(l.size()));
                            }
                        }
                        case 1 -> l.add(r.nextInt(l.size() + 1), ValidatorFuzz.junk(r, nodes));
                        default -> {
                            if (!l.isEmpty()) {
                                l.set(r.nextInt(l.size()), ValidatorFuzz.junk(r, nodes));
                            }
                        }
                    }
                }
            }
            String text = toJson(doc);
            Set<String> kit = Validator.rules(Validator.validate(doc));
            Set<String> mine;
            try {
                mine = mine(text);
            } catch (RuntimeException | StackOverflowError e) {
                System.out.println("CRASH " + e + " on " + text.replace("\n", "").replace("  ", ""));
                continue;
            }
            // Only documents with no shape error are comparable: the two tell shape faults in different ways (a missing member can make
            // the kit and this validator stop at different places).
            boolean shape = kit.contains("V-SYN-2") || mine.contains("V-SYN-2") || kit.contains("V-SYN-1") || mine.contains("V-SYN-1")
                    || kit.contains("V-SYN-3") || mine.contains("V-SYN-3") || kit.contains("V-KIND-1") || mine.contains("V-KIND-1");
            if (shape) {
                both++;
                continue;
            }
            comparable++;
            if (!kit.equals(mine)) {
                differ++;
                Set<String> onlyKit = new TreeSet<>(kit);
                onlyKit.removeAll(mine);
                Set<String> onlyMine = new TreeSet<>(mine);
                onlyMine.removeAll(kit);
                shapes.merge("kit " + onlyKit + " / frontend/ir " + onlyMine, 1, Integer::sum);
                String filter = System.getProperty("filter", "");
                if (samples.size() < Integer.getInteger("samples", 12) && (onlyKit.toString() + onlyMine).contains(filter)) {
                    samples.add(text.replace("\n", "").replace("  ", "") + "\n   kit " + kit + "\n   mine " + mine);
                }
            }
        }
        System.out.println("fuzz: " + n + " mutants, " + both + " with a shape fault in either, " + comparable + " compared, " + differ + " differ");
        shapes.forEach((k, v) -> System.out.println("  " + v + "  " + k));
        samples.forEach(s -> System.out.println("SAMPLE " + s));
    }
}
