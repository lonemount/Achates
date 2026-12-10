package achates.lift;

import java.io.ByteArrayOutputStream;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;

/**
 * The one entrance to ASM's class-file reader (docs/ir-spec.md 2.6, CF1–CF4). Check the bytes before ASM can
 * use a decoded name or attribute. These checks do not replace the JVM's format checks or verifier (L12).
 */
final class ClassFiles {
    private ClassFiles() {}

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
            for (int i = 1; i < utf.length; i++) {
                int tag = c.u1();
                switch (tag) {
                    case 1 -> utf[i] = standardUtf(c, i);
                    case 3, 4, 9, 10, 11, 12, 17, 18 -> c.skip(4);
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
        }

        /** ASM 9.10.1 ClassReader.readUtf's decoding, bounded by this entry, then JVMS 4.4.7's encoding. */
        private String standardUtf(Cursor c, int index) {
            int length = c.u2();
            Cursor payload = c.slice(length);
            int start = payload.at;
            char[] chars = new char[length];
            int count = 0;
            while (payload.at < payload.limit) {
                // M6-G3 step 0, round 2 (reviewer's plant of UD1, from docs/notes/m6-g3.md alone): stop before a character whose
                // bytes, by ASM 9.10.1's rule (0xxxxxxx one, 110xxxxx two, any other three), run past the entry's end.
                int lead = bytes[payload.at] & 0xff;
                if (((lead & 0x80) == 0 ? 1 : (lead & 0xe0) == 0xc0 ? 2 : 3) > payload.limit - payload.at) {
                    break;
                }
                int b = payload.u1();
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

    /** A bounded view: every length is unsigned, and arithmetic is checked before advancing the offset. */
    private static final class Cursor {
        private final byte[] bytes;
        private int at;
        private final int limit;

        Cursor(byte[] bytes, int start, int limit) {
            this.bytes = bytes;
            this.at = start;
            this.limit = limit;
        }

        void skip(long length) {
            if (length < 0 || length > limit - at) {
                throw malformed("a structure is cut short or its lengths are inconsistent");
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
            return new Cursor(bytes, start, at);
        }

        void end() {
            if (at != limit) {
                throw malformed("unexpected bytes after a structure");
            }
        }
    }

    private static final class Malformed extends IllegalArgumentException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        Malformed(String message) { super(message); }
    }

    private static Malformed malformed(String message) {
        return new Malformed(message);
    }
}
