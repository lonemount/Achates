import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * M5-T1d's dry run (reviewer, 2026-10-10): the static reads of the golden IR documents of M2Goldens' fixtures (tests/fixtures/{java,kotlin,
 * review}; the public goldens' reads are review/M4-F2's Refusals2's, and none has a constant), by docs/ir-spec.md L38 and 2.7 as review/M1-S1's
 * {@link Statics5} reads them (the reviewer's second reading of the text; the tool is never called). The M2 readings leave the records of M5
 * out (review/M2-T1a's {@code M5Scope}: a {@code static} place, a {@code CLINIT_SIDE_EFFECT} row, a read that the trusted record does not
 * give the generic row); this judge is where those records' reads are read from the text, for every compiler. For each golden
 * {@code tests/fixtures/expected/ir/<compiler>/<stem>.ir.json}, on the class files of {@code build/fixtures/<compiler>/<stem>/} (what
 * {@code achates fixtures golden} lifts; the analysed classes of the run, 2.6):
 * <ol>
 *   <li>at each {@code getstatic} of each record's method (in code order, reachable or not), the rows whose codes a static read carries
 *       ({@link Statics5#staticReadRow}) are exactly the outcome's: the generic row (unlinked), the stage's row (refused before extraction),
 *       or the walk's rows, none for a constant; a lifted record has no row, so each of its reads is a constant;</li>
 *   <li>a {@code CLINIT_SIDE_EFFECT} row is at a {@code getstatic} of the method (section 7 gives the code at the reading instruction alone,
 *       and V-RSN-4 requires that {@code at});</li>
 *   <li>{@code constants} (2.7): present exactly when a lifted record has a {@code load} of a {@code static} place; its keys are exactly the
 *       keys those places name, sorted by the UTF-8 bytes of the three components, none twice; each record is the outcome's record for a
 *       read of that key in a lifted record (the extraction of 2.7, the batch of D read in a loader that holds D alone).</li>
 * </ol>
 * <pre>java Reads6a &lt;repo root&gt; [&lt;expected ir dir&gt;]</pre> Prints a FAIL line per difference and a summary; exit 0 when nothing failed.
 */
public final class Reads6a {
    /** The goldens of M2Goldens' fixtures: the first directory under {@code expected/ir/<compiler>/}. */
    static final java.util.Set<String> SCOPE = java.util.Set.of("java", "kotlin", "review");
    static int fails = 0, docs = 0, docsWithReads = 0, reads = 0, unlinked = 0, refused = 0, extracted = 0, constantDocs = 0, constants = 0;

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }

    public static void main(String[] a) throws Exception {
        Path root = Path.of(a[0]).toAbsolutePath();
        Path expected = a.length > 1 ? Path.of(a[1]).toAbsolutePath() : root.resolve("tests/fixtures/expected/ir");
        for (String compiler : List.of("javac", "ecj", "kotlinc", "assembler")) {
            Path dir = expected.resolve(compiler);
            if (!Files.isDirectory(dir)) continue;
            List<Path> goldens;
            try (Stream<Path> s = Files.walk(dir)) {
                goldens = s.filter(p -> p.toString().endsWith(".ir.json")).filter(p -> SCOPE.contains(dir.relativize(p).getName(0).toString())).sorted().toList();
            }
            for (Path g : goldens) {
                String rel = dir.relativize(g).toString().replace(java.io.File.separatorChar, '/');
                String stem = rel.substring(0, rel.length() - ".ir.json".length());
                String name = stem + " (" + compiler + ")";
                docs++;
                try { one(name, Files.readString(g, StandardCharsets.UTF_8), root.resolve("build/fixtures/" + compiler).resolve(stem)); }
                catch (RuntimeException e) { fail(name + ": " + e); }
            }
        }
        System.out.println("static reads (M5-T1d dry run, L38 by Statics5): " + docs + " goldens, " + docsWithReads + " with reads, " + reads + " reads ("
                + unlinked + " unlinked, " + refused + " refused by a stage, " + extracted + " extracted), " + constantDocs + " documents with constants ("
                + constants + " records), " + fails + " failures");
        System.exit(fails == 0 ? 0 : 1);
    }

    static Map<String, byte[]> classes(Path dir) throws java.io.IOException {
        Map<String, byte[]> out = new TreeMap<>();
        try (Stream<Path> s = Files.walk(dir)) {
            for (Path p : (Iterable<Path>) s.filter(x -> x.toString().endsWith(".class"))::iterator) {
                String rel = dir.relativize(p).toString().replace(java.io.File.separatorChar, '/');
                out.put(rel.substring(0, rel.length() - 6), Files.readAllBytes(p));
            }
        }
        return out;
    }

    static void one(String name, String text, Path classDir) throws Exception {
        Map<String, Object> doc = Spec2.m(Spec2.Json.parse(text));
        if (!Files.isDirectory(classDir)) { fail(name + ": no build output " + classDir + " (run `achates fixtures build --out build/fixtures`)"); return; }
        Map<String, byte[]> classes = classes(classDir);
        Statics5 statics = null;
        Map<String, Map<String, Object>> extractedRecords = new HashMap<>();   // key (class, name, type) -> the outcome's record, from reads of lifted records
        Map<String, String> placeKeys = new TreeMap<>(Reads6a::compareKeys);  // the keys the lifted records' static places name
        boolean any = false;
        for (Object x : Spec2.l(doc.get("methods"))) {
            Map<String, Object> rec = Spec2.m(x);
            String id = (String) rec.get("id");
            int hash = id.indexOf('#'), paren = id.indexOf('(', hash);
            String cls = id.substring(0, hash).replace('.', '/'), mname = id.substring(hash + 1, paren), desc = id.substring(paren);
            byte[] bytes = classes.get(cls);
            if (bytes == null) { fail(name + ": " + id + ": no class file " + cls + ".class in " + classDir); continue; }
            ClassNode cn = new ClassNode();
            new ClassReader(bytes).accept(cn, 0);
            MethodNode mn = null;
            for (MethodNode m : cn.methods) if (m.name.equals(mname) && m.desc.equals(desc)) mn = m;
            if (mn == null) { fail(name + ": " + id + ": no such method in " + cls + ".class"); continue; }
            List<FieldInsnNode> gets = new ArrayList<>();
            for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() == Opcodes.GETSTATIC) gets.add((FieldInsnNode) n);
            List<Long> offsets = new ArrayList<>();
            for (Statics5.Raw.RawMethod m : new Statics5.Raw(bytes).methods)
                if (m.name().equals(mname) && m.desc().equals(desc) && m.code() != null) for (int[] in : Statics5.Raw.walk(m.code())) if (in[1] == 0xb2) offsets.add((long) in[0]);
            if (offsets.size() != gets.size()) { fail(name + ": " + id + ": " + gets.size() + " getstatic(s) by ASM, " + offsets.size() + " in the raw code"); continue; }
            boolean lifted = !rec.containsKey("refused");
            List<Map<String, Object>> rows = new ArrayList<>();
            for (Object o : Spec2.l(rec.get("refused"))) rows.add(Spec2.m(o));
            // 2. CLINIT_SIDE_EFFECT only at a getstatic of the method
            for (Map<String, Object> r : rows)
                if ("CLINIT_SIDE_EFFECT".equals(r.get("code")) && !(r.get("at") instanceof Long at && offsets.contains(at)))
                    fail(name + ": " + id + ": CLINIT_SIDE_EFFECT " + (r.get("at") == null ? "without an offset" : "at " + r.get("at") + ", which is not a getstatic of the method"));
            if (gets.isEmpty()) { if (lifted) collectPlaces(rec, placeKeys, name, id); continue; }
            any = true;
            if (statics == null) statics = new Statics5(classes);
            List<String> bad = new ArrayList<>();
            for (int k = 0; k < gets.size(); k++) {
                long at = offsets.get(k);
                Statics5.Outcome o;
                try { o = statics.read(cn, gets.get(k)); }
                catch (RuntimeException e) { fail(name + ": " + id + ": the reading of L38 failed at " + at + " (" + e + ")"); continue; }
                reads++;
                switch (o.kind) { case UNLINKED -> unlinked++; case REFUSED -> refused++; case EXTRACTED -> extracted++; }
                List<String> want = new ArrayList<>(), got = new ArrayList<>();
                for (String[] row : o.rows()) want.add(row[0] + (row[1] == null ? "" : ":" + row[1]));
                for (Map<String, Object> r : rows)
                    if (r.get("at") instanceof Long n && n == at && Statics5.staticReadRow(r.get("code"), r.get("detail")))
                        got.add(r.get("code") + (r.containsKey("detail") ? ":" + r.get("detail") : ""));
                if (!want.equals(got)) bad.add("at " + at + " (" + gets.get(k).owner + "." + gets.get(k).name + ":" + gets.get(k).desc + ") L38 gives "
                        + (want.isEmpty() ? "no row (" + o.text() + ")" : String.join(" and ", want)) + ", the golden has " + (lifted ? "a body" : got.isEmpty() ? "no row" : String.join(" and ", got)));
                if (lifted && o.kind == Statics5.Kind.EXTRACTED && o.record != null)
                    extractedRecords.put(key(gets.get(k).owner.replace('/', '.'), gets.get(k).name, gets.get(k).desc), o.record);
            }
            if (!bad.isEmpty()) fail(name + ": " + id + ": static read(s) not what L38 gives: " + String.join("; ", bad));
            if (lifted) collectPlaces(rec, placeKeys, name, id);
        }
        if (any) docsWithReads++;
        // 3. constants (2.7)
        List<Object> cs = doc.containsKey("constants") ? Spec2.l(doc.get("constants")) : null;
        if (placeKeys.isEmpty()) { if (cs != null) fail(name + ": a constants member, and no lifted record loads a static place"); return; }
        if (cs == null || cs.isEmpty()) { fail(name + ": no constants member, and lifted records load " + show(placeKeys.keySet())); return; }
        constantDocs++;
        List<String> keys = new ArrayList<>();
        for (Object c : cs) {
            Map<String, Object> m = Spec2.m(c);
            String k = key((String) m.get("class"), (String) m.get("name"), (String) m.get("type"));
            keys.add(k);
            constants++;
            Map<String, Object> want = extractedRecords.get(k);
            if (want == null) { fail(name + ": the constant " + show(List.of(k)) + " is no record of an extracted read of a lifted record"); continue; }
            String w = M4Scope.compact(want), gtext = M4Scope.compact(m);
            if (!w.equals(gtext)) fail(name + ": the constant " + show(List.of(k)) + " is not 2.7's record:\n   golden: " + gtext + "\n   L38:    " + w);
        }
        List<String> sorted = new ArrayList<>(keys);
        sorted.sort(Reads6a::compareKeys);
        if (!keys.equals(new ArrayList<>(placeKeys.keySet()))) fail(name + ": the constants' keys " + show(keys) + " are not the keys the lifted records' static places name, sorted by 2.7 " + show(placeKeys.keySet()));
        else if (!keys.equals(sorted)) fail(name + ": the constants are not sorted by 2.7");
    }

    /** The keys of the {@code static} places of a lifted record (its body and its outlines: every map with {@code "k":"static"}). */
    static void collectPlaces(Object v, Map<String, String> out, String name, String id) {
        if (v instanceof Map<?, ?> m) {
            if ("static".equals(m.get("k"))) {
                String k = key((String) m.get("class"), (String) m.get("name"), (String) m.get("type"));
                out.put(k, id);
            }
            for (Object x : m.values()) collectPlaces(x, out, name, id);
        } else if (v instanceof List<?> l) for (Object x : l) collectPlaces(x, out, name, id);
    }

    /** A field key (2.7: class, name, type), the three components joined by NUL (no component holds it: 2.2). */
    static String key(String cls, String name, String type) { return cls + "\0" + name + "\0" + type; }

    static String show(java.util.Collection<String> keys) {
        List<String> out = new ArrayList<>();
        for (String k : keys) out.add(k.replace('\0', ' '));
        return out.toString();
    }

    /** 2.7's order: lexicographic by the UTF-8 bytes of the three components, component by component. */
    static int compareKeys(String a, String b) {
        String[] x = a.split("\0", -1), y = b.split("\0", -1);
        for (int i = 0; i < 3; i++) {
            int c = Arrays.compareUnsigned(x[i].getBytes(StandardCharsets.UTF_8), y[i].getBytes(StandardCharsets.UTF_8));
            if (c != 0) return c;
        }
        return 0;
    }
}
