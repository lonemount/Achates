package achates.cli;

import achates.emit.EmitException;
import achates.emit.LeanEmitter;
import achates.fixture.Fixture;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.own.OwnChecker;
import achates.own.OwnException;
import achates.verify.CacheKey;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * The Lake packages that the build of generated code and the differential run build (M2-T9, {@code docs/notes/gate-budget.md}).
 * The golden Lean stays one package for each fixture and compiler ({@link GoldenIr#packageDir}); what is built is a <em>pack</em>:
 * the fixtures of one compiler and one directory of {@code tests/fixtures}, at most {@link #CHUNK} of them, whose classes are
 * disjoint, emitted as one document and so built by one {@code lake build} and linked into one {@code main}. A cold package
 * costs mostly what it costs for any size (Lake, the import of {@code AchatesExec} by each of four modules, the C compile of
 * each module, the link), so sixteen fixtures to a package cost little more than three singles.
 *
 * <p>A pack must be the golden text: the emitter writes each method on its own, so every block (a definition with its comment)
 * of each member's golden module must be in the pack's module word for word, and every registry entry of the member's {@code
 * Main}. A pack that fails the check, or that the emitter refuses (two functions whose names meet), is not used: its members
 * are built as the packages of the goldens, one each. That is an extra cost and never a different model.
 */
final class PackagePlan {
    private PackagePlan() {}

    /** The most fixtures in one pack. A pack's modules are elaborated and compiled in one piece, which is linear in its size. */
    static final int CHUNK = 16;

    /** One fixture of a compiler: its key in {@link GoldenIr.Extraction#lean} and its golden modules, by file name. */
    record Member(Fixture fixture, String compiler, String dirKey, Map<String, String> modules, Ir.Document document) {}

    /** A package: the directory under the output directory, the members it holds and its modules (a member's own when it is alone). */
    record Pack(String dir, List<Member> members, Map<String, String> modules) {}

    /** The members of {@code found}, one for each package of the golden Lean, in extraction order. */
    static List<Member> members(GoldenIr.Extraction found) {
        Map<String, Map<String, String>> byDir = new LinkedHashMap<>();
        Map<String, Fixture> owner = new LinkedHashMap<>();
        for (Map.Entry<String, byte[]> e : found.lean().entrySet()) {
            int cut = e.getKey().lastIndexOf('/');
            String dir = e.getKey().substring(0, cut);
            byDir.computeIfAbsent(dir, k -> new LinkedHashMap<>()).put(e.getKey().substring(cut + 1), new String(e.getValue(), StandardCharsets.UTF_8));
            owner.put(dir, found.leanOwners().get(e.getKey()));
        }
        List<Member> out = new ArrayList<>();
        for (Map.Entry<String, Map<String, String>> d : byDir.entrySet()) {
            Fixture f = owner.get(d.getKey());
            String compiler = d.getKey().substring(0, d.getKey().indexOf('/'));
            out.add(new Member(f, compiler, d.getKey(), d.getValue(), found.parsed().get(GoldenIr.relative(compiler, f))));
        }
        return out;
    }

    /** The packs for {@code found}: see the class comment. Deterministic: the same extraction gives the same packs, with the same names. */
    static List<Pack> plan(GoldenIr.Extraction found) {
        return plan(found, Rewrites.NONE);
    }

    /** As above; {@code rewrites} is what the modules of {@code found} went through, so that a pack is written the same way (the mutation harness, M2-T11). */
    static List<Pack> plan(GoldenIr.Extraction found, Rewrites rewrites) {
        // group: a compiler and a directory of the fixtures; within it, in order, a pack takes the next member unless it is full or the classes meet
        Map<String, List<Member>> groups = new LinkedHashMap<>();
        for (Member m : members(found)) {
            int slash = m.fixture().stem().lastIndexOf('/');
            groups.computeIfAbsent(m.compiler() + "/" + (slash < 0 ? "" : m.fixture().stem().substring(0, slash)), k -> new ArrayList<>()).add(m);
        }
        List<List<Member>> runs = new ArrayList<>();
        for (List<Member> group : groups.values()) {
            List<Member> open = new ArrayList<>();
            Set<String> classes = new LinkedHashSet<>();
            for (Member m : group) {
                Set<String> mine = classesOf(m.document());
                if (!open.isEmpty() && (open.size() >= CHUNK || !disjoint(classes, mine))) {
                    runs.add(open);
                    open = new ArrayList<>();
                    classes = new LinkedHashSet<>();
                }
                open.add(m);
                classes.addAll(mine);
            }
            if (!open.isEmpty()) {
                runs.add(open);
            }
        }
        // the runs are known before any is emitted, and each one's emission is independent: they go side by side, and what was emitted before is read back
        ExtractionMemo memo = rewrites.active() ? null : found.memo();
        List<Pack> packs = new ArrayList<>();
        for (List<Pack> sealed : Parallel.map(runs, run -> seal(run, rewrites, memo, found))) {
            packs.addAll(sealed);
        }
        return packs;
    }

    private static boolean disjoint(Set<String> a, Set<String> b) {
        for (String x : b) {
            if (a.contains(x)) {
                return false;
            }
        }
        return true;
    }

    private static Set<String> classesOf(Ir.Document doc) {
        Set<String> classes = new LinkedHashSet<>();
        for (Ir.Method m : doc.methods()) {
            classes.add(m.id().substring(0, m.id().indexOf('#')));
        }
        return classes;
    }

    /** The packs of one run of members: one pack, or the members one each when the pack is not the golden text. */
    private static List<Pack> seal(List<Member> run, Rewrites rewrites, ExtractionMemo memo, GoldenIr.Extraction found) {
        if (run.size() == 1) {
            return List.of(single(run.get(0)));
        }
        Map<String, String> merged = memo == null ? mergedModules(run, rewrites) : keptMerge(run, memo, found);
        if (merged != null) {
            return List.of(new Pack(run.get(0).compiler() + "/" + directory(run.get(0)) + "_pack-" + simpleName(run.get(0)), List.copyOf(run), merged));
        }
        List<Pack> singles = new ArrayList<>();
        for (Member m : run) {
            singles.add(single(m));
        }
        return singles;
    }

    private static Pack single(Member m) {
        return new Pack(m.dirKey(), List.of(m), m.modules());
    }

    private static String directory(Member m) {
        String stem = m.fixture().stem();
        int slash = stem.lastIndexOf('/');
        return slash < 0 ? "" : stem.substring(0, slash + 1);
    }

    private static String simpleName(Member m) {
        String stem = m.fixture().stem();
        return stem.substring(stem.lastIndexOf('/') + 1);
    }

    private static final String MERGED = "merged/";
    private static final String UNMERGEABLE = "unmergeable";

    /**
     * {@link #mergedModules} read from {@code memo}, or made and kept. It is a function of the members' documents (their modules are the emitter's text of them) and of
     * the code that emits, checks and compares, which is what the key of the memo holds.
     */
    private static Map<String, String> keptMerge(List<Member> run, ExtractionMemo memo, GoldenIr.Extraction found) {
        List<String> documents = new ArrayList<>();
        for (Member m : run) {
            documents.add(ExtractionMemo.sha256Hex(found.documents().get(GoldenIr.relative(m.compiler(), m.fixture()))));
        }
        CacheKey key = memo.packKey(documents);
        Optional<Map<String, byte[]>> kept = memo.read(key);
        if (kept.isPresent() && kept.get().containsKey(UNMERGEABLE)) {
            return null;
        }
        if (kept.isPresent() && !kept.get().isEmpty()) {
            Map<String, String> merged = new LinkedHashMap<>();
            kept.get().forEach((name, text) -> merged.put(name.substring(MERGED.length()), new String(text, StandardCharsets.UTF_8)));
            return merged;
        }
        Map<String, String> merged = mergedModules(run, Rewrites.NONE);
        Map<String, byte[]> parts = new LinkedHashMap<>();
        if (merged == null) {
            parts.put(UNMERGEABLE, new byte[0]);
        } else {
            merged.forEach((name, text) -> parts.put(MERGED + name, text.getBytes(StandardCharsets.UTF_8)));
        }
        memo.write(key, parts);
        return merged;
    }

    /** The modules of the emission of the members' documents together, or {@code null} when that is not what each member's golden says. */
    static Map<String, String> mergedModules(List<Member> run) {
        return mergedModules(run, Rewrites.NONE);
    }

    /** The merged document, retaining all components; null when members disagree about a class or constant. */
    static Ir.Document mergedDocument(List<Member> run) {
        return DocumentDerivation.merge(run.stream().map(Member::document).toList());
    }

    static Map<String, String> mergedModules(List<Member> run, Rewrites rewrites) {
        Ir.Document doc = mergedDocument(run);
        if (doc == null) {
            return null;
        }
        Map<String, String> merged;
        try {
            // the checker runs on the pack's document too: a pack it writes no manifest for is not one (its members stay apart)
            OwnChecker.check(doc);
            merged = rewrites.leanUncounted(LeanEmitter.emit(doc).files());
        } catch (EmitException | OwnException | IrException | RuntimeException e) {
            NodeFailures.rethrow(e);
            PipelineFailures.root(e);
            PipelineFailures.rethrowInternal(e);
            return null;
        }
        for (Member m : run) {
            if (!sameText(m.modules(), merged)) {
                return null;
            }
        }
        return merged;
    }

    /** True when every block of each module of {@code own} is in the module of {@code merged}, and every registry entry of {@code Main}. */
    static boolean sameText(Map<String, String> own, Map<String, String> merged) {
        if (!own.keySet().equals(merged.keySet())) {
            return false;
        }
        for (Map.Entry<String, String> e : own.entrySet()) {
            String other = merged.get(e.getKey());
            if (e.getKey().equals("Main.lean")) {
                for (String line : e.getValue().split("\n", -1)) {
                    if (line.equals("  []")) {
                        continue;   // a member with no entries: the registry of the pack is not empty, or is also written so
                    }
                    boolean entry = line.startsWith("  [ (") || line.startsWith("  , (");
                    boolean present = entry
                            ? other.contains("\n  [ " + line.substring(4) + "\n") || other.contains("\n  , " + line.substring(4) + "\n")
                            : other.contains(line);
                    if (!present) {
                        return false;
                    }
                }
                continue;
            }
            if (e.getKey().equals(IR_MODULE)) {
                if (!sameIr(e.getValue(), other)) {
                    return false;
                }
                continue;
            }
            for (String block : e.getValue().split("\n\n", -1)) {
                if (!other.contains(block) && !(commentsOnly(block) && containsLines(other, block))) {
                    return false;
                }
            }
        }
        return true;
    }

    private static final String IR_MODULE = "Ir.lean";
    private static final String METHOD_HEAD = "def «#method";
    private static final String DOC_HEAD = "def doc : ";
    private static final String DIGEST_HEAD = "def sha256 : ";

    /**
     * The rule for {@code Ir.lean}, the term of the document: it is the rule for the other modules (every block of the member's module is in the pack's,
     * word for word) except for the three things in it that are a position or a total of the document. Each method is a block of its own, numbered by its
     * place in the document: the member's record (the text after the name {@code «#method<n>»}) must be the record of some method block of the pack. The
     * {@code doc} block lists the methods by those numbers and holds the document's classes and constants on a line each: the member's classes and
     * constants must each be an element of the pack's list, one by one. The {@code sha256} block is the digest of the document, the pack's own: the pack has
     * one. Every other block (the import, the header, the namespace) is in the pack's text as it is. A member whose module has a block of another shape is
     * not in the pack.
     */
    static boolean sameIr(String own, String merged) {
        Set<String> records = new java.util.HashSet<>();
        for (String block : merged.split("\n\n", -1)) {
            if (block.startsWith(METHOD_HEAD)) {
                records.add(methodRecord(block));
            }
        }
        for (String block : own.split("\n\n", -1)) {
            if (block.startsWith(METHOD_HEAD)) {
                if (!records.contains(methodRecord(block))) {
                    return false;
                }
            } else if (block.startsWith(DOC_HEAD)) {
                if (!sameDoc(block, merged)) {
                    return false;
                }
            } else if (block.startsWith(DIGEST_HEAD)) {
                if (!merged.contains("\n" + DIGEST_HEAD)) {
                    return false;
                }
            } else if (!merged.contains(block)) {
                return false;
            }
        }
        return true;
    }

    /** The record of a method block, without its numbered name: the block's line after the first. */
    private static String methodRecord(String block) {
        int cut = block.indexOf('\n');
        return cut < 0 ? block : block.substring(cut + 1);
    }

    /** The {@code doc} block of a member in the pack's: the same five lines in shape, and the elements of the member's classes and constants are in the pack's. */
    private static boolean sameDoc(String own, String merged) {
        int start = merged.indexOf("\n" + DOC_HEAD);
        if (start < 0) {
            return false;
        }
        int end = merged.indexOf("\n}", start);
        List<String> pack = (end < 0 ? merged.substring(start + 1) : merged.substring(start + 1, end + 2)).lines().toList();
        List<String> mine = own.lines().toList();
        if (mine.size() != 5 || pack.size() != 5 || !mine.get(0).equals(pack.get(0)) || !mine.get(4).equals("}") || !pack.get(4).equals("}")
                || !mine.get(1).startsWith("  methods := [") || !pack.get(1).startsWith("  methods := [")) {
            return false;
        }
        for (int line = 2; line <= 3; line++) {
            String field = line == 2 ? "  classes := " : "  constants := ";
            if (!mine.get(line).startsWith(field) || !pack.get(line).startsWith(field)
                    || !elements(pack.get(line).substring(field.length())).containsAll(elements(mine.get(line).substring(field.length())))) {
                return false;
            }
        }
        return true;
    }

    /**
     * The elements of a Lean list literal {@code [x, y, z]} written on one line, each as its text: the pieces between the commas that are at the top
     * level of the brackets, outside every string. An unbalanced text gives a single element that is the text itself, which no pack has.
     */
    static List<String> elements(String list) {
        List<String> out = new ArrayList<>();
        if (!list.startsWith("[") || !list.endsWith("]")) {
            return List.of(list);
        }
        int depth = 0;
        int from = 1;
        boolean quoted = false;
        for (int i = 1; i < list.length() - 1; i++) {
            char c = list.charAt(i);
            if (quoted) {
                if (c == '\\') {
                    i++;
                } else if (c == '"') {
                    quoted = false;
                }
            } else if (c == '"') {
                quoted = true;
            } else if (c == '(' || c == '[' || c == '{') {
                depth++;
            } else if (c == ')' || c == ']' || c == '}') {
                if (--depth < 0) {
                    return List.of(list);
                }
            } else if (c == ',' && depth == 0) {
                out.add(list.substring(from, i).strip());
                from = i + 1;
            }
        }
        if (quoted || depth != 0) {
            return List.of(list);
        }
        String last = list.substring(from, list.length() - 1).strip();
        if (!last.isEmpty() || !out.isEmpty()) {
            out.add(last);
        }
        return out;
    }

    /** A block that is only comment lines: the list of the refused methods in the header of Funs is the document's, so it grows with the pack. */
    private static boolean commentsOnly(String block) {
        return block.lines().allMatch(l -> l.startsWith("--") || l.startsWith("import "));
    }

    private static boolean containsLines(String text, String block) {
        return block.lines().allMatch(l -> text.contains("\n" + l + "\n") || text.startsWith(l + "\n"));
    }

    /** The order of the ids in a document: by the bytes of their UTF-8 (docs/ir-spec.md section 2.1). */
    static int compareUtf8(String a, String b) {
        return Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
    }
}
