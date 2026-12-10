package achates.cli;

import achates.ir.Ir;
import achates.jvmrun.MethodId;
import achates.jvmrun.RunShape;
import achates.own.OwnChecker;
import achates.own.TypeClasses;
import achates.value.ClassTable;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import java.util.*;

/** The harness consumes the checker's classification of the complete validated document. */
final class HarnessShapes {
    static RunShape read(java.nio.file.Path file, String method) throws java.io.IOException, achates.ir.IrException, ValueFormatException {
        var doc = achates.ir.IrReader.read(file);
        var selected = doc.methods().stream().filter(m -> m.id().equals(method)).findFirst().orElse(null);
        if (!(selected instanceof Ir.Lifted lifted)) throw new IllegalArgumentException("--ir has no lifted method " + method);
        return of(doc, lifted);
    }

    static RunShape of(Ir.Document doc, Ir.Lifted method) throws ValueFormatException {
        var kinds = OwnChecker.classify(doc.classes());
        var layouts = new ArrayList<ClassTable.Layout>();
        var owned = new HashSet<String>();
        for (var record : doc.classes()) {
            var kind = kinds.kind(record.name());
            if (kind == TypeClasses.Kind.OPEN) continue;
            layouts.add(new ClassTable.Layout(record.name(), ClassTable.Kind.byId(record.kind().json()),
                    record.fields().stream().map(f -> new ClassTable.FieldDecl(f.name(), f.type(), f.nullable(), f.unsigned())).toList(),
                    record.isSealed(), record.permitted()));
            if (kind == TypeClasses.Kind.OWNED) owned.add(record.name());
        }
        var table = new ClassTable(layouts);
        String id = method.id();
        int open = id.indexOf('('), close = id.indexOf(')', open);
        int declared = ValueCodec.parseTypes(id.substring(open + 1, close), table).size();
        // V-SIG-1: parameter count identifies the receiver, never its name.
        boolean instance = method.params().size() == declared + 1;
        var nullable = new HashSet<Integer>();
        var unsigned = new HashSet<Integer>();
        int offset = id.contains("#<init>(") ? 1 : 0;
        for (int k = offset; k < method.params().size(); k++) {
            var parameter = method.params().get(k);
            if (parameter.nullable()) nullable.add(k - offset);
            if (parameter.unsigned()) unsigned.add(k - offset);
        }
        var shape = new RunShape(instance, layouts, owned, nullable, unsigned);
        MethodId.parse(id, shape);
        return shape;
    }
}
