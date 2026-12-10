import achates.ir.Ir;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.metadata.KmClass;
import kotlin.metadata.KmConstructor;
import kotlin.metadata.KmDeclarationContainer;
import kotlin.metadata.KmFunction;
import kotlin.metadata.KmProperty;
import kotlin.metadata.KmType;
import kotlin.metadata.KmValueParameter;
import kotlin.metadata.jvm.JvmExtensionsKt;
import kotlin.metadata.jvm.JvmMethodSignature;
import kotlin.metadata.jvm.KotlinClassMetadata;
import org.objectweb.asm.tree.AnnotationNode;
import org.objectweb.asm.tree.ClassNode;

/**
 * M6-F6's judge of the `kotlin` patches (a helper, not a fixture). It is loaded in one class loader per variant, after that variant's
 * achates.kotlin classes (the patched reader, or the unpatched one for `control`), with review/M6-T1b's tools/Reader1b.java and
 * review/M6-T1a's tools/Facts.java. For every member of every class file it compares three readings:
 *   text        Reader1b.text: KN1 to KN3 as docs/ir-spec.md 6a gives them;
 *   production  Reader1b.production: the reader of this variant;
 *   entry       the text with the one defect that the variant's catalog entry describes, and nothing else (predict below).
 * and prints, for each member where they do not all agree, one line `<verdict> <variant> <class> <member> | production <p> | text <t>
 * | entry <e>`: `entry` (production = entry, not text: the plant moved it as its bug says), `MISSED` (production = text, entry moved),
 * `OTHER` (production is neither: the patch plants something its entry does not say). As Reader1b does, every `no fact (...)` is one
 * reading, "no fact". The last line counts them, and the members of the class files of review/M6-T1b's part 6 where production and text
 * differ (a DISAGREE line there).
 *
 * The entries' readings (mutation/catalog.toml, M6-F6):
 *   kotlin-nullable-fact-dropped-return  no `ret:nullable` (a function's and a getter's `returnType`);
 *   kotlin-nullable-fact-dropped-param   no `p<i>:nullable` at any parameter position of a member the guards passed (round 2: the entry
 *                                        as the test writer widened it in 5b685adca, after round 1's F2): the three lists of a function,
 *                                        a constructor, a getter or a setter, and a setter's last position, the setter value (KN1's
 *                                        table: "the getter's list, then the setter value", from `setterParameter` or `returnType`);
 *   kotlin-nullable-fact-dropped-field   no `nullable` on a field;
 *   kotlin-arity-guard-dropped           a member whose descriptor has more parameters than its values is mapped from the start of the
 *                                        descriptor (guards 1 and 3 and the placement on the values' positions, no flag after them);
 *   kotlin-unsigned-classifier-as-signed no `unsigned` on an `I` or `J` position (the classifiers `kotlin/UInt`, `kotlin/ULong`; KN2's
 *                                        placement pairs them with `I` and `J` only); guard 3 and every other flag as the text has them.
 *   kotlin-fact-wrong-overload           (round 2, the entry of 5b685adca) KN2 guard 1 by name alone: a method is read with the
 *                                        member of the first recorded signature whose name is its own, in KN1's walk (functions, then
 *                                        a class's constructors, then properties: getter, setter, the two synthetic methods); one
 *                                        member there, or none, as guard 1 counts them; then guards 2 and 3 and the placement on the
 *                                        method's own descriptor (Facts.kn2). A field is read as the text reads it.
 */
public final class Judge6f {
    record Mention(String kind, List<KmType> values, KmType ret, String noFact) {}

    static String norm(String s) { return s.startsWith("no fact") ? "no fact" : s; }

    /** Facts.forms gives a Set.of, whose order changes from one JVM to the next: each `->[...]` of a detail is printed sorted. */
    static String canon(String s) {
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("->\\[([^\\]]*)\\]").matcher(s);
        StringBuilder b = new StringBuilder();
        while (m.find()) m.appendReplacement(b, java.util.regex.Matcher.quoteReplacement("->[" + String.join(", ", new java.util.TreeSet<>(List.of(m.group(1).split(", ")))) + "]"));
        return m.appendTail(b).toString();
    }

    static List<String> tokens(String flags) {
        String in = flags.substring("flags [".length(), flags.length() - 1);
        return in.isEmpty() ? new ArrayList<>() : new ArrayList<>(List.of(in.split(", ")));
    }

    static String flags(List<String> t) { return "flags [" + String.join(", ", t) + "]"; }

    /** KN1's table with the kind of each row (Reader1b.mentions with the row's name). */
    @SuppressWarnings("deprecation")
    static void mentions(KmDeclarationContainer dc, Map<String, List<Mention>> methods, Map<String, List<Mention>> fields, Map<String, List<String>> byName,
            Map<String, String> first) {
        for (KmFunction f : dc.getFunctions()) {
            List<KmType> v = new ArrayList<>();
            f.getContextParameters().forEach(p -> v.add(p.getType()));
            if (f.getReceiverParameterType() != null) v.add(f.getReceiverParameterType());
            f.getValueParameters().forEach(p -> v.add(p.getType()));
            JvmMethodSignature s = JvmExtensionsKt.getSignature(f);
            add(methods, s, new Mention("fun", v, f.getReturnType(), f.getContextReceiverTypes().isEmpty() ? null : "context receivers"));
            first(first, s);
            if (s != null) byName.computeIfAbsent(s.getName(), k -> new ArrayList<>()).add(s.getName() + s.getDescriptor());
        }
        if (dc instanceof KmClass kc) for (KmConstructor c : kc.getConstructors()) {
            add(methods, JvmExtensionsKt.getSignature(c), new Mention("ctor", c.getValueParameters().stream().map(KmValueParameter::getType).toList(), null, null));
            first(first, JvmExtensionsKt.getSignature(c));
        }
        for (KmProperty p : dc.getProperties()) {
            List<KmType> pre = new ArrayList<>();
            p.getContextParameters().forEach(c -> pre.add(c.getType()));
            if (p.getReceiverParameterType() != null) pre.add(p.getReceiverParameterType());
            String no = p.getContextReceiverTypes().isEmpty() ? null : "context receivers";
            add(methods, JvmExtensionsKt.getGetterSignature(p), new Mention("getter", pre, p.getReturnType(), no));
            first(first, JvmExtensionsKt.getGetterSignature(p));
            List<KmType> set = new ArrayList<>(pre);
            set.add(p.getSetterParameter() != null ? p.getSetterParameter().getType() : p.getReturnType());
            add(methods, JvmExtensionsKt.getSetterSignature(p), new Mention("setter", set, null, no));
            first(first, JvmExtensionsKt.getSetterSignature(p));
            var fs = JvmExtensionsKt.getFieldSignature(p);
            if (fs != null) fields.computeIfAbsent(fs.getName() + ":" + fs.getDescriptor(), k -> new ArrayList<>()).add(new Mention("field", List.of(), p.getReturnType(), no));
            for (JvmMethodSignature sy : new JvmMethodSignature[] {JvmExtensionsKt.getSyntheticMethodForAnnotations(p), JvmExtensionsKt.getSyntheticMethodForDelegate(p)}) {
                add(methods, sy, new Mention("synthetic", List.of(), null, "a synthetic method of a property"));
                first(first, sy);
            }
        }
    }

    static void first(Map<String, String> first, JvmMethodSignature s) {
        if (s != null) first.putIfAbsent(s.getName(), s.getName() + s.getDescriptor());
    }

    static void add(Map<String, List<Mention>> m, JvmMethodSignature s, Mention x) {
        if (s != null) m.computeIfAbsent(s.getName() + s.getDescriptor(), k -> new ArrayList<>()).add(x);
    }

    static KmDeclarationContainer container(ClassNode cn) {
        List<AnnotationNode> vis = cn.visibleAnnotations == null ? List.of() : cn.visibleAnnotations.stream().filter(a -> a.desc.equals("Lkotlin/Metadata;")).toList();
        if (vis.size() != 1) return null;
        try {
            KotlinClassMetadata km = KotlinClassMetadata.readStrict(Forge6fMeta.metadata(vis.get(0)));
            if (km.getVersion().compareTo(new kotlin.metadata.jvm.JvmMetadataVersion(1, 1, 0)) < 0
                    || km.getVersion().compareTo(new kotlin.metadata.jvm.JvmMetadataVersion(2, 5, 0)) > 0) return null;
            return km instanceof KotlinClassMetadata.Class c ? c.getKmClass() : km instanceof KotlinClassMetadata.FileFacade f ? f.getKmPackage()
                    : km instanceof KotlinClassMetadata.MultiFileClassPart p ? p.getKmPackage() : null;
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    /** The descriptor of a flag's position: p<i>, ret, or the field's own. */
    static String positionDesc(String key, String token) {
        if (key.startsWith("field ")) return key.substring(key.indexOf(':') + 1).split(" ")[0];
        String sig = key.substring("method ".length()).split(" ")[0];
        String desc = sig.substring(sig.indexOf('('));
        String pos = token.substring(0, token.indexOf(':'));
        if (pos.equals("ret")) return desc.substring(desc.indexOf(')') + 1);
        return Facts.params(desc).get(Integer.parseInt(pos.substring(1)));
    }

    /** The text with the arity guard replaced by the mapping from the start of the descriptor (kotlin-arity-guard-dropped). */
    static String arityFree(Mention m, String desc, String text) {
        List<String> ps = Facts.params(desc);
        if (m == null || m.noFact() != null || ps.size() <= m.values().size() || !text.contains("NO FACT (arity:")) return text;
        String rd = desc.substring(desc.indexOf(')') + 1);
        List<String> out = new ArrayList<>();
        try {
            for (int i = 0; i < m.values().size(); i++) {
                Set<String> f = Facts.forms(m.values().get(i), false);
                if (f != null && !f.contains(ps.get(i))) return "no fact (types at " + i + " after the descriptor's start)";
                String pl = Facts.place(m.values().get(i), ps.get(i));
                if (pl != null) out.add("p" + i + ":" + pl);
            }
            if (m.ret() != null) {
                Set<String> f = Facts.forms(m.ret(), false);
                if (f != null && !f.contains(rd)) return "no fact (types at ret)";
                String pl = Facts.place(m.ret(), rd);
                if (pl != null) out.add("ret:" + pl);
            }
        } catch (IllegalStateException e) {
            return "no fact (" + e.getMessage() + ")";
        }
        return flags(out);
    }

    /** kotlin-fact-wrong-overload: the method read with the member of the first recorded signature of its name. */
    static String byNameAlone(String key, Map<String, List<Mention>> ms, Map<String, String> first) {
        String sig = key.substring("method ".length()).split(" ")[0];
        String name = sig.substring(0, sig.indexOf('(')), desc = sig.substring(sig.indexOf('('));
        String f = first.get(name);
        if (f == null) return "no fact (no signature of this name)";
        List<Mention> c = ms.get(f);
        if (c.size() != 1) return "no fact (" + c.size() + " signatures name " + f + ")";
        Mention m = c.get(0);
        if (m.noFact() != null) return "no fact (" + m.noFact() + ")";
        List<String> names = new ArrayList<>();
        for (int i = 0; i < m.values().size(); i++) names.add("p" + i);
        String k = Facts.kn2(m.values(), names, m.ret(), desc, false);
        return k.startsWith("ok flags=") ? "flags " + k.substring("ok flags=".length()) : "no fact (" + k + ")";
    }

    static String predict(String variant, String key, String text, Mention m, Map<String, List<Mention>> ms, Map<String, String> first) {
        if (variant.equals("control")) return text;
        boolean field = key.startsWith("field ");
        if (variant.equals("kotlin-fact-wrong-overload")) return field ? text : byNameAlone(key, ms, first);   // no container: no name
        if (variant.equals("kotlin-arity-guard-dropped")) {
            if (field) return text;
            String sig = key.substring("method ".length()).split(" ")[0];
            return arityFree(m, sig.substring(sig.indexOf('(')), text);
        }
        if (!text.startsWith("flags [")) return text;
        List<String> t = tokens(text);
        switch (variant) {
            case "kotlin-nullable-fact-dropped-return" -> t.remove("ret:nullable");
            case "kotlin-nullable-fact-dropped-field" -> { if (field) t.remove("nullable"); }
            case "kotlin-nullable-fact-dropped-param" -> { if (!field) t.removeIf(x -> x.matches("p[0-9]+:nullable")); }
            case "kotlin-unsigned-classifier-as-signed" -> t.removeIf(x -> x.endsWith("unsigned") && Set.of("I", "J").contains(positionDesc(key, x.equals("unsigned") ? "f:unsigned" : x)));
            default -> throw new IllegalArgumentException("no reading for " + variant);
        }
        return flags(t);
    }

    /** One line per member that does not agree, then the counts. part6 holds the class files of review/M6-T1b's part 6. */
    public static List<String> judge(String variant, List<String> files, List<String> part6) throws Exception {
        List<String> out = new ArrayList<>();
        Map<String, Integer> counts = new LinkedHashMap<>();
        for (String v : List.of("entry", "MISSED", "OTHER")) counts.put(v, 0);
        int members = 0, disagree6 = 0;
        Set<String> six = Set.copyOf(part6);
        for (String file : files) {
            ClassNode cn = Reader1b.node(Path.of(file));
            Map<String, String> p = Reader1b.production(cn, Ir.Compiler.kotlinc), t = Reader1b.text(cn, Ir.Compiler.kotlinc);
            Map<String, List<Mention>> ms = new HashMap<>(), fs = new HashMap<>();
            Map<String, List<String>> byName = new LinkedHashMap<>();
            Map<String, String> firsts = new LinkedHashMap<>();
            KmDeclarationContainer dc = container(cn);
            if (dc != null) mentions(dc, ms, fs, byName, firsts);
            for (String k : p.keySet()) {
                members++;
                String pv = p.get(k), tv = t.getOrDefault(k, "absent");
                String sig = k.substring(k.indexOf(' ') + 1).split(" ")[0];
                List<Mention> cands = k.startsWith("field ") ? fs.get(sig) : ms.get(sig);
                Mention m = cands != null && cands.size() == 1 ? cands.get(0) : null;
                String ev = predict(variant, k, tv, m, ms, firsts);
                if (six.contains(file) && !norm(pv).equals(norm(tv))) disagree6++;
                if (norm(pv).equals(norm(tv)) && norm(ev).equals(norm(tv))) continue;
                String v = norm(pv).equals(norm(ev)) ? "entry" : norm(pv).equals(norm(tv)) ? "MISSED" : "OTHER";
                counts.merge(v, 1, Integer::sum);
                out.add(canon(v + " " + variant + " " + Reader1b.esc(cn.name) + " " + Reader1b.esc(k) + " | production " + pv + " | text " + tv + " | entry " + ev));
            }
            if (variant.equals("control")) {
                // KN2 guard 1 by name alone (kotlin-fact-wrong-overload): each JVM method that shares its name with another recorded signature,
                // read with the values of the first signature of that name, as the text's guards 2 and 3 then judge them.
                for (var e : byName.entrySet()) {
                    if (e.getValue().size() < 2) continue;
                    String first = e.getValue().get(0);
                    Mention fm = ms.get(first).get(0);
                    for (String other : e.getValue().subList(1, e.getValue().size())) {
                        List<String> names = new ArrayList<>();
                        for (int i = 0; i < fm.values().size(); i++) names.add("p" + i);
                        out.add(canon("name-only " + Reader1b.esc(cn.name) + " " + other + " read with the values of " + first + ": "
                                + Facts.kn2(fm.values(), names, fm.ret(), other.substring(other.indexOf('(')), false)
                                + " | text " + t.getOrDefault("method " + other + " static", t.get("method " + other))));
                    }
                }
            }
        }
        out.add("== " + variant + ": " + files.size() + " classes, " + members + " members; entry " + counts.get("entry") + ", MISSED " + counts.get("MISSED")
                + ", OTHER " + counts.get("OTHER") + "; part 6 (review/M6-T1b) DISAGREE " + disagree6);
        return out;
    }
}

/** The annotation's values as a kotlin.Metadata (Reader1b's reading, kept here so that Judge6f needs no forger class). */
final class Forge6fMeta {
    static kotlin.Metadata metadata(AnnotationNode an) {
        Map<String, Object> m = new HashMap<>();
        for (int i = 0; i < an.values.size(); i += 2) m.put((String) an.values.get(i), an.values.get(i + 1));
        int[] mv = m.get("mv") instanceof int[] ia ? ia : m.get("mv") == null ? new int[0] : ((List<?>) m.get("mv")).stream().mapToInt(o -> (Integer) o).toArray();
        String[] d1 = m.get("d1") == null ? new String[0] : ((List<?>) m.get("d1")).toArray(String[]::new);
        String[] d2 = m.get("d2") == null ? new String[0] : ((List<?>) m.get("d2")).toArray(String[]::new);
        return kotlin.metadata.jvm.JvmMetadataUtil.Metadata((Integer) m.getOrDefault("k", 1), mv, d1, d2, (String) m.getOrDefault("xs", ""), (String) m.getOrDefault("pn", ""), (Integer) m.getOrDefault("xi", 0));
    }
}
