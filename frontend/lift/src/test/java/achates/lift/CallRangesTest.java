package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** 3.2.3 rule 7 / L19(d): a field place names an instance field, regardless of static declarations. */
@Tag("fast")
class CallRangesTest {
    @ParameterizedTest @ValueSource(booleans = {true, false})
    void narrowKArgumentsUseOnlyTheInstanceField(boolean staticFirst) throws Exception {
        checkFields(staticFirst, true);
    }

    @ParameterizedTest @ValueSource(booleans = {true, false})
    void narrowProgramArgumentsUseOnlyTheInstanceField(boolean staticFirst) throws Exception {
        checkFields(staticFirst, false);
    }

    private static void checkFields(boolean staticFirst, boolean library) throws Exception {
        String owner = library ? "kotlin/UByte" : "ranges/T";
        String name = library ? "constructor-impl" : "idB";
        String descriptor = library ? "(B)B" : "(B)I";
        String target = owner.replace('/', '.') + "#" + name + descriptor;
        String call = "invokestatic " + owner + " " + name + " " + descriptor + "\nireturn\n.end\n";
        var classes = Listing.assemble(fields("ranges/G", "I", "B", staticFirst)
                + fields("ranges/H", "B", "I", staticFirst) + """
                .class ranges/T 52
                .method public static wide (Lranges/G;)I
                  aload_0
                  getfield ranges/G b I
                """ + call + """
                .method public static narrow (Lranges/H;)I
                  aload_0
                  getfield ranges/H b B
                """ + call + """
                .method public static idB (B)I
                  iload_0
                  ireturn
                .end
                """);
        ClassPath cp = library ? Compile.classPath("kotlinc", classes) : ClassPath.ofClasses(classes);
        String wide = "ranges.T#wide(Lranges/G;)I", narrow = "ranges.T#narrow(Lranges/H;)I", idB = "ranges.T#idB(B)I";
        // The complete document must survive a refused K argument; validation used to abort the whole run.
        Ir.Document doc = Lifter.liftDocument(cp, List.of(wide, narrow, idB), Ir.Compiler.javac, true,
                CallRangesTest::straightLine);
        assertEquals(3, doc.methods().size(), "no platform record and no lost entry");
        var refused = assertInstanceOf(Ir.Refused.class, method(doc, wide));
        assertEquals(List.of(new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of(target), Optional.of(4), Optional.empty())),
                refused.reasons(), "the int instance field cannot prove a byte argument");
        var accepted = assertInstanceOf(Ir.Lifted.class, method(doc, narrow));
        assertEquals(List.of(target), accepted.code().stream().filter(Ir.AssignCall.class::isInstance)
                .map(Ir.AssignCall.class::cast).map(a -> a.call().target()).toList(),
                "the byte instance field proves the call");
        assertInstanceOf(Ir.Lifted.class, method(doc, idB), "the unrelated entry remains available");
    }

    private static String fields(String owner, String instanceType, String staticType, boolean staticFirst) {
        String instance = ".field public b " + instanceType + "\n";
        String statik = ".field public static b " + staticType + "\n";
        return ".class " + owner + " 52\n" + (staticFirst ? statik + instance : instance + statik);
    }

    private static Ir.Method method(Ir.Document doc, String id) {
        return doc.methods().stream().filter(m -> m.id().equals(id)).findFirst().orElseThrow();
    }

    /** The lift module supplies the structurer, as in DocumentTest, without a dependency cycle. */
    private static Ir.Method straightLine(BlockForm.Lifted m) {
        assertTrue(m.blocks().stream().noneMatch(b -> b.terminator() instanceof BlockForm.Branch));
        return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(),
                m.blocks().stream().flatMap(b -> b.statements().stream()).toList());
    }
}
