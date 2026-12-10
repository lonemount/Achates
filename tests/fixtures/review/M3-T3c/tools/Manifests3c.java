package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;

/**
 * REVIEW M3-T3c (reviewer; not product code): every manifest golden written again from its IR golden and the text alone.
 *
 * <p>The judge reads an IR document with the kit's JSON reader ({@code docs/notes/ir-spec-check-m3}), judges each method with the
 * prototype checker of {@code docs/notes/ownership-v1} ({@link OwnCheck#checkDocument}: the rules of sections 4 to 6 and the closure
 * over the callees of section 8), computes every other member of section 8 from the IR itself (reads and writes from the prototype's
 * indices, {@code returns}, {@code assumes}, {@code externals}, {@code callees} by the bytes of the ids, {@code hazards} from every
 * statement) and the {@code lean} name from the Lean golden's own text ({@code -- <id> (<compiler>)} followed by {@code def <name>}:
 * section 8 says the member is the name the emitter writes) and from the plain-name rule of {@code docs/naming.md} where the id is
 * plain, copies the reasons of a refused method as they are, writes the document in the form of section 8 with the SHA-256 of the IR
 * file's bytes, and compares the bytes with the committed manifest. The product's checker, emitter and CLI are not on the class path.
 *
 * <pre>
 *   Manifests3c &lt;ir dir&gt; &lt;manifest dir&gt; &lt;lean dir&gt; [--partial]
 * </pre>
 * walks {@code <manifest dir>/<compiler>/<stem>.manifest.json}; the document is {@code <ir dir>/<compiler>/<stem>.ir.json} and the
 * Lean text {@code <lean dir>/<compiler>/<stem>/Funs.lean}. Without {@code --partial} an IR document without a manifest fails too.
 * Since M6-G4 (docs/fixture-format.md section 15): a document fixture's records are under the unit kind {@code document}
 * ({@code <stem>} = {@code document/...}); it has no Lean golden (a directory at its Lean path is stale and fails), so the {@code lean}
 * member of an accepted entry is the name docs/naming.md's plain-name rule gives, and an entry that rule does not name fails.
 * Prints one {@code ok}/{@code FAIL} line per document and a summary; exit 1 on any failure.
 *
 * <p>C2-T1x reviewer step: the mutual-block bound of docs/ownership.md section 7 ({@code FIXPOINT_BLOCK}; decisions "C2-T1v", item 2,
 * "C2-T1y", "C2-T1z" and "C2-T1za"). The measures are of the functions "as the emitter writes them", so the judge counts the emitter's
 * text ({@link #blocksOf}, written from the paragraph; no count of the checker is read): every {@code mutual} command of the Lean golden,
 * and, for a manifest that carries the code, of the writer's text {@code -Dwriter=<dir>} holds at {@code <dir>/<stem>/Funs.lean} (the
 * model of the same document with the refusal left out, which run.sh makes: a refused block is written nowhere else). A method with a
 * function in a block above the bound is REJECTED with the code and the block's counts, S* is computed again without it, and its
 * callers leave by the prototype's own rule (UNKNOWN_EXTERNAL). A manifest with the code and no writer's text fails.
 */
public final class Manifests3c {
    static int fails = 0;

    public static void main(String[] args) throws IOException {
        if (args.length < 3) {
            System.err.println("usage: Manifests3c <ir dir> <manifest dir> <lean dir> [--partial]");
            System.exit(2);
        }
        Path irDir = Path.of(args[0]), mDir = Path.of(args[1]), leanDir = Path.of(args[2]);
        boolean partial = args.length > 3 && args[3].equals("--partial");
        List<Path> manifests;
        try (Stream<Path> s = Files.walk(mDir)) {
            manifests = s.filter(p -> p.toString().endsWith(".manifest.json")).sorted().toList();
        }
        if (PICK >= 0 && !partial) {
            int listed = manifests.size();
            manifests = pick(mDir, manifests);
            System.out.println("manifests listed " + listed + ", picked " + manifests.size() + " by the gate's rule");
        }
        int docs = 0, entries = 0, accepted = 0, rejected = 0, docsWithoutManifest = 0, m4 = 0, m6 = 0, blocks = 0, above = 0, refused = 0, writers = 0;
        for (Path mf : manifests) {
            String rel = mDir.relativize(mf).toString().replace('\\', '/');
            String stem = rel.substring(0, rel.length() - ".manifest.json".length());
            Path ir = irDir.resolve(stem + ".ir.json");
            Path funs = leanDir.resolve(stem).resolve("Funs.lean");
            Path wfuns = WRITER == null ? null : Path.of(WRITER).resolve(stem).resolve("Funs.lean");
            if (!Files.isRegularFile(ir)) {
                fail(rel, List.of("no IR document " + ir));
                continue;
            }
            List<String> problems = new ArrayList<>();
            Counts c = new Counts();
            boolean document = stem.startsWith("document/");   // section 15's records: expected/<kind>/document/<stem>
            if (document && Files.exists(leanDir.resolve(stem))) {
                problems.add("a Lean golden " + leanDir.resolve(stem) + " for a document fixture (fixture-format.md section 15: none; a file at its path is stale)");
            }
            try {
                problems.addAll(judge(Files.readAllBytes(ir), Files.readAllBytes(mf), Files.isRegularFile(funs) ? Files.readString(funs, StandardCharsets.UTF_8) : null, c, document,
                        wfuns != null && Files.isRegularFile(wfuns) ? Files.readString(wfuns, StandardCharsets.UTF_8) : null));
            } catch (RuntimeException e) {
                problems.add("the judge failed: " + e);
            }
            docs++;
            entries += c.entries;
            accepted += c.accepted;
            rejected += c.rejected;
            m4 += c.m4;
            m6 += c.m6;
            blocks += c.blocks;
            above += c.above;
            refused += c.refused;
            writers += c.writers;
            if (problems.isEmpty()) {
                System.out.println("ok   " + stem + " (" + c.entries + " entries, " + c.accepted + " accepted)");
            } else {
                fail(stem, problems);
            }
        }
        if (!partial) {
            try (Stream<Path> s = Files.walk(irDir)) {
                for (Path ir : s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList()) {
                    String rel = irDir.relativize(ir).toString().replace('\\', '/');
                    String stem = rel.substring(0, rel.length() - ".ir.json".length());
                    if (!Files.isRegularFile(mDir.resolve(stem + ".manifest.json"))) {
                        docsWithoutManifest++;
                        fail(stem, List.of("an IR document with no manifest golden"));
                    }
                }
            }
        }
        // C2-T1x reviewer step: its own line, before the summary (run.sh reads the summary as the last line)
        System.out.println("blocks: " + blocks + " mutual commands counted (docs/ownership.md section 7), " + above + " above the bound in " + writers
                + " writer's texts, " + refused + " entries REJECTED with FIXPOINT_BLOCK by the count");
        System.out.println(docs + " documents, " + entries + " entries (" + accepted + " accepted, " + rejected + " rejected; " + m4 + " of M4 taken as they stand, "
                + "the M4 readers', M4-T2a reviewer step; " + m6 + " that KN4 moves taken as they stand, the M6 readers', M6-T1e reviewer step), " + fails
                + " failures, " + docsWithoutManifest + " documents without a manifest");
        System.exit(fails == 0 ? 0 : 1);
    }

    /** The manifests the gate judges (M5-t0cost-f2: -Dpick on run.sh's judge of check 2, without --deep); -1: every one. */
    static final int PICK = Integer.getInteger("pick", -1);

    /**
     * The gate's rule (M5-t0cost-f2): of the manifests the walk lists, the {@link #PICK} whose SHA-256 of {@code "M3-T3c:manifests:" + <path
     * under the manifest dir>} (UTF-8, '/' between names) is the smallest in unsigned byte order, in the order of their paths; every one when
     * there are no more than PICK.
     */
    static List<Path> pick(Path mDir, List<Path> listed) {
        if (listed.size() <= PICK) return listed;
        java.security.MessageDigest sha;
        try { sha = java.security.MessageDigest.getInstance("SHA-256"); } catch (java.security.NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
        record Keyed(byte[] key, Path path) {}
        List<Keyed> keyed = new ArrayList<>();
        for (Path p : listed) keyed.add(new Keyed(sha.digest(("M3-T3c:manifests:" + mDir.relativize(p).toString().replace('\\', '/')).getBytes(StandardCharsets.UTF_8)), p));
        keyed.sort((x, y) -> java.util.Arrays.compareUnsigned(x.key(), y.key()));
        return keyed.subList(0, PICK).stream().map(Keyed::path).sorted().toList();
    }

    static void fail(String what, List<String> problems) {
        fails++;
        System.out.println("FAIL " + what + ": " + problems.get(0));
        for (int i = 1; i < Math.min(problems.size(), 6); i++) {
            System.out.println("     " + problems.get(i));
        }
    }

    static final class Counts {
        int entries, accepted, rejected, m4, m6;
        /** C2-T1x reviewer step: mutual commands counted, those above the bound, entries the count refuses, writer's texts read. */
        int blocks, above, refused, writers;
    }

    /** C2-T1x reviewer step: the directory of the writer's texts ({@code <dir>/<stem>/Funs.lean}), or null. */
    static final String WRITER = System.getProperty("writer");

    // ---------------------------------------------------------------- the mutual-block bound (C2-T1x reviewer step)
    //
    // docs/ownership.md section 7, "Mutual-block bound (FIXPOINT_BLOCK, C2-T1w)", counted on the emitter's text. For a block B of at
    // least two functions (one `mutual ... end` command): n its functions, R the occurrences of its functions' names in its bodies,
    // J = nR; s_f the body steps of f (conditional heads and terminals too; signatures, comments, `else` and `partial_fixpoint` are no
    // steps), b_f those steps except a pure `let ... := ...` with no `←`; N_f each step once and every token of the function's
    // expressions, binding patterns (`_` too) and signature (each parameter's name and type, the result type); a qualified or quoted
    // name, a literal and a logical operator are one token, keywords and punctuation none; a_f the parameters as written, w_f the
    // top-level components of the result (1 for a result that is no product). N = Σ N_f, Q = Σ s_f², P = Σ b_f N_f,
    // A = Σ a_f max(a_f, w_f). Within the bound exactly when J/16,384 + N/16,384 + Q/8,388,608 + P/1,048,576 + A/131,072 <= 1,
    // in integers: 512 J + 512 N + Q + 8 P + 64 A <= 8,388,608 (decision "C2-T1za", item 1); equality is accepted. The same reading
    // as review/C2-T1w's tools/count.py (this reviewer's, from the same paragraph), which that set holds against the checker's details.

    /** One {@code mutual} command: its first function, the ids of the methods its functions are parts of, the detail of its counts. */
    record Block(String first, Set<String> ids, String detail, boolean above) {}

    static final String SEG = "(?:«[^»]+»|[A-Za-z_][A-Za-z_0-9']*)";
    static final java.util.regex.Pattern TOK = java.util.regex.Pattern.compile("-?[0-9]+(?:#[0-9]+)?|" + SEG + "(?:\\." + SEG + ")*|\\|\\||&&|==|!=");
    /** docs/naming.md: `-- <id> (<compiler>)` over a method's own function, `-- <id> <part> <n>` over a loop's, an outline's or a join's. */
    static final java.util.regex.Pattern OWNER = java.util.regex.Pattern.compile("^-- (.*) (\\((?:javac|ecj|kotlinc|assembler)\\)|[a-z]+ [0-9]+)$");

    static List<String> tokens(String s) {
        List<String> out = new ArrayList<>();
        java.util.regex.Matcher mt = TOK.matcher(s);
        while (mt.find()) out.add(mt.group());
        return out;
    }

    /** A line without its comment (a `--` outside a quoted name and a string). */
    static String uncomment(String s) {
        boolean q = false, st = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (st) {
                if (c == '\\') i++;
                else if (c == '"') st = false;
            } else if (q) {
                if (c == '»') q = false;
            } else if (c == '«') {
                q = true;
            } else if (c == '"') {
                st = true;
            } else if (s.startsWith("--", i)) {
                return s.substring(0, i);
            }
        }
        return s;
    }

    /** {@code s} cut at each {@code sep} outside every bracket and quoted name. */
    static List<String> topSplit(String s, String sep) {
        List<String> out = new ArrayList<>();
        int depth = 0, start = 0;
        boolean q = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (q) q = c != '»';
            else if (c == '«') q = true;
            else if (c == '(' || c == '[' || c == '{') depth++;
            else if (c == ')' || c == ']' || c == '}') depth--;
            else if (depth == 0 && s.startsWith(sep, i)) { out.add(s.substring(start, i)); start = i + sep.length(); }
        }
        out.add(s.substring(start));
        return out;
    }

    /** {tokens, a_f, w_f} of a definition's text after its name: {@code (p : T) ... : R := do}. */
    static int[] signature(String text) {
        String sig = text.strip();
        for (String tail : List.of("do", ":=")) {
            if (!sig.endsWith(tail)) throw new IllegalStateException("a block function's signature does not end in `:= do`: " + text);
            sig = sig.substring(0, sig.length() - tail.length()).stripTrailing();
        }
        List<String> parts = topSplit(sig, ":");   // every parameter's colon is inside its brackets
        if (parts.size() != 2) throw new IllegalStateException("a block function's signature without one result type: " + text);
        String binders = parts.get(0).strip(), result = parts.get(1).strip();
        int a = 0, depth = 0, start = 0;
        boolean q = false;
        for (int i = 0; i < binders.length(); i++) {
            char c = binders.charAt(i);
            if (q) q = c != '»';
            else if (c == '«') q = true;
            else if (c == '(' || c == '[' || c == '{') { if (depth == 0) start = i + 1; depth++; }
            else if (c == ')' || c == ']' || c == '}') { depth--; if (depth == 0) a += tokens(topSplit(binders.substring(start, i), ":").get(0)).size(); }
            else if (depth == 0 && !Character.isWhitespace(c)) throw new IllegalStateException("a block function's parameter outside brackets: " + text);
        }
        // the result's components: those of the product the result type is applied to, or of the type itself
        List<String> groups = new ArrayList<>();
        for (String g : topSplit(result, " ")) if (!g.isEmpty()) groups.add(g);
        String inner = groups.get(groups.size() - 1).strip();
        if (inner.startsWith("(") && inner.endsWith(")") && topSplit(inner, " ").size() == 1) inner = inner.substring(1, inner.length() - 1);
        else if (groups.size() == 1) inner = result;
        return new int[] {tokens(sig).size(), a, topSplit(inner, "×").size()};
    }

    /** Every {@code mutual} command of an emitted {@code Funs.lean}, counted and judged against the bound. */
    static List<Block> blocksOf(String funs) {
        record Fn(String name, String owner, String sig, List<String> lines) {}
        List<List<Fn>> commands = new ArrayList<>();
        List<Fn> cur = null;
        Fn fn = null;
        String owner = null;
        for (String line : funs.split("\n")) {
            String s = uncomment(line).strip();
            if (s.equals("mutual")) { cur = new ArrayList<>(); fn = null; owner = null; continue; }
            if (cur == null) continue;
            if (s.equals("end")) { commands.add(cur); cur = null; continue; }
            if (s.isEmpty()) {
                java.util.regex.Matcher om = OWNER.matcher(line);
                if (om.matches()) owner = unescape(om.group(1));
                continue;
            }
            if (s.startsWith("def ")) {
                java.util.regex.Matcher mt = TOK.matcher(s.substring(4));
                if (!mt.lookingAt()) throw new IllegalStateException("a block function without a name: " + s);
                if (owner == null) throw new IllegalStateException("no `-- <id> ...` comment over the block function " + mt.group());
                fn = new Fn(mt.group(), owner, s.substring(4 + mt.end()), new ArrayList<>());
                cur.add(fn);
                owner = null;
                continue;
            }
            if (s.equals("else") || s.equals("partial_fixpoint")) continue;
            if (fn == null) throw new IllegalStateException("a step before the first function of a mutual command: " + s);
            fn.lines().add(s);
        }
        if (cur != null) throw new IllegalStateException("a mutual command without its end");
        List<Block> out = new ArrayList<>();
        for (List<Fn> block : commands) {
            if (block.size() < 2) throw new IllegalStateException("a mutual command of " + block.size() + " function(s)");
            Set<String> names = new java.util.HashSet<>();
            Set<String> ids = new TreeSet<>();
            for (Fn f : block) { names.add(f.name()); ids.add(f.owner()); }
            long refs = 0, nn = 0, qq = 0, pp = 0, aa = 0;
            for (Fn f : block) {
                int[] sg = signature(f.sig());
                long nodes = sg[0], b = 0, steps = f.lines().size();
                for (String step : f.lines()) {
                    String s = step;
                    for (String t : tokens(s)) if (names.contains(t)) refs++;
                    boolean pure = false;
                    if (s.startsWith("let ")) {
                        int at = -1, len = 0;
                        boolean q = false;
                        for (int i = 0; i < s.length() && at < 0; i++) {
                            char c = s.charAt(i);
                            if (c == '«') q = true;
                            else if (c == '»') q = false;
                            else if (!q && c == '←') { at = i; len = 1; }
                            else if (!q && s.startsWith(":=", i)) { at = i; len = 2; }
                        }
                        if (at >= 0) {
                            pure = len == 2 && !s.contains("←");
                            nodes += tokens(s.substring(4, at)).size();   // the binding pattern
                            s = s.substring(at + len).strip();
                        }
                    }
                    if (!pure) b++;
                    s = s.replaceFirst("^(?:else )?if\\s+", "").replaceFirst("\\s+then$", "").replaceFirst("^\\.ok\\s+", "");
                    nodes += tokens(s).size();
                }
                long nf = nodes + steps;
                nn += nf;
                qq += steps * steps;
                pp += b * nf;
                aa += (long) sg[1] * Math.max(sg[1], sg[2]);
            }
            long n = block.size();
            java.math.BigInteger left = java.math.BigInteger.valueOf(n).multiply(java.math.BigInteger.valueOf(refs)).multiply(java.math.BigInteger.valueOf(512))
                    .add(java.math.BigInteger.valueOf(nn).multiply(java.math.BigInteger.valueOf(512))).add(java.math.BigInteger.valueOf(qq))
                    .add(java.math.BigInteger.valueOf(pp).multiply(java.math.BigInteger.valueOf(8))).add(java.math.BigInteger.valueOf(aa).multiply(java.math.BigInteger.valueOf(64)));
            // the detail "names the first function and gives n, R, N, Q, P and A" (section 7); its form is the one the goldens show
            String detail = block.get(0).name() + ": n=" + n + ", R=" + refs + ", N=" + nn + ", Q=" + qq + ", P=" + pp + ", A=" + aa;
            out.add(new Block(block.get(0).name(), ids, detail, left.compareTo(java.math.BigInteger.valueOf(8_388_608)) > 0));
        }
        return out;
    }

    static final Comparator<String> BYTES = (x, y) -> Arrays.compareUnsigned(x.getBytes(StandardCharsets.UTF_8), y.getBytes(StandardCharsets.UTF_8));

    /** The line of a FIXPOINT_BLOCK reason in an entry (section 7's row: the detail, without {@code at} or {@code line}). */
    static String blockReason(String detail) {
        return "        {\"code\":\"FIXPOINT_BLOCK\",\"detail\":" + q(detail) + "}";
    }

    /**
     * M6-T1e reviewer step: the methods whose entries docs/ownership.md as M6-T1a's text gives it (KN4, section 4) moves from this reading, which
     * is the v1 text's: a maybe-null binding is admitted at a null test (`if (nullcmp op x)`) and at a `check.nonnull`, which refine it, where v1
     * reports NULL_ELEMENTS. So: a lifted method outside {@code m4} whose v1 reading has NULL_ELEMENTS on the line of one of those two statements,
     * and, up the calls, a lifted record that calls one. Their entries are the M6 readers' (review/M4-T2a's goldens4 over review/M4-T2b's own6, the
     * M4 prototype with KN4 installed; the gate's evidence against the headers, derived by hand); the document's other entries must still be this
     * reading's bytes. M6-T1c owner update: so is a lifted method outside {@code m4} whose own parameter or return carries a true {@code nullable}
     * and whose v1 reading has NULL_ELEMENTS, the code 5.0's boundary removes (the v1 text has no flag: `OwnNullReturn`'s two returns), and,
     * up the calls, a lifted record that calls one; their M6 reader is the same, with 5.0's flags (review/M4-T2b's own6).
     */
    static Set<String> m6Ids(Map<String, Object> doc, Map<String, OwnCheck.Result> rs, Set<String> m4) {
        Set<String> out = new TreeSet<>();
        Map<String, String> text = new LinkedHashMap<>();
        for (Object x : l(doc.get("methods"))) {
            Map<String, Object> mm = m(x);
            if (mm.containsKey("refused")) continue;
            String id = (String) mm.get("id");
            StringBuilder sb = new StringBuilder();
            Json.compact(sb, mm);
            text.put(id, sb.toString());
            OwnCheck.Result r = rs.get(id);
            if (m4.contains(id) || r == null || r.accepted) continue;
            if (flagged(mm) && r.reasonLines.stream().anyMatch(rl -> rl.startsWith("NULL_ELEMENTS@"))) { out.add(id); continue; }   // M6-T1c: 5.0's boundary
            Set<String> lines = new TreeSet<>();
            testLines(l(mm.get("body")), lines);
            if (mm.get("outlines") != null) for (Object o : l(mm.get("outlines"))) testLines(l(m(o).get("body")), lines);
            for (String rl : r.reasonLines) {
                if (rl.startsWith("NULL_ELEMENTS@") && lines.contains(rl.substring(rl.lastIndexOf('@') + 1))) { out.add(id); break; }
            }
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (var e : text.entrySet()) {
                if (out.contains(e.getKey()) || m4.contains(e.getKey())) continue;
                for (String t : List.copyOf(out)) if (e.getValue().contains("\"target\":\"" + t + "\"")) { out.add(e.getKey()); changed = true; break; }
            }
        }
        return out;
    }

    /** A lifted record whose own parameter or return carries a true {@code nullable} (docs/ir-spec.md 6a, KN5; M6-T1c's lifter writes it). */
    static boolean flagged(Map<String, Object> mm) {
        for (Object p : l(mm.get("params"))) if (Boolean.TRUE.equals(m(p).get("nullable"))) return true;
        return Boolean.TRUE.equals(m(mm.get("ret")).get("nullable"));
    }

    /** The lines of the null tests of a local and of the check.nonnull statements in a list of statements, nested ones included. */
    static void testLines(List<Object> stmts, Set<String> out) {
        for (Object o : stmts) {
            Map<String, Object> s = m(o);
            String k = (String) s.get("k");
            if (k.equals("check.nonnull")) out.add(String.valueOf(s.get("line")));
            if (k.equals("if")) {
                Map<String, Object> c = m(s.get("cond"));
                if ("nullcmp".equals(c.get("k")) && "load".equals(m(c.get("arg")).get("k"))) out.add(String.valueOf(s.get("line")));
                testLines(l(s.get("then")), out);
                testLines(l(s.get("else")), out);
            } else if (k.equals("switch")) {
                for (Object cs : l(s.get("cases"))) testLines(l(m(cs).get("body")), out);
                testLines(l(s.get("default")), out);
            } else if (k.equals("loop") || k.equals("block")) {
                testLines(l(s.get("body")), out);
            }
        }
    }

    /**
     * M4-T2a reviewer step: the methods of a document whose entries are M4's (docs/ownership.md as M4 has it: objects, the call summaries of 5.1, the
     * leaf rule), outside this reading, which is the M3 text's (the prototype of docs/notes/ownership-v1): a lifted record with a class type, a
     * field place, a new, a throw, a call with dispatch, or a call whose target's descriptor has a parameter outside I and J or a return outside I, J
     * and Z (M3 gave such a call no model; M4's L19 links it, and its summary is 5.1's), and, up the calls, a lifted record that calls one of those.
     * Their entries are the M4 readers' (review/M4-T1d, M4-T2b, M4-T16d, M4-T3a); the document's other entries must still be this reading's bytes.
     */
    static Set<String> m4Ids(Map<String, Object> doc) {
        Set<String> out = new TreeSet<>();
        Map<String, String> text = new LinkedHashMap<>();
        for (Object x : l(doc.get("methods"))) {
            Map<String, Object> mm = m(x);
            if (mm.containsKey("refused")) continue;
            StringBuilder sb = new StringBuilder();
            Json.compact(sb, mm);
            String t = sb.toString();
            text.put((String) mm.get("id"), t);
            boolean m4 = false;
            for (String w : List.of("\"type\":\"L", "\"k\":\"field\"", "\"k\":\"new\"", "\"k\":\"throw\"", "\"dispatch\":")) if (t.contains(w)) m4 = true;
            int i = 0;
            while (!m4 && (i = t.indexOf("\"target\":\"", i)) >= 0) {
                int s = i + 10, e = t.indexOf('"', s);
                String desc = t.substring(t.indexOf('(', s), e);
                List<String> parts = descriptors(desc.substring(1, desc.indexOf(')')));
                for (String p : parts) if (!p.equals("I") && !p.equals("J")) m4 = true;
                String ret = desc.substring(desc.indexOf(')') + 1);
                if (!ret.equals("I") && !ret.equals("J") && !ret.equals("Z")) m4 = true;
                i = e;
            }
            if (m4) out.add((String) mm.get("id"));
            // M5-T1d dry run: a load of a static place (docs/ownership.md section 6, `statics`; section 8's extracted_constants) is no form of the
            // prototype either (it stops on one); such an entry and, up the calls, its callers' are the M5 readers' (review/M4-T2a's goldens4.py over own5)
            if (t.contains("\"k\":\"static\"")) out.add((String) mm.get("id"));
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (var e : text.entrySet()) {
                if (out.contains(e.getKey())) continue;
                for (String t : out) if (e.getValue().contains("\"target\":\"" + t + "\"")) { out.add(e.getKey()); changed = true; break; }
            }
        }
        return out;
    }

    /** The sixteen scalar rows of E1 that E3 admits (docs/ir-spec.md 7.2: every Math, Integer and Long row), IR ids (M5-T2c reviewer step). */
    static final Set<String> JDK_SCALAR = Set.of(
            "java.lang.Math#abs(I)I", "java.lang.Math#abs(J)J", "java.lang.Math#min(II)I", "java.lang.Math#min(JJ)J",
            "java.lang.Math#max(II)I", "java.lang.Math#max(JJ)J",
            "java.lang.Integer#numberOfLeadingZeros(I)I", "java.lang.Integer#numberOfTrailingZeros(I)I", "java.lang.Integer#bitCount(I)I",
            "java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I",
            "java.lang.Long#numberOfLeadingZeros(J)I", "java.lang.Long#numberOfTrailingZeros(J)I", "java.lang.Long#bitCount(J)I",
            "java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J");

    /** M6-F1b reviewer step: the fourteen rows of docs/ir-spec.md 7.2, "M6 unsigned rows (KU1 to KU5)", IR ids; each summary empty (5.3). */
    static final Set<String> M6_ROWS = Set.of(
            "java.lang.Integer#divideUnsigned(II)I", "java.lang.Integer#remainderUnsigned(II)I", "java.lang.Integer#compareUnsigned(II)I",
            "java.lang.Integer#toUnsignedLong(I)J", "java.lang.Long#divideUnsigned(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J",
            "java.lang.Long#compareUnsigned(JJ)I", "kotlin.UInt#constructor-impl(I)I", "kotlin.ULong#constructor-impl(J)J",
            "kotlin.UByte#constructor-impl(B)B", "kotlin.UShort#constructor-impl(S)S", "kotlin.jvm.internal.Intrinsics#compare(II)I",
            "kotlin.UnsignedKt#uintCompare(II)I", "kotlin.UnsignedKt#ulongCompare(JJ)I");

    /**
     * Every admitted row (29) with the admitted E1 methods of its fixed E3 body closure, itself first (docs/ownership.md 5.2: copyOf adds
     * Math.min(II)I and System.arraycopy, the two Long zero counts their Integer rows; one id for arraycopy whatever its specialization).
     */
    static final Map<String, List<String>> JDK_CLOSURE = jdkClosure();

    private static Map<String, List<String>> jdkClosure() {
        Map<String, List<String>> out = new LinkedHashMap<>();
        String copy = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";
        for (String t : JDK_SCALAR) out.put(t, List.of(t));
        out.put("java.lang.Long#numberOfLeadingZeros(J)I", List.of("java.lang.Long#numberOfLeadingZeros(J)I", "java.lang.Integer#numberOfLeadingZeros(I)I"));
        out.put("java.lang.Long#numberOfTrailingZeros(J)I", List.of("java.lang.Long#numberOfTrailingZeros(J)I", "java.lang.Integer#numberOfTrailingZeros(I)I"));
        out.put(copy, List.of(copy));
        for (String e : List.of("I", "J", "B", "S", "C", "Z")) {
            out.put("java.util.Arrays#fill([" + e + e + ")V", List.of("java.util.Arrays#fill([" + e + e + ")V"));
            String c = "java.util.Arrays#copyOf([" + e + "I)[" + e;
            out.put(c, List.of(c, "java.lang.Math#min(II)I", copy));
        }
        if (out.size() != 29) throw new IllegalStateException("not 29 rows");
        // M6-F1b reviewer step (docs/ownership.md 5.3): the fourteen M6 rows of docs/ir-spec.md 7.2 (J and K, all activated, rows of E1);
        // "an accepted direct call lists the row's binary-class id in `externals`" with section 8's propagation, and 5.2 includes "the
        // admitted E1 methods in each such root row's fixed E3 body closure". Read from the pinned bodies (`javap -c`, JDK 21.0.12.1 and
        // kotlin-stdlib 2.4.20): Integer's divideUnsigned and remainderUnsigned call toUnsignedLong(I)J, a row; uintCompare calls
        // Intrinsics.compare(II)I, a row; Integer.compareUnsigned calls Integer.compare(II)I, Long.compareUnsigned Long.compare(JJ)I and
        // ulongCompare Intrinsics.compare(JJ)I, none a row (7.2: "being an edge of ulongCompare's closure does not make it a root row");
        // the others call nothing
        for (String t : M6_ROWS) out.put(t, List.of(t));
        String toUL = "java.lang.Integer#toUnsignedLong(I)J";
        out.put("java.lang.Integer#divideUnsigned(II)I", List.of("java.lang.Integer#divideUnsigned(II)I", toUL));
        out.put("java.lang.Integer#remainderUnsigned(II)I", List.of("java.lang.Integer#remainderUnsigned(II)I", toUL));
        out.put("kotlin.UnsignedKt#uintCompare(II)I", List.of("kotlin.UnsignedKt#uintCompare(II)I", "kotlin.jvm.internal.Intrinsics#compare(II)I"));
        if (out.size() != 43) throw new IllegalStateException("not 43 rows");
        return out;
    }

    /** The call targets of a node absent from {@code recorded} that are admitted JDK rows, into {@code out}. */
    static void jdkTargets(Object node, Set<String> recorded, Set<String> out) {
        Set<String> all = new TreeSet<>();
        allTargets(node, all);
        for (String t : all) if (!recorded.contains(t) && JDK_CLOSURE.containsKey(t)) out.add(t);
    }

    /** Every call target in a node, at any depth (body and outlines, reachable or not). */
    static void allTargets(Object node, Set<String> out) {
        if (node instanceof Map<?, ?> mm) {
            if ("call".equals(mm.get("k")) && mm.get("target") instanceof String t) out.add(t);
            for (Object v : mm.values()) allTargets(v, out);
        } else if (node instanceof List<?> ls) for (Object v : ls) allTargets(v, out);
    }

    /** The field descriptors of a method descriptor's parameter list (JVMS 4.3.3), in order. */
    static List<String> descriptors(String params) {
        List<String> out = new ArrayList<>();
        int i = 0;
        while (i < params.length()) {
            int s = i;
            while (params.charAt(i) == '[') i++;
            if (params.charAt(i) == 'L') i = params.indexOf(';', i);
            i++;
            out.add(params.substring(s, i));
        }
        return out;
    }

    /** The entry of {@code id} in a manifest's text, as it stands (from its line {@code    {} to its line {@code    }}), or null. */
    static String entryText(String manifest, String id) {
        int at = manifest.indexOf("      \"id\": " + q(id) + ",\n");
        if (at < 0) return null;
        int from = manifest.lastIndexOf("\n    {\n", at) + 1, to = manifest.indexOf("\n    }", at);
        return from <= 0 || to < 0 ? null : manifest.substring(from, to + 6);
    }

    /** The problems with {@code manifestBytes} as the manifest of {@code irBytes}; empty when it is, byte for byte, what the text gives. */
    static List<String> judge(byte[] irBytes, byte[] manifestBytes, String funs, Counts counts) {
        return judge(irBytes, manifestBytes, funs, counts, false);
    }

    /** {@code document}: a document fixture's records (section 15), which have no Lean golden: the plain-name rule gives each lean member. */
    static List<String> judge(byte[] irBytes, byte[] manifestBytes, String funs, Counts counts, boolean document) {
        return judge(irBytes, manifestBytes, funs, counts, document, null);
    }

    /** {@code writerFuns}: the writer's text of the document (C2-T1x reviewer step: the model with the bound's refusal left out), or null. */
    static List<String> judge(byte[] irBytes, byte[] manifestBytes, String funs, Counts counts, boolean document, String writerFuns) {
        List<String> problems = new ArrayList<>();
        Map<String, Object> doc = m(Json.parse(new String(irBytes, StandardCharsets.UTF_8)));
        Set<String> m4 = m4Ids(doc);   // M4-T2a reviewer step: the entries of M4 are the golden's own (m4Ids)
        String golden = new String(manifestBytes, StandardCharsets.UTF_8);
        // M4-T2a step 5 (A9): the prototype judges the document without its M4 methods, whose forms (a field place, a throw) it has no rule
        // for. Its rules are per method and its closure follows the callees; no method left calls an M4 one (m4Ids takes the callers up), so
        // every entry it gives is the one it gave on the whole document. A method of M4 the golden has no entry for is a failure below.
        List<Object> m3Methods = new ArrayList<>();
        for (Object x : l(doc.get("methods"))) {
            if (!m4.contains((String) m(x).get("id"))) m3Methods.add(x);
        }
        // M5-T2c reviewer step (docs/ownership.md 5.2): a call linked by E2 has a fixed summary and its target is a terminal of the
        // closure of section 8, with no program-method entry. The prototype knows no such target; for a scalar row (only I and J: the
        // others take arrays, which m4Ids leaves to the M4 readers) it is given a stub record with no read, no write and no reason, so its
        // closure keeps the callers; the stub has no entry of its own (the loop below writes the document's records only).
        Set<String> recorded = new TreeSet<>();
        for (Object x : l(doc.get("methods"))) recorded.add((String) m(x).get("id"));
        Set<String> stubs = new TreeSet<>();
        for (Object x : m3Methods) jdkTargets(x, recorded, stubs);
        for (String t : stubs) {
            if (!JDK_SCALAR.contains(t) && !M6_ROWS.contains(t)) continue;   // M6-F1b reviewer step: the M6 rows' summaries are empty too (5.3)
            List<String> ps = descriptors(t.substring(t.indexOf('(') + 1, t.indexOf(')')));
            String ret = t.substring(t.indexOf(')') + 1);
            List<Object> params = new ArrayList<>();
            for (int i = 0; i < ps.size(); i++) params.add(Map.of("name", "p" + i, "type", ps.get(i), "nullable", false, "unsigned", false));
            Map<String, Object> stub = new LinkedHashMap<>();
            stub.put("id", t);
            stub.put("compiler", "javac");
            stub.put("params", params);
            stub.put("ret", Map.of("type", ret, "nullable", false, "unsigned", false));
            stub.put("locals", List.of());
            stub.put("body", List.of(Map.of("k", "return", "value", Map.of("k", "const", "type", ret, "value", "0"))));
            m3Methods.add(stub);
        }
        Map<String, Object> m3Doc = new LinkedHashMap<>(doc);
        m3Doc.put("methods", m3Methods);
        Map<String, OwnCheck.Result> rs = OwnCheck.checkDocument(m3Doc);
        Set<String> m6 = m6Ids(doc, rs, m4);   // M6-T1e reviewer step: the entries that KN4 moves are the M6 readers'
        // C2-T1x reviewer step: the mutual-block bound (section 7). The blocks are those of S*'s functions as the emitter writes them: the
        // Lean golden holds the ones of the methods the golden accepts; a block the checker refused is written only by the writer, whose
        // text is asked of every manifest that carries the code (without it nothing here could say the refusal is the count's).
        Map<String, Set<String>> above = new java.util.TreeMap<>();   // id -> the details of the blocks above the bound that hold a function of it
        if (golden.contains("{\"code\":\"FIXPOINT_BLOCK\"") && writerFuns == null) {
            problems.add("the golden has FIXPOINT_BLOCK and no writer's text was given (-Dwriter: the document's model with the refusal left out; a refused block is written nowhere else)");
        }
        if (writerFuns != null) counts.writers++;
        for (String text : Arrays.asList(funs, writerFuns)) {
            if (text == null) continue;
            for (Block b : blocksOf(text)) {
                counts.blocks++;
                if (!b.above()) continue;
                counts.above++;
                for (String id : b.ids()) above.computeIfAbsent(id, k -> new TreeSet<>(BYTES)).add(b.detail());
            }
        }
        if (!above.isEmpty()) {
            // "A method with a function in a block above the bound is rejected with FIXPOINT_BLOCK ... S* is computed again without it, and
            // callers leave by UNKNOWN_EXTERNAL": the prototype reads the document again with each such method as a record outside S*
            // (a refused record: no rule of its own applies to it), and its closure gives the callers their reason. One round (section 7:
            // "Removing methods cannot enlarge a surviving block").
            List<Object> again = new ArrayList<>();
            for (Object x : m3Methods) {
                String id = (String) m(x).get("id");
                if (!above.containsKey(id)) { again.add(x); continue; }
                OwnCheck.Result first = rs.get(id);
                if (!first.accepted && !m6.contains(id)) {
                    problems.add(id + ": a function of it is in a written block, and the reading rejects it before the bound (" + first.reasons + "): it is no method of S*");
                }
                Map<String, Object> out = new LinkedHashMap<>();
                out.put("id", id);
                out.put("refused", List.of(Map.of("code", "FIXPOINT_BLOCK")));
                again.add(out);
            }
            for (String id : above.keySet()) {
                if (!recorded.contains(id)) problems.add(id + ": a block function's comment names it, and the document has no such method");
            }
            Map<String, Object> againDoc = new LinkedHashMap<>(doc);
            againDoc.put("methods", again);
            rs = OwnCheck.checkDocument(againDoc);
            for (var e : above.entrySet()) {
                if (!rs.containsKey(e.getKey())) continue;   // a method of m4Ids: its entry is taken as it stands, and judged for the code below
                OwnCheck.Result r = new OwnCheck.Result();
                r.id = e.getKey();
                r.accepted = false;
                for (String d : e.getValue()) r.reasonLines.add("FIXPOINT_BLOCK:" + d + "@null");
                rs.put(e.getKey(), r);
            }
        }
        Map<String, String> leanNames = funs == null ? Map.of() : namesOf(funs);
        if (funs == null && !document) {
            problems.add("no Funs.lean golden: the lean member cannot be checked against the emitter's text");
        }
        StringBuilder sb = new StringBuilder();
        sb.append("{\n  \"schema\": \"achates-manifest/0.1\",\n  \"ir_sha256\": \"").append(sha256(irBytes)).append("\",\n  \"methods\": [\n");
        List<Object> ms = l(doc.get("methods"));
        for (int k = 0; k < ms.size(); k++) {
            Map<String, Object> mm = m(ms.get(k));
            String id = (String) mm.get("id");
            counts.entries++;
            if (m4.contains(id) || m6.contains(id)) {
                String given = entryText(golden, id);
                if (given == null) {
                    problems.add(id + ": a method of " + (m4.contains(id) ? "M4 (m4Ids)" : "KN4 (m6Ids)") + " with no entry in the golden");
                    given = "    <no entry for " + id + ">";
                } else if (m4.contains(id)) {
                    counts.m4++;
                } else {
                    counts.m6++;
                }
                // C2-T1x reviewer step: an entry taken as it stands is still judged for the bound: it carries FIXPOINT_BLOCK exactly for the
                // blocks above the bound that hold a function of its method, with the count's details, and is then REJECTED
                Set<String> mine = above.getOrDefault(id, Set.of());
                for (String d : mine) {
                    if (!given.contains("\n" + blockReason(d))) problems.add(id + ": a function of it is in a block above the bound, and its entry has no reason FIXPOINT_BLOCK with " + d);
                }
                if (given.split("\\{\"code\":\"FIXPOINT_BLOCK\"", -1).length - 1 != mine.size()) {
                    problems.add(id + ": its entry has FIXPOINT_BLOCK " + (given.split("\\{\"code\":\"FIXPOINT_BLOCK\"", -1).length - 1) + " time(s), and the count gives " + mine.size() + " block(s) above the bound with a function of it");
                }
                if (!mine.isEmpty()) {
                    counts.refused++;
                    if (given.contains("\n      \"status\": \"ACCEPTED\",\n")) problems.add(id + ": a function of it is in a block above the bound, and its entry is ACCEPTED");
                }
                if (given.contains("\n      \"status\": \"ACCEPTED\",\n")) {
                    counts.accepted++;
                    // M6-G4: a document has no Lean golden, so its entry's lean member is the plain-name rule's, whoever reads the rest
                    String plain = document ? plainName(id, doc) : null;
                    if (document && (plain == null || !given.contains("\n      \"lean\": " + q(plain) + ",\n"))) {
                        problems.add(id + ": a document's accepted entry whose lean member is not " + (plain == null ? "named by docs/naming.md's plain-name rule" : plain));
                    }
                } else {
                    counts.rejected++;
                }
                sb.append(given).append(k + 1 < ms.size() ? ",\n" : "\n");
                continue;
            }
            OwnCheck.Result r = rs.get(id);
            if (r.accepted) {
                counts.accepted++;
            } else {
                counts.rejected++;
            }
            if (above.containsKey(id)) counts.refused++;
            sb.append(entry(mm, r, doc, leanNames, problems, document)).append(k + 1 < ms.size() ? ",\n" : "\n");
        }
        sb.append("  ]\n}\n");
        byte[] mine = sb.toString().getBytes(StandardCharsets.UTF_8);
        if (!Arrays.equals(mine, manifestBytes)) {
            problems.add(0, firstDifference(sb.toString(), new String(manifestBytes, StandardCharsets.UTF_8)));
        }
        return problems;
    }

    static String firstDifference(String mine, String theirs) {
        String[] a = mine.split("\n", -1), b = theirs.split("\n", -1);
        for (int i = 0; i < Math.max(a.length, b.length); i++) {
            String x = i < a.length ? a[i] : "<end of text>", y = i < b.length ? b[i] : "<end of text>";
            if (!x.equals(y)) {
                return "line " + (i + 1) + ": the text gives `" + x.strip() + "`, the golden has `" + y.strip() + "`";
            }
        }
        return "the bytes differ (a line end or a trailing byte)";
    }

    /** {@code id -> def name} from the emitter's text: a comment {@code -- <id> (<compiler>)} followed by its {@code def}. */
    static Map<String, String> namesOf(String funs) {
        Map<String, String> names = new LinkedHashMap<>();
        String pending = null;
        for (String line : funs.split("\n")) {
            if (line.startsWith("-- ") && line.matches("-- .+ \\((javac|ecj|kotlinc|assembler)\\)")) {
                pending = unescape(line.substring(3, line.lastIndexOf(" (")));
            } else if (pending != null && line.startsWith("def ")) {
                int sp = line.indexOf(' ', 4);
                names.put(pending, line.substring(4, sp < 0 ? line.length() : sp));
                pending = null;
            } else if (!line.startsWith("--")) {
                pending = null;
            }
        }
        return names;
    }

    /** The comment of a function writes the first letter of each of the four words as a two-digit hex escape (docs/naming.md, rule 1). */
    static String unescape(String s) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) == '\\' && i + 3 < s.length() && s.charAt(i + 1) == 'x') {
                sb.append((char) Integer.parseInt(s.substring(i + 2, i + 4), 16));
                i += 3;
            } else {
                sb.append(s.charAt(i));
            }
        }
        return sb.toString();
    }

    /** The tokens of Lean (frontend/emit's lean-reserved.txt, -Dreserved=<file>): a component that is one is quoted, so the plain-name rule does not apply. */
    static final Set<String> RESERVED = reserved();

    static Set<String> reserved() {
        String f = System.getProperty("reserved");
        if (f == null) {
            return Set.of();
        }
        try {
            return new TreeSet<>(Files.readAllLines(Path.of(f), StandardCharsets.UTF_8).stream().map(String::strip).filter(x -> !x.isEmpty()).toList());
        } catch (IOException e) {
            throw new IllegalStateException("cannot read " + f, e);
        }
    }

    static boolean plain(String component) {
        return component.matches("[A-Za-z][A-Za-z0-9]*") && !RESERVED.contains(component) && !component.matches("(?i).*(sorry|axiom|implemented_by|unsafe).*");
    }

    static final String IND = "      ";

    /** docs/naming.md's plain-name rule for {@code id} in {@code doc}, or null where the rule does not name it (a component that is not plain). */
    static String plainName(String id, Map<String, Object> doc) {
        String cls = id.substring(0, id.indexOf('#')), mname = id.substring(id.indexOf('#') + 1, id.indexOf('(')), desc = id.substring(id.indexOf('('));
        // "Overloads": the same class and name, lifted or not, a constructor counted under the name `new` (M4)
        int same = 0;
        for (Object o : l(doc.get("methods"))) {
            String other = (String) m(o).get("id");
            String on = other.substring(other.indexOf('#') + 1, other.indexOf('('));
            if (other.startsWith(cls + "#") && (on.equals("<init>") ? "new" : on).equals(mname.equals("<init>") ? "new" : mname)) {
                same++;
            }
        }
        if (Arrays.stream(cls.split("\\.")).allMatch(Manifests3c::plain) && plain(mname) && !RESERVED.isEmpty()) {
            String last = mname + (same > 1 ? "_" + desc.substring(1, desc.indexOf(')')) + "_" + desc.substring(desc.indexOf(')') + 1) : "");
            // a component the suffix makes other than [A-Za-z][A-Za-z0-9_]* (a `[`) is written between guillemets by rule 2 (M4-T2a step 5);
            // the suffix of an entry this reading writes has no class name (one makes it M4's), so rule 1 finds none of the four words in it
            if (!last.matches("(?i).*(sorry|axiom|implemented_by|unsafe).*")) {
                return cls + "." + (last.matches("[A-Za-z][A-Za-z0-9_]*") && !RESERVED.contains(last) ? last : "«" + last + "»");
            }
        }
        return null;
    }

    static String entry(Map<String, Object> mm, OwnCheck.Result r, Map<String, Object> doc, Map<String, String> leanNames, List<String> problems) {
        return entry(mm, r, doc, leanNames, problems, false);
    }

    static String entry(Map<String, Object> mm, OwnCheck.Result r, Map<String, Object> doc, Map<String, String> leanNames, List<String> problems, boolean document) {
        String id = (String) mm.get("id");
        StringBuilder sb = new StringBuilder("    {\n");
        sb.append(IND).append("\"id\": ").append(q(id)).append(",\n");
        if (!r.accepted) {
            sb.append(IND).append("\"status\": \"REJECTED\",\n").append(IND).append("\"reasons\": [\n");
            List<String> reasons = new ArrayList<>();
            if (mm.containsKey("refused")) {
                // section 7: the IR's reasons, copied as they are (code, detail, at, line), in the IR's order
                for (Object x : l(mm.get("refused"))) {
                    reasons.add(compact(m(x)));
                }
            } else {
                // the checker's own reasons: never `at`; by line ascending, none first; ties by code, then detail (bytes, absent first)
                List<String[]> own = new ArrayList<>();
                for (String s : r.reasonLines) {
                    int at = s.lastIndexOf('@');
                    String[] cd = s.substring(0, at).split(":", 2);
                    own.add(new String[] {cd[0], cd.length > 1 ? cd[1] : null, s.substring(at + 1).equals("null") ? null : s.substring(at + 1)});
                }
                own.sort(Comparator.<String[]>comparingLong(x -> x[2] == null ? Long.MIN_VALUE : Long.parseLong(x[2])).thenComparing(x -> x[0])
                        .thenComparing((x, y) -> x[1] == null ? (y[1] == null ? 0 : -1) : y[1] == null ? 1 : Arrays.compareUnsigned(x[1].getBytes(StandardCharsets.UTF_8), y[1].getBytes(StandardCharsets.UTF_8))));
                for (String[] x : own) {
                    reasons.add("{\"code\":" + q(x[0]) + (x[1] != null ? ",\"detail\":" + q(x[1]) : "") + (x[2] != null ? ",\"line\":" + x[2] : "") + "}");
                }
                if (reasons.isEmpty()) {
                    problems.add(id + ": the prototype rejects it with no reason");
                }
            }
            for (int i = 0; i < reasons.size(); i++) {
                sb.append(IND).append("  ").append(reasons.get(i)).append(i + 1 < reasons.size() ? ",\n" : "\n");
            }
            sb.append(IND).append("]\n    }");
            return sb.toString();
        }
        List<Object> ps = l(mm.get("params"));
        List<String> names = new ArrayList<>(), refs = new ArrayList<>(), narrow = new ArrayList<>();
        for (Object po : ps) {
            Map<String, Object> p = m(po);
            String t = (String) p.get("type"), n = (String) p.get("name");
            names.add(n);
            if (t.startsWith("[")) {
                refs.add(n);
            } else if (t.equals("Z") || t.equals("B") || t.equals("S") || t.equals("C")) {
                narrow.add(n);
            }
        }
        List<String> reads = new ArrayList<>(), writes = new ArrayList<>();
        for (int k = 0; k < ps.size(); k++) {
            if (r.reads.contains(k)) {
                reads.add(names.get(k));
            }
            if (r.writes.contains(k)) {
                writes.add(names.get(k));
            }
        }
        List<String> as = new ArrayList<>();
        refs.forEach(n -> as.add("nonnull(" + n + ")"));
        refs.forEach(n -> as.add("unshared(" + n + ")"));
        for (int i = 0; i < refs.size(); i++) {
            for (int j = i + 1; j < refs.size(); j++) {
                as.add("disjoint(" + refs.get(i) + ", " + refs.get(j) + ")");
            }
        }
        narrow.forEach(n -> as.add("in_range(" + n + ")"));
        as.add("clinit_ok");
        as.add("no_stack_overflow");
        as.add("no_oom");
        String retType = (String) m(mm.get("ret")).get("type");
        String kind = retType.equals("V") ? "void" : retType.startsWith("[") ? "fresh" : "value";
        // hazards and callees: every statement of the body and the outlines, reachable or not, no analysis
        Map<String, String> types = new LinkedHashMap<>();
        for (Object po : ps) {
            types.put((String) m(po).get("name"), (String) m(po).get("type"));
        }
        for (Object lo : l(mm.get("locals"))) {
            types.put((String) m(lo).get("name"), (String) m(lo).get("type"));
        }
        Set<String> hz = new TreeSet<>();
        TreeSet<String> callees = new TreeSet<>((x, y) -> Arrays.compareUnsigned(x.getBytes(StandardCharsets.UTF_8), y.getBytes(StandardCharsets.UTF_8)));
        scan(mm.get("body"), hz, callees, types);
        if (mm.containsKey("outlines")) {
            scan(mm.get("outlines"), hz, callees, types);
        }
        List<String> hzWords = new ArrayList<>();
        for (String w : List.of("shift", "division", "narrowing", "narrow-array")) {
            if (hz.contains(w)) {
                hzWords.add(w);
            }
        }
        // M5-T2c reviewer step (5.2): `callees` lists the lifted targets only; a target absent from `methods` that is an admitted row is a
        // JDK model, listed in `externals` with those of the transitive lifted callees (reachable or not) and each row's E3 body closure
        Set<String> recordedIds = new TreeSet<>();
        for (Object o : l(doc.get("methods"))) recordedIds.add((String) m(o).get("id"));
        Set<String> protoCallees = new TreeSet<>(r.callees);
        protoCallees.removeIf(t -> !recordedIds.contains(t) && JDK_CLOSURE.containsKey(t));
        callees.removeIf(t -> !recordedIds.contains(t) && JDK_CLOSURE.containsKey(t));
        if (!new TreeSet<>(callees).equals(protoCallees)) {
            problems.add(id + ": the prototype's callees " + r.callees + " are not the IR's " + callees);
        }
        TreeSet<String> externals = new TreeSet<>((x, y) -> Arrays.compareUnsigned(x.getBytes(StandardCharsets.UTF_8), y.getBytes(StandardCharsets.UTF_8)));
        java.util.Deque<String> todo = new java.util.ArrayDeque<>(List.of(id));
        Set<String> seen = new TreeSet<>();
        Map<String, Object> byId = new LinkedHashMap<>();
        for (Object o : l(doc.get("methods"))) byId.put((String) m(o).get("id"), o);
        while (!todo.isEmpty()) {
            String x = todo.pop();
            if (!seen.add(x) || !(byId.get(x) instanceof Map<?, ?> rec) || rec.containsKey("refused")) continue;
            Set<String> ts = new TreeSet<>();
            jdkTargets(rec, Set.of(), ts);   // every target, by the IR alone
            allTargets(rec, ts);
            for (String t : ts) {
                if (!recordedIds.contains(t) && JDK_CLOSURE.containsKey(t)) externals.addAll(JDK_CLOSURE.get(t));
                else if (recordedIds.contains(t)) todo.push(t);
            }
        }
        // lean: the name the emitter writes (the Lean golden), and docs/naming.md's plain-name rule where the id is plain
        String lean = leanNames.get(id);
        if (lean == null) {
            if (!leanNames.isEmpty()) {
                problems.add(id + ": accepted, but Funs.lean has no def for it");
            }
            lean = "?";   // a document's: the plain-name rule's below, or "?" and the bytes differ
        }
        String plain = plainName(id, doc);
        if (plain != null) {
            if (document && leanNames.isEmpty()) {
                lean = plain;   // M6-G4: no emitter's text for a document; the rule's name, compared with the golden's bytes
            } else if (!plain.equals(lean)) {
                problems.add(id + ": lean " + lean + ", docs/naming.md gives " + plain + " for a plain name");
            }
        }
        sb.append(IND).append("\"lean\": ").append(q(lean)).append(",\n");
        sb.append(IND).append("\"status\": \"ACCEPTED\",\n");
        sb.append(IND).append("\"reads\": ").append(arr(reads)).append(",\n");
        sb.append(IND).append("\"writes\": ").append(arr(writes)).append(",\n");
        sb.append(IND).append("\"returns\": {\"kind\":").append(q(kind)).append(",\"updated\":").append(arr(writes)).append("},\n");
        sb.append(IND).append("\"assumes\": ").append(arr(as)).append(",\n");
        sb.append(IND).append("\"externals\": ").append(arr(new ArrayList<>(externals))).append(",\n");
        sb.append(IND).append("\"callees\": ").append(arr(new ArrayList<>(callees))).append(",\n");
        sb.append(IND).append("\"hazards\": ").append(arr(hzWords)).append("\n    }");
        return sb.toString();
    }

    static final Set<String> SHIFT = Set.of("ishl", "ishr", "iushr", "lshl", "lshr", "lushr");
    static final Set<String> DIVISION = Set.of("idiv", "irem", "ldiv", "lrem");
    static final Set<String> NARROWING = Set.of("l2i", "i2b", "i2s", "i2c", "toByte", "toShort", "toChar");
    static final Set<String> NARROW_ARRAYS = Set.of("[Z", "[B", "[S", "[C");

    static void scan(Object node, Set<String> hz, Set<String> callees, Map<String, String> types) {
        if (node instanceof Map<?, ?> raw) {
            Map<String, Object> mm = m(raw);
            Object k = mm.get("k");
            if ("call".equals(k)) {
                callees.add((String) mm.get("target"));
            } else if ("check.divisor".equals(k)) {
                hz.add("division");
            } else if ("elem".equals(k)) {
                Map<String, Object> array = m(mm.get("array"));
                if ("local".equals(array.get("k")) && NARROW_ARRAYS.contains(types.get((String) array.get("name")))) {
                    hz.add("narrow-array");
                }
            }
            if (("binop".equals(k) || "unop".equals(k) || "conv".equals(k)) && mm.get("op") instanceof String op) {
                if (SHIFT.contains(op)) {
                    hz.add("shift");
                } else if (DIVISION.contains(op)) {
                    hz.add("division");
                } else if (NARROWING.contains(op)) {
                    hz.add("narrowing");
                }
            }
            for (Object v : mm.values()) {
                scan(v, hz, callees, types);
            }
        } else if (node instanceof List<?> xs) {
            for (Object v : xs) {
                scan(v, hz, callees, types);
            }
        }
    }

    static String compact(Map<String, Object> reason) {
        StringBuilder sb = new StringBuilder("{");
        boolean first = true;
        for (String k : List.of("code", "detail", "at", "line")) {
            if (reason.containsKey(k)) {
                Object v = reason.get(k);
                sb.append(first ? "" : ",").append(q(k)).append(":").append(v instanceof String s ? q(s) : String.valueOf(v));
                first = false;
            }
        }
        return sb.append("}").toString();
    }

    /** docs/ir-spec.md section 9, rule 3: UTF-8; the quote and the backslash escaped, U+0000 to U+001F as a four-digit hex escape, no other. */
    static String q(String s) {
        StringBuilder sb = new StringBuilder("\"");
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '"') {
                sb.append("\\\"");
            } else if (c == '\\') {
                sb.append("\\\\");
            } else if (c < 0x20) {
                sb.append(String.format("\\u%04x", (int) c));
            } else {
                sb.append(c);
            }
        }
        return sb.append('"').toString();
    }

    static String arr(List<String> xs) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < xs.size(); i++) {
            sb.append(i == 0 ? "" : ",").append(q(xs.get(i)));
        }
        return sb.append("]").toString();
    }

    static String sha256(byte[] bytes) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }


    private Manifests3c() {}
}
