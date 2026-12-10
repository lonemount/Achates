import achates.ir.Ir;
import achates.kotlin.MetadataFacts;
import java.io.PrintStream;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;
import kotlin.metadata.*;
import kotlin.metadata.jvm.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

/**
 * Round 1 of M6-T1b's review (a helper, not a fixture): every member of every class file under the given directories, as the
 * production reader gives it (achates.kotlin.MetadataFacts, compiled by run.sh from frontend/kotlin's sources) and as the text
 * gives it (docs/ir-spec.md 6a): KN1's class conditions (exactly one visible kotlin.Metadata, a strict read, the version interval
 * 1.1.0 to 2.5.0, kinds 1, 2 and 5; a document compiler other than kotlinc gives nothing), KN1's table of values (written here from
 * the table), and KN2's three guards and the placement from review/M6-T1a's tools/Facts.java (Facts.kn2, Facts.kn2Field), whose
 * flags are named by descriptor position here (p0, p1, ..., ret). A static field sets no flag (KN3). One line per member:
 * `agree <verdict>` or `DISAGREE production <p> text <t>`.
 *
 * Usage: Reader1b <reader out> <forged out> <classes dir> <forged class file>...: every class of the directory with the compiler
 * kotlinc into the first file; each forged annotation of the README, and each document compiler, on each named class file into the
 * second. A disagreement is a line of its own in either file, and the last line counts them.
 */
public class Reader1b {
  record Mention(List<KmType> values, KmType ret, String noFact) {}

  /** The text's verdict for every member of the class: null for the whole class when KN1 gives it no facts. */
  static Map<String, String> text(ClassNode cn, Ir.Compiler compiler) {
    Map<String, String> out = new LinkedHashMap<>();
    String classWhy = null;
    List<AnnotationNode> vis = cn.visibleAnnotations == null ? List.of() : cn.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).toList();
    KmDeclarationContainer dc = null;
    if (compiler != Ir.Compiler.kotlinc) classWhy = "compiler " + compiler;
    else if (vis.size() != 1) classWhy = vis.size() + " visible kotlin.Metadata";
    else {
      AnnotationNode an = vis.get(0);
      Map<String, Object> m = new HashMap<>();
      for (int i = 0; i < an.values.size(); i += 2) m.put((String) an.values.get(i), an.values.get(i + 1));
      int[] mv = m.get("mv") instanceof int[] ia ? ia : m.get("mv") == null ? new int[0] : ((List<?>) m.get("mv")).stream().mapToInt(o -> (Integer) o).toArray();
      String[] d1 = m.get("d1") == null ? new String[0] : ((List<?>) m.get("d1")).toArray(String[]::new);
      String[] d2 = m.get("d2") == null ? new String[0] : ((List<?>) m.get("d2")).toArray(String[]::new);
      kotlin.Metadata md = JvmMetadataUtil.Metadata((Integer) m.getOrDefault("k", 1), mv, d1, d2, (String) m.getOrDefault("xs", ""), (String) m.getOrDefault("pn", ""), (Integer) m.getOrDefault("xi", 0));
      KotlinClassMetadata km = null;
      try { km = KotlinClassMetadata.readStrict(md); } catch (IllegalArgumentException e) { classWhy = "strict read refuses"; }
      if (km != null) {
        JvmMetadataVersion v = km.getVersion();
        if (v.compareTo(new JvmMetadataVersion(1, 1, 0)) < 0 || v.compareTo(new JvmMetadataVersion(2, 5, 0)) > 0) classWhy = "version " + v + " outside 1.1.0 to 2.5.0";
        else if (km instanceof KotlinClassMetadata.Class c) dc = c.getKmClass();
        else if (km instanceof KotlinClassMetadata.FileFacade f) dc = f.getKmPackage();
        else if (km instanceof KotlinClassMetadata.MultiFileClassPart p) dc = p.getKmPackage();
        else classWhy = "kind " + km.getClass().getSimpleName();
      }
    }
    Map<String, List<Mention>> methods = new HashMap<>(), fields = new HashMap<>();
    if (dc != null) mentions(dc, methods, fields);
    for (MethodNode mn : cn.methods) {
      String sig = mn.name + mn.desc;
      List<Mention> ms = methods.getOrDefault(sig, List.of());
      String v;
      if (classWhy != null) v = "no fact (" + classWhy + ")";
      else if (ms.isEmpty()) v = "no fact (no signature names it)";
      else if (ms.size() > 1) v = "no fact (" + ms.size() + " signatures name it)";
      else if (ms.get(0).noFact() != null) v = "no fact (" + ms.get(0).noFact() + ")";
      else {
        List<String> names = new ArrayList<>();
        for (int i = 0; i < ms.get(0).values().size(); i++) names.add("p" + i);
        String k = Facts.kn2(ms.get(0).values(), names, ms.get(0).ret(), mn.desc, false);
        v = k.startsWith("ok flags=") ? "flags " + k.substring("ok flags=".length()) : "no fact (" + k + ")";
      }
      out.put("method " + sig + ((mn.access & Opcodes.ACC_STATIC) != 0 ? " static" : ""), v);
    }
    for (FieldNode fn : cn.fields) {
      String sig = fn.name + ":" + fn.desc;
      List<Mention> ms = fields.getOrDefault(sig, List.of());
      String v;
      if (classWhy != null) v = "no fact (" + classWhy + ")";
      else if ((fn.access & Opcodes.ACC_STATIC) != 0) v = "no fact (a static field: no class-record slot, KN3)";
      else if (ms.isEmpty()) v = "no fact (no signature names it)";
      else if (ms.size() > 1) v = "no fact (" + ms.size() + " signatures name it)";
      else if (ms.get(0).noFact() != null) v = "no fact (" + ms.get(0).noFact() + ")";
      else {
        String k = Facts.kn2Field(ms.get(0).ret(), fn.desc);
        v = k.startsWith("ok flags=") ? "flags " + k.substring("ok flags=".length()) : "no fact (" + k + ")";
      }
      out.put("field " + sig + ((fn.access & Opcodes.ACC_STATIC) != 0 ? " static" : ""), v);
    }
    return out;
  }

  /** KN1's table, row by row: the values in descriptor order and the return or field value of each recorded signature. */
  static void mentions(KmDeclarationContainer dc, Map<String, List<Mention>> methods, Map<String, List<Mention>> fields) {
    for (KmFunction f : dc.getFunctions()) {
      List<KmType> v = new ArrayList<>();
      f.getContextParameters().forEach(p -> v.add(p.getType()));
      if (f.getReceiverParameterType() != null) v.add(f.getReceiverParameterType());
      f.getValueParameters().forEach(p -> v.add(p.getType()));
      @SuppressWarnings("deprecation") boolean ctxr = !f.getContextReceiverTypes().isEmpty();
      add(methods, JvmExtensionsKt.getSignature(f), new Mention(v, f.getReturnType(), ctxr ? "context receivers" : null));
    }
    if (dc instanceof KmClass kc) for (KmConstructor c : kc.getConstructors()) {
      add(methods, JvmExtensionsKt.getSignature(c), new Mention(c.getValueParameters().stream().map(KmValueParameter::getType).toList(), null, null));
    }
    for (KmProperty p : dc.getProperties()) {
      List<KmType> pre = new ArrayList<>();
      p.getContextParameters().forEach(c -> pre.add(c.getType()));
      if (p.getReceiverParameterType() != null) pre.add(p.getReceiverParameterType());
      @SuppressWarnings("deprecation") boolean ctxr = !p.getContextReceiverTypes().isEmpty();
      String no = ctxr ? "context receivers" : null;
      add(methods, JvmExtensionsKt.getGetterSignature(p), new Mention(pre, p.getReturnType(), no));
      List<KmType> set = new ArrayList<>(pre);
      set.add(p.getSetterParameter() != null ? p.getSetterParameter().getType() : p.getReturnType());
      add(methods, JvmExtensionsKt.getSetterSignature(p), new Mention(set, null, no));
      JvmFieldSignature fs = JvmExtensionsKt.getFieldSignature(p);
      if (fs != null) fields.computeIfAbsent(fs.getName() + ":" + fs.getDescriptor(), k -> new ArrayList<>())
          .add(new Mention(List.of(), p.getReturnType(), no != null ? no : Attributes.isDelegated(p) ? "the delegate's field" : null));
      add(methods, JvmExtensionsKt.getSyntheticMethodForAnnotations(p), new Mention(List.of(), null, "syntheticMethodForAnnotations"));
      add(methods, JvmExtensionsKt.getSyntheticMethodForDelegate(p), new Mention(List.of(), null, "syntheticMethodForDelegate"));
    }
  }

  static void add(Map<String, List<Mention>> m, JvmMethodSignature s, Mention x) {
    if (s != null) m.computeIfAbsent(s.getName() + s.getDescriptor(), k -> new ArrayList<>()).add(x);
  }

  static String flags(MetadataFacts.Flags f, String at) {
    List<String> out = new ArrayList<>();
    if (f.nullable()) out.add(at + ":nullable");
    if (f.unsigned()) out.add(at + ":unsigned");
    return String.join(", ", out);
  }

  /** The production reader's verdict for every member, in the same words. */
  static Map<String, String> production(ClassNode cn, Ir.Compiler compiler) {
    MetadataFacts facts = MetadataFacts.read(cn, compiler);
    Map<String, String> out = new LinkedHashMap<>();
    for (MethodNode mn : cn.methods) {
      boolean st = (mn.access & Opcodes.ACC_STATIC) != 0;
      Optional<MetadataFacts.MethodFlags> f = facts.method(mn.name, mn.desc);
      String v = "no fact";
      if (f.isPresent()) {
        MetadataFacts.MethodFlags mf = f.get();
        List<String> parts = new ArrayList<>();
        for (int i = 0; i < mf.parameters().size(); i++) { String s = flags(mf.parameters().get(i), "p" + i); if (!s.isEmpty()) parts.add(s); }
        String r = flags(mf.result(), "ret"); if (!r.isEmpty()) parts.add(r);
        v = "flags [" + String.join(", ", parts) + "]";
        int n = Type.getArgumentTypes(mn.desc).length;
        if (mf.parameters().size() != n) v += " PARAMETER COUNT " + mf.parameters().size() + " vs descriptor " + n;
        if (mf.hasReceiver() == st) v += " RECEIVER " + mf.hasReceiver() + " on a " + (st ? "static" : "instance") + " method";
        if (mf.hasReceiver() && !mf.irParameter(0).equals(MetadataFacts.Flags.NONE)) v += " FLAG ON THE IR RECEIVER";
        for (int i = 0; i < n; i++) if (!mf.irParameter(i + (mf.hasReceiver() ? 1 : 0)).equals(mf.parameters().get(i))) v += " IR POSITION " + i + " MOVED";
      }
      out.put("method " + mn.name + mn.desc + (st ? " static" : ""), v);
    }
    for (FieldNode fn : cn.fields) {
      Optional<MetadataFacts.Flags> f = facts.field(fn.name, fn.desc);
      String s = f.map(x -> flags(x, "f")).orElse(null);
      out.put("field " + fn.name + ":" + fn.desc + ((fn.access & Opcodes.ACC_STATIC) != 0 ? " static" : ""),
          f.isEmpty() ? "no fact" : "flags [" + s.replace("f:", "") + "]");
    }
    if (!facts.owner().equals(cn.name)) out.put("owner", "OWNER " + facts.owner() + " of " + cn.name);
    return out;
  }

  /** A character outside ASCII 0x21-0x7E as <U+XXXX>, so the pins stay ASCII. */
  static String esc(String s) {
    StringBuilder b = new StringBuilder();
    s.codePoints().forEach(cp -> b.append(cp > 0x1f && cp < 0x7f ? Character.toString(cp) : String.format("<U+%04X>", cp)));
    return b.toString();
  }

  static int compare(String title, ClassNode cn, Ir.Compiler compiler, boolean print) {
    Map<String, String> p = production(cn, compiler), t = text(cn, compiler);
    int bad = 0;
    if (print) System.out.println("### " + esc(title));
    for (String k : p.keySet()) {
      String pv = p.get(k), tv = t.getOrDefault(k, "absent");
      boolean same = pv.equals(tv) || pv.equals("no fact") && tv.startsWith("no fact");
      if (!same) bad++;
      if (print || !same) System.out.println("  " + esc(same ? "agree " + tv : "DISAGREE production " + pv + " | text " + tv) + "  " + esc(k));
    }
    return bad;
  }

  static ClassNode node(Path f) throws Exception {
    ClassNode cn = new ClassNode();
    new ClassReader(Files.readAllBytes(f)).accept(cn, ClassReader.SKIP_CODE);
    return cn;
  }

  static void set(ClassNode cn, String key, Object value) {
    AnnotationNode a = cn.visibleAnnotations.stream().filter(x -> x.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow();
    int i = a.values.indexOf(key);
    if (i < 0) { a.values.add(key); a.values.add(value); } else a.values.set(i + 1, value);
  }

  public static void main(String[] args) throws Exception {
    // Reader1b <reader out> <forged out> <classes dir> <forged class file>...
    List<Path> files = new ArrayList<>();
    try (Stream<Path> s = Files.walk(Path.of(args[2]))) { s.filter(p -> p.toString().endsWith(".class")).sorted().forEach(files::add); }
    PrintStream stdout = System.out;
    int bad = 0, classes = 0, members = 0, withFacts = 0;
    try (PrintStream out = new PrintStream(Files.newOutputStream(Path.of(args[0])), true, "UTF-8")) {
      System.setOut(out);
      for (Path f : files) {
        ClassNode cn = node(f);
        bad += compare(cn.name, cn, Ir.Compiler.kotlinc, true);
        classes++;
        for (String v : production(cn, Ir.Compiler.kotlinc).values()) { members++; if (v.startsWith("flags")) withFacts++; }
      }
      System.out.println("== " + classes + " classes, " + members + " members, " + withFacts + " with a fact in production; " + bad + " disagree");
    }
    // Forged annotations (KN1's class conditions), each on every named class file, and the document compilers.
    Map<String, java.util.function.Consumer<ClassNode>> forgeries = new LinkedHashMap<>();
    forgeries.put("k=3", c -> set(c, "k", 3));
    forgeries.put("k=4", c -> set(c, "k", 4));
    forgeries.put("k absent (the annotation's default 1)", c -> { AnnotationNode a = c.visibleAnnotations.stream().filter(x -> x.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow(); int i = a.values.indexOf("k"); if (i >= 0) { a.values.remove(i); a.values.remove(i); } });
    for (int[] mv : List.of(new int[]{1, 0, 0}, new int[]{1, 1, 0}, new int[]{1, 4, 0}, new int[]{2, 4, 0}, new int[]{2, 5, 0}, new int[]{2, 5, 1}, new int[]{2, 6, 0}, new int[]{2, 4}, new int[]{}))
      forgeries.put("mv=" + Arrays.toString(mv), c -> set(c, "mv", Arrays.stream(mv).boxed().collect(Collectors.toList())));
    forgeries.put("mv=[2, 5, 0] with the strict-semantics bit of xi", c -> { set(c, "mv", List.of(2, 5, 0)); set(c, "xi", 8); });
    forgeries.put("two visible kotlin.Metadata", c -> c.visibleAnnotations.add(c.visibleAnnotations.stream().filter(x -> x.desc.equals("Lkotlin/Metadata;")).findFirst().orElseThrow()));
    forgeries.put("invisible kotlin.Metadata", c -> { c.invisibleAnnotations = c.visibleAnnotations; c.visibleAnnotations = null; });
    forgeries.put("d1 emptied", c -> set(c, "d1", new ArrayList<>()));
    int forgedBad = 0;
    try (PrintStream out = new PrintStream(Files.newOutputStream(Path.of(args[1])), true, "UTF-8")) {
      System.setOut(out);
      for (int i = 3; i < args.length; i++) {
        Path f = Path.of(args[i]);
        for (var e : forgeries.entrySet()) {
          ClassNode cn = node(f);
          e.getValue().accept(cn);
          int b = compare(cn.name + " forged " + e.getKey(), cn, Ir.Compiler.kotlinc, false);
          long n = production(cn, Ir.Compiler.kotlinc).values().stream().filter(v -> v.startsWith("flags")).count();
          System.out.println((b == 0 ? "agree " : "DISAGREE ") + esc(cn.name) + " forged " + e.getKey() + ": " + n + " members with a fact");
          forgedBad += b;
        }
        for (Ir.Compiler c : Ir.Compiler.values()) {
          ClassNode cn = node(f);
          int b = compare(cn.name + " compiler " + c, cn, c, false);
          long n = production(cn, c).values().stream().filter(v -> v.startsWith("flags")).count();
          System.out.println((b == 0 ? "agree " : "DISAGREE ") + esc(cn.name) + " compiler " + c + ": " + n + " members with a fact");
          forgedBad += b;
        }
      }
      System.out.println("== forged: " + forgedBad + " disagree");
    }
    System.setOut(stdout);
    System.out.println("reader: " + classes + " classes, " + members + " members, " + bad + " disagree; forged: " + forgedBad + " disagree");
  }
}
