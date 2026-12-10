package review;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The M5-F3b review's class files that neither javac nor the test assembler writes (a helper program, not a fixture: no marker, no
 * header). The class-file groups of CF1 to CF4 are written byte by byte by review/M5-T1-f2's tools/Raw.java (JVMS section 4, not ASM's
 * writer); one probe of the JDK link by ASM. Each group is a class directory of its own, because a class that breaks CF1, CF2 or CF4
 * stops the whole run (docs/ir-spec.md CF3): {@code <out>/<group>/review/*.class}, with the entry {@code review.CfE#f()I} (or the
 * group's own) beside the class that the group is about.
 *
 * <pre>
 *   cf-unused   an unused CONSTANT_Utf8 entry, overlong ('A' as c1 81), in a class nothing names   (CF1)
 *   cf-name     a field whose name is that overlong 'A', in a class nothing names                     (CF1)
 *   cf-entry    the entry's own class holds the unused overlong entry                                 (CF1, a used class)
 *   cf-dup      a field x:I twice, in a class nothing names                                           (CF2)
 *   cf-dupused  a field x:I twice, in the class whose g()I the entry calls                            (CF2, a used class)
 *   cf-types    fields x:I and x:J                                                                    (CF2 control: legal)
 *   cf-over     methods m(I)V and m(J)V                                                               (CF2 control: legal)
 *   cf-sig48    version 48, a class Signature attribute (Table 4.7-B: 49.0)                           (CF4, the class)
 *   cf-code48   version 48, a LocalVariableTypeTable in a method's Code (49.0)                       (CF4, a Code attribute)
 *   cf-nest55   version 55, NestHost (55.0)                                                            (CF4 control: legal)
 *   cf-nest54   version 54, NestHost                                                                   (CF4, the class)
 *   cf-rec60    version 60, a Record component carrying PermittedSubclasses (61.0)                    (CF4, a record component)
 *   itf         (into the Java probes' directory) review.BItfRef: Math.abs through a CONSTANT_InterfaceMethodref and a Methodref
 * </pre>
 * It also assembles tools/probes6.asm into the Java probes' directory with the product's test assembler (achates.fixture.Assembler).
 * Usage: java -cp <these classes>:<install lib>/* review.Gen6 <out dir> <Java probes' class dir> <probes6.asm>
 */
public final class Gen6 {
    static final int PUBLIC_SUPER = 0x0021, STATIC = 0x0008;
    static final byte[] OVERLONG_A = Raw.bytes(0xc1, 0x81);

    public static void main(String[] args) throws IOException {
        Path out = Path.of(args[0]), java = Path.of(args[1]);
        write(out, "cf-unused", entry(), unused("review/CfBadUnused"));
        write(out, "cf-name", entry(), badName());
        write(out, "cf-entry", entryWithUnused());
        write(out, "cf-dup", entry(), dup("review/CfDup", false));
        write(out, "cf-dupused", userOf("review/CfDupUsed"), dup("review/CfDupUsed", true));
        write(out, "cf-types", entry(), types());
        write(out, "cf-over", entry(), overloads());
        write(out, "cf-sig48", entry(), sig48());
        write(out, "cf-code48", entry(), code48());
        write(out, "cf-nest55", entry(), nest("review/CfNest55", 55));
        write(out, "cf-nest54", entry(), nest("review/CfNest54", 54));
        write(out, "cf-rec60", entry(), record60());
        Files.createDirectories(java.resolve("review"));
        Files.write(java.resolve("review/BItfRef.class"), itfRef());
        var problems = achates.fixture.Assembler.assemble(Path.of(args[2]), java);
        if (!problems.isEmpty()) {
            throw new IllegalStateException("tools/probes6.asm: " + problems);
        }
    }

    record Named(String name, byte[] bytes) {}

    static void write(Path out, String group, Named... classes) throws IOException {
        for (Named c : classes) {
            Path f = out.resolve(group).resolve(c.name() + ".class");
            Files.createDirectories(f.getParent());
            Files.write(f, c.bytes());
        }
    }

    /** {@code static int f() { return 1; }} */
    static Raw.Member f(Raw r) {
        return new Raw.Member(STATIC, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(0x04, 0xac), List.of()))));
    }

    static Named entry() {
        Raw r = new Raw();
        r.methods.add(f(r));
        return new Named("review/CfE", r.build(52, 0, PUBLIC_SUPER, "review/CfE", "java/lang/Object"));
    }

    static Named entryWithUnused() {
        Raw r = new Raw();
        r.rawUtf(OVERLONG_A);
        r.methods.add(f(r));
        return new Named("review/CfE", r.build(52, 0, PUBLIC_SUPER, "review/CfE", "java/lang/Object"));
    }

    /** {@code static int f() { return <bad>.g(); }} */
    static Named userOf(String bad) {
        Raw r = new Raw();
        int g = r.methodRef(bad, "g", "()I");
        byte[] code = Raw.bytes(0xb8, g >>> 8, g & 0xff, 0xac);
        r.methods.add(new Raw.Member(STATIC, r.utf("f"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, code, List.of())))));
        return new Named("review/CfE", r.build(52, 0, PUBLIC_SUPER, "review/CfE", "java/lang/Object"));
    }

    static Named unused(String name) {
        Raw r = new Raw();
        r.rawUtf(OVERLONG_A);
        return new Named(name, r.build(52, 0, PUBLIC_SUPER, name, "java/lang/Object"));
    }

    static Named badName() {
        Raw r = new Raw();
        r.fields.add(new Raw.Member(STATIC, r.rawUtf(OVERLONG_A), r.utf("I"), List.of()));
        return new Named("review/CfBadName", r.build(52, 0, PUBLIC_SUPER, "review/CfBadName", "java/lang/Object"));
    }

    static Named dup(String name, boolean withG) {
        Raw r = new Raw();
        r.fields.add(new Raw.Member(STATIC, r.utf("x"), r.utf("I"), List.of()));
        r.fields.add(new Raw.Member(STATIC, r.utf("x"), r.utf("I"), List.of()));
        if (withG) {
            r.methods.add(new Raw.Member(STATIC, r.utf("g"), r.utf("()I"), List.of(r.attr("Code", Raw.code(1, 0, Raw.bytes(0x04, 0xac), List.of())))));
        }
        return new Named(name, r.build(52, 0, PUBLIC_SUPER, name, "java/lang/Object"));
    }

    static Named types() {
        Raw r = new Raw();
        r.fields.add(new Raw.Member(STATIC, r.utf("x"), r.utf("I"), List.of()));
        r.fields.add(new Raw.Member(STATIC, r.utf("x"), r.utf("J"), List.of()));
        return new Named("review/CfTypes", r.build(52, 0, PUBLIC_SUPER, "review/CfTypes", "java/lang/Object"));
    }

    static Named overloads() {
        Raw r = new Raw();
        for (String d : List.of("(I)V", "(J)V")) {
            int locals = d.equals("(J)V") ? 2 : 1;
            r.methods.add(new Raw.Member(STATIC, r.utf("m"), r.utf(d), List.of(r.attr("Code", Raw.code(0, locals, Raw.bytes(0xb1), List.of())))));
        }
        return new Named("review/CfOver", r.build(52, 0, PUBLIC_SUPER, "review/CfOver", "java/lang/Object"));
    }

    static Named sig48() {
        Raw r = new Raw();
        r.attributes.add(r.attr("Signature", Raw.u2s(r.utf("Ljava/lang/Object;"))));
        return new Named("review/CfSig48", r.build(48, 0, PUBLIC_SUPER, "review/CfSig48", "java/lang/Object"));
    }

    static Named code48() {
        Raw r = new Raw();
        Raw.Attr lvtt = r.attr("LocalVariableTypeTable", Raw.u2s(0));
        r.methods.add(new Raw.Member(STATIC, r.utf("m"), r.utf("()V"), List.of(r.attr("Code", Raw.code(0, 0, Raw.bytes(0xb1), List.of(lvtt))))));
        return new Named("review/CfCode48", r.build(48, 0, PUBLIC_SUPER, "review/CfCode48", "java/lang/Object"));
    }

    static Named nest(String name, int major) {
        Raw r = new Raw();
        r.attributes.add(r.attr("NestHost", Raw.u2s(r.cls("review/CfE"))));
        return new Named(name, r.build(major, 0, PUBLIC_SUPER, name, "java/lang/Object"));
    }

    static Named record60() {
        Raw r = new Raw();
        Raw.Attr permitted = r.attr("PermittedSubclasses", Raw.u2s(0));
        java.io.ByteArrayOutputStream b = new java.io.ByteArrayOutputStream();
        Raw.u2(b, 1);                       // components_count
        Raw.u2(b, r.utf("x"));
        Raw.u2(b, r.utf("I"));
        Raw.attributes(b, List.of(permitted));
        r.fields.add(new Raw.Member(0x0012, r.utf("x"), r.utf("I"), List.of()));
        r.attributes.add(r.attr("Record", b.toByteArray()));
        return new Named("review/CfRec60", r.build(60, 0, 0x0031, "review/CfRec60", "java/lang/Record"));
    }

    /** {@code static int viaItf(int)} calls Math.abs(I)I through an InterfaceMethodref; {@code viaCls(int)} through a Methodref. */
    static byte[] itfRef() {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V21, Opcodes.ACC_SUPER | Opcodes.ACC_FINAL, "review/BItfRef", null, "java/lang/Object", null);
        for (boolean itf : new boolean[] {true, false}) {
            MethodVisitor m = cw.visitMethod(Opcodes.ACC_STATIC, itf ? "viaItf" : "viaCls", "(I)I", null, null);
            m.visitCode();
            m.visitVarInsn(Opcodes.ILOAD, 0);
            m.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/Math", "abs", "(I)I", itf);
            m.visitInsn(Opcodes.IRETURN);
            m.visitMaxs(0, 0);
            m.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }
}
