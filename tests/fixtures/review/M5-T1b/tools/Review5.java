package review;

import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.ir.NodeNotHandled;
import achates.own.OwnChecker;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * The driver of the M5-T1b review set. Usage: {@code Review5 <repo root> <scratch dir>}. One line per check, {@code ok} or
 * {@code FAIL} ({@code FAIL FINDING} for a finding of the review); exit 1 when anything failed. The checks:
 *
 * <ol>
 * <li>Probes: every document of Probes5 gives the verdict of docs/ir-spec.md 2.7, 3.1, 9 and 9a (the M3-R2 set's Review.probe: the
 * validator; for a valid one the reader, the writer against Canon2, which this review taught the constants, and the round trip).</li>
 * <li>Ownership: every pinned entry of Own5's documents is the one docs/ownership.md gives (verdict and codes; reads, writes, assumes).</li>
 * <li>Records: values of the new records that the constructors let through are written by IrWriter and refused by the validator with
 * the rule, and refused again when the checker is given the records; a valid document of records reads back to equal records; the
 * schema resource's store takes no static place (F2).</li>
 * <li>The consumers: the CLI's check writes a manifest with extracted_constants. Until M5-T1c the emitter ended on a valid document with
 * constants with a NodeNotHandled that named M5-T1c and the CLI's lean exited 2 with one line naming it; since M5-T1c's reviewer step
 * (docs/reviews/M5-T1c.md) the emitter writes the package as docs/naming.md, "Extracted constants", says: Consts.lean is the text of
 * that section for the one record, pinned here ({@link #CONSTS}), and Funs reads the table through the rooted global; lean exits 0 and
 * writes the same Consts.lean. F1 (the validator's V-USE-2 on a static named like a local) through the CLI: check exits 1 on a valid
 * document.</li>
 * </ol>
 */
public final class Review5 {
    private Review5() {}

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
        Path tmp = Path.of(args[1]).toAbsolutePath();
        System.out.println("== 1. probes (" + Probes5.ALL.size() + ")");
        probes();
        System.out.println("== 2. ownership (" + Own5.ALL.size() + " documents)");
        ownership();
        System.out.println("== 3. records");
        records();
        if (args.length > 2 && args[2].equals("--plant")) {
            // Plants5's child run: the product's classes may be planted copies, and the CLI is the install's, so its part is left out
            System.exit(fails == 0 ? 0 : 1);
        }
        System.out.println("== 4. consumers");
        consumers(root, tmp);
        System.out.println(fails == 0 ? "M5-T1b review tools: all ok" : "M5-T1b review tools: " + fails + " FAILED");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- 1 ----

    static void probes() {
        int n = 0;
        for (Probes.Probe p : Probes5.ALL) {
            String f = Review.probe(p);
            if (f == null) {
                n++;
            } else {
                fail((p.name().startsWith("FINDING") ? "FINDING " + p.name().substring(8) : "probe: " + p.name()) + ": " + f);
            }
        }
        ok(n + " of " + Probes5.ALL.size() + " probes give the verdict of the text");
    }

    // ---- 2 ----

    static void ownership() {
        int n = 0, entries = 0;
        for (Own5.Case c : Own5.ALL) {
            List<String> f = Own5.judge(c);
            entries += c.want().size();
            if (f.isEmpty()) {
                n++;
            } else {
                f.forEach(x -> fail("ownership: " + c.name() + ": " + x));
            }
        }
        ok(n + " of " + Own5.ALL.size() + " documents give the entries of the text (" + entries + " pinned entries)");
    }

    // ---- 3 ----

    record Bad(String name, Ir.Document doc, String rule) {}

    static Ir.FieldKey key(String c, String n, Ir.Type t) {
        return new Ir.FieldKey(c, n, t);
    }

    static Ir.Lifted reader(String id, String local, Ir.FieldKey k) {
        Ir.Type access = k.accessType();
        return new Ir.Lifted(id, Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local(local, access)),
                List.of(new Ir.Assign(local, new Ir.Load(new Ir.StaticPlace(k)), Optional.empty()), new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty())), List.of());
    }

    static void records() throws Exception {
        Ir.ArrayType ai = (Ir.ArrayType) Ir.Type.valueOf("[I");
        Ir.ArrayType aai = (Ir.ArrayType) Ir.Type.valueOf("[[I");
        Ir.FieldKey n = key("p.T", "N", Ir.Type.I), a = key("p.T", "A", ai), r = key("p.T", "R", aai), m = key("p.T", "M", Ir.Type.I);
        Ir.Constant cn = new Ir.ScalarConstant(n, "5");
        Ir.Constant ca = new Ir.ArrayConstant(a, 0, List.of(new Ir.ConstantArray(0, ai, List.of(new Ir.ScalarElement("1"), new Ir.ScalarElement("2")))));
        Ir.Constant cr = new Ir.ArrayConstant(r, 2, List.of(new Ir.ConstantArray(0, ai, List.of(new Ir.ScalarElement("1"))), new Ir.ConstantArray(1, ai, List.of()),
                new Ir.ConstantArray(2, aai, List.of(new Ir.ArrayElement(0), new Ir.ArrayElement(1)))));
        List<Ir.Method> reads = List.of(reader("p.R#a()I", "x", a), reader("p.R#b()I", "x", n), reader("p.R#c()I", "x", r));
        Ir.Document good = new Ir.Document(reads, List.of(), List.of(ca, cn, cr));
        // a valid document of records: written, valid, read back to equal records, written to equal bytes
        byte[] bytes = IrWriter.write(good);
        List<?> errs = IrValidator.validate(bytes);
        if (!errs.isEmpty()) {
            fail("records: the valid document of records is refused: " + errs);
        } else if (!IrReader.read(bytes).equals(good)) {
            fail("records: the valid document of records reads back to other records");
        } else {
            ok("a valid document of records (2.7's three shapes) is written, valid and read back to equal records");
        }
        List<Bad> bad = new ArrayList<>();
        bad.add(new Bad("constants out of order", new Ir.Document(reads, List.of(), List.of(cn, ca, cr)), "V-CST-1"));
        bad.add(new Bad("a record no method reads", new Ir.Document(reads, List.of(), List.of(ca, new Ir.ScalarConstant(m, "1"), cn, cr)), "V-CST-1"));
        bad.add(new Bad("a scalar value 01", new Ir.Document(reads, List.of(), List.of(ca, new Ir.ScalarConstant(n, "01"), cr)), "V-CST-2"));
        bad.add(new Bad("a Z leaf 2", new Ir.Document(List.of(reader("p.R#a()I", "x", key("p.T", "Z", Ir.Type.valueOf("[Z")))), List.of(),
                List.of(new Ir.ArrayConstant(key("p.T", "Z", Ir.Type.valueOf("[Z")), 0, List.of(new Ir.ConstantArray(0, (Ir.ArrayType) Ir.Type.valueOf("[Z"), List.of(new Ir.ScalarElement("2"))))))), "V-CST-2"));
        bad.add(new Bad("a root that is not the last node", new Ir.Document(reads, List.of(), List.of(ca, cn, new Ir.ArrayConstant(r, 0, ((Ir.ArrayConstant) cr).arrays()))), "V-CST-3"));
        bad.add(new Bad("a shared row", new Ir.Document(reads, List.of(), List.of(ca, cn, new Ir.ArrayConstant(r, 2, List.of(new Ir.ConstantArray(0, ai, List.of(new Ir.ScalarElement("1"))),
                new Ir.ConstantArray(1, ai, List.of()), new Ir.ConstantArray(2, aai, List.of(new Ir.ArrayElement(0), new Ir.ArrayElement(0))))))), "V-CST-3"));
        bad.add(new Bad("a scalar element in a [[I", new Ir.Document(reads, List.of(), List.of(ca, cn, new Ir.ArrayConstant(r, 0, List.of(new Ir.ConstantArray(0, aai, List.of(new Ir.ScalarElement("1"))))))), "V-SYN-2"));
        bad.add(new Bad("a child id in an [I", new Ir.Document(reads, List.of(), List.of(new Ir.ArrayConstant(a, 1, List.of(new Ir.ConstantArray(0, ai, List.of()), new Ir.ConstantArray(1, ai, List.of(new Ir.ArrayElement(0))))), cn, cr)), "V-SYN-2"));
        bad.add(new Bad("a static read with no record", new Ir.Document(reads, List.of(), List.of(ca, cn)), "V-STATIC-1"));
        bad.add(new Bad("a field name <clinit>", new Ir.Document(List.of(reader("p.R#a()I", "x", key("p.T", "<clinit>", Ir.Type.I))), List.of(),
                List.of(new Ir.ScalarConstant(key("p.T", "<clinit>", Ir.Type.I), "1"))), "V-CST-1"));
        int ok = 0;
        for (Bad b : bad) {
            byte[] text;
            try {
                text = IrWriter.write(b.doc());
            } catch (RuntimeException e) {
                fail("records: " + b.name() + ": the writer throws " + e);
                continue;
            }
            List<achates.ir.IrError> got = IrValidator.validate(text);
            if (got.stream().noneMatch(e -> e.rule().equals(b.rule()))) {
                fail("records: " + b.name() + ": expected " + b.rule() + ", got " + got);
                continue;
            }
            try {
                OwnChecker.check(b.doc());
                fail("records: " + b.name() + ": the checker judges the records");
                continue;
            } catch (IrException e) {
                // refused as an invalid document, as OwnChecker.check(Document) says
            }
            ok++;
        }
        if (ok == bad.size()) {
            ok(ok + " invalid documents of records are written, refused with the rule, and refused by the checker");
        }
        // the record of a store refuses a static place (V-STORE-1 in the record, as for a local)
        try {
            new Ir.Store(new Ir.StaticPlace(n), new Ir.Const(Ir.Type.I, "1"), Optional.empty());
            fail("records: a store to a static place is a record");
        } catch (IllegalArgumentException e) {
            ok("a store to a static place is no record");
        }
        // F2: the JSON Schema resource of frontend/ir (ir-spec.md: it implements this file, which is right where they disagree). 3.1 says
        // that store and the checks cannot name a static place, and 3.3's store row that its place is an elem or a field; the schema's
        // store took exactly those two before M5. Read from the ir jar as the product ships it.
        try (var in = IrValidator.class.getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")) {
            Json2.Obj schema = (Json2.Obj) Json2.parse(in.readAllBytes());
            Json2.Obj defs = (Json2.Obj) schema.members().get("$defs");
            List<String> places = null;
            for (Json2.Node alt : ((Json2.Arr) ((Json2.Obj) defs.members().get("stmt")).members().get("oneOf")).items()) {
                Json2.Obj props = (Json2.Obj) ((Json2.Obj) alt).members().get("properties");
                if (props != null && props.members().get("k") instanceof Json2.Obj k && k.members().get("const") instanceof Json2.Str c && c.value().equals("store")) {
                    places = new ArrayList<>();
                    for (Json2.Node ref : ((Json2.Arr) ((Json2.Obj) props.members().get("place")).members().get("oneOf")).items()) {
                        places.add(((Json2.Str) ((Json2.Obj) ref).members().get("$ref")).value());
                    }
                }
            }
            if (List.of("#/$defs/elemPlace", "#/$defs/fieldPlace").equals(places)) {
                ok("the schema resource's store takes an elem or a field place, and no static place (3.1, 3.3)");
            } else {
                fail("FINDING F2: the schema resource's store takes the places " + places + ": 3.1 says a store cannot name a static place, and 3.3 that its place is an elem or a field");
            }
        }
        // access types (3.1)
        String acc = "";
        for (String d : List.of("Z", "B", "S", "C", "I", "J", "[Z", "[[J")) {
            acc += d + "->" + key("p.T", "x", Ir.Type.valueOf(d)).accessType().descriptor() + " ";
        }
        if (acc.equals("Z->I B->I S->I C->I I->I J->J [Z->[Z [[J->[[J ")) {
            ok("the access types of 3.1: " + acc.trim());
        } else {
            fail("records: access types " + acc);
        }
    }

    // ---- 4 ----

    static final String OK_DOC = Probes5.auto(Own5.TABLE, Own5.m("p.R#get(I)I", Probes.param("i", "I"), "I", Probes.local("t", "[I") + "," + Probes.local("r", "I"),
            Probes.assign("t", Own5.A_), Probes.chkNN("t"), Probes.chkIdx("t", Probes.load("i")), Probes.assign("r", Probes.loadElem("t", Probes.load("i"))), Probes.ret(Probes.load("r"))));
    static final String F1_DOC = Probes5.docK(Probes5.arrK("p.R", "t", "[I", 0, Probes5.node(0, "[I", Probes5.q("4"), Probes5.q("5"))),
            Probes.lifted("p.R#a(I)I", Probes.param("i", "I"), "I", Probes.local("t", "[I") + "," + Probes.local("r", "I"),
                    Probes.assign("t", Probes5.sload("p.R", "t", "[I")) + "," + Probes.chkNN("t") + "," + Probes.chkIdx("t", Probes.load("i")) + "," + Probes.assign("r", Probes.loadElem("t", Probes.load("i"))) + "," + Probes.ret(Probes.load("r")), null));

    /**
     * M5-T1c reviewer step: Consts.lean of OK_DOC (the record p.T#A:[I, elements 1, 2, 3) by docs/naming.md, "Extracted constants": the name
     * f_<hex "p.T">_<hex "A">_<hex "[I">, the node _a0 with its literals and `by decide`, the field Option.some of it; the layout as Funs's.
     */
    static final String CONSTS = "import AchatesExec\n\n-- Generated by `achates lean` from IR achates-ir/0.1 (docs/naming.md). Do not edit.\n"
            + "set_option maxRecDepth 16384\n\n"
            + "def «#constants».f_702e54_41_5b49_a0 : _root_.JArray _root_.JInt := ⟨[1#32, 2#32, 3#32], by decide⟩\n\n"
            + "def «#constants».f_702e54_41_5b49 : _root_.JArrayRef _root_.JInt := _root_.Option.some _root_.«#constants».f_702e54_41_5b49_a0\n";
    static final List<String> FUNS = List.of("  let t := _root_.«#constants».f_702e54_41_5b49\n", "  _root_.Java.checkNonnull t\n", "  _root_.Java.checkIndex t i\n",
            "  let r ← _root_.Java.iaload _root_.«#constants».f_702e54_41_5b49 i\n", "  .ok r\n");

    static void consumers(Path root, Path tmp) throws Exception {
        byte[] okBytes = OK_DOC.getBytes(StandardCharsets.UTF_8);
        try {
            var files = LeanEmitter.emit(IrReader.read(okBytes)).files();
            String funs = files.get("Funs.lean");
            if (!CONSTS.equals(files.get("Consts.lean"))) fail("consumer: the emitter's Consts.lean is not naming.md's text for the record:\n" + files.get("Consts.lean"));
            else if (!FUNS.stream().allMatch(funs::contains) || funs.contains("#P") || funs.contains("decide")) fail("consumer: the emitter's Funs.lean does not read the table through the rooted global:\n" + funs);
            else ok("the emitter writes Consts.lean of the record as naming.md says and Funs reads the table through the rooted global (M5-T1c)");
        } catch (NodeNotHandled e) {
            fail("consumer: the emitter stops on a document with constants (M5-T1c writes it): " + e.getMessage());
        }
        // the CLI: check writes the manifest; lean exits 0 and writes the package (M5-T1c)
        Files.createDirectories(tmp);
        Path ir = tmp.resolve("ok.json"), man = tmp.resolve("ok.manifest.json"), out = tmp.resolve("pkg");
        Files.write(ir, okBytes);
        Path achates = root.resolve("bin/achates");
        Run c = run(achates.toString(), "check", "--out=" + man, ir.toString());
        String manifest = Files.exists(man) ? Files.readString(man) : "";
        if (c.code() == 0 && manifest.contains("\"extracted_constants\"") && manifest.contains("\"ACCEPTED\"")) {
            ok("achates check accepts a table read and lists extracted_constants");
        } else {
            fail("consumer: achates check exit " + c.code() + ": " + c.err() + manifest);
        }
        Run l = run(achates.toString(), "lean", "--manifest=" + man, "--out=" + out, ir.toString());
        List<String> lines = l.err().lines().filter(x -> !x.isBlank() && !x.startsWith("Picked up ")).toList();
        Path consts = out.resolve("Consts.lean");
        if (l.code() == 0 && lines.isEmpty() && Files.exists(consts) && CONSTS.equals(Files.readString(consts)) && l.out().contains("1 method(s) modeled")) {
            ok("achates lean exits 0 and writes the package, its Consts.lean naming.md's text for the record (M5-T1c)");
        } else {
            fail("consumer: achates lean exit " + l.code() + ", stderr " + lines + ", stdout " + l.out().strip() + ", package " + Files.exists(out));
        }
        Path f1 = tmp.resolve("f1.json"), f1m = tmp.resolve("f1.manifest.json");
        Files.writeString(f1, F1_DOC);
        Run cf = run(achates.toString(), "check", "--out=" + f1m, f1.toString());
        String f1man = Files.exists(f1m) ? Files.readString(f1m) : "";
        if (cf.code() == 0 && f1man.contains("\"ACCEPTED\"") && f1man.contains("\"extracted_constants\"")) {
            ok("F1 through the CLI: achates check accepts a table read into a local of the field's name");
        } else {
            fail("FINDING F1 through the CLI: achates check exits " + cf.code() + " on a valid document (a table t read into the local t): " + cf.err().strip());
        }
    }

    record Run(int code, String out, String err) {}

    static Run run(String... cmd) throws Exception {
        ProcessBuilder pb = new ProcessBuilder(cmd);
        pb.environment().put("ACHATES_NO_REBUILD", "1");
        pb.environment().remove("JAVA_TOOL_OPTIONS"); // its "Picked up" notice is the JVM's, not a line of the CLI
        Process p = pb.start();
        p.getOutputStream().close();
        var outF = java.util.concurrent.CompletableFuture.supplyAsync(() -> read(p.getInputStream()));
        var errF = java.util.concurrent.CompletableFuture.supplyAsync(() -> read(p.getErrorStream()));
        int code = p.waitFor();
        return new Run(code, outF.get(), errF.get());
    }

    static String read(java.io.InputStream in) {
        try {
            return new String(in.readAllBytes(), StandardCharsets.UTF_8);
        } catch (java.io.IOException e) {
            return "";
        }
    }
}
