package review;

import static org.objectweb.asm.Opcodes.*;

import achates.fixture.FixtureError;
import achates.fixture.HeaderParser;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.SortedSet;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.util.Printer;

/**
 * M5-T1a, the review of the builder-trusted text (docs/reviews/M5-T1a.md, "The text, round 1" and "The text, round 2"). A second
 * reading of the text, not of the design: docs/ir-spec.md L38.1 to L38.5 and 2.7 as round 2's 3e5cad66 writes them, run on probe
 * programs with chosen entry sets; and the codes and Lean names that the text writes, read where the other texts and the runtime
 * read them.
 *
 * <p>What the reading models: the run's lifted methods (the entries and their invokestatic closure over the probe's classes); FLOAT
 * for a method with a float or double instruction (section 7, without its detail); at each getstatic, L38.1 (the reference names D,
 * L19's (b) and (c)), L38.2 (static and final, the type, FLOAT:<descriptor> for an F or D leaf, the class clauses, the writer scan),
 * the requested key's names (2.2's rule), L38.3 (every method named {@code <clinit>}, the closed list, raw {@code wide}, forward
 * branches, constant counts, the exact element count against N = 1024), major version 50; then, per declaring class D that such a
 * read needs, round 2's batch: every static final field D declares whose type 2.7 allows, from the parsed bytes, defined in a loader
 * that holds D alone, initialized and read by findStaticGetter in key order on one fresh thread of 8 MiB (a failed definition,
 * initialization or getter refuses the batch), and walked by identity with one map for the batch, the whole graph first (each
 * array's elements once, the edges kept), then the reasons: CLINIT_SIDE_EFFECT at every field that reaches an array reached twice,
 * NULL_ELEMENTS at every field that reaches a null; the record of the constants that a method the reading does not refuse reads, in
 * 2.7's form. The checker and the structurer are not modeled: "ACCEPT" means that L38 and FLOAT refuse nothing.
 *
 * <p>Round 1 read L38.3's array clause two ways (finding T4); round 2's text lists the opcodes, and the reading has one set
 * (OPCODES below), which a check compares with the text's list.
 *
 * <p>Usage: {@code java review.Text1 <set dir> <repo root> <dir for the Lean files>}. Prints "text: ..." lines (the pin) and "check
 * ok|FAIL ..." lines (run.sh counts them); writes Consts1.lean (naming.md's forms and read names) and Consts1ctl.lean (the same with
 * the field-read table's conversions) into the Lean directory.
 */
public final class Text1 {
  private Text1() {}

  static final int N = 1024;
  static final long STACK = 8L << 20;
  static final String IN = "ACCEPT (as far as L38 and FLOAT)";

  /** A run: each lifted entry's reasons (empty: L38 and FLOAT refuse nothing), and the constants record in 2.7's form. */
  record Run(String name, Map<String, SortedSet<String>> verdicts, List<String> record) {}

  private static int oks;
  private static int fails;

  public static void main(String[] args) throws Exception {
    Path here = Path.of(args[0]);
    Path root = Path.of(args[1]);
    Path leanDir = Path.of(args[2]);
    Map<String, byte[]> bytes = new TreeMap<>();
    for (String f : List.of("Baseline.java", "AliasPair.java", "SharedRows.java", "NullShare.java", "Floats.java")) {
      bytes.putAll(javac(f, Files.readString(here.resolve(f), StandardCharsets.UTF_8)));
    }
    bytes.put("review/Scalars1", scalars());
    bytes.putAll(batchProbes());
    String spec = Files.readString(root.resolve("docs/ir-spec.md"), StandardCharsets.UTF_8);
    List<Run> runs = new ArrayList<>();

    // T1: one method, three entry sets; round 2's text names the class.
    String f = "review.AliasPair#f(I)I";
    List<Run> alias = List.of(
        lift("AliasPair {f}", bytes, List.of(f)),
        lift("AliasPair {f, g}", bytes, List.of(f, "review.AliasPair#g(I)I")),
        lift("AliasPair {f, h}", bytes, List.of(f, "review.AliasPair#h(I)F")));
    alias.forEach(Text1::print);
    runs.addAll(alias);
    Set<String> fv = new TreeSet<>();
    alias.forEach(r -> fv.add(verdict(r.verdicts.get(f))));
    check(fv.size() == 1, "T1: AliasPair#f has one verdict whatever else the run reads (entries {f}, {f, g}, {f, h})",
        "its verdicts are " + fv);
    check(spec.contains("Thus `AliasPair`'s A and B are refused even with just entry f")
            && verdict(alias.get(0).verdicts.get(f)).equals("REFUSED [CLINIT_SIDE_EFFECT]"),
        "T1: 2.7's own example: AliasPair's A and B are refused (CLINIT_SIDE_EFFECT) even with just entry f",
        "entry {f} gives " + verdict(alias.get(0).verdicts.get(f)));
    String nf = "review.NoAliasPair#f(I)I";
    List<Run> noAlias = List.of(
        lift("NoAliasPair {f}", bytes, List.of(nf)),
        lift("NoAliasPair {f, g}", bytes, List.of(nf, "review.NoAliasPair#g(I)I")),
        lift("NoAliasPair {f, h}", bytes, List.of(nf, "review.NoAliasPair#h(I)F")));
    noAlias.forEach(Text1::print);
    runs.addAll(noAlias);
    Set<String> nv = new TreeSet<>();
    noAlias.forEach(r -> nv.add(verdict(r.verdicts.get(nf))));
    check(nv.equals(Set.of(IN)), "T1 (power): NoAliasPair#f (two arrays of equal values) is in the form in every run",
        "its verdicts are " + nv);

    // T4: the control of every round of step 0, and the text's list against this reading's.
    String bf = "review.Baseline#f()I";
    Run base = lift("Baseline {f}", bytes, List.of(bf));
    print(base);
    runs.add(base);
    check(base.verdicts.get(bf).isEmpty(), "T4: Baseline#f (javac's byte[][] literal: anewarray, aastore) is in the form",
        verdict(base.verdicts.get(bf)));
    listCheck(spec);

    // Controls of the reading: SharedRows is refused in a run of f alone; the scalars are read.
    Run shared = lift("SharedRows {f}", bytes, List.of("review.SharedRows#f()I"));
    print(shared);
    check(verdict(shared.verdicts.get("review.SharedRows#f()I")).equals("REFUSED [CLINIT_SIDE_EFFECT]"),
        "control: SharedRows#f (A40's rows are one array) is CLINIT_SIDE_EFFECT", verdict(shared.verdicts.get("review.SharedRows#f()I")));
    Run scalars = lift("Scalars1 {f}", bytes, List.of("review.Scalars1#f()J"));
    print(scalars);
    runs.add(scalars);
    check(scalars.verdicts.get("review.Scalars1#f()J").isEmpty() && scalars.record.size() == 6,
        "control: Scalars1#f reads six scalar constants (Z, B, S, C, I, J)", verdict(scalars.verdicts.get("review.Scalars1#f()J")));

    // Round 2: the attribution of 2.7 (nulls and sharing, the whole graph first), the fixed batch (fields no method reads, names a
    // record cannot hold, a getter that fails, a definition that fails), FLOAT at L38.2, and goto_w.
    Map<String, String> ns = new TreeMap<>(Map.of(
        "review.NullShare#f()I", "REFUSED [CLINIT_SIDE_EFFECT]",
        "review.NullShare#g()I", "REFUSED [CLINIT_SIDE_EFFECT, NULL_ELEMENTS]",
        "review.NullShare#h()I", "REFUSED [NULL_ELEMENTS]",
        "review.NullShare#k()I", IN));
    Map<String, Set<String>> seen = new TreeMap<>();
    for (String id : ns.keySet()) {
      Run r = lift("NullShare {" + id.substring(id.indexOf('#') + 1, id.indexOf('(')) + "}", bytes, List.of(id));
      print(r);
      runs.add(r);
      seen.computeIfAbsent(id, k -> new TreeSet<>()).add(verdict(r.verdicts.get(id)));
    }
    Run all = lift("NullShare {f, g, h, k}", bytes, List.copyOf(ns.keySet()));
    print(all);
    runs.add(all);
    all.verdicts.forEach((id, v) -> seen.get(id).add(verdict(v)));
    for (var e : ns.entrySet()) {
      check(seen.get(e.getKey()).equals(Set.of(e.getValue())),
          "round 2: " + e.getKey() + " is " + e.getValue() + " alone and beside the other three (2.7: the reasons at every field that reaches"
              + " the null or the shared array; both when it reaches both)", "its verdicts are " + seen.get(e.getKey()));
    }
    expect(bytes, runs, "Batch2 {f}", "review.Batch2#f()I", "REFUSED [CLINIT_SIDE_EFFECT]",
        "round 2: Batch2#f's A is one array with a field named \"a b\", which a record cannot name and no lifted method reads: refused");
    expect(bytes, runs, "Batch2 {g}", "review.Batch2#g()I", "REFUSED [CLINIT_SIDE_EFFECT]",
        "round 2: Batch2#g reads the field named \"a b\": refused by the name rule");
    expect(bytes, runs, "Batch2c {f}", "review.Batch2c#f()I", IN,
        "round 2 (power): Batch2c#f, the same class with two arrays, is in the form");
    expect(bytes, runs, "Batch4 {f}", "review.Batch4#f()I", "REFUSED [CLINIT_SIDE_EFFECT]",
        "round 2: Batch4#f's A is one array with G, whose reads are MUTABLE_STATIC (reset() writes G, version 52): refused");
    expect(bytes, runs, "Batch4 {g}", "review.Batch4#g()I", "REFUSED [MUTABLE_STATIC]", "round 2: Batch4#g's read of G is MUTABLE_STATIC");
    expect(bytes, runs, "Batch4c {f}", "review.Batch4c#f()I", IN,
        "round 2 (power): Batch4c#f, the same class with two arrays, is in the form");
    expect(bytes, runs, "Batch3 {f}", "review.Batch3#f()I", "REFUSED [CLINIT_SIDE_EFFECT]",
        "round 2: Batch3#f is refused: the batch holds a static final int named <clinit>, whose getter fails (L38.4)");
    expect(bytes, runs, "BadCV {f}", "review.BadCV#f()I", "REFUSED [CLINIT_SIDE_EFFECT]",
        "round 2 (T-N1): BadCV#f is refused: an int field's ConstantValue is a CONSTANT_Long, so the definition fails (ClassFormatError)");
    expect(bytes, runs, "Batch3c {f}", "review.Batch3c#f()I", IN,
        "round 2 (power): Batch3c#f, with an int named x whose ConstantValue is an Integer, is in the form");
    Run fl = lift("Floats {f}", bytes, List.of("review.Floats#f()F"));
    print(fl);
    runs.add(fl);
    check(fl.verdicts.get("review.Floats#f()F").contains("FLOAT:[F"), "round 2 (T-N4): Floats#f's read of a float[] is FLOAT:[F at L38.2",
        verdict(fl.verdicts.get("review.Floats#f()F")));
    expect(bytes, runs, "Floats {g}", "review.Floats#g()I", "REFUSED [CLINIT_SIDE_EFFECT]",
        "round 2 (T-N4): Floats#g's int[] passes L38.2, and the initializer's fconst_1 and fastore are outside the grammar");
    int gw = opcodeCount(bytes.get("review/GotoW"), "<clinit>()V", 0xc8);
    System.out.println("text: GotoW's <clinit> holds " + gw + " goto_w");
    check(gw > 0, "round 2 (power): GotoW's <clinit> holds a goto_w in its bytes", gw + " found");
    expect(bytes, runs, "GotoW {f}", "review.GotoW#f()I", IN, "round 2 (T-N3): GotoW#f is in the form: a forward goto_w is goto");

    // 2.7's own examples and every record this reading wrote, against the reading of V-CST-1 to V-CST-4; and each recorded
    // constant against a reading of the same field in a loader that holds all the probe's classes.
    List<String> examples = examples(spec);
    check(examples.size() == 2, "2.7 has its two example records", examples.size() + " found");
    String ex = vcst(examples);
    check(ex == null, "2.7's example records meet V-CST-1 to V-CST-4 as 9a writes them (10d until c87b1c97)", ex);
    List<String> recs = new ArrayList<>(new TreeSet<>(runs.stream().flatMap(r -> r.record.stream()).toList()));
    recs.sort(Text1::keyOrder);
    String mine = vcst(recs.stream().distinct().toList());
    check(mine == null, "the records of this reading meet V-CST-1 to V-CST-4 (" + recs.size() + " records)", mine);
    List<String> differ = overPath(bytes, recs);
    check(differ.isEmpty(), "every recorded constant (" + recs.size() + ") equals the field read in a loader over all the probe's classes",
        "differ: " + differ);

    // T2: the codes the M5 text writes, where the fixture tooling reads codes.
    String format = Files.readString(root.resolve("docs/fixture-format.md"), StandardCharsets.UTF_8);
    String ownership = Files.readString(root.resolve("docs/ownership.md"), StandardCharsets.UTF_8);
    System.out.println("text: ir-spec.md section 7, the codes the lifter writes from M5: " + m5Codes(spec));
    Set<String> codes = textCodes(spec, ownership);
    System.out.println("text: the reason codes of 2.7, L38, section 7's L38 rows and ownership.md's L38 rows: " + codes);
    Set<String> rows = rows61(format);
    List<String> missing = codes.stream().filter(c -> !rows.contains(c)).toList();
    System.out.println("text: fixture-format.md 6.1 rows: " + rows.size() + "; of those codes without a row: " + missing);
    check(missing.isEmpty() && codes.contains("CLINIT_SIDE_EFFECT"), "T2: every code that the M5 text writes is a row of fixture-format.md 6.1",
        "no row for " + missing);
    List<String> parsed = new ArrayList<>();
    for (String c : codes) {
      String header = "// achates-fixture\n// source: jvm-spec\n// feature: ConstProbe\n// compilers: javac\n// milestone: M5\n"
          + "// verdict: REJECT\n// reason: " + c + "\n// evidence: none\n\npackage review;\n";
      List<FixtureError> errs = HeaderParser.parse("ConstProbe.java", header, "java").errors();
      List<String> unknown = errs.stream().filter(e -> e.rule().equals("unknown-reason")).map(FixtureError::message).toList();
      System.out.println("text: the header parser on a REJECT header with reason " + c + ": "
          + (unknown.isEmpty() ? "takes the code" : String.join("; ", unknown)));
      if (!unknown.isEmpty()) {
        parsed.add(c);
      }
    }
    check(parsed.isEmpty(), "T2: the fixture header parser takes a REJECT header with each code that the M5 text writes",
        "it refuses " + parsed);

    // T3: naming.md's scalar forms and read names, written as Lean for run.sh to elaborate.
    String naming = Files.readString(root.resolve("docs/naming.md"), StandardCharsets.UTF_8);
    List<String> reads = readNames(naming);
    System.out.println("text: naming.md, Extracted constants, Scalar: the reads at the access width use " + reads);
    check(reads.size() == 4, "naming.md names four conversions for a read of Z, B, S and C", reads.toString());
    if (reads.size() == 4) {
      List<String> consts = new ArrayList<>(scalars.record);
      consts.addAll(base.record);
      Files.writeString(leanDir.resolve("Consts1.lean"), lean(consts.stream().sorted(Text1::keyOrder).toList(), reads),
          StandardCharsets.UTF_8);
      Files.writeString(leanDir.resolve("Consts1ctl.lean"),
          lean(consts.stream().sorted(Text1::keyOrder).toList(), List.of(reads.get(0), "Java.ofByte", "Java.ofShort", "Java.ofChar")),
          StandardCharsets.UTF_8);
      System.out.println("text: wrote Consts1.lean (naming.md's names) and Consts1ctl.lean (the field-read table's: Java.ofByte, "
          + "Java.ofShort, Java.ofChar) for " + consts.size() + " constants");
    }
    System.out.println("text: checks " + oks + " ok, " + fails + " FAIL");
  }

  private static void check(boolean ok, String what, String why) {
    if (ok) {
      oks++;
      System.out.println("check ok   " + what);
    } else {
      fails++;
      System.out.println("check FAIL " + what + ": " + why);
    }
  }

  private static void expect(Map<String, byte[]> bytes, List<Run> runs, String name, String id, String want, String what)
      throws Exception {
    Run r = lift(name, bytes, List.of(id));
    print(r);
    runs.add(r);
    check(verdict(r.verdicts.get(id)).equals(want), what, "it is " + verdict(r.verdicts.get(id)));
  }

  private static String verdict(SortedSet<String> reasons) {
    return reasons == null ? "not lifted" : reasons.isEmpty() ? IN : "REFUSED " + reasons;
  }

  private static void print(Run r) {
    for (var e : r.verdicts.entrySet()) {
      System.out.println("text: run " + r.name + ": " + e.getKey() + " " + verdict(e.getValue()));
    }
    for (String c : r.record) {
      System.out.println("text: run " + r.name + ": constant " + c);
    }
  }

  // ---- the reading of L38 -------------------------------------------------------------------------------------------------

  private record Read(String method, String owner, String name, String desc) {}

  static Run lift(String runName, Map<String, byte[]> bytes, List<String> entries) throws Exception {
    Map<String, ClassNode> nodes = new TreeMap<>();
    for (var e : bytes.entrySet()) {
      ClassNode n = new ClassNode();
      new ClassReader(e.getValue()).accept(n, 0);
      nodes.put(e.getKey(), n);
    }
    // The run's lifted methods: the entries and their invokestatic closure over the analysed classes (7.1).
    List<String> lifted = new ArrayList<>();
    ArrayDeque<String> todo = new ArrayDeque<>(entries);
    while (!todo.isEmpty()) {
      String id = todo.poll();
      if (lifted.contains(id) || method(nodes, id) == null) {
        continue;
      }
      lifted.add(id);
      for (AbstractInsnNode i : method(nodes, id).instructions) {
        if (i.getOpcode() == INVOKESTATIC && i instanceof MethodInsnNode mi && nodes.containsKey(mi.owner)) {
          todo.add(mi.owner.replace('/', '.') + "#" + mi.name + mi.desc);
        }
      }
    }
    Map<String, SortedSet<String>> reasons = new LinkedHashMap<>();
    Set<String> needed = new TreeSet<>();
    List<Read> pending = new ArrayList<>();
    for (String id : lifted) {
      SortedSet<String> rs = new TreeSet<>();
      reasons.put(id, rs);
      ClassNode reader = nodes.get(id.substring(0, id.indexOf('#')).replace('.', '/'));
      MethodNode m = method(nodes, id);
      for (AbstractInsnNode i : m.instructions) {
        if (isFloat(i)) {
          rs.add("FLOAT");
        }
        if (i.getOpcode() != GETSTATIC) {
          continue;
        }
        FieldInsnNode get = (FieldInsnNode) i;
        String why = stages(reader, get, nodes, bytes);
        if (why != null) {
          rs.add(why);
          continue;
        }
        pending.add(new Read(id, get.owner, get.name, get.desc));
        needed.add(get.owner);
      }
    }
    // L38.4 and L38.5: per D that a read needs, the fixed batch of 2.7, whatever the run reads.
    Map<String, String> outcome = new TreeMap<>(); // owner name desc -> reasons, or "" for a constant
    Map<String, Object> values = new TreeMap<>();
    for (String d : needed) {
      List<FieldNode> batch = batch(nodes.get(d));
      String[] why = new String[1];
      Map<String, Object> read = extract(d, bytes.get(d), batch, why);
      if (read == null) {
        System.out.println("text: run " + runName + ": the extraction of " + d + " is refused: " + why[0]);
        batch.forEach(x -> outcome.put(d + "\0" + x.name + "\0" + x.desc, "CLINIT_SIDE_EFFECT"));
        continue;
      }
      walk(d, batch, read, outcome);
      batch.forEach(x -> values.put(d + "\0" + x.name + "\0" + x.desc, read.get(x.name + ":" + x.desc)));
    }
    for (Read r : pending) {
      String o = outcome.get(key(r));
      if (!o.isEmpty()) {
        for (String code : o.split(",")) {
          reasons.get(r.method).add(code);
        }
      }
    }
    // The record: the constants that a method the reading does not refuse reads.
    TreeSet<String> keep = new TreeSet<>(Text1::compareBytes);
    for (Read r : pending) {
      if (reasons.get(r.method).isEmpty() && outcome.get(key(r)).isEmpty()) {
        keep.add(key(r));
      }
    }
    List<String> record = new ArrayList<>();
    for (String k : keep) {
      String[] p = k.split("\0", -1);
      record.add(json(p[0], p[1], p[2], values.get(k)));
    }
    Map<String, SortedSet<String>> out = new LinkedHashMap<>();
    for (String id : entries) {
      out.put(id, reasons.get(id));
    }
    return new Run(runName, out, record);
  }

  private static String key(Read r) {
    return r.owner + "\0" + r.name + "\0" + r.desc;
  }

  /** 2.7's batch: every static final field D declares whose type 2.7 allows, from the parsed bytes, in key order. */
  private static List<FieldNode> batch(ClassNode d) {
    List<FieldNode> out = new ArrayList<>();
    for (FieldNode x : d.fields) {
      if ((x.access & ACC_STATIC) != 0 && (x.access & ACC_FINAL) != 0 && type27(x.desc)) {
        out.add(x);
      }
    }
    out.sort((a, b) -> compareBytes(a.name + "\0" + a.desc, b.name + "\0" + b.desc));
    return out;
  }

  /** L38.1, L38.2, the names, L38.3 and the version, in L38.5's order: the reason of the first stage that fails, or null. */
  private static String stages(ClassNode reader, FieldInsnNode get, Map<String, ClassNode> nodes, Map<String, byte[]> bytes) {
    ClassNode d = nodes.get(get.owner);
    FieldNode f = d == null ? null : field(d, get.name, get.desc);
    if (f == null || !linked(reader, d, f)) {
      return "UNSUPPORTED_INSN:getstatic";
    }
    if ((f.access & ACC_STATIC) == 0 || (f.access & ACC_FINAL) == 0) {
      return "MUTABLE_STATIC";
    }
    if (!type27(f.desc)) {
      String leaf = f.desc.replaceFirst("^\\[+", "");
      return (leaf.equals("F") || leaf.equals("D") ? "FLOAT:" : "UNSUPPORTED_TYPE:") + f.desc;
    }
    if ((d.access & ACC_INTERFACE) != 0 || !"java/lang/Object".equals(d.superName) || !d.interfaces.isEmpty()) {
      return "CLINIT_SIDE_EFFECT";
    }
    for (MethodNode m : d.methods) {
      if (m.name.equals("<clinit>")) {
        continue;
      }
      for (AbstractInsnNode i : m.instructions) {
        if (i.getOpcode() == PUTSTATIC && i instanceof FieldInsnNode p && p.name.equals(f.name) && p.desc.equals(f.desc)) {
          return "MUTABLE_STATIC";
        }
      }
    }
    for (String part : d.name.split("/", -1)) {
      if (!nameOk(part)) {
        return "CLINIT_SIDE_EFFECT";
      }
    }
    if (!nameOk(f.name)) {
      return "CLINIT_SIDE_EFFECT";
    }
    if (grammar(d, bytes.get(d.name)) != null) {
      return "CLINIT_SIDE_EFFECT";
    }
    byte[] b = bytes.get(d.name);
    if (((b[6] & 0xff) << 8 | (b[7] & 0xff)) == 50) {
      return "CLINIT_SIDE_EFFECT";
    }
    return null;
  }

  /** L38.1: the reference names D; L19's (b) D public or in the reader's package, (c) by F's access; no nestmate. */
  private static boolean linked(ClassNode reader, ClassNode d, FieldNode f) {
    boolean samePackage = pkg(d.name).equals(pkg(reader.name));
    if ((d.access & ACC_PUBLIC) == 0 && !samePackage) {
      return false;
    }
    if ((f.access & ACC_PUBLIC) != 0) {
      return true;
    }
    if ((f.access & ACC_PRIVATE) != 0) {
      return reader.name.equals(d.name);
    }
    return samePackage;
  }

  private static boolean type27(String desc) {
    String leaf = desc.replaceFirst("^\\[{0,255}", "");
    return leaf.length() == 1 && "ZBSCIJ".contains(leaf) && desc.length() - 1 <= 255;
  }

  /** 2.2's rule for a name (as D5 cites it): no U+0000 to U+0020, U+007F, . ; [ / # ( ) < > " \, no unpaired surrogate. */
  private static boolean nameOk(String s) {
    if (s.isEmpty()) {
      return false;
    }
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (Character.isHighSurrogate(c) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) {
        i++;
      } else if (Character.isSurrogate(c) || c <= 0x20 || c == 0x7F || ".;[/#()<>\"\\".indexOf(c) >= 0) {
        return false;
      }
    }
    return true;
  }

  /** L38.3 on every method named {@code <clinit>}: null when D is in the grammar, else what is not. */
  static String grammar(ClassNode d, byte[] bytes) {
    Set<String> wide = wideMethods(bytes);
    for (MethodNode m : d.methods) {
      if (!m.name.equals("<clinit>")) {
        continue;
      }
      if (m.instructions.size() == 0) {
        return "a <clinit> without code";
      }
      if (!m.tryCatchBlocks.isEmpty()) {
        return "an exception handler";
      }
      if (wide.contains(m.name + m.desc)) {
        return "wide";
      }
      Set<LabelNode> targets = java.util.Collections.newSetFromMap(new IdentityHashMap<>());
      for (AbstractInsnNode i : m.instructions) {
        if (i instanceof JumpInsnNode j) {
          targets.add(j.label);
        } else if (i instanceof TableSwitchInsnNode t) {
          targets.add(t.dflt);
          targets.addAll(t.labels);
        } else if (i instanceof LookupSwitchInsnNode t) {
          targets.add(t.dflt);
          targets.addAll(t.labels);
        }
      }
      BigInteger elements = BigInteger.ZERO;
      for (AbstractInsnNode i : m.instructions) {
        int op = i.getOpcode();
        if (op < 0) {
          continue;
        }
        String bad = allowed(d, i);
        if (bad != null) {
          return bad;
        }
        List<LabelNode> to = i instanceof JumpInsnNode j ? List.of(j.label)
            : i instanceof TableSwitchInsnNode t ? concat(t.dflt, t.labels)
            : i instanceof LookupSwitchInsnNode t ? concat(t.dflt, t.labels) : List.of();
        for (LabelNode l : to) {
          if (m.instructions.indexOf(l) <= m.instructions.indexOf(i)) {
            return "a branch that is not forward";
          }
        }
        int k = op == NEWARRAY || op == ANEWARRAY ? 1 : op == MULTIANEWARRAY ? ((MultiANewArrayInsnNode) i).dims : 0;
        if (k > 0) {
          long[] counts = counts(i, k, targets);
          if (counts == null) {
            return "a count that is not a constant push, or a branch target among the pushes";
          }
          BigInteger level = BigInteger.ONE;
          for (long c : counts) {
            if (c < 0) {
              return "a negative count";
            }
            level = level.multiply(BigInteger.valueOf(c));
            elements = elements.add(level);
          }
        }
      }
      if (elements.compareTo(BigInteger.valueOf(N)) > 0) {
        return elements + " elements, over N = " + N;
      }
    }
    return null;
  }

  private static List<LabelNode> concat(LabelNode a, List<LabelNode> b) {
    List<LabelNode> out = new ArrayList<>(b);
    out.add(a);
    return out;
  }

  /** The opcodes (as ASM reads them: short forms, ldc_w, ldc2_w and goto_w folded) of this reading of L38.3's closed list. */
  static final Set<Integer> OPCODES = Set.of(ICONST_M1, ICONST_0, ICONST_1, ICONST_2, ICONST_3, ICONST_4, ICONST_5, LCONST_0, LCONST_1,
      BIPUSH, SIPUSH, LDC, ILOAD, LLOAD, ALOAD, ISTORE, LSTORE, ASTORE, IINC,
      POP, POP2, DUP, DUP_X1, DUP_X2, DUP2, DUP2_X1, DUP2_X2, SWAP,
      IADD, LADD, ISUB, LSUB, IMUL, LMUL, IDIV, LDIV, IREM, LREM, INEG, LNEG, ISHL, LSHL, ISHR, LSHR, IUSHR, LUSHR,
      IAND, LAND, IOR, LOR, IXOR, LXOR, LCMP, I2L, L2I, I2B, I2C, I2S,
      IFEQ, IFNE, IFLT, IFGE, IFGT, IFLE, IF_ICMPEQ, IF_ICMPNE, IF_ICMPLT, IF_ICMPGE, IF_ICMPGT, IF_ICMPLE, IF_ACMPEQ, IF_ACMPNE,
      IFNULL, IFNONNULL, GOTO, TABLESWITCH, LOOKUPSWITCH,
      IALOAD, LALOAD, BALOAD, CALOAD, SALOAD, AALOAD, IASTORE, LASTORE, BASTORE, CASTORE, SASTORE, AASTORE, ARRAYLENGTH,
      NEWARRAY, ANEWARRAY, MULTIANEWARRAY, GETSTATIC, PUTSTATIC, RETURN);

  /** L38.3's closed list, with the conditions of its clauses. Null when allowed. */
  private static String allowed(ClassNode d, AbstractInsnNode i) {
    int op = i.getOpcode();
    if (!OPCODES.contains(op)) {
      return "opcode " + Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT);
    }
    switch (op) {
      case LDC -> {
        Object c = ((LdcInsnNode) i).cst;
        return c instanceof Integer || c instanceof Long ? null
            : "ldc of " + (c instanceof ConstantDynamic ? "a dynamic constant" : c.getClass().getSimpleName());
      }
      case NEWARRAY -> {
        int t = ((IntInsnNode) i).operand;
        return t == T_FLOAT || t == T_DOUBLE ? "newarray of float or double" : null;
      }
      case ANEWARRAY -> {
        String t = ((TypeInsnNode) i).desc;
        return t.startsWith("[") && type27(t) ? null : "anewarray " + t;
      }
      case MULTIANEWARRAY -> {
        String t = ((MultiANewArrayInsnNode) i).desc;
        return t.startsWith("[[") && type27(t) ? null : "multianewarray " + t;
      }
      case GETSTATIC, PUTSTATIC -> {
        FieldInsnNode f = (FieldInsnNode) i;
        FieldNode own = f.owner.equals(d.name) ? field(d, f.name, f.desc) : null;
        return own != null && (own.access & ACC_STATIC) != 0 && (own.access & ACC_FINAL) != 0 && type27(own.desc) ? null
            : (op == GETSTATIC ? "getstatic " : "putstatic ") + f.owner + "." + f.name;
      }
      default -> {
        return null;
      }
    }
  }

  /**
   * The text's list against OPCODES: the mnemonics in backquotes in L38.3's bullets (but the one after "without"), the wildcards
   * {@code iconst_*}, {@code lconst_*} and {@code if*}, the arithmetic phrase as section 6's table names it ({@code iadd} ... {@code
   * lxor}, {@code ineg}, {@code lneg}: the int and long ones), and ASM's folding of {@code ldc_w}, {@code ldc2_w} and {@code goto_w}.
   */
  private static void listCheck(String spec) {
    int at = spec.indexOf("**L38.3. The initializer grammar");
    int end = spec.indexOf("`if*` here includes", at);
    Map<String, Integer> mnemonic = new HashMap<>();
    for (int op = 0; op < Printer.OPCODES.length; op++) {
      if (!Printer.OPCODES[op].isEmpty()) {
        mnemonic.put(Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT), op);
      }
    }
    mnemonic.put("ldc_w", LDC);
    mnemonic.put("ldc2_w", LDC);
    mnemonic.put("goto_w", GOTO);
    Set<Integer> listed = new TreeSet<>();
    List<String> words = new ArrayList<>();
    if (at >= 0 && end > at) {
      for (String bullet : spec.substring(at, end).split("\n")) {
        if (!bullet.startsWith("- ")) {
          continue;
        }
        Matcher m = Pattern.compile("(without\\s+)?`([^`]+)`").matcher(bullet);
        while (m.find()) {
          if (m.group(1) != null) {
            continue;
          }
          for (String w : m.group(2).split("[\\s/]+")) {
            words.add(w);
            if (w.equals("iconst_*")) {
              listed.addAll(List.of(ICONST_M1, ICONST_0, ICONST_1, ICONST_2, ICONST_3, ICONST_4, ICONST_5));
            } else if (w.equals("lconst_*")) {
              listed.addAll(List.of(LCONST_0, LCONST_1));
            } else if (w.equals("if*")) {
              for (var e : mnemonic.entrySet()) {
                if (e.getKey().startsWith("if") && e.getValue() >= IFEQ && e.getValue() <= IF_ACMPNE || e.getValue() == IFNULL
                    || e.getValue() == IFNONNULL) {
                  listed.add(e.getValue());
                }
              }
            } else if (mnemonic.containsKey(w)) {
              listed.add(mnemonic.get(w));
            }
          }
        }
        if (bullet.contains("the `int` and `long` arithmetic, bitwise and shift instructions of section 6's table")) {
          listed.addAll(List.of(IADD, LADD, ISUB, LSUB, IMUL, LMUL, IDIV, LDIV, IREM, LREM, INEG, LNEG, ISHL, LSHL, ISHR, LSHR, IUSHR,
              LUSHR, IAND, LAND, IOR, LOR, IXOR, LXOR));
        }
      }
    }
    Set<String> onlyReading = new TreeSet<>();
    Set<String> onlyText = new TreeSet<>();
    for (int op : OPCODES) {
      if (!listed.contains(op)) {
        onlyReading.add(Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT));
      }
    }
    for (int op : listed) {
      if (!OPCODES.contains(op)) {
        onlyText.add(Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT));
      }
    }
    System.out.println("text: L38.3's list names " + listed.size() + " opcodes as ASM reads them; this reading admits " + OPCODES.size());
    check(onlyReading.isEmpty() && onlyText.isEmpty(), "T4: L38.3's closed list is this reading's opcode set (" + OPCODES.size() + ")",
        "only in this reading " + onlyReading + ", only in the text " + onlyText);
    List<String> arrays = List.of("iaload", "laload", "baload", "caload", "saload", "aaload", "iastore", "lastore", "bastore", "castore",
        "sastore", "aastore", "arraylength");
    List<String> unnamed = arrays.stream().filter(w -> !words.contains(w)).toList();
    check(unnamed.isEmpty(), "T4: L38.3's list names each array load and store and arraylength, aaload and aastore included",
        "not named: " + unnamed);
  }

  private static long[] counts(AbstractInsnNode alloc, int dims, Set<LabelNode> targets) {
    long[] out = new long[dims];
    AbstractInsnNode p = alloc.getPrevious();
    for (int k = dims - 1; k >= 0; k--) {
      while (p != null && p.getOpcode() < 0) {
        if (p instanceof LabelNode l && targets.contains(l)) {
          return null; // the allocation, or a push after the first, is a branch target
        }
        p = p.getPrevious();
      }
      if (p == null) {
        return null;
      }
      int op = p.getOpcode();
      if (op >= ICONST_M1 && op <= ICONST_5) {
        out[k] = op - ICONST_0;
      } else if (op == BIPUSH || op == SIPUSH) {
        out[k] = ((IntInsnNode) p).operand;
      } else if (op == LDC && ((LdcInsnNode) p).cst instanceof Integer v) {
        out[k] = v;
      } else {
        return null;
      }
      p = p.getPrevious();
    }
    return out;
  }

  private static boolean isFloat(AbstractInsnNode i) {
    int op = i.getOpcode();
    if (op == LDC) {
      Object c = ((LdcInsnNode) i).cst;
      return c instanceof Float || c instanceof Double;
    }
    return switch (op) {
      case FCONST_0, FCONST_1, FCONST_2, DCONST_0, DCONST_1, FLOAD, DLOAD, FSTORE, DSTORE, FALOAD, DALOAD, FASTORE, DASTORE,
          FADD, DADD, FSUB, DSUB, FMUL, DMUL, FDIV, DDIV, FREM, DREM, FNEG, DNEG, I2F, I2D, L2F, L2D, F2I, F2L, F2D, D2I, D2L, D2F,
          FCMPL, FCMPG, DCMPL, DCMPG, FRETURN, DRETURN -> true;
      default -> false;
    };
  }

  // ---- L38.4: D alone, one fresh thread of 8 MiB, findStaticGetter in key order ----------------------------------------------

  private static final class Alone extends ClassLoader {
    private final String name;
    private final byte[] bytes;

    Alone(String internal, byte[] bytes) {
      super("m5t1a-text1", ClassLoader.getPlatformClassLoader());
      this.name = internal.replace('/', '.');
      this.bytes = bytes;
    }

    @Override
    protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(n)) {
        if (n.equals(name)) {
          Class<?> c = findLoadedClass(n);
          return c != null ? c : defineClass(n, bytes, 0, bytes.length);
        }
        return getParent().loadClass(n);
      }
    }
  }

  /** All the probe's classes, child-first for them, the platform loader for the rest: the contrast of overPath. */
  private static final class Over extends ClassLoader {
    private final Map<String, byte[]> bytes;

    Over(Map<String, byte[]> bytes) {
      super("m5t1a-text1-over", ClassLoader.getPlatformClassLoader());
      this.bytes = bytes;
    }

    @Override
    protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(n)) {
        byte[] b = bytes.get(n.replace('.', '/'));
        if (b != null) {
          Class<?> c = findLoadedClass(n);
          return c != null ? c : defineClass(n, b, 0, b.length);
        }
        return getParent().loadClass(n);
      }
    }
  }

  /** The batch's values by "name:desc", or null when the definition, the initialization or a getter throws (a refusal). */
  private static Map<String, Object> extract(String d, byte[] b, List<FieldNode> batch, String[] why) throws Exception {
    Map<String, Object> out = new LinkedHashMap<>();
    Throwable[] thrown = new Throwable[1];
    Thread t = new Thread(null, () -> {
      try {
        Class<?> k = Class.forName(d.replace('/', '.'), false, new Alone(d, b));
        MethodHandles.Lookup l = MethodHandles.privateLookupIn(k, MethodHandles.lookup());
        for (FieldNode x : batch) {
          out.put(x.name + ":" + x.desc, l.findStaticGetter(k, x.name, typeOf(x.desc)).invoke());
        }
      } catch (Throwable x) {
        thrown[0] = x;
      }
    }, "m5t1a-text1-extract", STACK);
    t.start();
    t.join();
    Throwable x = thrown[0];
    while (x != null && x.getCause() != null && !(x instanceof VirtualMachineError)) {
      x = x.getCause();
    }
    if (x instanceof VirtualMachineError v) {
      throw new IllegalStateException("a failure of the tool: " + v, v);
    }
    if (x != null) {
      why[0] = thrown[0].getClass().getName() + (x == thrown[0] ? "" : " (cause " + x.getClass().getName() + ")")
          + (out.isEmpty() ? " before any getter" : " after " + out.size() + " getter(s)");
    }
    return thrown[0] == null ? out : null;
  }

  private static Class<?> typeOf(String desc) throws ClassNotFoundException {
    return switch (desc) {
      case "Z" -> boolean.class;
      case "B" -> byte.class;
      case "S" -> short.class;
      case "C" -> char.class;
      case "I" -> int.class;
      case "J" -> long.class;
      default -> Class.forName(desc, false, ClassLoader.getPlatformClassLoader());
    };
  }

  /**
   * 2.7's walk, round 2: the whole batch in key order, children in index order, one identity map; each array's elements once, the
   * edges and the references to each array counted (a field's root is one); then, per field, the arrays it reaches: one referenced
   * twice gives CLINIT_SIDE_EFFECT, one with a null element (or a null value) NULL_ELEMENTS.
   */
  private static void walk(String d, List<FieldNode> batch, Map<String, Object> read, Map<String, String> outcome) {
    IdentityHashMap<Object, Integer> ids = new IdentityHashMap<>();
    List<Object> arrays = new ArrayList<>();
    List<List<Integer>> children = new ArrayList<>();
    List<Integer> refs = new ArrayList<>();
    List<Boolean> nulls = new ArrayList<>();
    Map<String, Integer> roots = new LinkedHashMap<>();
    Map<String, Set<String>> codes = new LinkedHashMap<>();
    for (FieldNode x : batch) {
      String k = d + "\0" + x.name + "\0" + x.desc;
      codes.put(k, new TreeSet<>());
      if (!x.desc.startsWith("[")) {
        continue;
      }
      Object v = read.get(x.name + ":" + x.desc);
      if (v == null) {
        codes.get(k).add("NULL_ELEMENTS");
        continue;
      }
      ArrayDeque<Integer> todo = new ArrayDeque<>();
      int r = id(v, ids, arrays, children, refs, nulls, todo);
      refs.set(r, refs.get(r) + 1);
      roots.put(k, r);
      while (!todo.isEmpty()) {
        int a = todo.pop();
        if (arrays.get(a) instanceof Object[] rows) {
          for (Object e : rows) {
            if (e == null) {
              nulls.set(a, true);
            } else {
              int c = id(e, ids, arrays, children, refs, nulls, todo);
              children.get(a).add(c);
              refs.set(c, refs.get(c) + 1);
            }
          }
        }
      }
    }
    for (var e : roots.entrySet()) {
      ArrayDeque<Integer> todo = new ArrayDeque<>(List.of(e.getValue()));
      Set<Integer> reach = new HashSet<>();
      while (!todo.isEmpty()) {
        int a = todo.pop();
        if (reach.add(a)) {
          if (refs.get(a) > 1) {
            codes.get(e.getKey()).add("CLINIT_SIDE_EFFECT");
          }
          if (nulls.get(a)) {
            codes.get(e.getKey()).add("NULL_ELEMENTS");
          }
          todo.addAll(children.get(a));
        }
      }
    }
    codes.forEach((k, v) -> outcome.put(k, String.join(",", v)));
  }

  private static int id(Object a, IdentityHashMap<Object, Integer> ids, List<Object> arrays, List<List<Integer>> children,
      List<Integer> refs, List<Boolean> nulls, ArrayDeque<Integer> todo) {
    Integer i = ids.get(a);
    if (i == null) {
      i = arrays.size();
      ids.put(a, i);
      arrays.add(a);
      children.add(new ArrayList<>());
      refs.add(0);
      nulls.add(false);
      todo.push(i);
    }
    return i;
  }

  /** Each recorded constant against the same field read by findStaticGetter in one loader over all the probe's classes. */
  private static List<String> overPath(Map<String, byte[]> bytes, List<String> records) throws Exception {
    List<String> differ = new ArrayList<>();
    Over over = new Over(bytes);
    for (String rec : records) {
      Matcher m = REC.matcher(rec);
      m.matches();
      String owner = m.group(1).replace('.', '/');
      Class<?> k = Class.forName(m.group(1), true, over);
      Object v;
      try {
        v = MethodHandles.privateLookupIn(k, MethodHandles.lookup()).findStaticGetter(k, m.group(2), typeOf(m.group(3))).invoke();
      } catch (Throwable x) {
        differ.add(m.group(1) + "." + m.group(2) + " (" + x + ")");
        continue;
      }
      if (!json(owner, m.group(2), m.group(3), v).equals(rec)) {
        differ.add(m.group(1) + "." + m.group(2));
      }
    }
    return differ;
  }

  // ---- 2.7's record, and a reading of V-CST-1 to V-CST-4 ----------------------------------------------------------------

  private static String json(String owner, String name, String desc, Object v) {
    String head = "{\"class\":" + str(owner.replace('/', '.')) + ",\"name\":" + str(name) + ",\"type\":" + str(desc);
    if (!desc.startsWith("[")) {
      return head + ",\"value\":" + str(scalar(v)) + "}";
    }
    List<String> nodes = new ArrayList<>();
    int root = post(v, desc, nodes);
    return head + ",\"root\":" + root + ",\"arrays\":[" + String.join(",", nodes) + "]}";
  }

  private static int post(Object a, String desc, List<String> nodes) {
    List<String> elements = new ArrayList<>();
    int n = java.lang.reflect.Array.getLength(a);
    for (int i = 0; i < n; i++) {
      Object e = java.lang.reflect.Array.get(a, i);
      elements.add(desc.startsWith("[[") ? Integer.toString(post(e, desc.substring(1), nodes)) : str(scalar(e)));
    }
    nodes.add("{\"id\":" + nodes.size() + ",\"type\":" + str(desc) + ",\"elements\":[" + String.join(",", elements) + "]}");
    return nodes.size() - 1;
  }

  private static String scalar(Object v) {
    return v instanceof Boolean b ? (b ? "1" : "0") : v instanceof Character c ? Integer.toString(c) : v.toString();
  }

  private static String str(String s) {
    StringBuilder b = new StringBuilder("\"");
    for (char c : s.toCharArray()) {
      if (c == '"' || c == '\\') {
        b.append('\\').append(c);
      } else if (c < 0x20) {
        b.append(String.format("\\u%04x", (int) c));
      } else {
        b.append(c);
      }
    }
    return b.append('"').toString();
  }

  private static final Pattern REC = Pattern.compile("\\{\"class\":\"([^\"]*)\",\"name\":\"([^\"]*)\",\"type\":\"([^\"]*)\",(.*)\\}");

  private static int keyOrder(String a, String b) {
    Matcher x = REC.matcher(a);
    Matcher y = REC.matcher(b);
    if (!x.matches() || !y.matches()) {
      return a.compareTo(b);
    }
    for (int g = 1; g <= 3; g++) {
      int c = compareBytes(x.group(g), y.group(g));
      if (c != 0) {
        return c;
      }
    }
    return 0;
  }

  /** V-CST-1 (sorted, no key twice), V-CST-2 (scalar strings in range), V-CST-3 (postorder, root last, component types, a tree) and V-CST-4 (at most N elements per class). */
  static String vcst(List<String> records) {
    String prev = null;
    Map<String, Long> perClass = new TreeMap<>();
    for (String r : records) {
      Matcher m = REC.matcher(r);
      if (!m.matches()) {
        return "not a record: " + r;
      }
      if (prev != null && keyOrder(prev, r) >= 0) {
        return "V-CST-1: not sorted, or a key twice: " + r;
      }
      prev = r;
      String desc = m.group(3);
      String rest = m.group(4);
      if (!type27(desc)) {
        return "V-CST-1: type " + desc;
      }
      if (!desc.startsWith("[")) {
        Matcher v = Pattern.compile("\"value\":\"([^\"]*)\"").matcher(rest);
        if (!v.matches() || !inRange(desc, v.group(1))) {
          return "V-CST-2: " + r;
        }
        continue;
      }
      Matcher a = Pattern.compile("\"root\":(0|[1-9][0-9]*),\"arrays\":\\[(.*)\\]").matcher(rest);
      if (!a.matches()) {
        return "V-CST-3: no root and arrays: " + r;
      }
      List<String[]> nodes = new ArrayList<>();
      Matcher n = Pattern.compile("\\{\"id\":(0|[1-9][0-9]*),\"type\":\"([^\"]*)\",\"elements\":\\[([^\\]]*)\\]\\}").matcher(a.group(2));
      while (n.find()) {
        nodes.add(new String[] {n.group(1), n.group(2), n.group(3)});
      }
      int root = Integer.parseInt(a.group(1));
      if (nodes.isEmpty() || root != nodes.size() - 1) {
        return "V-CST-3: the root is not the last node: " + r;
      }
      // Postorder from the root, children in index order, must give ids 0, 1, ... exactly once.
      List<Integer> order = new ArrayList<>();
      String why = postorder(nodes, root, desc, order, 0);
      if (why != null) {
        return "V-CST-3: " + why + ": " + r;
      }
      for (int i = 0; i < order.size(); i++) {
        if (order.get(i) != i) {
          return "V-CST-3: not postorder: " + r;
        }
      }
      if (order.size() != nodes.size()) {
        return "V-CST-3: an unreachable node: " + r;
      }
      long elements = 0;
      for (String[] x : nodes) {
        elements += x[2].isEmpty() ? 0 : x[2].split(",", -1).length;
        if (!x[1].startsWith("[[")) {
          for (String e : x[2].isEmpty() ? new String[0] : x[2].split(",", -1)) {
            if (!e.startsWith("\"") || !inRange(x[1].substring(1), e.substring(1, e.length() - 1))) {
              return "V-CST-2: element " + e + ": " + r;
            }
          }
        }
      }
      perClass.merge(m.group(1), elements, Long::sum);
    }
    for (var e : perClass.entrySet()) {
      if (e.getValue() > N) {
        return "V-CST-4: " + e.getKey() + " has " + e.getValue() + " elements";
      }
    }
    return null;
  }

  private static String postorder(List<String[]> nodes, int id, String desc, List<Integer> order, int depth) {
    if (id < 0 || id >= nodes.size() || depth > 256) {
      return "a reference to no node";
    }
    String[] n = nodes.get(id);
    if (!n[1].equals(desc)) {
      return "node " + id + " has type " + n[1] + " where " + desc + " is due";
    }
    if (desc.startsWith("[[") && !n[2].isEmpty()) {
      for (String e : n[2].split(",", -1)) {
        if (!e.matches("0|[1-9][0-9]*")) {
          return "element " + e + " of " + desc + " is not a node id";
        }
        String why = postorder(nodes, Integer.parseInt(e), desc.substring(1), order, depth + 1);
        if (why != null) {
          return why;
        }
      }
    }
    if (order.contains(id)) {
      return "node " + id + " reached twice";
    }
    order.add(id);
    return null;
  }

  private static boolean inRange(String desc, String v) {
    if (!v.matches("0|-?[1-9][0-9]*")) {
      return false;
    }
    BigInteger x = new BigInteger(v);
    long[] r = switch (desc) {
      case "Z" -> new long[] {0, 1};
      case "B" -> new long[] {-128, 127};
      case "S" -> new long[] {-32768, 32767};
      case "C" -> new long[] {0, 65535};
      case "I" -> new long[] {Integer.MIN_VALUE, Integer.MAX_VALUE};
      default -> new long[] {Long.MIN_VALUE, Long.MAX_VALUE};
    };
    return x.compareTo(BigInteger.valueOf(r[0])) >= 0 && x.compareTo(BigInteger.valueOf(r[1])) <= 0;
  }

  /** The JSON lines of 2.7's example block. */
  private static List<String> examples(String spec) {
    int at = spec.indexOf("### 2.7 Extracted constants");
    int open = spec.indexOf("```json\n", at);
    int close = spec.indexOf("```", open + 8);
    List<String> out = new ArrayList<>();
    if (at < 0 || open < 0 || close < 0) {
      return out;
    }
    for (String l : spec.substring(open + 8, close).split("\n")) {
      if (!l.isBlank()) {
        out.add(l.strip());
      }
    }
    return out;
  }

  // ---- the texts the tooling reads -------------------------------------------------------------------------------------

  /** The codes of ir-spec.md section 7's sentence "From M5 the lifter also writes `A`, ...". */
  private static List<String> m5Codes(String spec) {
    Matcher m = Pattern.compile("From M5 the lifter also writes ((?:`[A-Z_]+`(?:, | and )?)+)").matcher(spec);
    List<String> out = new ArrayList<>();
    if (m.find()) {
      Matcher c = Pattern.compile("`([A-Z_]+)`").matcher(m.group(1));
      while (c.find()) {
        out.add(c.group(1));
      }
    }
    return out;
  }

  /**
   * The reason codes that the M5 text writes: every code in backquotes (with or without its {@code :<detail>}) in ir-spec.md 2.7,
   * L38 (to L39), the rows of section 7's table that name L38, and the rows of ownership.md's tables that name L38. A token of
   * capitals that is a class-file flag ({@code ACC_}) or an environment variable is not a code: L38.4 names {@code LD_PRELOAD} (the
   * host's trusted JVM) and, since M5-T1-f1's step 1a3, the three option variables {@code JAVA_TOOL_OPTIONS}, {@code _JAVA_OPTIONS}
   * and {@code JDK_JAVA_OPTIONS} ("supply JVM arguments ... they are not harness channels") and the harness channel's prefix
   * {@code ACHATES_} ("an environment variable whose name begins {@code ACHATES_}").
   */
  static final Set<String> ENVIRONMENT = Set.of("LD_PRELOAD", "JAVA_TOOL_OPTIONS", "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "ACHATES_");

  static Set<String> textCodes(String spec, String ownership) {
    StringBuilder parts = new StringBuilder();
    int a = spec.indexOf("### 2.7 Extracted constants");
    parts.append(spec, a, spec.indexOf("\n## 3. Nodes", a));
    int b = spec.indexOf("**L38. Statics and extracted constants**");
    parts.append(spec, b, spec.indexOf("**L39.", b));
    for (String text : List.of(spec, ownership)) {
      for (String line : text.split("\n")) {
        if (line.startsWith("|") && line.contains("L38")) {
          parts.append('\n').append(line);
        }
      }
    }
    Set<String> out = new TreeSet<>();
    Matcher m = Pattern.compile("`([A-Z][A-Z0-9_]{3,})(?::[^`]*)?`").matcher(parts);
    while (m.find()) {
      if (!m.group(1).startsWith("ACC_") && !ENVIRONMENT.contains(m.group(1))) {
        out.add(m.group(1));
      }
    }
    return out;
  }

  /** The codes of fixture-format.md 6.1's table (the header parser's table). */
  private static Set<String> rows61(String format) {
    int at = format.indexOf("### 6.1 The code-to-evidence table");
    int end = format.indexOf("### 6.2", at);
    Set<String> out = new TreeSet<>();
    Matcher m = Pattern.compile("(?m)^\\| `([A-Z][A-Z0-9_]*)` \\|").matcher(format.substring(at, end));
    while (m.find()) {
      out.add(m.group(1));
    }
    return out;
  }

  /** naming.md, "Extracted constants", Scalar: the names in "A read at the JVM access width uses ... as the field-read table does". */
  private static List<String> readNames(String naming) {
    Matcher m = Pattern.compile("A read at the JVM access width uses (.+?) as the field-read table does").matcher(naming);
    List<String> out = new ArrayList<>();
    if (m.find()) {
      Matcher c = Pattern.compile("`([A-Za-z0-9_.]+)`").matcher(m.group(1));
      while (c.find()) {
        out.add(c.group(1));
      }
    }
    return out;
  }

  // ---- naming.md's Consts.lean, as the text writes it --------------------------------------------------------------------

  private static String hex(String s) {
    StringBuilder b = new StringBuilder();
    for (byte x : s.getBytes(StandardCharsets.UTF_8)) {
      b.append(String.format("%02x", x & 0xff));
    }
    return b.toString();
  }

  private static String boundary(String d) {
    return switch (d) {
      case "Z" -> "_root_.Bool";
      case "B" -> "_root_.JByte";
      case "S" -> "_root_.JShort";
      case "C" -> "_root_.JChar";
      case "I" -> "_root_.JInt";
      case "J" -> "_root_.JLong";
      default -> "(_root_.JArrayRef " + boundary(d.substring(1)) + ")";
    };
  }

  private static String literal(String d, String v) {
    if (d.equals("Z")) {
      return v.equals("1") ? "_root_.Bool.true" : "_root_.Bool.false";
    }
    int w = switch (d) {
      case "B" -> 8;
      case "S", "C" -> 16;
      case "I" -> 32;
      default -> 64;
    };
    return v.startsWith("-") ? "(" + v + "#" + w + ")" : v + "#" + w;
  }

  /** Consts.lean by naming.md for these records, and one read of each scalar at the access width with the given names (Z, B, S, C). */
  private static String lean(List<String> records, List<String> reads) {
    StringBuilder b = new StringBuilder("import AchatesExec\nset_option maxRecDepth 16384\nnamespace «#constants»\n");
    StringBuilder r = new StringBuilder("namespace review_reads\n");
    int k = 0;
    for (String rec : records) {
      Matcher m = REC.matcher(rec);
      m.matches();
      String name = "f_" + hex(m.group(1)) + "_" + hex(m.group(2)) + "_" + hex(m.group(3));
      String desc = m.group(3);
      if (!desc.startsWith("[")) {
        Matcher v = Pattern.compile("\"value\":\"([^\"]*)\"").matcher(m.group(4));
        v.matches();
        b.append("def ").append(name).append(" : ").append(boundary(desc)).append(" := ").append(literal(desc, v.group(1))).append('\n');
        String ref = "_root_.«#constants»." + name;
        String use = switch (desc) {
          case "Z" -> reads.get(0) + " " + ref;
          case "B" -> reads.get(1) + " " + ref;
          case "S" -> reads.get(2) + " " + ref;
          case "C" -> reads.get(3) + " " + ref;
          default -> ref;
        };
        r.append("def read").append(k++).append(" : ").append(desc.equals("J") ? "_root_.JLong" : "_root_.JInt").append(" := ").append(use)
            .append('\n');
        continue;
      }
      Matcher a = Pattern.compile("\"root\":([0-9]+),\"arrays\":\\[(.*)\\]").matcher(m.group(4));
      a.matches();
      Matcher n = Pattern.compile("\\{\"id\":([0-9]+),\"type\":\"([^\"]*)\",\"elements\":\\[([^\\]]*)\\]\\}").matcher(a.group(2));
      while (n.find()) {
        String t = n.group(2);
        List<String> es = new ArrayList<>();
        for (String e : n.group(3).isEmpty() ? new String[0] : n.group(3).split(",", -1)) {
          es.add(t.startsWith("[[") ? "_root_.Option.some _root_.«#constants»." + name + "_a" + e : literal(t.substring(1), e.substring(1, e.length() - 1)));
        }
        b.append("def ").append(name).append("_a").append(n.group(1)).append(" : _root_.JArray ").append(boundary(t.substring(1)))
            .append(" := ⟨[").append(String.join(", ", es)).append("], by decide⟩\n");
      }
      b.append("def ").append(name).append(" : ").append(boundary(desc)).append(" := _root_.Option.some _root_.«#constants».").append(name)
          .append("_a").append(a.group(1)).append('\n');
      if (desc.startsWith("[[")) {
        r.append("def read").append(k++).append(" : _root_.JResult ").append(boundary(desc.substring(1))).append(" := Java.aaload _root_.«#constants».")
            .append(name).append(" 0#32\n");
      }
    }
    return b.append("end «#constants»\n").append(r).append("end review_reads\n").toString();
  }

  // ---- probes and helpers --------------------------------------------------------------------------------------------------

  /** Six scalar constants by ConstantValue (javac would fold them at the reads), no initializer, and a reader of all six. */
  private static byte[] scalars() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_FINAL | ACC_SUPER, "review/Scalars1", null, "java/lang/Object", null);
    Object[][] fs = {{"Z", 1}, {"B", -128}, {"S", 32767}, {"C", 65535}, {"I", Integer.MIN_VALUE}, {"J", Long.MAX_VALUE}};
    for (Object[] f : fs) {
      cw.visitField(ACC_STATIC | ACC_FINAL, "V" + f[0], (String) f[0], null, f[1]).visitEnd();
    }
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "f", "()J", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, "review/Scalars1", "VJ", "J");
    for (Object[] f : fs) {
      if (!f[0].equals("J")) {
        mv.visitFieldInsn(GETSTATIC, "review/Scalars1", "V" + f[0], (String) f[0]);
        mv.visitInsn(I2L);
        mv.visitInsn(LADD);
      }
    }
    mv.visitInsn(LRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * Round 2's batch probes (version 65, final, extending Object), each with {@code static final int[] A} and {@code f()} returning
   * {@code A[0]}:
   * <ul>
   *   <li>Batch2: a second {@code [I} field named "a b" (a legal JVM name that 2.2 forbids) holds A's array; g() reads it;
   *   <li>Batch2c: the same, with its own array (the control);
   *   <li>Batch4 (version 52): a second {@code [I} field G holds A's array, and reset() writes G (so G's reads are MUTABLE_STATIC);
   *       g() reads G; Batch4c: the same, with its own array (the control);
   *   <li>Batch3: a static final int named {@code <clinit>} (legal for a field, JVMS 4.2.2), ConstantValue 5, which findStaticGetter
   *       does not find;
   *   <li>BadCV: a static final int x whose ConstantValue is a CONSTANT_Long (ClassFormatError at the definition);
   *   <li>Batch3c: a static final int x whose ConstantValue is an Integer (the control of the last two);
   *   <li>GotoW: A's initializer jumps forward over 32800 bytes of iconst_0, pop: ASM writes the jump as goto_w.
   * </ul>
   */
  private static Map<String, byte[]> batchProbes() {
    Map<String, byte[]> out = new TreeMap<>();
    out.put("review/Batch2", batchClass("review/Batch2", "a b", true, null, null, false));
    out.put("review/Batch2c", batchClass("review/Batch2c", "a b", false, null, null, false));
    out.put("review/Batch4", batchClass("review/Batch4", "G", true, null, null, false));
    out.put("review/Batch4c", batchClass("review/Batch4c", "G", false, null, null, false));
    out.put("review/Batch3", batchClass("review/Batch3", null, false, "<clinit>", 5, false));
    out.put("review/BadCV", batchClass("review/BadCV", null, false, "x", 5L, false));
    out.put("review/Batch3c", batchClass("review/Batch3c", null, false, "x", 5, false));
    out.put("review/GotoW", batchClass("review/GotoW", null, false, null, null, true));
    return out;
  }

  private static byte[] batchClass(String name, String second, boolean shared, String scalar, Object cv, boolean far) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    boolean reset = second != null && second.equals("G");
    cw.visit(reset ? 52 : 65, ACC_FINAL | ACC_SUPER, name, null, "java/lang/Object", null);
    cw.visitField(ACC_STATIC | ACC_FINAL, "A", "[I", null, null).visitEnd();
    if (second != null) {
      cw.visitField(ACC_STATIC | ACC_FINAL, second, "[I", null, null).visitEnd();
    }
    if (scalar != null) {
      cw.visitField(ACC_STATIC | ACC_FINAL, scalar, "I", null, cv).visitEnd();
    }
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    if (far) {
      Label over = new Label();
      mv.visitInsn(ICONST_1);
      mv.visitJumpInsn(IFNE, over);
      for (int i = 0; i < 16400; i++) {
        mv.visitInsn(ICONST_0);
        mv.visitInsn(POP);
      }
      mv.visitLabel(over);
    }
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IASTORE);
    if (second != null && shared) {
      mv.visitInsn(DUP);
      mv.visitFieldInsn(PUTSTATIC, name, second, "[I");
    }
    mv.visitFieldInsn(PUTSTATIC, name, "A", "[I");
    if (second != null && !shared) {
      mv.visitInsn(ICONST_1);
      mv.visitIntInsn(NEWARRAY, T_INT);
      mv.visitFieldInsn(PUTSTATIC, name, second, "[I");
    }
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader(cw, name, "f", "A");
    if (second != null) {
      reader(cw, name, "g", second);
    }
    if (reset) {
      MethodVisitor r = cw.visitMethod(ACC_STATIC, "reset", "()V", null, null);
      r.visitCode();
      r.visitInsn(ICONST_1);
      r.visitIntInsn(NEWARRAY, T_INT);
      r.visitFieldInsn(PUTSTATIC, name, second, "[I");
      r.visitInsn(RETURN);
      r.visitMaxs(0, 0);
      r.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static void reader(ClassWriter cw, String owner, String method, String field) {
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, method, "()I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, owner, field, "[I");
    mv.visitInsn(ICONST_0);
    mv.visitInsn(IALOAD);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
  }

  private static MethodNode method(Map<String, ClassNode> nodes, String id) {
    int h = id.indexOf('#');
    int p = id.indexOf('(');
    ClassNode c = nodes.get(id.substring(0, h).replace('.', '/'));
    if (c == null) {
      return null;
    }
    for (MethodNode m : c.methods) {
      if (m.name.equals(id.substring(h + 1, p)) && m.desc.equals(id.substring(p))) {
        return m;
      }
    }
    return null;
  }

  private static FieldNode field(ClassNode c, String name, String desc) {
    for (FieldNode f : c.fields) {
      if (f.name.equals(name) && f.desc.equals(desc)) {
        return f;
      }
    }
    return null;
  }

  private static String pkg(String internal) {
    int i = internal.lastIndexOf('/');
    return i < 0 ? "" : internal.substring(0, i);
  }

  private static int compareBytes(String a, String b) {
    return java.util.Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
  }

  private static Map<String, byte[]> javac(String file, String text) throws IOException {
    JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
    Path dir = Files.createTempDirectory("m5t1a-text1");
    try {
      Path src = dir.resolve(file);
      Files.writeString(src, text, StandardCharsets.UTF_8);
      Path out = Files.createDirectories(dir.resolve("out"));
      ByteArrayOutputStream err = new ByteArrayOutputStream();
      if (jc.run(null, null, err, "--release", "21", "-d", out.toString(), src.toString()) != 0) {
        throw new IllegalStateException("javac " + file + ": " + err);
      }
      Map<String, byte[]> m = new TreeMap<>();
      try (var s = Files.walk(out)) {
        for (Path p : s.filter(x -> x.toString().endsWith(".class")).toList()) {
          String rel = out.relativize(p).toString().replace('\\', '/');
          m.put(rel.substring(0, rel.length() - ".class".length()), Files.readAllBytes(p));
        }
      }
      return m;
    } finally {
      try (var s = Files.walk(dir)) {
        s.sorted(java.util.Comparator.reverseOrder()).forEach(p -> p.toFile().delete());
      }
    }
  }

  /** The methods (name + descriptor) whose code holds a {@code wide} instruction, read from the class file's bytes. */
  private static Set<String> wideMethods(byte[] b) {
    Set<String> out = new HashSet<>();
    codes(b, (nameDesc, c) -> {
      for (int pc = 0; pc < c.length; ) {
        int op = c[pc] & 0xff;
        if (op == 0xc4) {
          out.add(nameDesc);
          break;
        }
        pc += length(c, pc, op);
      }
    });
    return out;
  }

  /** How many instructions of this opcode the code of the method (name + descriptor) holds, read from the class file's bytes. */
  private static int opcodeCount(byte[] b, String method, int opcode) {
    int[] n = new int[1];
    codes(b, (nameDesc, c) -> {
      if (!nameDesc.equals(method)) {
        return;
      }
      for (int pc = 0; pc < c.length; ) {
        int op = c[pc] & 0xff;
        if (op == opcode) {
          n[0]++;
        }
        pc += length(c, pc, op);
      }
    });
    return n[0];
  }

  /** Calls back with each method's name + descriptor and the bytes of its Code attribute's code. */
  private static void codes(byte[] b, java.util.function.BiConsumer<String, byte[]> each) {
    try (DataInputStream in = new DataInputStream(new ByteArrayInputStream(b))) {
      in.skipNBytes(8);
      int n = in.readUnsignedShort();
      String[] utf = new String[n];
      for (int i = 1; i < n; i++) {
        int tag = in.readUnsignedByte();
        switch (tag) {
          case 1 -> utf[i] = new String(in.readNBytes(in.readUnsignedShort()), StandardCharsets.UTF_8);
          case 3, 4, 9, 10, 11, 12, 17, 18 -> in.skipNBytes(4);
          case 5, 6 -> {
            in.skipNBytes(8);
            i++;
          }
          case 7, 8, 16, 19, 20 -> in.skipNBytes(2);
          case 15 -> in.skipNBytes(3);
          default -> throw new IOException("constant pool tag " + tag);
        }
      }
      in.skipNBytes(6);
      in.skipNBytes(2L * in.readUnsignedShort());
      for (int fm = 0; fm < 2; fm++) {
        int members = in.readUnsignedShort();
        for (int k = 0; k < members; k++) {
          in.skipNBytes(2);
          String name = utf[in.readUnsignedShort()];
          String desc = utf[in.readUnsignedShort()];
          int attrs = in.readUnsignedShort();
          for (int a = 0; a < attrs; a++) {
            String an = utf[in.readUnsignedShort()];
            byte[] body = in.readNBytes(in.readInt());
            if (fm == 1 && an.equals("Code")) {
              int len = ((body[4] & 0xff) << 24) | ((body[5] & 0xff) << 16) | ((body[6] & 0xff) << 8) | (body[7] & 0xff);
              each.accept(name + desc, java.util.Arrays.copyOfRange(body, 8, 8 + len));
            }
          }
        }
      }
    } catch (IOException e) {
      throw new IllegalStateException(e);
    }
  }

  private static int length(byte[] c, int pc, int op) {
    if (op == 0xaa || op == 0xab) {
      int base = pc + 1 + (4 - (pc + 1) % 4) % 4;
      return op == 0xaa ? base - pc + 12 + 4 * (int4(c, base + 8) - int4(c, base + 4) + 1) : base - pc + 8 + 8 * int4(c, base + 4);
    }
    return switch (op) {
      case 0x10, 0x12, 0x15, 0x16, 0x17, 0x18, 0x19, 0x36, 0x37, 0x38, 0x39, 0x3a, 0xa9, 0xbc -> 2;
      case 0x11, 0x13, 0x14, 0x84, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xbb, 0xbd, 0xc0, 0xc1, 0xc6, 0xc7 -> 3;
      case 0xc5 -> 4;
      case 0xb9, 0xba, 0xc8, 0xc9 -> 5;
      default -> op >= 0x99 && op <= 0xa8 ? 3 : 1;
    };
  }

  private static int int4(byte[] c, int at) {
    return ((c[at] & 0xff) << 24) | ((c[at + 1] & 0xff) << 16) | ((c[at + 2] & 0xff) << 8) | (c[at + 3] & 0xff);
  }
}
