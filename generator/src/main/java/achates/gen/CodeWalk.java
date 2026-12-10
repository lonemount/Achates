package achates.gen;

import achates.gen.Ast.ArrStore;
import achates.gen.Ast.Assign;
import achates.gen.Ast.Bin;
import achates.gen.Ast.Block;
import achates.gen.Ast.Break;
import achates.gen.Ast.Call;
import achates.gen.Ast.Cmp;
import achates.gen.Ast.Compound;
import achates.gen.Ast.Cond;
import achates.gen.Ast.Const;
import achates.gen.Ast.Continue;
import achates.gen.Ast.Conv;
import achates.gen.Ast.Decl;
import achates.gen.Ast.DoWhile;
import achates.gen.Ast.Eval;
import achates.gen.Ast.Expr;
import achates.gen.Ast.For;
import achates.gen.Ast.Group;
import achates.gen.Ast.IInc;
import achates.gen.Ast.If;
import achates.gen.Ast.Index;
import achates.gen.Ast.Len;
import achates.gen.Ast.Narrow;
import achates.gen.Ast.NarrowVar;
import achates.gen.Ast.Neg;
import achates.gen.Ast.NewArray;
import achates.gen.Ast.Rel;
import achates.gen.Ast.Return;
import achates.gen.Ast.ReturnVoid;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Store;
import achates.gen.Ast.Switch;
import achates.gen.Ast.Type;
import achates.gen.Ast.Var;
import achates.gen.Ast.While;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Deque;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.function.ObjIntConsumer;

/**
 * The instructions {@code javac} writes for the statements of a method, counted by following what its code generator
 * (Gen.java and Code.java of JDK 21) does with jumps: a test is a jump taken when it is false (an {@code if}, a loop, the
 * test of a conditional expression) or true (the end of a {@code do}); a test of an int against the literal 0 is
 * {@code IF<cond>}, one of two ints {@code IF_ICMP<cond>}, one of longs {@code LCMP} and {@code IF<cond>}, any other
 * boolean {@code IFNE} or {@code IFEQ}; a boolean that is a test used as a value is {@code <jumps> ICONST_1 GOTO ICONST_0}.
 *
 * <p>What makes the count of {@code GOTO} not obvious is how {@code Code} treats a jump chain. A {@code goto} written where the code
 * before it cannot be reached (it follows a {@code goto} or a {@code return}) is not written: the jumps that were to land on it go
 * to its target instead. A {@code goto} that is the last instruction when the jumps to the next instruction are resolved is taken
 * out again. And the end of a block that declared a variable resolves the jumps at once ({@code curCP}), which makes the code
 * after it reachable. {@link Sim} follows exactly that, with the constructs that the generator makes.
 */
final class CodeWalk {
  private final boolean m2;
  private final boolean m3;
  private final ObjIntConsumer<String> sink;
  /** Whether to count: a dry walk only collects the calls. */
  private final boolean dry;
  final Set<String> calls = new HashSet<>();

  private final Sim sim = new Sim();
  private final Deque<Target> targets = new ArrayDeque<>();
  private int loops;

  CodeWalk(boolean m2, boolean dry, ObjIntConsumer<String> sink) {
    this(m2, false, dry, sink);
  }

  /** {@code m3}: the constructs of feature set m3 are counted too (they are tokens of the tree, like those of m2). */
  CodeWalk(boolean m2, boolean m3, boolean dry, ObjIntConsumer<String> sink) {
    this.m2 = m2;
    this.m3 = m3;
    this.dry = dry;
    this.sink = sink;
  }

  // ---- the state of javac's Code -------------------------------------------------------------------------------

  /** A jump instruction written, to be resolved. */
  private static final class Jump {
    final int seq;
    final boolean isGoto;

    Jump(int seq, boolean isGoto) {
      this.seq = seq;
      this.isGoto = isGoto;
    }
  }

  /** A loop, a switch or a labeled statement that {@code break} and {@code continue} go to: the jumps waiting for the end and for the next turn. */
  private static final class Target {
    final List<Jump> exit = new ArrayList<>();
    final List<Jump> cont = new ArrayList<>();
    final String label;
    final boolean isLoop;

    Target(String label, boolean isLoop) {
      this.label = label;
      this.isLoop = isLoop;
    }
  }

  /** A test: the jump that is taken when it is true and when it is false (null for a test of a constant), and the jumps already written. */
  private record Test(String whenTrue, String whenFalse, List<Jump> trueJumps, List<Jump> falseJumps) {}

  private final class Sim {
    boolean alive = true;
    boolean fixedPc;
    List<Jump> pending = new ArrayList<>();
    Jump lastGoto;
    int seq;

    void emit(String bin) {
      resolvePending();
      if (!alive) {
        throw new IllegalStateException("generator bug: an instruction that cannot be reached: " + bin);
      }
      lastGoto = null;
      count(bin, 1);
    }

    Jump emitJump(String bin) {
      emit(bin);
      return new Jump(seq++, false);
    }

    void markDead() {
      alive = false;
    }

    /** {@code Code.branch(goto_)}: the jumps waiting here go with it; it is written only if the code before it can be reached. */
    List<Jump> branchGoto() {
      List<Jump> chain = pending;
      pending = new ArrayList<>();
      if (alive) {
        Jump j = new Jump(seq++, true);
        count("GOTO", 1);
        lastGoto = j;
        alive = false;
        fixedPc = false;
        chain.add(j);
      }
      return chain;
    }

    /** {@code Code.resolve(chain)}: the jumps will land on the next instruction. */
    void resolve(List<Jump> chain) {
      pending.addAll(chain);
    }

    void resolvePending() {
      if (pending.isEmpty()) {
        return;
      }
      List<Jump> chain = pending;
      pending = new ArrayList<>();
      chain.sort(Comparator.comparingInt((Jump j) -> j.seq).reversed());
      for (int i = 0; i < chain.size(); i++) {
        Jump j = chain.get(i);
        if (j == lastGoto && !fixedPc) {
          count("GOTO", -1); // a jump to the next instruction is not written
          lastGoto = null;
          if (i == chain.size() - 1) {
            alive = true;
            return;
          }
        }
        fixedPc = true;
      }
      alive = true;
    }

    /** {@code Code.curCP()}: resolves what is waiting, and the position is fixed from now on. */
    void curCP() {
      resolvePending();
      fixedPc = true;
    }

    /** {@code Code.entryPoint()}: a position other code jumps to. */
    void entryPoint() {
      curCP();
      alive = true;
    }

    /** {@code Code.resolve(chain, startpc)} for a position before: the jumps are patched. */
    void resolveBack(List<Jump> chain) {
      if (!chain.isEmpty()) {
        fixedPc = true;
      }
    }
  }

  private void count(String bin, int n) {
    if (!dry) {
      sink.accept(bin, n);
    }
  }

  private void token(String bin) {
    if (m2) {
      count(bin, 1);
    }
  }

  private void token3(String bin) {
    if (m3) {
      count(bin, 1);
    }
  }

  // ---- statements ----------------------------------------------------------------------------------------------

  /** Walks the statements of the method. */
  void method(List<Stmt> body) {
    method(body, false);
  }

  /** As above; a {@code void} method that can complete gets the {@code return} that {@code javac} writes at its end ({@code Code.isAlive}). */
  void method(List<Stmt> body, boolean isVoid) {
    stmts(body, false);
    if (isVoid && (sim.alive || !sim.pending.isEmpty())) {
      sim.emit("RETURN");
      sim.markDead();
    }
  }

  /** A run of statements; {@code scope}: they are the statements of a block, whose end is {@code curCP} when it declared a variable. */
  private void stmts(List<Stmt> ss, boolean scope) {
    for (Stmt s : ss) {
      if (!sim.alive && sim.pending.isEmpty()) {
        throw new IllegalStateException("generator bug: a statement that cannot be reached: " + s);
      }
      stmt(s);
    }
    if (scope && ss.stream().anyMatch(s -> s instanceof Decl)) {
      sim.curCP();
    }
  }

  private void stmt(Stmt s) {
    switch (s) {
      case Decl d -> {
        expr(d.init(), true);
        sim.emit(storeOp(d.type()));
      }
      case Store st -> expr(st.assign(), false);
      case IInc i -> sim.emit("IINC");
      case Return r -> {
        expr(r.value(), true);
        sim.emit(r.value().type() == Type.LONG ? "LRETURN" : r.value().type().isArray() ? "ARETURN" : "IRETURN");
        sim.markDead();
        if (loops >= 2) {
          token("tricky:return-in-nested-loops");
        }
      }
      case ReturnVoid r -> {
        sim.emit("RETURN");
        sim.markDead();
        if (loops >= 2) {
          token("tricky:return-in-nested-loops");
        }
      }
      case ArrStore a -> {
        expr(a.array(), true);
        expr(a.index(), true);
        expr(a.value(), true);
        sim.emit(arrayOp(a.array().type(), "STORE"));
        if (a.array().type() == Type.BOOL_ARR) {
          token3("pitfall:boolean-array");
        }
      }
      case Compound c -> {
        sim.emit("ILOAD");
        expr(c.rhs(), true);
        sim.emit(Histogram.opBin(c.op(), Type.INT));
        sim.emit(narrowOp(c.declared()));
        sim.emit("ISTORE");
        token3("tricky:narrow-compound");
        narrowTokens(c.declared());
      }
      case Eval e -> {
        expr(e.call(), true);
        sim.emit(e.call().type() == Type.LONG ? "POP2" : "POP");
      }
      case Block b -> stmts(b.body(), true);
      case If i -> {
        Test c = test(i.cond());
        List<Jump> elseChain = jumpFalse(c);
        sim.resolve(c.trueJumps());
        stmts(i.then(), true);
        List<Jump> thenExit = sim.branchGoto();
        if (!elseChain.isEmpty()) {
          sim.resolve(elseChain);
          if (!i.otherwise().isEmpty()) {
            stmts(i.otherwise(), true);
          }
        }
        sim.resolve(thenExit);
      }
      case While w -> loop(w.label(), w.cond(), List.of(), w.body(), true, w.cond() == null ? "tricky:while-true-break" : null);
      case For f -> {
        stmts(f.init(), false);
        loop(f.label(), f.cond(), f.update(), f.body(), true, null);
        if (f.init().stream().anyMatch(x -> x instanceof Decl)) {
          sim.curCP();
        }
        if (Flow.hasBreak(f.body(), f.label()) && Flow.hasContinue(f.body(), f.label())) {
          token("tricky:for-break-continue");
        }
      }
      case DoWhile d -> {
        loop(d.label(), d.cond(), List.of(), d.body(), false, "tricky:do-while");
      }
      case Break b -> {
        Target t = find(b.label(), false);
        t.exit.addAll(sim.branchGoto());
        if (b.label() != null) {
          token("tricky:labeled-break");
        }
      }
      case Continue c -> {
        Target t = find(c.label(), true);
        t.cont.addAll(sim.branchGoto());
        if (c.label() != null) {
          token("tricky:labeled-continue");
        }
      }
      case Switch sw -> sw(sw);
    }
  }

  private Target find(String label, boolean forContinue) {
    for (Target t : targets) {
      if (label == null ? (forContinue ? t.isLoop : true) : label.equals(t.label)) {
        return t;
      }
    }
    throw new IllegalStateException("generator bug: no target for " + (forContinue ? "continue " : "break ") + label);
  }

  /** {@code Gen.genLoop}. */
  private void loop(String label, Expr cond, List<Stmt> update, List<Stmt> body, boolean testFirst, String token) {
    Target t = new Target(label, true);
    sim.entryPoint(); // the start of the loop
    List<Jump> loopDone = new ArrayList<>();
    if (testFirst) {
      if (cond != null) {
        Test c = test(cond);
        loopDone = jumpFalse(c);
        sim.resolve(c.trueJumps());
      }
      targets.push(t);
      loops++;
      stmts(body, true);
      loops--;
      targets.pop();
      sim.resolve(t.cont);
      stmts(update, false);
      sim.resolveBack(sim.branchGoto());
      sim.resolve(loopDone);
    } else {
      targets.push(t);
      loops++;
      stmts(body, true);
      loops--;
      targets.pop();
      sim.resolve(t.cont);
      Test c = test(cond);
      sim.resolveBack(jumpTrue(c));
      sim.resolve(c.falseJumps());
    }
    if (token != null) {
      token(token);
    }
    sim.resolve(t.exit);
  }

  /** {@code Gen.handleSwitch}. */
  private void sw(Switch sw) {
    expr(sw.selector(), true);
    sim.curCP();
    boolean table = Histogram.isTable(sw);
    sim.emit(table ? "TABLESWITCH" : "LOOKUPSWITCH");
    sim.markDead();
    token(table ? "tricky:switch-dense" : "tricky:switch-sparse");
    if (loops > 0) {
      token("tricky:switch-in-loop");
    }
    Target t = new Target(null, false);
    targets.push(t);
    boolean hasDefault = false;
    for (int g = 0; g < sw.groups().size(); g++) {
      Group group = sw.groups().get(g);
      hasDefault |= group.isDefault();
      sim.entryPoint();
      stmts(group.body(), false);
      if (g < sw.groups().size() - 1 && Flow.completes(group.body())) {
        token("tricky:switch-fallthrough");
      }
    }
    targets.pop();
    sim.resolve(t.exit);
    if (!hasDefault) {
      sim.entryPoint(); // the default is the end
    }
    if (sw.groups().stream().anyMatch(g -> g.body().stream().anyMatch(x -> x instanceof Decl))) {
      sim.curCP();
    }
  }

  // ---- tests and expressions -----------------------------------------------------------------------------------

  private List<Jump> jumpFalse(Test c) {
    List<Jump> chain = new ArrayList<>(c.falseJumps());
    chain.add(sim.emitJump(c.whenFalse()));
    return chain;
  }

  private List<Jump> jumpTrue(Test c) {
    List<Jump> chain = new ArrayList<>(c.trueJumps());
    chain.add(sim.emitJump(c.whenTrue()));
    return chain;
  }

  /** {@code Gen.genCond}: writes what computes the test, not the jump. */
  private Test test(Expr e) {
    switch (e) {
      case Ast.AndAnd a -> {
        Test l = test(a.left());
        List<Jump> falseJumps = jumpFalse(l);
        sim.resolve(l.trueJumps());
        Test r = test(a.right());
        List<Jump> all = new ArrayList<>(falseJumps);
        all.addAll(r.falseJumps());
        token("tricky:short-circuit-and");
        return new Test(r.whenTrue(), r.whenFalse(), r.trueJumps(), all);
      }
      case Ast.OrOr o -> {
        Test l = test(o.left());
        List<Jump> trueJumps = jumpTrue(l);
        sim.resolve(l.falseJumps());
        Test r = test(o.right());
        List<Jump> all = new ArrayList<>(trueJumps);
        all.addAll(r.trueJumps());
        token("tricky:short-circuit-or");
        return new Test(r.whenTrue(), r.whenFalse(), all, r.falseJumps());
      }
      case Rel r -> {
        expr(r.left(), true);
        if (r.left().type() == Type.LONG) {
          expr(r.right(), true);
          sim.emit("LCMP");
          return relTest("IF", r.op());
        }
        if (r.right() instanceof Const c && c.value() == 0) {
          return relTest("IF", r.op());
        }
        expr(r.right(), true);
        return relTest("IF_ICMP", r.op());
      }
      default -> {
        expr(e, true);
        return new Test("IFNE", "IFEQ", new ArrayList<>(), new ArrayList<>());
      }
    }
  }

  private static Test relTest(String prefix, Cmp op) {
    return new Test(prefix + op.name(), prefix + op.negate().name(), new ArrayList<>(), new ArrayList<>());
  }

  /** Counts the instructions of {@code e} as a value; {@code valueUsed} matters only for an assignment, which duplicates a used value. */
  private void expr(Expr e, boolean valueUsed) {
    switch (e) {
      case Const c -> constant(c);
      case Var v -> sim.emit(v.type() == Type.LONG ? "LLOAD" : v.type().isArray() ? "ALOAD" : "ILOAD");
      case NarrowVar v -> sim.emit("ILOAD");
      case Narrow n -> {
        expr(n.operand(), true);
        sim.emit(narrowOp(n.to()));
        token3("pitfall:narrow-cast");
        narrowTokens(n.to());
      }
      case Index i -> {
        expr(i.array(), true);
        expr(i.index(), true);
        sim.emit(arrayOp(i.array().type(), "LOAD"));
        arrayTokens(i.array().type());
      }
      case Len l -> {
        expr(l.array(), true);
        sim.emit("ARRAYLENGTH");
      }
      case NewArray n -> {
        expr(n.count(), true);
        sim.emit("NEWARRAY");
      }
      case Bin b -> {
        expr(b.left(), true);
        expr(b.right(), true);
        if (b.op().isShift() && b.right().type() == Type.LONG) {
          sim.emit("L2I");
        }
        sim.emit(Histogram.opBin(b.op(), b.left().type()));
      }
      case Neg n -> {
        expr(n.operand(), true);
        sim.emit(n.type() == Type.LONG ? "LNEG" : "INEG");
      }
      case Conv c -> {
        expr(c.operand(), true);
        sim.emit(c.to() == Type.LONG ? "I2L" : "L2I");
      }
      case Assign a -> {
        expr(a.value(), true);
        if (valueUsed) {
          sim.emit(a.type() == Type.LONG ? "DUP2" : "DUP");
        }
        sim.emit(storeOp(a.type()));
      }
      case Rel r -> boolValue(r);
      case Ast.AndAnd a -> boolValue(a);
      case Ast.OrOr o -> boolValue(o);
      case Cond c -> {
        Test t = test(c.cond());
        List<Jump> elseChain = jumpFalse(t);
        sim.resolve(t.trueJumps());
        expr(c.whenTrue(), true);
        List<Jump> thenExit = sim.branchGoto();
        sim.resolve(elseChain);
        expr(c.whenFalse(), true);
        sim.resolve(thenExit);
        if (c.type() != Type.BOOL) {
          token(c.type() == Type.LONG ? "tricky:ternary@long" : "tricky:ternary@int");
        }
      }
      case Call c -> {
        for (Expr a : c.args()) {
          expr(a, true);
        }
        sim.emit("INVOKESTATIC");
        calls.add(c.name());
      }
    }
  }

  private static String storeOp(Type t) {
    return t == Type.LONG ? "LSTORE" : t.isArray() ? "ASTORE" : "ISTORE";
  }

  /** {@code I2B}, {@code I2S} or {@code I2C}. */
  private static String narrowOp(Type to) {
    return switch (to) {
      case BYTE -> "I2B";
      case SHORT -> "I2S";
      case CHAR -> "I2C";
      default -> throw new IllegalStateException("not a narrow type: " + to);
    };
  }

  /** The load or store instruction of an array: {@code kind} is "LOAD" or "STORE"; a {@code boolean[]} uses the byte instructions. */
  private static String arrayOp(Type array, String kind) {
    String prefix = switch (array) {
      case INT_ARR -> "I";
      case LONG_ARR -> "L";
      case BYTE_ARR, BOOL_ARR -> "B";
      case SHORT_ARR -> "S";
      case CHAR_ARR -> "C";
      case INT_ARR2 -> "A";
      default -> throw new IllegalStateException("not an array type: " + array);
    };
    return prefix + "A" + kind;
  }

  private void narrowTokens(Type narrow) {
    if (narrow == Type.BYTE) {
      token3("pitfall:signed-bytes");
    } else if (narrow == Type.CHAR) {
      token3("pitfall:char-width");
    }
  }

  private void arrayTokens(Type array) {
    switch (array) {
      case BYTE_ARR -> {
        token3("corner:byte-array-load");
        token3("pitfall:signed-bytes");
      }
      case CHAR_ARR -> token3("pitfall:char-width");
      case BOOL_ARR -> token3("pitfall:boolean-array");
      default -> { }
    }
  }

  /** {@code CondItem.load}: a test used as a value. */
  private void boolValue(Expr e) {
    Test t = test(e);
    List<Jump> falseChain = jumpFalse(t);
    sim.resolve(t.trueJumps());
    sim.emit("ICONST_1");
    List<Jump> trueChain = sim.branchGoto();
    sim.resolve(falseChain);
    sim.emit("ICONST_0");
    sim.resolve(trueChain);
  }

  private void constant(Const c) {
    long v = c.value();
    if (c.type() == Type.LONG) {
      sim.emit(v == 0 ? "LCONST_0" : v == 1 ? "LCONST_1" : "LDC:J");
    } else if (v >= -1 && v <= 5) {
      sim.emit(v == -1 ? "ICONST_M1" : "ICONST_" + v);
    } else if (v >= Byte.MIN_VALUE && v <= Byte.MAX_VALUE) {
      sim.emit("BIPUSH");
    } else if (v >= Short.MIN_VALUE && v <= Short.MAX_VALUE) {
      sim.emit("SIPUSH");
    } else {
      sim.emit("LDC:I");
    }
  }
}
