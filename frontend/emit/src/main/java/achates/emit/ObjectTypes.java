package achates.emit;

import achates.ir.Ir;
import achates.ir.ClassTrees;
import achates.own.Checked;
import achates.own.PathStep;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/** The checker chooses the structures; the document determines their fields and dependency order. */
final class ObjectTypes {
    private final Map<String, Ir.ClassRecord> records = new HashMap<>();
    private final Map<String, Checked.ClassKind> kinds;
    private final Set<String> visited = new HashSet<>();
    final List<Ir.ClassRecord> ordered = new ArrayList<>();
    final ClassTrees trees;

    ObjectTypes(Ir.Document doc, Checked checked) throws EmitException {
        trees = new ClassTrees(doc.classes());
        kinds = checked.classes();
        doc.classes().forEach(c -> records.put(c.name(), c));
        for (Ir.ClassRecord c : doc.classes()) {
            visit(c);
        }
        Set<String> classNames = new HashSet<>();
        for (Ir.ClassRecord c : ordered) {
            if (!classNames.add(name(c.name()))) {
                throw new EmitException(c.name() + ": two classes have the same Lean spelling");
            }
            Set<String> fields = new HashSet<>();
            for (Ir.FieldRecord f : c.fields()) {
                if (!fields.add(field(f.name()))) {
                    throw new EmitException(c.name() + ": two fields have the same Lean spelling");
                }
            }
        }
    }

    private void visit(Ir.ClassRecord c) {
        if (!visited.add(c.name())) {
            return;
        }
        for (Ir.FieldRecord f : c.fields()) {
            if (Ir.Type.of(f.type()).orElse(null) instanceof Ir.ClassType t && records.containsKey(t.name())) {
                visit(records.get(t.name()));
            }
        }
        if (c.isSealed()) for (String variant : trees.variants(c.name())) visit(records.get(variant));
        Checked.ClassKind kind = kinds.getOrDefault(c.name(), Checked.ClassKind.OPEN);
        if (kind == Checked.ClassKind.VALUE || kind == Checked.ClassKind.OWNED) {
            ordered.add(c);
        }
    }

    static boolean constructor(Ir.Lifted m) {
        return LeanNames.split(m.id()).name().equals("<init>");
    }

    static boolean reference(Ir.Type t) {
        return t instanceof Ir.ArrayType || t instanceof Ir.ClassType;
    }

    static String name(String cls) throws EmitException {
        List<String> parts = new ArrayList<>();
        for (String c : cls.split("\\.", -1)) {
            parts.add(LeanNames.component(c, cls));
        }
        return String.join(".", parts);
    }

    static String typeName(String cls) {
        try {
            return name(cls);
        } catch (EmitException e) {
            throw new IllegalArgumentException(e.getMessage(), e);
        }
    }

    static String field(String f) throws EmitException {
        // Prefixing with # forces quoting and keeps field names away from Lean's own names.
        return LeanNames.component("#" + f, "field " + f);
    }

    Ir.Type fieldType(String cls, String field) {
        return findFieldType(cls, field)
                .orElseThrow(() -> new IllegalStateException("internal: no field " + cls + "." + field));
    }

    private Optional<Ir.Type> findFieldType(String cls, String field) {
        Ir.ClassRecord c = records.get(cls);
        if (c == null) {
            throw new IllegalStateException("internal: no class record for " + cls);
        }
        return c.fields().stream().filter(f -> f.name().equals(field)).map(f -> Ir.Type.valueOf(f.type())).findFirst();
    }

    /** Whether some concrete variant can carry this checked path at its local's type. */
    private record PathView(Ir.Type root, List<PathStep> parts, Ir.Type view) {}
    private final Map<PathView, Boolean> pathViews = new HashMap<>();

    boolean hasPathView(Ir.Type root, List<PathStep> parts, Ir.Type view) {
        PathView key = new PathView(root, List.copyOf(parts), view);
        Boolean known = pathViews.get(key);
        if (known != null) return known;
        boolean result = pathView(root, parts, view);
        pathViews.put(key, result);
        return result;
    }

    private boolean pathView(Ir.Type root, List<PathStep> parts, Ir.Type view) {
        if (parts.isEmpty()) return compatible(root, view);
        if (root instanceof Ir.ClassType c && trees.isNode(c.name())) {
            return trees.variants(c.name()).stream().anyMatch(v -> hasPathView(new Ir.ClassType(v), parts, view));
        }
        Ir.Type child = childType(root, parts.getFirst());
        return child != null && hasPathView(child, parts.subList(1, parts.size()), view);
    }

    private boolean compatible(Ir.Type from, Ir.Type to) {
        return from.equals(to) || from instanceof Ir.ClassType a && to instanceof Ir.ClassType b
                && trees.sameTree(a.name(), b.name())
                && trees.variants(a.name()).stream().anyMatch(v -> trees.variants(b.name()).contains(v));
    }

    private Ir.Type childType(Ir.Type type, PathStep part) {
        return switch (part) {
            case PathStep.Index i -> type instanceof Ir.ArrayType a ? a.element() : null;
            case PathStep.Field f -> type instanceof Ir.ClassType c ? findFieldType(c.name(), f.name()).orElse(null) : null;
        };
    }

    /** Paths containing sums need case-directed access and reconstruction; old concrete paths keep their spelling. */
    boolean nodeOnPath(Ir.Type type, List<PathStep> parts) {
        if (type instanceof Ir.ClassType c && trees.isNode(c.name())) return true;
        if (parts.isEmpty()) return false;
        Ir.Type child = childType(type, parts.getFirst());
        return child != null && nodeOnPath(child, parts.subList(1, parts.size()));
    }

    @FunctionalInterface
    interface PathBinder { String get() throws EmitException; }

    /** Read the same location through its actual variant, preserving null only at the final reference. */
    String readPath(Ir.Type root, List<PathStep> parts, Ir.Type view, String value, List<String> indexes,
                    PathBinder fresh) throws EmitException {
        return new PathCode(parts, view, indexes, null, fresh).expression(root, value);
    }

    /** Reconstruct the same tag at every ancestor, using the current root after earlier write-backs. */
    String writePath(Ir.Type root, List<PathStep> parts, Ir.Type view, String value, List<String> indexes,
                     String changed, PathBinder fresh) throws EmitException {
        return new PathCode(parts, view, indexes, changed, fresh).expression(root, value);
    }

    /** One typed helper per (class, suffix). Shared field-type DAGs must not expand into exponentially many arms. */
    private final class PathCode {
        private record Key(Ir.Type type, int offset) {}
        private final Map<Key, String> functions = new HashMap<>();
        private final StringBuilder definitions = new StringBuilder();
        private final List<PathStep> parts;
        private final Ir.Type view;
        private final List<String> indexes;
        private final String changed;
        private final PathBinder fresh;

        PathCode(List<PathStep> parts, Ir.Type view, List<String> indexes, String changed, PathBinder fresh) {
            this.parts = parts; this.view = view; this.indexes = indexes; this.changed = changed; this.fresh = fresh;
        }

        String expression(Ir.Type root, String value) throws EmitException {
            String entry = function(root, 0);
            return "(" + definitions + entry + " " + LeanEmitter.paren(value) + ")";
        }

        private String function(Ir.Type type, int offset) throws EmitException {
            Key key = new Key(type, offset);
            if (functions.containsKey(key)) return functions.get(key);
            String fn = fresh.get(), arg = fresh.get();
            functions.put(key, fn);
            boolean compatible = hasPathView(type, parts.subList(offset, parts.size()), view);
            String body = body(type, offset, arg, compatible);
            definitions.append("let ").append(fn).append(" : ").append(LeanEmitter.paren(LeanEmitter.leanType(type)))
                    .append(" → _root_.JResult ").append(LeanEmitter.paren(LeanEmitter.leanType(changed == null ? view : type)))
                    .append(" := fun ").append(!compatible && changed == null ? "_" : arg).append(" => ").append(body).append("; ");
            return fn;
        }

        private String body(Ir.Type type, int offset, String arg, boolean compatible) throws EmitException {
            if (!compatible) return ".ok " + (changed == null ? NONE : arg);
            if (offset == parts.size()) return ".ok " + LeanEmitter.paren(changed == null ? convert(type, view, arg, true) : convert(view, type, changed, true));
            if (type instanceof Ir.ClassType c && trees.isNode(c.name())) {
                String obj = fresh.get();
                StringBuilder cases = new StringBuilder("(match ").append(arg).append(" with | ").append(NONE)
                        .append(" => .throw _root_.JExn.nullPointerException | ").append(SOME).append(' ').append(obj)
                        .append(" => (match ").append(obj).append(" with");
                List<String> variants = trees.variants(c.name());
                for (int i = 0; i < variants.size(); i++) {
                    String payload = fresh.get();
                    Ir.Type variant = new Ir.ClassType(variants.get(i));
                    String call = function(variant, offset) + " (" + SOME + " " + payload + ")";
                    if (changed != null) {
                        String made = fresh.get();
                        call = "(do let " + made + " ← " + call + "; .ok " + LeanEmitter.paren(convert(variant, type, made, false)) + ")";
                    }
                    cases.append(" | ").append(tag(c.name(), i)).append(' ').append(payload).append(" => ").append(call);
                }
                return cases.append("))").toString();
            }
            PathStep part = parts.get(offset);
            Ir.Type childType = childType(type, part);
            String child = fresh.get();
            String getter = switch (part) {
                case PathStep.Index i -> "_root_.Java.aaload " + arg + " " + indexes.get(offset);
                case PathStep.Field f -> "_root_.Java.getfield " + arg + " (fun c => c." + field(f.name()) + ")";
            };
            String call = function(childType, offset + 1) + " " + child;
            if (changed == null) return "(do let " + child + " ← " + getter + "; " + call + ")";
            String updated = fresh.get(), made = fresh.get();
            String setter = switch (part) {
                case PathStep.Index i -> "_root_.Java.aastore " + arg + " " + indexes.get(offset) + " " + updated;
                case PathStep.Field f -> "_root_.Java.putfield " + arg + " (fun c v => { c with " + field(f.name()) + " := v }) " + updated;
            };
            return "(do let " + child + " ← " + getter + "; let " + updated + " ← " + call
                    + "; let " + made + " ← " + setter + "; .ok (" + SOME + " " + made + "))";
        }
    }

    String exception(String cls) throws EmitException {
        return exception(cls, new HashSet<>());
    }

    private String exception(String cls, Set<String> seen) throws EmitException {
        String jdk = switch (cls) {
            case "java.lang.Throwable" -> "throwable";
            case "java.lang.Exception" -> "exception";
            case "java.lang.RuntimeException" -> "runtimeException";
            case "java.lang.NullPointerException" -> "nullPointerException";
            case "java.lang.ArithmeticException" -> "arithmeticException";
            case "java.lang.IndexOutOfBoundsException" -> "indexOutOfBoundsException";
            case "java.lang.ArrayIndexOutOfBoundsException" -> "arrayIndexOutOfBoundsException";
            case "java.lang.NegativeArraySizeException" -> "negativeArraySizeException";
            case "java.lang.ArrayStoreException" -> "arrayStoreException";
            case "java.lang.IllegalArgumentException" -> "illegalArgumentException";
            case "java.lang.IllegalStateException" -> "illegalStateException";
            case "java.lang.UnsupportedOperationException" -> "unsupportedOperationException";
            default -> null;
        };
        if (jdk != null) {
            return LeanNames.ROOT + "JExn." + jdk;
        }
        Ir.ClassRecord c = records.get(cls);
        if (c == null || !seen.add(cls) || cls.equals("java.lang.Error")) {
            throw new EmitException("no modeled superclass chain for throw " + cls);
        }
        return LeanNames.ROOT + "JExn.sub " + LeanNames.literal(cls) + " " + LeanEmitter.paren(exception(c.superName(), seen));
    }

    /**
     * The declarations of {@code Types} (naming, "The IR semantics": structures and their abstraction instances share one
     * declaration). A closed-tree node is {@code achates_node} with one {@code ("<variant>" <type>)} per variant in the order
     * of {@link ClassTrees#variants}; the macro declares the constructors {@code «#v0»}, ... in that order. Any other class is
     * {@code achates_class} with one binder per field record in record order: the IR name as a string, the Lean type, and the
     * record's {@code nullable} and {@code unsigned} flags, written only when one of them is true. The macro spells each
     * field by {@code Sem.leanField} of the string, which is {@link #field} of the name (a test compares the two over the
     * goldens' records). Then the zero object, as before.
     */
    String structures(String header, String empty) throws EmitException {
        if (ordered.isEmpty()) {
            return empty;
        }
        StringBuilder out = new StringBuilder(header);
        for (Ir.ClassRecord c : ordered) {
            String cls = name(c.name());
            String head = LeanNames.literal(c.name()) + " " + cls + ".«#T»\n";
            if (c.isSealed()) {
                out.append("\n-- ").append(LeanNames.comment(c.name())).append("\nachates_node ").append(head);
                for (String variant : trees.variants(c.name())) {
                    out.append("  (").append(LeanNames.literal(variant)).append(' ').append(LeanNames.ROOT).append(name(variant)).append(".«#T»)\n");
                }
                continue;
            }
            out.append("\n-- ").append(LeanNames.comment(c.name())).append("\nachates_class ").append(head);
            List<String> zeros = new ArrayList<>();
            for (Ir.FieldRecord f : c.fields()) {
                Ir.Type type = Ir.Type.valueOf(f.type());
                out.append("  (").append(LeanNames.literal(f.name())).append(" : ").append(LeanEmitter.leanType(type));
                if (f.nullable() || f.unsigned()) {
                    out.append(", ").append(flag(f.nullable())).append(", ").append(flag(f.unsigned()));
                }
                out.append(")\n");
                zeros.add(field(f.name()) + " := " + zero(type));
            }
            out.append("\ndef ").append(cls).append(".«#zero» : ").append(LeanNames.ROOT).append(cls).append(".«#T» :=\n  ");
            out.append(zeros.isEmpty() ? "{}" : "{ " + String.join(", ", zeros) + " }").append('\n');
        }
        return out.toString();
    }

    /** A flag of a field binder, a global written from the root like every other ({@link LeanNames#ROOT}). */
    private static String flag(boolean b) {
        return LeanNames.ROOT + (b ? "Bool.true" : "Bool.false");
    }

    private static final String SOME = LeanNames.ROOT + "Option.some";
    private static final String NONE = LeanNames.ROOT + "Option.none";

    private String tag(String node, int index) throws EmitException {
        return LeanNames.ROOT + name(node) + ".«#T».«#v" + index + "»";
    }

    /** A total same-object conversion. Ordinary flows can only inject; checked narrowings and path views can project. */
    String convert(Ir.Type from, Ir.Type to, String value, boolean project) throws EmitException {
        if (from.equals(to) || !(from instanceof Ir.ClassType a && to instanceof Ir.ClassType b)) return value;
        if (!trees.sameTree(a.name(), b.name()) || !project && !(trees.isNode(b.name()) && trees.below(a.name(), b.name()))) {
            throw new EmitException("no checked class flow from " + from + " to " + to);
        }
        List<String> variants = trees.variants(a.name());
        boolean used = variants.stream().anyMatch(v -> trees.below(v, b.name()));
        String some;
        if (trees.isNode(a.name())) {
            StringBuilder cases = new StringBuilder("(match value with");
            for (int i = 0; i < variants.size(); i++) {
                boolean holds = trees.below(variants.get(i), b.name());
                cases.append(" | ").append(tag(a.name(), i)).append(holds ? " payload" : " _").append(" => ")
                        .append(holds ? wrap(b.name(), variants.get(i), "payload") : NONE);
            }
            some = cases.append(')').toString();
        } else some = used ? wrap(b.name(), a.name(), "value") : NONE;
        String body = "match " + value + " with | " + NONE + " => " + NONE + " | " + SOME + (trees.isNode(a.name()) || used ? " value" : " _") + " => " + some;
        return "((" + body + ") : " + LeanEmitter.leanType(to) + ")";
    }

    private String wrap(String destination, String variant, String payload) throws EmitException {
        if (!trees.isNode(destination)) return SOME + " " + payload;
        int i = trees.variants(destination).indexOf(variant);
        if (i < 0) throw new IllegalStateException("a checked tree conversion lost its variant");
        return SOME + " (" + tag(destination, i) + " " + payload + ")";
    }

    String test(String target, Ir.Type operand, String value) throws EmitException {
        Ir.ClassType from = (Ir.ClassType) operand;
        String some;
        if (trees.isNode(from.name())) {
            StringBuilder cases = new StringBuilder("(match value with");
            List<String> variants = trees.variants(from.name());
            for (int i = 0; i < variants.size(); i++) {
                cases.append(" | ").append(tag(from.name(), i)).append(" _ => ").append(trees.below(variants.get(i), target) ? "1#32" : "0#32");
            }
            some = cases.append(')').toString();
        } else some = trees.below(from.name(), target) ? "1#32" : "0#32";
        return "((match " + value + " with | " + NONE + " => 0#32 | " + SOME + (trees.isNode(from.name()) ? " value" : " _") + " => " + some + ") : " + LeanEmitter.leanType(Ir.Type.I) + ")";
    }

    private static String zero(Ir.Type t) {
        if (reference(t)) {
            return LeanNames.ROOT + "Option.none";
        }
        return switch ((Ir.Prim) t) {
            case Z -> LeanNames.ROOT + "Bool.false";
            case B -> "0#8";
            case S, C -> "0#16";
            case I -> "0#32";
            case J -> "0#64";
            case V -> throw new IllegalStateException("internal: field of type V");
        };
    }
}
