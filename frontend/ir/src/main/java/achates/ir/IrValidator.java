package achates.ir;

import achates.ir.JsonTree.Arr;
import achates.ir.JsonTree.Bool;
import achates.ir.JsonTree.Int;
import achates.ir.JsonTree.Node;
import achates.ir.JsonTree.Obj;
import achates.ir.JsonTree.Str;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * The validator of {@code docs/ir-spec.md} sections 10, 10a, 10b and 10c: every rule V-SYN-1 to V-RSN-4, V-ELEM-1 to
 * V-NULL-1 and V-CLS-1 to V-CALL-3, each violation with the rule, the method id and the JSON pointer of the node. Types
 * are descriptor strings here ({@code I}, {@code [[J}, {@code Lp/A;}): the rules are about JSON, and this class does not
 * read {@link Ir.Type}. It reports every violation it finds (a document of another schema string, and text that is not
 * JSON, stop it early: nothing after that is meaningful).
 *
 * <p>The JSON Schema resource ({@code achates/ir/achates-ir-0.1.schema.json}) states the shape rules for other tools.
 * This class does not read it: the shape rules are implemented here next to the semantic ones, so that each error
 * carries the rule id and the method. A test checks that the schema rejects every violation of the shape rules.
 */
public final class IrValidator {
    private IrValidator() {}

    /** Validates the bytes of a document. An empty result means valid. */
    public static List<IrError> validate(byte[] bytes) {
        Node root;
        try {
            root = JsonTree.parse(bytes);
        } catch (JsonTree.SyntaxException e) {
            return List.of(new IrError(e.rule(), "-", "", e.getMessage()));
        }
        return validate(root);
    }

    /** Validates a document that was read as JSON. */
    public static List<IrError> validate(Node root) {
        if (JsonTree.nestsDeeperThanAllowed(root)) {
            return List.of(new IrError("V-SYN-4", "-", "", "objects and arrays nest deeper than " + JsonTree.MAX_NESTING + " levels"));
        }
        // Every walk below recurses at most to the nesting of the text (at most 256 levels, checked above) or has a stack of
        // its own (the statements along a chain of outlines, which no nesting bounds: Flow, LiftedCheck.writes), so the
        // stack of the caller is enough.
        Run r = new Run();
        r.document(root);
        if (r.errors.isEmpty() && r.needsNarrowingCheck) {
            r.errors.addAll(NarrowingValidation.errors(IrReader.document((Obj) root)));
        }
        return List.copyOf(r.errors);
    }

    // ---- vocabulary ----

    static final Set<String> STMT_KINDS = Set.of("assign", "store", "check.divisor", "check.nonnull", "check.index", "check.newsize", "return", "throw", "call", "if", "switch", "loop", "block", "break", "continue", "outlined");
    static final Set<String> STMT_RESERVED = Set.of();
    static final Set<String> EXPR_KINDS = Set.of("const", "load", "unop", "binop", "conv", "alen", "new", "newarray", "multianewarray", "test");
    static final Set<String> EXPR_RESERVED = Set.of();
    static final Set<String> COND_KINDS = Set.of("cmp", "nullcmp");
    static final Set<String> PLACE_KINDS = Set.of("local", "elem", "field", "static");
    static final Set<String> PLACE_RESERVED = Set.of();
    /** The twelve exception classes of PLAN D11 (2.6): the classes a {@code throw} may name without a class record. */
    static final Set<String> PREDEFINED = Set.of("java.lang.Throwable", "java.lang.Exception", "java.lang.RuntimeException", "java.lang.NullPointerException",
            "java.lang.ArithmeticException", "java.lang.IndexOutOfBoundsException", "java.lang.ArrayIndexOutOfBoundsException", "java.lang.NegativeArraySizeException",
            "java.lang.ArrayStoreException", "java.lang.IllegalArgumentException", "java.lang.IllegalStateException", "java.lang.UnsupportedOperationException");
    static final Set<String> COMPILERS = Set.of("javac", "ecj", "kotlinc", "assembler");
    static final Set<String> LIFTED_MEMBERS = Set.of("params", "ret", "locals", "body", "outlines");
    static final Set<String> REASON_CODES = Set.of("UNSUPPORTED_INSN", "FLOAT", "UNSUPPORTED_TYPE", "INVOKEDYNAMIC", "EXCEPTION_HANDLER", "MONITOR", "UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG", "NULL_ELEMENTS",
            "IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH", "CLINIT_SIDE_EFFECT", "VERIFIER_CHOICE", "CTOR_EARLY_STORE");
    static final Set<String> REASON_WITH_DETAIL = Set.of("UNSUPPORTED_INSN", "FLOAT", "UNSUPPORTED_TYPE", "UNKNOWN_EXTERNAL", "CTOR_EARLY_STORE");
    static final Set<String> REASON_WITH_AT = Set.of("UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG", "NULL_ELEMENTS", "IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH", "CLINIT_SIDE_EFFECT");
    static final Pattern NAME = Pattern.compile("[A-Za-z_][A-Za-z0-9_]*");
    static final Pattern CODE = Pattern.compile("[A-Z][A-Z0-9_]*");
    static final Pattern DECIMAL = Pattern.compile("0|-?[1-9][0-9]*");
    private static final BigInteger I_MIN = BigInteger.valueOf(Integer.MIN_VALUE);
    private static final BigInteger I_MAX = BigInteger.valueOf(Integer.MAX_VALUE);
    private static final BigInteger J_MIN = BigInteger.valueOf(Long.MIN_VALUE);
    private static final BigInteger J_MAX = BigInteger.valueOf(Long.MAX_VALUE);

    /**
     * The JSON pointer (RFC 6901) of a node, as a link to its parent's pointer. Nothing is rendered until an error is
     * reported, so the memory a validation holds is linear in the depth of the document, not quadratic.
     */
    static final class Ptr {
        static final Ptr ROOT = new Ptr(null, null);

        private final Ptr parent;
        /** a member name (String) or an array index (Integer); null only for the root */
        private final Object key;

        private Ptr(Ptr parent, Object key) {
            this.parent = parent;
            this.key = key;
        }

        @Override
        public String toString() {
            List<Object> keys = new ArrayList<>();
            for (Ptr p = this; p.parent != null; p = p.parent) {
                keys.add(p.key);
            }
            StringBuilder sb = new StringBuilder();
            for (int i = keys.size() - 1; i >= 0; i--) {
                sb.append('/');
                Object k = keys.get(i);
                sb.append(k instanceof String s ? s.replace("~", "~0").replace("/", "~1") : k.toString());
            }
            return sb.toString();
        }

        @Override
        public boolean equals(Object o) {
            if (!(o instanceof Ptr q)) {
                return false;
            }
            Ptr p = this;
            while (p != q) {
                if (p.parent == null || q.parent == null || !p.key.equals(q.key)) {
                    return false;
                }
                p = p.parent;
                q = q.parent;
            }
            return true;
        }

        @Override
        public int hashCode() {
            int h = 0;
            for (Ptr p = this; p.parent != null; p = p.parent) {
                h = 31 * h + p.key.hashCode();
            }
            return h;
        }
    }

    /** The pointer of the member {@code key} of the node at {@code ptr}. */
    static Ptr at(Ptr ptr, String key) {
        return new Ptr(ptr, key);
    }

    static Ptr at(Ptr ptr, int index) {
        return new Ptr(ptr, index);
    }

    /** A character that an id part may not contain (2.2). */
    private static boolean banned(int cp) {
        return cp <= 0x20 || cp == 0x7f || ".;[/#()<>\"\\".indexOf(cp) >= 0;
    }

    static boolean validPart(String s) {
        if (s.isEmpty()) {
            return false;
        }
        return s.codePoints().noneMatch(IrValidator::banned);
    }

    /**
     * The field descriptors of a method descriptor, parameters first and the return type last (which may be
     * {@code V}), or null when the descriptor is not well formed (JVMS §4.3.3, with the class-name rule of 2.2).
     */
    static List<String> parseDescriptor(String d) {
        if (d.isEmpty() || d.charAt(0) != '(') {
            return null;
        }
        List<String> out = new ArrayList<>();
        int[] pos = {1};
        while (pos[0] < d.length() && d.charAt(pos[0]) != ')') {
            String f = field(d, pos);
            if (f == null) {
                return null;
            }
            out.add(f);
        }
        if (pos[0] >= d.length()) {
            return null;
        }
        pos[0]++;
        String ret;
        if (pos[0] < d.length() && d.charAt(pos[0]) == 'V') {
            pos[0]++;
            ret = "V";
        } else {
            ret = field(d, pos);
            if (ret == null) {
                return null;
            }
        }
        if (pos[0] != d.length()) {
            return null;
        }
        out.add(ret);
        return out;
    }

    private static String field(String d, int[] pos) {
        int start = pos[0];
        int dims = 0;
        while (pos[0] < d.length() && d.charAt(pos[0]) == '[') {
            dims++;
            pos[0]++;
        }
        if (dims > 255 || pos[0] >= d.length()) {
            return null;
        }
        char c = d.charAt(pos[0]);
        if ("ZBCSIJFD".indexOf(c) >= 0) {
            pos[0]++;
        } else if (c == 'L') {
            int semi = d.indexOf(';', pos[0]);
            if (semi < 0) {
                return null;
            }
            for (String part : d.substring(pos[0] + 1, semi).split("/", -1)) {
                if (!validPart(part)) {
                    return null;
                }
            }
            pos[0] = semi + 1;
        } else {
            return null;
        }
        return d.substring(start, pos[0]);
    }

    /** Splits a method id at its {@code #}; the descriptor part of the result is null when the id does not fit 2.2. */
    static List<String> parseId(String id) {
        int hash = id.indexOf('#');
        if (hash < 0) {
            return null;
        }
        String cls = id.substring(0, hash);
        String rest = id.substring(hash + 1);
        int paren = rest.indexOf('(');
        if (paren < 0) {
            return null;
        }
        String name = rest.substring(0, paren);
        for (String part : cls.split("\\.", -1)) {
            if (!validPart(part)) {
                return null;
            }
        }
        if (!name.equals("<init>") && !name.equals("<clinit>") && !validPart(name)) {
            return null;
        }
        return parseDescriptor(rest.substring(paren));
    }

    // ---- the run ----

    /** A class record as the validator keeps it (2.6): the members that the rules of 10c read. */
    private record ClassInfo(String kind, String superName, Map<String, String> fieldTypes, Ptr ptr,
                             boolean marked, List<String> permitted) {}

    static final class Run {
        ClassTrees trees = new ClassTrees(List.of());
        boolean needsNarrowingCheck;
        final ConstantValidation constants = new ConstantValidation(this);
        final List<IrError> errors = new ArrayList<>();
        String mid = "-";
        /** the ids of the lifted methods of the document: the targets a call may name (V-CALL-2) */
        final Set<String> liftedIds = new HashSet<>();
        final Set<String> recordedIds = new HashSet<>();
        /** the lifted methods that have a receiver: {@code params} has one entry more than the descriptor (V-SIG-1, V-CALL-3) */
        final Set<String> instanceIds = new HashSet<>();
        final Set<String> markerIds = new HashSet<>();
        /** the class records by name, the first of a name that occurs twice (V-CLS-1); read before the methods (10c) */
        final Map<String, ClassInfo> classes = new java.util.LinkedHashMap<>();
        /** the classes that a lifted method names (V-CLS-2): the roots of the reachability of the records */
        final Set<String> namedClasses = new HashSet<>();
        /** V-FLAG-1 reads the whole document, including refused methods and field records. */
        boolean allKotlin;

        void flags(Obj slot, Ptr ptr, boolean receiver) {
            String type = slot.members().get("type") instanceof Str t ? t.value() : "";
            for (String flag : List.of("nullable", "unsigned")) {
                Boolean value = bool(slot, flag, ptr);
                boolean position = flag.equals("nullable")
                        ? !receiver && (type.startsWith("[") || type.startsWith("L"))
                        : Set.of("B", "S", "I", "J").contains(type);
                if (Boolean.TRUE.equals(value) && (!allKotlin || !position)) {
                    err("V-FLAG-1", at(ptr, flag), "true " + flag + " requires an allowed slot in an entirely kotlinc document");
                }
            }
        }

        void err(String rule, Ptr ptr, String msg) {
            errors.add(new IrError(rule, mid, ptr.toString(), msg));
        }

        // -- typed access to members; a wrong JSON type is V-SYN-2 --

        /** The object at {@code ptr} with exactly these members (V-SYN-2), or null when it is not an object. */
        Obj object(Node n, Ptr ptr, Set<String> required, Set<String> optional) {
            if (!(n instanceof Obj o)) {
                err("V-SYN-2", ptr, "expected an object");
                return null;
            }
            for (String k : required) {
                if (!o.members().containsKey(k)) {
                    err("V-SYN-2", ptr, "missing member \"" + k + "\"");
                }
            }
            for (String k : o.members().keySet()) {
                if (!required.contains(k) && !optional.contains(k)) {
                    err("V-SYN-2", at(ptr, k), "unexpected member \"" + k + "\"");
                }
            }
            return o;
        }

        String string(Obj o, String key, Ptr ptr) {
            Node n = o.members().get(key);
            if (n == null) {
                return null;
            }
            if (n instanceof Str s) {
                return s.value();
            }
            err("V-SYN-2", at(ptr, key), "expected a string");
            return null;
        }

        Boolean bool(Obj o, String key, Ptr ptr) {
            Node n = o.members().get(key);
            if (n == null) {
                return null;
            }
            if (n instanceof Bool b) {
                return b.value();
            }
            err("V-SYN-2", at(ptr, key), "expected true or false");
            return null;
        }

        Arr array(Obj o, String key, Ptr ptr) {
            Node n = o.members().get(key);
            if (n == null) {
                return null;
            }
            if (n instanceof Arr a) {
                return a;
            }
            err("V-SYN-2", at(ptr, key), "expected an array");
            return null;
        }

        /** An optional integer member in {@code lo..hi} (V-SYN-3); null when absent or wrong. */
        Integer integer(Obj o, String key, Ptr ptr, int lo, int hi) {
            Node n = o.members().get(key);
            if (n == null) {
                return null;
            }
            if (!(n instanceof Int i)) {
                err("V-SYN-2", at(ptr, key), "expected an integer");
                return null;
            }
            if (i.value().compareTo(BigInteger.valueOf(lo)) < 0 || i.value().compareTo(BigInteger.valueOf(hi)) > 0) {
                err("V-SYN-3", at(ptr, key), "\"" + key + "\" is " + i.value() + ", outside " + lo + ".." + hi);
                return null;
            }
            return i.value().intValue();
        }

        // -- document --

        void document(Node root) {
            Obj doc = object(root, Ptr.ROOT, Set.of("schema", "methods"), Set.of("classes", "constants"));
            if (doc == null) {
                return;
            }
            String schema = string(doc, "schema", Ptr.ROOT);
            if (schema != null && !schema.equals(Ir.SCHEMA)) {
                err("V-DOC-1", at(Ptr.ROOT, "schema"), "the schema is \"" + schema + "\", this reader reads \"" + Ir.SCHEMA + "\"");
                return;
            }
            Arr methods = array(doc, "methods", Ptr.ROOT);
            if (methods == null) {
                return;
            }
            if (methods.items().isEmpty()) {
                err("V-DOC-2", at(Ptr.ROOT, "methods"), "methods is empty");
            }
            allKotlin = !methods.items().isEmpty() && methods.items().stream().allMatch(n -> n instanceof Obj m
                    && m.members().get("compiler") instanceof Str c && c.value().equals("kotlinc"));
            for (Node n : methods.items()) {
                if (n instanceof Obj m && m.members().get("id") instanceof Str id) recordedIds.add(id.value());
                if (n instanceof Obj m && m.members().get("id") instanceof Str id && !m.members().containsKey("refused")) {
                    liftedIds.add(id.value());
                    if (m.members().get("params") instanceof Arr ps && !ps.items().isEmpty()
                            && ps.items().get(ps.items().size() - 1) instanceof Obj last && last.members().containsKey("kind")) {
                        markerIds.add(id.value());
                    }
                    List<String> desc = parseId(id.value());
                    if (desc != null && m.members().get("params") instanceof Arr params && params.items().size() == desc.size()) {
                        instanceIds.add(id.value());
                    }
                }
            }
            if (doc.members().containsKey("classes")) {
                classes(array(doc, "classes", Ptr.ROOT));
                sealedTrees();
                if (errors.isEmpty() && doc.members().get("classes") instanceof Arr a) {
                    trees = new ClassTrees(a.items().stream().map(n -> IrReader.classRecord((Obj) n)).toList());
                }
            }
            if (doc.members().containsKey("constants")) {
                constants.records(array(doc, "constants", Ptr.ROOT));
            }
            Set<String> seen = new HashSet<>();
            String previous = null;
            for (int i = 0; i < methods.items().size(); i++) {
                Ptr ptr = at(at(Ptr.ROOT, "methods"), i);
                String id = method(methods.items().get(i), ptr);
                if (id == null) {
                    continue;
                }
                if (!seen.add(id)) {
                    err("V-DOC-2", at(ptr, "id"), "the id " + id + " occurs twice");
                } else if (previous != null && compareUtf8(previous, id) > 0) {
                    err("V-DOC-2", at(ptr, "id"), "the id " + id + " is not in ascending order after " + previous);
                }
                previous = id;
            }
            mid = "-";
            constants.finish();
            reached();
        }

        // -- classes (2.6, V-CLS-1, V-FLAG-1) --

        /** The class records: V-CLS-1, and the flags of the fields (V-FLAG-1). Read before the methods, which need them. */
        void classes(Arr a) {
            if (a == null) {
                return;
            }
            Ptr cp = at(Ptr.ROOT, "classes");
            if (a.items().isEmpty()) {
                err("V-CLS-1", cp, "classes is present and empty: it is absent when no method names a class");
            }
            String previous = null;
            for (int i = 0; i < a.items().size(); i++) {
                Ptr p = at(cp, i);
                Obj o = object(a.items().get(i), p, Set.of("name", "kind", "super", "fields"), Set.of("sealed", "permitted"));
                if (o == null) {
                    continue;
                }
                String name = string(o, "name", p);
                String kind = string(o, "kind", p);
                String sup = string(o, "super", p);
                boolean marked = o.members().containsKey("sealed");
                boolean hasList = o.members().containsKey("permitted");
                List<String> permitted = new ArrayList<>();
                if (marked != hasList) {
                    err("V-SEAL-SYN-1", p, "sealed and permitted occur together");
                }
                if (marked && !(o.members().get("sealed") instanceof Bool b && b.value())) {
                    err("V-SEAL-SYN-1", at(p, "sealed"), "the mark is true");
                }
                if (hasList) {
                    if (o.members().get("permitted") instanceof Arr list) {
                        for (int j = 0; j < list.items().size(); j++) {
                            if (list.items().get(j) instanceof Str s && Ir.validClassName(s.value())) {
                                permitted.add(s.value());
                            } else {
                                err("V-SEAL-SYN-1", at(at(p, "permitted"), j), "expected a binary class name");
                            }
                        }
                    } else {
                        err("V-SEAL-SYN-1", at(p, "permitted"), "expected an array of binary class names");
                    }
                }
                boolean fits = name != null && Ir.validClassName(name);
                if (name != null && !fits) {
                    err("V-CLS-1", at(p, "name"), "\"" + name + "\" is not a class name (section 2.2)");
                }
                if (fits) {
                    if (previous != null && compareUtf8(previous, name) >= 0) {
                        err("V-CLS-1", at(p, "name"), previous.equals(name) ? "the class " + name + " has two records" : "the record of " + name + " is not in ascending order after " + previous);
                    }
                    previous = name;
                }
                if (kind != null && Ir.ClassKind.of(kind).isEmpty()) {
                    err("V-CLS-1", at(p, "kind"), "\"" + kind + "\" is not final, class, abstract or interface");
                }
                if (sup != null && !Ir.validClassName(sup)) {
                    err("V-CLS-1", at(p, "super"), "\"" + sup + "\" is not a class name (section 2.2)");
                }
                Map<String, String> fieldTypes = new java.util.LinkedHashMap<>();
                Arr fields = array(o, "fields", p);
                if (fields != null) {
                    for (int j = 0; j < fields.items().size(); j++) {
                        Ptr fp = at(at(p, "fields"), j);
                        Obj f = object(fields.items().get(j), fp, Set.of("name", "type", "final", "nullable", "unsigned"), Set.of());
                        if (f == null) {
                            continue;
                        }
                        String fname = string(f, "name", fp);
                        String ftype = string(f, "type", fp);
                        bool(f, "final", fp);
                        flags(f, fp, false);
                        if (fname != null && !validPart(fname)) {
                            err("V-CLS-1", at(fp, "name"), "\"" + fname + "\" is not a field name (section 2.2)");
                        }
                        if (ftype != null && !isFieldDescriptor(ftype)) {
                            err("V-CLS-1", at(fp, "type"), "\"" + ftype + "\" is not a field descriptor (JVMS 4.3.2)");
                        }
                        if (fname != null && ftype != null && fieldTypes.putIfAbsent(fname, ftype) != null) {
                            err("V-CLS-1", at(fp, "name"), "the class " + name + " declares the field " + fname + " twice");
                        }
                    }
                }
                if (fits) {
                    classes.putIfAbsent(name, new ClassInfo(kind, sup, fieldTypes, p, marked, List.copyOf(permitted)));
                }
            }
        }

        /** The six checks of 10f, on every marked record, after all references can be looked up. */
        void sealedTrees() {
            for (var entry : classes.entrySet()) {
                String name = entry.getKey();
                ClassInfo c = entry.getValue();
                if (!c.marked()) continue;
                if (!"abstract".equals(c.kind())) {
                    err("V-SEAL-1", at(c.ptr(), "kind"), "a marked record is abstract");
                }
                Ptr list = at(c.ptr(), "permitted");
                if (c.permitted().isEmpty()) {
                    err("V-SEAL-2", list, "a marked record lists at least one class");
                }
                Set<String> seen = new HashSet<>();
                for (int i = 0; i < c.permitted().size(); i++) {
                    String child = c.permitted().get(i);
                    Ptr p = at(list, i);
                    if (!seen.add(child)) err("V-SEAL-2", p, "the list names " + child + " twice");
                    ClassInfo d = classes.get(child);
                    if (d == null) {
                        err("V-SEAL-2", p, "no record of " + child);
                        continue;
                    }
                    if (!name.equals(d.superName())) err("V-SEAL-3", p, "the listed record must name " + name + " as super");
                    if (!d.marked() && !"final".equals(d.kind())) err("V-SEAL-4", p, "the listed record is marked or final");
                }
                ClassInfo parent = classes.get(c.superName());
                if (!"java.lang.Object".equals(c.superName())
                        && (parent == null || !parent.marked() || !parent.permitted().contains(name))) {
                    err("V-SEAL-5", at(c.ptr(), "super"), "super must be Object or a marked record that lists this record");
                }
                Set<String> chain = new HashSet<>();
                ClassInfo step = c;
                String next = name;
                while (step != null && step.marked() && chain.add(next) && !"java.lang.Object".equals(step.superName())) {
                    next = step.superName();
                    step = classes.get(next);
                }
                if (step == null || !step.marked() || !"java.lang.Object".equals(step.superName())) {
                    err("V-SEAL-6", at(c.ptr(), "super"), "the marked super chain must reach an Object root without a cycle");
                }
            }
        }

        /**
         * V-CLS-2, the other direction: every record is reached, from a class that a method names, by {@code super}, by the type
         * of a field, or by rule 4 of the class set (2.6): a record whose {@code super} is a reached record of an object class of
         * kind {@code class} is reached too, and is a root of the same reach in turn.
         */
        void reached() {
            Map<String, List<String>> subclasses = new java.util.HashMap<>();
            for (var e : classes.entrySet()) {
                if (e.getValue().superName() != null) {
                    subclasses.computeIfAbsent(e.getValue().superName(), k -> new ArrayList<>()).add(e.getKey());
                }
            }
            Set<String> seen = new HashSet<>();
            Deque<String> todo = new ArrayDeque<>(namedClasses);
            while (!todo.isEmpty()) {
                String c = todo.pop();
                ClassInfo info = classes.get(c);
                if (info == null || !seen.add(c)) {
                    continue;
                }
                if (info.superName() != null) {
                    todo.push(info.superName());
                }
                if (info.marked()) info.permitted().forEach(todo::push);
                for (String t : info.fieldTypes().values()) {
                    if (isClassType(t)) {
                        todo.push(classOf(t));
                    }
                }
                if (info.kind() != null && info.kind().equals("class") && !endsAtPredefined(c)) {
                    subclasses.getOrDefault(c, List.of()).forEach(todo::push);
                }
            }
            for (var e : classes.entrySet()) {
                if (!seen.contains(e.getKey())) {
                    err("V-CLS-2", e.getValue().ptr(), "the record of " + e.getKey() + " is reached from no class that a method names, by super or by the type of a field (2.6)");
                }
            }
        }

        /**
         * Whether the chain of {@code super} members of the record {@code c}, followed through records, ends at a predefined
         * exception class: the record is then one of an exception class, which rule 4 of the class set does not take as a member
         * (2.6: an object class is no throwable class). A cycle ends nothing, so it is no exception class here, as V-THROW-1 reads it.
         */
        private boolean endsAtPredefined(String c) {
            Set<String> seen = new HashSet<>();
            ClassInfo info = classes.get(c);
            String last = c;
            while (info != null && seen.add(last)) {
                last = info.superName();
                info = last == null ? null : classes.get(last);
            }
            return info == null && last != null && PREDEFINED.contains(last);
        }

        // -- methods --

        /** Validates a method; returns its id when it has one. */
        String method(Node n, Ptr ptr) {
            mid = "(unnamed)";
            if (!(n instanceof Obj m)) {
                err("V-SYN-2", ptr, "expected an object");
                return null;
            }
            String id = string(m, "id", ptr);
            if (id != null) {
                mid = id;
            }
            boolean refused = m.members().containsKey("refused");
            if (refused) {
                Set<String> present = new LinkedHashSet<>(m.members().keySet());
                present.retainAll(LIFTED_MEMBERS);
                if (!present.isEmpty()) {
                    err("V-METH-1", ptr, "a method has the members of a lifted method or \"refused\", not both (found " + String.join(", ", present) + " and refused)");
                }
                Set<String> allowed = new HashSet<>(Set.of("id", "compiler", "refused"));
                allowed.addAll(LIFTED_MEMBERS);
                for (String k : m.members().keySet()) {
                    if (!allowed.contains(k)) {
                        err("V-SYN-2", at(ptr, k), "unexpected member \"" + k + "\"");
                    }
                }
                for (String k : Set.of("id", "compiler")) {
                    if (!m.members().containsKey(k)) {
                        err("V-SYN-2", ptr, "missing member \"" + k + "\"");
                    }
                }
            } else {
                object(m, ptr, Set.of("id", "compiler", "params", "ret", "locals", "body"), Set.of("outlines"));
            }
            List<String> desc = null;
            if (id != null) {
                desc = parseId(id);
                if (desc == null) {
                    err("V-ID-1", at(ptr, "id"), "\"" + id + "\" is not a method id of the form <class>#<name><descriptor> (section 2.2)");
                }
            }
            String compiler = string(m, "compiler", ptr);
            if (compiler != null && !COMPILERS.contains(compiler)) {
                err("V-CMP-1", at(ptr, "compiler"), "the compiler is \"" + compiler + "\", not one of javac, ecj, kotlinc, assembler");
            }
            if (refused) {
                refused(m, ptr);
            } else {
                new LiftedCheck(m, ptr, desc, this).run();
            }
            return id;
        }

        // -- refused methods --

        void refused(Obj m, Ptr ptr) {
            Arr a = array(m, "refused", ptr);
            if (a == null) {
                return;
            }
            Ptr rp = at(ptr, "refused");
            if (a.items().isEmpty()) {
                err("V-RSN-1", rp, "a refused method has at least one reason");
            }
            List<Key> keys = new ArrayList<>();
            for (int i = 0; i < a.items().size(); i++) {
                keys.add(reason(a.items().get(i), at(rp, i)));
            }
            for (int i = 1; i < keys.size(); i++) {
                Key p = keys.get(i - 1);
                Key q = keys.get(i);
                if (p == null || q == null) {
                    continue;
                }
                int c = p.compareTo(q);
                if (c == 0) {
                    err("V-RSN-2", at(rp, i), "reasons " + (i - 1) + " and " + i + " agree in code, detail and at");
                } else if (c > 0) {
                    err("V-RSN-2", at(rp, i), "reason " + i + " is out of order (section 7: no `at` first, then by `at`, code, detail)");
                }
            }
        }

        /** Validates one reason; returns its sort key when its members are well formed. */
        Key reason(Node n, Ptr ptr) {
            Obj o = object(n, ptr, Set.of("code"), Set.of("detail", "at", "line"));
            if (o == null) {
                return null;
            }
            if (o.members().containsKey("line") && !o.members().containsKey("at")) {
                err("V-SYN-2", at(ptr, "line"), "a reason has a line only when it has an at (section 7: line is absent when at is)");
            }
            int before = errors.size();
            String code = string(o, "code", ptr);
            String detail = string(o, "detail", ptr);
            Integer at = integer(o, "at", ptr, 0, 65535);
            integer(o, "line", ptr, 1, 65535);
            if (code != null) {
                if (!CODE.matcher(code).matches()) {
                    err("V-RSN-1", at(ptr, "code"), "\"" + code + "\" does not match [A-Z][A-Z0-9_]*");
                }
                if (!REASON_CODES.contains(code)) {
                    err("V-RSN-3", at(ptr, "code"), "\"" + code + "\" is not one of " + String.join(", ", new java.util.TreeSet<>(REASON_CODES)));
                } else if (REASON_WITH_DETAIL.contains(code) && !o.members().containsKey("detail")) {
                    err("V-RSN-3", ptr, code + " requires a detail");
                } else if (!REASON_WITH_DETAIL.contains(code) && o.members().containsKey("detail")) {
                    err("V-RSN-3", at(ptr, "detail"), code + " has no detail");
                }
            }
            if (code != null && REASON_WITH_AT.contains(code)) {
                if (!o.members().containsKey("at")) {
                    err("V-RSN-4", ptr, code + " has an at: the offset of the instruction or block it is about");
                }
                if (code.equals("UNKNOWN_EXTERNAL") && detail != null && parseId(detail) == null) {
                    err("V-RSN-4", at(ptr, "detail"), "the detail of UNKNOWN_EXTERNAL is a method id (section 2.2), \"" + detail + "\" is not");
                }
            }
            if ("CTOR_EARLY_STORE".equals(code) && o.members().containsKey("at")) {
                err("V-RSN-4", at(ptr, "at"), "CTOR_EARLY_STORE has no at: it is a class-wide constructor refusal (L33)");
            }
            if (detail != null && (detail.isEmpty() || detail.chars().anyMatch(Character::isISOControl))) {
                err("V-RSN-1", at(ptr, "detail"), "a detail is not empty and has no control character");
            }
            if (code == null || errors.size() != before || o.members().containsKey("at") && at == null) {
                return null;
            }
            return new Key(at, code, detail);
        }
    }

    /**
     * The depth of an expression node as the depth rule counts it (3.4): a {@code const}, a {@code load} of a local place
     * and an {@code alen} (its array is a local) are 1; a {@code load} of an {@code elem} is 1 plus the depth of the
     * place's {@code index}; a {@code unop}, a {@code conv} and a {@code nullcmp} are 1 plus their {@code arg}; a
     * {@code binop} or {@code cmp} 1 plus the larger of {@code left} and {@code right}; a {@code call} 1 plus the largest
     * of its {@code args}; a {@code newarray} 1 plus its {@code length} and a {@code multianewarray} 1 plus the largest of
     * its {@code lengths}. A member that is absent or not an object is 0. Iterative, so it does not depend on the stack.
     */
    static int exprDepth(Node root) {
        int max = 0;
        List<Node> nodes = new ArrayList<>();
        List<Integer> depths = new ArrayList<>();
        nodes.add(root);
        depths.add(1);
        while (!nodes.isEmpty()) {
            int last = nodes.size() - 1;
            Node n = nodes.remove(last);
            int d = depths.remove(last);
            if (!(n instanceof Obj o)) {
                continue;
            }
            max = Math.max(max, d);
            if (o.members().get("k") instanceof Str k) {
                switch (k.value()) {
                    case "unop", "conv", "nullcmp", "test" -> push(nodes, depths, o.members().get("arg"), d + 1);
                    case "binop", "cmp" -> {
                        push(nodes, depths, o.members().get("left"), d + 1);
                        push(nodes, depths, o.members().get("right"), d + 1);
                    }
                    case "call" -> {
                        if (o.members().get("args") instanceof Arr args) {
                            for (Node a : args.items()) {
                                push(nodes, depths, a, d + 1);
                            }
                        }
                    }
                    case "load" -> {
                        if (o.members().get("place") instanceof Obj place && place.members().get("k") instanceof Str pk && pk.value().equals("elem")) {
                            push(nodes, depths, place.members().get("index"), d + 1);
                        }
                    }
                    case "newarray" -> push(nodes, depths, o.members().get("length"), d + 1);
                    case "multianewarray" -> {
                        if (o.members().get("lengths") instanceof Arr lengths) {
                            for (Node a : lengths.items()) {
                                push(nodes, depths, a, d + 1);
                            }
                        }
                    }
                    default -> {}
                }
            }
        }
        return max;
    }

    private static void push(List<Node> nodes, List<Integer> depths, Node n, int d) {
        if (n != null) {
            nodes.add(n);
            depths.add(d);
        }
    }

    /** The order of reasons (section 7). */
    private record Key(Integer at, String code, String detail) implements Comparable<Key> {
        @Override
        public int compareTo(Key o) {
            if ((at == null) != (o.at == null)) {
                return at == null ? -1 : 1;
            }
            if (at != null && !at.equals(o.at)) {
                return Integer.compare(at, o.at);
            }
            int c = compareUtf8(code, o.code);
            if (c != 0) {
                return c;
            }
            if (detail == null || o.detail == null) {
                return detail == o.detail ? 0 : detail == null ? -1 : 1;
            }
            return compareUtf8(detail, o.detail);
        }
    }

    /** The order of UTF-8 bytes (unsigned), which is the order of code points. */
    static int compareUtf8(String a, String b) {
        return Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
    }

    // ---- types (section 1): descriptor strings ----

    /** The leaves of an array type and the types of a parameter that are not arrays: {@code Z}, {@code B}, {@code S}, {@code C}, {@code I}, {@code J}. */
    static final Set<String> LEAF_TYPES = Set.of("Z", "B", "S", "C", "I", "J");
    private static final int MAX_DIMENSIONS = 255;

    private static int dimensions(String t) {
        int dims = 0;
        while (dims < t.length() && t.charAt(dims) == '[') {
            dims++;
        }
        return dims;
    }

    /** An array type (1 to 255 dimensions and a leaf {@code Z}, {@code B}, {@code S}, {@code C}, {@code I} or {@code J}). */
    static boolean isArrayType(String t) {
        int dims = dimensions(t);
        return dims >= 1 && dims <= MAX_DIMENSIONS && t.length() == dims + 1 && LEAF_TYPES.contains(t.substring(dims));
    }

    /** A class type {@code L<class>;} (section 1): the parts of the name between {@code /} follow the rule of 2.2. */
    static boolean isClassType(String t) {
        return Ir.ClassType.ofDescriptor(t).isPresent();
    }

    /** The type of a value that is {@code null} or a reference: an array type or a class type. */
    static boolean isReferenceType(String t) {
        return isArrayType(t) || isClassType(t);
    }

    /** The binary name, with dots, of the class type {@code t} (which {@link #isClassType} accepts). */
    static String classOf(String t) {
        return t.substring(1, t.length() - 1).replace('/', '.');
    }

    /** The descriptor {@code L<class>;} of the class with the dotted binary name {@code cls}. */
    static String classType(String cls) {
        return "L" + cls.replace('.', '/') + ";";
    }

    /** A field descriptor (JVMS §4.3.2, with the class-name rule of 2.2): any of {@code ZBCSIJFD}, a class or an array of one. */
    static boolean isFieldDescriptor(String d) {
        int[] pos = {0};
        return !d.isEmpty() && field(d, pos) != null && pos[0] == d.length();
    }

    /**
     * Two types that an assignment, an argument, a return or a store may join (3.1): equal descriptors, or two class
     * types: the IR does not compare classes (section 1).
     */
    static boolean compatible(String a, String b) {
        return a.equals(b) || isClassType(a) && isClassType(b);
    }

    /** One of the boundary types {@code Z}, {@code B}, {@code S}, {@code C}: an {@code I} inside a body (D10). */
    static boolean isNarrow(String t) {
        return t.equals("Z") || t.equals("B") || t.equals("S") || t.equals("C");
    }

    /** The type of a read of an element of the array type {@code t} (3.1): {@code I} for the narrow types and {@code I}, {@code J} for {@code J}, the row type for an array of arrays. */
    static String access(String t) {
        String element = t.substring(1);
        return switch (element) {
            case "Z", "B", "S", "C", "I" -> "I";
            case "J" -> "J";
            default -> element;
        };
    }

    /** The conversions of 3.2.1: the type of the operand and of the result. */
    private record ConvSig(String arg, String result) {}

    /** {@link Ir.ConvOp} by name, with its operand and result types as descriptors. */
    static final Map<String, ConvSig> CONVS = Arrays.stream(Ir.ConvOp.values())
            .collect(java.util.stream.Collectors.toMap(Enum::name, c -> new ConvSig(c.arg().descriptor(), c.result().descriptor())));
    /** The conversion that copies a parameter of a boundary type at entry (V-BOOL-1 (c)). */
    private static final Map<String, String> ENTRY_CONV = Map.of("Z", "ofBool", "B", "ofByte", "S", "ofShort", "C", "ofChar");
    /** The conversion that narrows the value of a return in a method that returns the boundary type (V-BOOL-1 (b)). */
    private static final Map<String, String> RETURN_CONV = Map.of("Z", "toBool", "B", "toByte", "S", "toShort", "C", "toChar");
    private static final Set<String> RETURN_CONVS = Set.copyOf(RETURN_CONV.values());

    /** Where a type stands (V-TYP-1). */
    private enum Pos {
        PARAM("a parameter", "Z, B, S, C, I, J, an array type or a class type"),
        RET("a return", "Z, B, S, C, I, J, V, an array type or a class type"),
        LOCAL("a local", "I, J, an array type or a class type");

        final String what;
        final String allowed;

        Pos(String what, String allowed) {
            this.what = what;
            this.allowed = allowed;
        }

        boolean accepts(String t) {
            if (isReferenceType(t)) {
                return true;
            }
            return switch (this) {
                case PARAM -> LEAF_TYPES.contains(t);
                case RET -> LEAF_TYPES.contains(t) || t.equals("V");
                case LOCAL -> t.equals("I") || t.equals("J");
            };
        }
    }

    // ---- lifted methods ----

    private static final class LiftedCheck {
        final Obj m;
        final Ptr ptr;
        final List<String> desc;
        final Run run;
        /** name to type descriptor; a null type marks a declared name whose type is invalid. */
        final Map<String, String> env = new HashMap<>();
        final Set<String> paramNames = new HashSet<>();
        final Set<String> markerNames = new HashSet<>();
        /** the parameters of a boundary type, in order: the body starts with their copies (V-BOOL-1) */
        final List<String> narrowParams = new ArrayList<>();
        final List<String> localNames = new ArrayList<>();
        final Map<String, String> localTypes = new HashMap<>();
        String retType;
        final Set<String> assigned = new HashSet<>();
        final List<String> firstAssigned = new ArrayList<>();
        /** the one place where a load of a parameter of a boundary type is allowed: the copy statement's conversion argument */
        Ptr narrowLoadOk;
        /** the one place where toBool, toByte, toShort and toChar are allowed: the return value */
        Ptr narrowRetOk;
        /** the one place where a heap read, a newarray and a multianewarray are allowed: the whole value of an assign (V-HEAP-1) */
        Ptr heapOk;
        /** the index of the statement in {@code body} being checked, or -1 inside a nested array or an outline */
        int copyIndex = -1;
        /** the array and index of the statement being checked, for the guards (V-DIV-1, V-NN-1, V-IDX-1, V-NEW-1) */
        List<Node> siblings = List.of();
        int index;
        /** expression members that V-SYN-4 found too deep (by identity): nothing else is checked of them */
        final Set<Node> tooDeep = Collections.newSetFromMap(new IdentityHashMap<>());
        /** the outlines: the body and its pointer, by position in {@code outlines}; the position of an id */
        final List<Arr> outlineBodies = new ArrayList<>();
        final Map<Long, Integer> outlineAt = new HashMap<>();
        final Map<Long, Integer> outlineRefs = new HashMap<>();
        long nextLabel;
        /** what each statement writes, at any depth (the guards); outlines followed */
        final Map<Node, Set<String>> writesMemo = new IdentityHashMap<>();
        final Set<Integer> writesOpen = new HashSet<>();
        final Map<String, Set<String>> jdkNarrowLocals = new HashMap<>();

        LiftedCheck(Obj m, Ptr ptr, List<String> desc, Run run) {
            this.m = m;
            this.ptr = ptr;
            this.desc = desc;
            this.run = run;
        }

        void err(String rule, Ptr p, String msg) {
            run.err(rule, p, msg);
        }

        void run() {
            params();
            ret();
            locals();
            jdkRanges();
            outlines();
            body();
            checkLocalOrder();
            new Flow(this).run();
        }

        /** Declares {@code name} with {@code type}; false when it is a name already declared (V-NAME-1), which keeps its first declaration. */
        boolean declare(String name, String type, Ptr namePtr) {
            if (name == null) {
                return false;
            }
            if (!NAME.matcher(name).matches()) {
                err("V-NAME-1", namePtr, "\"" + name + "\" does not match [A-Za-z_][A-Za-z0-9_]*");
            }
            if (env.containsKey(name)) {
                err("V-NAME-1", namePtr, "the name \"" + name + "\" is already a parameter or local of this method");
                return false;
            }
            env.put(name, type);
            return true;
        }

        /** The type spelled in the member {@code type} of {@code o}, or null (after V-TYP-1) when it is not a type of {@code pos}. */
        String type(Obj o, Ptr p, Pos pos) {
            String s = run.string(o, "type", p);
            if (s == null) {
                return null;
            }
            if (!pos.accepts(s)) {
                err("V-TYP-1", at(p, "type"), "\"" + s + "\" is not a type of " + pos.what + " (" + pos.allowed + ")");
                return null;
            }
            if (isClassType(s) && !named(classOf(s), at(p, "type"), "a type", false)) {
                err("V-TYP-1", at(p, "type"), "\"" + s + "\" names a class that has no record in classes (2.6)");
                return null;
            }
            return s;
        }

        /**
         * A class that the method names at {@code p} (a type, a {@code const}, a {@code field} place, a {@code new} or a
         * {@code throw}): it is a root of the reachability of the records, and V-CLS-2 asks for its record. Only a
         * {@code throw} may name a predefined class, which has none ({@code predefinedOk}, 3.3): a type, a {@code const}, a
         * {@code field} place and a {@code new} name an object class, and a predefined class is not one (2.6). True when it has a record.
         */
        boolean named(String cls, Ptr p, String what, boolean predefinedOk) {
            run.namedClasses.add(cls);
            if (run.classes.containsKey(cls)) {
                return true;
            }
            if (!(predefinedOk && PREDEFINED.contains(cls))) {
                err("V-CLS-2", p, "the class " + cls + ", named by " + what + ", has no record in classes (2.6)");
            }
            return false;
        }

        void params() {
            Arr a = run.array(m, "params", ptr);
            if (a == null) {
                return;
            }
            Ptr pp = at(ptr, "params");
            // an instance method has one entry more than its descriptor, first: the receiver `this` of the class of the id (2.3)
            boolean receiver = desc != null && a.items().size() == desc.size();
            if (desc != null && !receiver && a.items().size() != desc.size() - 1) {
                err("V-SIG-1", pp, "the descriptor has " + (desc.size() - 1) + " parameters, params has " + a.items().size() + " (an instance method has one more, the receiver this)");
            }
            String idText = run.string(m, "id", ptr);
            for (int i = 0; i < a.items().size(); i++) {
                Ptr p = at(pp, i);
                Obj o = run.object(a.items().get(i), p, Set.of("name", "type", "nullable", "unsigned"), Set.of("kind"));
                if (o == null) {
                    continue;
                }
                String name = run.string(o, "name", p);
                boolean marked = o.members().containsKey("kind");
                boolean marker = false;
                if (marked) {
                    String kind = run.string(o, "kind", p);
                    if (!"marker".equals(kind)) err("V-SYN-2", at(p, "kind"), "parameter kind is marker when present");
                    String raw = run.string(o, "type", p);
                    int hash = idText == null ? -1 : idText.indexOf('#');
                    int paren = hash < 0 ? -1 : idText.indexOf('(', hash);
                    String method = paren < 0 ? "" : idText.substring(hash + 1, paren);
                    marker = "marker".equals(kind) && i == a.items().size() - 1 && !(receiver && i == 0)
                            && desc != null && desc.size() >= 2 && raw != null && raw.equals(desc.get(desc.size() - 2)) && (receiver ? method.equals("<init>") && "Lkotlin/jvm/internal/DefaultConstructorMarker;".equals(raw)
                            : method.endsWith("$default") && "Ljava/lang/Object;".equals(raw))
                            && o.members().get("nullable") instanceof Bool n && !n.value()
                            && o.members().get("unsigned") instanceof Bool u && !u.value();
                    if (!marker) err("V-MARK-1", p, "only the last descriptor parameter of a marker method is marked, with both flags false");
                }
                String t = marker ? run.string(o, "type", p) : type(o, p, Pos.PARAM);
                run.flags(o, p, receiver && i == 0);
                int di = receiver ? i - 1 : i;
                if (receiver && i == 0) {
                    String rawType = run.string(o, "type", p);
                    if (name != null && !name.equals("this")) {
                        err("V-SIG-1", at(p, "name"), "the first parameter of an instance method is the receiver, named this");
                    }
                    int hash = idText == null ? -1 : idText.indexOf('#');
                    if (rawType != null && hash > 0 && !rawType.equals(classType(idText.substring(0, hash)))) {
                        err("V-SIG-1", at(p, "type"), "the receiver has the type of the class of the id, " + classType(idText.substring(0, hash)));
                    }
                } else {
                    if (desc != null && di >= 0 && di < desc.size() - 1 && !desc.get(di).equals(t)) {
                        err("V-SIG-1", at(p, "type"), "parameter " + i + " is " + desc.get(di) + " in the descriptor");
                    }
                }
                // a second parameter of a name keeps the first's declaration (V-NAME-1): it is no parameter of its own, so no copy is asked for it
                if (declare(name, t, at(p, "name"))) {
                    paramNames.add(name);
                    if (marked) markerNames.add(name);
                    if (t != null && isNarrow(t)) {
                        narrowParams.add(name);
                    }
                }
            }
        }

        void ret() {
            Node n = m.members().get("ret");
            if (n == null) {
                return;
            }
            Ptr p = at(ptr, "ret");
            Obj o = run.object(n, p, Set.of("type", "nullable", "unsigned"), Set.of());
            if (o == null) {
                return;
            }
            retType = type(o, p, Pos.RET);
            run.flags(o, p, false);
            if (desc != null && !desc.get(desc.size() - 1).equals(retType)) {
                err("V-SIG-1", at(p, "type"), "the return type is " + desc.get(desc.size() - 1) + " in the descriptor");
            }
        }

        void locals() {
            Arr a = run.array(m, "locals", ptr);
            if (a == null) {
                return;
            }
            Ptr lp = at(ptr, "locals");
            for (int i = 0; i < a.items().size(); i++) {
                Ptr p = at(lp, i);
                Obj o = run.object(a.items().get(i), p, Set.of("name", "type"), Set.of());
                if (o == null) {
                    continue;
                }
                String name = run.string(o, "name", p);
                String t = type(o, p, Pos.LOCAL);
                boolean fresh = name != null && !env.containsKey(name);
                declare(name, t, at(p, "name"));
                if (fresh) {
                    localNames.add(name);
                    localTypes.put(name, t);
                }
            }
        }

        /** The outlines (3.5): their ids and bodies; V-OUT-1 for the list itself. The bodies are walked by {@link #body()}. */
        void outlines() {
            Arr a = run.array(m, "outlines", ptr);
            if (a == null) {
                return;
            }
            Ptr op = at(ptr, "outlines");
            if (a.items().isEmpty()) {
                err("V-OUT-1", op, "outlines is present and empty: it is absent when no statement is outlined");
            }
            for (int i = 0; i < a.items().size(); i++) {
                Ptr p = at(op, i);
                Obj o = run.object(a.items().get(i), p, Set.of("id", "body"), Set.of());
                Arr body = null;
                if (o != null) {
                    Integer id = run.integer(o, "id", p, 0, 65535);
                    if (id != null && id != i) {
                        err("V-OUT-1", at(p, "id"), "the id of outline " + i + " is " + id + ": ids are 0, 1, 2, ... in order");
                    }
                    if (id != null) {
                        outlineAt.putIfAbsent((long) id, i);
                    }
                    body = run.array(o, "body", p);
                    if (body != null && body.items().isEmpty()) {
                        err("V-OUT-1", at(p, "body"), "the body of an outline is not empty (3.5)");
                    }
                }
                outlineBodies.add(body);
            }
        }

        // -- body --

        void body() {
            Arr a = run.array(m, "body", ptr);
            if (a != null) {
                Ptr bp = at(ptr, "body");
                List<Node> items = a.items();
                if (items.isEmpty()) {
                    err("V-BODY-1", bp, "the body is empty");
                }
                if (items.size() < narrowParams.size() && !items.isEmpty()) {
                    err("V-BOOL-1", bp, "the body must start with " + narrowParams.size() + " copy statements, one per parameter of type Z, B, S or C");
                }
                statements(items, bp, 1, true);
            }
            Ptr op = at(ptr, "outlines");
            for (int i = 0; i < outlineBodies.size(); i++) {
                Arr b = outlineBodies.get(i);
                if (b != null) {
                    statements(b.items(), at(at(op, i), "body"), 1, false);
                }
            }
            for (String name : localNames) {
                if (!firstAssigned.contains(name)) {
                    err("V-LOC-1", at(at(ptr, "locals"), localNames.indexOf(name)), "the local \"" + name + "\" is never assigned");
                }
            }
            for (var e : outlineRefs.entrySet()) {
                if (e.getValue() > 1) {
                    err("V-OUT-1", at(ptr, "outlines"), "the outline " + e.getKey() + " is the target of " + e.getValue() + " outlined statements: each has exactly one");
                }
            }
            for (var e : outlineAt.entrySet()) {
                if (!outlineRefs.containsKey(e.getKey())) {
                    err("V-OUT-1", at(at(op, e.getValue()), "id"), "no outlined statement runs the outline " + e.getKey());
                }
            }
        }

        /** An array of statements at {@code level} (3.5); {@code top} for the {@code body} of the method, where the copies of the narrow parameters are. */
        void statements(List<Node> items, Ptr p, int level, boolean top) {
            for (int i = 0; i < items.size(); i++) {
                Ptr sp = at(p, i);
                if (level == Ir.MAX_NESTING + 1) {
                    err("V-NEST-1", sp, "the statement is at level " + level + ", the most is " + Ir.MAX_NESTING);
                }
                statement(items, i, sp, level, top);
            }
        }

        /** The array {@code key} of the statement {@code s}, one level down. */
        void nested(Obj s, String key, Ptr p, int level) {
            Arr a = run.array(s, key, p);
            if (a != null) {
                statements(a.items(), at(p, key), level + 1, false);
            }
        }

        /** The kind of a node of a class, or null (after reporting V-SYN-2 or V-KIND-1). */
        String kind(Node n, Ptr p, Set<String> known, Set<String> reserved, String cls) {
            if (!(n instanceof Obj o)) {
                err("V-SYN-2", p, "expected an object");
                return null;
            }
            Node k = o.members().get("k");
            if (!(k instanceof Str s)) {
                err("V-SYN-2", p, k == null ? "missing member \"k\"" : "\"k\" is not a string");
                return null;
            }
            if (known.contains(s.value())) {
                return s.value();
            }
            if (reserved.contains(s.value())) {
                err("V-KIND-1", at(p, "k"), "\"" + s.value() + "\" is a reserved " + cls + " kind (section 8), not in the M4 subset");
            } else if (s.value().equals("cmp") || s.value().equals("nullcmp")) {
                err("V-KIND-1", at(p, "k"), "a " + s.value() + " is a condition: it is only the cond of an if, not a " + cls);
            } else if (s.value().equals("call") && !cls.equals("statement")) {
                err("V-KIND-1", at(p, "k"), "a call is not a " + cls + ": it is a statement, or the whole value of an assign");
            } else {
                err("V-KIND-1", at(p, "k"), "\"" + s.value() + "\" is not a " + cls + " kind");
            }
            return null;
        }

        void line(Obj o, Ptr p) {
            run.integer(o, "line", p, 1, 65535);
        }

        /** Checks the statement {@code index} of {@code items}, and the statements it holds. */
        void statement(List<Node> items, int index, Ptr p, int level, boolean top) {
            Node n = items.get(index);
            narrowLoadOk = null;
            narrowRetOk = null;
            heapOk = null;
            copyIndex = top ? index : -1;
            siblings = items;
            this.index = index;
            String k = kind(n, p, STMT_KINDS, STMT_RESERVED, "statement");
            if (k == null) {
                return;
            }
            Obj o = (Obj) n;
            if (top && index < narrowParams.size() && !k.equals("assign")) {
                err("V-BOOL-1", p, "statement " + index + " must be the copy of the parameter \"" + narrowParams.get(index) + "\"");
            }
            switch (k) {
                case "assign" -> assign(o, p, index, top);
                case "store" -> {
                    run.object(n, p, Set.of("k", "place", "value"), Set.of("line"));
                    line(o, p);
                    store(o, p);
                }
                case "check.divisor" -> {
                    run.object(n, p, Set.of("k", "divisor"), Set.of("line"));
                    line(o, p);
                    if (withinDepth(o, "divisor", p) && o.members().containsKey("divisor")) {
                        String t = expr(o.members().get("divisor"), at(p, "divisor"));
                        if (t != null && !t.equals("I") && !t.equals("J")) {
                            err("V-CHK-1", at(p, "divisor"), "the divisor has type " + t + ", not I or J");
                        }
                    }
                }
                case "check.nonnull" -> {
                    run.object(n, p, Set.of("k", "place"), Set.of("line"));
                    line(o, p);
                    arrayOperand(o.members().get("place"), at(p, "place"), true);
                }
                case "check.index" -> {
                    run.object(n, p, Set.of("k", "array", "index"), Set.of("line"));
                    line(o, p);
                    arrayOperand(o.members().get("array"), at(p, "array"), false);
                    if (withinDepth(o, "index", p) && o.members().containsKey("index")) {
                        String t = expr(o.members().get("index"), at(p, "index"));
                        if (t != null && !t.equals("I")) {
                            err("V-ELEM-1", at(p, "index"), "the index has type " + t + ", I is required");
                        }
                    }
                    String name = localName(o.members().get("array"));
                    if (name != null) {
                        guardNonNull(name, at(p, "array"));
                    }
                }
                case "check.newsize" -> {
                    run.object(n, p, Set.of("k", "length"), Set.of("line"));
                    line(o, p);
                    if (withinDepth(o, "length", p) && o.members().containsKey("length")) {
                        String t = expr(o.members().get("length"), at(p, "length"));
                        if (t != null && !t.equals("I")) {
                            err("V-CHK-1", at(p, "length"), "the length has type " + t + ", I is required");
                        }
                    }
                }
                case "return" -> returnStatement(o, p);
                case "throw" -> {
                    run.object(n, p, Set.of("k", "class"), Set.of("line"));
                    line(o, p);
                    String cls = run.string(o, "class", p);
                    if (cls != null) {
                        throwClass(cls, at(p, "class"));
                    }
                }
                case "call" -> {
                    run.object(n, p, Set.of("k", "target", "args"), Set.of("dispatch", "line"));
                    line(o, p);
                    if (withinDepthNode(o, p)) {
                        call(o, p, false);
                    }
                }
                case "if" -> {
                    run.object(n, p, Set.of("k", "cond", "then", "else"), Set.of("line"));
                    line(o, p);
                    if (withinDepth(o, "cond", p) && o.members().containsKey("cond")) {
                        cond(o.members().get("cond"), at(p, "cond"));
                    }
                    nested(o, "then", p, level);
                    nested(o, "else", p, level);
                }
                case "switch" -> switchStatement(o, p, level);
                case "loop", "block" -> {
                    run.object(n, p, Set.of("k", "id", "body"), Set.of());
                    Integer id = run.integer(o, "id", p, 0, 65535);
                    if (o.members().containsKey("id") && o.members().get("id") instanceof Int) {
                        if (id != null && id != nextLabel) {
                            err("V-LBL-1", at(p, "id"), "the label ids are 0, 1, 2, ... in the order of the text: this is " + id + ", expected " + nextLabel);
                        }
                        nextLabel++;
                    }
                    nested(o, "body", p, level);
                }
                case "break", "continue" -> {
                    run.object(n, p, Set.of("k", "target"), Set.of());
                    run.integer(o, "target", p, 0, 65535);
                }
                default -> {
                    run.object(n, p, Set.of("k", "outline"), Set.of());
                    Integer id = run.integer(o, "outline", p, 0, 65535);
                    if (id != null) {
                        outlineRefs.merge((long) id, 1, Integer::sum);
                        if (!outlineAt.containsKey((long) id)) {
                            err("V-OUT-1", at(p, "outline"), "there is no outline " + id);
                        }
                    }
                }
            }
        }

        /** {@code return} with or without a value (V-RET-1, V-BOOL-1 (b)). */
        void returnStatement(Obj o, Ptr p) {
            run.object(o, p, Set.of("k"), Set.of("value", "line"));
            line(o, p);
            narrowRetOk = at(p, "value");
            boolean hasValue = o.members().containsKey("value");
            boolean shallow = withinDepth(o, "value", p);
            if (retType != null && retType.equals("V") && hasValue) {
                err("V-RET-1", at(p, "value"), "a method that returns V returns no value");
            } else if (retType != null && !retType.equals("V") && !hasValue) {
                err("V-RET-1", p, "a method that returns " + retType + " returns a value");
            }
            if (!hasValue) {
                return;
            }
            String t = shallow ? expr(o.members().get("value"), at(p, "value")) : null;
            if (t != null && retType != null && !retType.equals("V") && !compatible(t, retType)) {
                err("V-RET-1", at(p, "value"), "the value has type " + t + ", the method returns " + retType);
            }
            String want = retType == null ? null : RETURN_CONV.get(retType);
            if (want != null && !(o.members().get("value") instanceof Obj v && v.members().get("k") instanceof Str kk && kk.value().equals("conv") && v.members().get("op") instanceof Str op && op.value().equals(want))) {
                err("V-RET-1", at(p, "value"), "a method that returns " + retType + " returns a " + want + " node");
            }
        }

        void assign(Obj o, Ptr p, int index, boolean top) {
            run.object(o, p, Set.of("k", "local", "value"), Set.of("line", "narrow"));
            line(o, p);
            String target = run.string(o, "local", p);
            if (top && index < narrowParams.size()) {
                narrowLoadOk = at(at(p, "value"), "arg");
            }
            heapOk = at(p, "value");
            String vt = null;
            Node value = o.members().get("value");
            if (value != null && withinDepth(o, "value", p)) {
                if (value instanceof Obj v && v.members().get("k") instanceof Str vk && vk.value().equals("call")) {
                    run.object(v, at(p, "value"), Set.of("k", "target", "args"), Set.of("dispatch"));
                    vt = call(v, at(p, "value"), true);
                } else {
                    vt = expr(value, at(p, "value"));
                }
            }
            if (top && index < narrowParams.size()) {
                copy(o, p, index, target);
            }
            if (target == null) {
                return;
            }
            if (markerNames.contains(target)) err("V-MARK-2", at(p, "local"), "the marker is never assigned");
            if (!env.containsKey(target)) {
                err("V-ASG-1", at(p, "local"), "\"" + target + "\" is not a declared parameter or local");
                return;
            }
            String tt = env.get(target);
            if (o.members().containsKey("narrow")) {
                String source = value instanceof Obj v && isKind(v, "load") ? localName(v.members().get("place")) : null;
                if (!(o.members().get("narrow") instanceof Bool b && b.value()) || source == null
                        || paramNames.contains(target) || tt == null || vt == null || !isClassType(tt) || !isClassType(vt)
                        || tt.equals(vt) || !run.trees.below(classOf(tt), classOf(vt))) {
                    err("V-NARROW-1", at(p, "narrow"), "narrow is true on a local-to-local copy strictly down one closed tree");
                } else run.needsNarrowingCheck = true;
            }
            if (paramNames.contains(target) && tt != null && isNarrow(tt)) {
                err("V-ASG-1", at(p, "local"), "the parameter \"" + target + "\" of type " + tt + " is read only at entry and is never assigned");
            } else if (tt != null && vt != null && !compatible(tt, vt)) {
                err("V-ASG-1", at(p, "value"), "the value has type " + vt + ", the target \"" + target + "\" has type " + tt);
            }
            if (!paramNames.contains(target) && !firstAssigned.contains(target)) {
                firstAssigned.add(target);
            }
            assigned.add(target);
        }

        /** {@code store}: V-STORE-1, and the guards of V-NN-1 and V-IDX-1 for its place. */
        void store(Obj o, Ptr p) {
            boolean shallow = withinDepth(o, "value", p);
            Node pn = o.members().get("place");
            Ptr pp = at(p, "place");
            String placeType = null;
            String what = "place";
            if (pn != null) {
                String pk = kind(pn, pp, PLACE_KINDS, PLACE_RESERVED, "place");
                if (pk != null && pk.equals("elem")) {
                    what = "element";
                    Node idx = ((Obj) pn).members().get("index");
                    if (idx == null || withinDepthNode(idx, at(pp, "index"))) {
                        placeType = elem((Obj) pn, pp, true);
                    }
                } else if (pk != null && pk.equals("field")) {
                    what = "field";
                    placeType = fieldPlace((Obj) pn, pp, true);
                } else if (pk != null) {
                    err("V-STORE-1", pp, "the place of a store is an elem or a field");
                    place(pn, pp, false);
                }
            }
            if (shallow && o.members().containsKey("value")) {
                String vt = expr(o.members().get("value"), at(p, "value"));
                if (placeType != null && vt != null && !compatible(placeType, vt)) {
                    err("V-STORE-1", at(p, "value"), "the value has type " + vt + ", the " + what + " has type " + placeType);
                }
            }
        }

        /** V-THROW-1 for the class of a {@code throw}: a predefined class, or a record whose chain of {@code super} members ends at one (2.6). */
        void throwClass(String cls, Ptr p) {
            if (!Ir.validClassName(cls)) {
                err("V-THROW-1", p, "\"" + cls + "\" is not a class name (section 2.2)");
                return;
            }
            named(cls, p, "a throw", true);
            if (PREDEFINED.contains(cls)) {
                return;
            }
            Set<String> seen = new HashSet<>();
            String c = cls;
            ClassInfo info = run.classes.get(c);
            if (info == null) {
                err("V-THROW-1", p, "the class " + cls + " is not a predefined exception class and has no record in classes");
                return;
            }
            while (info != null) {
                if (!seen.add(c)) {
                    err("V-THROW-1", p, "the chain of super members of " + cls + " has a cycle");
                    return;
                }
                c = info.superName();
                info = c == null ? null : run.classes.get(c);
            }
            if (c == null || !PREDEFINED.contains(c)) {
                err("V-THROW-1", p, "the chain of super members of " + cls + " ends at " + c + ", which is not a predefined exception class (2.6)");
            }
        }

        void switchStatement(Obj o, Ptr p, int level) {
            run.object(o, p, Set.of("k", "selector", "cases", "default"), Set.of("line"));
            line(o, p);
            if (withinDepth(o, "selector", p) && o.members().containsKey("selector")) {
                String t = expr(o.members().get("selector"), at(p, "selector"));
                if (t != null && !t.equals("I")) {
                    err("V-TYPE-2", at(p, "selector"), "the selector has type " + t + ", I is required");
                }
            }
            Arr cases = run.array(o, "cases", p);
            if (cases != null) {
                Ptr csp = at(p, "cases");
                Set<Integer> seen = new HashSet<>();
                Integer previousFirst = null;
                for (int i = 0; i < cases.items().size(); i++) {
                    Ptr cp = at(csp, i);
                    Obj c = run.object(cases.items().get(i), cp, Set.of("keys", "body"), Set.of());
                    if (c == null) {
                        continue;
                    }
                    Arr keys = run.array(c, "keys", cp);
                    if (keys != null) {
                        if (keys.items().isEmpty()) {
                            err("V-SWITCH-1", at(cp, "keys"), "a case has at least one key");
                        }
                        Integer last = null;
                        for (int k = 0; k < keys.items().size(); k++) {
                            Ptr kp = at(at(cp, "keys"), k);
                            Integer key = key(keys.items().get(k), kp);
                            if (key == null) {
                                continue;
                            }
                            if (!seen.add(key)) {
                                err("V-SWITCH-1", kp, "the key " + key + " is in two places of the switch");
                            } else if (last != null && key <= last) {
                                err("V-SWITCH-1", kp, "the keys of a case ascend");
                            }
                            if (k == 0) {
                                if (previousFirst != null && key <= previousFirst) {
                                    err("V-SWITCH-1", kp, "the cases ascend by their first key");
                                }
                                previousFirst = key;
                            }
                            last = key;
                        }
                    }
                    Arr body = run.array(c, "body", cp);
                    if (body != null) {
                        statements(body.items(), at(cp, "body"), level + 1, false);
                    }
                }
            }
            nested(o, "default", p, level);
        }

        /** A key of a switch: the canonical decimal of an {@code int} (V-SWITCH-1), or null after reporting. */
        Integer key(Node n, Ptr p) {
            if (!(n instanceof Str s)) {
                err("V-SYN-2", p, "expected a string");
                return null;
            }
            if (!DECIMAL.matcher(s.value()).matches()) {
                err("V-SWITCH-1", p, "\"" + s.value() + "\" is not a canonical decimal (0, or an optional - and a digit 1-9 and more digits)");
                return null;
            }
            BigInteger v = new BigInteger(s.value());
            if (v.compareTo(I_MIN) < 0 || v.compareTo(I_MAX) > 0) {
                err("V-SWITCH-1", p, s.value() + " is outside the range of I");
                return null;
            }
            return v.intValue();
        }

        /**
         * V-SYN-4 (a): the expression in member {@code key} of the statement {@code s} is at most {@link Ir#MAX_EXPR_DEPTH}
         * deep. Checked iteratively and before any recursive walk of the expression; false (after reporting) means the
         * expression is deeper, and no recursive check may visit it, so the recursion of this class is bounded by the
         * constant whatever the stack or the JIT state.
         */
        boolean withinDepth(Obj s, String key, Ptr p) {
            Node n = s.members().get(key);
            return n == null || withinDepthNode(n, at(p, key));
        }

        /** {@link #withinDepth} for the node at {@code p} itself (a call statement). */
        boolean withinDepthNode(Node n, Ptr p) {
            int d = exprDepth(n);
            if (d > Ir.MAX_EXPR_DEPTH) {
                err("V-SYN-4", p, "the expression is " + d + " deep, the most is " + Ir.MAX_EXPR_DEPTH);
                tooDeep.add(n);
                return false;
            }
            return true;
        }

        /** V-BOOL-1 (c) for statement {@code index}, which must copy the parameter {@code narrowParams.get(index)}. */
        void copy(Obj s, Ptr p, int index, String target) {
            String z = narrowParams.get(index);
            String want = ENTRY_CONV.get(env.get(z));
            boolean ok = target != null
                    && "I".equals(localTypes.get(target))
                    && localNames.contains(target)
                    && s.members().get("value") instanceof Obj v
                    && v.members().get("k") instanceof Str vk && vk.value().equals("conv")
                    && v.members().get("op") instanceof Str vo && vo.value().equals(want)
                    && v.members().get("arg") instanceof Obj a
                    && a.members().get("k") instanceof Str ak && ak.value().equals("load")
                    && a.members().get("place") instanceof Obj pl
                    && pl.members().get("name") instanceof Str pn && pn.value().equals(z);
            if (!ok) {
                err("V-BOOL-1", p, "statement " + index + " must assign conv " + want + " of load \"" + z + "\" to a local of type I that is not a parameter");
            }
        }

        // -- conditions and calls --

        /** The {@code cond} of an {@code if} (3.2.2): a {@code cmp} of two {@code int} expressions or a {@code nullcmp}. */
        void cond(Node n, Ptr p) {
            String k = kind(n, p, COND_KINDS, Set.of(), "condition");
            if (k == null) {
                return;
            }
            Obj o = (Obj) n;
            if (k.equals("nullcmp")) {
                run.object(n, p, Set.of("k", "op", "arg"), Set.of());
                String op = run.string(o, "op", p);
                if (op != null && !op.equals("isnull") && !op.equals("notnull")) {
                    err("V-NULL-1", at(p, "op"), "\"" + op + "\" is not isnull or notnull");
                }
                String t = operand(o, "arg", p);
                if (t != null && !isReferenceType(t)) {
                    err("V-NULL-1", at(p, "arg"), "the operand of a nullcmp has type " + t + ", an array type or a class type is required");
                }
                return;
            }
            run.object(n, p, Set.of("k", "op", "left", "right"), Set.of());
            String op = run.string(o, "op", p);
            if (op != null && Ir.CmpOp.of(op).isEmpty()) {
                err("V-COND-1", at(p, "op"), "\"" + op + "\" is not one of icmpeq icmpne icmplt icmpge icmpgt icmple");
            }
            for (String side : List.of("left", "right")) {
                String t = operand(o, side, p);
                if (t != null && !t.equals("I")) {
                    err("V-COND-1", at(p, side), "the operand of a cmp has type " + t + ", I is required");
                }
            }
        }

        /**
         * A call node (3.3) at {@code p}: V-CALL-1, V-CALL-2 and V-CALL-3, and V-NN-1 for the receiver of an instance
         * method other than a constructor. {@code asValue}: the call is the whole value of an {@code assign}, so its callee
         * does not return {@code V}. Returns the type of its value (the callee's return, with {@code Z}, {@code B},
         * {@code S} and {@code C} read as {@code I}), or null when there is none or the target is not a usable id.
         */
        String call(Obj o, Ptr p, boolean asValue) {
            String target = run.string(o, "target", p);
            JdkModels.Row jdk = target != null && !run.recordedIds.contains(target) ? JdkModels.lookup(target) : null;
            Arr args = run.array(o, "args", p);
            String dispatch = run.string(o, "dispatch", p);
            List<String> d = null;
            List<String> params = null;
            boolean instance = false;
            if (target != null) {
                d = parseId(target);
                if (d == null) {
                    err("V-CALL-1", at(p, "target"), "\"" + target + "\" is not a method id (section 2.2)");
                } else {
                    // the parameters as the callee has them (3.3): its receiver first, then those of the descriptor
                    instance = run.instanceIds.contains(target);
                    params = new ArrayList<>();
                    if (instance) {
                        params.add(classType(target.substring(0, target.indexOf('#'))));
                    }
                    params.addAll(d.subList(0, d.size() - 1));
                    if (run.markerIds.contains(target) && !params.isEmpty()) params.remove(params.size() - 1);
                    if (jdk != null && jdk.arraycopy() && args != null && args.items().size() == 5) {
                        String src = jdkLocalType(args.items().get(0));
                        String dst = jdkLocalType(args.items().get(2));
                        if (!jdkPrimitiveArray(src) || !java.util.Objects.equals(src, dst)) {
                            err("V-JDK-1", at(p, "args"), "arraycopy needs local operands of one primitive array type");
                        }
                        params.set(0, src);
                        params.set(2, dst);
                    }
                    if (asValue && d.get(d.size() - 1).equals("V")) {
                        err("V-CALL-1", at(p, "target"), "the callee returns V: a call that is the value of an assign has a result");
                    }
                }
                if (!run.liftedIds.contains(target) && jdk == null) {
                    err("V-CALL-2", at(p, "target"), "\"" + target + "\" is not the id of a lifted method of this document");
                }
            }
            boolean known = target != null && d != null && run.liftedIds.contains(target);
            if (jdk != null && o.members().containsKey("dispatch")) {
                err("V-JDK-1", at(p, "dispatch"), "an external JDK call has no dispatch");
            }
            if (dispatch != null && !dispatch.equals("exact") && !dispatch.equals("cha")) {
                err("V-CALL-3", at(p, "dispatch"), "dispatch is exact or cha, not \"" + dispatch + "\"");
            } else if (known && instance && dispatch == null) {
                err("V-CALL-3", p, "a call of an instance method has a dispatch, exact or cha");
            } else if (known && !instance && o.members().containsKey("dispatch")) {
                err("V-CALL-3", at(p, "dispatch"), "a call of a static method has no dispatch");
            }
            if (args != null) {
                Ptr ap = at(p, "args");
                if (params != null && args.items().size() != params.size()) {
                    err("V-CALL-1", ap, "the callee has " + params.size() + " parameters (the receiver included), the call has " + args.items().size() + " arguments");
                }
                for (int i = 0; i < args.items().size(); i++) {
                    String t = expr(args.items().get(i), at(ap, i));
                    String want = params != null && i < params.size() ? params.get(i) : null;
                    if (jdk != null && want != null && isArrayType(want)) {
                        String name = jdkLocalName(args.items().get(i));
                        if (name == null) {
                            err("V-JDK-2", at(ap, i), "a JDK array argument is a load of a local");
                        } else {
                            guard("V-JDK-2", Set.of(name), s -> isKind(s, "check.nonnull")
                                    && name.equals(localName(((Obj) s).members().get("place"))), at(ap, i), "a JDK array argument");
                        }
                    }
                    if (jdk != null && want != null && isNarrow(want)
                            && !jdkInRange(args.items().get(i), want, jdkNarrowLocals.getOrDefault(want, Set.of()), 0)) {
                        err("V-JDK-2", at(ap, i), "a JDK narrow argument must be in range of " + want + " (3.2.3)");
                    }
                    if (want != null && isNarrow(want)) {
                        want = "I";
                    }
                    if (t != null && want != null && (LEAF_TYPES.contains(want) || isReferenceType(want)) && !compatible(want, t)) {
                        err(jdk == null ? "V-CALL-1" : "V-JDK-1", at(ap, i), "argument " + i + " has type " + t + ", the callee takes " + params.get(i));
                    }
                }
                if (known && instance && !args.items().isEmpty()) {
                    receiver(args.items().get(0), at(ap, 0), target.substring(target.indexOf('#') + 1).startsWith("<init>("));
                } else if (known && instance) {
                    err("V-CALL-3", ap, "a call of an instance method has its receiver as the first argument");
                }
            }
            if (d == null) {
                return null;
            }
            String r = d.get(d.size() - 1);
            if (r.equals("Z") || r.equals("B") || r.equals("S") || r.equals("C") || r.equals("I")) {
                return "I";
            }
            return r.equals("J") || isReferenceType(r) ? r : null;
        }

        private static String jdkText(Node n) { return n instanceof Str s ? s.value() : null; }

        private static String jdkLocalName(Node n) {
            return isKind(n, "load") ? localName(((Obj) n).members().get("place")) : null;
        }

        private String jdkLocalType(Node n) { return env.get(jdkLocalName(n)); }

        private static boolean jdkPrimitiveArray(String type) {
            return type != null && List.of("[I", "[J", "[B", "[S", "[C", "[Z").contains(type);
        }

        /** 3.2.3: greatest local invariant over every assignment, including outlines and dead arms. */
        private void jdkRanges() {
            Map<String, List<Node>> assignments = new HashMap<>();
            Deque<Node> pending = new ArrayDeque<>();
            pending.add(m);
            while (!pending.isEmpty()) {
                Node n = pending.remove();
                if (n instanceof Obj o) {
                    if (isKind(n, "assign")) {
                        String name = jdkText(o.members().get("local"));
                        Node value = o.members().get("value");
                        if (name != null && value != null) assignments.computeIfAbsent(name, k -> new ArrayList<>()).add(value);
                    }
                    pending.addAll(o.members().values());
                } else if (n instanceof Arr a) pending.addAll(a.items());
            }
            for (String type : List.of("Z", "B", "S", "C")) {
                Set<String> locals = new HashSet<>();
                env.forEach((name, t) -> { if ("I".equals(t) && !paramNames.contains(name)) locals.add(name); });
                boolean changed;
                do {
                    Set<String> remove = new HashSet<>();
                    for (String name : locals) {
                        for (Node value : assignments.getOrDefault(name, List.of())) {
                            if (!jdkInRange(value, type, locals, 0)) { remove.add(name); break; }
                        }
                    }
                    changed = locals.removeAll(remove);
                } while (changed);
                jdkNarrowLocals.put(type, Set.copyOf(locals));
            }
        }

        private static boolean jdkSubset(String source, String target) {
            return "Z".equals(source) || "B".equals(source) && (target.equals("B") || target.equals("S"))
                    || "S".equals(source) && target.equals("S") || "C".equals(source) && target.equals("C");
        }

        private boolean jdkMask(Node n, String type, Set<String> locals, int depth) {
            if (!isKind(n, "const")) return false;
            String value = jdkText(((Obj) n).members().get("value"));
            try { return value != null && new BigInteger(value).signum() >= 0 && jdkInRange(n, type, locals, depth); }
            catch (NumberFormatException e) { return false; }
        }

        private boolean jdkInRange(Node n, String type, Set<String> locals, int depth) {
            if (!(n instanceof Obj o) || depth > 64) return false;
            String k = jdkText(o.members().get("k"));
            if ("const".equals(k) && "I".equals(jdkText(o.members().get("type")))) {
                String value = jdkText(o.members().get("value"));
                try {
                    if (value == null) return false;
                    BigInteger v = new BigInteger(value);
                    long low = type.equals("B") ? -128 : type.equals("S") ? -32768 : 0;
                    long high = type.equals("Z") ? 1 : type.equals("B") ? 127 : type.equals("S") ? 32767 : 65535;
                    return v.compareTo(BigInteger.valueOf(low)) >= 0 && v.compareTo(BigInteger.valueOf(high)) <= 0;
                } catch (NumberFormatException e) { return false; }
            }
            if ("conv".equals(k)) {
                String op = jdkText(o.members().get("op"));
                return "ofBool".equals(op) || ("i2b".equals(op) || "ofByte".equals(op)) && jdkSubset("B", type)
                        || ("i2s".equals(op) || "ofShort".equals(op)) && jdkSubset("S", type)
                        || ("i2c".equals(op) || "ofChar".equals(op)) && jdkSubset("C", type);
            }
            if ("binop".equals(k)) {
                String op = jdkText(o.members().get("op"));
                Node l = o.members().get("left"), r = o.members().get("right");
                return ("iand".equals(op) || "ior".equals(op) || "ixor".equals(op))
                        && (jdkInRange(l, type, locals, depth + 1) && jdkInRange(r, type, locals, depth + 1)
                        || "iand".equals(op) && (jdkMask(l, type, locals, depth + 1) || jdkMask(r, type, locals, depth + 1)));
            }
            if ("call".equals(k)) {
                String target = jdkText(o.members().get("target"));
                List<String> d = target == null ? null : parseId(target);
                return d != null && jdkSubset(d.get(d.size() - 1), type);
            }
            if ("load".equals(k)) {
                Node place = o.members().get("place");
                String name = localName(place);
                if (name != null) return locals.contains(name);
                if (place instanceof Obj p && isKind(place, "elem")) {
                    String array = env.get(localName(p.members().get("array")));
                    return array != null && array.startsWith("[") && jdkSubset(array.substring(1), type);
                }
                if (place instanceof Obj p && isKind(place, "field")) {
                    ClassInfo cls = run.classes.get(jdkText(p.members().get("class")));
                    return cls != null && jdkSubset(cls.fieldTypes().get(jdkText(p.members().get("name"))), type);
                }
            }
            return false;
        }

        /** The receiver of a call of an instance method: a {@code load} of a local (V-CALL-3), and, unless the callee is a constructor, non-null (V-NN-1). */
        void receiver(Node arg, Ptr p, boolean constructor) {
            String name = arg instanceof Obj a && a.members().get("k") instanceof Str k && k.value().equals("load") ? localName(a.members().get("place")) : null;
            if (name == null) {
                err("V-CALL-3", p, "the receiver of a call of an instance method is a load of a local");
            } else if (!constructor) {
                guardNonNull(name, at(p, "place"));
            }
        }

        // -- places --

        /** The name of the local that the place node {@code n} is, or null when it is anything else. */
        static String localName(Node n) {
            return n instanceof Obj o && o.members().get("k") instanceof Str k && k.value().equals("local") && o.members().get("name") instanceof Str name ? name.value() : null;
        }

        /** The type of the place at {@code pp} (V-USE-1, V-ELEM-1), or null. {@code guarded}: an {@code elem} here stands where V-HEAP-1 lets it, so V-NN-1 and V-IDX-1 apply. */
        String place(Node pn, Ptr pp, boolean guarded) {
            String k = kind(pn, pp, PLACE_KINDS, PLACE_RESERVED, "place");
            if (k == null) {
                return null;
            }
            return switch (k) {
                case "local" -> localPlace((Obj) pn, pp);
                case "field" -> fieldPlace((Obj) pn, pp, guarded);
                case "static" -> staticPlace((Obj) pn, pp, false);
                default -> elem((Obj) pn, pp, guarded);
            };
        }

        private String staticPlace(Obj o, Ptr p, boolean read) {
            run.object(o, p, Set.of("k", "class", "name", "type"), Set.of());
            Ir.FieldKey key = run.constants.key(o, p);
            if (!read) { err("V-STATIC-1", p, "static is read only as the whole value of assign"); }
            if (key == null) { return null; }
            run.constants.reads.add(key);
            if (!run.constants.keys.containsKey(key)) {
                err("V-STATIC-1", p, "static triple names no extracted constant");
                err("V-CST-1", p, "constant keys must equal the lifted static read keys");
            }
            return key.accessType().descriptor();
        }

        String localPlace(Obj po, Ptr pp) {
            run.object(po, pp, Set.of("k", "name"), Set.of());
            String name = run.string(po, "name", pp);
            if (name == null) {
                return null;
            }
            if (markerNames.contains(name)) err("V-MARK-2", at(pp, "name"), "the marker is never read");
            if (!env.containsKey(name)) {
                err("V-USE-1", at(pp, "name"), "\"" + name + "\" is not a declared parameter or local");
                return null;
            }
            return env.get(name);
        }

        /**
         * The array operand of an {@code elem}, an {@code alen}, a {@code check.index} and a {@code check.nonnull}: a local
         * place of an array type (V-ELEM-1), or of a class type when {@code classOk} (the place of a {@code check.nonnull}).
         * Returns its type, or null.
         */
        String arrayOperand(Node n, Ptr p, boolean classOk) {
            if (n == null) {
                return null;
            }
            String k = kind(n, p, PLACE_KINDS, PLACE_RESERVED, "place");
            if (k == null) {
                return null;
            }
            if (!k.equals("local")) {
                err("V-ELEM-1", p, "the array operand is a local place: no place is nested (3.1)");
                place(n, p, false);
                return null;
            }
            String t = localPlace((Obj) n, p);
            if (t != null && !(isArrayType(t) || classOk && isClassType(t))) {
                err("V-ELEM-1", p, "the operand has type " + t + ", an array type" + (classOk ? " or a class type" : "") + " is required");
                return null;
            }
            return t;
        }

        /** An {@code elem} place (3.1): its type, the access type of its array's element type, or null. */
        String elem(Obj po, Ptr pp, boolean guarded) {
            run.object(po, pp, Set.of("k", "array", "index"), Set.of());
            Node array = po.members().get("array");
            Node idx = po.members().get("index");
            String arrayType = arrayOperand(array, at(pp, "array"), false);
            if (idx != null) {
                String t = expr(idx, at(pp, "index"));
                if (t != null && !t.equals("I")) {
                    err("V-ELEM-1", at(pp, "index"), "the index has type " + t + ", I is required");
                }
            }
            if (guarded && array != null && idx != null) {
                String name = localName(array);
                if (name != null) {
                    guardNonNull(name, at(pp, "array"));
                }
                guardIndex(array, idx, at(pp, "array"));
            }
            return arrayType == null ? null : access(arrayType);
        }

        /**
         * A {@code field} place (3.1, V-FIELD-1): the {@code base} is a local place of a class type, {@code class} has a
         * record and is the class of the base's type or one of its superclasses, and the record lists the field with a
         * type that a place can have. Returns the access type of the field, or null. {@code guarded}: the place stands
         * where V-HEAP-1 lets it, so V-NN-1 applies to its base.
         */
        String fieldPlace(Obj po, Ptr pp, boolean guarded) {
            run.object(po, pp, Set.of("k", "base", "class", "name"), Set.of());
            Node base = po.members().get("base");
            String cls = run.string(po, "class", pp);
            String name = run.string(po, "name", pp);
            String baseType = null;
            if (base != null) {
                String bk = kind(base, at(pp, "base"), PLACE_KINDS, PLACE_RESERVED, "place");
                if (bk != null && !bk.equals("local")) {
                    err("V-FIELD-1", at(pp, "base"), "the base of a field is a local place: no place is nested (3.1)");
                    place(base, at(pp, "base"), false);
                } else if (bk != null) {
                    baseType = localPlace((Obj) base, at(pp, "base"));
                    if (baseType != null && !isClassType(baseType)) {
                        err("V-FIELD-1", at(pp, "base"), "the base of a field has type " + baseType + ", a class type is required");
                        baseType = null;
                    }
                }
            }
            if (guarded && base != null && localName(base) != null) {
                guardNonNull(localName(base), at(pp, "base"));
            }
            if (cls == null || name == null) {
                return null;
            }
            if (!Ir.validClassName(cls)) {
                err("V-FIELD-1", at(pp, "class"), "\"" + cls + "\" is not a class name (section 2.2)");
                return null;
            }
            named(cls, at(pp, "class"), "a field place", false);
            ClassInfo info = run.classes.get(cls);
            if (info == null) {
                err("V-FIELD-1", at(pp, "class"), "the class " + cls + " has no record in classes");
                return null;
            }
            if (baseType != null && !declaredBy(classOf(baseType), cls)) {
                err("V-FIELD-1", at(pp, "class"), cls + " is neither the class of the base's type " + baseType + " nor one of its superclasses");
            }
            String ft = info.fieldTypes().get(name);
            if (ft == null) {
                err("V-FIELD-1", at(pp, "name"), "the record of " + cls + " lists no field " + name);
                return null;
            }
            switch (ft) {
                case "Z", "B", "S", "C", "I":
                    return "I";
                case "J":
                    return "J";
                default:
                    if (isArrayType(ft)) {
                        return ft;
                    }
                    if (isClassType(ft) && run.classes.containsKey(classOf(ft))) {
                        return ft;
                    }
                    err("V-FIELD-1", at(pp, "name"), "the field " + name + " of " + cls + " has type " + ft + ", which no place has (3.1)");
                    return null;
            }
        }

        /** True when {@code cls} is {@code from} or a superclass of it, found through the {@code super} members of the records. */
        boolean declaredBy(String from, String cls) {
            Set<String> seen = new HashSet<>();
            for (String c = from; c != null && seen.add(c); ) {
                if (c.equals(cls)) {
                    return true;
                }
                ClassInfo info = run.classes.get(c);
                c = info == null ? null : info.superName();
            }
            return false;
        }

        // -- expressions; each returns its type, or null when it has none (an error was reported) --

        String expr(Node n, Ptr p) {
            String k = kind(n, p, EXPR_KINDS, EXPR_RESERVED, "expression");
            if (k == null) {
                return null;
            }
            Obj o = (Obj) n;
            switch (k) {
                case "test": {
                    run.object(n, p, Set.of("k", "class", "arg"), Set.of());
                    String cls = run.string(o, "class", p);
                    String arg = operand(o, "arg", p);
                    if (cls == null || arg == null || !isClassType(arg) || !run.trees.sameTree(classOf(arg), cls)) {
                        err("V-TEST-1", p, "the operand and tested class must belong to the same closed tree");
                    }
                    return "I";
                }
                case "const":
                    return constant(o, p);
                case "load":
                    run.object(n, p, Set.of("k", "place"), Set.of());
                    return load(o, p);
                case "alen": {
                    run.object(n, p, Set.of("k", "array"), Set.of());
                    arrayOperand(o.members().get("array"), at(p, "array"), false);
                    String name = localName(o.members().get("array"));
                    if (name != null) {
                        guardNonNull(name, at(p, "array"));
                    }
                    return "I";
                }
                case "new":
                    return newObject(o, p);
                case "newarray":
                    return newArray(o, p);
                case "multianewarray":
                    return multiNewArray(o, p);
                case "unop": {
                    run.object(n, p, Set.of("k", "op", "arg"), Set.of());
                    String op = run.string(o, "op", p);
                    String arg = operand(o, "arg", p);
                    if (op == null) {
                        return null;
                    }
                    Optional<Ir.UnOp> u = Ir.UnOp.of(op);
                    if (u.isEmpty()) {
                        err("V-TYPE-1", at(p, "op"), "\"" + op + "\" is not a unop operation (ineg, lneg)");
                        return null;
                    }
                    need(arg, u.get().arg().descriptor(), at(p, "arg"), op, "V-TYPE-1");
                    return u.get().result().descriptor();
                }
                case "conv": {
                    run.object(n, p, Set.of("k", "op", "arg"), Set.of());
                    String op = run.string(o, "op", p);
                    String arg = operand(o, "arg", p);
                    if (op == null) {
                        return null;
                    }
                    ConvSig c = CONVS.get(op);
                    if (c == null) {
                        err("V-TYPE-1", at(p, "op"), "\"" + op + "\" is not a conv operation");
                        return null;
                    }
                    if (RETURN_CONVS.contains(op)) {
                        if (!p.equals(narrowRetOk)) {
                            err("V-BOOL-1", p, op + " occurs only as the value of the return");
                        } else if (retType == null || !op.equals(RETURN_CONV.get(retType))) {
                            err("V-BOOL-1", p, op + " is not the conversion of the return type " + retType);
                        }
                    }
                    need(arg, c.arg(), at(p, "arg"), op, "V-TYPE-1");
                    return c.result();
                }
                default: {
                    run.object(n, p, Set.of("k", "op", "left", "right"), Set.of());
                    String op = run.string(o, "op", p);
                    String left = operand(o, "left", p);
                    String right = operand(o, "right", p);
                    if (op == null) {
                        return null;
                    }
                    Optional<Ir.BinOp> b = Ir.BinOp.of(op);
                    if (b.isEmpty()) {
                        err("V-TYPE-1", at(p, "op"), "\"" + op + "\" is not a binop operation");
                        return null;
                    }
                    String rule = b.get() == Ir.BinOp.lcmp ? "V-TYPE-2" : "V-TYPE-1";
                    need(left, b.get().left().descriptor(), at(p, "left"), op, rule);
                    need(right, b.get().right().descriptor(), at(p, "right"), op, rule);
                    if (b.get().needsDivisorCheck() && o.members().containsKey("right")) {
                        guardDivisor(o.members().get("right"), p, op);
                    }
                    return b.get().result().descriptor();
                }
            }
        }

        String operand(Obj o, String key, Ptr p) {
            Node n = o.members().get(key);
            return n == null ? null : expr(n, at(p, key));
        }

        void need(String got, String want, Ptr p, String op, String rule) {
            if (got != null && !got.equals(want)) {
                err(rule, p, "the operand of " + op + " has type " + got + ", " + want + " is required");
            }
        }

        String constant(Obj o, Ptr p) {
            run.object(o, p, Set.of("k", "type", "value"), Set.of());
            String ts = run.string(o, "type", p);
            String vs = run.string(o, "value", p);
            String t = null;
            if (ts != null) {
                if (ts.equals("I") || ts.equals("J") || isReferenceType(ts)) {
                    t = ts;
                    if (isClassType(ts)) {
                        named(classOf(ts), at(p, "type"), "a const", false);
                    }
                } else {
                    err("V-CONST-1", at(p, "type"), "the type of a const is I, J, an array type or a class type, not \"" + ts + "\"");
                }
            }
            if (vs != null) {
                if (t != null && isReferenceType(t)) {
                    if (!vs.equals("null")) {
                        err("V-CONST-1", at(p, "value"), "the value of a const of an array type or a class type is the string null, not \"" + vs + "\"");
                    }
                } else if (!DECIMAL.matcher(vs).matches()) {
                    err("V-CONST-1", at(p, "value"), "\"" + vs + "\" is not a canonical decimal (0, or an optional - and a digit 1-9 and more digits)");
                } else if (t != null) {
                    BigInteger v = new BigInteger(vs);
                    boolean in = t.equals("I") ? v.compareTo(I_MIN) >= 0 && v.compareTo(I_MAX) <= 0 : v.compareTo(J_MIN) >= 0 && v.compareTo(J_MAX) <= 0;
                    if (!in) {
                        err("V-CONST-1", at(p, "value"), vs + " is outside the range of " + t);
                    }
                }
            }
            return t;
        }

        String load(Obj o, Ptr p) {
            Node pn = o.members().get("place");
            if (pn == null) {
                return null;
            }
            Ptr pp = at(p, "place");
            String k = kind(pn, pp, PLACE_KINDS, PLACE_RESERVED, "place");
            if (k == null) {
                return null;
            }
            if (k.equals("elem") || k.equals("field") || k.equals("static")) {
                boolean allowed = p.equals(heapOk);
                if (!allowed) {
                    err("V-HEAP-1", p, "a heap read is the whole value of an assign");
                }
                if (k.equals("static")) { return staticPlace((Obj) pn, pp, allowed); }
                return k.equals("elem") ? elem((Obj) pn, pp, allowed) : fieldPlace((Obj) pn, pp, allowed);
            }
            String name = localName(pn);
            String t = localPlace((Obj) pn, pp);
            if (name != null && t != null && paramNames.contains(name) && isNarrow(t)
                    && !(p.equals(narrowLoadOk) && copyIndex >= 0 && copyIndex < narrowParams.size() && narrowParams.get(copyIndex).equals(name))) {
                err("V-BOOL-1", p, "the parameter \"" + name + "\" of type " + t + " is read only by its copy statement, as the argument of " + ENTRY_CONV.get(t));
            }
            return t;
        }

        /** {@code new} (3.2): V-HEAP-1, V-NEW-2. Returns its type {@code L<class>;}, or null. */
        String newObject(Obj o, Ptr p) {
            run.object(o, p, Set.of("k", "class"), Set.of());
            String cls = run.string(o, "class", p);
            if (!p.equals(heapOk)) {
                err("V-HEAP-1", p, "a new is the whole value of an assign");
            }
            if (cls == null) {
                return null;
            }
            if (!Ir.validClassName(cls)) {
                err("V-NEW-2", at(p, "class"), "\"" + cls + "\" is not a class name (section 2.2)");
                return null;
            }
            named(cls, at(p, "class"), "a new", false);
            ClassInfo info = run.classes.get(cls);
            if (info == null) {
                err("V-NEW-2", at(p, "class"), "the class " + cls + " has no record in classes");
            } else if (!"final".equals(info.kind()) && !"class".equals(info.kind())) {
                err("V-NEW-2", at(p, "class"), "the class " + cls + " is " + info.kind() + ": a new makes an object of a class of kind final or class");
            }
            return classType(cls);
        }

        /** {@code newarray} (3.2): V-HEAP-1, V-NEW-1. */
        String newArray(Obj o, Ptr p) {
            run.object(o, p, Set.of("k", "type", "length"), Set.of());
            String ts = run.string(o, "type", p);
            Node len = o.members().get("length");
            String lt = len == null ? null : expr(len, at(p, "length"));
            boolean allowed = p.equals(heapOk);
            if (!allowed) {
                err("V-HEAP-1", p, "a newarray is the whole value of an assign");
            }
            if (ts != null && !(isArrayType(ts) && dimensions(ts) == 1)) {
                err("V-NEW-1", at(p, "type"), "the type of a newarray is an array type of one dimension, not \"" + ts + "\"");
            }
            if (lt != null && !lt.equals("I")) {
                err("V-NEW-1", at(p, "length"), "the length has type " + lt + ", I is required");
            }
            if (allowed && len != null) {
                guardNewsize(len, at(p, "length"));
            }
            return ts != null && isArrayType(ts) ? ts : null;
        }

        /** {@code multianewarray} (3.2): V-HEAP-1, V-NEW-1. */
        String multiNewArray(Obj o, Ptr p) {
            run.object(o, p, Set.of("k", "type", "lengths"), Set.of());
            String ts = run.string(o, "type", p);
            Arr lengths = run.array(o, "lengths", p);
            boolean allowed = p.equals(heapOk);
            if (!allowed) {
                err("V-HEAP-1", p, "a multianewarray is the whole value of an assign");
            }
            if (lengths != null) {
                Ptr lp = at(p, "lengths");
                for (int i = 0; i < lengths.items().size(); i++) {
                    Node c = lengths.items().get(i);
                    String t = expr(c, at(lp, i));
                    if (t != null && !t.equals("I")) {
                        err("V-NEW-1", at(lp, i), "the count has type " + t + ", I is required");
                    }
                    if (allowed) {
                        guardNewsize(c, at(lp, i));
                    }
                }
                if (ts != null && !(isArrayType(ts) && lengths.items().size() >= 2 && dimensions(ts) == lengths.items().size())) {
                    err("V-NEW-1", at(p, "type"), "the type of a multianewarray has as many dimensions as it has counts (at least two): " + ts + " with " + lengths.items().size());
                }
            }
            return ts != null && isArrayType(ts) ? ts : null;
        }

        // -- the guards: V-DIV-1, V-NN-1, V-IDX-1, V-NEW-1 --

        /** True when {@code s} is a statement of kind {@code k}. */
        private static boolean isKind(Node s, String k) {
            return s instanceof Obj so && so.members().get("k") instanceof Str sk && sk.value().equals(k);
        }

        /**
         * One guard: going back from the statement being checked through its array, the first statement that {@code isCheck}
         * accepts guards it, unless a statement between them writes a local of {@code reads} (stale). Otherwise there is
         * no check in the array.
         */
        private void guard(String rule, Set<String> reads, java.util.function.Predicate<Node> isCheck, Ptr p, String what) {
            for (int j = index - 1; j >= 0; j--) {
                Node s = siblings.get(j);
                if (isCheck.test(s)) {
                    return;
                }
                for (String w : writes(s)) {
                    if (reads.contains(w)) {
                        err(rule, p, what + " is not guarded: statement " + j + " of its array assigns \"" + w + "\", which the check read, after the check");
                        return;
                    }
                }
            }
            err(rule, p, what + " has no earlier check of the same operand in its array");
        }

        /** V-DIV-1 for the division whose divisor expression is {@code right}, in the statement being checked. */
        void guardDivisor(Node right, Ptr p, String op) {
            Set<String> reads = new HashSet<>();
            reads(right, reads);
            guard("V-DIV-1", reads, s -> isKind(s, "check.divisor") && right.equals(((Obj) s).members().get("divisor")), p, op);
        }

        /** V-NN-1 for an {@code alen}, an {@code elem} or a {@code check.index} on the local {@code name}. */
        void guardNonNull(String name, Ptr p) {
            guard("V-NN-1", Set.of(name), s -> isKind(s, "check.nonnull") && name.equals(localName(((Obj) s).members().get("place"))), p, "a use of \"" + name + "\"");
        }

        /** V-IDX-1 for an {@code elem} of {@code array} and {@code idx}. */
        void guardIndex(Node array, Node idx, Ptr p) {
            Set<String> reads = new HashSet<>();
            reads(array, reads);
            reads(idx, reads);
            guard("V-IDX-1", reads, s -> isKind(s, "check.index") && array.equals(((Obj) s).members().get("array")) && idx.equals(((Obj) s).members().get("index")), p, "an element");
        }

        /** V-NEW-1 for the count {@code length} of an allocation. */
        void guardNewsize(Node length, Ptr p) {
            Set<String> reads = new HashSet<>();
            reads(length, reads);
            guard("V-NEW-1", reads, s -> isKind(s, "check.newsize") && length.equals(((Obj) s).members().get("length")), p, "an allocation");
        }

        /** The names of the local places anywhere under {@code root}; iterative, since stray members may nest as deep as a reader allows. */
        void reads(Node root, Set<String> out) {
            List<Node> todo = new ArrayList<>();
            todo.add(root);
            while (!todo.isEmpty()) {
                Node n = todo.remove(todo.size() - 1);
                if (n instanceof Obj o) {
                    String name = localName(o);
                    if (name != null) {
                        out.add(name);
                    }
                    todo.addAll(o.members().values());
                } else if (n instanceof Arr a) {
                    todo.addAll(a.items());
                }
            }
        }

        /** A statement whose {@link #writes} is being computed: what it has so far, and the statements it holds that are still to do. */
        private static final class Writing {
            final Node statement;
            final Set<String> out = new HashSet<>();
            final List<Node> held = new ArrayList<>();
            int next;
            /** the outline it runs (marked open while its body is walked), or null */
            Integer outline;

            Writing(Node statement) {
                this.statement = statement;
            }
        }

        private Writing writing(Node s) {
            Writing w = new Writing(s);
            if (s instanceof Obj o && o.members().get("k") instanceof Str k) {
                switch (k.value()) {
                    case "assign" -> {
                        if (o.members().get("local") instanceof Str l) {
                            w.out.add(l.value());
                        }
                    }
                    case "if" -> {
                        holds(w, o.members().get("then"));
                        holds(w, o.members().get("else"));
                    }
                    case "switch" -> {
                        if (o.members().get("cases") instanceof Arr cs) {
                            for (Node c : cs.items()) {
                                if (c instanceof Obj co) {
                                    holds(w, co.members().get("body"));
                                }
                            }
                        }
                        holds(w, o.members().get("default"));
                    }
                    case "loop", "block" -> holds(w, o.members().get("body"));
                    case "outlined" -> {
                        if (o.members().get("outline") instanceof Int id) {
                            Integer pos = outlineAt.get(id.value().longValue());
                            if (pos != null && outlineBodies.get(pos) != null && writesOpen.add(pos)) {
                                w.outline = pos;
                                holds(w, outlineBodies.get(pos));
                            }
                        }
                    }
                    default -> { }
                }
            }
            return w;
        }

        private static void holds(Writing w, Node array) {
            if (array instanceof Arr a) {
                w.held.addAll(a.items());
            }
        }

        /**
         * The locals a statement assigns, itself or in any statement it holds, the body of an outline it runs included (a
         * cycle of outlines is cut). The walk has a stack of its own, not the Java stack: a chain of outlines may be
         * 65,536 long with up to 32 levels in each (V-SYN-3, V-NEST-1), and an outline is walked in the place of its
         * {@code outlined} statement.
         */
        Set<String> writes(Node s) {
            Set<String> known = writesMemo.get(s);
            if (known != null) {
                return known;
            }
            Deque<Writing> stack = new ArrayDeque<>();
            stack.push(writing(s));
            while (true) {
                Writing w = stack.peek();
                if (w.next < w.held.size()) {
                    Node child = w.held.get(w.next++);
                    Set<String> memo = writesMemo.get(child);
                    if (memo != null) {
                        w.out.addAll(memo);
                    } else {
                        stack.push(writing(child));
                    }
                    continue;
                }
                stack.pop();
                writesMemo.put(w.statement, w.out);
                if (w.outline != null) {
                    writesOpen.remove(w.outline);
                }
                if (stack.isEmpty()) {
                    return w.out;
                }
                stack.peek().out.addAll(w.out);
            }
        }

        void checkLocalOrder() {
            List<String> declared = new ArrayList<>(localNames);
            declared.retainAll(firstAssigned);
            List<String> order = new ArrayList<>(firstAssigned);
            order.retainAll(localNames);
            if (!declared.equals(order)) {
                err("V-LOC-1", at(ptr, "locals"), "locals are not in the order of their first assignment (" + String.join(", ", order) + ")");
            }
        }
    }

    // ---- flow: the rules that follow control (V-USE-2, V-LBL-2, V-BODY-1, V-OUT-1) ----

    /**
     * The second pass over a lifted method (section 4, "Assigned" and "Completions"). It runs the statements of {@code body}
     * in order and an {@code outlined} statement as its outline's body in its place, once. The state is the set of locals
     * assigned on every path to the point, with null for "no path goes on" (the {@code ⊤} of section 4). It reports what
     * the first pass cannot see because it depends on the path: a load of a local that may hold nothing (V-USE-2), a
     * {@code break} or {@code continue} that names nothing in scope (V-LBL-2), a statement after one that cannot complete
     * (V-BODY-1), and an outline that {@code body} does not reach (V-OUT-1).
     */
    private static final class Flow {
        /** A loop or block being run: its label, the sets at the {@code break}s seen so far. */
        private static final class Frame {
            final long id;
            final boolean loop;
            boolean broken;
            Set<String> atBreaks;

            Frame(long id, boolean loop) {
                this.id = id;
                this.loop = loop;
            }
        }

        private final LiftedCheck c;
        private final List<Frame> frames = new ArrayList<>();
        private final Set<Integer> reached = new HashSet<>();

        Flow(LiftedCheck c) {
            this.c = c;
        }

        void run() {
            Arr body = c.m.members().get("body") instanceof Arr a ? a : null;
            if (body == null || body.items().isEmpty()) {
                return;
            }
            Set<String> out = walk(new ArrayWork(body.items(), at(c.ptr, "body"), new HashSet<>(c.paramNames)));
            if (out != null) {
                c.err("V-BODY-1", at(c.ptr, "body"), "the body can complete normally: every path of a method ends with a return");
            }
            for (var e : c.outlineAt.entrySet()) {
                Integer refs = c.outlineRefs.get(e.getKey());
                if (refs != null && refs == 1 && !reached.contains(e.getValue())) {
                    c.err("V-OUT-1", at(at(c.ptr, "outlines"), e.getValue()), "the outline " + e.getKey() + " is not reached from body: its outlined statement is in an outline that is not reached either");
                }
            }
        }

        /** Meet of two sets, null being {@code ⊤}. */
        private static Set<String> meet(Set<String> a, Set<String> b) {
            if (a == null) {
                return b;
            }
            if (b == null) {
                return a;
            }
            Set<String> r = new HashSet<>(a);
            r.retainAll(b);
            return r;
        }

        /**
         * One item of the walk: an array of statements, or a statement that holds arrays. The walk keeps its items on a
         * stack of its own, not on the Java stack, because a chain of outlines may be 65,536 long with up to 32 levels in
         * each (V-SYN-3, V-NEST-1): an outline is run in the place of its {@code outlined} statement, so the depth of the
         * walk is the depth of that chain. The Java stack holds only the nesting of the text, at most 256 levels.
         */
        private abstract class Work {
            /**
             * Goes on with this item: true when it is finished, with its result in {@link #ret}; false when it has put an
             * item on {@link #work} that has to finish first (this item is stepped again then, and {@code ret} is that
             * item's result).
             */
            abstract boolean step();
        }

        private final Deque<Work> work = new ArrayDeque<>();
        /** The state after the item that finished last (null is {@code ⊤}). */
        private Set<String> ret;

        /** The state after {@code first}, with every item that it puts on the stack finished. */
        private Set<String> walk(Work first) {
            work.push(first);
            while (!work.isEmpty()) {
                if (work.peek().step()) {
                    work.pop();
                }
            }
            return ret;
        }

        /** An array of statements, run in order with the state of the one before. */
        private final class ArrayWork extends Work {
            private final List<Node> items;
            private final Ptr p;
            private Set<String> da;
            private Set<String> before;
            private int i;
            /** the statement {@code i} has been started: its result is in {@code ret} when this item is stepped */
            private boolean running;

            ArrayWork(List<Node> items, Ptr p, Set<String> in) {
                this.items = items;
                this.p = p;
                this.da = in;
            }

            @Override
            boolean step() {
                while (true) {
                    if (running) {
                        running = false;
                        da = ret;
                        if (da == null && before != null && i + 1 < items.size()) {
                            c.err("V-BODY-1", at(p, i + 1), "a statement follows one that cannot complete normally");
                        }
                        i++;
                    }
                    if (i == items.size()) {
                        ret = da;
                        return true;
                    }
                    before = da;
                    running = true;
                    if (!begin(items.get(i), at(p, i), da)) {
                        return false;
                    }
                }
            }
        }

        /** The array {@code key} of the statement {@code s}, one level down: started, or its state is {@code da} (no array). True when finished. */
        private boolean beginNested(Obj s, String key, Ptr p, Set<String> da) {
            if (s.members().get(key) instanceof Arr a) {
                work.push(new ArrayWork(a.items(), at(p, key), da));
                return false;
            }
            ret = da;
            return true;
        }

        private boolean done(Set<String> state) {
            ret = state;
            return true;
        }

        /** {@code if}: the {@code then} array, then the {@code else} array, from the state after the {@code cond}; the meet of the two. */
        private final class IfWork extends Work {
            private final Obj s;
            private final Ptr p;
            private final Set<String> da;
            private int phase;
            private Set<String> then;

            IfWork(Obj s, Ptr p, Set<String> da) {
                this.s = s;
                this.p = p;
                this.da = da;
            }

            @Override
            boolean step() {
                while (true) {
                    switch (phase++) {
                        case 0 -> {
                            loads(s.members().get("cond"), at(p, "cond"), da);
                            if (!beginNested(s, "then", p, da)) {
                                return false;
                            }
                        }
                        case 1 -> {
                            then = ret;
                            if (!beginNested(s, "else", p, da)) {
                                return false;
                            }
                        }
                        default -> {
                            return done(meet(then, ret));
                        }
                    }
                }
            }
        }

        /** {@code switch}: each case's body, then the {@code default} array, each from the state after the selector; the meet of them. */
        private final class SwitchWork extends Work {
            private final Obj s;
            private final Ptr p;
            private final Set<String> da;
            private int phase;
            private int next;
            private boolean waiting;
            private Set<String> out;

            SwitchWork(Obj s, Ptr p, Set<String> da) {
                this.s = s;
                this.p = p;
                this.da = da;
            }

            @Override
            boolean step() {
                while (true) {
                    switch (phase) {
                        case 0 -> {
                            loads(s.members().get("selector"), at(p, "selector"), da);
                            phase = 1;
                        }
                        case 1 -> {
                            if (waiting) {
                                waiting = false;
                                out = meet(out, ret);
                            }
                            List<Node> cases = s.members().get("cases") instanceof Arr a ? a.items() : List.of();
                            while (next < cases.size()) {
                                int i = next++;
                                if (cases.get(i) instanceof Obj co && co.members().get("body") instanceof Arr b) {
                                    waiting = true;
                                    work.push(new ArrayWork(b.items(), at(at(at(p, "cases"), i), "body"), da));
                                    return false;
                                }
                            }
                            phase = 2;
                            if (!beginNested(s, "default", p, da)) {
                                return false;
                            }
                        }
                        default -> {
                            return done(meet(out, ret));
                        }
                    }
                }
            }
        }

        /** {@code loop} and {@code block}: the body with the label in scope. */
        private final class LoopWork extends Work {
            private final Obj s;
            private final Ptr p;
            private final Set<String> da;
            private final boolean loop;
            private final Frame f;
            private int phase;

            LoopWork(Obj s, Ptr p, Set<String> da, boolean loop) {
                this.s = s;
                this.p = p;
                this.da = da;
                this.loop = loop;
                this.f = new Frame(s.members().get("id") instanceof Int i ? i.value().longValue() : -1, loop);
            }

            @Override
            boolean step() {
                if (phase++ == 0) {
                    frames.add(f);
                    if (!beginNested(s, "body", p, da)) {
                        return false;
                    }
                }
                Set<String> out = ret;
                frames.remove(frames.size() - 1);
                Set<String> atBreaks = f.broken ? f.atBreaks : null;
                return done(loop ? atBreaks : meet(out, atBreaks));
            }
        }

        /**
         * Starts the statement {@code node}: true when it finished at once (its state is in {@code ret}), false when it
         * put an item on the stack whose result is its own.
         */
        private boolean begin(Node node, Ptr p, Set<String> da) {
            if (!(node instanceof Obj s) || !(s.members().get("k") instanceof Str k)) {
                return done(da);
            }
            switch (k.value()) {
                case "assign" -> {
                    loads(s.members().get("value"), at(p, "value"), da);
                    if (da != null && s.members().get("local") instanceof Str l && c.env.containsKey(l.value())) {
                        Set<String> out = new HashSet<>(da);
                        out.add(l.value());
                        return done(out);
                    }
                    return done(da);
                }
                case "store" -> {
                    loads(s.members().get("place"), at(p, "place"), da);
                    loads(s.members().get("value"), at(p, "value"), da);
                    return done(da);
                }
                case "check.divisor" -> {
                    loads(s.members().get("divisor"), at(p, "divisor"), da);
                    return done(da);
                }
                case "check.nonnull" -> {
                    loads(s.members().get("place"), at(p, "place"), da);
                    return done(da);
                }
                case "check.index" -> {
                    loads(s.members().get("array"), at(p, "array"), da);
                    loads(s.members().get("index"), at(p, "index"), da);
                    return done(da);
                }
                case "check.newsize" -> {
                    loads(s.members().get("length"), at(p, "length"), da);
                    return done(da);
                }
                case "return" -> {
                    loads(s.members().get("value"), at(p, "value"), da);
                    return done(null);
                }
                case "throw" -> {
                    // a throw ends the method like a return: nothing follows it (V-BODY-1) and no path goes on
                    return done(null);
                }
                case "call" -> {
                    loads(s, p, da);
                    return done(da);
                }
                case "if" -> {
                    work.push(new IfWork(s, p, da));
                    return false;
                }
                case "switch" -> {
                    work.push(new SwitchWork(s, p, da));
                    return false;
                }
                case "loop", "block" -> {
                    work.push(new LoopWork(s, p, da, k.value().equals("loop")));
                    return false;
                }
                case "break", "continue" -> {
                    boolean isBreak = k.value().equals("break");
                    Frame found = null;
                    if (s.members().get("target") instanceof Int t) {
                        for (int i = frames.size() - 1; i >= 0 && found == null; i--) {
                            if (frames.get(i).id == t.value().longValue()) {
                                found = frames.get(i);
                            }
                        }
                    }
                    if (found == null) {
                        c.err("V-LBL-2", at(p, "target"), "no loop or block that encloses this " + k.value() + " has this id");
                    } else if (!isBreak && !found.loop) {
                        c.err("V-LBL-2", at(p, "target"), "a continue names a loop, and " + found.id + " is a block");
                    } else if (isBreak) {
                        found.atBreaks = found.broken ? meet(found.atBreaks, da) : da == null ? null : new HashSet<>(da);
                        found.broken = true;
                    }
                    return done(null);
                }
                case "outlined" -> {
                    if (s.members().get("outline") instanceof Int id) {
                        Integer pos = c.outlineAt.get(id.value().longValue());
                        if (pos != null && c.outlineBodies.get(pos) != null && reached.add(pos)) {
                            // the outline's body is the statement: what it leaves is what the statement leaves
                            work.push(new ArrayWork(c.outlineBodies.get(pos).items(), at(at(at(c.ptr, "outlines"), pos), "body"), da));
                            return false;
                        }
                    }
                    return done(da);
                }
                default -> {
                    return done(da);
                }
            }
        }

        /**
         * V-USE-2: every use of a local under {@code root} (a {@code load} of a local, and a local place: the array of an
         * {@code elem}, of an {@code alen}, of a {@code check.index}, the base of a {@code field}, the place of a
         * {@code check.nonnull}) is of a local of
         * {@code da}. Iterative; skips an expression V-SYN-4 refused.
         */
        private void loads(Node root, Ptr p, Set<String> da) {
            if (root == null || da == null || c.tooDeep.contains(root)) {
                return;
            }
            List<Node> nodes = new ArrayList<>();
            List<Ptr> ptrs = new ArrayList<>();
            nodes.add(root);
            ptrs.add(p);
            while (!nodes.isEmpty()) {
                int last = nodes.size() - 1;
                Node n = nodes.remove(last);
                Ptr np = ptrs.remove(last);
                if (!(n instanceof Obj o) || !(o.members().get("k") instanceof Str k)) {
                    continue;
                }
                switch (k.value()) {
                    case "load" -> {
                        if (o.members().get("place") instanceof Obj pl && pl.members().get("k") instanceof Str pk && (pk.value().equals("elem") || pk.value().equals("field"))) {
                            push(nodes, ptrs, o, "place", np);
                        } else if (o.members().get("place") instanceof Obj pl && pl.members().get("k") instanceof Str pk && pk.value().equals("local")) {
                            use(pl, np, da);
                        }
                    }
                    case "local" -> use(o, np, da);
                    case "elem" -> {
                        push(nodes, ptrs, o, "array", np);
                        push(nodes, ptrs, o, "index", np);
                    }
                    case "field" -> push(nodes, ptrs, o, "base", np);
                    case "alen" -> push(nodes, ptrs, o, "array", np);
                    case "unop", "conv", "nullcmp", "test" -> push(nodes, ptrs, o, "arg", np);
                    case "binop", "cmp" -> {
                        push(nodes, ptrs, o, "left", np);
                        push(nodes, ptrs, o, "right", np);
                    }
                    case "newarray" -> push(nodes, ptrs, o, "length", np);
                    case "multianewarray" -> {
                        if (o.members().get("lengths") instanceof Arr a) {
                            for (int i = 0; i < a.items().size(); i++) {
                                nodes.add(a.items().get(i));
                                ptrs.add(at(at(np, "lengths"), i));
                            }
                        }
                    }
                    case "call" -> {
                        if (o.members().get("args") instanceof Arr a) {
                            for (int i = 0; i < a.items().size(); i++) {
                                nodes.add(a.items().get(i));
                                ptrs.add(at(at(np, "args"), i));
                            }
                        }
                    }
                    default -> { }
                }
            }
        }

        /** The use of the local place {@code place} (the pointer {@code np} is that of the node that holds it). */
        private void use(Obj place, Ptr np, Set<String> da) {
            if (place.members().get("name") instanceof Str name
                    && c.env.containsKey(name.value()) && !c.paramNames.contains(name.value()) && !da.contains(name.value())) {
                c.err("V-USE-2", np, "\"" + name.value() + "\" is not assigned on every path that reaches this use");
            }
        }

        private static void push(List<Node> nodes, List<Ptr> ptrs, Obj o, String key, Ptr p) {
            if (o.members().get(key) != null) {
                nodes.add(o.members().get(key));
                ptrs.add(at(p, key));
            }
        }
    }
}
