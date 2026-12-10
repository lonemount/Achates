package review;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * M6-G3 step 0, round 2: a copy of review/M5-T1-f2's tools/Raw.java with rawCls and string added. A class file written byte by byte from JVMS 21 section 4 (not by ASM's writer): a constant pool that the caller fills, then the
 * class's fields, methods and attributes, each attribute a name index and a payload. A name or a string can be any bytes ({@link #rawUtf}),
 * so the reviewer can write what no compiler and no ASM writer writes: an overlong form, a member twice, a predefined attribute at any
 * version and in any table.
 */
final class Raw2 {
    /** An attribute: the constant-pool index of its name and its payload (attribute_length is the payload's length). */
    record Attr(int name, byte[] payload) {}

    /** A field_info or a method_info. */
    record Member(int access, int name, int descriptor, List<Attr> attributes) {}

    private final ByteArrayOutputStream pool = new ByteArrayOutputStream();
    private int count = 1;
    private final Map<String, Integer> utfs = new LinkedHashMap<>();
    private final Map<String, Integer> classes = new LinkedHashMap<>();
    final List<Member> fields = new ArrayList<>();
    final List<Member> methods = new ArrayList<>();
    final List<Attr> attributes = new ArrayList<>();

    /** The standard encoding of {@code s} (JVMS 4.4.7), once per string. */
    int utf(String s) {
        Integer have = utfs.get(s);
        if (have != null) {
            return have;
        }
        int i = rawUtf(standard(s));
        utfs.put(s, i);
        return i;
    }

    /** A CONSTANT_Utf8 entry with exactly these bytes, never shared. */
    int rawUtf(byte[] bytes) {
        pool.write(1);
        u2(pool, bytes.length);
        pool.writeBytes(bytes);
        return count++;
    }

    int cls(String internalName) {
        Integer have = classes.get(internalName);
        if (have != null) {
            return have;
        }
        int name = utf(internalName);
        pool.write(7);
        u2(pool, name);
        classes.put(internalName, count);
        return count++;
    }

    /** A CONSTANT_Class whose name is a CONSTANT_Utf8 entry of exactly these bytes. */
    int rawCls(byte[] name) {
        int n = rawUtf(name);
        pool.write(7);
        u2(pool, n);
        return count++;
    }

    /** A CONSTANT_String naming the CONSTANT_Utf8 entry {@code utf}. */
    int string(int utf) {
        pool.write(8);
        u2(pool, utf);
        return count++;
    }

    /** Builds with {@code self} as this_class (an index the caller made, e.g. by rawCls). */
    byte[] buildSelf(int major, int minor, int access, int self, String superName) {
        int sup = superName == null ? 0 : cls(superName);
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        u4(b, 0xCAFEBABE);
        u2(b, minor);
        u2(b, major);
        u2(b, count);
        b.writeBytes(pool.toByteArray());
        u2(b, access);
        u2(b, self);
        u2(b, sup);
        u2(b, 0);
        for (List<Member> ms : List.of(fields, methods)) {
            u2(b, ms.size());
            for (Member m : ms) {
                u2(b, m.access());
                u2(b, m.name());
                u2(b, m.descriptor());
                attributes(b, m.attributes());
            }
        }
        attributes(b, attributes);
        return b.toByteArray();
    }

    int integer(int v) {
        pool.write(3);
        u4(pool, v);
        return count++;
    }

    int module(String name) {
        int n = utf(name);
        pool.write(19);
        u2(pool, n);
        return count++;
    }

    int nameAndType(String name, String descriptor) {
        int n = utf(name);
        int d = utf(descriptor);
        pool.write(12);
        u2(pool, n);
        u2(pool, d);
        return count++;
    }

    int methodRef(String owner, String name, String descriptor) {
        int c = cls(owner);
        int nt = nameAndType(name, descriptor);
        pool.write(10);
        u2(pool, c);
        u2(pool, nt);
        return count++;
    }

    Attr attr(String name, byte[] payload) {
        return new Attr(utf(name), payload);
    }

    /** A Code attribute's payload (JVMS 4.7.3, the layout from 45.3): no exception table, the given attributes. */
    static byte[] code(int maxStack, int maxLocals, byte[] code, List<Attr> attributes) {
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        u2(b, maxStack);
        u2(b, maxLocals);
        u4(b, code.length);
        b.writeBytes(code);
        u2(b, 0);
        attributes(b, attributes);
        return b.toByteArray();
    }

    /** The class file, at {@code major.minor}, {@code this_class} and {@code super_class} named (super null: index 0). */
    byte[] build(int major, int minor, int access, String thisName, String superName, String... interfaces) {
        int self = cls(thisName);
        int sup = superName == null ? 0 : cls(superName);
        int[] itfs = new int[interfaces.length];
        for (int i = 0; i < itfs.length; i++) {
            itfs[i] = cls(interfaces[i]);
        }
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        u4(b, 0xCAFEBABE);
        u2(b, minor);
        u2(b, major);
        u2(b, count);
        b.writeBytes(pool.toByteArray());
        u2(b, access);
        u2(b, self);
        u2(b, sup);
        u2(b, itfs.length);
        for (int i : itfs) {
            u2(b, i);
        }
        for (List<Member> ms : List.of(fields, methods)) {
            u2(b, ms.size());
            for (Member m : ms) {
                u2(b, m.access());
                u2(b, m.name());
                u2(b, m.descriptor());
                attributes(b, m.attributes());
            }
        }
        attributes(b, attributes);
        return b.toByteArray();
    }

    static void attributes(ByteArrayOutputStream b, List<Attr> attributes) {
        u2(b, attributes.size());
        for (Attr a : attributes) {
            u2(b, a.name());
            u4(b, a.payload().length);
            b.writeBytes(a.payload());
        }
    }

    /** JVMS 4.4.7's encoding of a string, by java.io's writer of modified UTF-8 (one encoder that is neither ASM's nor the product's). */
    static byte[] standard(String s) {
        try {
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            new DataOutputStream(b).writeUTF(s);
            byte[] all = b.toByteArray();
            return java.util.Arrays.copyOfRange(all, 2, all.length);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    static byte[] bytes(int... values) {
        byte[] b = new byte[values.length];
        for (int i = 0; i < b.length; i++) {
            b[i] = (byte) values[i];
        }
        return b;
    }

    static void u2(ByteArrayOutputStream b, int v) {
        b.write(v >>> 8);
        b.write(v);
    }

    static void u4(ByteArrayOutputStream b, int v) {
        u2(b, v >>> 16);
        u2(b, v & 0xFFFF);
    }

    static byte[] u2s(int... values) {
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        for (int v : values) {
            u2(b, v);
        }
        return b.toByteArray();
    }
}
