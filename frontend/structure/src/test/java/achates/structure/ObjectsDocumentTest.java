package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * The member {@code classes} of the document that M4-T1c's lifter writes ({@code docs/ir-spec.md} 2.1 and 2.6): the class set (the classes that the types,
 * the constants, the places, the {@code new}s and the {@code throw}s of the lifted methods name, the superclass of each member and the object classes that its
 * fields name), the record of each (the kind, the superclass, the instance fields in class-file order with their descriptors and their finality), the order
 * of the records, and what is left out: platform classes, static fields, and every class that no lifted method needs.
 */
@Tag("fast")
class ObjectsDocumentTest {
    private static Ir.Document lift(Map<String, byte[]> classes, Ir.Compiler compiler, String... ids) throws Exception {
        return Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(ids), compiler, true, Structurer::structure, Lifter.Dialect.M4);
    }

    private static List<String> records(Ir.Document d) {
        return d.classes().stream().map(c -> c.kind().json() + " " + c.name() + " extends " + c.superName() + " "
                + c.fields().stream().map(f -> (f.isFinal() ? "final " : "") + f.type() + " " + f.name()).toList()).toList();
    }

    private static final String SOURCE = """
            package p;
            public final class A {
                interface Shape { }
                static abstract class Base { int b; static int count; final long id = 1; }
                static final class Sq extends Base implements Shape { int s; Other o; int[] cells; float f; String name; }
                static final class Other { boolean on; }
                static class Unused { int never; }
                static int area(Sq q) { return q.s; }
                static Base mk() { return new Sq(); }
                static Shape asShape() { return null; }
                static void boom() { throw new IllegalStateException(); }
            }
            """;

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void theClassSetHoldsTheTypesTheSuperclassesAndTheFieldClassesAndNothingElse(String compiler) throws Exception {
        Map<String, byte[]> classes = Compile.with(compiler, "A.java", SOURCE);
        Ir.Compiler c = Ir.Compiler.valueOf(compiler);
        // `area(Sq)` names Sq (a parameter type): its superclass Base (rule 2) and the class of its field o, Other (rule 3: an object class that the type of a field names); the platform
        // interface and Unused are not named by any lifted method
        Ir.Document area = lift(classes, c, "p.A#area(Lp/A$Sq;)I");
        assertEquals(List.of(
                "abstract p.A$Base extends java.lang.Object [final J id, I b]".replace("[final J id, I b]", "[I b, final J id]"),
                "final p.A$Other extends java.lang.Object [Z on]",
                "final p.A$Sq extends p.A$Base [I s, Lp/A$Other; o, [I cells, F f, Ljava/lang/String; name]"), records(area));
        // the document is valid: V-CLS-1, V-CLS-2, V-FIELD-1 read the records with the methods
        assertEquals(List.of(), IrValidator.validate(IrWriter.write(area)));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aNewAndAThrowAndTheReturnTypeNameTheirClasses(String compiler) throws Exception {
        Map<String, byte[]> classes = Compile.with(compiler, "A.java", SOURCE);
        Ir.Compiler c = Ir.Compiler.valueOf(compiler);
        // mk() returns a Base and makes a Sq: the type of the return names Base, the new names Sq (and so Other, through its field)
        Ir.Document mk = lift(classes, c, "p.A#mk()Lp/A$Base;");
        assertEquals(List.of("p.A$Base", "p.A$Other", "p.A$Sq"), mk.classes().stream().map(Ir.ClassRecord::name).toList());
        // an interface is a class like another: asShape() names Shape, whose record is an interface with no fields
        Ir.Document shape = lift(classes, c, "p.A#asShape()Lp/A$Shape;");
        assertEquals(List.of("interface p.A$Shape extends java.lang.Object []"), records(shape));
        // a predefined exception class is a platform class: no record, and a document that holds nothing else has no member classes
        Ir.Document boom = lift(classes, c, "p.A#boom()V");
        assertEquals(List.of(), boom.classes());
        assertTrue(!new String(IrWriter.write(boom), java.nio.charset.StandardCharsets.UTF_8).contains("\"classes\""));
    }

    @Test
    void aModeledApplicationExceptionClassHasARecordAndItsSuperclassChainIsInTheSet() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.A", """
                package p;
                public final class A {
                    static class Mid extends RuntimeException { Mid() { super(); } }
                    static final class Leaf extends Mid { int unused; Leaf() { super(); } }
                    static void f(int a) { if (a > 0) throw new Leaf(); }
                }
                """);
        Ir.Document d = lift(classes, Ir.Compiler.javac, "p.A#f(I)V");
        // the throw names Leaf (analysed); the superclass of a member that is analysed is a member (rule 2): Mid; the superclass of Mid is a platform class
        assertEquals(List.of("class p.A$Mid extends java.lang.RuntimeException []", "final p.A$Leaf extends p.A$Mid [I unused]").stream().sorted().toList(),
                records(d).stream().sorted().toList());
        assertEquals(List.of(), IrValidator.validate(IrWriter.write(d)));
    }

    @Test
    void theDocumentIsTheSameTwiceAndTheRecordsAreInTheOrderOfTheirNames() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.A", SOURCE);
        Ir.Document a = lift(classes, Ir.Compiler.javac, "p.A#area(Lp/A$Sq;)I", "p.A#mk()Lp/A$Base;", "p.A#asShape()Lp/A$Shape;");
        Ir.Document b = lift(classes, Ir.Compiler.javac, "p.A#asShape()Lp/A$Shape;", "p.A#mk()Lp/A$Base;", "p.A#area(Lp/A$Sq;)I", "p.A#area(Lp/A$Sq;)I");
        assertEquals(IrWriter.text(a), IrWriter.text(b));
        List<String> names = a.classes().stream().map(Ir.ClassRecord::name).toList();
        assertEquals(names.stream().sorted().toList(), names);
        assertEquals(4, names.size(), names.toString());
    }

    @Test
    void theStaticFieldsAndTheFieldsOfTheSuperclassesAreNotInTheRecordOfTheClass() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.A", SOURCE);
        Ir.Document d = lift(classes, Ir.Compiler.javac, "p.A#area(Lp/A$Sq;)I");
        Ir.ClassRecord base = d.classNamed("p.A$Base").orElseThrow();
        assertEquals(List.of("b", "id"), base.fields().stream().map(Ir.FieldRecord::name).toList()); // count is static
        Ir.ClassRecord sq = d.classNamed("p.A$Sq").orElseThrow();
        assertTrue(sq.fields().stream().noneMatch(f -> f.name().equals("b")), "the field b is Base's");
    }

    @Test
    void aDetailThatAClassFileCopiesWithAnUnpairedSurrogateGivesADocumentThatCanBeWritten() throws Exception {
        // the reason is spelled with U+FFFD, so the document is valid (decision "M3-S2", item 10): a field type that names a class with a lone surrogate
        String lone = "p/A" + (char) 0xD800 + "B";
        org.objectweb.asm.ClassWriter cw = new org.objectweb.asm.ClassWriter(org.objectweb.asm.ClassWriter.COMPUTE_FRAMES | org.objectweb.asm.ClassWriter.COMPUTE_MAXS);
        cw.visit(org.objectweb.asm.Opcodes.V21, org.objectweb.asm.Opcodes.ACC_PUBLIC | org.objectweb.asm.Opcodes.ACC_SUPER, "p/A", null, "java/lang/Object", null);
        org.objectweb.asm.MethodVisitor mv = cw.visitMethod(org.objectweb.asm.Opcodes.ACC_PUBLIC | org.objectweb.asm.Opcodes.ACC_STATIC, "f", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(org.objectweb.asm.Opcodes.ACONST_NULL);
        mv.visitFieldInsn(org.objectweb.asm.Opcodes.GETFIELD, "p/Q", "x", "L" + lone + ";");
        mv.visitInsn(org.objectweb.asm.Opcodes.POP);
        mv.visitInsn(org.objectweb.asm.Opcodes.ICONST_1);
        mv.visitInsn(org.objectweb.asm.Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        Map<String, byte[]> classes = Map.of("p.A", cw.toByteArray());
        Ir.Document d = Lifter.liftDocument(ClassPath.ofClasses(classes), List.of("p.A#f()I"), Ir.Compiler.assembler, true, Structurer::structure, Lifter.Dialect.M4);
        Ir.Refused r = (Ir.Refused) d.methods().get(0);
        assertEquals("UNSUPPORTED_TYPE", r.reasons().get(0).code());
        assertEquals("Lp/A" + (char) 0xFFFD + "B;", r.reasons().get(0).detail().orElseThrow());
        assertEquals(List.of(), IrValidator.validate(IrWriter.write(d)));
    }
}
