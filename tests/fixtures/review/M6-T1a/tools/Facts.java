import java.nio.file.*;
import java.util.*;
import java.util.stream.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;
import kotlin.metadata.*;
import kotlin.metadata.jvm.*;

/** Reads every class file under the given dirs; prints the kotlin.Metadata facts (as the pinned kotlin-metadata-jvm reads them
 *  in strict mode) and matches them to the class file's members as KN1 and KN2 say after the second redesign (plan/M6-tasks.md,
 *  "Task 1: the design", decision M6-T1a-r2): the values of a member in the JVM's order from the library's own lists (context
 *  parameters, the extension receiver, the value parameters, or the setter's value: setterParameter when the library gives one and
 *  the property's returnType when it gives none; a non-empty contextReceiverTypes refuses the member; the two synthetic signatures
 *  and a delegated property's field get no fact), and the three guards, each refusing the whole member: the exact signature, the
 *  arity, and the types by position, where a position is compared only against the descriptors the JVM allows for its type
 *  (forms(): a primitive array, an Array of a boxed element, a scalar or an unsigned type as itself or its box, Unit as V or its
 *  class; a class outside kotlin is not compared) and a flag is placed by the descriptor (place(): nullable on an array or class
 *  type, unsigned on its own primitive). A `kn2` line per fact gives the guards' verdict and the flags it would place. Round 3
 *  (docs/reviews/M6-T1a.md, "Step 0, round 3") brought the tool here from the architect's docs/notes/m6-t1a-r2/Facts3.java, and
 *  added the class-level lists that the reader never reads (a KmClass's contextReceiverTypes: a hidden constructor parameter). */
public class Facts {
  static String ty(KmType t) {
    if (t == null) return "-";
    KmClassifier c = t.getClassifier();
    String n = c instanceof KmClassifier.Class k ? k.getName() : c instanceof KmClassifier.TypeParameter p ? "T#" + p.getId() : c instanceof KmClassifier.TypeAlias a ? "alias:" + a.getName() : c.toString();
    StringBuilder sb = new StringBuilder(n);
    if (!t.getArguments().isEmpty()) {
      sb.append("<");
      for (int i = 0; i < t.getArguments().size(); i++) { KmTypeProjection pj = t.getArguments().get(i); sb.append(i > 0 ? "," : "").append(pj.getType() == null ? "*" : ty(pj.getType())); }
      sb.append(">");
    }
    if (Attributes.isNullable(t)) sb.append("?");
    if (Attributes.isDefinitelyNonNull(t)) sb.append("&Any");
    if (t.getAbbreviatedType() != null) sb.append("{abbr=" + ty(t.getAbbreviatedType()) + "}");
    if (t.getFlexibleTypeUpperBound() != null) sb.append("{flex-upper=" + ty(t.getFlexibleTypeUpperBound().getType()) + "}");
    return sb.toString();
  }
  /** The parameter types of a method descriptor, one string each. */
  static List<String> params(String desc) {
    List<String> out = new ArrayList<>(); int i = 1;
    while (desc.charAt(i) != ')') {
      int s = i;
      while (desc.charAt(i) == '[') i++;
      if (desc.charAt(i) == 'L') i = desc.indexOf(';', i);
      i++; out.add(desc.substring(s, i));
    }
    return out;
  }
  static int arity(String desc) { return params(desc).size(); }
  static final Map<String, String> PRIM_ARR = Map.of("kotlin/BooleanArray", "[Z", "kotlin/ByteArray", "[B", "kotlin/ShortArray", "[S", "kotlin/CharArray", "[C", "kotlin/IntArray", "[I", "kotlin/LongArray", "[J");
  static final Map<String, String> SCALAR = Map.of("kotlin/Boolean", "Z", "kotlin/Byte", "B", "kotlin/Short", "S", "kotlin/Char", "C", "kotlin/Int", "I", "kotlin/Long", "J");
  static final Map<String, String> UNSIGNED = Map.of("kotlin/UByte", "B", "kotlin/UShort", "S", "kotlin/UInt", "I", "kotlin/ULong", "J");
  static final Map<String, String> BOX = Map.of("kotlin/Boolean", "Ljava/lang/Boolean;", "kotlin/Byte", "Ljava/lang/Byte;", "kotlin/Short", "Ljava/lang/Short;", "kotlin/Char", "Ljava/lang/Character;", "kotlin/Int", "Ljava/lang/Integer;", "kotlin/Long", "Ljava/lang/Long;");
  /** Redesign r2 (decision M6-T1a-r2), KN2's third guard: the descriptors that the JVM allows for the type, or null where the
   *  table does not compare it. element: the type is an element of an array (a reference on the JVM, so kotlinc boxes it). */
  static Set<String> forms(KmType t, boolean element) {
    if (t == null) return null;
    if (t.getClassifier() instanceof KmClassifier.TypeAlias) throw new IllegalStateException("a type-alias classifier at a value: refuse the member");
    if (!(t.getClassifier() instanceof KmClassifier.Class k)) return null;
    String n = k.getName();
    if (PRIM_ARR.containsKey(n)) return Set.of(PRIM_ARR.get(n));
    if (n.equals("kotlin/Array")) {
      if (t.getArguments().size() != 1) return null;
      KmTypeProjection pj = t.getArguments().get(0);
      if (pj.getType() == null || pj.getVariance() == KmVariance.IN) return null;
      Set<String> in = forms(pj.getType(), true);
      if (in == null) return null;
      Set<String> out = new TreeSet<>(); for (String s : in) out.add("[" + s); return out;
    }
    if (element) {
      if (SCALAR.containsKey(n)) return Set.of(BOX.get(n));
      if (UNSIGNED.containsKey(n)) return Set.of("L" + n + ";");
      return null;
    }
    if (SCALAR.containsKey(n)) return Set.of(SCALAR.get(n), BOX.get(n));
    if (UNSIGNED.containsKey(n)) return Set.of(UNSIGNED.get(n), "L" + n + ";");
    if (n.equals("kotlin/Unit")) return Set.of("V", "Lkotlin/Unit;");
    return null;
  }
  static String place(KmType t, String d) {
    if (Attributes.isNullable(t) && (d.startsWith("[") || d.startsWith("L"))) return "nullable";
    if (t.getClassifier() instanceof KmClassifier.Class k && UNSIGNED.containsKey(k.getName()) && UNSIGNED.get(k.getName()).equals(d)) return "unsigned";
    return null;
  }
  static String kn2(List<KmType> values, List<String> names, KmType ret, String desc, boolean ctxReceivers) {
    if (ctxReceivers) return "NO FACT (context receivers: a list the reader refuses)";
    List<String> ps = params(desc); String rd = desc.substring(desc.indexOf(')') + 1);
    if (ps.size() != values.size()) return "NO FACT (arity: desc " + ps.size() + " vs fact " + values.size() + ")";
    List<String> flags = new ArrayList<>();
    try {
      for (int i = 0; i < ps.size(); i++) {
        Set<String> f = forms(values.get(i), false);
        if (f != null && !f.contains(ps.get(i))) return "NO FACT (types at " + i + ": " + ty(values.get(i)) + "->" + f + " vs " + ps.get(i) + ")";
        String pl = place(values.get(i), ps.get(i)); if (pl != null) flags.add(names.get(i) + ":" + pl);
      }
      if (ret != null) {
        Set<String> f = forms(ret, false);
        if (f != null && !f.contains(rd)) return "NO FACT (types at ret: " + ty(ret) + "->" + f + " vs " + rd + ")";
        String pl = place(ret, rd); if (pl != null) flags.add("ret:" + pl);
      }
    } catch (IllegalStateException e) { return "NO FACT (" + e.getMessage() + ")"; }
    return "ok flags=" + flags;
  }
  static String kn2Field(KmType t, String fdesc) {
    Set<String> f = forms(t, false);
    if (f != null && !f.contains(fdesc)) return "NO FACT (types: " + ty(t) + "->" + f + " vs " + fdesc + ")";
    String pl = place(t, fdesc); return "ok flags=" + (pl == null ? "[]" : "[" + pl + "]");
  }
  record Fact(String kind, String sig, List<String> values, String member, String kn2) {}
  public static void main(String[] args) throws Exception {
    List<Path> files = new ArrayList<>();
    for (String a : args) try (Stream<Path> s = Files.walk(Path.of(a))) { s.filter(p -> p.toString().endsWith(".class")).sorted().forEach(files::add); }
    for (Path f : files) {
      ClassNode cn = new ClassNode();
      new ClassReader(Files.readAllBytes(f)).accept(cn, 0);
      List<AnnotationNode> vis = cn.visibleAnnotations == null ? List.of() : cn.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).toList();
      List<AnnotationNode> inv = cn.invisibleAnnotations == null ? List.of() : cn.invisibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).toList();
      System.out.println("\n### " + cn.name + " (v" + (cn.version & 0xffff) + ", access 0x" + Integer.toHexString(cn.access) + "): Metadata visible=" + vis.size() + " invisible=" + inv.size());
      if (vis.isEmpty()) continue;
      if (vis.size() > 1) System.out.println("  KN1: two visible kotlin.Metadata annotations: no facts for this class (the library would read the first)");
      AnnotationNode an = vis.get(0);
      Map<String, Object> m = new HashMap<>();
      for (int i = 0; i < an.values.size(); i += 2) m.put((String) an.values.get(i), an.values.get(i + 1));
      int[] mv = m.get("mv") instanceof int[] ia ? ia : ((List<?>) m.get("mv")).stream().mapToInt(o -> (Integer) o).toArray();
      String[] d1 = m.get("d1") == null ? new String[0] : ((List<?>) m.get("d1")).toArray(String[]::new);
      String[] d2 = m.get("d2") == null ? new String[0] : ((List<?>) m.get("d2")).toArray(String[]::new);
      kotlin.Metadata md = JvmMetadataUtil.Metadata((Integer) m.getOrDefault("k", 1), mv, d1, d2, (String) m.getOrDefault("xs", ""), (String) m.getOrDefault("pn", ""), (Integer) m.getOrDefault("xi", 0));
      KotlinClassMetadata km;
      try { km = KotlinClassMetadata.readStrict(md); }
      catch (Throwable t) { System.out.println("  readStrict: " + t + " (k=" + m.get("k") + " mv=" + Arrays.toString(mv) + ")");
        try { KotlinClassMetadata l = KotlinClassMetadata.readLenient(md); System.out.println("  readLenient: " + l.getClass().getSimpleName() + " version " + l.getVersion()); } catch (Throwable t2) { System.out.println("  readLenient: " + t2); }
        continue; }
      System.out.println("  kind " + km.getClass().getSimpleName() + " version " + km.getVersion() + " k=" + m.get("k"));
      List<Fact> facts = new ArrayList<>();
      KmDeclarationContainer dc = km instanceof KotlinClassMetadata.Class c ? c.getKmClass() : km instanceof KotlinClassMetadata.FileFacade ff ? ff.getKmPackage() : km instanceof KotlinClassMetadata.MultiFileClassPart mp ? mp.getKmPackage() : null;
      if (km instanceof KotlinClassMetadata.MultiFileClassFacade mf) System.out.println("  multifile facade parts " + mf.getPartClassNames() + ": kind 4, no facts (KN1)");
      if (dc == null) { System.out.println("  (no declaration container: no facts)"); continue; }
      if (dc instanceof KmClass kc0 && !kc0.getContextReceiverTypes().isEmpty()) System.out.println("  KN1: class-level contextReceiverTypes " + kc0.getContextReceiverTypes().size() + ": a list of KmClass that the reader never reads; the constructor's hidden parameter is refused by the arity (round 3, R3-N2)");
      for (KmFunction fn : dc.getFunctions()) {
        JvmMethodSignature s = JvmExtensionsKt.getSignature(fn);
        List<String> vals = new ArrayList<>(); List<KmType> types = new ArrayList<>(); List<String> names = new ArrayList<>();
        for (KmValueParameter cp : fn.getContextParameters()) { vals.add("ctx " + cp.getName() + ":" + ty(cp.getType())); types.add(cp.getType()); names.add("ctx " + cp.getName()); }
        for (KmType ct : fn.getContextReceiverTypes()) vals.add("ctxrecv:" + ty(ct));
        if (fn.getReceiverParameterType() != null) { vals.add("recv:" + ty(fn.getReceiverParameterType())); types.add(fn.getReceiverParameterType()); names.add("recv"); }
        for (KmValueParameter vp : fn.getValueParameters()) { vals.add(vp.getName() + ":" + ty(vp.getType()) + (vp.getVarargElementType() != null ? "(vararg " + ty(vp.getVarargElementType()) + ")" : "")); types.add(vp.getType()); names.add(vp.getName()); }
        String extra = (Attributes.isSuspend(fn) ? " suspend" : "") + (Attributes.isInline(fn) ? " inline" : "");
        String v = s == null ? "NO SIGNATURE" : kn2(types, names, fn.getReturnType(), s.getDescriptor(), !fn.getContextReceiverTypes().isEmpty());
        facts.add(new Fact("fun " + fn.getName() + extra, s == null ? null : s.toString(), vals, "ret:" + ty(fn.getReturnType()), v));
      }
      if (dc instanceof KmClass kc) for (KmConstructor k : kc.getConstructors()) {
        JvmMethodSignature s = JvmExtensionsKt.getSignature(k);
        List<String> vals = new ArrayList<>(); List<KmType> types = new ArrayList<>(); List<String> names = new ArrayList<>();
        for (KmValueParameter vp : k.getValueParameters()) { vals.add(vp.getName() + ":" + ty(vp.getType())); types.add(vp.getType()); names.add(vp.getName()); }
        String v = s == null ? "NO SIGNATURE" : kn2(types, names, null, s.getDescriptor(), false);
        facts.add(new Fact("ctor", s == null ? null : s.toString(), vals, "", v));
      }
      for (KmProperty p : dc.getProperties()) {
        String extra = (Attributes.isVar(p) ? " var" : " val") + (Attributes.isLateinit(p) ? " lateinit" : "") + (Attributes.isDelegated(p) ? " delegated" : "") + (Attributes.isConst(p) ? " const" : "");
        List<String> ctx = new ArrayList<>(); List<KmType> types = new ArrayList<>(); List<String> names = new ArrayList<>();
        for (KmValueParameter cp : p.getContextParameters()) { ctx.add("ctx " + cp.getName() + ":" + ty(cp.getType())); types.add(cp.getType()); names.add("ctx " + cp.getName()); }
        for (KmType ct : p.getContextReceiverTypes()) ctx.add("ctxrecv:" + ty(ct));
        if (p.getReceiverParameterType() != null) { ctx.add("recv:" + ty(p.getReceiverParameterType())); types.add(p.getReceiverParameterType()); names.add("recv"); }
        boolean ctxR = !p.getContextReceiverTypes().isEmpty();
        JvmFieldSignature fs = JvmExtensionsKt.getFieldSignature(p);
        JvmMethodSignature gs = JvmExtensionsKt.getGetterSignature(p);
        JvmMethodSignature ss = JvmExtensionsKt.getSetterSignature(p);
        JvmMethodSignature as = JvmExtensionsKt.getSyntheticMethodForAnnotations(p);
        JvmMethodSignature ds = JvmExtensionsKt.getSyntheticMethodForDelegate(p);
        String t = ty(p.getReturnType());
        if (fs != null) facts.add(new Fact("prop " + p.getName() + extra + " field", fs.toString(), List.of(), "type:" + t, Attributes.isDelegated(p) ? "NO FACT (delegated: the field holds the delegate, N4)" : kn2Field(p.getReturnType(), fs.getDescriptor())));
        if (gs != null) facts.add(new Fact("prop " + p.getName() + extra + " getter", gs.toString(), ctx, "ret:" + t, kn2(types, names, p.getReturnType(), gs.getDescriptor(), ctxR)));
        if (ss != null) {
          List<String> v = new ArrayList<>(ctx); List<KmType> st = new ArrayList<>(types); List<String> sn = new ArrayList<>(names);
          KmValueParameter sp = p.getSetterParameter();
          v.add((sp == null ? "<no setterParameter>" : sp.getName()) + ":" + (sp == null ? t : ty(sp.getType())));
          st.add(sp != null ? sp.getType() : p.getReturnType()); sn.add(sp != null ? sp.getName() : "<value>");
          facts.add(new Fact("prop " + p.getName() + extra + " setter", ss.toString(), v, "", kn2(st, sn, null, ss.getDescriptor(), ctxR)));
        }
        if (as != null) facts.add(new Fact("prop " + p.getName() + " $annotations", as.toString(), List.of(), "", "NO FACT (syntheticMethodForAnnotations: no value slot)"));
        if (ds != null) facts.add(new Fact("prop " + p.getName() + " $delegate-method", ds.toString(), List.of(), "", "NO FACT (syntheticMethodForDelegate: no value slot)"));
        if (fs == null && gs == null && ss == null) facts.add(new Fact("prop " + p.getName() + extra + " (no JVM signature)", null, List.of(), "type:" + t, "NO SIGNATURE"));
      }
      // members of the class file
      Map<String, List<String>> named = new LinkedHashMap<>();
      for (MethodNode mn : cn.methods) named.put(mn.name + mn.desc, new ArrayList<>());
      for (FieldNode fn : cn.fields) named.put(fn.name + ":" + fn.desc, new ArrayList<>());
      for (Fact ft : facts) {
        String where = ft.sig == null ? "NO SIGNATURE" : named.containsKey(ft.sig) ? "member" : "NO SUCH MEMBER in this class file";
        String ar = "";
        if (ft.sig != null && ft.sig.contains("(")) { int da = arity(ft.sig.substring(ft.sig.indexOf('('))); ar = " arity desc=" + da + " fact=" + ft.values.size() + (da == ft.values.size() ? "" : " MISMATCH"); }
        System.out.println("  fact " + ft.kind + " -> " + ft.sig + " [" + where + "]" + ar + " values=" + ft.values + " " + ft.member);
        if (ft.sig != null && named.containsKey(ft.sig)) { named.get(ft.sig).add(ft.kind); System.out.println("    kn2 " + ft.sig + ": " + ft.kn2); }
      }
      for (MethodNode mn : cn.methods) {
        List<String> fs = named.get(mn.name + mn.desc);
        String fl = ((mn.access & Opcodes.ACC_STATIC) != 0 ? " static" : "") + ((mn.access & Opcodes.ACC_SYNTHETIC) != 0 ? " SYNTHETIC" : "") + ((mn.access & Opcodes.ACC_BRIDGE) != 0 ? " bridge" : "") + ((mn.access & Opcodes.ACC_ABSTRACT) != 0 ? " abstract" : "") + ((mn.access & Opcodes.ACC_PRIVATE) != 0 ? " private" : "");
        System.out.println("  method " + mn.name + mn.desc + fl + " : facts " + fs.size() + (fs.size() == 1 ? " (" + fs.get(0) + ")" : fs.size() > 1 ? " TWO-OR-MORE " + fs : " (none)"));
      }
      for (FieldNode fn : cn.fields) {
        List<String> fs = named.get(fn.name + ":" + fn.desc);
        String fl = ((fn.access & Opcodes.ACC_STATIC) != 0 ? " static" : "") + ((fn.access & Opcodes.ACC_SYNTHETIC) != 0 ? " SYNTHETIC" : "") + ((fn.access & Opcodes.ACC_FINAL) != 0 ? " final" : "") + ((fn.access & Opcodes.ACC_PRIVATE) != 0 ? " private" : "");
        System.out.println("  field " + fn.name + ":" + fn.desc + fl + " : facts " + fs.size() + (fs.size() == 1 ? " (" + fs.get(0) + ")" : fs.size() > 1 ? " TWO-OR-MORE " + fs : " (none)"));
      }
    }
  }
}
