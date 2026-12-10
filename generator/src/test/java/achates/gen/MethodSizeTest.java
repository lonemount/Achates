package achates.gen;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.gen.Ast.Break;
import achates.gen.Ast.Const;
import achates.gen.Ast.Decl;
import achates.gen.Ast.Group;
import achates.gen.Ast.Method;
import achates.gen.Ast.Param;
import achates.gen.Ast.Return;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Switch;
import achates.gen.Ast.Type;
import achates.gen.Ast.Var;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The bound on a method's size that keeps {@code kotlinc} optimizing it (M3-T8b, {@link MethodSize}): a method that is not optimized keeps
 * {@code getstatic kotlin/Unit.INSTANCE} and a {@code pop} that the lifter refuses.
 */
@Tag("fast")
class MethodSizeTest {
  private static Method method(List<Stmt> body) {
    return new Method("m0", List.of(new Param(Type.INT, "a0")), Type.INT, body);
  }

  private static List<Stmt> decls(int n) {
    List<Stmt> body = new ArrayList<>();
    for (int i = 0; i < n; i++) {
      body.add(new Decl(Type.INT, "v" + i, new Const(Type.INT, 5)));
    }
    body.add(new Return(new Const(Type.INT, 0)));
    return body;
  }

  @Test
  void aSmallMethodFitsAndAHugeOneDoesNot() {
    assertTrue(MethodSize.fits(method(decls(10)), true, true));
    // 1,400 variables: 2 instructions each (javac), twice the parameter, 1,400 slots live: far over 50 * 2^20 for the weight
    assertFalse(MethodSize.fits(method(decls(1400)), true, true));
  }

  @Test
  void theWeightIsTheSquareOfTheInstructionsTimesTheSlots() {
    MethodSize.Parts p = MethodSize.parts(method(decls(100)), true, true);
    assertEquals(2 * 100 + 2, p.javac(), "an int constant and a store each, and the return of 0");
    assertEquals(1, p.paramSlots());
    assertEquals(100, p.liveSlots());
    long insns = p.javac() * MethodSize.KOTLIN_PERCENT / 100;
    assertEquals(insns * insns * (MethodSize.LOCALS_SLACK + 2 + 100 + MethodSize.STACK), MethodSize.weight(method(decls(100)), true, true));
  }

  @Test
  void aSwitchThatFallsThroughIsCountedOnceForEveryGroupThatRunsIt() {
    // javac: one switch and the statements once. kotlinc's `when` has no fall through, so the statements of the last group are in all three.
    List<Group> groups = new ArrayList<>();
    for (int g = 0; g < 3; g++) {
      groups.add(new Group(List.of((long) g), false, List.of(new Decl(Type.INT, "x" + g, new Const(Type.INT, 7)))));
    }
    List<Stmt> body = List.of(new Switch(new Var(Type.INT, "a0"), groups), new Return(new Const(Type.INT, 0)));
    List<Stmt> view = MethodSize.kotlinView(body);
    int seen = ((Switch) view.get(0)).groups().stream().mapToInt(g -> g.body().size()).sum();
    // the declarations of the groups: 3 + 2 + 1, and a break at the end of each group
    assertEquals(6 + 3, seen);
    assertTrue(((Switch) view.get(0)).groups().stream().allMatch(g -> g.body().get(g.body().size() - 1) instanceof Break));
  }

  /** Seed 12 program 55 of feature set m3 had {@code m0} with 1,645 instructions under {@code kotlinc}, 1.5 times the limit. */
  @Test
  void noMethodOfTheFirstSixHundredProgramsOfSeed12IsTooLarge() {
    for (int i = 0; i < 600; i++) {
      for (Method m : M3Programs.program(12, i).program().methods()) {
        assertTrue(MethodSize.fits(m, true, true), "program " + i + " " + m.name() + ": weight " + MethodSize.weight(m, true, true) / (double) MethodSize.KOTLINC_LIMIT);
      }
    }
  }

  /** Feature set m2 is not bounded (its programs are what they were, decision "M3-T8b"): some program of it is. */
  @Test
  void featureSetM2IsNotBounded() {
    boolean over = false;
    for (int i = 0; i < 600 && !over; i++) {
      for (Method m : M2Programs.program(12, i).program().methods()) {
        over |= !MethodSize.fits(m, true, false);
      }
    }
    assertTrue(over);
  }
}
