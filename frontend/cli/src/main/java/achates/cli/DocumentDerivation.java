package achates.cli;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/** Document derivations; DocumentDerivationTest checks every record component when the schema grows. */
final class DocumentDerivation {
    private DocumentDerivation() {}

    static Ir.Document withMethods(Ir.Document original, List<Ir.Method> methods) {
        return new Ir.Document(methods, original.classes(), original.constants());
    }

    /** Merge full analysed worlds; conflicting definitions cannot share a package. */
    static Ir.Document merge(List<Ir.Document> documents) {
        List<Ir.Method> methods = new ArrayList<>();
        Map<String, Ir.ClassRecord> classes = new TreeMap<>(PackagePlan::compareUtf8);
        Comparator<Ir.FieldKey> keys = Comparator.comparing(Ir.FieldKey::className, PackagePlan::compareUtf8)
                .thenComparing(Ir.FieldKey::name, PackagePlan::compareUtf8)
                .thenComparing(k -> k.type().descriptor(), PackagePlan::compareUtf8);
        Map<Ir.FieldKey, Ir.Constant> constants = new TreeMap<>(keys);
        for (Ir.Document document : documents) {
            methods.addAll(document.methods());
            for (Ir.ClassRecord c : document.classes()) {
                Ir.ClassRecord before = classes.putIfAbsent(c.name(), c);
                if (before != null && !before.equals(c)) {
                    return null;
                }
            }
            for (Ir.Constant c : document.constants()) {
                Ir.Constant before = constants.putIfAbsent(c.key(), c);
                if (before != null && !before.equals(c)) {
                    return null;
                }
            }
        }
        methods.sort(Comparator.comparing(Ir.Method::id, PackagePlan::compareUtf8));
        return new Ir.Document(methods, new ArrayList<>(classes.values()), new ArrayList<>(constants.values()));
    }
}
