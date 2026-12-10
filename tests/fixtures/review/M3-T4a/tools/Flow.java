import achates.emit.Emitted;
import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrWriter;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * M3-T4a review: a second emitter (a class named by -Dsecond, default Reemit3: this review's, from the text of docs/naming.md on
 * the branch; Reemit2: the M2-T6a reviewer's, from the text as it was) against the product emitter.
 *
 * <pre>
 *   Flow goldens <tests/fixtures/expected> <lean-reserved.txt>
 *       every IR golden that has a Lean package: the five modules of the second emitter must equal the package byte for byte.
 *       Prints "goldens listed N, picked K" (-Dpick, below), then "goldens same N, different M, skipped K, partial P" (skipped: an IR
 *       golden of the listing with no Lean package; partial: among the same, the goldens with a body of M3, judged block by block
 *       since M3-T4b). Since M6-G4 a document fixture's IR golden (under {@code document/}, fixture-format.md section 15) has no
 *       Lean package: it leaves the listing, and "document goldens N, with a Lean package K" counts it (K adds to "different").
 *   Flow random <from seed> <to seed (exclusive)> <methods in a document> <lean-reserved.txt> <output dir>
 *       the random control-flow documents of the emitter's own tests (frontend/emit's RandomFlow, compiled from its source: if,
 *       switch, block, loop, break, continue, return from any depth, calls, recursion, outlined blocks; both name pools), written
 *       with the product's IR writer, emitted by the product and by the second emitter; the five modules must be equal. A
 *       difference is saved under the output directory (ir.json, Funs.product.lean, Funs.second.lean). Prints
 *       "same N, differ M, product refused R".
 *   Flow goldens4 <tests/fixtures/expected> <lean-reserved.txt>
 *       M4-T4b reviewer step: every IR golden with a Lean package, in full (the bodies of M3 included, which `goldens` judges block by
 *       block), by review/M4-T4a's Reemit4 over the checker's facts (CheckerFacts: the product checker on the golden's bytes, as the
 *       emitter runs it). Prints "goldens in full listed N, picked K", then "goldens in full same N, different M".
 *   Flow objects <lean-reserved.txt> <output dir> <dir or .ir.json>...
 *       M4-T4b reviewer step: documents of M4 (objdocs.py, BuilderDocs, review/M4-T4a's documents): the product's five modules against
 *       Reemit4 over the checker's facts, byte for byte. A document the product's validator refuses is counted as invalid (the random
 *       generator writes a few); one the product refuses after it (no manifest: a limit, or an exception of the checker) is named.
 *       Prints "objects same N, differ M, invalid I, product refused R".
 *   Flow pins <lean-reserved.txt> <review/M4-T4a>
 *       M4-T4b reviewer step: the product's five modules for each document of review/M4-T4a against its approved pins (expected/<stem>/,
 *       the text's reading with the set's stand-in checker), byte for byte: M4-T4a's verdict holds M4-T4b's emitter to them "unless the text
 *       changes first". A document with a leaf class that the checker takes as open (no leaf rule before M4-T16d) is named "until M4-T16d"
 *       and judged against Reemit4 over the checker's facts instead. Prints "pins same N, differ M, until M4-T16d U".
 * </pre>
 * Exit 0 when nothing differs, 1 otherwise. The second emitter never calls the product's emitter; RandomFlow (a test class of
 * the product, package-private) is reached by reflection.
 *
 * <p>{@code -Dpick=<count>} on the JVM (M5-t0cost-f2: run.sh without --deep) bounds what goldens and goldens4 read: of the IR goldens
 * listed, the count that {@link #pick} chooses. Without it they read every golden (--deep).
 */
public final class Flow {
    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "goldens4" -> System.exit(goldens4(Path.of(a[1]), new Reemit4(Path.of(a[2]))));
            case "objects" -> System.exit(objects(new Reemit4(Path.of(a[1])), Path.of(a[2]), java.util.Arrays.asList(a).subList(3, a.length)));
            case "pins" -> System.exit(pins(new Reemit4(Path.of(a[1])), Path.of(a[2])));
            case "multi" -> System.exit(multi(java.util.Arrays.asList(a).subList(1, a.length)));
            default -> { }
        }
        String secondName = System.getProperty("second", "Reemit3");
        Class<?> cls = Class.forName(secondName);
        Constructor<?> ctor = cls.getDeclaredConstructor(Path.class);
        ctor.setAccessible(true);
        Method emit = cls.getMethod("emit", Map.class);
        switch (a[0]) {
            case "goldens" -> System.exit(goldens(Path.of(a[1]), ctor.newInstance(Path.of(a[2])), emit));
            case "random" -> System.exit(random(Long.parseLong(a[1]), Long.parseLong(a[2]), Integer.parseInt(a[3]), ctor.newInstance(Path.of(a[4])), emit, Path.of(a[5])));
            case "dirs" -> System.exit(dirs(Path.of(a[1]), ctor.newInstance(Path.of(a[2])), emit));
            default -> { System.err.println("usage: Flow goldens <expected> <reserved> | random <from> <to> <methods> <reserved> <out> | dirs <root> <reserved>"); System.exit(2); }
        }
    }

    @SuppressWarnings("unchecked")
    static Map<String, String> second(Object emitter, Method emit, String json) throws Exception {
        return (Map<String, String>) emit.invoke(emitter, Spec2.m(Spec2.Json.parse(json)));
    }

    /** Hands the second emitter the manifest golden of a document (its `setManifest`), or null: the checker's rejections are listed in Funs (M3-T4b). */
    static void manifest(Object second, Path manifestFile) throws Exception {
        List<Object> entries = Files.isRegularFile(manifestFile) ? Spec2.l(Spec2.m(Spec2.Json.parse(Files.readString(manifestFile))).get("methods")) : null;
        second.getClass().getMethod("setManifest", List.class).invoke(second, entries);
    }

    /** The ids of the records with a body of M3 (Reemit.m3Body): outside the second emitter, which stops at the boundary; their functions are the M3-T4b review set's. */
    static List<String> m3Bodies(String json) {
        List<String> out = new ArrayList<>();
        for (Object x : Spec2.l(Spec2.m(Spec2.Json.parse(json)).get("methods"))) if (Reemit.m3Body(Spec2.m(x))) out.add((String) Spec2.m(x).get("id"));
        return out;
    }

    /** The goldens the gate reads (M5-t0cost-f2), from -Dpick; -1 (no property, --deep): every golden. */
    static final int PICK = Integer.getInteger("pick", -1);

    /**
     * The gate's rule (M5-t0cost-f2): of the IR goldens listed under {@code irDir}, the {@link #PICK} whose SHA-256 of
     * {@code "M3-T4a:" + what + ":" + <path relative to irDir>} (UTF-8, '/' between names) is the smallest in unsigned byte order, in
     * the order of their paths; every golden when PICK is -1 or there are no more than PICK. {@code what} is the mode (goldens,
     * goldens4), so that the two checks read different documents; the set's name, so that another set that samples the tree by the
     * same rule reads others too.
     */
    static List<Path> pick(String what, Path irDir, List<Path> irs) throws Exception {
        if (PICK < 0 || irs.size() <= PICK) return irs;
        java.security.MessageDigest sha = java.security.MessageDigest.getInstance("SHA-256");
        record Keyed(byte[] key, Path path) {}
        List<Keyed> keyed = new ArrayList<>();
        for (Path p : irs) keyed.add(new Keyed(sha.digest(("M3-T4a:" + what + ":" + irDir.relativize(p).toString().replace('\\', '/')).getBytes(StandardCharsets.UTF_8)), p));
        keyed.sort((x, y) -> java.util.Arrays.compareUnsigned(x.key(), y.key()));
        return keyed.subList(0, PICK).stream().map(Keyed::path).sorted().collect(Collectors.toList());
    }

    /**
     * M6-G4 (docs/fixture-format.md section 15): the IR goldens of document fixtures, under the unit kind {@code document}, have no Lean
     * package; they leave {@code irs} and are counted apart ("document goldens N, with a Lean package K"). A Lean package at a document's
     * path is stale and counts as a difference (returned in {@code stale}).
     */
    static List<Path> documents(Path root, List<Path> irs, List<String> stale) {
        List<Path> docs = new ArrayList<>();
        for (Path ir : irs) {
            String rel = root.resolve("ir").relativize(ir).toString().replace('\\', '/');
            if (!rel.startsWith("document/")) continue;
            docs.add(ir);
            if (Files.exists(root.resolve("lean").resolve(rel.substring(0, rel.length() - ".ir.json".length())))) stale.add(rel);
        }
        irs.removeAll(docs);
        for (String rel : stale) System.out.println("LEAN " + rel + ": a Lean package for a document fixture's golden (section 15: none; stale)");
        System.out.println("document goldens " + docs.size() + ", with a Lean package " + stale.size());
        return docs;
    }

    static int goldens(Path root, Object second, Method emit) throws Exception {
        int ok = 0, bad = 0, skipped = 0, partial = 0;
        List<Path> irs;
        try (Stream<Path> st = Files.walk(root.resolve("ir"))) {
            irs = st.filter(p -> p.toString().endsWith(".ir.json")).sorted().collect(Collectors.toList());
        }
        List<String> stale = new ArrayList<>();
        documents(root, irs, stale);
        bad += stale.size();
        // an IR golden with no Lean package, over the whole listing (names only); the documents read are the ones picked
        for (Path ir : irs) {
            String rel = root.resolve("ir").relativize(ir).toString();
            if (!Files.isDirectory(root.resolve("lean").resolve(rel.substring(0, rel.length() - ".ir.json".length())))) skipped++;
        }
        List<Path> picked = pick("goldens", root.resolve("ir"), irs);
        System.out.println("goldens listed " + irs.size() + ", picked " + picked.size());
        for (Path ir : picked) {
            String rel = root.resolve("ir").relativize(ir).toString();
            rel = rel.substring(0, rel.length() - ".ir.json".length());
            Path lean = root.resolve("lean").resolve(rel);
            if (!Files.isDirectory(lean)) continue;   // counted in skipped above
            Map<String, String> out;
            String json = Files.readString(ir);
            try {
                manifest(second, root.resolve("manifest").resolve(rel + ".manifest.json"));
                out = second(second, emit, json);
            } catch (Exception e) {
                Throwable t = e.getCause() != null ? e.getCause() : e;
                System.out.println("EXC " + rel + ": " + t);
                bad++;
                continue;
            }
            List<String> bodies = m3Bodies(json);
            if (!bodies.isEmpty()) {
                // a golden with a body of M3: the heads and the blocks of the records this reader writes must stand in the package (Reemit.judgeBlocks)
                List<String> problems = new ArrayList<>(Reemit.judgeBlocks(out, mod -> { try { Path g = lean.resolve(mod + ".lean"); return Files.isRegularFile(g) ? Files.readString(g) : null; } catch (java.io.IOException e) { return null; } }));
                // M4-T16e reviewer step: a block of this reader's functions and methods it does not write (a cycle through a body of M3 or M4), as a whole group
                { Path g = lean.resolve("Funs.lean"); problems.addAll((List<String>) second.getClass().getMethod("judgeMixed", String.class).invoke(second, Files.isRegularFile(g) ? Files.readString(g) : null)); }
                for (String pr : problems) System.out.println("DIFF " + rel + " (partial) " + pr);
                if (problems.isEmpty()) { ok++; partial++; } else bad++;
                continue;
            }
            boolean same = true;
            for (var e : out.entrySet()) {
                Path g = lean.resolve(e.getKey() + ".lean");
                if (!Files.isRegularFile(g) || !Files.readString(g).equals(e.getValue())) { same = false; System.out.println("DIFF " + rel + " " + e.getKey()); break; }
            }
            if (same) ok++; else bad++;
        }
        System.out.println("goldens same " + ok + ", different " + bad + ", skipped " + skipped + ", partial " + partial);
        if (System.getProperty("trace") != null && second instanceof Reemit3) System.out.print(Reemit3.trace());
        return bad == 0 ? 0 : 1;
    }

    /**
     * The checks of M4-T4b's reviewer step in one JVM (the set's CPU: one JVM's start and warm-up instead of seven): groups separated by
     * `--`, each `<log> [-Dalt=<reading>] [-Dsecond=<reader>] <mode> <args>...` with the modes goldens4, objects, pins, blocks
     * (review/M1-S1's ObjectsBlocks with the reader `-Dsecond`) and builder (BuilderDocs); each group's output goes to its log, which
     * ends with `exit <code>`.
     *
     * <p>M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): the modes `random` (with the reader `-Dsecond`, and
     * `-Dalt=jpWhole`, Reemit3's other reading of "in the same block", set for the group and cleared after it) and `goldens` carry
     * checks 1, 2, 4 and 5 of run.sh, which were a JVM each; the code of each mode is the one {@code main} calls.
     */
    static int multi(List<String> args) throws Exception {
        List<List<String>> groups = new ArrayList<>();
        List<String> cur = null;
        for (String x : args) { if (x.equals("--")) { cur = new ArrayList<>(); groups.add(cur); } else cur.add(x); }
        java.io.PrintStream out0 = System.out;
        for (List<String> g : groups) {
            String alt = "", second = "Reemit3";
            int i = 1;
            for (; g.get(i).startsWith("-D"); i++) {
                if (g.get(i).startsWith("-Dalt=")) alt = g.get(i).substring(6);
                if (g.get(i).startsWith("-Dsecond=")) second = g.get(i).substring(9);
            }
            String mode = g.get(i);
            List<String> rest = g.subList(i + 1, g.size());
            try (java.io.PrintStream ps = new java.io.PrintStream(Files.newOutputStream(Path.of(g.get(0))), true, StandardCharsets.UTF_8)) {
                System.setOut(ps);
                Reemit4.ALT = alt;
                Reemit.OLD_MARKERS = alt.equals("markerRejected");   // M6-T1c reviewer step: the reading before M6-T3b's marker rule
                Reemit.TREE_ALT = alt.startsWith("tree") ? alt : "";   // M6-T4c reviewer step after the dry run: a reading of the closed trees other than the text's
                Reemit3.ALT_JP_WHOLE = alt.equals("jpWhole");   // M12-S3a: check 5's reading, per group (it was the JVM's -Dalt)
                int rc;
                try {
                    rc = switch (mode) {
                        case "goldens" -> {   // M6-T1c reviewer step: check 1's reader on a root of its own (check 10)
                            Class<?> cls = Class.forName(second);
                            Constructor<?> ctor = cls.getDeclaredConstructor(Path.class);
                            ctor.setAccessible(true);
                            yield goldens(Path.of(rest.get(0)), ctor.newInstance(Path.of(rest.get(1))), cls.getMethod("emit", Map.class));
                        }
                        case "random" -> {   // M12-S3a: checks 2, 4 and 5's documents, as main's `random`
                            Class<?> cls = Class.forName(second);
                            Constructor<?> ctor = cls.getDeclaredConstructor(Path.class);
                            ctor.setAccessible(true);
                            yield random(Long.parseLong(rest.get(0)), Long.parseLong(rest.get(1)), Integer.parseInt(rest.get(2)), ctor.newInstance(Path.of(rest.get(3))),
                                    cls.getMethod("emit", Map.class), Path.of(rest.get(4)));
                        }
                        case "m6" -> m6(Path.of(rest.get(0)), Path.of(rest.get(1)), rest.subList(2, rest.size()));
                        case "trees" -> trees(rest);
                        case "examples" -> examples(Path.of(rest.get(0)), Path.of(rest.get(1)), Path.of(rest.get(2)));
                        case "paths" -> paths(Path.of(rest.get(0)), Path.of(rest.get(1)), rest.subList(2, rest.size()));
                        case "goldens4" -> goldens4(Path.of(rest.get(0)), new Reemit4(Path.of(rest.get(1))));
                        case "objects" -> objects(new Reemit4(Path.of(rest.get(0))), Path.of(rest.get(1)), rest.subList(2, rest.size()));
                        case "pins" -> pins(new Reemit4(Path.of(rest.get(0))), Path.of(rest.get(1)));
                        case "blocks" -> ObjectsBlocks.run(second, rest.toArray(new String[0]));
                        case "mixed" -> mixed(second, rest.get(0), Path.of(rest.get(1)));
                        case "builder" -> { Class.forName("BuilderDocs").getMethod("main", String[].class).invoke(null, (Object) rest.toArray(new String[0])); yield 0; }
                        default -> throw new IllegalArgumentException("multi: no mode " + mode);
                    };
                } catch (Exception | Error e) { e.printStackTrace(ps); rc = 2; }
                ps.println("exit " + rc);
            } finally { System.setOut(out0); Reemit4.ALT = ""; Reemit.OLD_MARKERS = false; Reemit.TREE_ALT = ""; Reemit3.ALT_JP_WHOLE = false; }
        }
        return 0;
    }

    /**
     * M4-T16e reviewer step: documents whose cycles pass through a method this reader does not write (a body of M3: tools/../documents,
     * lifted from the Mixed*.java beside them). Each document's product modules (in-process, as ObjectsBlocks) are the control: Reemit3 block
     * by block and its mixed blocks as whole groups (Reemit3.judgeMixed) must find no problem. Then the plants, each a change of the product's
     * Funs that the text forbids, must each be seen on every document it changes; and the old reading (the methods this reader does not write
     * in no block, -Dalt=externalsOutside's reading) must differ on every document. Prints
     * "mixed controls same N, differ M, mixed blocks B, plants seen S of P, old reading differs on D of N".
     */
    @SuppressWarnings("unchecked")
    static int mixed(String secondName, String reserved, Path dir) throws Exception {
        Class<?> cls = Class.forName(secondName);
        Constructor<?> ctor = cls.getDeclaredConstructor(Path.class);
        ctor.setAccessible(true);
        Object r3 = ctor.newInstance(Path.of(reserved));
        Method emit = cls.getMethod("emit", Map.class), setManifest = cls.getMethod("setManifest", List.class), judge = cls.getMethod("judgeMixed", String.class);
        java.lang.reflect.Field mixedField = cls.getDeclaredField("mixed"), outside = cls.getDeclaredField("externalsOutside");
        mixedField.setAccessible(true); outside.setAccessible(true);
        List<String> plantNames = List.of("flat", "rooted", "order", "fixpoint-first", "fixpoint-last", "stranger", "single-in", "blank", "member-out");
        int same = 0, differ = 0, blocks = 0, seen = 0, applied = 0, old = 0;
        java.util.Set<String> plantsUsed = new java.util.TreeSet<>();
        List<Path> files = irFiles(List.of(dir.toString()));
        for (Path f : files) {
            String name = f.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(f);
            Map<String, String> product = LeanEmitter.emit(achates.ir.IrReader.read(bytes)).files();
            Map<String, Object> man = Spec2.m(Spec2.Json.parse(new String(achates.own.OwnChecker.check(bytes).manifestBytes(), StandardCharsets.UTF_8)));
            Map<String, Object> doc = Spec2.m(Spec2.Json.parse(new String(bytes, StandardCharsets.UTF_8)));
            setManifest.invoke(r3, Spec2.l(man.get("methods")));
            Map<String, String> out = (Map<String, String>) emit.invoke(r3, doc);
            String funs = product.get("Funs.lean");
            List<String> problems = mixedProblems(r3, judge, out, product, funs);
            int nb = ((List<?>) mixedField.get(r3)).size();
            blocks += nb;
            if (problems.isEmpty() && nb > 0) same++; else { differ++; for (String pr : problems) System.out.println("DIFF " + name + " " + pr); if (nb == 0) System.out.println("DIFF " + name + " has no block through a method this reader does not write"); }
            for (String pl : plantNames) {
                String planted = plant(pl, funs);
                if (planted == null || planted.equals(funs)) continue;
                applied++; plantsUsed.add(pl);
                List<String> pp = mixedProblems(r3, judge, out, product, planted);
                if (pp.isEmpty()) System.out.println("UNSEEN plant " + pl + " on " + name); else seen++;
            }
            outside.set(null, true);
            try {
                Map<String, String> o2 = (Map<String, String>) emit.invoke(r3, doc);
                if (!mixedProblems(r3, judge, o2, product, funs).isEmpty()) old++; else System.out.println("SAME under the old reading: " + name);
            } finally { outside.set(null, false); }
        }
        for (String pl : plantNames) if (!plantsUsed.contains(pl)) System.out.println("UNUSED plant " + pl);
        System.out.println("mixed controls same " + same + ", differ " + differ + ", mixed blocks " + blocks + ", plants seen " + seen + " of " + applied + ", old reading differs on " + old + " of " + files.size());
        return differ == 0 && seen == applied && plantsUsed.size() == plantNames.size() && old == files.size() ? 0 : 1;
    }

    @SuppressWarnings("unchecked")
    static List<String> mixedProblems(Object reader, Method judge, Map<String, String> out, Map<String, String> product, String funs) throws Exception {
        List<String> problems = new ArrayList<>(Reemit.judgeBlocks(out, mod -> mod.equals("Funs") ? funs : product.get(mod + ".lean")));
        problems.addAll((List<String>) judge.invoke(reader, funs));
        return problems;
    }

    /** A change of the first `mutual ... end` group of a Funs text that the text of naming forbids; null when the text has no such group. */
    static String plant(String what, String funs) {
        List<String> ls = new ArrayList<>(List.of(funs.split("\n", -1)));
        int open = ls.indexOf("mutual"), close = open < 0 ? -1 : ls.subList(open, ls.size()).indexOf("end") + open;
        if (open < 0 || close < open) return null;
        List<Integer> starts = new ArrayList<>();
        for (int i = open + 1; i < close; i++) if (ls.get(i).startsWith("-- ")) starts.add(i);
        if (starts.size() < 2) return null;
        switch (what) {
            case "flat" -> { ls.remove(close); ls.remove(open); }   // the block written as separate definitions
            case "rooted" -> {   // a call inside the block named from the root
                for (int i = open; i < close; i++) {
                    java.util.regex.Matcher m = java.util.regex.Pattern.compile("← (?!_root_\\.)([A-Za-z])").matcher(ls.get(i));
                    if (m.find()) { ls.set(i, m.replaceFirst("← _root_.$1")); return String.join("\n", ls); }
                }
                return null;
            }
            case "order" -> {   // the first two members swapped
                List<String> a = new ArrayList<>(ls.subList(starts.get(0), starts.get(1) - 1)), b = new ArrayList<>(ls.subList(starts.get(1), starts.size() > 2 ? starts.get(2) - 1 : close));
                List<String> rest = new ArrayList<>(ls.subList(starts.size() > 2 ? starts.get(2) - 1 : close, ls.size()));
                List<String> head = new ArrayList<>(ls.subList(0, starts.get(0)));
                head.addAll(b); head.add(""); head.addAll(a); head.addAll(rest);
                ls = head;
            }
            case "fixpoint-first" -> { int i = starts.get(1) - 2; if (!ls.get(i).equals("partial_fixpoint")) return null; ls.remove(i); }
            case "fixpoint-last" -> { if (!ls.get(close - 1).equals("partial_fixpoint")) return null; ls.remove(close - 1); }
            case "stranger", "single-in" -> {   // the first definition outside every group moved into this one (with partial_fixpoint); single-in: one that is a block of its own
                boolean single = what.equals("single-in");
                int from = -1, to = -1, depth = 0;
                for (int i = 0; i < ls.size(); i++) {
                    if (ls.get(i).equals("mutual")) depth++;
                    else if (ls.get(i).equals("end")) depth--;
                    else if (depth == 0 && ls.get(i).startsWith("-- ") && i + 1 < ls.size() && ls.get(i + 1).startsWith("def ") && !ls.get(i).startsWith("-- Generated")) {
                        int j = i + 1; while (j < ls.size() && !ls.get(j).isEmpty() && !ls.get(j).equals("mutual")) j++;
                        if (ls.get(j - 1).equals("partial_fixpoint") != single) continue;
                        from = i; to = j; break;
                    }
                }
                if (from < 0) return null;
                List<String> moved = new ArrayList<>(ls.subList(from, to)); if (!single) moved.add("partial_fixpoint");
                List<String> res = new ArrayList<>();
                for (int i = 0; i < ls.size(); i++) {
                    if (i >= from && i <= to && to < ls.size() && (i < to || ls.get(to).isEmpty())) continue;
                    if (i == close) { res.add(""); res.addAll(moved); }
                    res.add(ls.get(i));
                }
                ls = res;
            }
            case "blank" -> ls.remove(starts.get(1) - 1);   // no blank line between the first two members
            case "member-out" -> {   // the last member moved after `end`
                int s0 = starts.get(starts.size() - 1);
                List<String> last = new ArrayList<>(ls.subList(s0, close));
                List<String> res = new ArrayList<>(ls.subList(0, s0 - 1));
                res.add("end"); res.add(""); res.addAll(last);
                res.addAll(ls.subList(close + 1, ls.size()));
                ls = res;
            }
            default -> throw new IllegalArgumentException(what);
        }
        return String.join("\n", ls);
    }

    /**
     * M6-T1c reviewer step (check 10): lifted documents of M6's forms (documents/M6*.ir.json, from documents/src/*.kt): E2's boundary uses of an
     * M(p) (docs/naming.md, "A maybe-null path at a boundary (M6, E2)") and M6-T3b's marker helpers ("Default-argument markers (M6)", "Which
     * methods"). For each document the product's five modules (in-process, as {@code objects}) against (a) review/M4-T4a's Reemit4 over the
     * checker's facts, in full, and (b) Reemit3 given the checker's manifest, in full when no record has a body of M3 or later and block by block
     * otherwise (as {@code goldens}). A document the validator refuses is counted invalid. A difference is saved under {@code out}. Prints one
     * line per document, then "m6 documents N, reemit4 same A, differ B, reemit3 same C, differ D, invalid I".
     */
    @SuppressWarnings("unchecked")
    static int m6(Path reserved, Path out, List<String> args) throws Exception {
        Reemit4 r4 = new Reemit4(reserved);
        Class<?> cls = Class.forName("Reemit3");
        Constructor<?> ctor = cls.getDeclaredConstructor(Path.class);
        ctor.setAccessible(true);
        Object r3 = ctor.newInstance(reserved);
        Method emit = cls.getMethod("emit", Map.class), judge = cls.getMethod("judgeMixed", String.class);
        int n = 0, same4 = 0, differ4 = 0, same3 = 0, differ3 = 0, invalid = 0;
        for (Path f : irFiles(args)) {
            n++;
            String name = f.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(f);
            if (!achates.ir.IrValidator.validate(bytes).isEmpty()) { invalid++; System.out.println("INVALID " + name + ": " + achates.ir.IrValidator.validate(bytes)); continue; }
            Map<String, String> product;
            try { product = LeanEmitter.emit(achates.ir.IrReader.read(bytes)).files(); }
            catch (Exception | Error e) { differ4++; differ3++; System.out.println("PRODUCT " + name + ": " + e); continue; }
            String json = new String(bytes, StandardCharsets.UTF_8);
            Map<String, Object> doc = Spec2.m(Spec2.Json.parse(json));
            CheckerFacts facts = new CheckerFacts(bytes, doc);
            Path d = out.resolve(name);
            String v4;
            try {
                Map<String, String> second = r4.emit(doc, facts);
                List<String> mods = new ArrayList<>();
                for (var e : second.entrySet()) if (!e.getValue().equals(product.get(e.getKey() + ".lean"))) mods.add(e.getKey());
                if (mods.isEmpty()) { same4++; v4 = "same"; }
                else {
                    differ4++; v4 = "DIFF " + mods;
                    Files.createDirectories(d);
                    for (String m : mods) { Files.writeString(d.resolve(m + ".product.lean"), product.get(m + ".lean")); Files.writeString(d.resolve(m + ".reemit4.lean"), second.get(m)); }
                }
            } catch (Exception | Error e) { differ4++; v4 = "EXC " + e; }
            String v3;
            try {
                cls.getMethod("setManifest", List.class).invoke(r3, Spec2.l(Spec2.m(Spec2.Json.parse(facts.manifestText())).get("methods")));
                Map<String, String> o3 = second(r3, emit, json);
                List<String> problems = new ArrayList<>();
                if (!m3Bodies(json).isEmpty()) {
                    problems.addAll(Reemit.judgeBlocks(o3, mod -> product.get(mod + ".lean")));
                    problems.addAll((List<String>) judge.invoke(r3, product.get("Funs.lean")));
                } else for (var e : o3.entrySet()) if (!e.getValue().equals(product.get(e.getKey() + ".lean"))) problems.add(e.getKey());
                if (problems.isEmpty()) { same3++; v3 = m3Bodies(json).isEmpty() ? "same" : "same (block by block)"; }
                else {
                    differ3++; v3 = "DIFF " + problems;
                    Files.createDirectories(d);
                    for (var e : o3.entrySet()) Files.writeString(d.resolve(e.getKey() + ".reemit3.lean"), e.getValue());
                    Files.writeString(d.resolve("Funs.product.lean"), product.get("Funs.lean"));
                }
            } catch (Exception | Error e) { Throwable t = e.getCause() != null ? e.getCause() : e; differ3++; v3 = "EXC " + t; }
            System.out.println(name + ": reemit4 " + v4 + "; reemit3 " + v3);
        }
        System.out.println("m6 documents " + n + ", reemit4 same " + same4 + ", differ " + differ4 + ", reemit3 same " + same3 + ", differ " + differ3 + ", invalid " + invalid);
        return differ4 == 0 && differ3 == 0 && invalid == 0 ? 0 : 1;
    }

    static int goldens4(Path root, Reemit4 r4) throws Exception {
        int ok = 0, bad = 0;
        List<Path> irs;
        try (Stream<Path> st = Files.walk(root.resolve("ir"))) { irs = st.filter(p -> p.toString().endsWith(".ir.json")).sorted().collect(Collectors.toList()); }
        List<String> stale = new ArrayList<>();
        documents(root, irs, stale);
        bad += stale.size();
        List<Path> picked = pick("goldens4", root.resolve("ir"), irs);
        System.out.println("goldens in full listed " + irs.size() + ", picked " + picked.size());
        for (Path ir : picked) {
            String rel = root.resolve("ir").relativize(ir).toString();
            rel = rel.substring(0, rel.length() - ".ir.json".length());
            Path lean = root.resolve("lean").resolve(rel);
            if (!Files.isDirectory(lean)) continue;
            byte[] bytes = Files.readAllBytes(ir);
            Map<String, String> out;
            try { Map<String, Object> doc = Spec2.m(Spec2.Json.parse(new String(bytes, StandardCharsets.UTF_8))); out = r4.emit(doc, new CheckerFacts(bytes, doc)); }
            catch (Exception | Error e) { System.out.println("EXC " + rel + ": " + e); bad++; continue; }
            String diff = null;
            for (var e : out.entrySet()) {
                Path g = lean.resolve(e.getKey() + ".lean");
                if (!Files.isRegularFile(g) || !Files.readString(g).equals(e.getValue())) { diff = e.getKey(); break; }
            }
            if (diff == null) ok++; else { bad++; System.out.println("DIFF " + rel + " " + diff); }
        }
        System.out.println("goldens in full same " + ok + ", different " + bad);
        return bad == 0 ? 0 : 1;
    }

    /**
     * M6-T4c reviewer step after the dry run (check 11): what the product writes for the closed class trees of the documents given, so that
     * check 11 (a) is not judged on documents without them: the inductives and their cases in each `Types.lean`. Prints "trees: documents
     * N, inductives I, cases C".
     */
    static int trees(List<String> args) throws Exception {
        int docs = 0, inductives = 0, cases = 0;
        for (Path f : irFiles(args)) {
            String types = LeanEmitter.emit(achates.ir.IrReader.read(Files.readAllBytes(f))).files().get("Types.lean");
            docs++;
            // M12-T4c: a node is `achates_node "<IR name>" N.«#T»` with one `("<variant>" _root_.V.«#T»)` binder per case
            for (String l : types.split("\n")) { if (l.startsWith("achates_node ")) inductives++; if (l.matches("  \\(\"(?:[^\"\\\\]|\\\\.)*\" _root_\\..*\\)")) cases++; }
        }
        System.out.println("trees: documents " + docs + ", inductives " + inductives + ", cases " + cases);
        return 0;
    }

    /**
     * M6-T4c reviewer step on F3's text (check 7 (e)): the example lines of docs/naming.md "Closed class trees" (each line of its `lean`
     * blocks that starts with `let `, `if ` or `.ok `: the injections, the tests as a value, a condition's operand and `.ok`'s argument, the
     * projections) are lines that the product and review/M4-T4a's Reemit4 (over the checker's facts) both write for the document given,
     * written by hand over the text's example tree `m6-tree` (documents/m6f/Example.ir.json: locals a, m, s, t and x, no source lines).
     * Prints each line missing, then "examples N, product writes P, reemit4 writes R". M6-T4e reviewer step on F1's text: the lines of
     * "Inline spelling" to "Projection" only, before "**Paths through boundary nodes.**" (whose lines {@link #paths} reads).
     */
    static int examples(Path reserved, Path ir, Path naming) throws Exception {
        List<String> want = new ArrayList<>();
        boolean in = false, lean = false;
        for (String l : Files.readAllLines(naming)) {
            if (l.startsWith("### ")) in = l.startsWith("### Closed class trees");
            else if (in && l.startsWith("**Paths through boundary nodes.**")) in = false;
            else if (in && l.startsWith("```")) lean = !lean && l.equals("```lean");
            else if (in && lean && (l.startsWith("let ") || l.startsWith("if ") || l.startsWith(".ok "))) want.add(l);
        }
        byte[] bytes = Files.readAllBytes(ir);
        Map<String, Object> doc = Spec2.m(Spec2.Json.parse(new String(bytes, StandardCharsets.UTF_8)));
        java.util.Set<String> product = new java.util.HashSet<>(), second = new java.util.HashSet<>();
        for (String l : LeanEmitter.emit(achates.ir.IrReader.read(bytes)).files().get("Funs.lean").split("\n")) product.add(l.strip());
        for (String l : new Reemit4(reserved).emit(doc, new CheckerFacts(bytes, doc)).get("Funs").split("\n")) second.add(l.strip());
        int p = 0, r = 0;
        for (String w : want) {
            if (product.contains(w)) p++; else System.out.println("PRODUCT LACKS " + w);
            if (second.contains(w)) r++; else System.out.println("REEMIT4 LACKS " + w);
        }
        System.out.println("examples " + want.size() + ", product writes " + p + ", reemit4 writes " + r);
        return p == want.size() && r == want.size() ? 0 : 1;
    }

    /**
     * M6-T4e reviewer step on F1's text (check 7 (i)): the lines of docs/naming.md's `lean` blocks from "**Paths through boundary nodes.**"
     * to the end of "Closed class trees" (the sum-path reads and reconstructions, the array helper declarations, the boundary injections,
     * the lines after a call) are lines that the product and review/M4-T4a's Reemit4 (over the checker's facts) write for the documents
     * given (documents/m6n's Example documents, by hand over the text's two example trees, no source lines). The text gives each example's
     * numbers from a start of its own ("starting with free `view1`", "next", "each considered from free `view1`", "whose argument read has
     * used `view1` through `view3`"), so a written line is read with its `view` numbers moved by one constant: a whole line to the
     * example's smallest number, a line holding a helper declaration (an example line `let viewN : …`, "within" its expression) to a
     * smallest number of 1, the declaration then a part of it; the order and the gaps of the numbers are compared as written. The three
     * injection lines, whose operand the text writes `a` ("With `a : Option A.«#T»` going into S"), are read with the written operand, a
     * root's variable `«#P<k>»` (the reference of a parameter `a`), as `a`. A block of lines that the product writes one after the other
     * with one move of the numbers (the lines after a call: "writes these lines next") must be written so by Reemit4 too, else its lines
     * count as not written. Prints each line missing, then "path examples N, product writes P, reemit4 writes R".
     */
    static int paths(Path reserved, Path naming, List<String> irs) throws Exception {
        List<String> want = new ArrayList<>();
        List<List<String>> blocks = new ArrayList<>();
        boolean in = false, lean = false;
        for (String l : Files.readAllLines(naming)) {
            if (l.startsWith("### ")) in = false;
            else if (l.startsWith("**Paths through boundary nodes.**")) in = true;
            else if (in && l.startsWith("```")) { lean = !lean && l.equals("```lean"); if (lean) blocks.add(new ArrayList<>()); }
            else if (in && lean && !l.isBlank()) { want.add(l); blocks.get(blocks.size() - 1).add(l); }
        }
        List<String> product = new ArrayList<>(), second = new ArrayList<>();
        Reemit4 r4 = new Reemit4(reserved);
        for (Path f : irFiles(irs)) {
            byte[] bytes = Files.readAllBytes(f);
            Map<String, Object> doc = Spec2.m(Spec2.Json.parse(new String(bytes, StandardCharsets.UTF_8)));
            for (String l : LeanEmitter.emit(achates.ir.IrReader.read(bytes)).files().get("Funs.lean").split("\n")) product.add(l.strip());
            for (String l : r4.emit(doc, new CheckerFacts(bytes, doc)).get("Funs").split("\n")) second.add(l.strip());
        }
        int p = 0, r = 0;
        java.util.Set<String> notRun = new java.util.HashSet<>();
        for (List<String> b : blocks) if (b.size() > 1 && run(product, b) && !run(second, b)) { notRun.addAll(b); System.out.println("REEMIT4 WRITES NO RUN OF " + b.get(0)); }
        for (String w : want) {
            if (writes(product, w)) p++; else System.out.println("PRODUCT LACKS " + w);
            if (writes(second, w) && !notRun.contains(w)) r++; else System.out.println("REEMIT4 LACKS " + w);
        }
        System.out.println("path examples " + want.size() + ", product writes " + p + ", reemit4 writes " + r);
        return p == want.size() && r == want.size() && !want.isEmpty() ? 0 : 1;
    }
    static final java.util.regex.Pattern VIEW = java.util.regex.Pattern.compile("\\bview([0-9]+)\\b");
    static int minView(String l) { int m = Integer.MAX_VALUE; java.util.regex.Matcher x = VIEW.matcher(l); while (x.find()) m = Math.min(m, Integer.parseInt(x.group(1))); return m; }
    static String shifted(String l, int by) { return VIEW.matcher(l).replaceAll(m -> "view" + (Integer.parseInt(m.group(1)) + by)); }
    /** The block's lines one after the other, the numbers of all moved by one constant (each line's own when it has none). */
    static boolean run(List<String> lines, List<String> b) {
        for (int i = 0; i + b.size() <= lines.size(); i++) {
            Integer by = null;
            boolean ok = true;
            for (int j = 0; ok && j < b.size(); j++) {
                String l = lines.get(i + j), w = b.get(j);
                int wm = minView(w), lm = minView(l);
                if (wm == Integer.MAX_VALUE) { ok = l.equals(w) || l.replaceAll("match «#[PA][0-9]+» with", "match a with").equals(w); continue; }
                if (lm == Integer.MAX_VALUE) { ok = false; continue; }
                if (by == null) by = wm - lm;
                ok = shifted(l, by).equals(w);
            }
            if (ok) return true;
        }
        return false;
    }
    static boolean writes(List<String> lines, String w) {
        int wm = minView(w);
        boolean decl = w.matches("let view[0-9]+ : .*");
        for (String l : lines) {
            if (wm == Integer.MAX_VALUE) { if (l.equals(w) || l.replaceAll("match «#[PA][0-9]+» with", "match a with").equals(w)) return true; continue; }
            int lm = minView(l);
            if (lm == Integer.MAX_VALUE) continue;
            if (decl ? shifted(l, 1 - lm).contains(w) : shifted(l, wm - lm).equals(w)) return true;
        }
        return false;
    }

    static List<Path> irFiles(List<String> args) throws Exception {
        List<Path> files = new ArrayList<>();
        for (String x : args) {
            Path p = Path.of(x);
            if (Files.isDirectory(p)) try (Stream<Path> st = Files.list(p)) { st.filter(f -> f.toString().endsWith(".ir.json")).sorted().forEach(files::add); }
            else files.add(p);
        }
        return files;
    }

    static int objects(Reemit4 r4, Path out, List<String> args) throws Exception {
        int same = 0, differ = 0, invalid = 0, refused = 0;
        List<String> refusedNames = new ArrayList<>();
        for (Path f : irFiles(args)) {
            String name = f.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(f);
            if (!achates.ir.IrValidator.validate(bytes).isEmpty()) { invalid++; continue; }
            Map<String, String> product;
            try { product = LeanEmitter.emit(achates.ir.IrReader.read(bytes)).files(); }
            catch (Exception | Error e) { refused++; refusedNames.add(name); continue; }
            Map<String, String> second;
            try { Map<String, Object> doc = Spec2.m(Spec2.Json.parse(new String(bytes, StandardCharsets.UTF_8))); second = r4.emit(doc, new CheckerFacts(bytes, doc)); }
            catch (Exception | Error e) { differ++; System.out.println("EXC " + name + ": " + e); continue; }
            List<String> mods = new ArrayList<>();
            for (var e : second.entrySet()) if (!e.getValue().equals(product.get(e.getKey() + ".lean"))) mods.add(e.getKey());
            if (mods.isEmpty()) { same++; continue; }
            differ++;
            System.out.println("DIFF " + name + " " + mods);
            Path d = out.resolve(name);
            Files.createDirectories(d);
            Files.write(d.resolve("ir.json"), bytes);
            for (String m : mods) { Files.writeString(d.resolve(m + ".product.lean"), product.get(m + ".lean")); Files.writeString(d.resolve(m + ".second.lean"), second.get(m)); }
        }
        if (!refusedNames.isEmpty()) System.out.println("product refused: " + String.join(" ", refusedNames));
        System.out.println("objects same " + same + ", differ " + differ + ", invalid " + invalid + ", product refused " + refused);
        return differ == 0 ? 0 : 1;
    }

    static int pins(Reemit4 r4, Path set) throws Exception {
        int same = 0, differ = 0;
        List<String> leaf = new ArrayList<>();
        for (Path f : irFiles(List.of(set.resolve("documents").toString()))) {
            String name = f.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(f);
            Map<String, String> product;
            try { product = LeanEmitter.emit(achates.ir.IrReader.read(bytes)).files(); }
            catch (Exception | Error e) { differ++; System.out.println("PRODUCT " + name + ": " + e); continue; }
            Map<String, Object> doc = Spec2.m(Spec2.Json.parse(new String(bytes, StandardCharsets.UTF_8)));
            CheckerFacts facts = new CheckerFacts(bytes, doc);
            boolean leafOpen = false;
            for (var r : Reemit.records(doc).entrySet()) if (isLeaf(doc, r.getKey()) && facts.typeClass(r.getKey()).equals("open")) leafOpen = true;
            Map<String, String> want = new java.util.LinkedHashMap<>();
            if (leafOpen) { leaf.add(name); want = r4.emit(doc, facts); }
            else for (String m : List.of("Types", "Consts", "Funs", "Bridge", "Main")) want.put(m, Files.readString(set.resolve("expected").resolve(name).resolve(m + ".lean")));
            List<String> mods = new ArrayList<>();
            for (var e : want.entrySet()) if (!e.getValue().equals(product.get(e.getKey() + ".lean"))) mods.add(e.getKey());
            if (mods.isEmpty()) same++;
            else {
                differ++;
                System.out.println("DIFF " + name + " " + mods + (leafOpen ? " (against Reemit4 over the checker's facts)" : " (against expected/" + name + ")"));
                for (String m : mods) {
                    String[] w = want.get(m).split("\n", -1), p = product.get(m + ".lean").split("\n", -1);
                    for (int i = 0, shown = 0; i < Math.max(w.length, p.length) && shown < 4; i++) {
                        String x = i < w.length ? w[i] : "<end>", y = i < p.length ? p[i] : "<end>";
                        if (!x.equals(y)) { System.out.println("   " + m + ":" + (i + 1) + " pin     " + x); System.out.println("   " + m + ":" + (i + 1) + " product " + y); shown++; }
                    }
                }
            }
        }
        if (!leaf.isEmpty()) System.out.println("until M4-T16d (a leaf class the checker takes as open): " + String.join(" ", leaf));
        System.out.println("pins same " + same + ", differ " + differ + ", until M4-T16d " + leaf.size());
        return differ == 0 ? 0 : 1;
    }

    /** docs/ownership.md section 3: a leaf class is of kind `class`, its super `java.lang.Object`, the super of no record of the document. */
    static boolean isLeaf(Map<String, Object> doc, String cls) {
        Map<String, Map<String, Object>> recs = Reemit.records(doc);
        Map<String, Object> r = recs.get(cls);
        if (!"class".equals(r.get("kind")) || !"java.lang.Object".equals(r.get("super"))) return false;
        for (Map<String, Object> o : recs.values()) if (cls.equals(o.get("super"))) return false;
        return true;
    }

    /** Every directory under the root that holds `ir.json` and `lean/`: the second emitter's modules against the package `achates lean` wrote. */
    static int dirs(Path root, Object second, Method emit) throws Exception {
        int ok = 0, bad = 0;
        List<Path> ds;
        try (Stream<Path> st = Files.list(root)) { ds = st.filter(p -> Files.isRegularFile(p.resolve("ir.json")) && Files.isDirectory(p.resolve("lean"))).sorted().collect(Collectors.toList()); }
        for (Path d : ds) {
            Map<String, String> out;
            try { out = second(second, emit, Files.readString(d.resolve("ir.json"))); }
            catch (Exception e) { Throwable t = e.getCause() != null ? e.getCause() : e; System.out.println("EXC " + d.getFileName() + ": " + t); bad++; continue; }
            boolean same = true;
            for (var e : out.entrySet()) {
                Path g = d.resolve("lean").resolve(e.getKey() + ".lean");
                if (!Files.isRegularFile(g) || !Files.readString(g).equals(e.getValue())) { same = false; System.out.println("DIFF " + d.getFileName() + " " + e.getKey()); Files.writeString(d.resolve(e.getKey() + ".second.lean"), e.getValue()); }
            }
            if (same) ok++; else bad++;
        }
        System.out.println("packages same " + ok + ", different " + bad);
        if (System.getProperty("trace") != null && second instanceof Reemit3) System.out.print(Reemit3.trace());
        return bad == 0 ? 0 : 1;
    }

    static int random(long from, long to, int methods, Object second, Method emit, Path out) throws Exception {
        Class<?> rf = Class.forName("achates.emit.RandomFlow");
        Constructor<?> c = rf.getDeclaredConstructor(long.class);
        c.setAccessible(true);
        Method doc = rf.getDeclaredMethod("document", int.class, boolean.class);
        doc.setAccessible(true);
        int same = 0, differ = 0, refused = 0;
        for (long seed = from; seed < to; seed++) {
            for (boolean tricky : new boolean[] {false, true}) {
                Ir.Document d = (Ir.Document) doc.invoke(c.newInstance(seed), methods, tricky);
                String json = new String(IrWriter.write(d), StandardCharsets.UTF_8);
                Emitted e;
                try {
                    e = LeanEmitter.emit(d);
                } catch (Exception x) {
                    refused++;
                    System.out.println("the product refuses seed " + seed + " tricky=" + tricky + ": " + x.getMessage());
                    continue;
                }
                Map<String, String> other;
                try {
                    other = second(second, emit, json);
                } catch (Exception x) {
                    Throwable t = x.getCause() != null ? x.getCause() : x;
                    System.out.println("the second emitter fails on seed " + seed + " tricky=" + tricky + ": " + t);
                    differ++;
                    save(out, seed, tricky, json, e.files(), null);
                    continue;
                }
                boolean ok = true;
                for (var f : other.entrySet()) if (!f.getValue().equals(e.files().get(f.getKey() + ".lean"))) ok = false;
                if (ok) same++;
                else { differ++; System.out.println("DIFFER seed " + seed + " tricky=" + tricky); save(out, seed, tricky, json, e.files(), other); }
            }
        }
        System.out.println("same " + same + ", differ " + differ + ", product refused " + refused);
        if (System.getProperty("trace") != null && second instanceof Reemit3) System.out.print(Reemit3.trace());
        return differ == 0 ? 0 : 1;
    }

    static void save(Path out, long seed, boolean tricky, String json, Map<String, String> product, Map<String, String> second) throws Exception {
        Path d = out.resolve(seed + (tricky ? "t" : "p"));
        Files.createDirectories(d);
        Files.writeString(d.resolve("ir.json"), json);
        Files.writeString(d.resolve("Funs.product.lean"), product.get("Funs.lean"));
        if (second != null) Files.writeString(d.resolve("Funs.second.lean"), second.get("Funs"));
    }
}
