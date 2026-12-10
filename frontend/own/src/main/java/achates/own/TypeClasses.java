package achates.own;

import achates.ir.Ir;
import achates.ir.ClassTrees;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * The type classes of {@code docs/ownership.md} section 3, decided from the class records of the document alone (so the reports do not depend on which
 * methods the document has): each class is a <b>value class</b>, an <b>owned class</b> or an <b>open class</b>.
 *
 * <ol>
 *   <li>A class is a value class when it is {@linkplain #plain plain} and every field is {@code final} and has a scalar type or the type of a value
 *       class.
 *   <li>A class is an owned class when it is plain, not a value class, and every field has a scalar type, a primitive array type, or the type of a value
 *       class or of an owned class.
 *   <li>Every other class is open (a class with no record, too: the sound direction, {@code docs/ir-spec.md} 2.6).
 * </ol>
 *
 * The first two are the least fixed point of these rules, so a class on a cycle of field types is open.
 *
 * <p>A read-only snapshot, obtained with {@link OwnChecker#classify(List)}. The public query is {@link #kind(String)}; the other queries belong to
 * the checker. Class names are binary names ({@code p.C}, {@code p.Outer$Inner}), as in the class records, rather than descriptors.
 *
 * <p>The plain-class condition is {@link #plain}; closed-tree nodes follow section 3.1. Both rules require a name the value format spells.
 * A plain class is final or a leaf (decision "M4-leaf"), including section 3.1's variant exception; the leaf condition also decides the second trigger
 * of {@code closed_world}.
 */
public final class TypeClasses {
    /** The three type classes. */
    public enum Kind {
        VALUE,
        OWNED,
        OPEN
    }

    /** No class record at all: every class type is open. For the tests of the walkers that need no classes. */
    static final TypeClasses NONE = new TypeClasses(List.of());

    private final Map<String, Ir.ClassRecord> records = new HashMap<>();
    private final Map<String, Kind> kinds = new HashMap<>();
    /** Every record counts, including subclasses that no method names (IR 2.6, rule 4). */
    private final Set<String> extended = new HashSet<>();
    final ClassTrees trees;

    TypeClasses(List<Ir.ClassRecord> classes) {
        trees = new ClassTrees(classes);
        classes.forEach(c -> {
            records.put(c.name(), c);
            extended.add(c.superName());
        });
        classify();
    }

    /**
     * The class condition of the value-class and owned-class rules (section 3, rules 1 and 2): final with superclass {@code Object} or {@code Record},
     * or a leaf class. Whatever the fields are, a class that is not plain is open.
     */
    boolean plain(Ir.ClassRecord c) {
        return valueClassName(c.name()) && ((c.kind() == Ir.ClassKind.FINAL && (c.superName().equals("java.lang.Object") || c.superName().equals("java.lang.Record")))
                || c.kind() == Ir.ClassKind.FINAL && trees.root(c.name()).isPresent() && cleanNodeChain(c)
                || isLeaf(c.name()));
    }

    /** Section 3: the value format's ASCII identifiers in each binary-name segment, before the type fixed point. */
    private static boolean valueClassName(String name) {
        boolean start = true;
        for (int i = 0; i < name.length(); i++) {
            char c = name.charAt(i);
            boolean letter = c >= 'A' && c <= 'Z' || c >= 'a' && c <= 'z' || c == '_' || c == '$';
            if (start ? !letter : !(letter || c >= '0' && c <= '9' || c == '.')) {
                return false;
            }
            start = c == '.';
        }
        return !start;
    }

    private boolean cleanNodeChain(Ir.ClassRecord variant) {
        Set<String> seen = new HashSet<>();
        for (Ir.ClassRecord c = records.get(variant.superName()); c != null && seen.add(c.name()); c = records.get(c.superName())) {
            if (c.isSealed() && !c.fields().isEmpty()) return false;
        }
        return true;
    }

    /** The leaf condition of section 3, independent of the fields and of which methods the document holds. */
    boolean isLeaf(String name) {
        Ir.ClassRecord c = records.get(name);
        return c != null && c.kind() == Ir.ClassKind.CLASS && c.superName().equals("java.lang.Object") && !extended.contains(name);
    }

    /** Whether the closure of {@code names} over class-typed fields holds a leaf class (section 8, assumes, item 7). */
    boolean namesLeaf(Set<String> names) {
        var pending = new ArrayDeque<>(names);
        Set<String> seen = new HashSet<>();
        while (!pending.isEmpty()) {
            String name = pending.remove();
            if (!seen.add(name)) {
                continue;
            }
            if (isLeaf(name)) {
                return true;
            }
            Ir.ClassRecord c = records.get(name);
            if (c != null) {
                pending.addAll(c.permitted());
                for (Ir.FieldRecord f : c.fields()) {
                    if (typeOf(f).orElse(null) instanceof Ir.ClassType t) {
                        pending.add(t.name());
                    }
                }
            }
        }
        return false;
    }

    /** Promise v4: the same named-class closure also triggers on a node itself. */
    boolean namesNode(Set<String> names) {
        var pending = new ArrayDeque<>(names);
        Set<String> seen = new HashSet<>();
        while (!pending.isEmpty()) {
            String name = pending.remove();
            if (!seen.add(name)) continue;
            if (trees.isNode(name)) return true;
            Ir.ClassRecord c = records.get(name);
            if (c != null) for (Ir.FieldRecord f : c.fields()) {
                if (typeOf(f).orElse(null) instanceof Ir.ClassType t) pending.add(t.name());
            }
        }
        return false;
    }

    private void classify() {
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Ir.ClassRecord c : records.values()) {
                if (kinds.containsKey(c.name())) continue;
                if (c.isSealed()) {
                    String root = trees.root(c.name()).orElseThrow();
                    boolean clean = records.values().stream().filter(n -> n.isSealed() && trees.root(n.name()).orElse("").equals(root))
                            .allMatch(n -> n.fields().isEmpty());
                    if (clean && valueClassName(c.name()) && trees.variants(root).stream().allMatch(v -> kind(v) != Kind.OPEN)) {
                        kinds.put(c.name(), trees.variants(c.name()).stream().allMatch(v -> kind(v) == Kind.VALUE) ? Kind.VALUE : Kind.OWNED);
                        changed = true;
                    }
                    continue;
                }
                if (!plain(c)) continue;
                if (c.fields().stream().allMatch(f -> f.isFinal() && (scalar(f) || classKind(f) == Kind.VALUE))) {
                    kinds.put(c.name(), Kind.VALUE);
                    changed = true;
                } else if (c.fields().stream().allMatch(f -> scalar(f) || primitiveArray(f) || classKind(f) == Kind.VALUE || classKind(f) == Kind.OWNED)) {
                    kinds.put(c.name(), Kind.OWNED);
                    changed = true;
                }
            }
        }
    }

    private static Optional<Ir.Type> typeOf(Ir.FieldRecord f) {
        return Ir.Type.of(f.type());
    }

    private static boolean scalar(Ir.FieldRecord f) {
        return typeOf(f).orElse(null) instanceof Ir.Prim p && p != Ir.Prim.V;
    }

    private static boolean primitiveArray(Ir.FieldRecord f) {
        return typeOf(f).orElse(null) instanceof Ir.ArrayType;
    }

    /** The kind of the class that the field's type names so far; {@link Kind#OPEN} for anything that is not a class type of a classified class. */
    private Kind classKind(Ir.FieldRecord f) {
        return typeOf(f).orElse(null) instanceof Ir.ClassType c ? kinds.getOrDefault(c.name(), Kind.OPEN) : Kind.OPEN;
    }

    // ---- what the analysis asks ----------------------------------------------------------------------------------------------

    /** The kind of the class {@code name} (its binary name): open when the supplied records have no record of it. */
    public Kind kind(String name) {
        return kinds.getOrDefault(name, Kind.OPEN);
    }

    /** Whether {@code t} is a class type that is a value class. */
    boolean isValueClass(Ir.Type t) {
        return t instanceof Ir.ClassType c && kind(c.name()) == Kind.VALUE;
    }

    /** Whether {@code t} is a class type that is an owned class. */
    boolean isOwnedClass(Ir.Type t) {
        return t instanceof Ir.ClassType c && kind(c.name()) == Kind.OWNED;
    }

    /** An owned type (PLAN §7, section 3): a primitive array type or an owned class. Their instances are the footprint that the shape rule speaks of. */
    boolean isTracked(Ir.Type t) {
        return t instanceof Ir.ArrayType || isOwnedClass(t);
    }

    /**
     * Whether a parameter, local or result of type {@code t} has a type that section 3 has a rule for: a scalar (and {@code V} for a result), a
     * primitive array type, or the type of a value class or of an owned class. A class type of an open class has none.
     */
    boolean supported(Ir.Type t, boolean result) {
        return switch (t) {
            case Ir.Prim p -> p != Ir.Prim.V || result;
            case Ir.ArrayType a -> {
                Ir.Type leaf = a.element();
                while (leaf instanceof Ir.ArrayType b) {
                    leaf = b.element();
                }
                yield leaf instanceof Ir.Prim p && p != Ir.Prim.V && a.dimensions() <= Ir.MAX_DIMENSIONS;
            }
            case Ir.ClassType c -> kind(c.name()) != Kind.OPEN;
        };
    }

    /** The record of the class {@code name}, if the document has one. */
    Optional<Ir.ClassRecord> record(String name) {
        return Optional.ofNullable(records.get(name));
    }

    /**
     * The declared type of the field {@code field} of the class {@code cls}, as a type of the IR: a scalar (read as it is declared, {@code Z}, {@code B},
     * {@code S}, {@code C}, {@code I} or {@code J}), an array type or a class type. The validator (V-FIELD-1) has shown that the field exists and that its
     * type is one of these, so a miss is an internal error and not a verdict.
     */
    Ir.Type fieldType(String cls, String field) {
        Ir.ClassRecord c = records.get(cls);
        Ir.FieldRecord f = c == null ? null : c.field(field).orElse(null);
        Ir.Type t = f == null ? null : typeOf(f).orElse(null);
        if (t == null || t == Ir.Prim.V) {
            throw new IllegalStateException("the field " + cls + "." + field + " has no type of the IR (V-FIELD-1)");
        }
        return t;
    }

    /** The names of the fields of {@code cls} that have an array or a class type, in the order of the record (the fields that a constructor must assign). */
    List<String> referenceFields(String cls) {
        List<String> out = new ArrayList<>();
        Ir.ClassRecord c = records.get(cls);
        if (c != null) {
            for (Ir.FieldRecord f : c.fields()) {
                if (!scalar(f) && !SlotFlags.nullable(f)) {
                    out.add(f.name());
                }
            }
        }
        return out;
    }
}
