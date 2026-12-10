import achates.emit.LeanEmitter;
import achates.ir.IrReader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;

/**
 * M4-T4b reviewer step (plan/M4.md, "Carried from M3-D2": the set compares the names the emitter writes with the sealed set, extended to
 * object arguments): every global name that the product writes in `Funs.lean` and `Types.lean` of documents of M4 (the model; `Bridge.lean`
 * is the value format's library), outside what the package itself declares. The run.sh compares the `Java.<name>`s with the sealed set of
 * tools/Library.lean, and every other name with the names of the runtime that are no operation (types, `Option`, `Bool`, the exception
 * values of `JExn`), so that an operation written in another namespace than `Java` (which AchatesProof.Sealed does not scan) is seen.
 * M5-T1c reviewer step: `Consts.lean` is part of the model too (docs/naming.md, "Extracted constants": the literals of the extracted scalars
 * and the nodes of the arrays, which `Funs` reads as `_root_.«#constants».…`): its text is read with the others, and its declarations
 * (`def «#constants».f_…`) are the package's own.
 *
 * <pre>  ObjNames <dir or .ir.json>...    prints "NAME <name>" once per name, then "objects <documents> documents, <refused> refused"</pre>
 */
public final class ObjNames {
    static final Pattern REF = Pattern.compile("_root_\\.((?:«[^»]*»|[A-Za-z0-9_'!?]+)(?:\\.(?:«[^»]*»|[A-Za-z0-9_'!?]+))*)");
    // M12-T4c: a structure is declared `achates_class "<IR name>" C.«#T»` (the macro expands to the structure; a node's `achates_node`
    // is not matched, as `inductive` was not: a node's name is judged as sealed below)
    static final Pattern DECL = Pattern.compile("(?m)^(?:def ([^ \\n]+)|achates_class \"(?:[^\"\\\\]|\\\\.)*\" ([^ \\n]+))");

    public static void main(String[] a) throws Exception {
        List<Path> files = new ArrayList<>();
        for (String x : a) {
            Path p = Path.of(x);
            if (Files.isDirectory(p)) try (Stream<Path> st = Files.list(p)) { st.filter(f -> f.toString().endsWith(".ir.json")).sorted().forEach(files::add); }
            else files.add(p);
        }
        TreeMap<String, String> names = new TreeMap<>();   // name -> a document that writes it
        int docs = 0, refused = 0;
        for (Path f : files) {
            var files2 = (java.util.Map<String, String>) null;
            try { files2 = LeanEmitter.emit(IrReader.read(Files.readAllBytes(f))).files(); }
            catch (Exception | Error e) { refused++; continue; }
            docs++;
            // -Dobjnames.consts=off: the M4-T4b reading, without Consts (check 7's power: the names of the constants are then undeclared)
            String model = files2.get("Types.lean") + ("off".equals(System.getProperty("objnames.consts")) ? "" : files2.get("Consts.lean")) + files2.get("Funs.lean");
            Set<String> declared = new TreeSet<>();
            Matcher d = DECL.matcher(model);
            while (d.find()) declared.add(d.group(1) != null ? d.group(1) : d.group(2));
            Matcher r = REF.matcher(model);
            while (r.find()) {
                String n = r.group(1);
                boolean own = false;
                for (String decl : declared) if (n.equals(decl) || n.startsWith(decl + ".")) { own = true; break; }
                if (!own) names.putIfAbsent(n, f.getFileName().toString());
            }
        }
        for (var e : names.entrySet()) System.out.println("NAME " + e.getKey() + " " + e.getValue());
        System.out.println("objects " + docs + " documents, " + refused + " refused");
    }
}
