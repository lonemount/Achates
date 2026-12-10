package achates.lift;

import java.io.ByteArrayOutputStream;
import java.util.Arrays;
import java.util.ArrayDeque;
import java.util.Deque;
import java.util.HashSet;
import java.util.Set;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;

/**
 * The one entrance to ASM's class-file reader (docs/ir-spec.md 2.6, CF1–CF6). Check the bytes before ASM can
 * use a decoded name or attribute. These checks do not replace the JVM's format checks or verifier (L12).
 */
final class ClassFiles {
    private ClassFiles() {}

    static final int ANNOTATION_DEPTH = 1_024;
    static final int DYNAMIC_SIZE = 1_024;

    /** CF5 and CF6 stop the run even for a lazily read image class (J2 (b)); CF1, CF2 and CF4 there give no answer. */
    static boolean runStop(LiftFailure failure) { return failure.getCause() instanceof Stop; }

    static ClassReader reader(String what, byte[] bytes) throws LiftFailure {
        try {
            new Checks(bytes).check();
            return new ClassReader(bytes);
        } catch (Malformed e) {
            throw new LiftFailure(what, "the class file cannot be read: " + e.getMessage(), e);
        } catch (RuntimeException e) {
            throw LiftFailure.internal(what, "the class file cannot be read: " + e.getMessage(), e);
        }
    }

    static ClassNode parse(String what, byte[] bytes) throws LiftFailure {
        ClassReader reader = reader(what, bytes);
        try {
            ClassNode node = new ClassNode();
            reader.accept(node, ClassReader.EXPAND_FRAMES);
            return node;
        } catch (RuntimeException e) {
            throw LiftFailure.internal(what, "the class file cannot be read: " + e.getMessage(), e);
        }
    }

    private enum Location { CLASS, FIELD, METHOD, CODE, COMPONENT }
    private record Member(String name, String descriptor) {}

    private static final class Checks {
        private final byte[] bytes;
        private String[] utf;
        private int major;
        private int minor;
        /** CF6: each index's tag, 0 at index 0 and at the index after a CONSTANT_Long or CONSTANT_Double. */
        private byte[] tags;
        /** CF6: each CONSTANT_Dynamic entry's index and its bootstrap_method_attr_index, in pairs. */
        private int[] dynamic = new int[0];
        private int dynamics;
        /** CF6: the class's BootstrapMethods attributes, and the payload of the first. */
        private int bootstrapAttributes;
        private Cursor bootstrapMethods;

        Checks(byte[] bytes) {
            this.bytes = bytes;
        }

        void check() {
            Cursor c = new Cursor(bytes, 0, bytes.length);
            if (c.u4() != 0xcafebabeL) {
                throw malformed("bad magic");
            }
            minor = c.u2();
            major = c.u2();
            utf = new String[c.u2()];
            tags = new byte[utf.length];
            for (int i = 1; i < utf.length; i++) {
                int tag = c.u1();
                tags[i] = (byte) tag;
                switch (tag) {
                    case 1 -> utf[i] = standardUtf(c, i);
                    case 17 -> {
                        if (2 * dynamics == dynamic.length) { dynamic = Arrays.copyOf(dynamic, Math.max(8, 2 * dynamic.length)); }
                        dynamic[2 * dynamics] = i;
                        dynamic[2 * dynamics++ + 1] = c.u2(); // bootstrap_method_attr_index
                        c.skip(2); // name_and_type_index
                    }
                    case 3, 4, 9, 10, 11, 12, 18 -> c.skip(4);
                    case 5, 6 -> {
                        c.skip(8);
                        if (++i >= utf.length) {
                            throw malformed("long/double at the last constant-pool index");
                        }
                    }
                    case 7, 8, 16, 19, 20 -> c.skip(2);
                    case 15 -> c.skip(3);
                    default -> throw malformed("unknown constant-pool tag " + tag);
                }
            }
            c.skip(6); // access_flags, this_class, super_class
            c.skip(2L * c.u2()); // interfaces
            members(c, Location.FIELD);
            members(c, Location.METHOD);
            attributes(c, Location.CLASS);
            c.end();
            if (dynamics > 0) {
                dynamicConstants();
            }
        }

        /** ASM 9.10.1 ClassReader.readUtf's decoding, bounded by this entry, then JVMS 4.4.7's encoding. */
        private String standardUtf(Cursor c, int index) {
            int length = c.u2();
            Cursor payload = c.slice(length);
            int start = payload.at;
            char[] chars = new char[length];
            int count = 0;
            while (payload.at < payload.limit) {
                int b = bytes[payload.at] & 0xff;
                int width = (b & 0x80) == 0 ? 1 : (b & 0xe0) == 0xc0 ? 2 : 3;
                if (width > payload.limit - payload.at) {
                    break; // The re-encoding comparison below rejects this incomplete entry by CF1.
                }
                payload.u1();
                chars[count++] = (char) ((b & 0x80) == 0 ? b & 0x7f
                        : (b & 0xe0) == 0xc0 ? ((b & 0x1f) << 6) + (payload.u1() & 0x3f)
                        : ((b & 0x0f) << 12) + ((payload.u1() & 0x3f) << 6) + (payload.u1() & 0x3f));
            }
            ByteArrayOutputStream encoded = new ByteArrayOutputStream(length);
            for (int i = 0; i < count; i++) {
                char ch = chars[i];
                if (ch >= 1 && ch <= 0x7f) {
                    encoded.write(ch);
                } else if (ch <= 0x7ff) {
                    encoded.write(0xc0 | (ch >> 6));
                    encoded.write(0x80 | (ch & 0x3f));
                } else {
                    encoded.write(0xe0 | (ch >> 12));
                    encoded.write(0x80 | ((ch >> 6) & 0x3f));
                    encoded.write(0x80 | (ch & 0x3f));
                }
            }
            byte[] standard = encoded.toByteArray();
            if (!Arrays.equals(bytes, start, payload.limit, standard, 0, standard.length)) {
                throw malformed("CF1: CONSTANT_Utf8 #" + index + " is not standard modified UTF-8");
            }
            return new String(chars, 0, count);
        }

        private String string(int index) {
            if (index == 0 || index >= utf.length || utf[index] == null) {
                throw malformed("expected CONSTANT_Utf8 at index " + index);
            }
            return utf[index];
        }

        private void members(Cursor c, Location location) {
            int count = c.u2();
            Set<Member> seen = new HashSet<>();
            for (int i = 0; i < count; i++) {
                c.skip(2); // access_flags: uniqueness includes both static and instance members
                Member member = new Member(string(c.u2()), string(c.u2()));
                if (!seen.add(member)) {
                    throw malformed("CF2: duplicate " + (location == Location.FIELD ? "field " : "method ")
                            + member.name() + ":" + member.descriptor());
                }
                attributes(c, location);
            }
        }

        private void attributes(Cursor c, Location location) {
            int count = c.u2();
            for (int i = 0; i < count; i++) {
                String name = string(c.u2());
                Cursor body = c.slice(c.u4());
                if (location == Location.CLASS && name.equals("BootstrapMethods") && bootstrapAttributes++ == 0) {
                    bootstrapMethods = body.stopping("CF6"); // read by CF6 alone, after the whole class file
                }
                int first = firstMajor(name);
                int firstMinor = first == 45 ? 3 : 0;
                if (first != 0 && (major < first || (major == first && minor < firstMinor))) {
                    throw malformed("CF4: attribute " + name + " in " + location + " at " + major + "." + minor
                            + " predates " + first + "." + firstMinor);
                }
                // Only these two attribute payloads contain attributes tables. At other locations the payload is
                // uninterpreted: the version check still applies by name, even where neither reader uses it.
                if (location == Location.METHOD && name.equals("Code")) {
                    body.skip(4); // max_stack, max_locals
                    body.skip(body.u4()); // code_length, code
                    body.skip(8L * body.u2()); // exception_table
                    attributes(body, Location.CODE);
                    body.end();
                } else if (location == Location.CLASS && name.equals("Record")) {
                    int components = body.u2();
                    for (int j = 0; j < components; j++) {
                        body.skip(4); // name_index, descriptor_index
                        attributes(body, Location.COMPONENT);
                    }
                    body.end();
                } else {
                    Cursor payload = body.stopping("CF5"); // any failure in an element value's attribute is CF5's
                    if (annotationAttribute(name, payload)) {
                        payload.end();
                    }
                }
            }
        }

        /** JVMS 4.7.16–4.7.22: every payload containing element_value, before ASM can recurse into it. */
        private boolean annotationAttribute(String name, Cursor c) {
            switch (name) {
                case "RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations" -> annotations(c, c.u2());
                case "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations" -> {
                    int parameters = c.u1();
                    for (int p = 0; p < parameters; p++) { annotations(c, c.u2()); }
                }
                case "RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations" -> {
                    int count = c.u2();
                    for (int i = 0; i < count; i++) {
                        int target = c.u1();
                        switch (target) {
                            case 0x00, 0x01, 0x16 -> c.skip(1);
                            case 0x10, 0x11, 0x12, 0x17, 0x42, 0x43, 0x44, 0x45, 0x46 -> c.skip(2);
                            case 0x13, 0x14, 0x15 -> { }
                            case 0x40, 0x41 -> c.skip(6L * c.u2());
                            case 0x47, 0x48, 0x49, 0x4a, 0x4b -> c.skip(3);
                            default -> throw c.fail("unknown type annotation target " + target);
                        }
                        c.skip(2L * c.u1()); // type_path
                        annotations(c, 1);
                    }
                }
                case "AnnotationDefault" -> values(c, 1, false);
                default -> { return false; }
            }
            return true;
        }

        private void annotations(Cursor c, int count) {
            for (int i = 0; i < count; i++) {
                c.skip(2); // type_index; this annotation is not itself an element_value
                values(c, c.u2(), true);
            }
        }

        /** One group per nesting level, rather than one work item per array entry or annotation pair. */
        private record Values(int count, int depth, boolean named) {}

        private void values(Cursor c, int count, boolean named) {
            Deque<Values> todo = new ArrayDeque<>();
            todo.push(new Values(count, 1, named));
            while (!todo.isEmpty()) {
                Values group = todo.pop();
                if (group.count() == 0) { continue; }
                if (group.depth() > ANNOTATION_DEPTH) {
                    throw c.fail("element_value nesting exceeds N_J = " + ANNOTATION_DEPTH);
                }
                if (group.count() > 1) { todo.push(new Values(group.count() - 1, group.depth(), group.named())); }
                if (group.named()) { c.skip(2); } // element_name_index
                int tag = c.u1();
                switch (tag) {
                    case 'B', 'C', 'D', 'F', 'I', 'J', 'S', 'Z', 's', 'c' -> c.skip(2);
                    case 'e' -> c.skip(4);
                    case '@' -> {
                        c.skip(2); // nested annotation's type_index
                        todo.push(new Values(c.u2(), group.depth() + 1, true));
                    }
                    case '[' -> todo.push(new Values(c.u2(), group.depth() + 1, false));
                    default -> throw c.fail("unknown element_value tag " + tag);
                }
            }
        }

        /**
         * CF6 (JVMS 4.4.10, 4.7.23): the size of every CONSTANT_Dynamic entry, named or not, with a work list. An entry's size is
         * its bootstrap method's: 1, plus the size of each CONSTANT_Dynamic among the method's bootstrap_method_ref and arguments,
         * as often as it occurs. Each method is sized once and saturates past N_D, so the work is linear in the pool and the table.
         */
        private void dynamicConstants() {
            Cursor table = bootstrapMethods;
            if (bootstrapAttributes != 1) {
                throw new Stop("CF6: the class has " + bootstrapAttributes + " BootstrapMethods attributes, and a CONSTANT_Dynamic entry");
            }
            int methods = table.u2();
            int[] first = new int[methods + 1]; // method j's references are refs[first[j]] to refs[first[j + 1] - 1]
            int[] refs = new int[0];
            int n = 0;
            for (int j = 0; j < methods; j++) {
                first[j] = n;
                int ref = table.u2();
                int arguments = table.u2();
                if (n + 1 + arguments > refs.length) { refs = Arrays.copyOf(refs, Math.max(2 * refs.length, n + 1 + arguments)); }
                refs[n++] = ref;
                for (int a = 0; a < arguments; a++) { refs[n++] = table.u2(); }
            }
            first[methods] = n;
            table.end();
            boolean[] named = new boolean[methods];
            for (int d = 0; d < dynamics; d++) {
                int method = dynamic[2 * d + 1];
                if (method >= methods) {
                    throw new Stop("CF6: CONSTANT_Dynamic #" + dynamic[2 * d] + " names bootstrap method " + method + " of " + methods);
                }
                if (!named[method]) {
                    named[method] = true;
                    for (int r = first[method]; r < first[method + 1]; r++) {
                        if (refs[r] == 0 || refs[r] >= tags.length || tags[refs[r]] == 0) {
                            throw new Stop("CF6: bootstrap method " + method + " refers to " + refs[r] + ", no entry of the constant pool");
                        }
                    }
                }
            }
            int[] bootstrapOf = new int[tags.length];
            for (int d = 0; d < dynamics; d++) { bootstrapOf[dynamic[2 * d]] = dynamic[2 * d + 1]; }
            // size[j]: 0 not yet reached, -1 on the walk's stack, else method j's size, at most N_D + 1.
            int[] size = new int[methods];
            int[] next = new int[methods];
            int[] stack = new int[methods];
            for (int d = 0; d < dynamics; d++) {
                int root = dynamic[2 * d + 1];
                if (size[root] != 0) { continue; }
                int depth = 0;
                stack[depth++] = root;
                size[root] = -1;
                next[root] = first[root];
                while (depth > 0) {
                    int j = stack[depth - 1];
                    if (next[j] == first[j + 1]) {
                        depth--;
                        int total = 1;
                        for (int r = first[j]; r < first[j + 1]; r++) {
                            if (tags[refs[r]] == 17) { total = Math.min(DYNAMIC_SIZE + 1, total + size[bootstrapOf[refs[r]]]); }
                        }
                        size[j] = total;
                        continue;
                    }
                    int ref = refs[next[j]++];
                    if (tags[ref] != 17) { continue; }
                    int k = bootstrapOf[ref];
                    if (size[k] == -1) {
                        throw new Stop("CF6: CONSTANT_Dynamic #" + ref + " reaches itself through the bootstrap method table");
                    }
                    if (size[k] == 0) {
                        size[k] = -1;
                        next[k] = first[k];
                        stack[depth++] = k;
                    }
                }
                if (size[root] > DYNAMIC_SIZE) {
                    throw new Stop("CF6: CONSTANT_Dynamic #" + dynamic[2 * d] + " has a size over N_D = " + DYNAMIC_SIZE);
                }
            }
        }
    }

    /** JVMS 21 Table 4.7-B, all 30 predefined attributes. Unknown attributes carry no version restriction. */
    private static int firstMajor(String name) {
        return switch (name) {
            case "ConstantValue", "Code", "Exceptions", "SourceFile", "LineNumberTable", "LocalVariableTable",
                    "InnerClasses", "Synthetic", "Deprecated" -> 45;
            case "EnclosingMethod", "Signature", "SourceDebugExtension", "LocalVariableTypeTable",
                    "RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations", "RuntimeVisibleParameterAnnotations",
                    "RuntimeInvisibleParameterAnnotations", "AnnotationDefault" -> 49;
            case "StackMapTable" -> 50;
            case "BootstrapMethods" -> 51;
            case "RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations", "MethodParameters" -> 52;
            case "Module", "ModulePackages", "ModuleMainClass" -> 53;
            case "NestHost", "NestMembers" -> 55;
            case "Record" -> 60;
            case "PermittedSubclasses" -> 61;
            default -> 0;
        };
    }

    /**
     * A bounded view: every length is unsigned, and arithmetic is checked before advancing the offset. A view that a check
     * of CF5 or CF6 reads fails with a {@link Stop}, and so does each view of it.
     */
    private static final class Cursor {
        private final byte[] bytes;
        private int at;
        private final int limit;
        private final String stop;

        Cursor(byte[] bytes, int start, int limit) {
            this(bytes, start, limit, null);
        }

        private Cursor(byte[] bytes, int start, int limit, String stop) {
            this.bytes = bytes;
            this.at = start;
            this.limit = limit;
            this.stop = stop;
        }

        /** The same bytes, read for the rule {@code rule}: a failure in them breaks it. */
        Cursor stopping(String rule) {
            return new Cursor(bytes, at, limit, rule);
        }

        Malformed fail(String message) {
            return stop == null ? new Malformed(message) : new Stop(stop + ": " + message);
        }

        void skip(long length) {
            if (length < 0 || length > limit - at) {
                throw fail("a structure is cut short or its lengths are inconsistent");
            }
            at += (int) length;
        }

        int u1() {
            int start = at;
            skip(1);
            return bytes[start] & 0xff;
        }

        int u2() {
            return (u1() << 8) | u1();
        }

        long u4() {
            return ((long) u2() << 16) | u2();
        }

        Cursor slice(long length) {
            int start = at;
            skip(length);
            return new Cursor(bytes, start, at, stop);
        }

        void end() {
            if (at != limit) {
                throw fail("unexpected bytes after a structure");
            }
        }
    }

    private static class Malformed extends IllegalArgumentException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        Malformed(String message) { super(message); }
    }

    /** A class file that breaks CF5 or CF6: it cannot be parsed, and the run stops, for a class of the JDK's image too. */
    private static final class Stop extends Malformed {
        @java.io.Serial private static final long serialVersionUID = 1L;
        Stop(String message) { super(message); }
    }

    private static Malformed malformed(String message) {
        return new Malformed(message);
    }
}
