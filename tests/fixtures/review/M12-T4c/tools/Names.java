package achates.emit;
import achates.ir.Ir; import achates.own.Checked; import achates.own.Manifest; import java.util.*;
/** Adversarial field and class names through the real writer; prints the Types text (exit 2 on an EmitException, with the name). */
public final class Names {
    public static void main(String[] a) throws Exception {
        String[] fields = a.length > 0 ? a : new String[] {
            "a\"b", "a\\b", "a\\x41", "SORRY", "sorrysorry", "unsafeaxiom", "Implemented_By", "axiomx", "xsorry", "s", "so",
            "𝔸x", "ünsafe", "#", "##T", "T", "mk", "doc", "heap", "fs", "value", "isCtor", "_root_", "_hyg",
            "x'", "a$b", "v0", "zero" };
        List<Ir.FieldRecord> fs = new ArrayList<>();
        for (String f : fields) fs.add(new Ir.FieldRecord(f, "I", false, false, false));
        fs.add(new Ir.FieldRecord("n", "Lp/E;", false, true, false));
        List<Ir.ClassRecord> rs = List.of(new Ir.ClassRecord("p.A", Ir.ClassKind.FINAL, "java.lang.Object", fs),
            new Ir.ClassRecord("p.E", Ir.ClassKind.FINAL, "java.lang.Object", List.of()));
        TreeMap<String, Checked.ClassKind> kinds = new TreeMap<>();
        for (Ir.ClassRecord r : rs) kinds.put(r.name(), Checked.ClassKind.OWNED);
        Checked ck = new Checked(new Manifest("0".repeat(64), List.of()), new TreeMap<>(), kinds);
        try {
            System.out.print(new ObjectTypes(new Ir.Document(List.of(), rs), ck).structures("import AchatesExec\n", "empty"));
        } catch (EmitException e) { System.out.println("REFUSED " + e.getMessage()); System.exit(2); }
    }
}
