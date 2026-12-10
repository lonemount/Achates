package achates.lift;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * SCRATCH, M3-T1a: mutates valid documents at random and checks that the validator reports (never throws). Usage: ValidatorFuzz <spec> [n].
 * Run after ValidatorCases has filled ValidatorCases.VALID (this class calls its validCases).
 */
final class ValidatorFuzz {
    static final String[] KINDS = {"const", "load", "unop", "binop", "conv", "alen", "newarray", "multianewarray", "cmp", "nullcmp", "local", "elem",
        "assign", "store", "check.divisor", "check.nonnull", "check.index", "check.newsize", "return", "call", "if", "switch", "loop", "block", "break",
        "continue", "outlined", "field", "throw", "new", "static"};

    @SuppressWarnings("unchecked")
    static Object copy(Object o) {
        if (o instanceof Map<?, ?> m) {
            Map<String, Object> r = new LinkedHashMap<>();
            ((Map<String, Object>) m).forEach((k, v) -> r.put(k, copy(v)));
            return r;
        }
        if (o instanceof List<?> l) {
            List<Object> r = new ArrayList<>();
            l.forEach(v -> r.add(copy(v)));
            return r;
        }
        return o;
    }

    static void collect(Object o, List<Object> out) {
        out.add(o);
        if (o instanceof Map<?, ?> m) {
            m.values().forEach(v -> collect(v, out));
        } else if (o instanceof List<?> l) {
            l.forEach(v -> collect(v, out));
        }
    }

    static Object junk(Random r, List<Object> pool) {
        return switch (r.nextInt(9)) {
            case 0 -> "I";
            case 1 -> "[I";
            case 2 -> (long) r.nextInt(70000) - 5;
            case 3 -> r.nextBoolean();
            case 4 -> new ArrayList<>();
            case 5 -> new LinkedHashMap<String, Object>();
            case 6 -> null;
            case 7 -> KINDS[r.nextInt(KINDS.length)];
            default -> copy(pool.get(r.nextInt(pool.size())));
        };
    }

    @SuppressWarnings("unchecked")
    public static void main(String[] args) throws Exception {
        java.util.List<String> lines = java.nio.file.Files.readAllLines(java.nio.file.Path.of(args[0]));
        ValidatorCases.validCases();
        MoreCases.run();
        List<String> seeds = new ArrayList<>(ValidatorCases.VALID);
        seeds.addAll(PatchCheck.blocks(lines, "<!-- example: valid/").values());
        int n = args.length > 1 ? Integer.parseInt(args[1]) : 30000;
        Random r = new Random(7);
        int crashes = 0;
        int reported = 0;
        for (int i = 0; i < n; i++) {
            Map<String, Object> doc = (Map<String, Object>) copy(Json.parse(seeds.get(r.nextInt(seeds.size()))));
            for (int k = 0, muts = 1 + r.nextInt(3); k < muts; k++) {
                List<Object> nodes = new ArrayList<>();
                collect(doc, nodes);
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
                                m.put(keys.get(r.nextInt(keys.size())), junk(r, nodes));
                            }
                        }
                        case 2 -> m.put("k", KINDS[r.nextInt(KINDS.length)]);
                        default -> m.put("x" + r.nextInt(3), junk(r, nodes));
                    }
                } else if (t instanceof List<?> l0) {
                    List<Object> l = (List<Object>) l0;
                    switch (r.nextInt(3)) {
                        case 0 -> {
                            if (!l.isEmpty()) {
                                l.remove(r.nextInt(l.size()));
                            }
                        }
                        case 1 -> l.add(r.nextInt(l.size() + 1), junk(r, nodes));
                        default -> {
                            if (!l.isEmpty()) {
                                l.set(r.nextInt(l.size()), junk(r, nodes));
                            }
                        }
                    }
                }
            }
            try {
                if (!Validator.validate(doc).isEmpty()) {
                    reported++;
                }
            } catch (RuntimeException | StackOverflowError e) {
                if (crashes++ < 5) {
                    System.out.println("CRASH " + e);
                    for (int s = 0; s < Math.min(6, e.getStackTrace().length); s++) {
                        System.out.println("    " + e.getStackTrace()[s]);
                    }
                    System.out.println("    doc: " + Json.write(doc).replace("\n", "").replace("  ", ""));
                }
            }
        }
        System.out.println("fuzz: " + n + " mutated documents, " + reported + " reported, " + crashes + " crashes");
        System.exit(crashes == 0 ? 0 : 1);
    }
}
