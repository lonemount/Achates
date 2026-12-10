import achates.emit.LeanEmitter;
import achates.ir.IrReader;
import achates.own.OwnChecker;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import java.util.stream.Stream;

/**
 * M4-T4b reviewer step: a second reader of docs/naming.md (Reemit of M1-S1; Reemit2 of M2-T6a, Reemit3 of M3-T4a with -Dsecond) against the
 * product emitter on documents of M4, block by block (Reemit.judgeBlocks): `Types` and `Consts` whole (the structures of the value and owned
 * classes, by the reader's own type classes of docs/ownership.md section 3), the head of each other module, every block the reader writes (the
 * formats of `Bridge`, the definitions and entries of the records of its milestone, the registry lines) standing in the product's module, the
 * names with the overload suffix of M4. A record of M3 or M4 is outside these readers (Reemit.m3Body, m4Record): its function is judged in
 * full by review/M3-T4a (Flow objects: review/M4-T4a's Reemit4 over the checker's facts).
 *
 * <pre>
 *   ObjectsBlocks <lean-reserved.txt> <dir or .ir.json>...      [-Dsecond=Reemit|Reemit2|Reemit3]
 * </pre>
 * The checker's manifest of each document is handed to the reader (its rejections are listed in Funs, as a manifest golden would be). A
 * document the product refuses (no manifest: a limit; an exception of the checker) is counted and named, not judged. A document whose
 * difference goes away with the leaf rule off is a document of a leaf class that the checker takes as open before M4-T16d: counted and named
 * ("until M4-T16d"), not failed. Prints "objects judged N, same S, differ D, product refused R, until M4-T16d U, records written W, formats F";
 * exit 0 when D is 0.
 */
public final class ObjectsBlocks {
    public static void main(String[] a) throws Exception { System.exit(run(System.getProperty("second", "Reemit"), a)); }

    @SuppressWarnings("unchecked")
    public static int run(String secondName, String[] a) throws Exception {
        Class<?> cls = Class.forName(secondName);
        java.lang.reflect.Constructor<?> ctor = cls.getDeclaredConstructor(Path.class);
        ctor.setAccessible(true);
        Object second = ctor.newInstance(Path.of(a[0]));
        Method emit = cls.getMethod("emit", Map.class);
        Method setManifest = cls.getMethod("setManifest", List.class);
        Method parse = parser();
        List<Path> files = new ArrayList<>();
        for (int i = 1; i < a.length; i++) {
            Path p = Path.of(a[i]);
            if (Files.isDirectory(p)) try (Stream<Path> st = Files.list(p)) { st.filter(f -> f.toString().endsWith(".ir.json")).sorted().forEach(files::add); }
            else files.add(p);
        }
        int judged = 0, same = 0, differ = 0, refused = 0, written = 0, formats = 0;
        TreeSet<String> refusedNames = new TreeSet<>(), leafNames = new TreeSet<>();
        for (Path f : files) {
            String name = f.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(f);
            Map<String, String> product;
            byte[] manifest;
            try {
                product = LeanEmitter.emit(IrReader.read(bytes)).files();
                manifest = OwnChecker.check(bytes).manifestBytes();
            } catch (Exception | Error e) { refused++; refusedNames.add(name); continue; }
            judged++;
            Map<String, Object> doc = (Map<String, Object>) parse.invoke(null, new String(bytes, StandardCharsets.UTF_8));
            Map<String, Object> man = (Map<String, Object>) parse.invoke(null, new String(manifest, StandardCharsets.UTF_8));
            List<String> problems = judge(second, emit, setManifest, doc, man, product);
            if (!problems.isEmpty()) {
                Reemit.leafRule = false;
                List<String> noLeaf = judge(second, emit, setManifest, doc, man, product);
                Reemit.leafRule = true;
                if (noLeaf.isEmpty() && hasLeaf(doc)) { leafNames.add(name); same++; continue; }
                differ++;
                for (String pr : problems) System.out.println("DIFF " + name + ": " + pr);
                continue;
            }
            same++;
            for (Object m : (List<Object>) doc.get("methods")) if (!Reemit.notModeled((Map<String, Object>) m, Set(second, doc)) && (!(second instanceof Reemit) || m1Record((Map<String, Object>) m))) written++;
            formats += Reemit.blocks("Bridge", product.get("Bridge.lean")).stream().filter(b -> b.contains(".«#fmt» : _root_.Bridge.Fmt :=")).count();
        }
        if (!refusedNames.isEmpty()) System.out.println("product refused: " + String.join(" ", refusedNames));
        if (!leafNames.isEmpty()) System.out.println("until M4-T16d (a leaf class the checker takes as open): " + String.join(" ", leafNames));
        System.out.println("objects judged " + judged + ", same " + same + ", differ " + differ + ", product refused " + refused + ", until M4-T16d " + leafNames.size()
                + ", records written " + written + ", formats " + formats);
        return differ == 0 ? 0 : 1;
    }

    /** The records the reader leaves out of a document: refused, rejected by the checker, of M3 or M4 (the reader's own notEmitted). */
    @SuppressWarnings("unchecked")
    static java.util.Set<String> Set(Object second, Map<String, Object> doc) throws Exception {
        Object base = second instanceof Reemit r ? r : field(second, "base");
        return ((Reemit) base).notEmitted((List<Map<String, Object>>) (Object) doc.get("methods"));
    }
    static Object field(Object o, String name) throws Exception { var fd = o.getClass().getDeclaredField(name); fd.setAccessible(true); return fd.get(o); }

    @SuppressWarnings("unchecked")
    static List<String> judge(Object second, Method emit, Method setManifest, Map<String, Object> doc, Map<String, Object> man, Map<String, String> product) throws Exception {
        setManifest.invoke(second, (List<Object>) man.get("methods"));
        Map<String, String> modules;
        if (second instanceof Reemit r) {
            // the M1 reader writes the straight-line records (as M1-S1's Goldens: the rest is the M2 readers'), with the names and the head of Funs
            // over every record of the document, and the document's class records for Types and the formats of Bridge
            List<Map<String, Object>> all = (List<Map<String, Object>>) doc.get("methods"), m1 = new ArrayList<>();
            for (Map<String, Object> m : all) if (m1Record(m)) m1.add(m);
            Map<String, Object> restricted = new java.util.LinkedHashMap<>(doc);
            restricted.put("methods", m1);
            try { modules = new java.util.LinkedHashMap<>(r.emit(restricted, all)); }
            catch (RuntimeException e) { return List.of("the reader refuses the document: " + e); }
            String f = modules.get("Funs");
            modules.put("Funs", r.funsHead(all) + f.substring(r.funsHead(m1).length()));
        } else {
            try { modules = (Map<String, String>) emit.invoke(second, doc); }
            catch (java.lang.reflect.InvocationTargetException e) { return List.of("the reader refuses the document: " + e.getCause()); }
        }
        List<String> out = new ArrayList<>(Reemit.judgeBlocks(modules, mod -> product.get(mod + ".lean")));
        // M4-T16e reviewer step: a reader that keeps the blocks through a method it does not write out of Funs judges them as whole groups (Reemit3.judgeMixed)
        Method mixed = null;
        try { mixed = second.getClass().getMethod("judgeMixed", String.class); } catch (NoSuchMethodException e) { }
        if (mixed != null) out.addAll((List<String>) mixed.invoke(second, product.get("Funs.lean")));
        return out;
    }

    /** A straight-line record of M1: lifted, no node of M3 or M4, and only `assign`, `check.divisor` and `return` with no call. */
    @SuppressWarnings("unchecked")
    static boolean m1Record(Map<String, Object> m) {
        if (m.containsKey("refused") || Reemit.m3Body(m) || m.containsKey("outlines")) return false;
        for (Map<String, Object> st : (List<Map<String, Object>>) m.get("body")) if (!List.of("assign", "check.divisor", "return").contains((String) st.get("k"))) return false;
        return !m.toString().contains("k=call");
    }

    @SuppressWarnings("unchecked")
    static boolean hasLeaf(Map<String, Object> doc) {
        Map<String, Map<String, Object>> recs = Reemit.records(doc);
        java.util.Set<String> supers = new java.util.HashSet<>();
        for (Map<String, Object> r : recs.values()) supers.add((String) r.get("super"));
        for (var e : recs.entrySet()) if ("class".equals(e.getValue().get("kind")) && "java.lang.Object".equals(e.getValue().get("super")) && !supers.contains(e.getKey())) return true;
        return false;
    }

    /** The JSON reader of the set that compiles this driver: the M2-T1a reviewer's Spec2, else the M1-T1a reviewer's Canon. */
    static Method parser() throws Exception {
        for (String c : List.of("Spec2$Json", "Canon$Json")) {
            try { Method m = Class.forName(c).getDeclaredMethod("parse", String.class); m.setAccessible(true); return m; } catch (ClassNotFoundException e) { }
        }
        throw new IllegalStateException("no JSON reader (Spec2 or Canon) on the class path");
    }
}
