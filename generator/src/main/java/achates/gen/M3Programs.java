package achates.gen;

import achates.gen.Ast.Method;
import achates.gen.Ast.Program;
import achates.verify.Rng;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The programs of feature set {@code m3}: the program of {@link M2Programs} (its methods {@code m0} to {@code m3} and its helpers,
 * with constants of any size, decision "M3-T8"), and three array methods {@code a0}, {@code a1}, {@code a2}, each with a focus: bin
 * {@code (seed + 3 i + j) mod 43} of the bins {@link ArrayGenerator#FOCI}, so 15 programs leave no zero bin among them, and the
 * 94 bins of {@code m2} still need 32.
 */
final class M3Programs {
  private M3Programs() {}

  static M2Programs.Composed program(long seed, int index) {
    M2Programs.Composed base = M2Programs.program(seed, index, false);
    Rng rng = Rng.forStream(seed, "program3:" + index);
    List<Method> methods = new ArrayList<>(base.program().methods());
    Map<String, String> foci = new LinkedHashMap<>(base.foci());
    for (int j = 0; j < ArrayGenerator.PER_PROGRAM; j++) {
      String name = "a" + j;
      String focus = ArrayGenerator.focus(seed, index, j);
      methods.add(ArrayGenerator.method(rng, name, focus));
      foci.put(name, focus);
    }
    return new M2Programs.Composed(new Program(base.program().className(), methods), foci);
  }
}
