package achates.gen;

import achates.gen.Ast.AndAnd;
import achates.gen.Ast.Assign;
import achates.gen.Ast.Bin;
import achates.gen.Ast.Break;
import achates.gen.Ast.Call;
import achates.gen.Ast.Cmp;
import achates.gen.Ast.Cond;
import achates.gen.Ast.Const;
import achates.gen.Ast.Continue;
import achates.gen.Ast.Decl;
import achates.gen.Ast.DoWhile;
import achates.gen.Ast.Eval;
import achates.gen.Ast.Expr;
import achates.gen.Ast.For;
import achates.gen.Ast.Group;
import achates.gen.Ast.IInc;
import achates.gen.Ast.If;
import achates.gen.Ast.Method;
import achates.gen.Ast.Op;
import achates.gen.Ast.OrOr;
import achates.gen.Ast.Param;
import achates.gen.Ast.Rel;
import achates.gen.Ast.Return;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Store;
import achates.gen.Ast.Switch;
import achates.gen.Ast.Type;
import achates.gen.Ast.Var;
import achates.gen.Ast.While;
import achates.verify.Rng;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.function.Function;

/**
 * The methods of M2's feature set: conditions, loops, switches, calls and recursion over {@link ProgramGenerator}'s
 * expressions. What keeps them safe to run:
 *
 * <ul>
 *   <li><b>Every method ends on every input.</b> A loop counts with a counter that no statement writes (it is
 *       <em>frozen</em>) up to a constant, and a {@code continue} cannot skip the step: a {@code for} has its step in the header, a
 *       {@code while} and a {@code do} step first thing in the body. Recursion carries a depth counter that it decrements, and
 *       stops when the counter is not in {@code 1..LIMIT}, so a start above the limit returns at once. Calls go to methods
 *       made earlier, or to the recursive helpers.
 *   <li><b>The work is bounded.</b> A statement costs one unit per time it runs; a loop multiplies the cost of its body by
 *       the bound; a call costs what the callee costs. A method stops adding statements at {@link #limit} units.
 *   <li><b>The model can build it.</b> Methods that hold a loop or recursion, and the methods they call, use constants in 0 to
 *       1000 and shift counts below 70 ({@link ProgramGenerator#small}): D2's {@code partial_fixpoint} does not build a
 *       recursive function that divides by a variable plus a large constant (docs/notes/emitter-m2.md, "M2-S3").
 *   <li><b>The jumps are written by {@code javac}.</b> No jump lands on the next instruction (where javac writes none) because a
 *       loop body, and the last group of a switch, end with a plain statement.
 * </ul>
 */
final class FlowGenerator extends ProgramGenerator {
  /** The cost of a method, in units of work; a unit is a few instructions of the model, some 400 ns each. */
  static final int LIMIT = 1500;
  /** The deepest nesting of {@code if}, loops and switches the random statements make (a template may go deeper). */
  private static final int MAX_DEPTH = 3;

  /** A method of the class that others may call: its parameters, its result, the cost of one call, and, for a recursive one, the greatest depth it recurses to. */
  record Callee(String name, List<Type> params, Type ret, long cost, int depthLimit) {
    boolean recursive() {
      return depthLimit > 0;
    }
  }

  /** A built method and the cost of one call. */
  record Built(Method method, long cost) {}

  private enum Kind { FOR_UP, FOR_DOWN, FOR_LONG, WHILE, DO, WHILE_TRUE }

  /** What a template asks a loop to hold. */
  private static final class LoopSpec {
    Kind kind;
    /** Initial counter at or past the bound: the loop does not run. */
    boolean zero;
    /** Jumps to put in the body: "break", "continue", "return", or "labeled-break", "labeled-continue" (to {@link #target}). */
    List<String> jumps = new ArrayList<>();
    Frame target;
    /** A loop inside, made from the frame of this one. */
    Function<Frame, LoopSpec> inner;
    boolean withSwitch;
  }

  /** A loop or switch that is being written, for {@code break} and {@code continue}. */
  private static final class Frame {
    final boolean loop;
    final String label;
    boolean used;

    Frame(boolean loop, String label) {
      this.loop = loop;
      this.label = label;
    }
  }

  private final List<Callee> callees;
  private final boolean loopsAllowed;
  private final long limit;
  private final Deque<Frame> frames = new ArrayDeque<>();
  private final List<String> marks = new ArrayList<>();
  private long mult = 1;
  private long spent;
  private int counters;
  private int labelCount;
  private int exprDepth;
  /** The result type asked for, or null: any. */
  private Type wantRet;
  /** Set while a method is built by {@link #flowMethod}: the statements are M2's, not M1's. */
  private boolean inFlow;

  private FlowGenerator(Rng rng, List<Callee> callees, boolean loopsAllowed, long limit) {
    super(rng);
    this.callees = callees;
    this.loopsAllowed = loopsAllowed;
    this.limit = limit;
  }

  @Override
  Histogram newCheck() {
    return new Histogram(true);
  }

  // ---- entry points -------------------------------------------------------------------------------------------

  /**
   * A method in M1's style that has a focus of M1's bins: straight statements, now with {@code if}s, conditional expressions
   * and calls, and any constants. It holds no loop and nothing calls it, so it cannot be in a cycle.
   */
  static Built plain(Rng rng, String name, String focus, List<Callee> callees) {
    return plain(rng, name, focus, callees, false);
  }

  /** As above; {@code noNestedAssigns}: feature set m3 (see {@link ProgramGenerator#noNestedAssigns}). */
  static Built plain(Rng rng, String name, String focus, List<Callee> callees, boolean noNestedAssigns) {
    FlowGenerator g = new FlowGenerator(rng, callees, false, LIMIT);
    g.noNestedAssigns = noNestedAssigns;
    Method m = g.method(name, focus);
    return new Built(m, g.spent + 1);
  }

  /** A method of M2's bins (or a helper, whose {@code focus} is {@link ProgramGenerator#BOOL_METHOD} or "helper"), small constants, loops allowed. */
  static Built flow(Rng rng, String name, String focus, boolean entry, List<Callee> callees, long limit, Type wantRet) {
    return flow(rng, name, focus, entry, callees, limit, wantRet, true);
  }

  /** As above; {@code small} false is feature set m3: constants of any size, shift counts of any value (decision "M3-T8"). */
  static Built flow(Rng rng, String name, String focus, boolean entry, List<Callee> callees, long limit, Type wantRet, boolean small) {
    FlowGenerator g = new FlowGenerator(rng, callees, true, limit);
    g.small = small;
    g.noNestedAssigns = !small;
    g.wantRet = wantRet;
    Method m = g.flowMethod(name, focus, entry);
    return new Built(m, g.spent + 1);
  }

  /**
   * A recursive helper: {@code (T a, int b)} where {@code b} is the depth counter. {@code partner} is the other method of a
   * mutually recursive pair, else null (the method calls itself). It returns at once unless {@code 1 <= b <= limit}, and
   * calls with {@code b - 1}.
   */
  static Built recursive(Rng rng, String name, String partner, Type valueType, Type ret, int limit, boolean branching) {
    return recursive(rng, name, partner, valueType, ret, limit, branching, true);
  }

  static Built recursive(Rng rng, String name, String partner, Type valueType, Type ret, int limit, boolean branching, boolean small) {
    FlowGenerator g = new FlowGenerator(rng, List.of(), false, LIMIT);
    g.small = small;
    g.noNestedAssigns = !small;
    g.inFlow = true;
    g.resultType = ret;
    g.addParam(valueType);
    g.addParam(Type.INT);
    Var a = g.vars.get(0);
    Var depth = g.vars.get(1);
    g.frozen.add(depth.name());
    String callee = partner == null ? name : partner;
    Expr guard = new OrOr(new Rel(Cmp.LE, depth, new Const(Type.INT, 0)), new Rel(Cmp.GT, depth, new Const(Type.INT, limit)));
    g.body.add(new If(guard, List.of(new Return(g.gen(ret, 2, true, Set.of()))), List.of()));
    if (g.rng.chance(50)) {
      g.statement1();
    }
    Expr down = new Bin(Op.SUB, depth, new Const(Type.INT, 1));
    Expr first = new Call(callee, List.of(g.gen(valueType, 1, true, g.all()), down), ret);
    Expr result = first;
    if (branching) {
      Expr second = new Call(callee, List.of(g.gen(valueType, 1, true, g.all()), down), ret);
      result = new Bin(g.pickOp(), first, second);
    }
    if (g.rng.chance(60)) {
      result = new Bin(g.pickOp(), result, g.gen(ret, 1, true, g.all()));
    }
    g.body.add(new Return(result));
    long calls = branching ? (1L << (limit + 1)) : limit + 1;
    Method m = new Method(name, List.copyOf(g.params), ret, List.copyOf(g.body), List.of("tricky:recursion-bounded"), false);
    return new Built(m, 12 * calls);
  }

  private Op pickOp() {
    return rng.pick(List.of(Op.ADD, Op.SUB, Op.XOR, Op.AND, Op.OR, Op.MUL));
  }

  /** One plain statement in the body (a declaration, an assignment, an {@code iinc}). */
  private void statement1() {
    super.statement();
  }

  // ---- methods ------------------------------------------------------------------------------------------------

  /** A helper has no {@code boolean} parameter: the lifter refuses a call to a callee with one (ir-spec L19), so only entry methods have them. */
  private Method flowMethod(String name, String focus, boolean entry) {
    inFlow = true;
    boolMethod = false;
    int n = 1 + rng.nextInt(3);
    for (int i = 0; i < n; i++) {
      addParam(entry && rng.chance(15) ? Type.BOOL : rng.chance(55) ? Type.INT : Type.LONG);
    }
    if (params.stream().noneMatch(p -> p.type() != Type.BOOL)) {
      addParam(rng.chance(50) ? Type.INT : Type.LONG);
    }
    resultType = wantRet != null ? wantRet : focus.equals(BOOL_METHOD) ? Type.BOOL : rng.chance(50) ? Type.INT : rng.chance(70) ? Type.LONG : Type.BOOL;
    int before = rng.nextInt(3);
    for (int i = 0; i < before; i++) {
      flowStatement(0, false);
    }
    template(focus);
    int after = rng.nextInt(3);
    for (int i = 0; i < after && room() && Flow.completes(body); i++) {
      flowStatement(0, false);
    }
    if (Flow.completes(body)) {
      body.add(new Return(gen(resultType, 3, true, Set.of())));
    }
    Method m = new Method(name, List.copyOf(params), resultType, List.copyOf(body), List.copyOf(marks), entry);
    if (!focus.equals(BOOL_METHOD) && !focus.equals("helper") && !focus.startsWith("tricky:recursion")) {
      Histogram check = newCheck();
      check.add(m);
      if (check.counts().get(focus) == 0) {
        throw new IllegalStateException("generator bug: the focus " + focus + " is missing from " + name);
      }
    }
    return m;
  }

  /** M1's statement, and in a method of M1's style an {@code if} now and then. */
  @Override
  void statement() {
    if (!inFlow && rng.chance(25)) {
      body.add(genIf(0));
      spend(2);
    } else {
      super.statement();
    }
  }

  // ---- bookkeeping --------------------------------------------------------------------------------------------

  private void spend(long units) {
    spent += units * mult;
  }

  private boolean room() {
    return spent < limit;
  }

  /** Every variable in scope: the set an expression of a condition must not assign. */
  Set<String> all() {
    Set<String> out = new HashSet<>();
    for (Var v : vars) {
      out.add(v.name());
    }
    return out;
  }

  // ---- expressions --------------------------------------------------------------------------------------------

  @Override
  Expr extra(Type t, int depth, boolean mustVar, Set<String> forbidden) {
    if (exprDepth >= 3) {
      return null;
    }
    int r = rng.nextInt(100);
    exprDepth++;
    try {
      if (t == Type.BOOL) {
        return r < 55 ? boolCond(Math.min(depth, 2)) : null;
      }
      Expr e = null;
      if (r < 8) {
        e = new Cond(boolCond(1), gen(t, depth - 1, false, all()), gen(t, depth - 1, false, all()));
      } else if (r < 14) {
        e = callOf(t);
      }
      return e != null && (!mustVar || e.hasVar()) ? e : null;
    } finally {
      exprDepth--;
    }
  }

  /** A boolean that is a test: a relation, a short-circuit of tests, a boolean variable. */
  Expr boolCond(int depth) {
    if (!hasNumeric()) {
      return rng.pick(varsOf(Type.BOOL)); // a method of booleans only: no relation to write
    }
    int r = rng.nextInt(100);
    if (depth >= 2 && r < 30) {
      Expr l = boolCond(depth - 1);
      Expr rr = boolCond(depth - 1);
      return rng.chance(50) ? new AndAnd(l, rr) : new OrOr(l, rr);
    }
    if (r < 40 && !varsOf(Type.BOOL).isEmpty()) {
      return rng.pick(varsOf(Type.BOOL));
    }
    if (r < 46) {
      Expr c = callOf(Type.BOOL);
      if (c != null) {
        return c;
      }
    }
    return rel();
  }

  private boolean hasNumeric() {
    return canRead(Type.INT);
  }

  /** {@code l op r} on two ints or two longs, with a variable on the left and on the right a variable, a literal or 0. */
  Rel rel() {
    Type t = rng.chance(35) ? Type.LONG : Type.INT;
    return relOf(t, Cmp.values()[rng.nextInt(Cmp.values().length)], rng.nextInt(100));
  }

  private Rel relOf(Type t, Cmp op, int r) {
    Expr l = gen(t, 1, true, all());
    Expr right = r < 15 ? new Const(t, 0) : r < 35 ? constant(t) : gen(t, 1, true, all());
    return new Rel(op, l, right);
  }

  /** A call of a method that returns {@code t} (or an int or long, converted), or null when none can be called here for the cost. */
  private Expr callOf(Type t) {
    List<Callee> fit = new ArrayList<>();
    for (Callee c : callees) {
      boolean typeOk = t == Type.BOOL ? c.ret() == Type.BOOL : c.ret() != Type.BOOL;
      if (typeOk && affordable(c)) {
        fit.add(c);
      }
    }
    if (fit.isEmpty()) {
      return null;
    }
    Callee c = rng.pick(fit);
    Call call = callTo(c);
    spend(1 + c.cost());
    return c.ret() == t ? call : new Ast.Conv(t, call);
  }

  private boolean affordable(Callee c) {
    return spent + mult * (1 + c.cost()) <= limit;
  }

  private Call callTo(Callee c) {
    List<Expr> args = new ArrayList<>();
    for (int i = 0; i < c.params().size(); i++) {
      Type pt = c.params().get(i);
      if (c.recursive() && i == c.params().size() - 1) {
        args.add(new Const(Type.INT, 1 + rng.nextInt(c.depthLimit())));
      } else {
        args.add(gen(pt, 1, false, all()));
      }
    }
    return new Call(c.name(), args, c.ret());
  }

  // ---- statements ---------------------------------------------------------------------------------------------

  /** A plain statement; in the groups of a switch no declaration (the scope is the whole switch). */
  private void plainStatement(boolean noDecl) {
    if (!noDecl) {
      super.statement();
      return;
    }
    List<Var> targets = writable();
    Var v = rng.pick(targets);
    if (v.type() == Type.INT && rng.chance(30)) {
      body.add(new IInc(v.name(), iincDelta()));
    } else {
      body.add(new Store(new Assign(v.name(), gen(v.type(), 2, false, all()))));
    }
  }

  /** The statements of a nested block: scoped, at least one, ending where a statement cannot be reached. */
  private List<Stmt> block(int depth, int n, boolean noDecl) {
    return block(depth, n, noDecl, false);
  }

  /** {@code tail}: ends with a plain statement, so that the code after the block is reached by falling through (javac writes the {@code goto} over an else only then). */
  private List<Stmt> block(int depth, int n, boolean noDecl, boolean tail) {
    List<Stmt> saved = body;
    body = new ArrayList<>();
    int mark = vars.size();
    for (int i = 0; i < n && room(); i++) {
      flowStatement(depth, noDecl);
      if (!Flow.completes(body)) {
        break;
      }
    }
    if (body.isEmpty() || (tail && !(body.get(body.size() - 1) instanceof Ast.Decl || body.get(body.size() - 1) instanceof Store || body.get(body.size() - 1) instanceof IInc))) {
      plainStatement(noDecl);
      spend(1);
    }
    List<Stmt> out = body;
    body = saved;
    while (vars.size() > mark) {
      vars.remove(vars.size() - 1);
    }
    return out;
  }

  private void flowStatement(int depth, boolean noDecl) {
    int r = rng.nextInt(100);
    if (r < 28 || !room()) {
      plainStatement(noDecl);
      spend(1);
    } else if (r < 46 && depth < MAX_DEPTH) {
      body.add(genIf(depth));
    } else if (r < 58 && loopsAllowed && depth < MAX_DEPTH) {
      addLoop(depth, new LoopSpec(), noDecl);
    } else if (r < 66 && depth < MAX_DEPTH && hasNumeric()) {
      body.add(genSwitch(depth, null));
    } else if (r < 74 && !callees.isEmpty()) {
      callStatement(noDecl);
    } else if (r < 84 && !frames.isEmpty()) {
      body.add(jumpIf());
    } else if (r < 90) {
      body.add(returnIf());
    } else {
      plainStatement(noDecl);
      spend(1);
    }
  }

  private If genIf(int depth) {
    Expr c = boolCond(2);
    spend(2);
    List<Stmt> then = block(depth + 1, 1 + rng.nextInt(3), false);
    List<Stmt> otherwise = List.of();
    int r = rng.nextInt(100);
    if (r < 45) {
      otherwise = block(depth + 1, 1 + rng.nextInt(3), false);
    } else if (r < 60 && depth < MAX_DEPTH) {
      otherwise = List.of(genIf(depth + 1));
    }
    return new If(c, then, otherwise);
  }

  private void callStatement(boolean noDecl) {
    List<Callee> fit = callees.stream().filter(this::affordable).toList();
    if (fit.isEmpty()) {
      plainStatement(noDecl);
      spend(1);
      return;
    }
    Callee c = rng.pick(fit);
    Call call = callTo(c);
    spend(1 + c.cost());
    int r = rng.nextInt(100);
    if (r < 50 || noDecl) {
      body.add(new Eval(call));
    } else {
      declare(c.ret(), call);
    }
  }

  private If returnIf() {
    spend(1);
    return new If(boolCond(1), List.of(new Return(gen(resultType, 2, false, all()))), List.of());
  }

  /** {@code if (c) break;}, {@code if (c) continue;}, or a labeled one to an outer loop. */
  private If jumpIf() {
    spend(1);
    Frame innermost = frames.peek();
    List<Frame> outer = new ArrayList<>();
    for (Frame f : frames) {
      if (f.loop && f != innermost) {
        outer.add(f);
      }
    }
    boolean inLoop = frames.stream().anyMatch(f -> f.loop);
    int r = rng.nextInt(100);
    Stmt jump;
    if (r < 35 || (!inLoop && outer.isEmpty())) {
      jump = new Break(null);
    } else if (r < 60 && inLoop) {
      jump = new Continue(null);
    } else if (!outer.isEmpty()) {
      Frame target = rng.pick(outer);
      target.used = true;
      jump = rng.chance(50) ? new Break(target.label) : new Continue(target.label);
    } else {
      jump = new Break(null);
    }
    return new If(boolCond(1), List.of(jump), List.of());
  }

  // ---- loops --------------------------------------------------------------------------------------------------

  private int pickBound(long maxIterations) {
    int r = rng.nextInt(100);
    int b = r < 55 ? 1 + rng.nextInt(6) : r < 85 ? 7 + rng.nextInt(30) : r < 97 ? 37 + rng.nextInt(150) : 187 + rng.nextInt(300);
    return (int) Math.max(1, Math.min(b, maxIterations));
  }

  /** Adds a loop, and the declaration of its counter when the loop is a {@code while} or a {@code do}, to the current body. */
  private void addLoop(int depth, LoopSpec spec, boolean noDecl) {
    Kind kind = spec.kind != null ? spec.kind : Kind.values()[rng.nextInt(Kind.values().length)];
    long maxIterations = Math.max(1, (limit - spent) / (mult * 6));
    int bound = spec.zero ? rng.nextInt(10) : pickBound(maxIterations);
    long iterations = Math.max(1, bound);
    String name = "k" + counters++;
    boolean isLong = kind == Kind.FOR_LONG;
    Type ct = isLong ? Type.LONG : Type.INT;
    Var counter = new Var(ct, name);
    Frame frame = new Frame(true, "L" + labelCount++);
    List<Stmt> prefix = new ArrayList<>();

    long savedMult = mult;
    mult *= iterations;
    spend(3);
    vars.add(counter);
    frozen.add(name);
    frames.push(frame);
    List<Stmt> inner = loopBody(depth, spec, frame);
    frames.pop();
    frozen.remove(name);
    vars.remove(counter);
    mult = savedMult;

    String label = frame.used ? frame.label : null;
    Expr test = new Rel(Cmp.LT, counter, new Const(ct, bound));
    if (!isLong && kind != Kind.FOR_DOWN && !spec.zero && rng.chance(25)) {
      test = new AndAnd(test, boolCond(1));
    }
    Stmt loop;
    switch (kind) {
      case FOR_UP -> {
        int step = rng.chance(70) ? 1 : 1 + rng.nextInt(3);
        long start = spec.zero ? bound + rng.nextInt(4) : 0;
        loop = new For(label, List.of(new Decl(ct, name, new Const(ct, start))), test, List.of(new IInc(name, step)), inner);
        if (spec.zero) {
          marks.add("tricky:loop-zero-iterations");
        }
      }
      case FOR_DOWN -> {
        int step = rng.chance(70) ? 1 : 1 + rng.nextInt(3);
        Stmt down = new Store(new Assign(name, new Bin(Op.SUB, counter, new Const(ct, step))));
        loop = new For(label, List.of(new Decl(ct, name, new Const(ct, bound))), new Rel(Cmp.GT, counter, new Const(ct, 0)), List.of(down), inner);
      }
      case FOR_LONG -> {
        Stmt step = new Store(new Assign(name, new Bin(Op.ADD, counter, new Const(Type.LONG, 1))));
        loop = new For(label, List.of(new Decl(ct, name, new Const(ct, 0))), test, List.of(step), inner);
      }
      case WHILE -> {
        prefix.add(new Decl(ct, name, new Const(ct, 0)));
        List<Stmt> body = new ArrayList<>();
        body.add(new IInc(name, 1));
        body.addAll(inner);
        loop = new While(label, test, body);
      }
      case DO -> {
        prefix.add(new Decl(ct, name, new Const(ct, 0)));
        List<Stmt> body = new ArrayList<>();
        body.add(new IInc(name, 1));
        body.addAll(inner);
        loop = new DoWhile(label, body, test);
      }
      case WHILE_TRUE -> {
        prefix.add(new Decl(ct, name, new Const(ct, 0)));
        List<Stmt> body = new ArrayList<>();
        body.add(new IInc(name, 1));
        body.add(new If(new Rel(Cmp.GT, counter, new Const(ct, bound)), List.of(new Break(null)), List.of()));
        body.addAll(inner);
        loop = new While(label, null, body);
      }
      default -> throw new IllegalStateException();
    }
    if (noDecl && !prefix.isEmpty()) {
      List<Stmt> wrapped = new ArrayList<>(prefix);
      wrapped.add(loop);
      body.add(new Ast.Block(wrapped));
    } else {
      body.addAll(prefix);
      body.add(loop);
    }
  }

  /** The body of a loop: random statements, what the template asked for, and a plain statement to end on. */
  private List<Stmt> loopBody(int depth, LoopSpec spec, Frame frame) {
    List<Stmt> saved = body;
    body = new ArrayList<>();
    int mark = vars.size();
    // What the template asked for is made first: its tests read only what is in scope at the start of the body.
    List<If> forced = new ArrayList<>();
    for (String j : spec.jumps) {
      forced.add(forcedJump(j, spec));
    }
    if (spec.inner != null) {
      addLoop(depth + 1, spec.inner.apply(frame), false);
    }
    int n = 1 + rng.nextInt(3);
    for (int i = 0; i < n && room(); i++) {
      flowStatement(depth + 1, false);
      if (!Flow.completes(body)) {
        break;
      }
    }
    if (spec.withSwitch) {
      body.add(genSwitch(depth + 1, null));
    }
    for (If jump : forced) {
      body.add(rng.nextInt(body.size() + 1), jump);
    }
    plainStatement(false);
    spend(1);
    List<Stmt> out = body;
    body = saved;
    while (vars.size() > mark) {
      vars.remove(vars.size() - 1);
    }
    return out;
  }

  private If forcedJump(String kind, LoopSpec spec) {
    spend(1);
    Stmt jump;
    switch (kind) {
      case "break" -> jump = new Break(null);
      case "continue" -> jump = new Continue(null);
      case "labeled-break" -> {
        spec.target.used = true;
        jump = new Break(spec.target.label);
      }
      case "labeled-continue" -> {
        spec.target.used = true;
        jump = new Continue(spec.target.label);
      }
      case "return" -> jump = new Return(gen(resultType, 2, false, all()));
      default -> throw new IllegalStateException(kind);
    }
    return new If(boolCond(1), List.of(jump), List.of());
  }

  // ---- switches -----------------------------------------------------------------------------------------------

  private enum SwitchKind { DENSE, SPARSE, FALL }

  /** A {@code switch} on an int; {@code kind} null chooses. */
  private Stmt genSwitch(int depth, SwitchKind kind) {
    boolean dense = kind == SwitchKind.DENSE || kind == SwitchKind.FALL || (kind == null && rng.chance(55));
    Expr x = gen(Type.INT, 1, true, all());
    List<Long> labels = new ArrayList<>();
    Expr selector;
    if (dense) {
      int n = 3 + rng.nextInt(5);
      long first = rng.nextInt(3);
      for (int i = 0; i < n; i++) {
        labels.add(first + i);
      }
      selector = new Bin(Op.AND, x, new Const(Type.INT, rng.chance(60) ? 7 : 15));
    } else {
      int shift = 4 + rng.nextInt(3);
      int n = 3 + rng.nextInt(3);
      List<Integer> js = new ArrayList<>(List.of(0, 1, 2, 3, 4, 5, 6, 7));
      List<Long> picked = new ArrayList<>();
      for (int i = 0; i < n; i++) {
        picked.add((long) js.remove(rng.nextInt(js.size())) << shift);
      }
      picked.sort(Long::compare);
      labels.addAll(picked);
      selector = new Bin(Op.SHL, new Bin(Op.AND, x, new Const(Type.INT, 7)), new Const(Type.INT, shift));
    }
    // Groups of one or two labels.
    List<List<Long>> grouped = new ArrayList<>();
    for (int i = 0; i < labels.size(); ) {
      int take = rng.chance(20) && i + 1 < labels.size() ? 2 : 1;
      grouped.add(new ArrayList<>(labels.subList(i, i + take)));
      i += take;
    }
    boolean hasDefault = rng.chance(55);
    int defaultAt = hasDefault ? (rng.chance(60) ? grouped.size() : rng.nextInt(grouped.size() + 1)) : -1;
    List<Group> groups = new ArrayList<>();
    int total = grouped.size() + (hasDefault ? 1 : 0);
    boolean inLoop = frames.stream().anyMatch(f -> f.loop);
    boolean fell = false;
    Frame frame = new Frame(false, "S" + labelCount++);
    frames.push(frame);
    spend(2 + total);
    int index = 0;
    int next = 0;
    while (index < total) {
      boolean isDefaultGroup = hasDefault && index == defaultAt;
      List<Long> ls = isDefaultGroup ? List.of() : grouped.get(next++);
      boolean last = index == total - 1;
      List<Stmt> groupBody = new ArrayList<>(block(depth + 1, 1 + rng.nextInt(2), true));
      if (!last) {
        int r = rng.nextInt(100);
        boolean mustFall = kind == SwitchKind.FALL && !fell;
        if (mustFall || r < 15) {
          fell = true; // falls into the next group
        } else if (r < 80) {
          groupBody.add(new Break(null));
        } else if (r < 88) {
          groupBody.add(new Return(gen(resultType, 2, false, all())));
        } else if (inLoop) {
          groupBody.add(new Continue(null));
        } else {
          groupBody.add(new Break(null));
        }
      }
      groups.add(new Group(ls, isDefaultGroup, groupBody));
      index++;
    }
    frames.pop();
    return new Switch(selector, groups);
  }

  // ---- templates: what each bin asks for ----------------------------------------------------------------------

  private List<Stmt> arm() {
    return block(1, 1 + rng.nextInt(2), false);
  }

  private List<Stmt> maybeElse() {
    return rng.chance(50) ? arm() : List.of();
  }

  private void template(String focus) {
    if (focus.equals(BOOL_METHOD) || focus.equals("helper")) {
      return;
    }
    spend(3);
    switch (focus) {
      case "LCMP" -> body.add(new If(relOf(Type.LONG, Cmp.values()[rng.nextInt(6)], rng.nextInt(100)), arm(), maybeElse()));
      case "GOTO" -> body.add(new If(boolCond(1), block(1, 1 + rng.nextInt(2), false, true), block(1, 1 + rng.nextInt(2), false, true)));
      case "TABLESWITCH" -> body.add(genSwitch(0, SwitchKind.DENSE));
      case "LOOKUPSWITCH" -> body.add(genSwitch(0, SwitchKind.SPARSE));
      case "INVOKESTATIC" -> callTemplate(callees);
      case "POP" -> callTemplate(callees.stream().filter(c -> c.ret() != Type.LONG && !c.recursive()).toList());
      case "POP2" -> callTemplate(callees.stream().filter(c -> c.ret() == Type.LONG && !c.recursive()).toList());
      case "tricky:ternary@int" -> declare(Type.INT, new Cond(boolCond(1), gen(Type.INT, 1, false, all()), gen(Type.INT, 1, false, all())));
      case "tricky:ternary@long" -> declare(Type.LONG, new Cond(boolCond(1), gen(Type.LONG, 1, false, all()), gen(Type.LONG, 1, false, all())));
      case "tricky:short-circuit-and" -> body.add(new If(new AndAnd(rel(), rel()), arm(), maybeElse()));
      case "tricky:short-circuit-or" -> body.add(new If(new OrOr(rel(), rel()), arm(), maybeElse()));
      case "tricky:labeled-break", "tricky:labeled-continue" -> {
        String jump = focus.equals("tricky:labeled-break") ? "labeled-break" : "labeled-continue";
        LoopSpec outer = new LoopSpec();
        outer.inner = frame -> {
          LoopSpec in = new LoopSpec();
          in.target = frame;
          in.jumps.add(jump);
          return in;
        };
        addLoop(0, outer, false);
      }
      case "tricky:return-in-nested-loops" -> {
        LoopSpec outer = new LoopSpec();
        outer.inner = frame -> {
          LoopSpec in = new LoopSpec();
          in.jumps.add("return");
          return in;
        };
        addLoop(0, outer, false);
      }
      case "tricky:do-while" -> loopOf(Kind.DO);
      case "tricky:while-true-break" -> loopOf(Kind.WHILE_TRUE);
      case "tricky:for-break-continue" -> {
        LoopSpec spec = new LoopSpec();
        spec.kind = rng.chance(50) ? Kind.FOR_UP : Kind.FOR_DOWN;
        spec.jumps.add("break");
        spec.jumps.add("continue");
        addLoop(0, spec, false);
      }
      case "tricky:loop-zero-iterations" -> {
        LoopSpec spec = new LoopSpec();
        spec.kind = Kind.FOR_UP;
        spec.zero = true;
        addLoop(0, spec, false);
      }
      case "tricky:switch-dense" -> body.add(genSwitch(0, SwitchKind.DENSE));
      case "tricky:switch-sparse" -> body.add(genSwitch(0, SwitchKind.SPARSE));
      case "tricky:switch-fallthrough" -> body.add(genSwitch(0, SwitchKind.FALL));
      case "tricky:switch-in-loop" -> {
        LoopSpec spec = new LoopSpec();
        spec.withSwitch = true;
        addLoop(0, spec, false);
      }
      case "tricky:recursion-direct", "tricky:recursion-bounded", "tricky:recursion-mutual" -> {
        List<Callee> rec = callees.stream().filter(Callee::recursive).toList();
        Callee c = rng.pick(rec);
        declare(c.ret(), callTo(c));
        spend(1 + c.cost());
      }
      case "tricky:nesting-over-bound" -> nesting();
      case "pitfall:bool-from-int" -> boolFromInt();
      case "pitfall:loop-counter-overflow@int" -> counterOverflow();
      default -> {
        if (focus.startsWith("IF_ICMP")) {
          Cmp c = Cmp.valueOf(focus.substring("IF_ICMP".length()));
          body.add(new If(new Rel(c.negate(), gen(Type.INT, 1, true, all()), gen(Type.INT, 1, true, all())), arm(), maybeElse()));
        } else if (focus.startsWith("IF")) {
          Cmp c = Cmp.valueOf(focus.substring("IF".length()));
          body.add(new If(new Rel(c.negate(), gen(Type.INT, 1, true, all()), new Const(Type.INT, 0)), arm(), maybeElse()));
        } else {
          throw new IllegalStateException("no template for the focus " + focus);
        }
      }
    }
  }

  private void loopOf(Kind kind) {
    LoopSpec spec = new LoopSpec();
    spec.kind = kind;
    addLoop(0, spec, false);
  }

  private void callTemplate(List<Callee> from) {
    List<Callee> fit = from.stream().filter(c -> !c.recursive()).toList();
    if (fit.isEmpty()) {
      throw new IllegalStateException("generator bug: no method to call for the focus");
    }
    Callee c = rng.pick(fit);
    body.add(new Eval(callTo(c)));
    spend(1 + c.cost());
    if (rng.chance(50)) {
      declare(c.ret(), callTo(c));
      spend(1 + c.cost());
    }
  }

  /** An {@code else if} chain, or nested {@code if}s, 34 to 39 levels deep: past the 32 levels of statements of the IR. */
  private void nesting() {
    int levels = 34 + rng.nextInt(6);
    Var x = declare(Type.INT, gen(Type.INT, 2, true, all()));
    Var acc = declare(Type.INT, gen(Type.INT, 1, false, all()));
    if (rng.chance(50)) {
      List<Stmt> chain = List.of(armOf(acc, levels));
      for (int i = levels - 1; i >= 0; i--) {
        chain = List.of(new If(new Rel(Cmp.EQ, x, new Const(Type.INT, i)), List.of(armOf(acc, i)), chain));
      }
      body.addAll(chain);
    } else {
      List<Stmt> inner = List.of(armOf(acc, levels));
      for (int i = levels - 1; i >= 0; i--) {
        List<Stmt> level = new ArrayList<>();
        level.add(armOf(acc, i));
        level.add(new If(new Rel(Cmp.NE, new Bin(Op.AND, x, new Const(Type.INT, 7)), new Const(Type.INT, i & 7)), inner, List.of()));
        level.add(armOf(acc, i + 100));
        inner = level;
      }
      body.addAll(inner);
    }
    spend(levels * 3L);
  }

  private static Stmt armOf(Var acc, int k) {
    return k % 2 == 0 ? new IInc(acc.name(), 1 + k % 5) : new Store(new Assign(acc.name(), new Bin(Op.ADD, acc, new Const(Type.INT, k + 1))));
  }

  /** A boolean from {@code x != 0} or {@code (x & 1) == 1}, and an int from the boolean. */
  private void boolFromInt() {
    Expr x = gen(Type.INT, 2, true, all());
    Expr test = rng.chance(50) ? new Rel(Cmp.NE, x, new Const(Type.INT, 0)) : new Rel(Cmp.EQ, new Bin(Op.AND, x, new Const(Type.INT, 1)), new Const(Type.INT, 1));
    Var b = declare(Type.BOOL, test);
    declare(Type.INT, new Cond(b, new Const(Type.INT, 1), new Const(Type.INT, 0)));
    marks.add("pitfall:bool-from-int");
  }

  /** A counter that starts at an int the method gets and runs past {@code MAX_VALUE} when that is near. */
  private void counterOverflow() {
    Var s = declare(Type.INT, gen(Type.INT, 1, true, all()));
    Var w = declare(Type.INT, s);
    Var hits = declare(Type.INT, new Const(Type.INT, 0));
    String k = "k" + counters++;
    int bound = 3 + rng.nextInt(18);
    Var kv = new Var(Type.INT, k);
    List<Stmt> inner = new ArrayList<>();
    inner.add(new IInc(w.name(), 1));
    inner.add(new Store(new Assign(hits.name(), new Bin(Op.ADD, hits, new Cond(new Rel(Cmp.LT, w, s), new Const(Type.INT, 1), new Const(Type.INT, 0))))));
    body.add(new For(null, List.of(new Decl(Type.INT, k, new Const(Type.INT, 0))), new Rel(Cmp.LT, kv, new Const(Type.INT, bound)), List.of(new IInc(k, 1)), inner));
    spend(3L * bound);
    marks.add("pitfall:loop-counter-overflow@int");
  }

  // ---- parameters of the callers' view ------------------------------------------------------------------------

  static List<Type> paramTypes(Method m) {
    List<Type> out = new ArrayList<>();
    for (Param p : m.params()) {
      out.add(p.type());
    }
    return out;
  }
}
