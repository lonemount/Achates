package review;

import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.ir.NodeNotHandled;
import achates.lift.BlockForm;
import achates.own.OwnChecker;
import achates.structure.Structurer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

/**
 * The driver of the M4-T1a review set. Usage: {@code Review4 <repo root>}. One line per check, {@code ok} or {@code FAIL}; exit
 * 1 when anything failed. The checks:
 *
 * <ol>
 * <li>Probes: every document of Probes4.java gives the verdict the text gives it (Review.probe of the M3-R2 set: the validator,
 * then for a valid one the reader, the writer against Canon2 and the round trip).</li>
 * <li>The examples: each {@code m4-*} example of section 11 is the bytes that Canon2 writes from the text alone and that IrWriter
 * writes from the records, and the four M1 to M3 examples that 10c patches are what they were.</li>
 * <li>The consumers: the checker ({@code OwnChecker.check}) and the emitter ({@code LeanEmitter.emit}) end their run on a
 * document with a construct of M4 with a {@code NodeNotHandled} that names the task (decision "M4-plan", item 3), never with
 * a manifest or Lean; and they run on a document that has none (a refused method with an M4 code, an M3 document).</li>
 * <li>The structurer: since M4-T1c removed its guard (the review of M4-T1c, round 2), a block form with a {@code throw}, a class
 * type, a field place, a {@code new} or a null const of a class type in a terminator's condition is structured into a lifted method
 * that keeps the construct; a block form whose calls alone are M4's (an array, a void) is structured as before. (Until then the
 * same forms had to stop it with a {@code NodeNotHandled} naming M4-T1c, and the null const in a condition was finding 2 of
 * M4-T1a's review: the guard read the statements of the blocks and not the terminators.)</li>
 * <li>Records: values of the new records that the constructors let through are written by IrWriter and refused by the validator
 * with the rule (a record never holds an invalid value only because the reader reads what the validator passed).</li>
 * </ol>
 */
public final class Review4 {
    private Review4() {}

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
        System.out.println("== 1. probes (" + Probes4.ALL.size() + ")");
        probes();
        System.out.println("== 2. the examples of section 11 (m4-*) and the four replaced patches");
        examples(root);
        System.out.println("== 3. the consumers stop on a construct of M4 and run without one");
        consumers(root);
        System.out.println("== 4. the structurer on the block forms of M4 (the guard of M4-T1a/b, which M4-T1c removed)");
        structurer();
        structurerRound2();
        System.out.println("== 5. records of M4 that the constructors let through: written, and refused by the rule");
        records();
        System.out.println(fails == 0 ? "M4-T1a review tools: all ok" : "M4-T1a review tools: " + fails + " FAILED");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- 1. probes ----

    static void probes() {
        int n = 0;
        for (Probes.Probe p : Probes4.ALL) {
            String f = Review.probe(p);
            if (f == null) {
                n++;
            } else {
                fail((p.name().startsWith("FINDING") ? "FINDING " : "probe: ") + p.name() + ": " + f);
            }
        }
        ok(n + " of " + Probes4.ALL.size() + " probes give the verdict of the text");
    }

    // ---- 2. the examples ----

    static void examples(Path root) throws Exception {
        Path valid = root.resolve("frontend/ir/src/test/resources/ir/valid");
        int n = 0;
        for (String name : List.of("m4-objects", "m4-dispatch", "m4-throw", "m4-args", "m4-refused")) {
            byte[] bytes = Files.readAllBytes(valid.resolve(name + ".json"));
            var errors = IrValidator.validate(bytes);
            if (!errors.isEmpty()) {
                fail("example " + name + " is not valid: " + errors.get(0));
                continue;
            }
            byte[] canon = Canon2.write(Json2.parse(bytes));
            if (!Arrays.equals(bytes, canon)) {
                fail("example " + name + " is not the bytes of section 9 (Canon2): " + Fuzz.firstDiff(bytes, canon));
                continue;
            }
            Ir.Document doc = IrReader.read(bytes);
            byte[] out = IrWriter.write(doc);
            if (!Arrays.equals(bytes, out)) {
                fail("example " + name + " is not what IrWriter writes from its records: " + Fuzz.firstDiff(bytes, out));
                continue;
            }
            if (!doc.equals(IrReader.read(out))) {
                fail("example " + name + " reads back to other records");
                continue;
            }
            n++;
        }
        ok(n + " of 5 examples: canonical under section 9 (Canon2) and under IrWriter, stable under a round trip");
        // the four patches of 10a and 10b that stop being violations under M4 (section 0): two valid documents, two V-SYN-2
        String calls = Files.readString(valid.resolve("m2-calls.json"), StandardCharsets.UTF_8);
        String arrays = Files.readString(valid.resolve("m3-arrays.json"), StandardCharsets.UTF_8);
        String nw = Files.readString(valid.resolve("m3-new.json"), StandardCharsets.UTF_8);
        expect("the third patch of V-CALL-1 (m2-calls: the target p.A#flag(Z)I) is a valid document under M4", setTarget(calls, 0, "p.A#flag(Z)I"), null);
        expect("the patch of V-CALL-1 in 10b (m3-arrays: a call of fill([II)V) is a valid document under M4", insertFirst(arrays, 2, "{\"k\":\"call\",\"target\":\"p.A#fill([II)V\",\"args\":[{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}},{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}]}"), null);
        expect("the first patch of V-KIND-1 in 10b (m3-arrays: the place kind field) breaks V-SYN-2 under M4", arrays.replaceFirst("\"k\":\"elem\"", "\"k\":\"field\""), "V-SYN-2");
        expect("the second patch of V-KIND-1 in 10b (m3-new: the expression kind new) breaks V-SYN-2 under M4", nw.replaceFirst("\"k\":\"newarray\"", "\"k\":\"new\""), "V-SYN-2");
    }

    /** {@code set /methods/i/body/0/value/target}. */
    static String setTarget(String doc, int method, String target) throws Json2.Refused {
        var tree = Json2.parse(doc.getBytes(StandardCharsets.UTF_8));
        var m = (Json2.Obj) ((Json2.Arr) ((Json2.Obj) tree).members().get("methods")).items().get(method);
        var s = (Json2.Obj) ((Json2.Arr) m.members().get("body")).items().get(0);
        var v = (Json2.Obj) s.members().get("value");
        String old = ((Json2.Str) v.members().get("target")).value();
        // the first body statement of the method, in the text: replace the first occurrence of its target after the method's id
        int at = doc.indexOf("\"id\": \"" + ((Json2.Str) m.members().get("id")).value() + "\"");
        int t = doc.indexOf("\"target\":\"" + old + "\"", at);
        return doc.substring(0, t) + "\"target\":\"" + target + "\"" + doc.substring(t + ("\"target\":\"" + old + "\"").length());
    }

    /** {@code insert /methods/i/body/0 <stmt>}. */
    static String insertFirst(String doc, int method, String stmt) throws Json2.Refused {
        var tree = Json2.parse(doc.getBytes(StandardCharsets.UTF_8));
        var m = (Json2.Obj) ((Json2.Arr) ((Json2.Obj) tree).members().get("methods")).items().get(method);
        int at = doc.indexOf("\"id\": \"" + ((Json2.Str) m.members().get("id")).value() + "\"");
        int b = doc.indexOf("\"body\": [\n", at) + "\"body\": [\n".length();
        return doc.substring(0, b) + "        " + stmt + ",\n" + doc.substring(b);
    }

    static void expect(String what, String doc, String rule) {
        var errors = IrValidator.validate(doc.getBytes(StandardCharsets.UTF_8));
        if (rule == null) {
            if (errors.isEmpty()) {
                ok(what);
            } else {
                fail(what + ": " + errors);
            }
        } else if (errors.stream().anyMatch(e -> e.rule().equals(rule))) {
            ok(what);
        } else {
            fail(what + ": got " + errors);
        }
    }

    // ---- 3. the consumers ----

    /**
     * {@code checkerTask} is the task the checker must stop with, or null: since M4-T1d the checker handles the objects (classes, fields, new,
     * throw) and gives a verdict, and since M4-T2b the calls of M4 too (summaries and call sites), so it stops on none of these documents.
     * {@code emitterTask} is the task the emitter must stop with, or null: until M4-T4b it stopped on every one of them naming M4-T4b; since
     * M4-T4b's reviewer step (docs/naming.md, "Objects, calls and exceptions (M4)" and "Which methods") it writes each document, a function for
     * every method the checker accepts and none for another, and the overloads of m4-objects have names (the suffix of M4).
     */
    record Guard(String name, byte[] bytes, String checkerTask, String emitterTask) {}

    /** The {@code checkerTask} of a document that the checker judges and gives no manifest, for an overload that docs/naming.md cannot name yet. */
    static final String NAMING = "naming (docs/naming.md, M4-T4a)";

    static void consumers(Path root) throws Exception {
        Path valid = root.resolve("frontend/ir/src/test/resources/ir/valid");
        List<Guard> guards = new ArrayList<>();
        // since M4-T2b the checker gets as far as the names of m4-objects, whose overloaded constructors docs/naming.md (letters Z, I, J until
        // M4-T4a) cannot name: a document with a name that the text refuses has no manifest (docs/ownership.md section 8, `lean`)
        guards.add(new Guard("m4-objects", Files.readAllBytes(valid.resolve("m4-objects.json")), null, null));
        guards.add(new Guard("m4-dispatch", Files.readAllBytes(valid.resolve("m4-dispatch.json")), null, null));
        guards.add(new Guard("m4-throw", Files.readAllBytes(valid.resolve("m4-throw.json")), null, null));
        guards.add(new Guard("m4-args (calls alone: an array, a Z, a B, a void)", Files.readAllBytes(valid.resolve("m4-args.json")), null, null));
        // each construct alone, in a document that has nothing else of M4
        guards.add(new Guard("a throw of a predefined class alone", Probes.utf8(Probes4.docC(null, Probes.f("", Probes4.thr("java.lang.RuntimeException")))), null, null));
        guards.add(new Guard("a call of a void static callee alone", Probes.utf8(Probes4.docC(null, Probes.f("", Probes.call("p.A#v(I)V", Probes.A) + "," + Probes.RET_A), Probes.lifted("p.A#v(I)V", Probes.param("a", "I"), "V", "", Probes.RET_VOID, null))), null, null));
        guards.add(new Guard("a call of a callee with a Z parameter alone", Probes.utf8(Probes4.docC(null, Probes.f("", Probes.assign("a", Probes.call("p.A#z(Z)I", Probes.A)) + "," + Probes.RET_A), Probes.lifted("p.A#z(Z)I", Probes.param("p", "Z"), "I", Probes.local("t", "I"), Probes.assign("t", Probes.conv("ofBool", Probes.load("p"))) + "," + Probes.ret(Probes.load("t")), null))), null, null));
        guards.add(new Guard("a call of a callee that returns B alone", Probes.utf8(Probes4.docC(null, Probes.lifted("p.A#b(I)B", Probes.param("a", "I"), "B", "", Probes.ret(Probes.conv("toByte", Probes.A)), null), Probes.f("", Probes.call("p.A#b(I)B", Probes.A) + "," + Probes.RET_A))), null, null));
        guards.add(new Guard("a call of a callee with an array parameter alone", Probes.utf8(Probes4.docC(null, Probes.f("", Probes.call("p.A#g([II)I", Probes.cst("[I", "null"), Probes.A) + "," + Probes.RET_A), Probes.g("", Probes.RET_0))), null, null));
        guards.add(new Guard("a class type as a parameter alone", Probes.utf8(Probes4.docC(Probes4.cls("p.A", "final", "java.lang.Object"), Probes.lifted("p.A#id(Lp/A;)I", Probes.param("a", "Lp/A;"), "I", "", Probes.RET_0, null))), null, null));
        guards.add(new Guard("a class type as a local, assigned a null const, alone", Probes.utf8(Probes4.docC(Probes4.cls("p.A", "final", "java.lang.Object"), Probes.f(Probes.local("t", "Lp/A;"), Probes.assign("t", Probes4.nul("p.A")) + "," + Probes.RET_A))), null, null));
        // round 2: finding 1's document (a const of a predefined class's type) is refused now, as Probes4 says; the guard's shape
        // (a null const of a class type in an if's condition, no class-typed parameter or local) stays, with a record for the class
        guards.add(new Guard("a null const of a class type as the arg of an if's nullcmp and nothing else of M4 (round 2)", Probes.utf8(Probes4.docC(Probes4.A_REC, Probes.f("", Probes.iff(Probes.nullcmp("isnull", Probes4.nul("p.A")), Probes.RET_0, "") + "," + Probes.RET_A))), null, null));
        int n = 0;
        for (Guard g : guards) {
            String f = guard(g);
            if (f == null) {
                n++;
            } else {
                fail("consumer: " + g.name() + ": " + f);
            }
        }
        ok(n + " of " + guards.size() + " documents with a construct of M4 are judged by the checker (objects since M4-T1d, calls since M4-T2b) and written by the emitter, a function for each method the checker accepts and none for another (since M4-T4b)");
        // and the documents with none run as before
        int ran = 0;
        for (String name : List.of("m4-refused", "m3-arrays", "m2-calls", "add")) {
            byte[] bytes = Files.readAllBytes(valid.resolve(name + ".json"));
            try {
                OwnChecker.check(bytes);
                LeanEmitter.emit(IrReader.read(bytes));
                ran++;
            } catch (NodeNotHandled e) {
                fail("consumer: " + name + " has no construct of M4 and a consumer stopped: " + e.getMessage());
            } catch (Exception e) {
                fail("consumer: " + name + ": " + e);
            }
        }
        ok(ran + " of 4 documents without a construct of M4 (m4-refused: the four codes in refused methods) are checked and emitted");
    }

    /** The failure of a guard, or null: both consumers stop with the task named, and no verdict comes out. */
    static String guard(Guard g) {
        var errors = IrValidator.validate(g.bytes());
        if (!errors.isEmpty()) {
            return "the document is not valid: " + errors.get(0);
        }
        achates.own.Checked checked = null;
        try {
            checked = OwnChecker.check(g.bytes());
            if (g.checkerTask() != null) {
                return "the checker gave a verdict (" + checked.getClass().getSimpleName() + ")";
            }
        } catch (achates.own.OwnException e) {
            if (g.checkerTask() != NAMING || e.getMessage() == null || !e.getMessage().contains("overload suffix")) {
                return "the checker failed otherwise: " + e;
            }
        } catch (NodeNotHandled e) {
            if (g.checkerTask() == null) {
                return "the checker stopped with " + e.consumer() + " / " + e.task() + " on a document with objects and no call of M4, which it judges since M4-T1d: " + e.getMessage();
            }
            if (!e.task().equals(g.checkerTask()) || !e.consumer().equals("the checker") || !e.getMessage().contains(g.checkerTask())) {
                return "the checker stopped with " + e.consumer() + " / " + e.task() + ", not the checker / " + g.checkerTask() + ": " + e.getMessage();
            }
        } catch (Exception e) {
            return "the checker failed otherwise: " + e;
        }
        try {
            var emitted = LeanEmitter.emit(IrReader.read(g.bytes()));
            if (g.emitterTask() != null) return "the emitter wrote Lean (" + emitted.getClass().getSimpleName() + ")";
            // M4-T4b: the functions written are the methods the checker accepts, exactly
            java.util.Set<String> wrote = new java.util.TreeSet<>(), accepted = new java.util.TreeSet<>();
            for (var m : emitted.methods()) wrote.add(m.id());
            for (var e : checked.manifest().methods()) if (e instanceof achates.own.Manifest.Accepted) accepted.add(e.id());
            if (!wrote.equals(accepted)) return "the emitter wrote functions for " + wrote + ", the checker accepts " + accepted;
            return null;
        } catch (NodeNotHandled e) {
            if (g.emitterTask() == null) return "the emitter stopped with " + e.consumer() + " / " + e.task() + " on a document it writes since M4-T4b";
            if (!e.task().equals(g.emitterTask()) || !e.consumer().equals("the emitter")) {
                return "the emitter stopped with " + e.consumer() + " / " + e.task() + ", not the emitter / " + g.emitterTask();
            }
        } catch (Exception e) {
            return "the emitter failed otherwise: " + e;
        }
        return null;
    }

    // ---- 4. the structurer ----

    static Ir.Param p(String n, String t) {
        return new Ir.Param(n, Ir.Type.valueOf(t), false, false);
    }

    static Ir.Expr cst(int v) {
        return new Ir.Const(Ir.Type.I, Integer.toString(v));
    }

    static Ir.Expr ld(String n) {
        return new Ir.Load(new Ir.LocalPlace(n));
    }

    static BlockForm.Block block(int n, List<Ir.Code> statements, BlockForm.Terminator t) {
        return new BlockForm.Block(n, n * 3, Optional.empty(), statements, t);
    }

    static BlockForm.Lifted one(String id, List<Ir.Param> params, String ret, List<Ir.Local> locals, List<Ir.Code> statements) {
        return new BlockForm.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(Ir.Type.valueOf(ret), false, false), locals, List.of(block(0, statements, new BlockForm.Exit())));
    }

    /**
     * Section 4, since the review of M4-T1c (round 2, 2026-10-06): M4-T1c removed the structurer's guard on purpose (plan/M4-tasks.md,
     * M4-T1c, "The structurer, where these reach it"; decision "M4-plan", item 3), so the probes that once asked for NodeNotHandled
     * naming M4-T1c now ask that the structurer structures each form into a lifted method and keeps the construct of M4 in it (a throw,
     * a class type, a field place, a new, a null const of a class type). The forms are the same as in rounds 1 and 2 of M4-T1a's review.
     */
    static void structurer() {
        Ir.Return ret0 = new Ir.Return(cst(0), Optional.empty());
        handles("a block with a throw", one("p.A#f()I", List.of(), "I", List.of(), List.of(new Ir.Throw("java.lang.RuntimeException", Optional.empty()))), "\"k\":\"throw\"");
        handles("a parameter of a class type", one("p.A#f(Lp/A;)I", List.of(p("a", "Lp/A;")), "I", List.of(), List.of(ret0)), "\"type\":\"Lp/A;\"");
        handles("a return of a class type", one("p.A#f()Lp/A;", List.of(), "Lp/A;", List.of(), List.of(new Ir.Return(new Ir.Const(Ir.Type.valueOf("Lp/A;"), "null"), Optional.empty()))), "\"type\":\"Lp/A;\"");
        handles("a local of a class type", one("p.A#f()I", List.of(), "I", List.of(new Ir.Local("t", Ir.Type.valueOf("Lp/A;"))), List.of(new Ir.Assign("t", new Ir.Const(Ir.Type.valueOf("Lp/A;"), "null"), Optional.empty()), ret0)), "\"type\":\"Lp/A;\"");
        handles("a store to a field place (its base a local of type I: the structurer reads the place, not the types)", one("p.A#f(I)I", List.of(p("a", "I")), "I", List.of(), List.of(new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("a"), "p.A", "x"), cst(1), Optional.empty()), ret0)), "\"k\":\"field\"");
        handles("a load of a field place", one("p.A#f(I)I", List.of(p("a", "I")), "I", List.of(new Ir.Local("t", Ir.Type.I)), List.of(new Ir.Assign("t", new Ir.Load(new Ir.FieldPlace(new Ir.LocalPlace("a"), "p.A", "x")), Optional.empty()), ret0)), "\"k\":\"field\"");
        handles("a new, assigned to a local of type I", one("p.A#f()I", List.of(), "I", List.of(new Ir.Local("t", Ir.Type.I)), List.of(new Ir.Assign("t", new Ir.New("p.A"), Optional.empty()), ret0)), "\"k\":\"new\"");
        handles("a new as an argument of a call (where V-HEAP-1 forbids it: the structurer is not the validator)", one("p.A#f()I", List.of(), "I", List.of(), List.of(new Ir.CallStmt(new Ir.Call("p.A#g(I)I", List.of(new Ir.New("p.A"))), Optional.empty()), ret0)), "\"k\":\"new\"");
        handles("a throw in the second of two blocks (an arm that ends in a throw, as a return does: section 13)", new BlockForm.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(p("a", "I")), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(
                block(0, List.of(), new BlockForm.Branch(new Ir.Cmp(Ir.CmpOp.icmpeq, ld("a"), cst(0)), 1, 2, Optional.empty())),
                block(1, List.of(new Ir.Throw("java.lang.IllegalArgumentException", Optional.empty())), new BlockForm.Exit()),
                block(2, List.of(ret0), new BlockForm.Exit()))), "\"k\":\"throw\"");
        // calls alone: the two methods are structured into a valid document, as before
        BlockForm.Lifted fill = one("p.A#fill([II)V", List.of(p("a", "[I"), p("v", "I")), "V", List.of(), List.of(new Ir.ReturnVoid(Optional.empty())));
        BlockForm.Lifted caller = one("p.A#f(I)I", List.of(p("a", "I")), "I", List.of(),
                List.of(new Ir.CallStmt(new Ir.Call("p.A#fill([II)V", List.of(new Ir.Const(Ir.Type.valueOf("[I"), "null"), ld("a"))), Optional.empty()), ret0));
        try {
            Ir.Document doc = Structurer.structure(List.of(caller, fill));
            if (doc.methods().size() == 2 && doc.methods().get(0) instanceof Ir.Lifted l && l.code().get(0) instanceof Ir.CallStmt) {
                ok("structurer: a caller of fill([II)V (an array and a void: calls alone) is structured into a valid document");
            } else {
                fail("structurer: the caller of fill([II)V came out otherwise: " + doc);
            }
        } catch (Throwable e) {
            fail("structurer: the caller of fill([II)V, which has no object of M4, was not structured: " + e);
        }
        // Finding 2 of round 1 was that the guard read the statements and not the terminators; now a null const of a class type in a
        // branch's condition is structured like any other condition, with a class that has a record and with a predefined class.
        for (String c : List.of("p.A", "java.lang.NullPointerException")) {
            BlockForm.Lifted m = new BlockForm.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(p("a", "I")), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(
                    block(0, List.of(), new BlockForm.Branch(new Ir.NullCmp(Ir.NullOp.isnull, new Ir.Const(Ir.Type.valueOf("L" + c.replace('.', '/') + ";"), "null")), 1, 2, Optional.empty())),
                    block(1, List.of(new Ir.Return(cst(1), Optional.empty())), new BlockForm.Exit()),
                    block(2, List.of(ret0), new BlockForm.Exit())));
            handles("a null const of " + c + " in a branch's condition", m, "\"value\":\"null\"");
        }
    }

    /** A block form {@code p.A#f(I)I}: a first block with no statements and the terminator {@code t}, then {@code rest}. */
    static BlockForm.Lifted headed(BlockForm.Terminator t, BlockForm.Block... rest) {
        List<BlockForm.Block> blocks = new ArrayList<>();
        blocks.add(block(0, List.of(), t));
        blocks.addAll(List.of(rest));
        return new BlockForm.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(p("a", "I")), new Ir.Ret(Ir.Type.I, false, false), List.of(), blocks);
    }

    /** The forms of round 2 of M4-T1a's review (the expressions of the terminators, at their edges): structured, with the construct kept; and two terminators with no object. */
    static void structurerRound2() {
        Ir.Return ret0 = new Ir.Return(cst(0), Optional.empty());
        Ir.Place fieldX = new Ir.FieldPlace(new Ir.LocalPlace("a"), "p.A", "x");
        BlockForm.Block ret1 = block(1, List.of(new Ir.Return(cst(1), Optional.empty())), new BlockForm.Exit());
        BlockForm.Block retZ = block(2, List.of(ret0), new BlockForm.Exit());
        handles("round 2: a field load as a switch's selector", headed(new BlockForm.Switch(new Ir.Load(fieldX), List.of(new BlockForm.Key(1, 1)), 2, Optional.empty()), ret1, retZ), "\"k\":\"field\"");
        handles("round 2: a field load under a binop in a switch's selector", headed(new BlockForm.Switch(new Ir.Binop(Ir.BinOp.iadd, new Ir.Load(fieldX), cst(1)), List.of(new BlockForm.Key(1, 1)), 2, Optional.empty()), ret1, retZ), "\"k\":\"field\"");
        handles("round 2: a field load as the right operand of a branch's cmp", headed(new BlockForm.Branch(new Ir.Cmp(Ir.CmpOp.icmpeq, ld("a"), new Ir.Load(fieldX)), 1, 2, Optional.empty()), ret1, retZ), "\"k\":\"field\"");
        handles("round 2: a field place under an elem place in a branch's nullcmp", headed(new BlockForm.Branch(new Ir.NullCmp(Ir.NullOp.notnull, new Ir.Load(new Ir.ElemPlace(fieldX, cst(0)))), 1, 2, Optional.empty()), ret1, retZ), "\"k\":\"field\"");
        handles("round 2: a new as the arg of a branch's nullcmp", headed(new BlockForm.Branch(new Ir.NullCmp(Ir.NullOp.isnull, new Ir.New("p.A")), 1, 2, Optional.empty()), ret1, retZ), "\"k\":\"new\"");
        handles("round 2: a null const of a class type in a switch's selector", headed(new BlockForm.Switch(new Ir.Const(Ir.Type.valueOf("Lp/A;"), "null"), List.of(new BlockForm.Key(1, 1)), 2, Optional.empty()), ret1, retZ), "\"value\":\"null\"");
        handles("round 2: a null const of a class type in the branch of the third block, after two blocks without an object",
                headed(new BlockForm.Branch(new Ir.Cmp(Ir.CmpOp.icmpeq, ld("a"), cst(0)), 1, 2, Optional.empty()),
                        ret1,
                        block(2, List.of(), new BlockForm.Branch(new Ir.NullCmp(Ir.NullOp.isnull, new Ir.Const(Ir.Type.valueOf("Lp/A;"), "null")), 3, 4, Optional.empty())),
                        block(3, List.of(new Ir.Return(cst(2), Optional.empty())), new BlockForm.Exit()),
                        block(4, List.of(ret0), new BlockForm.Exit())), "\"value\":\"null\"");
        // and a branch and a switch with no object are structured as before, into a valid document
        for (BlockForm.Terminator t : List.<BlockForm.Terminator>of(
                new BlockForm.Branch(new Ir.Cmp(Ir.CmpOp.icmpeq, ld("a"), cst(0)), 1, 2, Optional.empty()),
                new BlockForm.Switch(ld("a"), List.of(new BlockForm.Key(1, 1)), 2, Optional.empty()))) {
            String what = t.getClass().getSimpleName().toLowerCase();
            try {
                Ir.Document doc = Structurer.structure(List.of(headed(t, ret1, retZ)));
                if (doc.methods().size() == 1 && doc.methods().get(0) instanceof Ir.Lifted) {
                    ok("structurer: round 2: a " + what + " on the parameter (no object) is structured into a valid document");
                } else {
                    fail("structurer: round 2: a " + what + " on the parameter came out otherwise: " + doc);
                }
            } catch (Throwable e) {
                fail("structurer: round 2: a " + what + " on the parameter, which has no object of M4, was not structured: " + e);
            }
        }
    }

    // ---- 5. records ----

    record Bad(String what, String rule, Ir.Document doc) {}

    static Ir.Lifted lifted(String id, List<Ir.Param> params, String ret, List<Ir.Local> locals, List<? extends Ir.Code> code) {
        return new Ir.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(Ir.Type.valueOf(ret), false, false), locals, code);
    }

    static Ir.ClassRecord rec(String name, Ir.ClassKind kind, String sup, Ir.FieldRecord... fields) {
        return new Ir.ClassRecord(name, kind, sup, List.of(fields));
    }

    static void records() {
        Ir.Return ret0 = new Ir.Return(cst(0), Optional.empty());
        Ir.ClassRecord a = rec("p.A", Ir.ClassKind.FINAL, "java.lang.Object", new Ir.FieldRecord("x", "I", false, false, false));
        Ir.Lifted get = lifted("p.A#get()I", List.of(p("this", "Lp/A;")), "I", List.of(new Ir.Local("t", Ir.Type.I)),
                List.of(new Ir.CheckNonNull(new Ir.LocalPlace("this"), Optional.empty()), new Ir.Assign("t", new Ir.Load(new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.A", "x")), Optional.empty()), new Ir.Return(ld("t"), Optional.empty())));
        List<Bad> bads = List.of(
                new Bad("a field place whose base is an elem place", "V-FIELD-1", new Ir.Document(List.of(lifted("p.A#f([II)I", List.of(p("a", "[I"), p("i", "I")), "I", List.of(new Ir.Local("t", Ir.Type.I)),
                        List.of(new Ir.CheckNonNull(new Ir.LocalPlace("a"), Optional.empty()), new Ir.CheckIndex(new Ir.LocalPlace("a"), ld("i"), Optional.empty()),
                                new Ir.Assign("t", new Ir.Load(new Ir.FieldPlace(new Ir.ElemPlace(new Ir.LocalPlace("a"), ld("i")), "p.A", "x")), Optional.empty()), new Ir.Return(ld("t"), Optional.empty())))), List.of(a))),
                new Bad("a throw of a class that is not a class name", "V-THROW-1", new Ir.Document(List.of(lifted("p.A#f()I", List.of(), "I", List.of(), List.of(new Ir.Throw("java/lang/RuntimeException", Optional.empty())))))),
                new Bad("a new of a class with no record", "V-NEW-2", new Ir.Document(List.of(lifted("p.A#f()I", List.of(), "I", List.of(new Ir.Local("t", Ir.Type.valueOf("Lp/B;"))), List.of(new Ir.Assign("t", new Ir.New("p.B"), Optional.empty()), ret0))), List.of(a))),
                new Bad("a field record of type V", "V-CLS-1", new Ir.Document(List.of(get), List.of(rec("p.A", Ir.ClassKind.FINAL, "java.lang.Object", new Ir.FieldRecord("x", "V", false, false, false))))),
                new Bad("a field record with nullable true", "V-FLAG-1", new Ir.Document(List.of(get), List.of(rec("p.A", Ir.ClassKind.FINAL, "java.lang.Object", new Ir.FieldRecord("x", "I", false, true, false))))),
                new Bad("two class records of one name", "V-CLS-1", new Ir.Document(List.of(get), List.of(a, a))),
                new Bad("class records out of order", "V-CLS-1", new Ir.Document(List.of(get), List.of(rec("p.B", Ir.ClassKind.FINAL, "java.lang.Object"), a))),
                new Bad("a record that nothing names", "V-CLS-2", new Ir.Document(List.of(lifted("p.A#f()I", List.of(), "I", List.of(), List.of(ret0))), List.of(a))),
                new Bad("a dispatch on a call of a static method", "V-CALL-3", new Ir.Document(List.of(lifted("p.A#f()I", List.of(), "I", List.of(new Ir.Local("t", Ir.Type.I)), List.of(new Ir.AssignCall("t", new Ir.Call("p.A#g()I", List.of(), Optional.of(Ir.Dispatch.exact)), Optional.empty()), new Ir.Return(ld("t"), Optional.empty()))), lifted("p.A#g()I", List.of(), "I", List.of(), List.of(ret0))))),
                new Bad("a call of an instance method with no dispatch", "V-CALL-3", new Ir.Document(List.of(get, lifted("p.A#go()I", List.of(p("this", "Lp/A;")), "I", List.of(new Ir.Local("t", Ir.Type.I)), List.of(new Ir.CheckNonNull(new Ir.LocalPlace("this"), Optional.empty()), new Ir.AssignCall("t", new Ir.Call("p.A#get()I", List.of(ld("this"))), Optional.empty()), new Ir.Return(ld("t"), Optional.empty())))), List.of(a))),
                new Bad("a const of a class type with a decimal value", "V-CONST-1", new Ir.Document(List.of(lifted("p.A#f()I", List.of(), "I", List.of(new Ir.Local("t", Ir.Type.valueOf("Lp/A;"))), List.of(new Ir.Assign("t", new Ir.Const(Ir.Type.valueOf("Lp/A;"), "0"), Optional.empty()), ret0))), List.of(a))),
                new Bad("a store to a field with a value of the wrong type", "V-STORE-1", new Ir.Document(List.of(lifted("p.A#set()V", List.of(p("this", "Lp/A;")), "V", List.of(), List.of(new Ir.CheckNonNull(new Ir.LocalPlace("this"), Optional.empty()), new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.A", "x"), new Ir.Const(Ir.Type.J, "1"), Optional.empty()), new Ir.ReturnVoid(Optional.empty())))), List.of(a))),
                new Bad("a statement after a throw", "V-BODY-1", new Ir.Document(List.of(lifted("p.A#f()I", List.of(), "I", List.of(), List.of(new Ir.Throw("java.lang.RuntimeException", Optional.empty()), ret0))))));
        int n = 0;
        for (Bad b : bads) {
            byte[] out;
            try {
                out = IrWriter.write(b.doc());
            } catch (RuntimeException e) {
                fail("records: " + b.what() + ": the writer refuses it (" + e + ") where the validator should name " + b.rule());
                continue;
            }
            var errors = IrValidator.validate(out);
            if (errors.stream().anyMatch(e -> e.rule().equals(b.rule()))) {
                n++;
            } else {
                fail("records: " + b.what() + ": expected " + b.rule() + ", got " + errors);
            }
        }
        ok(n + " of " + bads.size() + " record values the text forbids are written and refused by the rule");
    }

    /**
     * The structurer structures {@code m} into a lifted method whose text holds {@code keeps} (the construct of M4 is kept, not dropped);
     * a {@code NodeNotHandled} is the guard that M4-T1c removed, and any other failure is a failure.
     */
    static void handles(String what, BlockForm.Method m, String keeps) {
        try {
            Ir.Method out = Structurer.structure(m);
            String text = out instanceof Ir.Lifted ? new String(IrWriter.write(new Ir.Document(List.of(out), List.of())), StandardCharsets.UTF_8) : out.toString();
            if (out instanceof Ir.Lifted && text.contains(keeps)) {
                ok("structurer: " + what + " is structured and keeps " + keeps);
            } else {
                fail("structurer: " + what + " came out otherwise (wanted " + keeps + "): " + text.replace("\n", " ").replaceAll(" +", " "));
            }
        } catch (NodeNotHandled e) {
            fail("structurer: " + what + " stops it with NodeNotHandled (" + e.consumer() + " / " + e.task() + "): the guard M4-T1c removed is back");
        } catch (Throwable e) {
            fail("structurer: " + what + " was not structured: " + e);
        }
    }
}
