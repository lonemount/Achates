package achates.gen;

import achates.gen.Ast.Method;
import achates.gen.Ast.Program;
import achates.gen.Ast.Type;
import achates.gen.FlowGenerator.Built;
import achates.gen.FlowGenerator.Callee;
import achates.verify.Rng;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Supplier;

/**
 * The programs of feature set {@code m2}. A class has four entry methods {@code m0} to {@code m3} (the first three each with
 * a focus, one of the {@link Histogram#BINS_M2} bins; {@code m3} a boolean method with conditions) and helpers: {@code h0}
 * and maybe {@code h1}, {@code h2} that the entries call, and recursive ones when a focus is a recursion. The focus of method
 * {@code j} of program {@code i} is bin {@code (seed + 3 i + j) mod 94}, so 32 programs have no zero bin.
 *
 * <p>The bins of M1 go to methods in M1's style ({@link FlowGenerator#plain}), which may have any constants and are never
 * called; the bins of M2 to methods with small constants and loops ({@link FlowGenerator#flow}), and the helpers are of the
 * second kind, so that no method in a cycle calls one with large constants.
 */
final class M2Programs {
  static final int FOCUSED = 3;
  /** The helpers' cost limit: a call from a loop must stay cheap. */
  private static final long HELPER_LIMIT = 300;
  /** How often {@link #bounded} makes a method again: one method of 200 is over the bound, so 64 in a row do not happen. */
  private static final int MAX_ATTEMPTS = 64;

  private M2Programs() {}

  /** A program, and the focus of each method (a helper's is "helper", {@code m3}'s is {@code bool}). */
  record Composed(Program program, Map<String, String> foci) {}

  static String focus(long seed, int index, int j) {
    if (j >= FOCUSED) {
      return ProgramGenerator.BOOL_METHOD;
    }
    List<String> bins = Histogram.BINS_M2;
    return bins.get((int) Math.floorMod(seed + (long) FOCUSED * index + j, (long) bins.size()));
  }

  static Composed program(long seed, int index) {
    return program(seed, index, true);
  }

  /**
   * {@code small} false is the program of feature set m3: its methods with loops, helpers and recursive helpers use constants of any
   * size and shift counts of any value, since the sealed runtime builds them (decision "M3-T8").
   */
  static Composed program(long seed, int index, boolean small) {
    Rng rng = Rng.forStream(seed, "program2:" + index);
    List<String> foci = new ArrayList<>();
    for (int j = 0; j < FOCUSED; j++) {
      foci.add(focus(seed, index, j));
    }
    List<Method> helpers = new ArrayList<>();
    List<Callee> callees = new ArrayList<>();

    helper(rng, "h0", null, helpers, callees, small);
    if (foci.contains("POP") || foci.contains("INVOKESTATIC")) {
      if (callees.stream().noneMatch(c -> c.ret() != Type.LONG)) {
        helper(rng, "h" + helpers.size(), Type.INT, helpers, callees, small);
      }
    }
    if (foci.contains("POP2") && callees.stream().noneMatch(c -> c.ret() == Type.LONG)) {
      helper(rng, "h" + helpers.size(), Type.LONG, helpers, callees, small);
    }
    if (rng.chance(35)) {
      helper(rng, "h" + helpers.size(), null, helpers, callees, small);
    }
    boolean wantMutual = foci.contains("tricky:recursion-mutual");
    boolean wantDirect = foci.contains("tricky:recursion-direct") || foci.contains("tricky:recursion-bounded");
    if (wantDirect || (!wantMutual && rng.chance(12))) {
      Type vt = rng.chance(60) ? Type.INT : Type.LONG;
      Type ret = rng.chance(60) ? Type.INT : Type.LONG;
      boolean branching = rng.chance(30);
      int limit = branching ? 5 : 8;
      Built b = bounded(small, () -> FlowGenerator.recursive(rng, "r0", null, vt, ret, limit, branching, small));
      helpers.add(b.method());
      callees.add(new Callee("r0", List.of(vt, Type.INT), ret, b.cost(), limit));
    }
    if (wantMutual || rng.chance(6)) {
      Type vt = rng.chance(60) ? Type.INT : Type.LONG;
      Type ret = rng.chance(60) ? Type.INT : Type.LONG;
      Built a = bounded(small, () -> FlowGenerator.recursive(rng, "pa", "pb", vt, ret, 8, false, small));
      Built b = bounded(small, () -> FlowGenerator.recursive(rng, "pb", "pa", vt, ret, 8, false, small));
      helpers.add(a.method());
      helpers.add(b.method());
      callees.add(new Callee("pa", List.of(vt, Type.INT), ret, a.cost() + b.cost(), 8));
    }

    List<Method> methods = new ArrayList<>();
    Map<String, String> byMethod = new LinkedHashMap<>();
    for (int j = 0; j < FOCUSED; j++) {
      String f = foci.get(j);
      String name = "m" + j;
      Built built = bounded(small, () -> Histogram.BINS.contains(f) ? FlowGenerator.plain(rng, name, f, callees, !small) : FlowGenerator.flow(rng, name, f, true, callees, FlowGenerator.LIMIT, null, small));
      methods.add(built.method());
      byMethod.put(name, f);
    }
    methods.add(bounded(small, () -> FlowGenerator.flow(rng, "m3", ProgramGenerator.BOOL_METHOD, true, callees, FlowGenerator.LIMIT, null, small)).method());
    byMethod.put("m3", ProgramGenerator.BOOL_METHOD);
    for (Method h : helpers) {
      methods.add(h);
      byMethod.put(h.name(), "helper");
    }
    Program p = new Program(String.format("G%04d", index), methods);
    Histogram check = new Histogram(true);
    check.add(p);
    for (String f : foci) {
      if (check.counts().get(f) == 0) {
        throw new IllegalStateException("generator bug: the focus " + f + " is missing from program " + index);
      }
    }
    return new Composed(p, byMethod);
  }

  /**
   * In feature set m3 ({@code small} false), a method that {@code kotlinc} may not optimize ({@link MethodSize}) is made again, with the
   * draws that follow in the program's stream: the programs that have no such method are what they were. Feature set m2 is not bounded, so
   * that its programs are what they were (the M3-T4a reviewer set reads seed 7 of it, decision "M3-T8b").
   */
  private static Built bounded(boolean small, Supplier<Built> make) {
    for (int attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
      Built b = make.get();
      if (small || MethodSize.fits(b.method(), true, true)) {
        return b;
      }
    }
    throw new IllegalStateException("generator bug: " + MAX_ATTEMPTS + " methods in a row too large for kotlinc to optimize");
  }

  private static void helper(Rng rng, String name, Type ret, List<Method> helpers, List<Callee> callees, boolean small) {
    Built b = bounded(small, () -> FlowGenerator.flow(rng, name, "helper", false, List.copyOf(callees), HELPER_LIMIT, ret, small));
    helpers.add(b.method());
    callees.add(new Callee(name, FlowGenerator.paramTypes(b.method()), b.method().ret(), b.cost(), 0));
  }
}
