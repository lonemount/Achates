package achates.emit;

import static achates.emit.Cf.*;
import achates.ir.Ir;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;

/** Hand-written IR, independent of the lifter, for the constants emitter's text and executable tests. */
final class ConstantDocs {
    private ConstantDocs() {}

    static final String[] TYPES = {"Z", "B", "S", "C", "I", "J"};
    static final String[] LOW = {"0", "-128", "-32768", "0", "-2147483648", "-9223372036854775808"};
    static final String[] HIGH = {"1", "127", "32767", "65535", "2147483647", "9223372036854775807"};

    static Ir.FieldKey key(String holder, String field, String descriptor) {
        return new Ir.FieldKey(holder, field, Ir.Type.valueOf(descriptor));
    }

    static Ir.Code load(String local, Ir.FieldKey key) {
        return set(local, new Ir.Load(new Ir.StaticPlace(key)));
    }

    static Ir.Code nonnull(String local) {
        return new Ir.CheckNonNull(new Ir.LocalPlace(local), Optional.empty());
    }

    static List<Ir.Code> get(String local, String array, Ir.Expr index) {
        return List.of(nonnull(array), new Ir.CheckIndex(new Ir.LocalPlace(array), index, Optional.empty()),
                set(local, new Ir.Load(new Ir.ElemPlace(new Ir.LocalPlace(array), index))));
    }

    static Ir.Lifted scalar(String name, Ir.FieldKey key) {
        return method("p.Reader#" + name + "()" + key.accessType().descriptor(), List.of(), key.accessType(),
                List.of(local("x", key.accessType())), load("x", key), ret(v("x")));
    }

    /** Outer rows have one element; the input index selects the primitive leaf's element. */
    static Ir.Lifted array(String name, Ir.FieldKey key) {
        List<Ir.Local> locals = new ArrayList<>();
        List<Ir.Code> code = new ArrayList<>();
        Ir.Type type = key.type();
        String current = "a0";
        locals.add(local(current, type));
        code.add(load(current, key));
        int depth = 0;
        while (((Ir.ArrayType) type).element() instanceof Ir.ArrayType child) {
            String next = "a" + ++depth;
            locals.add(local(next, child));
            code.addAll(get(next, current, i(0)));
            type = child;
            current = next;
        }
        Ir.Type result = ((Ir.ArrayType) type).element() == Ir.Type.J ? Ir.Type.J : Ir.Type.I;
        locals.add(local("x", result));
        code.addAll(get("x", current, v("index")));
        code.add(ret(v("x")));
        return method("p.Reader#" + name + "(I)" + result.descriptor(), params("index", "I"), result, locals,
                code, List.of());
    }

    static Ir.Lifted length(String name, Ir.FieldKey key) {
        return method("p.Reader#" + name + "()I", List.of(), Ir.Type.I, List.of(local("a", key.type())),
                load("a", key), nonnull("a"), ret(new Ir.Alen(new Ir.LocalPlace("a"))));
    }

    static Ir.ArrayConstant chain(Ir.FieldKey key, String... values) {
        int dimensions = ((Ir.ArrayType) key.type()).dimensions();
        String leaf = key.type().descriptor().substring(dimensions);
        List<Ir.ConstantArray> nodes = new ArrayList<>();
        nodes.add(new Ir.ConstantArray(0, (Ir.ArrayType) Ir.Type.valueOf("[" + leaf),
                java.util.Arrays.stream(values).map(Ir.ScalarElement::new).map(e -> (Ir.ConstantElement) e).toList()));
        for (int d = 2; d <= dimensions; d++) {
            nodes.add(new Ir.ConstantArray(d - 1, (Ir.ArrayType) Ir.Type.valueOf("[".repeat(d) + leaf),
                    List.of(new Ir.ArrayElement(d - 2))));
        }
        return new Ir.ArrayConstant(key, nodes.size() - 1, nodes);
    }

    static Ir.Document document(List<? extends Ir.Method> methods, List<? extends Ir.Constant> constants) {
        var sortedMethods = new ArrayList<Ir.Method>(methods);
        sortedMethods.sort(Comparator.comparing(Ir.Method::id, Samples.UTF8));
        var sortedConstants = new ArrayList<Ir.Constant>(constants);
        sortedConstants.sort(Comparator.comparing((Ir.Constant c) -> c.key().className(), Samples.UTF8)
                .thenComparing(c -> c.key().name(), Samples.UTF8).thenComparing(c -> c.key().type().descriptor(), Samples.UTF8));
        return new Ir.Document(sortedMethods, List.of(), sortedConstants);
    }
}
