package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** M4-S2 item 13: a modeled throw must have a class name that the value format can print. */
@Tag("fast")
class ExceptionNameTest {
    private static Built program(String name, String superclass, String extra) {
        return Built.javac(Listing.assemble("""
                .class %s 52
                .super %s
                .method public <init> ()V
                  aload_0
                  invokespecial %s <init> ()V
                  return
                .end
                %s
                .class p/Caller 52
                .method public static run ()V
                  new %s
                  dup
                  invokespecial %s <init> ()V
                  athrow
                .end
                """.formatted(name, superclass, superclass, extra, name, name)));
    }

    private static Ir.Document document(Built b) throws Exception {
        return Lifter.liftDocument(b.classPath(), List.of("p.Caller#run()V"), b.compiler(), true,
                m -> {
                    assertEquals(1, m.blocks().size());
                    return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().get(0).statements());
                });
    }

    private static void assertJvmThrows(Built b, String name) {
        assertEquals("throws " + name.replace('/', '.'), Jvm.invoke(Jvm.method(b.classes(), "p.Caller#run()V")).toString());
    }

    private static Ir.Method caller(Ir.Document d) {
        return d.methods().stream().filter(m -> m.id().equals("p.Caller#run()V")).findFirst().orElseThrow();
    }

    @ParameterizedTest
    @ValueSource(strings = {"p/Ä", "p/1E", "p/E-Name", "p/Ä/E", "p/1pkg/E", "p/E$Ä"})
    void aLegalJvmNameOutsideTheValueFormatIsRefused(String name) throws Exception {
        Built b = program(name, "java/lang/RuntimeException", "");
        assertJvmThrows(b, name);
        Ir.Document d = document(b);
        Ir.Refused refused = assertInstanceOf(Ir.Refused.class, caller(d));
        assertEquals(List.of("UNSUPPORTED_TYPE:L" + name + ";", "UNKNOWN_EXTERNAL:" + name.replace('/', '.') + "#<init>()V"),
                refused.reasons().stream().map(r -> r.code() + ":" + r.detail().orElseThrow()).toList());
        assertTrue(d.classes().isEmpty());
    }

    @ParameterizedTest
    @ValueSource(strings = {"E", "p/E", "p/Outer$E1", "_/$E_0", "$p/_E", "p/q/E9"})
    void everyAsciiIdentifierFormCanBeThrownAndM4IsTheDefault(String name) throws Exception {
        Built b = program(name, "java/lang/RuntimeException", "");
        assertJvmThrows(b, name);
        List<BlockForm.Method> defaults = Lifter.liftBlocks(b.classPath(), List.of("p.Caller#run()V"), b.compiler(), true);
        assertEquals(BlockLift.m4(b, true, "p.Caller#run()V"), defaults);
        assertEquals("0: throw " + name.replace('/', '.') + " -> exit\n", BlockLift.show(assertInstanceOf(BlockForm.Lifted.class, defaults.get(0))));
        Ir.Document d = document(b);
        Ir.Lifted lifted = assertInstanceOf(Ir.Lifted.class, caller(d));
        assertEquals(List.of(new Ir.Throw(name.replace('/', '.'), java.util.Optional.empty())), lifted.code());
        assertEquals(List.of(name.replace('/', '.')), d.classes().stream().map(Ir.ClassRecord::name).toList());
    }

    @Test
    void theSpellingRestrictionIsOnTheThrownClassNotItsSuperclass() throws Exception {
        Built b = program("p/E", "p/Ä", """
                .class p/Ä 52
                .super java/lang/RuntimeException
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/RuntimeException <init> ()V
                  return
                .end
                """);
        assertJvmThrows(b, "p/E");
        Ir.Document d = document(b);
        assertInstanceOf(Ir.Lifted.class, caller(d));
        assertEquals(List.of("p.E", "p.Ä"), d.classes().stream().map(Ir.ClassRecord::name).toList());
    }
}
