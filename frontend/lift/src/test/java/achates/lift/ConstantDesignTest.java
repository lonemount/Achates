package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.fixture.Assembler;
import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.FieldInsnNode;

/** The programs of the six design-review rounds against the implementation, with verdicts from final L38/2.7. */
@Tag("gate")
class ConstantDesignTest {
    private static String resource(String name) throws Exception {
        try (var in = ConstantDesignTest.class.getResourceAsStream("/constants/" + name)) {
            assertNotNull(in, name);
            return new String(in.readAllBytes(), StandardCharsets.UTF_8);
        }
    }

    private static Map<String, byte[]> binary(Map<String, byte[]> internal) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        internal.forEach((k,v) -> out.put(k.replace('/','.'),v));
        return out;
    }

    /** Inspect every getstatic of f, rather than asking a structurer to accept the unrelated branches of f. */
    private static void decisions(Map<String, byte[]> classes, String table) throws Exception {
        World world = new World(ClassPath.ofClasses(classes),true);
        world.index();
        for (String row : table.strip().split("\n")) {
            String[] cells = row.strip().split(" ");
            String binary = "review." + cells[0];
            var node = world.classFile(binary.replace('.','/')).node();
            var f = node.methods.stream().filter(m -> m.name.equals("f")).findFirst().orElseThrow();
            int reads = 0;
            for (var n : f.instructions) {
                if (n.getOpcode() != Opcodes.GETSTATIC) { continue; }
                reads++;
                var actual = world.constants.reasons(node,f,(FieldInsnNode)n).stream()
                        .map(r -> r.code() + (r.detail()==null ? "" : ":"+r.detail())).toList();
                assertEquals(cells[1].equals("ok") ? List.of() : List.of(cells[1]),actual,row);
            }
            assertTrue(reads>0,row);
        }
    }

    @Test
    void assemblyProgramsFromRoundsOneToThree() throws Exception {
        Map<String,String> tables = new LinkedHashMap<>();
        tables.put("MultiProduct.asm","MultiWide CLINIT_SIDE_EFFECT\nMultiDeep CLINIT_SIDE_EFFECT\nMultiTall CLINIT_SIDE_EFFECT");
        tables.put("ClinitNotStatic.asm","ClockInit CLINIT_SIDE_EFFECT\nClockInit2 CLINIT_SIDE_EFFECT");
        tables.put("NullTop.asm","NullTop NULL_ELEMENTS\nNullCopy NULL_ELEMENTS");
        tables.put("ResolveOrder.asm","RoE UNSUPPORTED_INSN:getstatic");
        tables.put("PrivateRead.asm","PrC UNSUPPORTED_INSN:getstatic\nPkC UNSUPPORTED_INSN:getstatic");
        tables.put("SuperIface.asm","SiD CLINIT_SIDE_EFFECT");
        tables.put("ResetV52.asm","Reset52 MUTABLE_STATIC\nReset53 MUTABLE_STATIC");
        tables.put("MissingType.asm","MissingType ok");
        tables.put("Counts2.asm","Wrap64 CLINIT_SIDE_EFFECT\nWrap32 CLINIT_SIDE_EFFECT\nLdcMax CLINIT_SIDE_EFFECT\nZeroFirst ok\nZeroMid ok\nNegAfterZero CLINIT_SIDE_EFFECT\nFewerDims NULL_ELEMENTS\nFewerFilled ok");
        tables.put("Clinits2.asm","AllClinit CLINIT_SIDE_EFFECT\nNoCodeClinit CLINIT_SIDE_EFFECT\nClinitIWrites ok\nWideLocal CLINIT_SIDE_EFFECT");
        tables.put("Writes2.asm","InitWrite MUTABLE_STATIC\nSubWrite MUTABLE_STATIC\nUnsafeWrite ok\nUnsafeWrite65 ok");
        tables.put("Values2.asm","ScalarConst ok\nSharedFields CLINIT_SIDE_EFFECT\nSharedRow CLINIT_SIDE_EFFECT");
        tables.put("Loader3.asm","LinkJdk ok\nLinkPath CLINIT_SIDE_EFFECT\nThrowPath CLINIT_SIDE_EFFECT\nIfaceJdk CLINIT_SIDE_EFFECT\nOldMerge CLINIT_SIDE_EFFECT\nNewMerge ok\nOldMergeJdk ok");
        tables.put("Scalars3.asm","ScalarNone ok\nScalarChar ok\nScalarBool ok");
        for (var entry : tables.entrySet()) {
            decisions(binary(Assembler.assemble(resource(entry.getKey()))),entry.getValue());
        }
    }

    @Test
    void compiledProgramsAndTheFixedBatchFromTheTextReview() throws Exception {
        decisions(Compile.java("review.Baseline",resource("Baseline.java")),"Baseline ok");
        decisions(Compile.java("review.SharedRows",resource("SharedRows.java")),"SharedRows CLINIT_SIDE_EFFECT");
        Map<String,byte[]> classes = Compile.java("review.AliasPair",resource("AliasPair.java"));
        for (String[] ids : List.of(new String[]{"review.AliasPair#f(I)I"},new String[]{"review.AliasPair#f(I)I","review.AliasPair#g(I)I"},new String[]{"review.AliasPair#f(I)I","review.AliasPair#h(I)F"})) {
            assertEquals(List.of("CLINIT_SIDE_EFFECT"),ConstantsTest.reasons(ConstantsTest.document(classes,ids),"review.AliasPair#f(I)I"));
        }
        Ir.Document control = ConstantsTest.document(classes,"review.NoAliasPair#f(I)I");
        assertEquals(1,control.constants().size());
        assertEquals("A",control.constants().getFirst().key().name());
    }

    @Test
    void generatedProgramsFromRoundsOneToThree() throws Exception {
        decisions(binary(ConstantProbes.generated()),"BigFrame ok\nCondyClock CLINIT_SIDE_EFFECT\nClockInit3 CLINIT_SIDE_EFFECT");
        decisions(binary(ConstantProbes.generated2()),"MaxFrame ok\nMhWrite52 ok\nMhWrite53 ok\nNameClinit CLINIT_SIDE_EFFECT\nNameInit CLINIT_SIDE_EFFECT\nNameQuote CLINIT_SIDE_EFFECT\nNameLine CLINIT_SIDE_EFFECT\nNtC UNSUPPORTED_INSN:getstatic\nNlC UNSUPPORTED_INSN:getstatic");
        Map<String,byte[]> round3 = ConstantProbes.generated3();
        round3.keySet().removeIf(n -> n.contains("/Ovl") || n.endsWith("/OvD")); // CF1/CF2 cases are M5-T1-f2's tests, before D1.
        decisions(binary(round3),"NameNul CLINIT_SIDE_EFFECT\nNameSurr CLINIT_SIDE_EFFECT\nNamePair ok\nScalarCV ok");
        decisions(binary(ConstantProbes.chainClasses("iface",1420)),"DeepIface CLINIT_SIDE_EFFECT");
        decisions(binary(ConstantProbes.chainClasses("super",1560)),"DeepSuper CLINIT_SIDE_EFFECT");
    }

    @Test
    void theFinalD1NeverReadsNestsOrSearchesThroughASupertype() throws Exception {
        Map<String,byte[]> round4 = ConstantProbes.generated4();
        round4.keySet().removeIf(n -> List.of("review/NoD","review/NestOld","review/NaD","review/NestOldA","review/NbD","review/NestOldB").contains(n)); // CF4 cases are M5-T1-f2's tests.
        decisions(binary(round4),"Nest55 UNSUPPORTED_INSN:getstatic\nFm50 VERIFIER_CHOICE\nFm50F VERIFIER_CHOICE\nFm51 CLINIT_SIDE_EFFECT");
        decisions(binary(ConstantProbes.generated5()),"H5okR UNSUPPORTED_INSN:getstatic\nH5dupR UNSUPPORTED_INSN:getstatic\nH5bothR UNSUPPORTED_INSN:getstatic\nH5lenR UNSUPPORTED_INSN:getstatic\nH5srcR UNSUPPORTED_INSN:getstatic\nH5finR UNSUPPORTED_INSN:getstatic\nH5missR UNSUPPORTED_INSN:getstatic\nH5rdupR UNSUPPORTED_INSN:getstatic\nH5ddupR UNSUPPORTED_INSN:getstatic\nNest551 UNSUPPORTED_INSN:getstatic\nFm50W VERIFIER_CHOICE");
        decisions(binary(ConstantProbes.javac5()),"HfOuter$A UNSUPPORTED_INSN:getstatic");
        decisions(binary(ConstantProbes.generated6()),"H6self ok\nH6pkgR ok\nH6protR ok\nH6pubR ok\nS6okR UNSUPPORTED_INSN:getstatic\nP6R UNSUPPORTED_INSN:getstatic\nFm50W1 VERIFIER_CHOICE");
    }

    @Test
    void narrowConstantValuesAreThePinnedJvmValuesAtTheDescriptorWidth() throws Exception {
        Map<String,byte[]> classes = Map.of("review.NarrowConst",ConstantProbes.narrowConst());
        Map<String,String> expected = Map.of("Z2","0","Z3","1","B300","44","Cm1","65535","S70000","4464","PZ","0","PB","44");
        for (var e : expected.entrySet()) {
            Ir.Document doc = ConstantsTest.document(classes,"review.NarrowConst#g_"+e.getKey()+"()I");
            assertEquals(e.getValue(),((Ir.ScalarConstant)doc.constants().getFirst()).value(),e.getKey());
        }
        Ir.Document doc = ConstantsTest.document(classes,"review.NarrowConst#g_AZ()I");
        assertEquals(new Ir.ScalarElement("0"),((Ir.ArrayConstant)doc.constants().getFirst()).arrays().getFirst().elements().getFirst());
    }
}
