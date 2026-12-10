package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Opcodes;

/** KS3.3's edge equations, independently of the conditions a source compiler chooses to write. */
@Tag("fast")
class TreeNarrowingRulesTest {
    private static final Optional<Integer> NONE = Optional.empty();
    private static final Ir.ClassType ROOT = new Ir.ClassType("p.C$R"), A = new Ir.ClassType("p.C$A");
    private static final Ir.ReturnVoid END = new Ir.ReturnVoid(NONE);
    private static final Ir.Test TEST = new Ir.Test("p.C$A", load("r"));
    private record Probe(World world, Code code, int offset) {}

    private static Probe probe() throws Exception {
        var classes = Compile.java("p.C", """
                package p;
                public class C {
                  static sealed abstract class R permits A, B {}
                  static final class A extends R {}
                  static final class B extends R {}
                  static A cast(R r) { return (A) r; }
                }
                """);
        World world = new World(ClassPath.ofClasses(classes), true);
        var known = world.known("p/C");
        var method = known.node().methods.stream().filter(m -> m.name.equals("cast")).findFirst().orElseThrow();
        Code code = Code.read("p.C#cast(Lp/C$R;)Lp/C$A;", known.bytes(), method);
        int offset = -1;
        for (int i = 0; i < code.size(); i++) if (code.insns[i].getOpcode() == Opcodes.CHECKCAST) offset = code.offset[i];
        return new Probe(world, code, offset);
    }

    private static Ir.Load load(String name) { return new Ir.Load(new Ir.LocalPlace(name)); }
    private static Ir.Assign narrow(String name) { return new Ir.Assign("a", load(name), true, NONE); }
    private static BlockForm.Block block(int number, List<Ir.Code> code, BlockForm.Terminator end) {
        return new BlockForm.Block(number, 0, NONE, code, end);
    }
    private static boolean proved(Probe probe, List<BlockForm.Block> blocks, Ir.Assign narrow) throws Exception {
        var method = new BlockForm.Lifted("p.C#probe(Lp/C$R;Lp/C$R;)V", Ir.Compiler.assembler,
                List.of(new Ir.Param("r", ROOT, false, false), new Ir.Param("q", ROOT, false, false)),
                new Ir.Ret(Ir.Type.V, false, false), List.of(new Ir.Local("copy", ROOT), new Ir.Local("a", A)), blocks);
        var translation = new Translator.Translation(method, Map.of(), Map.of(narrow, probe.offset));
        return TreeNarrowings.reasons(translation, probe.code, probe.world).isEmpty();
    }

    @Test void everyComparisonConstantOperandOrderAndProvingEdgeReadsTheTwoTestValues() throws Exception {
        Probe probe = probe();
        Set<String> trueEdge = Set.of("icmpeq:1", "icmpne:0", "icmpge:1", "icmpgt:0");
        Set<String> falseEdge = Set.of("icmpeq:0", "icmpne:1", "icmplt:1", "icmple:0");
        for (Ir.CmpOp op : Ir.CmpOp.values()) for (int constant : new int[] {Integer.MIN_VALUE, -1, 0, 1, 2, Integer.MAX_VALUE}) {
            for (boolean left : new boolean[] {true, false}) for (boolean taken : new boolean[] {true, false}) {
                Ir.CmpOp normalized = left ? op : switch (op) {
                    case icmpeq, icmpne -> op;
                    case icmplt -> Ir.CmpOp.icmpgt;
                    case icmpge -> Ir.CmpOp.icmple;
                    case icmpgt -> Ir.CmpOp.icmplt;
                    case icmple -> Ir.CmpOp.icmpge;
                };
                Ir.Const k = new Ir.Const(Ir.Type.I, Integer.toString(constant));
                Ir.Cmp cond = new Ir.Cmp(op, left ? TEST : k, left ? k : TEST);
                Ir.Assign narrow = narrow("r");
                boolean expected = (taken ? trueEdge : falseEdge).contains(normalized + ":" + constant);
                assertEquals(expected, proved(probe, List.of(
                        block(0, List.of(), new BlockForm.Branch(cond, taken ? 1 : 2, taken ? 2 : 1, NONE)),
                        block(1, List.of(narrow, END), new BlockForm.Exit()), block(2, List.of(END), new BlockForm.Exit())), narrow),
                        op + " " + constant + " left=" + left + " taken=" + taken);
            }
        }
    }

    @Test void twoArmsToOneBlockMeetBothEdgesAndASwitchProvesNothing() throws Exception {
        Probe probe = probe();
        Ir.Assign narrow = narrow("r");
        Ir.Cmp cond = new Ir.Cmp(Ir.CmpOp.icmpne, TEST, new Ir.Const(Ir.Type.I, "0"));
        assertFalse(proved(probe, List.of(block(0, List.of(), new BlockForm.Branch(cond, 1, 1, NONE)),
                block(1, List.of(narrow, END), new BlockForm.Exit())), narrow));
        assertFalse(proved(probe, List.of(block(0, List.of(), new BlockForm.Switch(TEST, List.of(new BlockForm.Key(1, 1)), 2, NONE)),
                block(1, List.of(narrow, END), new BlockForm.Exit()), block(2, List.of(END), new BlockForm.Exit())), narrow));
    }

    @Test void copiesShareFactsAndReassigningOneAliasKillsOnlyThatAlias() throws Exception {
        Probe probe = probe();
        Ir.Cmp cond = new Ir.Cmp(Ir.CmpOp.icmpne, TEST, new Ir.Const(Ir.Type.I, "0"));
        for (String killed : List.of("none", "r", "copy")) {
            Ir.Assign narrow = narrow("copy");
            List<Ir.Code> body = new ArrayList<>();
            if (!killed.equals("none")) body.add(new Ir.Assign(killed, load("q"), NONE));
            body.add(narrow); body.add(END);
            assertEquals(!killed.equals("copy"), proved(probe, List.of(
                    block(0, List.of(new Ir.Assign("copy", load("r"), NONE)), new BlockForm.Branch(cond, 1, 2, NONE)),
                    block(1, body, new BlockForm.Exit()), block(2, List.of(END), new BlockForm.Exit())), narrow), killed);
        }
    }
}
