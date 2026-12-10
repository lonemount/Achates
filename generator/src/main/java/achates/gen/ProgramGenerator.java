package achates.gen;

import achates.gen.Ast.Assign;
import achates.gen.Ast.Bin;
import achates.gen.Ast.Const;
import achates.gen.Ast.Conv;
import achates.gen.Ast.Decl;
import achates.gen.Ast.Expr;
import achates.gen.Ast.IInc;
import achates.gen.Ast.Method;
import achates.gen.Ast.Neg;
import achates.gen.Ast.Op;
import achates.gen.Ast.Param;
import achates.gen.Ast.Program;
import achates.gen.Ast.Return;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Store;
import achates.gen.Ast.Type;
import achates.gen.Ast.Var;
import achates.verify.Rng;
import achates.verify.ScalarType;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Builds the random programs. A program is a class of {@value #METHODS_PER_PROGRAM} static methods; two of them have a
 * <em>focus</em>, one bin of {@link Histogram#BINS}, that the method is made to use (the third is a boolean method), so a run of enough programs has no zero
 * bin whatever the random draws were. The focus of method {@code j} of program {@code i} is bin
 * {@code (seed + 2 * i + j) mod n}, for j = 0 and 1; the rest of the method is random.
 *
 * <p>Two rules keep the bytecode predictable. No constant expression of the compiler appears (every operator has a
 * variable below it), so {@code javac} does not fold anything; and an assignment inside an expression never writes a
 * variable the expression has already read.
 */
class ProgramGenerator {
  static final int METHODS_PER_PROGRAM = 3;
  /** Methods 0 and 1 of a program have a focus bin; method 2 is a boolean method. */
  private static final int FOCUSED_PER_PROGRAM = 2;
  /** The focus of the boolean method: it forces no bin. */
  static final String BOOL_METHOD = "bool";
  private static final int MAX_PARAMS = 4;
  private static final String[] PARAM_NAMES = {"a", "b", "c", "d"};

  final Rng rng;
  final List<Param> params = new ArrayList<>();
  final List<Var> vars = new ArrayList<>();
  List<Stmt> body = new ArrayList<>();
  int locals;
  boolean boolMethod;
  /** The result type of the method being built. */
  Type resultType = Type.INT;
  /** Constants are 0 to 1000 and shift counts 0 to 69: M2's methods that hold a loop, or that one calls (see {@link FlowGenerator}). */
  boolean small;
  /**
   * No assignment used as a value inside the value of another (feature set m3): {@code kotlinc} 2.4.20 boxes a variable that an inline lambda inside an inline lambda
   * writes ({@code run { a = (run { a = 1; a } + 2); a }} makes a {@code Ref$IntRef}), which the lifter refuses ({@code UNSUPPORTED_INSN:new}).
   */
  boolean noNestedAssigns;
  private int inAssign;
  /** Variables an expression may read and no statement may write: the counters of loops. */
  final Set<String> frozen = new HashSet<>();

  ProgramGenerator(Rng rng) {
    this.rng = rng;
  }

  /** A histogram of the feature set of this run, to check that a method has its focus. */
  Histogram newCheck() {
    return new Histogram(false);
  }

  /** Hook of {@link FlowGenerator}: an expression of type {@code t} of M2's kinds, or null to go on with M1's. Draws nothing here. */
  Expr extra(Type t, int depth, boolean mustVar, Set<String> forbidden) {
    return null;
  }

  /** The focus of method {@code j} of program {@code index}. */
  static String focus(long seed, int index, int j) {
    if (j >= FOCUSED_PER_PROGRAM) {
      return BOOL_METHOD;
    }
    return Histogram.BINS.get((int) Math.floorMod(seed + (long) FOCUSED_PER_PROGRAM * index + j, (long) Histogram.BINS.size()));
  }

  static Program program(long seed, int index) {
    List<Method> methods = new ArrayList<>();
    Rng rng = Rng.forStream(seed, "program:" + index);
    for (int j = 0; j < METHODS_PER_PROGRAM; j++) {
      String focus = focus(seed, index, j);
      methods.add(new ProgramGenerator(rng).method("m" + j, focus));
    }
    return new Program(String.format("G%04d", index), methods);
  }

  // ---- methods ------------------------------------------------------------------------------------------------

  Method method(String name, String focus) {
    boolMethod = focus.equals("return:Z") || focus.equals("param:Z") || focus.equals(BOOL_METHOD);
    Type ret = signature(focus);
    resultType = ret;
    int statements = rng.nextInt(5);
    for (int i = 0; i < statements; i++) {
      statement();
    }
    Expr result = gen(ret, 3, rng.chance(85), Set.of());
    if (!boolMethod) {
      result = enforce(focus, ret, result);
    }
    body.add(new Return(result));
    Method m = new Method(name, List.copyOf(params), ret, List.copyOf(body));
    Histogram check = newCheck();
    check.add(m);
    if (!focus.equals(BOOL_METHOD) && check.counts().get(focus) == 0) {
      throw new IllegalStateException("generator bug: the focus " + focus + " is missing from " + name);
    }
    return m;
  }

  /** Chooses the parameters and the return type, and returns the return type. */
  private Type signature(String focus) {
    if (boolMethod) {
      int n = 1 + rng.nextInt(3);
      for (int i = 0; i < n; i++) {
        addParam(Type.BOOL);
      }
      if (rng.chance(25)) {
        addParam(rng.chance(50) ? Type.INT : Type.LONG);
      }
      return Type.BOOL;
    }
    int n = 1 + rng.nextInt(3);
    for (int i = 0; i < n; i++) {
      addParam(rng.chance(15) ? Type.BOOL : rng.chance(50) ? Type.INT : Type.LONG);
    }
    if (params.stream().noneMatch(p -> p.type() != Type.BOOL)) {
      addParam(rng.chance(50) ? Type.INT : Type.LONG);
    }
    switch (focus) {
      case "param:I", "ILOAD" -> ensureParam(Type.INT);
      case "param:J", "LLOAD" -> ensureParam(Type.LONG);
      default -> { }
    }
    return switch (focus) {
      case "IRETURN", "return:I" -> Type.INT;
      case "LRETURN", "return:J" -> Type.LONG;
      default -> rng.chance(50) ? Type.INT : Type.LONG;
    };
  }

  void addParam(Type t) {
    if (params.size() >= MAX_PARAMS) {
      return;
    }
    String name = null;
    for (String candidate : PARAM_NAMES) {
      if (params.stream().noneMatch(p -> p.name().equals(candidate))) {
        name = candidate;
        break;
      }
    }
    Param p = new Param(t, name);
    params.add(p);
    vars.add(new Var(t, p.name()));
  }

  /** Makes sure a parameter of type {@code t} exists, replacing the last one that can go when the list is full. */
  private void ensureParam(Type t) {
    if (params.stream().anyMatch(p -> p.type() == t)) {
      return;
    }
    if (params.size() >= MAX_PARAMS) {
      for (int i = params.size() - 1; i >= 0; i--) {
        Param p = params.get(i);
        long numeric = params.stream().filter(q -> q.type() != Type.BOOL).count();
        if (t == Type.BOOL && p.type() != Type.BOOL && numeric <= 1) {
          continue; // the method keeps a numeric parameter
        }
        params.remove(i);
        vars.removeIf(v -> v.name().equals(p.name()));
        break;
      }
    }
    addParam(t);
  }

  // ---- statements ---------------------------------------------------------------------------------------------

  /** One random statement; M2's generator overrides it to add control flow. */
  void statement() {
    int r = rng.nextInt(100);
    if (r < 40 || vars.isEmpty()) {
      Type t = randomType();
      Expr init = rng.chance(15) && hasTarget(t, Set.of()) ? assign(t, 2, Set.of()) : gen(t, 2, false, Set.of());
      declare(t, init);
    } else if (r < 65) {
      Var v = rng.pick(writable());
      body.add(new Store(new Assign(v.name(), gen(v.type(), 2, false, Set.of()))));
    } else if (r < 75) {
      List<Var> ints = writable(Type.INT);
      if (ints.isEmpty()) {
        declare(Type.INT, gen(Type.INT, 2, false, Set.of()));
      } else {
        body.add(new IInc(rng.pick(ints).name(), iincDelta()));
      }
    } else {
      Type t = randomType();
      List<Var> same = writable(t);
      if (same.size() < 2) {
        declare(t, gen(t, 2, false, Set.of()));
      } else {
        Var a = rng.pick(same);
        Var b;
        do {
          b = rng.pick(same);
        } while (b.name().equals(a.name()));
        body.add(new Store(new Assign(a.name(), new Assign(b.name(), gen(t, 2, false, Set.of())))));
      }
    }
  }

  private Type randomType() {
    return rng.chance(boolMethod ? 70 : 10) ? Type.BOOL : rng.chance(50) ? Type.INT : Type.LONG;
  }

  Var declare(Type t, Expr init) {
    Var v = new Var(t, "v" + locals++);
    body.add(new Decl(t, v.name(), init));
    vars.add(v);
    return v;
  }

  int iincDelta() {
    if (small) {
      return 1 + rng.nextInt(5); // never negative: a negative constant is large to the kernel (docs/notes/emitter-m2.md)
    }
    int p = rng.nextInt(100);
    int d = p < 60 ? rng.nextInt(11) - 5 : p < 80 ? rng.nextInt(256) - 128 : rng.nextInt(65536) - 32768;
    return d == 0 ? 1 : d;
  }

  /** The variables of type {@code t} a statement may write: all but the frozen ones. */
  List<Var> writable(Type t) {
    return varsOf(t).stream().filter(v -> !frozen.contains(v.name())).toList();
  }

  List<Var> writable() {
    return vars.stream().filter(v -> !frozen.contains(v.name())).toList();
  }

  List<Var> varsOf(Type t) {
    List<Var> out = new ArrayList<>();
    for (Var v : vars) {
      if (v.type() == t) {
        out.add(v);
      }
    }
    return out;
  }

  // ---- expressions --------------------------------------------------------------------------------------------

  private boolean hasTarget(Type t, Set<String> forbidden) {
    return writable(t).stream().anyMatch(v -> !forbidden.contains(v.name()));
  }

  private Expr assign(Type t, int depth, Set<String> forbidden) {
    List<Var> targets = writable(t).stream().filter(v -> !forbidden.contains(v.name())).toList();
    Var target = rng.pick(targets);
    inAssign++;
    try {
      return new Assign(target.name(), gen(t, depth - 1, false, forbidden));
    } finally {
      inAssign--;
    }
  }

  /** Whether an expression of type {@code t} can read a variable. */
  boolean canRead(Type t) {
    if (t == Type.BOOL) {
      return !varsOf(Type.BOOL).isEmpty();
    }
    return !varsOf(Type.INT).isEmpty() || !varsOf(Type.LONG).isEmpty();
  }

  /** A read of a variable of type {@code t}, or a conversion of one; requires {@link #canRead}. */
  Expr variable(Type t) {
    List<Var> same = varsOf(t);
    if (!same.isEmpty() && (t == Type.BOOL || rng.chance(75) || varsOf(other(t)).isEmpty())) {
      return rng.pick(same);
    }
    return new Conv(t, rng.pick(varsOf(other(t))));
  }

  private static Type other(Type t) {
    return t == Type.INT ? Type.LONG : Type.INT;
  }

  /**
   * An expression of type {@code t}. {@code mustVar}: it reads a variable. {@code forbidden}: variables the enclosing
   * expression has read, which it must not assign.
   */
  Expr gen(Type t, int depth, boolean mustVar, Set<String> forbidden) {
    if (depth <= 0) {
      return leaf(t, mustVar);
    }
    Expr more = extra(t, depth, mustVar, forbidden);
    if (more != null) {
      return more;
    }
    int r = rng.nextInt(100);
    if (!canRead(t)) {
      return constant(t); // a boolean expression with no boolean variable is a literal
    }
    if (r < 18) {
      return variable(t);
    }
    if (r < 28 && !mustVar) {
      return constant(t);
    }
    if (t == Type.BOOL || r < 78) {
      return bin(t, depth, forbidden);
    }
    if (r < 84) {
      return new Neg(gen(t, depth - 1, true, forbidden));
    }
    if (r < 94) {
      return new Conv(t, gen(other(t), depth - 1, true, forbidden));
    }
    if (hasTarget(t, forbidden) && !(noNestedAssigns && inAssign > 0)) {
      return assign(t, depth, forbidden);
    }
    return variable(t);
  }

  private Expr leaf(Type t, boolean mustVar) {
    if (canRead(t) && (mustVar || rng.chance(70))) {
      return variable(t);
    }
    return constant(t);
  }

  private Expr bin(Type t, int depth, Set<String> forbidden) {
    Op op = t == Type.BOOL ? pick(Op.AND, Op.OR, Op.XOR) : numericOp();
    if (op.isShift()) {
      return shift(t, op, depth, forbidden);
    }
    // Which operand is a literal, which must read a variable: at least one reads one.
    int p = rng.nextInt(100);
    boolean leftConst = p >= 25 && p < 40;
    boolean rightConst = p < 25;
    Expr left = leftConst ? constant(t) : gen(t, depth - 1, p < 25 || p < 70 || p >= 85, forbidden);
    Set<String> seen = union(forbidden, reads(left));
    Expr right;
    if (rightConst) {
      right = (op == Op.DIV || op == Op.REM) && rng.chance(20) ? new Const(t, 0) : constant(t);
    } else {
      right = gen(t, depth - 1, leftConst || (p >= 70 && p < 85) || p >= 85, seen);
    }
    return new Bin(op, left, right);
  }

  private Expr shift(Type t, Op op, int depth, Set<String> forbidden) {
    boolean longCount = rng.chance(25);
    boolean constCount = !longCount && rng.chance(50);
    Expr left = gen(t, depth - 1, constCount, forbidden);
    Expr count;
    if (constCount) {
      count = new Const(Type.INT, shiftCount());
    } else {
      count = gen(longCount ? Type.LONG : Type.INT, depth - 1, true, union(forbidden, reads(left)));
    }
    return new Bin(op, left, count);
  }

  private Op numericOp() {
    int r = rng.nextInt(100);
    if (r < 40) {
      return pick(Op.ADD, Op.SUB, Op.MUL);
    }
    if (r < 55) {
      return pick(Op.DIV, Op.REM);
    }
    if (r < 75) {
      return pick(Op.AND, Op.OR, Op.XOR);
    }
    return pick(Op.SHL, Op.SHR, Op.USHR);
  }

  private Op pick(Op... ops) {
    return ops[rng.nextInt(ops.length)];
  }

  /** A shift count: any int, the usual ones often. */
  long shiftCount() {
    if (small) {
      return rng.nextInt(70);
    }
    int r = rng.nextInt(100);
    if (r < 60) {
      return rng.nextInt(70);
    }
    if (r < 80) {
      return -1 - rng.nextInt(70);
    }
    return rng.pick(List.of(128L, 255L, 256L, (long) Integer.MAX_VALUE, (long) Integer.MIN_VALUE, 1L << 16, -129L));
  }

  /** A literal of type {@code t}, drawn so every constant-loading instruction is used. */
  Const constant(Type t) {
    if (small) {
      return smallConstant(t);
    }
    int r = rng.nextInt(100);
    return switch (t) {
      case BOOL -> new Const(t, rng.nextInt(2));
      case INT -> new Const(t, intConstant(r));
      case LONG -> new Const(t, longConstant(r));
      default -> throw new IllegalStateException("no literal of type " + t);
    };
  }

  /** A literal in 0 to 1000 (a boolean 0 or 1), with the cheap-to-load ones often. */
  private Const smallConstant(Type t) {
    int r = rng.nextInt(100);
    if (t == Type.BOOL) {
      return new Const(t, rng.nextInt(2));
    }
    long v = r < 30 ? rng.nextInt(6) : r < 60 ? rng.nextInt(128) : r < 85 ? rng.nextInt(1001) : rng.nextInt(2);
    return new Const(t, v);
  }

  private long intConstant(int r) {
    if (r < 25) {
      return rng.nextInt(7) - 1; // -1 .. 5
    }
    if (r < 45) {
      return rng.nextInt(256) - 128;
    }
    if (r < 60) {
      return rng.nextInt(65536) - 32768;
    }
    if (r < 80) {
      return edge(ScalarType.INT);
    }
    return rng.nextInt();
  }

  private long longConstant(int r) {
    if (r < 15) {
      return rng.nextInt(2);
    }
    if (r < 35) {
      return rng.nextInt(256) - 128;
    }
    if (r < 60) {
      return edge(ScalarType.LONG);
    }
    return rng.nextLong();
  }

  private long edge(ScalarType t) {
    long[] edges = t.edges();
    return edges[rng.nextInt(edges.length)];
  }

  private static Set<String> reads(Expr e) {
    Set<String> out = new HashSet<>();
    collect(e, out);
    return out;
  }

  private static void collect(Expr e, Set<String> out) {
    switch (e) {
      case Const c -> { }
      case Var v -> out.add(v.name());
      case Bin b -> {
        collect(b.left(), out);
        collect(b.right(), out);
      }
      case Neg n -> collect(n.operand(), out);
      case Conv c -> collect(c.operand(), out);
      case Assign a -> {
        out.add(a.name());
        collect(a.value(), out);
      }
      case Ast.Rel r -> {
        collect(r.left(), out);
        collect(r.right(), out);
      }
      case Ast.AndAnd x -> {
        collect(x.left(), out);
        collect(x.right(), out);
      }
      case Ast.OrOr x -> {
        collect(x.left(), out);
        collect(x.right(), out);
      }
      case Ast.Cond c -> {
        collect(c.cond(), out);
        collect(c.whenTrue(), out);
        collect(c.whenFalse(), out);
      }
      case Ast.NarrowVar v -> out.add(v.name());
      case Ast.Narrow n -> collect(n.operand(), out);
      case Ast.Index i -> {
        collect(i.array(), out);
        collect(i.index(), out);
      }
      case Ast.Len l -> collect(l.array(), out);
      case Ast.NewArray n -> collect(n.count(), out);
      case Ast.Call c -> c.args().forEach(x -> collect(x, out));
    }
  }

  private static Set<String> union(Set<String> a, Set<String> b) {
    Set<String> out = new HashSet<>(a);
    out.addAll(b);
    return out;
  }

  // ---- making sure the focus is used ---------------------------------------------------------------------------

  /** Rewrites the result expression of a numeric method, and adds statements, so that {@code focus} is used. */
  private Expr enforce(String focus, Type ret, Expr result) {
    if (focus.startsWith("param:") || focus.startsWith("return:") || focus.equals("IRETURN") || focus.equals("LRETURN")) {
      return result; // the signature did it
    }
    if (focus.startsWith("ICONST_") || focus.equals("BIPUSH") || focus.equals("SIPUSH") || focus.equals("LDC:I")) {
      long v = switch (focus) {
        case "ICONST_M1" -> -1;
        case "BIPUSH" -> rng.chance(50) ? 6 + rng.nextInt(122) : -128 + rng.nextInt(127);
        case "SIPUSH" -> rng.chance(50) ? 128 + rng.nextInt(32640) : -32768 + rng.nextInt(32640);
        case "LDC:I" -> rng.chance(50) ? 32768 + rng.nextInt(Integer.MAX_VALUE - 32768) : Integer.MIN_VALUE + rng.nextInt(1 << 30);
        default -> focus.charAt(focus.length() - 1) - '0';
      };
      return combine(result, ret, Type.INT, new Const(Type.INT, v));
    }
    if (focus.equals("LCONST_0") || focus.equals("LCONST_1") || focus.equals("LDC:J")) {
      long v = focus.equals("LCONST_0") ? 0 : focus.equals("LCONST_1") ? 1 : 2 + rng.nextInt(1 << 20);
      return combine(result, ret, Type.LONG, new Const(Type.LONG, v));
    }
    switch (focus) {
      case "ILOAD" -> {
        return combine(result, ret, Type.INT, variableOfExactly(Type.INT));
      }
      case "LLOAD" -> {
        return combine(result, ret, Type.LONG, variableOfExactly(Type.LONG));
      }
      case "ISTORE", "LSTORE" -> {
        Type x = focus.equals("ISTORE") ? Type.INT : Type.LONG;
        Var v = declare(x, gen(x, 2, false, Set.of()));
        return combine(result, ret, x, v);
      }
      case "IINC" -> {
        Var v = varsOf(Type.INT).isEmpty() ? declare(Type.INT, gen(Type.INT, 1, false, Set.of())) : rng.pick(varsOf(Type.INT));
        body.add(new IInc(v.name(), iincDelta()));
        return combine(result, ret, Type.INT, v);
      }
      case "DUP", "DUP2" -> {
        Type x = focus.equals("DUP") ? Type.INT : Type.LONG;
        while (varsOf(x).size() < 2) {
          declare(x, gen(x, 1, false, Set.of()));
        }
        List<Var> same = varsOf(x);
        Var a = same.get(0);
        Var b = same.get(1);
        body.add(new Store(new Assign(a.name(), new Assign(b.name(), gen(x, 2, false, Set.of())))));
        return combine(result, ret, x, new Bin(Op.XOR, a, b));
      }
      case "INEG", "LNEG" -> {
        Type x = focus.equals("INEG") ? Type.INT : Type.LONG;
        return combine(result, ret, x, new Neg(gen(x, 1, true, Set.of())));
      }
      case "I2L" -> {
        return combine(result, ret, Type.LONG, new Conv(Type.LONG, gen(Type.INT, 1, true, Set.of())));
      }
      case "L2I" -> {
        return combine(result, ret, Type.INT, new Conv(Type.INT, gen(Type.LONG, 1, true, Set.of())));
      }
      default -> {
        // An operator bin: IADD .. LUSHR.
        Type x = focus.charAt(0) == 'I' ? Type.INT : Type.LONG;
        Op op = Op.valueOf(focus.substring(1));
        Expr base = convert(result, x);
        if (op.isShift()) {
          Expr count = base.hasVar() && rng.chance(50) ? new Const(Type.INT, shiftCount()) : gen(Type.INT, 1, true, reads(base));
          return convert(new Bin(op, base, count), ret);
        }
        Expr operand = gen(x, 1, true, reads(base));
        return convert(new Bin(op, base, operand), ret);
      }
    }
  }

  /** A variable of exactly type {@code t}, a read and not a conversion: the method has a parameter of that type. */
  private Expr variableOfExactly(Type t) {
    return rng.pick(varsOf(t));
  }

  /** {@code result} combined with {@code extra} (a value of type {@code x}) in the method's return type. */
  private Expr combine(Expr result, Type ret, Type x, Expr extra) {
    Expr base = convert(result, x);
    Op op = pick(Op.ADD, Op.SUB, Op.MUL, Op.XOR, Op.AND, Op.OR);
    if (!base.hasVar() && !extra.hasVar()) {
      base = variable(x);
    }
    return convert(new Bin(op, base, extra), ret);
  }

  /** {@code e} as type {@code to}; a literal becomes a literal of that type, since the compiler would fold the cast. */
  private static Expr convert(Expr e, Type to) {
    if (e.type() == to) {
      return e;
    }
    if (e instanceof Const c) {
      return new Const(to, to == Type.INT ? (int) c.value() : c.value());
    }
    return new Conv(to, e);
  }
}
