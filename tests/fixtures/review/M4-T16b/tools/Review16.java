package review;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.EnumMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.LineNumberNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;

/**
 * The driver of the M4-T16b review set (docs/reviews/M4-T16b.md). Usage: {@code java review.Review16 <repo root> [--deep]}.
 *
 * <ol>
 * <li>The probes of Probes16 through Review.probe of the M3-R2 set.</li>
 * <li>The example m4-leaf: the bytes of section 9 (Canon2) and of IrWriter, a round trip; and its records and its two bodies
 * against the class files of the source printed with it in section 11, compiled with the pinned javac and read with ASM.</li>
 * <li>The reach of V-CLS-2 as 10c states it (ClassSet16.reach, TEXT) against the validator on random records of any shape:
 * the records the validator reports as reached from nothing are exactly those the reading leaves unreached. Then the power of
 * those records: each other reading (the brief's plain form, no closure of rule 4, rule 4 from an abstract record, a rule 4
 * record that is no root) disagrees with the validator on some of them.</li>
 * <li>The class set of 2.6 (ClassSet16.classSet) on random universes of analysed classes: the document the lifter must write is
 * valid, every record of it is reached, and the leaf shape is honest in it (a member of kind class with super java.lang.Object
 * that no record names as super has no analysed subclass, writable or not); and the records the lifter must not write (a
 * subclass of a member of kind abstract, interface or final, a subclass of an exception class, a class whose super is no
 * member) are refused when added. The one record the validator cannot miss is counted: a record reached by rule 4 alone that
 * is dropped leaves a valid document (the text says so; M4-T2a's review carries it).</li>
 * </ol>
 */
public final class Review16 {
    private Review16() {}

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
        int n = Integer.getInteger("inputs", deep ? 20000 : 3000);
        long seed = Long.getLong("seed", 20261006L);
        System.out.println("== 1. probes (" + Probes16.ALL.size() + ")");
        probes();
        System.out.println("== 2. the example m4-leaf of section 11");
        example(root);
        System.out.println("== 3. the reach of V-CLS-2 (10c) against the validator on " + n + " random documents");
        reach(n, seed);
        System.out.println("== 4. the class set of 2.6 on " + n + " random universes: the documents the lifter must write, and those it must not");
        universes(n, seed);
        System.out.println(fails == 0 ? "M4-T16b review tools: all ok" : "M4-T16b review tools: " + fails + " FAILED");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- 1. probes ----

    static void probes() {
        int n = 0;
        for (Probes.Probe p : Probes16.ALL) {
            String f = Review.probe(p);
            if (f == null) {
                n++;
            } else {
                fail("probe: " + p.name() + ": " + f);
            }
        }
        ok(n + " of " + Probes16.ALL.size() + " probes give the verdict of the text");
    }

    // ---- 2. the example ----

    static void example(Path root) throws Exception {
        Path valid = root.resolve("frontend/ir/src/test/resources/ir/valid/m4-leaf.json");
        byte[] bytes = Files.readAllBytes(valid);
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) {
            fail("m4-leaf is not valid: " + errors.get(0));
            return;
        }
        byte[] canon = Canon2.write(Json2.parse(bytes));
        if (!Arrays.equals(bytes, canon)) {
            fail("m4-leaf is not the bytes of section 9 (Canon2): " + Fuzz.firstDiff(bytes, canon));
        }
        Ir.Document doc = IrReader.read(bytes);
        byte[] out = IrWriter.write(doc);
        if (!Arrays.equals(bytes, out)) {
            fail("m4-leaf is not what IrWriter writes from its records: " + Fuzz.firstDiff(bytes, out));
        } else if (!doc.equals(IrReader.read(out))) {
            fail("m4-leaf reads back to other records");
        } else {
            ok("m4-leaf: valid, canonical under section 9 (Canon2) and under IrWriter, stable under a round trip");
        }
        // the example in the text is the file
        String spec = Files.readString(root.resolve("docs/ir-spec.md"));
        int at = spec.indexOf("<!-- example-m4: valid/m4-leaf -->");
        if (at < 0) {
            fail("docs/ir-spec.md has no example marker for m4-leaf");
            return;
        }
        int js = spec.indexOf("```json\n", at) + 8;
        int je = spec.indexOf("\n```", js);
        String inText = spec.substring(js, je) + "\n";
        if (!inText.equals(new String(bytes, StandardCharsets.UTF_8))) {
            fail("the m4-leaf of section 11 differs from frontend/ir's valid/m4-leaf.json");
        } else {
            ok("m4-leaf: the text of section 11 is the file byte for byte");
        }
        // the source printed with it, compiled, against the records and the bodies
        int sm = spec.indexOf("<!-- source-m4: m4-leaf -->");
        int ss = spec.indexOf("```java\n", sm) + 8;
        int se = spec.indexOf("\n```", ss);
        String source = spec.substring(ss, se) + "\n";
        Path tmp = Files.createTempDirectory("m4-leaf");
        Path src = tmp.resolve("p/A.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, source);
        Path cls = tmp.resolve("cls");
        Files.createDirectories(cls);
        Process pr = new ProcessBuilder("javac", "-J-XX:ActiveProcessorCount=1", "-J-XX:TieredStopAtLevel=1", "--release", "21", "-g", "-d", cls.toString(), src.toString())
                .redirectErrorStream(true).start();
        String log = new String(pr.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (pr.waitFor() != 0) {
            fail("the source of m4-leaf does not compile: " + log);
            return;
        }
        Map<String, Ir.ClassRecord> records = new LinkedHashMap<>();
        for (Ir.ClassRecord r : doc.classes()) {
            records.put(r.name(), r);
        }
        List<String> seen = new ArrayList<>();
        int good = 0;
        for (String name : List.of("p.A$Base", "p.A$Sub", "p.A$Lone", "p.A")) {
            ClassNode cn = new ClassNode();
            new ClassReader(Files.readAllBytes(cls.resolve(name.replace('.', '/') + ".class"))).accept(cn, 0);
            String kind = (cn.access & Opcodes.ACC_INTERFACE) != 0 ? "interface" : (cn.access & Opcodes.ACC_ABSTRACT) != 0 ? "abstract" : (cn.access & Opcodes.ACC_FINAL) != 0 ? "final" : "class";
            String sup = cn.superName.replace('/', '.');
            Ir.ClassRecord r = records.get(name);
            if (name.equals("p.A")) {
                if (r != null) {
                    fail("p.A has a record, and no method names it");
                } else {
                    good++;
                }
                continue;
            }
            if (r == null) {
                fail("no record of " + name);
                continue;
            }
            List<String> fs = new ArrayList<>();
            for (FieldNode f : cn.fields) {
                if ((f.access & Opcodes.ACC_STATIC) == 0) {
                    fs.add(f.name + ":" + f.desc + ":" + ((f.access & Opcodes.ACC_FINAL) != 0));
                }
            }
            List<String> rs = new ArrayList<>();
            for (Ir.FieldRecord f : r.fields()) {
                rs.add(f.name() + ":" + f.type() + ":" + f.isFinal());
            }
            if (!r.kind().json().equals(kind) || !r.superName().equals(sup) || !fs.equals(rs)) {
                fail("the record of " + name + " is not the class file's: kind " + kind + " / " + r.kind().json() + ", super " + sup + " / " + r.superName() + ", fields " + fs + " / " + rs);
            } else {
                good++;
                seen.add(name);
            }
        }
        if (good == 4) {
            ok("m4-leaf: the three records are the class files' (kind, super, fields in order), and p.A has none");
        }
        // Sub's record is there because of Base alone: the class file says Sub extends Base, Base is of kind class, and no method names Sub
        ClassNode a = new ClassNode();
        new ClassReader(Files.readAllBytes(cls.resolve("p/A.class"))).accept(a, 0);
        int bodies = 0;
        for (MethodNode m : a.methods) {
            if (!m.name.startsWith("read")) {
                continue;
            }
            List<String> insns = new ArrayList<>();
            int line = -1;
            for (AbstractInsnNode in : m.instructions) {
                if (in instanceof LineNumberNode ln) {
                    line = ln.line;
                } else if (in instanceof VarInsnNode v) {
                    insns.add("aload" + v.var);
                } else if (in instanceof FieldInsnNode f) {
                    insns.add("getfield " + f.owner.replace('/', '.') + "." + f.name + ":" + f.desc);
                } else if (in.getOpcode() >= 0) {
                    insns.add("op" + in.getOpcode());
                }
            }
            String owner = m.name.equals("readBase") ? "p.A$Base.v:I" : "p.A$Lone.u:I";
            String param = m.name.equals("readBase") ? "b" : "l";
            if (!insns.equals(List.of("aload0", "getfield " + owner, "op" + Opcodes.IRETURN))) {
                fail(m.name + " is not aload_0; getfield; ireturn: " + insns);
                continue;
            }
            // the IR: check.nonnull(param), assign t1 = load field(param, class, name), return t1, each at the line
            Ir.Lifted lm = null;
            for (Ir.Method dm : doc.methods()) {
                if (dm instanceof Ir.Lifted l && l.id().startsWith("p.A#" + m.name + "(")) {
                    lm = l;
                }
            }
            if (lm == null || lm.code().size() != 3) {
                fail("no lifted " + m.name + " with three statements in m4-leaf");
                continue;
            }
            String fieldClass = owner.substring(0, owner.lastIndexOf('.'));
            String fieldName = owner.substring(owner.lastIndexOf('.') + 1, owner.indexOf(':'));
            boolean shape = lm.code().get(0) instanceof Ir.CheckNonNull c && c.place() instanceof Ir.LocalPlace lp && lp.name().equals(param) && c.line().orElse(-1) == line
                    && lm.code().get(1) instanceof Ir.Assign as && as.local().equals("t1") && as.value() instanceof Ir.Load ld && ld.place() instanceof Ir.FieldPlace fp
                    && fp.className().equals(fieldClass) && fp.name().equals(fieldName) && fp.base() instanceof Ir.LocalPlace bp && bp.name().equals(param) && as.line().orElse(-1) == line
                    && lm.code().get(2) instanceof Ir.Return rt && rt.value() instanceof Ir.Load l2 && l2.place() instanceof Ir.LocalPlace t1 && t1.name().equals("t1") && rt.line().orElse(-1) == line;
            if (!shape) {
                fail(m.name + ": the body of m4-leaf is not L32's for aload_0; getfield; ireturn at line " + line + ": " + lm.code());
            } else {
                bodies++;
            }
        }
        if (bodies == 2) {
            ok("m4-leaf: the two bodies are L32's translation of the class file's aload_0; getfield; ireturn, at the class file's lines");
        }
        Set<String> namedByMethods = new HashSet<>();
        for (Ir.Method dm : doc.methods()) {
            if (dm instanceof Ir.Lifted l) {
                for (Ir.Param p : l.params()) {
                    namedByMethods.add(p.type().toString());
                }
            }
        }
        if (namedByMethods.stream().anyMatch(t -> t.contains("Sub"))) {
            fail("a method of m4-leaf names p.A$Sub: its record would not be rule 4's alone");
        } else {
            ok("m4-leaf: no method names p.A$Sub, and its record is in classes (rule 4); no record names p.A$Lone as super (the leaf shape)");
        }
        delete(tmp);
    }

    static void delete(Path p) throws Exception {
        if (Files.isDirectory(p)) {
            try (var s = Files.list(p)) {
                for (Path c : s.toList()) {
                    delete(c);
                }
            }
        }
        Files.deleteIfExists(p);
    }

    // ---- 3. the reach of V-CLS-2 ----

    static final Pattern UNREACHED = Pattern.compile("^the record of (\\S+) is reached from no class");

    /** The records the validator reports as reached from nothing (V-CLS-2), or null when another error is in the way. */
    static Set<String> unreachedByValidator(String text, List<IrError> errors) {
        Set<String> out = new TreeSet<>();
        for (IrError e : errors) {
            if (e.rule().equals("V-CLS-2")) {
                Matcher m = UNREACHED.matcher(e.message());
                if (m.find()) {
                    out.add(m.group(1));
                } else {
                    return null;
                }
            } else if (!e.rule().equals("V-THROW-1")) {
                return null;
            }
        }
        return out;
    }

    static void reach(int n, long seed) {
        Random r = new Random(seed);
        int agree = 0;
        int withUnreached = 0;
        int withRuleFour = 0;
        Map<ClassSet16.Variant, Integer> disagree = new EnumMap<>(ClassSet16.Variant.class);
        for (int i = 0; i < n; i++) {
            Map<String, ClassSet16.Rec> recs = ClassSet16.randomRecords(r);
            List<String> names = new ArrayList<>(recs.keySet());
            List<String> named = new ArrayList<>();
            int k = 1 + r.nextInt(2);
            for (int j = 0; j < k; j++) {
                String c = names.get(r.nextInt(names.size()));
                if (!named.contains(c)) {
                    named.add(c);
                }
            }
            String text = ClassSet16.recordsDocument(recs, named);
            List<IrError> errors = IrValidator.validate(text.getBytes(StandardCharsets.UTF_8));
            Set<String> got = unreachedByValidator(text, errors);
            if (got == null) {
                fail("reach " + i + ": an error that is not V-CLS-2: " + errors + "\n" + text);
                continue;
            }
            Set<String> reached = ClassSet16.reach(recs, new HashSet<>(named), ClassSet16.Variant.TEXT);
            Set<String> want = new TreeSet<>(recs.keySet());
            want.removeAll(reached);
            if (!want.equals(got)) {
                fail("reach " + i + ": the text leaves unreached " + want + ", the validator reports " + got + "\n" + text);
                continue;
            }
            agree++;
            if (!want.isEmpty()) {
                withUnreached++;
            }
            Set<String> noFour = ClassSet16.reach(recs, new HashSet<>(named), ClassSet16.Variant.NO_CLOSURE);
            Set<String> plainReach = ClassSet16.reach(recs, new HashSet<>(named), ClassSet16.Variant.PLAIN);
            // a document where rule 4 reaches something: with no rule 4 at all, fewer records would be reached
            Set<String> none = reachWithoutRuleFour(recs, named);
            if (!none.equals(reached)) {
                withRuleFour++;
            }
            for (ClassSet16.Variant v : ClassSet16.Variant.values()) {
                if (v == ClassSet16.Variant.TEXT) {
                    continue;
                }
                Set<String> other = v == ClassSet16.Variant.NO_CLOSURE ? noFour : v == ClassSet16.Variant.PLAIN ? plainReach : ClassSet16.reach(recs, new HashSet<>(named), v);
                Set<String> wantOther = new TreeSet<>(recs.keySet());
                wantOther.removeAll(other);
                if (!wantOther.equals(got)) {
                    disagree.merge(v, 1, Integer::sum);
                }
            }
        }
        ok(agree + " of " + n + " random documents: the validator's V-CLS-2 records are exactly those the text leaves unreached (" + withUnreached + " with an unreached record, " + withRuleFour + " where rule 4 reaches a record)");
        for (ClassSet16.Variant v : ClassSet16.Variant.values()) {
            if (v == ClassSet16.Variant.TEXT) {
                continue;
            }
            int d = disagree.getOrDefault(v, 0);
            if (d == 0) {
                fail("power: the reading " + v + " agrees with the validator on every random document: the documents cannot tell it from the text");
            } else {
                ok("power: the reading " + v + " disagrees with the validator on " + d + " of the documents");
            }
        }
    }

    static Set<String> reachWithoutRuleFour(Map<String, ClassSet16.Rec> recs, List<String> named) {
        Map<String, ClassSet16.Rec> noSubs = new LinkedHashMap<>();
        for (var e : recs.entrySet()) {
            // the same records with every kind "class" turned into "final": rule 4 then applies nowhere, super and field types stay
            ClassSet16.Rec x = e.getValue();
            noSubs.put(e.getKey(), new ClassSet16.Rec(x.name(), x.kind().equals("class") ? "final" : x.kind(), x.sup(), x.fieldTypes()));
        }
        return ClassSet16.reach(noSubs, new HashSet<>(named), ClassSet16.Variant.TEXT);
    }

    // ---- 4. the class set of 2.6 on random universes ----

    static void universes(int n, long seed) {
        Random r = new Random(seed + 1);
        int docs = 0;
        int withRuleFourOnly = 0;
        int withUnwritable = 0;
        int withTaken = 0;
        int leafMembers = 0;
        int nonLeafMembers = 0;
        int mutantsRefused = 0;
        int mutants = 0;
        int dropped = 0;
        int droppedAccepted = 0;
        for (int i = 0; i < n; i++) {
            Map<String, ClassSet16.Cls> u = ClassSet16.randomUniverse(r);
            ClassSet16.Roots roots = ClassSet16.randomRoots(u, r);
            if (roots == null) {
                continue;
            }
            Set<String> unw = ClassSet16.unwritable(u);
            Set<String> set;
            try {
                set = ClassSet16.classSet(u, roots);
            } catch (IllegalArgumentException e) {
                fail("universe " + i + ": " + e.getMessage());
                continue;
            }
            // the refusals of section 7 in the same document: a parameter whose type is a class that is not an object class
            List<String> refusedTypes = new ArrayList<>();
            boolean dispatch = false;
            for (String c : u.keySet()) {
                if (!ClassSet16.objectClass(u, unw, c) && refusedTypes.size() < 3 && r.nextBoolean()) {
                    refusedTypes.add(c);
                }
                if (unw.contains(c) && set.contains(u.get(c).sup())) {
                    throw new IllegalStateException("an unwritable class below a member: the member is taken as unwritable (2.6), so it is no member");
                }
            }
            if (!unw.isEmpty()) {
                withUnwritable++;
                dispatch = r.nextBoolean();
            }
            String text = ClassSet16.document(u, roots, set, refusedTypes, dispatch);
            byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
            List<IrError> errors = IrValidator.validate(bytes);
            if (!errors.isEmpty()) {
                fail("universe " + i + ": the document the lifter must write is refused: " + errors.get(0) + "\n" + text);
                continue;
            }
            docs++;
            // every record is reached by the reading of 10c, and the leaf shape is honest
            Map<String, ClassSet16.Rec> recs = new LinkedHashMap<>();
            for (String m : set) {
                ClassSet16.Cls c = u.get(m);
                List<String> fts = new ArrayList<>();
                for (ClassSet16.Field f : c.fields()) {
                    fts.add(f.type());
                }
                recs.put(m, new ClassSet16.Rec(m, c.kind(), c.sup(), fts));
            }
            Set<String> named = new HashSet<>(roots.types());
            named.addAll(roots.throwsOf());
            Set<String> reached = ClassSet16.reach(recs, named, ClassSet16.Variant.TEXT);
            if (!reached.equals(set)) {
                fail("universe " + i + ": the reading of 10c reaches " + reached + " of the set " + set);
                continue;
            }
            Set<String> namedAsSuper = new HashSet<>();
            for (String m : set) {
                namedAsSuper.add(u.get(m).sup());
            }
            boolean honest = true;
            for (String m : set) {
                ClassSet16.Cls c = u.get(m);
                if (!c.kind().equals("class") || !c.sup().equals(ClassSet16.OBJECT)) {
                    continue;
                }
                if (namedAsSuper.contains(m)) {
                    nonLeafMembers++;
                    continue;
                }
                leafMembers++;
                for (ClassSet16.Cls d : u.values()) {
                    if (d.sup().equals(m)) {
                        honest = false;
                        fail("universe " + i + ": " + m + " looks like a leaf class and " + d.name() + " extends it (" + (unw.contains(d.name()) ? "cannot be written" : "can be written") + ")");
                    }
                }
            }
            if (!honest) {
                continue;
            }
            // which members are there by rule 4 alone: not reached when rule 4 is off (every class record read as final)
            Set<String> none = reachWithoutRuleFour(recs, new ArrayList<>(named));
            Set<String> fourOnly = new TreeSet<>(set);
            fourOnly.removeAll(none);
            if (!fourOnly.isEmpty()) {
                withRuleFourOnly++;
                // a lifter that leaves such a record out writes a valid document: the gap the text names (the validator has no class files)
                String m = fourOnly.iterator().next();
                dropped++;
                Set<String> less = new TreeSet<>(set);
                less.remove(m);
                // dropping one record can leave others unreached (a chain): then the validator refuses; count the plain drop as accepted only when it is
                if (IrValidator.validate(ClassSet16.document(u, roots, less, refusedTypes, dispatch).getBytes(StandardCharsets.UTF_8)).isEmpty()) {
                    droppedAccepted++;
                }
            }
            for (String c : u.keySet()) {
                if (unw.contains(c) && !c.equals(u.get(c).name())) {
                    throw new IllegalStateException();
                }
            }
            boolean taken = false;
            for (String c : unw) {
                if (ClassSet16.fitsName(c) && u.get(c).fields().stream().allMatch(f -> ClassSet16.fitsName(f.name()) && ClassSet16.fitsDescriptor(f.type()))
                        && (!u.containsKey(u.get(c).sup()) || ClassSet16.fitsName(u.get(c).sup()))) {
                    taken = true; // unwritable only because a class below it cannot be written
                }
            }
            if (taken) {
                withTaken++;
            }
            // the records the lifter must not write: a writable non-member whose super is a member, or whose super is no member
            for (String c : u.keySet()) {
                if (set.contains(c) || unw.contains(c)) {
                    continue;
                }
                ClassSet16.Cls d = u.get(c);
                if (!ClassSet16.fitsName(d.sup())) {
                    continue; // V-CLS-1 would refuse the record for its super's name, which is not the question here
                }
                boolean namedByMember = false;
                for (String m : set) {
                    namedByMember |= u.get(m).sup().equals(c) || u.get(m).fields().stream().anyMatch(f -> f.type().equals(ClassSet16.desc(c)));
                }
                if (namedByMember) {
                    continue; // reached by super or by a field type whatever it is (10c): the validator has no hierarchy; rule 3 and rule 2 ask more of the lifter than V-CLS-2 can
                }
                Set<String> more = new TreeSet<>(set);
                more.add(c);
                mutants++;
                List<IrError> e2 = IrValidator.validate(ClassSet16.document(u, roots, more, refusedTypes, dispatch).getBytes(StandardCharsets.UTF_8));
                if (e2.stream().anyMatch(e -> e.rule().equals("V-CLS-2"))) {
                    mutantsRefused++;
                } else {
                    fail("universe " + i + ": the record of " + c + " (" + d.kind() + " extends " + d.sup() + "), which rules 1 to 4 do not put in the set, is accepted when added: " + e2 + "\n" + text);
                }
            }
        }
        ok(docs + " documents the lifter must write (2.6, rules 1 to 4) are valid, every record reached by 10c's reading, and the leaf shape honest in each ("
                + leafMembers + " leaf-shaped members, " + nonLeafMembers + " members with a subclass record; " + withRuleFourOnly + " documents with a record by rule 4 alone; "
                + withUnwritable + " universes with a class that cannot be written, " + withTaken + " with one taken so because of a class below it)");
        if (withRuleFourOnly == 0 || withTaken == 0 || leafMembers == 0 || nonLeafMembers == 0) {
            fail("power: the universes do not reach every shape (rule 4 alone " + withRuleFourOnly + ", taken as unwritable " + withTaken + ", leaf members " + leafMembers + ", non-leaf " + nonLeafMembers + ")");
        }
        ok(mutantsRefused + " of " + mutants + " records that the rules do not put in the set are V-CLS-2 when added (a subclass of an abstract, interface, final or exception member; a class whose super is no member)");
        ok("the known gap, pinned as the text states it: " + droppedAccepted + " of " + dropped + " documents with one rule 4 record dropped are accepted (the validator has no class files; M4-T2a's review carries it)");
        if (dropped > 0 && droppedAccepted == 0) {
            fail("the gap closed: a dropped rule 4 record is refused; the text (2.6, what a reader takes from rule 4) says the validator cannot see it, so the text or the validator changed");
        }
    }
}
