package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class TreeCastsTest {
    private static final String SOURCE = """
            package p;
            public class C {
              static sealed abstract class R permits A, B { private R() {} }
              static final class A extends R { int x; A() { x = 7; } }
              static final class B extends R { B() {} }
              static int copied(boolean flag) {
                R r = flag ? new A() : new B(); R alias = r;
                if (r instanceof A) return ((A) alias).x;
                return 0;
              }
              static int loop(boolean flag, int n) {
                R r = flag ? new A() : new B();
                if (r instanceof A) { while (n > 0) { n--; A a = (A) r; } return ((A) r).x; }
                return 0;
              }
              static int killed(boolean flag) {
                R r = flag ? new A() : new B();
                if (r instanceof A) { r = new B(); return ((A) r).x; }
                return 0;
              }
              static int bypass(boolean flag, boolean bypass) {
                R r = flag ? new A() : new B();
                if (bypass || r instanceof A) return ((A) r).x;
                return 0;
              }
              static int stored(boolean flag) {
                R r = flag ? new A() : new B(); boolean test = r instanceof A;
                if (test) return ((A) r).x;
                return 0;
              }
              static int throwing(boolean flag) { R r = flag ? new A() : new B(); return ((A) r).x; }
            }
            """;

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void sameValueCopiesAndPreservingLoopsCarryTheTestProof(String compiler) throws Exception {
        Built b = Built.compile(compiler, "C.java", SOURCE);
        for (String name : List.of("copied(Z)I", "loop(ZI)I")) {
            String id = "p.C#" + name;
            BlockForm.Lifted method = assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(b, true, id), id));
            assertTrue(method.locals().stream().anyMatch(l -> l.type().equals(new Ir.ClassType("p.C$R"))));
            assertTrue(method.blocks().stream().flatMap(block -> block.statements().stream()).anyMatch(c -> c instanceof Ir.Assign a && a.narrow()));
        }
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void aKilledAliasBypassStoredTestOrUnprovedCastIsRefused(String compiler) throws Exception {
        Built b = Built.compile(compiler, "C.java", SOURCE);
        for (String name : List.of("killed(Z)I", "bypass(ZZ)I", "stored(Z)I", "throwing(Z)I")) {
            String id = "p.C#" + name;
            BlockForm.Refused refused = assertInstanceOf(BlockForm.Refused.class, BlockLift.of(BlockLift.m4(b, true, id), id));
            assertTrue(refused.record().reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_INSN")
                    && r.detail().orElse("").equals("checkcast")), id + ": " + refused);
        }
    }
}
