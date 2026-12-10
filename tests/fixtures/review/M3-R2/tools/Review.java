package review;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.ir.JsonTree;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Stream;

/**
 * The driver of the M3-R2 review set. Usage: {@code Review <repo root> [--deep]}. Prints one line per check, {@code ok} or
 * {@code FAIL}, and exits 1 when anything failed. The checks:
 *
 * <ol>
 * <li>Probes: every hand-written probe of Probes.java gives the verdict the spec gives it.</li>
 * <li>Corpus: every valid document of the repository (the goldens under tests/fixtures/expected/ir, the spec's examples in
 * frontend/ir/src/test/resources/ir/valid, the reviewers' expected documents of M1-T1a, M2-T1a and M3-T1a) is read by Json2
 * and by the product to the same tree, is valid, and its canonical bytes under IrWriter are Canon2's and the file's own.
 * Every invalid document of frontend/ir/src/test/resources/ir/invalid is refused by both readers with the same rule, or
 * accepted by both with the same tree and refused by the validator. In the gate (M5-t0cost-f2) the goldens are a fixed
 * count, {@link #GATE_GOLDENS} of them picked by {@link #gatePick}; every other directory is read whole, and --deep reads
 * every golden.</li>
 * <li>Fuzz: Fuzz.java over the corpus (in the gate, over the corpus the gate read).</li>
 * <li>Records: what the writer does with record values the constructors let through.</li>
 * <li>The chain of outlines: the validator follows the longest chain the rules allow (the finding of this review).</li>
 * </ol>
 */
public final class Review {
    private Review() {}

    static int fails = 0;

    static void ok(String what) {
        System.out.println("ok   " + what);
    }

    static void fail(String what) {
        System.out.println("FAIL " + what);
        fails++;
    }

    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]).toAbsolutePath();
        boolean deep = args.length > 1 && args[1].equals("--deep");
        System.out.println("== 1. probes (" + Probes.ALL.size() + ")");
        probes();
        System.out.println("== 2. the corpus: every valid document of the repository" + (deep ? "" : " (the goldens: " + GATE_GOLDENS + " by the gate's rule)") + ", two readers and two writers");
        List<byte[]> seeds = corpus(root, deep);
        System.out.println("== 3. fuzz: rewrites, byte edits and tree edits of the corpus");
        fuzz(seeds, deep);
        System.out.println("== 4. records");
        records();
        System.out.println("== 5. the chain of outlines (the longest the rules allow" + (deep ? ", at full length" : ", a shorter one in the gate") + ")");
        chain(deep);
        System.out.println(fails == 0 ? "M3-R2 review tools: all ok" : "M3-R2 review tools: " + fails + " FAILED");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- 1. probes ----

    static void probes() {
        int n = 0;
        for (Probes.Probe p : Probes.ALL) {
            String f = probe(p);
            if (f == null) {
                n++;
            } else {
                fail("probe: " + p.name() + ": " + f);
            }
        }
        ok(n + " of " + Probes.ALL.size() + " probes give the verdict of the spec");
    }

    /** The failure of a probe, or null. */
    static String probe(Probes.Probe p) {
        List<IrError> errors = IrValidator.validate(p.bytes());
        switch (p.kind()) {
            case VALID -> {
                if (!errors.isEmpty()) {
                    return "expected valid, got " + errors;
                }
                Ir.Document doc;
                try {
                    doc = IrReader.read(p.bytes());
                } catch (IrException e) {
                    return "valid but the reader refuses: " + e.getMessage();
                }
                byte[] out = IrWriter.write(doc);
                List<IrError> again = IrValidator.validate(out);
                if (!again.isEmpty()) {
                    return "the writer's bytes are invalid: " + again;
                }
                try {
                    if (!doc.equals(IrReader.read(out))) {
                        return "the writer's bytes read back to other records";
                    }
                } catch (IrException e) {
                    return "the writer's bytes do not read: " + e.getMessage();
                }
                byte[] canon;
                try {
                    canon = Canon2.write(Json2.parse(p.bytes()));
                } catch (Json2.Refused e) {
                    return "Json2 refuses a valid text: " + e.getMessage();
                }
                if (!Arrays.equals(out, canon)) {
                    return "the writer's bytes are not section 9's: " + Fuzz.firstDiff(out, canon);
                }
                return null;
            }
            case REFUSED -> {
                return errors.isEmpty() ? "expected a refusal, the validator accepts it" : null;
            }
            case RULE -> {
                if (errors.stream().noneMatch(e -> e.rule().equals(p.rule()))) {
                    return "expected " + p.rule() + ", got " + errors;
                }
                return readerRefuses(p.bytes());
            }
            case ONLY -> {
                if (errors.size() != 1 || !errors.get(0).rule().equals(p.rule())) {
                    return "expected only " + p.rule() + ", got " + errors;
                }
                if (p.rule().startsWith("V-SYN-1") || p.rule().equals("V-SYN-4") && errors.get(0).pointer().isEmpty()) {
                    if (!errors.get(0).method().equals("-") || !errors.get(0).pointer().isEmpty()) {
                        return "a syntax error names - and the empty pointer, got " + errors.get(0);
                    }
                }
                return readerRefuses(p.bytes());
            }
        }
        return null;
    }

    static String readerRefuses(byte[] bytes) {
        try {
            IrReader.read(bytes);
            return "the validator refuses and the reader accepts";
        } catch (IrException e) {
            return null;
        }
    }

    // ---- 2. corpus ----

    /** The goldens the gate reads (M5-t0cost-f2): a count fixed here, so that the gate portion does not grow with the corpus. */
    static final int GATE_GOLDENS = 400;

    /**
     * The gate's rule (M5-t0cost-f2): of the goldens listed under {@code dir}, the {@code count} whose SHA-256 of
     * {@code "M3-R2:" + <path relative to dir>} (UTF-8, '/' between names) is the smallest in unsigned byte order, in the order of
     * their paths; every golden when there are no more than {@code count}. The set's name in the hash lets another set that
     * samples the same tree by the same rule read other documents.
     */
    static List<Path> gatePick(Path dir, List<Path> listed, int count) throws IOException {
        if (listed.size() <= count) {
            return listed;
        }
        java.security.MessageDigest sha;
        try {
            sha = java.security.MessageDigest.getInstance("SHA-256");
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IOException(e);
        }
        record Keyed(byte[] key, Path path) {}
        List<Keyed> keyed = new ArrayList<>();
        for (Path p : listed) {
            keyed.add(new Keyed(sha.digest(("M3-R2:" + dir.relativize(p).toString().replace('\\', '/')).getBytes(StandardCharsets.UTF_8)), p));
        }
        keyed.sort((x, y) -> Arrays.compareUnsigned(x.key(), y.key()));
        return keyed.subList(0, count).stream().map(Keyed::path).sorted().toList();
    }

    static List<byte[]> corpus(Path root, boolean deep) throws IOException {
        List<Path> files = new ArrayList<>();
        int listedGoldens = -1;
        for (String dir : List.of("tests/fixtures/expected/ir", "frontend/ir/src/test/resources/ir/valid", "tests/fixtures/review/M1-T1a/expected", "tests/fixtures/review/M2-T1a/expected", "tests/fixtures/review/M3-T1a/expected")) {
            Path d = root.resolve(dir);
            if (!Files.isDirectory(d)) {
                fail("corpus: no directory " + dir);
                continue;
            }
            List<Path> listed;
            try (Stream<Path> s = Files.walk(d)) {
                listed = s.filter(p -> p.toString().endsWith(".json")).sorted().toList();
            }
            if (dir.equals("tests/fixtures/expected/ir")) {
                // the goldens grow with the corpus: the gate reads GATE_GOLDENS of them by the rule, --deep every one; the listing is names only
                listedGoldens = listed.size();
                List<Path> picked = deep ? listed : gatePick(d, listed, GATE_GOLDENS);
                if (picked.size() != Math.min(GATE_GOLDENS, listed.size()) && !deep) {
                    fail("corpus: the gate's rule picked " + picked.size() + " of " + listed.size() + " goldens, not " + Math.min(GATE_GOLDENS, listed.size()));
                }
                if (!deep) {
                    ok("corpus: the gate's rule picked " + picked.size() + " of the " + listed.size() + " IR goldens (--deep reads every one)");
                }
                listed = picked;
            }
            files.addAll(listed);
        }
        List<byte[]> seeds = new ArrayList<>();
        int same = 0;
        int validCount = 0;
        for (Path f : files) {
            byte[] bytes = Files.readAllBytes(f);
            Json2.Node mine;
            try {
                mine = Json2.parse(bytes);
            } catch (Json2.Refused e) {
                fail("corpus: Json2 refuses " + root.relativize(f) + ": " + e.getMessage());
                continue;
            }
            JsonTree.Node theirs;
            try {
                theirs = JsonTree.parse(bytes);
            } catch (JsonTree.SyntaxException e) {
                fail("corpus: JsonTree refuses " + root.relativize(f) + ": " + e.getMessage());
                continue;
            }
            if (!Fuzz.same(mine, theirs)) {
                fail("corpus: the two readers give different trees for " + root.relativize(f));
                continue;
            }
            same++;
            List<IrError> errors = IrValidator.validate(bytes);
            if (!errors.isEmpty()) {
                fail("corpus: invalid: " + root.relativize(f) + ": " + errors.get(0));
                continue;
            }
            validCount++;
            seeds.add(bytes);
            Ir.Document doc;
            try {
                doc = IrReader.read(bytes);
            } catch (IrException e) {
                fail("corpus: the reader refuses a valid document " + root.relativize(f));
                continue;
            }
            byte[] out = IrWriter.write(doc);
            byte[] canon = Canon2.write(mine);
            if (!Arrays.equals(out, canon)) {
                fail("corpus: IrWriter and section 9 differ on " + root.relativize(f) + ": " + Fuzz.firstDiff(out, canon));
            }
            if (!Arrays.equals(out, bytes)) {
                fail("corpus: not canonical: " + root.relativize(f) + ": " + Fuzz.firstDiff(bytes, out));
            }
            try {
                if (!doc.equals(IrReader.read(out))) {
                    fail("corpus: records differ after a round trip: " + root.relativize(f));
                }
            } catch (IrException e) {
                fail("corpus: the writer's bytes do not read back: " + root.relativize(f));
            }
        }
        ok(files.size() + " documents: " + same + " read to the same tree by Json2 and JsonTree, " + validCount + " valid, canonical under IrWriter and under section 9 (Canon2), stable under a round trip");
        if (deep && validCount < 500) {
            fail("corpus: fewer than 500 valid documents (" + validCount + "): the corpus is not what this set expects");
        }
        // the gate reads a fixed count: the same guard on what the walk lists (the goldens alone); a document read that is not valid fails above
        if (!deep && listedGoldens < 500) {
            fail("corpus: fewer than 500 IR goldens listed (" + listedGoldens + "): the corpus is not what this set expects");
        }
        // the invalid documents of the module's tests: the two readers agree on each
        Path inv = root.resolve("frontend/ir/src/test/resources/ir/invalid");
        int agree = 0;
        int n = 0;
        try (Stream<Path> s = Files.walk(inv)) {
            for (Path f : s.filter(p -> p.toString().endsWith(".json")).sorted().toList()) {
                n++;
                byte[] bytes = Files.readAllBytes(f);
                String d = Fuzz.compare(bytes, true);
                if (d != null) {
                    fail("invalid corpus: " + root.relativize(f) + ": " + d);
                } else if (IrValidator.validate(bytes).isEmpty()) {
                    fail("invalid corpus: valid: " + root.relativize(f));
                } else {
                    agree++;
                }
            }
        }
        ok(agree + " of " + n + " invalid documents: the readers agree, the validator refuses");
        return seeds;
    }

    // ---- 3. fuzz ----

    static void fuzz(List<byte[]> seeds, boolean deep) {
        int rounds = Integer.getInteger("rounds", deep ? 40 : 4);
        Fuzz.Outcome o = Fuzz.run(seeds, 20261003L, rounds);
        for (String f : o.failures()) {
            fail("fuzz: " + f);
        }
        if (o.failures().isEmpty()) {
            ok(o.texts() + " texts (" + rounds + " per seed): " + o.accepted() + " accepted by both readers with the same tree, " + o.valid() + " valid and canonical after the round trip, the rest refused by both with the same rule");
        }
        if (o.valid() < o.texts() / 10) {
            fail("fuzz: fewer than a tenth of the texts stayed valid (" + o.valid() + " of " + o.texts() + "): the rewrites are not reaching the writer");
        }
    }

    // ---- 4. records ----

    static void records() {
        Ir.Param a = new Ir.Param("a", Ir.Type.I, false, false);
        Ir.Ret ret = new Ir.Ret(Ir.Type.I, false, false);
        Ir.Code retA = new Ir.Return(new Ir.Load(new Ir.LocalPlace("a")), Optional.empty());
        // the writer does not sort: a document whose methods are out of order is written as given and the validator refuses it
        Ir.Document unsorted = new Ir.Document(List.of(
                new Ir.Lifted("p.A#g(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(retA)),
                new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(retA))));
        List<IrError> e = IrValidator.validate(IrWriter.write(unsorted));
        if (e.stream().anyMatch(x -> x.rule().equals("V-DOC-2"))) {
            ok("records: methods out of order are written as given and the bytes break V-DOC-2");
        } else {
            fail("records: methods out of order: expected V-DOC-2 on the written bytes, got " + e);
        }
        // values the spec forbids, written and refused
        record Bad(String what, Ir.Document doc, String rule) {}
        List<Bad> bad = List.of(
                new Bad("a const 007", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "007"), Optional.empty()))))), "V-CONST-1"),
                new Bad("a const of type Z", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(new Ir.Return(new Ir.Const(Ir.Type.Z, "1"), Optional.empty()))))), "V-CONST-1"),
                new Bad("a line of 0", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("a")), Optional.of(0)))))), "V-SYN-3"),
                new Bad("a label of -1", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(new Ir.Block(-1, List.of(new Ir.Break(-1))), retA)))), "V-SYN-3"),
                new Bad("a name with a quote and a backslash", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(new Ir.Param("a\"\\", Ir.Type.I, false, false)), ret, List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("a\"\\")), Optional.empty()))))), "V-NAME-1"),
                new Bad("a name with a NUL", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(new Ir.Param("a\u0000", Ir.Type.I, false, false)), ret, List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("a\u0000")), Optional.empty()))))), "V-NAME-1"),
                new Bad("a reason with an empty detail", new Ir.Document(List.of(new Ir.Refused("p.A#f(I)I", Ir.Compiler.javac, List.of(new Ir.Reason("FLOAT", Optional.of(""), Optional.empty(), Optional.empty()))))), "V-RSN-1"),
                new Bad("a reason with a detail of a control character", new Ir.Document(List.of(new Ir.Refused("p.A#f(I)I", Ir.Compiler.javac, List.of(new Ir.Reason("FLOAT", Optional.of("a\u0001b"), Optional.empty(), Optional.empty()))))), "V-RSN-1"),
                new Bad("an array type of 256 dimensions", new Ir.Document(List.of(new Ir.Lifted("p.A#f(" + "[".repeat(256) + "I)I", Ir.Compiler.javac, List.of(new Ir.Param("a", dims(256), false, false)), ret, List.of(), List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty()))))), "V-TYP-1"),
                new Bad("switch keys out of order", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(new Ir.Switch(new Ir.Load(new Ir.LocalPlace("a")), List.of(new Ir.Case(List.of(2, 1), List.of(retA))), List.of(retA), Optional.empty()))))), "V-SWITCH-1"),
                new Bad("an outline nobody runs", new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(retA), List.of(new Ir.Outline(0, List.of(retA)))))), "V-OUT-1"),
                // round 2: a reason with a line and no at (section 7) is written as given and refused
                new Bad("a reason with a line and no at", new Ir.Document(List.of(new Ir.Refused("p.A#f()V", Ir.Compiler.javac, List.of(new Ir.Reason("MONITOR", Optional.empty(), Optional.empty(), Optional.of(5)))))), "V-SYN-2"));
        int n = 0;
        for (Bad b : bad) {
            byte[] bytes;
            try {
                bytes = IrWriter.write(b.doc());
            } catch (RuntimeException x) {
                fail("records: the writer fails on " + b.what() + ": " + x);
                continue;
            }
            List<IrError> errs = IrValidator.validate(bytes);
            if (errs.stream().anyMatch(x -> x.rule().equals(b.rule()))) {
                n++;
            } else {
                fail("records: " + b.what() + " written and not refused by " + b.rule() + ": " + errs);
            }
        }
        ok(n + " of " + bad.size() + " record values the spec forbids are written and refused by the rule");
        // what cannot be written (section 9, rule 3): a string with an unpaired surrogate. The writer must refuse it, or its
        // bytes must read back to the same records; silently writing another string is neither.
        for (var s : Map.of("a detail", new Ir.Document(List.of(new Ir.Refused("p.A#f()V", Ir.Compiler.javac, List.of(new Ir.Reason("UNSUPPORTED_TYPE", Optional.of("Lp/A\uD800;"), Optional.empty(), Optional.empty()))))),
                "a method id", new Ir.Document(List.of(new Ir.Lifted("p.A#f\uDC00(I)I", Ir.Compiler.javac, List.of(a), ret, List.of(), List.of(retA))))).entrySet()) {
            byte[] bytes;
            try {
                bytes = IrWriter.write(s.getValue());
            } catch (RuntimeException x) {
                ok("records: the writer refuses an unpaired surrogate in " + s.getKey() + " (" + x.getClass().getSimpleName() + ")");
                continue;
            }
            try {
                Ir.Document back = IrReader.read(bytes);
                if (back.equals(s.getValue())) {
                    ok("records: an unpaired surrogate in " + s.getKey() + " reads back equal");
                } else {
                    String written = new String(bytes, StandardCharsets.UTF_8).lines().filter(l -> l.contains("?")).findFirst().orElse("").trim();
                    fail("FINDING lone-surrogate: an unpaired surrogate in " + s.getKey() + " is written as other bytes that read back to other records (" + written + "): section 9 rule 3 says such a string cannot be written");
                }
            } catch (IrException x) {
                ok("records: an unpaired surrogate in " + s.getKey() + " is written to bytes the reader refuses (" + x.errors().get(0).rule() + ")");
            }
        }
    }

    static Ir.Type dims(int n) {
        Ir.Type t = Ir.Type.I;
        for (int i = 0; i < n; i++) {
            t = new Ir.ArrayType(t);
        }
        return t;
    }

    // ---- 5. the chain of outlines ----

    static JsonTree.Node str(String s) {
        return new JsonTree.Str(s);
    }

    static JsonTree.Obj obj(Object... kv) {
        Map<String, JsonTree.Node> m = new LinkedHashMap<>();
        for (int i = 0; i < kv.length; i += 2) {
            m.put((String) kv[i], (JsonTree.Node) kv[i + 1]);
        }
        return new JsonTree.Obj(m);
    }

    static JsonTree.Node num(long v) {
        return new JsonTree.Int(BigInteger.valueOf(v));
    }

    /**
     * The document with K outlines in a chain (ids 0 to K-1), each body a nest of L switches (level L+1 the outlined
     * statement to the next; L+1 is at most 32), a check.divisor before the chain in body and a division after it (so the
     * guard of V-DIV-1 walks the chain too). Valid under every rule of sections 10, 10a and 10b when K is at most 65536 and
     * L at most 31. Built as a tree with shared leaves, so that the longest one fits in memory: the validator's tree entry
     * {@code IrValidator.validate(Node)}, which {@code validate(byte[])} calls after parsing, does not see the sharing.
     */
    static JsonTree.Node chainDoc(int k, int l) {
        JsonTree.Node loadA = obj("k", str("load"), "place", obj("k", str("local"), "name", str("a")));
        JsonTree.Node loadB = obj("k", str("load"), "place", obj("k", str("local"), "name", str("b")));
        JsonTree.Node kSwitch = str("switch");
        List<JsonTree.Node> outlines = new ArrayList<>(k);
        for (int i = 0; i < k; i++) {
            JsonTree.Node inner = i + 1 == k ? obj("k", str("assign"), "local", str("t"), "value", loadA) : obj("k", str("outlined"), "outline", num(i + 1));
            for (int j = 0; j < l; j++) {
                inner = obj("k", kSwitch, "selector", loadA, "cases", new JsonTree.Arr(List.of()), "default", new JsonTree.Arr(List.of(inner)));
            }
            outlines.add(obj("id", num(i), "body", new JsonTree.Arr(List.of(inner))));
        }
        JsonTree.Node chain = obj("k", str("outlined"), "outline", num(0));
        for (int j = 0; j < l; j++) {
            chain = obj("k", kSwitch, "selector", loadA, "cases", new JsonTree.Arr(List.of()), "default", new JsonTree.Arr(List.of(chain)));
        }
        JsonTree.Node body = new JsonTree.Arr(List.of(
                obj("k", str("check.divisor"), "divisor", loadB),
                chain,
                obj("k", str("return"), "value", obj("k", str("binop"), "op", str("idiv"), "left", loadA, "right", loadB))));
        JsonTree.Node f = new JsonTree.Bool(false);
        JsonTree.Node method = obj("id", str("p.A#f(II)I"), "compiler", str("javac"),
                "params", new JsonTree.Arr(List.of(obj("name", str("a"), "type", str("I"), "nullable", f, "unsigned", f), obj("name", str("b"), "type", str("I"), "nullable", f, "unsigned", f))),
                "ret", obj("type", str("I"), "nullable", f, "unsigned", f),
                "locals", new JsonTree.Arr(List.of(obj("name", str("t"), "type", str("I")))),
                "body", body, "outlines", new JsonTree.Arr(outlines));
        return obj("schema", str("achates-ir/0.1"), "methods", new JsonTree.Arr(List.of(method)));
    }

    static void chain(boolean deep) {
        // small ones, as text through the whole reader: valid, and the writer's bytes are the text's. C2-T1zc (decision "C2-T1zb":
        // test inputs within the sizes real code reaches): 25 x 31 and 400 x 1 are methods of about 800 statements; they were 300 x 31
        // (9,300 statements) and 3,000 x 1. The two long chains below stay: each is the smallest shape that reaches its boundary.
        for (int[] kl : new int[][] {{3, 31}, {25, 31}, {400, 1}}) {
            JsonTree.Node tree = chainDoc(kl[0], kl[1]);
            List<IrError> e = IrValidator.validate(tree);
            if (!e.isEmpty()) {
                fail("chain: " + kl[0] + " outlines x " + kl[1] + " levels: " + e.get(0));
                continue;
            }
            // the same document as text (independent of the sharing): Canon2 cannot take a JsonTree, so write it with IrWriter after reading the tree's text
            byte[] text = textOf(tree);
            List<IrError> onText = IrValidator.validate(text);
            if (!onText.isEmpty()) {
                fail("chain: the text of " + kl[0] + " x " + kl[1] + ": " + onText.get(0));
                continue;
            }
            try {
                Ir.Document doc = IrReader.read(text);
                byte[] out = IrWriter.write(doc);
                byte[] canon = Canon2.write(Json2.parse(text));
                if (!Arrays.equals(out, canon)) {
                    fail("chain: IrWriter and section 9 differ on " + kl[0] + " x " + kl[1] + ": " + Fuzz.firstDiff(out, canon));
                    continue;
                }
            } catch (IrException | Json2.Refused x) {
                fail("chain: the text of " + kl[0] + " x " + kl[1] + " does not read: " + x.getMessage());
                continue;
            }
            ok("chain: " + kl[0] + " outlines x " + kl[1] + " levels: valid as a tree and as text (" + text.length + " bytes), canonical");
        }
        // the finding: the longest chain the rules allow is valid, and the validator must say so. 32,768 x 31 is the smallest chain
        // of full outlines past the depth at which round 1's walk overflowed its thread (0.8 to 1.0 million statement levels);
        // 65,536 x 31 is the longest the outline ids (V-SYN-3) and the nesting (V-NEST-1) allow. No real method reaches either.
        int[][] big = deep ? new int[][] {{32768, 31}, {65536, 31}} : new int[][] {{32768, 31}};
        for (int[] kl : big) {
            long t0 = System.nanoTime();
            List<IrError> e = IrValidator.validate(chainDoc(kl[0], kl[1]));
            long ms = (System.nanoTime() - t0) / 1_000_000;
            if (e.isEmpty()) {
                ok("chain: " + kl[0] + " outlines x " + kl[1] + " levels (" + ((long) kl[0] * kl[1]) + " levels of statements, valid under every rule): accepted in " + ms + " ms");
            } else {
                fail("FINDING outline-chain: " + kl[0] + " outlines x " + kl[1] + " levels (" + ((long) kl[0] * kl[1]) + " levels of statements; outline ids 0.." + (kl[0] - 1) + " and level " + (kl[1] + 1) + " are within V-SYN-3 and V-NEST-1) is valid under every rule and the validator reports " + e.get(0) + " after " + ms + " ms");
            }
        }
    }

    /** The compact text of a JsonTree (shared leaves written as often as they occur). */
    static byte[] textOf(JsonTree.Node n) {
        StringBuilder sb = new StringBuilder();
        text(sb, n);
        return sb.toString().getBytes(StandardCharsets.UTF_8);
    }

    static void text(StringBuilder sb, JsonTree.Node n) {
        switch (n) {
            case JsonTree.Obj o -> {
                sb.append('{');
                boolean first = true;
                for (var e : o.members().entrySet()) {
                    if (!first) {
                        sb.append(',');
                    }
                    first = false;
                    Canon2.str(sb, e.getKey());
                    sb.append(':');
                    text(sb, e.getValue());
                }
                sb.append('}');
            }
            case JsonTree.Arr a -> {
                sb.append('[');
                for (int i = 0; i < a.items().size(); i++) {
                    if (i > 0) {
                        sb.append(',');
                    }
                    text(sb, a.items().get(i));
                }
                sb.append(']');
            }
            case JsonTree.Str s -> Canon2.str(sb, s.value());
            case JsonTree.Int i -> sb.append(i.value());
            case JsonTree.Bool b -> sb.append(b.value());
            case JsonTree.Null x -> sb.append("null");
        }
    }
}
