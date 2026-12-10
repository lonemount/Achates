package review;

import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/**
 * The reviewer's second reading of CF1, CF2 and CF4 (docs/ir-spec.md 2.6; plan/M5-tasks.md on branch M5-T1a, M5-T1-f2), written from
 * JVMS 21 sections 4.1, 4.4, 4.4.7, 4.5, 4.6, 4.7 (Table 4.7-B), 4.7.3 and 4.7.30, not from the product.
 *
 * <ul>
 *   <li>CF1 is read as a grammar of the standard modified UTF-8 (JVMS 4.4.7): an entry is standard exactly when its bytes split into
 *       units {@code 01..7f}; {@code c0 80}; {@code c2..df 80..bf}; {@code e0 a0..bf 80..bf}; {@code e1..ef 80..bf 80..bf}. (The
 *       product decodes as ASM does and encodes again; a grammar is another way to the same set, so a slip in either shows.)
 *   <li>CF2 compares the raw bytes of name and descriptor (with CF1 holding, bytes and strings determine each other).
 *   <li>CF5 (M5-T2-f1's reviewer step before round 1, from ir-spec 2.6 as the branch words it) is a grammar of the seven attributes that
 *       hold element values (JVMS 4.7.16 to 4.7.22), read by name at every location: one structure of the attribute's kind, every length
 *       inside it, nothing after it, the tags of 4.7.16.1 and the target types of 4.7.20.1, and no value deeper than N_J = 1,024, read with
 *       a stack of groups in byte order and no recursion. A length that runs past the attribute is CF5's.
 *   <li>CF6 (the same step) sizes every CONSTANT_Dynamic entry of the pool, named or not, from the one BootstrapMethods attribute of the
 *       class (JVMS 4.4.10, 4.7.23): one such attribute, one structure with its lengths and nothing after it, each entry's method index
 *       below the count, each reference and argument of a method an entry names an index of a pool entry (not 0, below the count, not the
 *       slot after a Long or Double), and each size (1 plus the sizes of the CONSTANT_Dynamic entries among the method's reference and
 *       arguments, as often as they occur) at most N_D = 1,024; an entry that reaches itself has no size. An explicit stack, no recursion.
 *   <li>CF4 is this file's own copy of Table 4.7-B, by the attribute name's raw bytes, at every location of an attributes table:
 *       ClassFile, field_info, method_info, a method's Code, a class's Record components.
 * </ul>
 * The walk is strict as the JVMS's structure is: known tags and their sizes, a long or double takes two indexes, member names,
 * descriptors and attribute names are CONSTANT_Utf8 entries, every length within its enclosing structure, a Code and a Record payload
 * end exactly at their attribute's end, and the file ends after the class's attributes. The first problem in file order is the
 * verdict.
 */
final class Reader2 {
    enum Kind { ACCEPT, CF1, CF2, CF4, CF5, CF6, STRUCT }

    record Verdict(Kind kind, String detail) {
        static final Verdict OK = new Verdict(Kind.ACCEPT, "");
    }

    /** JVMS 21 Table 4.7-B: the attribute's name and the class-file version, major and minor, that first defines it. */
    static final Map<String, int[]> TABLE = new HashMap<>();

    static {
        for (String n : new String[] {"ConstantValue", "Code", "Exceptions", "SourceFile", "LineNumberTable", "LocalVariableTable",
                "InnerClasses", "Synthetic", "Deprecated"}) {
            TABLE.put(n, new int[] {45, 3});
        }
        for (String n : new String[] {"EnclosingMethod", "Signature", "SourceDebugExtension", "LocalVariableTypeTable",
                "RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations", "RuntimeVisibleParameterAnnotations",
                "RuntimeInvisibleParameterAnnotations", "AnnotationDefault"}) {
            TABLE.put(n, new int[] {49, 0});
        }
        TABLE.put("StackMapTable", new int[] {50, 0});
        TABLE.put("BootstrapMethods", new int[] {51, 0});
        for (String n : new String[] {"RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations", "MethodParameters"}) {
            TABLE.put(n, new int[] {52, 0});
        }
        for (String n : new String[] {"Module", "ModulePackages", "ModuleMainClass"}) {
            TABLE.put(n, new int[] {53, 0});
        }
        TABLE.put("NestHost", new int[] {55, 0});
        TABLE.put("NestMembers", new int[] {55, 0});
        TABLE.put("Record", new int[] {60, 0});
        TABLE.put("PermittedSubclasses", new int[] {61, 0});
    }

    /** Thrown inside the walk with the verdict. */
    private static final class Stop extends RuntimeException {
        final Verdict verdict;

        Stop(Kind kind, String detail) {
            super(detail, null, false, false);
            this.verdict = new Verdict(kind, detail);
        }
    }

    private final byte[] b;
    private int major;
    private int minor;
    private byte[][] utf;
    /** CF6: each index's tag (0 at index 0 and at the slot after a Long or Double), the pool's count, the Dynamic entries' method indexes. */
    private int[] tags;
    private int poolCount;
    private int[] dynamicMethod;
    private int bootstrapCount;
    private int bootstrapStart;
    private int bootstrapStop;

    /** CF5: the seven attributes that hold element values (JVMS 4.7.16 to 4.7.22). */
    static final Set<String> ELEMENT_VALUE_ATTRIBUTES = Set.of("RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations",
            "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations", "RuntimeVisibleTypeAnnotations",
            "RuntimeInvisibleTypeAnnotations", "AnnotationDefault");
    static final int N_J = 1024;
    static final int N_D = 1024;

    private Reader2(byte[] b) {
        this.b = b;
    }

    static Verdict read(byte[] bytes) {
        try {
            new Reader2(bytes).walk();
            return Verdict.OK;
        } catch (Stop s) {
            return s.verdict;
        }
    }

    /** CF1 as a grammar (JVMS 4.4.7): every unit of the bytes is one of the standard forms. */
    static boolean standard(byte[] s, int from, int to) {
        int i = from;
        while (i < to) {
            int x = s[i] & 0xff;
            if (x >= 0x01 && x <= 0x7f) {
                i += 1;
            } else if (x == 0xc0) {
                if (i + 1 >= to || (s[i + 1] & 0xff) != 0x80) {
                    return false;
                }
                i += 2;
            } else if (x >= 0xc2 && x <= 0xdf) {
                if (i + 1 >= to || !cont(s[i + 1])) {
                    return false;
                }
                i += 2;
            } else if (x == 0xe0) {
                if (i + 2 >= to || (s[i + 1] & 0xff) < 0xa0 || (s[i + 1] & 0xff) > 0xbf || !cont(s[i + 2])) {
                    return false;
                }
                i += 3;
            } else if (x >= 0xe1 && x <= 0xef) {
                if (i + 2 >= to || !cont(s[i + 1]) || !cont(s[i + 2])) {
                    return false;
                }
                i += 3;
            } else {
                return false; // 00, 80..bf as a lead, c1 (overlong 40..7f), f0..ff
            }
        }
        return true;
    }

    private static boolean cont(byte x) {
        return (x & 0xc0) == 0x80;
    }

    private int at;

    private int u1(int limit) {
        if (at + 1 > limit) {
            throw new Stop(Kind.STRUCT, "cut short at " + at);
        }
        return b[at++] & 0xff;
    }

    private int u2(int limit) {
        return (u1(limit) << 8) | u1(limit);
    }

    private long u4(int limit) {
        return ((long) u2(limit) << 16) | u2(limit);
    }

    private void skip(long n, int limit) {
        if (n < 0 || at + n > limit) {
            throw new Stop(Kind.STRUCT, "cut short at " + at);
        }
        at += (int) n;
    }

    private byte[] name(int index, String what) {
        if (index <= 0 || index >= utf.length || utf[index] == null) {
            throw new Stop(Kind.STRUCT, what + " #" + index + " is not a CONSTANT_Utf8");
        }
        return utf[index];
    }

    private void walk() {
        int end = b.length;
        if (u2(end) != 0xCAFE || u2(end) != 0xBABE) {
            throw new Stop(Kind.STRUCT, "magic");
        }
        minor = u2(end);
        major = u2(end);
        int n = u2(end);
        utf = new byte[Math.max(n, 1)][];
        tags = new int[Math.max(n, 1)];
        dynamicMethod = new int[Math.max(n, 1)];
        Arrays.fill(dynamicMethod, -1);
        poolCount = n;
        for (int i = 1; i < n; i++) {
            int tag = u1(end);
            tags[i] = tag;
            switch (tag) {
                case 1 -> {
                    int len = u2(end);
                    int from = at;
                    skip(len, end);
                    if (!standard(b, from, at)) {
                        throw new Stop(Kind.CF1, "CONSTANT_Utf8 #" + i);
                    }
                    utf[i] = Arrays.copyOfRange(b, from, at);
                }
                case 3, 4 -> skip(4, end);                       // Integer, Float
                case 5, 6 -> {                                   // Long, Double: two indexes (4.4.5)
                    skip(8, end);
                    i++;
                    if (i >= n) {
                        throw new Stop(Kind.STRUCT, "a long or double in the last index");
                    }
                }
                case 7, 8, 16, 19, 20 -> skip(2, end);           // Class, String, MethodType, Module, Package
                case 9, 10, 11, 12, 18 -> skip(4, end);          // the refs, NameAndType, InvokeDynamic
                case 17 -> {                                     // Dynamic (4.4.10): bootstrap_method_attr_index, name_and_type_index
                    dynamicMethod[i] = u2(end);
                    skip(2, end);
                }
                case 15 -> skip(3, end);                         // MethodHandle
                default -> throw new Stop(Kind.STRUCT, "tag " + tag);
            }
        }
        skip(6, end);
        skip(2L * u2(end), end);
        members(end, "field");
        members(end, "method");
        attributes(end, "class");
        if (at != end) {
            throw new Stop(Kind.STRUCT, "bytes after the class's attributes");
        }
        cf6();
    }

    private void members(int end, String kind) {
        int count = u2(end);
        Set<String> seen = new HashSet<>();
        for (int i = 0; i < count; i++) {
            skip(2, end);
            byte[] name = name(u2(end), kind + " name");
            byte[] descriptor = name(u2(end), kind + " descriptor");
            // raw bytes, hex-joined: two members are one when both byte strings are equal (JVMS 4.5, 4.6)
            if (!seen.add(hex(name) + " " + hex(descriptor))) {
                throw new Stop(Kind.CF2, kind + " " + new String(name, StandardCharsets.ISO_8859_1) + " "
                        + new String(descriptor, StandardCharsets.ISO_8859_1) + " twice");
            }
            attributes(end, kind);
        }
    }

    private void attributes(int end, String where) {
        int count = u2(end);
        for (int i = 0; i < count; i++) {
            byte[] raw = name(u2(end), "attribute name");
            long length = u4(end);
            int start = at;
            skip(length, end);
            int stop = at;
            String name = new String(raw, StandardCharsets.ISO_8859_1); // the 30 names are ASCII: a byte-for-byte comparison
            int[] first = TABLE.get(name);
            if (first != null && (major < first[0] || (major == first[0] && minor < first[1]))) {
                throw new Stop(Kind.CF4, name + " in " + where + " at " + major + "." + minor);
            }
            if (where.equals("class") && name.equals("BootstrapMethods")) {
                if (++bootstrapCount == 1) {
                    bootstrapStart = start;
                    bootstrapStop = stop;
                }
            }
            if (ELEMENT_VALUE_ATTRIBUTES.contains(name)) {
                cf5(name + " in " + where, start, stop);
            } else if (where.equals("method") && name.equals("Code")) {
                at = start;
                skip(4, stop);                 // max_stack, max_locals (the layout from 45.3; below it CF4 has stopped)
                skip(u4(stop), stop);          // code
                skip(8L * u2(stop), stop);     // exception_table
                attributes(stop, "Code");
                if (at != stop) {
                    throw new Stop(Kind.STRUCT, "a Code attribute's length");
                }
            } else if (where.equals("class") && name.equals("Record")) {
                at = start;
                int components = u2(stop);
                for (int c = 0; c < components; c++) {
                    skip(4, stop);
                    attributes(stop, "component");
                }
                if (at != stop) {
                    throw new Stop(Kind.STRUCT, "a Record attribute's length");
                }
            }
            at = stop;
        }
    }

    /**
     * CF5 as a grammar of one attribute (JVMS 4.7.16 to 4.7.22; 4.7.16.1 element_value; 4.7.20 type_annotation with 4.7.20.1 target_info
     * and 4.7.20.2 type_path): exactly one structure of the attribute's kind, every length inside it, nothing after it, the tags and the
     * target types of the tables, and no value deeper than N_J. A value of an annotation's pairs, and an AnnotationDefault's value, is at
     * depth 1; a member of an array value, and a value of the pairs of an annotation value, is one deeper than the value that holds it; an
     * empty array or annotation value holds no value. A stack of groups {values left, depth, named} reads the values in byte order with no
     * recursion. A structure cut short inside the attribute is CF5's, not STRUCT.
     */
    private void cf5(String what, int start, int stop) {
        at = start;
        try {
            Deque<int[]> todo = new ArrayDeque<>();
            switch (what.substring(0, what.indexOf(' '))) {
                case "RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations" -> annotations(todo, what, u2(stop), stop);
                case "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations" -> {
                    int parameters = u1(stop);
                    for (int p = 0; p < parameters; p++) {
                        annotations(todo, what, u2(stop), stop);
                    }
                }
                case "RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations" -> {
                    int count = u2(stop);
                    for (int i = 0; i < count; i++) {
                        int target = u1(stop);
                        switch (target) {                                              // Table 4.7.20-A to C, by target_type
                            case 0x00, 0x01, 0x16 -> skip(1, stop);                   // type_parameter_target, formal_parameter_target: u1
                            case 0x10, 0x17, 0x42, 0x43, 0x44, 0x45, 0x46 -> skip(2, stop); // supertype, throws, catch, offset targets: u2
                            case 0x11, 0x12 -> skip(2, stop);                         // type_parameter_bound_target: u1 u1
                            case 0x13, 0x14, 0x15 -> { }                              // empty_target
                            case 0x40, 0x41 -> skip(6L * u2(stop), stop);             // localvar_target: table_length of u2 u2 u2
                            case 0x47, 0x48, 0x49, 0x4a, 0x4b -> skip(3, stop);       // type_argument_target: u2 u1
                            default -> throw new Stop(Kind.CF5, what + ": target_type " + target);
                        }
                        skip(2L * u1(stop), stop);                                     // type_path: path_length pairs of u1
                        annotations(todo, what, 1, stop);
                    }
                }
                case "AnnotationDefault" -> {
                    todo.push(new int[] {1, 1, 0});
                    values(todo, what, stop);
                }
                default -> throw new IllegalStateException(what);
            }
            if (at != stop) {
                throw new Stop(Kind.CF5, what + ": bytes after its structure");
            }
        } catch (Stop s) {
            if (s.verdict.kind() == Kind.STRUCT) {
                throw new Stop(Kind.CF5, what + ": " + s.verdict.detail());
            }
            throw s;
        }
        at = stop;
    }

    /** {@code count} annotations (4.7.16): type_index, then the pairs, each value at depth 1. */
    private void annotations(Deque<int[]> todo, String what, int count, int stop) {
        for (int i = 0; i < count; i++) {
            skip(2, stop);                                  // type_index: the annotation itself is no element_value
            todo.push(new int[] {u2(stop), 1, 1});          // num_element_value_pairs, named
            values(todo, what, stop);
        }
    }

    /** The values of the groups on the stack, in byte order (4.7.16.1). */
    private void values(Deque<int[]> todo, String what, int stop) {
        while (!todo.isEmpty()) {
            int[] g = todo.pop();
            if (g[0] == 0) {
                continue;                                   // an empty array or annotation value holds no value
            }
            if (g[1] > N_J) {
                throw new Stop(Kind.CF5, what + ": an element_value deeper than N_J = " + N_J);
            }
            if (g[0] > 1) {
                todo.push(new int[] {g[0] - 1, g[1], g[2]}); // the rest of this group, after the value and what it holds
            }
            if (g[2] == 1) {
                skip(2, stop);                              // element_name_index
            }
            int tag = u1(stop);
            switch (tag) {
                case 'B', 'C', 'D', 'F', 'I', 'J', 'S', 'Z', 's', 'c' -> skip(2, stop); // const_value_index or class_info_index
                case 'e' -> skip(4, stop);                                              // type_name_index, const_name_index
                case '@' -> {                                                           // annotation_value: type_index, pairs one deeper
                    skip(2, stop);
                    todo.push(new int[] {u2(stop), g[1] + 1, 1});
                }
                case '[' -> todo.push(new int[] {u2(stop), g[1] + 1, 0});               // array_value: num_values, one deeper
                default -> throw new Stop(Kind.CF5, what + ": element_value tag " + tag);
            }
        }
    }

    /**
     * CF6 (JVMS 4.4.10, 4.7.23), after the whole class file: nothing when the pool has no CONSTANT_Dynamic entry. Else the class's
     * attributes hold exactly one BootstrapMethods, it is one structure with its lengths and nothing after it, each entry's
     * bootstrap_method_attr_index is below num_bootstrap_methods, each reference and argument of a method that an entry names (or reaches)
     * is the index of a pool entry, and every entry has a size of at most N_D. Sizes by a depth-first walk on an explicit stack, each method
     * sized once, saturating past N_D; a method open on the stack that is reached again is an entry that reaches itself.
     */
    private void cf6() {
        int entries = 0;
        for (int i = 1; i < poolCount; i++) {
            if (tags[i] == 17) {
                entries++;
            }
        }
        if (entries == 0) {
            return;
        }
        if (bootstrapCount != 1) {
            throw new Stop(Kind.CF6, "a CONSTANT_Dynamic entry and " + bootstrapCount + " BootstrapMethods attributes");
        }
        int[][] methods;
        at = bootstrapStart;
        try {
            int num = u2(bootstrapStop);
            methods = new int[num][];
            for (int m = 0; m < num; m++) {
                int ref = u2(bootstrapStop);
                int args = u2(bootstrapStop);
                int[] refs = new int[args + 1];
                refs[0] = ref;
                for (int a = 1; a <= args; a++) {
                    refs[a] = u2(bootstrapStop);
                }
                methods[m] = refs;
            }
            if (at != bootstrapStop) {
                throw new Stop(Kind.CF6, "bytes after the BootstrapMethods structure");
            }
        } catch (Stop s) {
            if (s.verdict.kind() == Kind.STRUCT) {
                throw new Stop(Kind.CF6, "BootstrapMethods: " + s.verdict.detail());
            }
            throw s;
        }
        for (int i = 1; i < poolCount; i++) {
            if (tags[i] == 17 && dynamicMethod[i] >= methods.length) {
                throw new Stop(Kind.CF6, "CONSTANT_Dynamic #" + i + " names bootstrap method " + dynamicMethod[i] + " of " + methods.length);
            }
        }
        int[] size = new int[methods.length];
        int[] state = new int[methods.length];                 // 0 new, 1 open on the stack, 2 sized
        for (int i = 1; i < poolCount; i++) {
            if (tags[i] != 17 || state[dynamicMethod[i]] == 2) {
                continue;
            }
            Deque<int[]> stack = new ArrayDeque<>();            // {method, next position in refs, size so far}
            stack.push(new int[] {dynamicMethod[i], 0, 1});
            state[dynamicMethod[i]] = 1;
            while (!stack.isEmpty()) {
                int[] f = stack.peek();
                int[] refs = methods[f[0]];
                if (f[1] == refs.length) {
                    size[f[0]] = f[2];
                    state[f[0]] = 2;
                    stack.pop();
                    if (!stack.isEmpty()) {
                        int[] parent = stack.peek();
                        parent[2] = Math.min(N_D + 1, parent[2] + f[2]);
                    }
                    continue;
                }
                int r = refs[f[1]++];
                if (r <= 0 || r >= poolCount || tags[r] == 0) {
                    throw new Stop(Kind.CF6, "bootstrap method " + f[0] + " refers to #" + r + ", no entry of the constant pool");
                }
                if (tags[r] != 17) {
                    continue;
                }
                int m = dynamicMethod[r];
                if (state[m] == 1) {
                    throw new Stop(Kind.CF6, "CONSTANT_Dynamic #" + r + " reaches itself through the bootstrap method table");
                }
                if (state[m] == 2) {
                    f[2] = Math.min(N_D + 1, f[2] + size[m]);
                    continue;
                }
                state[m] = 1;
                stack.push(new int[] {m, 0, 1});
            }
        }
        for (int i = 1; i < poolCount; i++) {
            if (tags[i] == 17 && size[dynamicMethod[i]] > N_D) {
                throw new Stop(Kind.CF6, "CONSTANT_Dynamic #" + i + " has a size over N_D = " + N_D);
            }
        }
    }

    private static String hex(byte[] x) {
        StringBuilder s = new StringBuilder();
        for (byte y : x) {
            s.append(String.format("%02x", y & 0xff));
        }
        return s.toString();
    }
}
