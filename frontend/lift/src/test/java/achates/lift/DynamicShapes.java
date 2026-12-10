package achates.lift;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Class files with CONSTANT_Dynamic entries, written by hand so that an entry can name itself (JVMS 4.4.10), for CF6's tests
 * (docs/ir-spec.md 2.6; after the architect's GapProbe, docs/notes/m5-t2-f1-gap/). The class is {@code p.G} with one method
 * {@code public static f}, whose code a shape gives. Every shape names its dynamic constants through the one class-level
 * BootstrapMethods attribute unless a field below says otherwise.
 */
final class DynamicShapes {
    private final ByteArrayOutputStream poolBytes = new ByteArrayOutputStream();
    private final DataOutputStream pool = new DataOutputStream(poolBytes);
    private int count = 1;
    private final Map<String, Integer> utf = new HashMap<>();
    final List<int[]> bootstraps = new ArrayList<>();

    final String name;
    int version = 65;
    String descriptor = "()I";
    byte[] code = {0x03, (byte) 0xac}; // iconst_0, ireturn
    /** A static final field's ConstantValue, a class annotation's value (with its tag) and a type annotation in f's Code. */
    int fieldConstant;
    int annotationConstant;
    char annotationTag = 'I';
    int codeAnnotationConstant;
    /** The BootstrapMethods attributes: how many in the class's table, whether f holds one, and how the class's first is cut. */
    int classTables = 1;
    boolean methodTable;
    int extraBytes;
    int cutBytes;

    DynamicShapes(String name) {
        this.name = name;
    }

    int utf8(String s) {
        Integer known = utf.get(s);
        if (known != null) { return known; }
        try { pool.writeByte(1); pool.writeUTF(s); } catch (IOException e) { throw new UncheckedIOException(e); }
        utf.put(s, count);
        return count++;
    }

    int entry(int tag, int a, int b) {
        try { pool.writeByte(tag); pool.writeShort(a); pool.writeShort(b); } catch (IOException e) { throw new UncheckedIOException(e); }
        return count++;
    }

    int cls(String internal) {
        int u = utf8(internal);
        try { pool.writeByte(7); pool.writeShort(u); } catch (IOException e) { throw new UncheckedIOException(e); }
        return count++;
    }

    int integer(int v) {
        try { pool.writeByte(3); pool.writeInt(v); } catch (IOException e) { throw new UncheckedIOException(e); }
        return count++;
    }

    /** A CONSTANT_Long: two indices; the second is no entry. */
    int longConstant(long v) {
        try { pool.writeByte(5); pool.writeLong(v); } catch (IOException e) { throw new UncheckedIOException(e); }
        int at = count;
        count += 2;
        return at;
    }

    /** {@code ConstantBootstraps.explicitCast}, REF_invokeStatic: a bootstrap method the pinned JVM can run. */
    int handle() {
        int owner = cls("java/lang/invoke/ConstantBootstraps");
        int nat = entry(12, utf8("explicitCast"),
                utf8("(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;"));
        int ref = entry(10, owner, nat);
        try { pool.writeByte(15); pool.writeByte(6); pool.writeShort(ref); } catch (IOException e) { throw new UncheckedIOException(e); }
        return count++;
    }

    /** A reference that the table writes as the pool's final constant_pool_count. */
    static final int POOL_COUNT = -1;

    /** A bootstrap method: its ref, then its arguments ({@link #POOL_COUNT} allowed). Its index is its place in the table. */
    int bootstrap(int... refAndArguments) {
        bootstraps.add(refAndArguments);
        return bootstraps.size() - 1;
    }

    /** The index the next entry will take. */
    int next() {
        return count;
    }

    static byte[] ldcW(int index, int ret) {
        return new byte[] {0x13, (byte) (index >> 8), (byte) index, (byte) ret};
    }

    byte[] bytes() {
        try {
            return write();
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    private byte[] table(int length) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        DataOutputStream t = new DataOutputStream(out);
        t.writeShort(bootstraps.size());
        for (int[] b : bootstraps) {
            t.writeShort(b[0] == POOL_COUNT ? count : b[0]);
            t.writeShort(b.length - 1);
            for (int i = 1; i < b.length; i++) { t.writeShort(b[i] == POOL_COUNT ? count : b[i]); }
        }
        for (int i = 0; i < length; i++) { t.writeByte(0); }
        return out.toByteArray();
    }

    private byte[] write() throws IOException {
        int thisClass = cls(name.replace('.', '/'));
        int superClass = cls("java/lang/Object");
        int codeName = utf8("Code");
        int bsmName = utf8("BootstrapMethods");
        int fName = utf8("f");
        int fDesc = utf8(descriptor);
        int constantValueName = fieldConstant != 0 ? utf8("ConstantValue") : 0;
        int fieldName = fieldConstant != 0 ? utf8("K") : 0;
        int fieldDesc = fieldConstant != 0 ? utf8(descriptor.substring(2)) : 0;
        int annotationsName = annotationConstant != 0 ? utf8("RuntimeVisibleAnnotations") : 0;
        int typeAnnotationsName = codeAnnotationConstant != 0 ? utf8("RuntimeVisibleTypeAnnotations") : 0;
        int annotationType = annotationConstant != 0 || codeAnnotationConstant != 0 ? utf8("Lp/A;") : 0;
        int annotationElement = annotationConstant != 0 || codeAnnotationConstant != 0 ? utf8("v") : 0;
        int padName = cutBytes > 0 ? utf8("Pad") : 0;

        ByteArrayOutputStream bodyBytes = new ByteArrayOutputStream();
        DataOutputStream body = new DataOutputStream(bodyBytes);
        body.writeShort(0x21); body.writeShort(thisClass); body.writeShort(superClass); body.writeShort(0);
        if (fieldConstant != 0) {
            body.writeShort(1);
            body.writeShort(0x18); body.writeShort(fieldName); body.writeShort(fieldDesc);
            body.writeShort(1); body.writeShort(constantValueName); body.writeInt(2); body.writeShort(fieldConstant);
        } else {
            body.writeShort(0);
        }
        byte[] table = table(0);
        byte[] typeAnnotation = new byte[0];
        if (codeAnnotationConstant != 0) {
            ByteArrayOutputStream a = new ByteArrayOutputStream();
            DataOutputStream t = new DataOutputStream(a);
            t.writeShort(1); t.writeByte(0x43); t.writeShort(0); t.writeByte(0); // instanceof at offset 0, an empty path
            t.writeShort(annotationType); t.writeShort(1);
            t.writeShort(annotationElement); t.writeByte('I'); t.writeShort(codeAnnotationConstant);
            typeAnnotation = a.toByteArray();
        }
        body.writeShort(1); // methods: public static f
        body.writeShort(0x09); body.writeShort(fName); body.writeShort(fDesc);
        body.writeShort(methodTable ? 2 : 1);
        int codeAttributes = typeAnnotation.length > 0 ? 6 + typeAnnotation.length : 0;
        body.writeShort(codeName); body.writeInt(12 + code.length + codeAttributes);
        body.writeShort(4); body.writeShort(0); body.writeInt(code.length); body.write(code);
        body.writeShort(0); // exception_table
        body.writeShort(typeAnnotation.length > 0 ? 1 : 0);
        if (typeAnnotation.length > 0) {
            body.writeShort(typeAnnotationsName); body.writeInt(typeAnnotation.length); body.write(typeAnnotation);
        }
        if (methodTable) {
            body.writeShort(bsmName); body.writeInt(table.length); body.write(table);
        }
        body.writeShort(classTables + (annotationConstant != 0 ? 1 : 0) + (cutBytes > 0 ? 1 : 0));
        for (int i = 0; i < classTables; i++) {
            byte[] t = i == 0 ? table(extraBytes) : table;
            if (i == 0 && cutBytes > 0) {
                // The declared length leaves the last argument out. Its two bytes are the next attribute's
                // attribute_name_index, "Pad", an attribute of length 0, where ASM would read the argument.
                if (cutBytes != 2) { throw new IllegalStateException("cutBytes is 2: one argument"); }
                body.writeShort(bsmName); body.writeInt(t.length - 2); body.write(t, 0, t.length - 2);
                body.writeShort(padName); body.writeInt(0);
            } else {
                body.writeShort(bsmName); body.writeInt(t.length); body.write(t);
            }
        }
        if (annotationConstant != 0) {
            body.writeShort(annotationsName); body.writeInt(11);
            body.writeShort(1); body.writeShort(annotationType); body.writeShort(1);
            body.writeShort(annotationElement); body.writeByte(annotationTag); body.writeShort(annotationConstant);
        }
        if (count > 0xffff) { throw new IllegalArgumentException("constant pool too large: " + count); }
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        DataOutputStream file = new DataOutputStream(out);
        file.writeInt(0xcafebabe); file.writeShort(0); file.writeShort(version); file.writeShort(count);
        pool.flush(); file.write(poolBytes.toByteArray());
        body.flush(); file.write(bodyBytes.toByteArray());
        return out.toByteArray();
    }
}
