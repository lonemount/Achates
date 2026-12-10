package achates.gen;

import achates.gen.Ast.AndAnd;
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
import achates.gen.Ast.Method;
import achates.gen.Ast.Neg;
import achates.gen.Ast.NewArray;
import achates.gen.Ast.Op;
import achates.gen.Ast.OrOr;
import achates.gen.Ast.Param;
import achates.gen.Ast.Program;
import achates.gen.Ast.Rel;
import achates.gen.Ast.Return;
import achates.gen.Ast.ReturnVoid;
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
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Writes a {@link Program} as Kotlin: the same tree {@link JavaWriter} writes, so the Kotlin class is the twin of the Java one
 * (same package, class name, method names and descriptors; the file has {@code @file:JvmName}, so its functions are the static
 * methods of {@code gen.G<nnnn>}). Every rewriting below keeps the meaning of the tree exactly; a test runs the Java and the
 * Kotlin class on the same inputs and compares.
 *
 * <p>Where Kotlin has no counterpart of a Java form, and the form it has instead:
 * <ul>
 *   <li>an assignment used as a value: {@code run { a = e; a }} (an inline function: no object, no call);
 *   <li>a parameter that is assigned: the function takes {@code a0} and starts with {@code var a = a0} (Kotlin parameters are values);
 *   <li>{@code &}, {@code |}, {@code ^}, {@code <<}, {@code >>}, {@code >>>}: {@code and}, {@code or}, {@code xor}, {@code shl},
 *       {@code shr}, {@code ushr}; a {@code long} shift count is {@code .toInt()}, which is what {@code javac} does too;
 *   <li>{@code ?:}: an {@code if} expression; an {@code if}/{@code else} that assigns one variable in both arms or returns in both
 *       sometimes becomes one ({@code x = if (c) e1 else e2});
 *   <li>a {@code switch}: a {@code when} on the selector, the fall-through written out (a group that falls into the next has the
 *       statements of the next after its own), the {@code break} that ends a group dropped, a {@code default} as {@code else}, two
 *       consecutive labels sometimes as a range ({@code in 3..4});
 *   <li>a counted {@code for}: {@code for (k in a until b)}, {@code for (k in b downTo 1)} or {@code repeat(n) { k -> }}; any other
 *       {@code for}: its {@code init}, then a {@code while} with the update at the end of the body and before each {@code continue}
 *       of that loop;
 *   <li>a block: its statements (the names of a method are all different, so nothing is hidden by flattening).
 * </ul>
 *
 * <p>{@code step} is not written. {@code kotlinc} 2.4.20 compiles it with a call of {@code kotlin.internal.ProgressionUtilKt} (or
 * of {@code RangesKt.step}, which builds an object), which the lifter refuses ({@code UNKNOWN_EXTERNAL}, fixture
 * {@code KtStep}); a generated program must be modeled. A stride other than 1 is written as a {@code while}.
 */
final class KotlinWriter {
  /** The constructs the writer counts, in order: the tokens of {@code plan/coverage.toml} {@code [M2.kotlin]} it can write. */
  static final List<String> BINS =
      List.of(
          "tricky:when-int", "tricky:when-ranges", "tricky:when-no-subject", "tricky:range-until", "tricky:range-downto",
          "tricky:repeat", "tricky:if-expression");

  /** The constructs of {@code [M2.kotlin]} that the generator does not write, and why (see the class comment). */
  static final Map<String, String> NOT_GENERATED =
      Map.of("tricky:range-step", "kotlinc compiles step with a call into the standard library, which the lifter refuses (UNKNOWN_EXTERNAL)");

  /** The source of one program, and how many times it uses each of {@link #BINS}. */
  record Written(String source, Map<String, Integer> counts) {}

  /**
   * {@code astLabel}: the label the tree gives the loop (a jump names it); {@code label}: the one written (the same, or one the writer made so that a jump can
   * cross a switch written as {@code do { when } while (false)}); {@code wrapped}: a switch written like that; {@code update}: what a {@code continue}
   * runs first (the step of a {@code for} written as a {@code while}).
   */
  private record Frame(boolean loop, String astLabel, String label, List<Stmt> update, boolean wrapped) {}

  private final Rng rng;
  private final StringBuilder sb = new StringBuilder();
  private final Map<String, Integer> counts = new LinkedHashMap<>();
  private final Deque<Frame> frames = new ArrayDeque<>();
  private int made;
  /** The result type of the method being written, and the declared type of each of its parameters and locals (a narrow value is written narrow where it is stored). */
  private Type currentRet = Type.INT;
  private final Map<String, Type> declared = new LinkedHashMap<>();

  private KotlinWriter(Rng rng) {
    this.rng = rng;
    for (String b : BINS) {
      counts.put(b, 0);
    }
  }

  static Written write(Program p, long seed) {
    KotlinWriter w = new KotlinWriter(Rng.forStream(seed, "kotlin:" + p.className()));
    w.sb.append("// Generated by `achates gen` (schema achates-gen/0.1), seed ").append(seed).append(". Do not edit.\n");
    w.sb.append("@file:JvmName(\"").append(p.className()).append("\")\n\n");
    w.sb.append("package ").append(JavaWriter.PACKAGE).append("\n");
    for (Method m : p.methods()) {
      w.sb.append('\n');
      w.method(m);
    }
    return new Written(w.sb.toString(), w.counts);
  }

  private void bump(String bin) {
    counts.merge(bin, 1, Integer::sum);
  }

  // ---- methods ------------------------------------------------------------------------------------------------

  private void method(Method m) {
    Set<String> assigned = new LinkedHashSet<>();
    Assigned.stmts(m.body(), assigned);
    currentRet = m.ret();
    declared.clear();
    m.params().forEach(p -> declared.put(p.name(), p.type()));
    sb.append("fun ").append(m.name()).append('(');
    List<String> copies = new ArrayList<>();
    for (int i = 0; i < m.params().size(); i++) {
      Param p = m.params().get(i);
      boolean written = assigned.contains(p.name());
      sb.append(i == 0 ? "" : ", ").append(p.name()).append(written ? "0" : "").append(": ").append(kotlinType(p.type()));
      if (written) {
        copies.add("    var " + p.name() + " = " + p.name() + "0\n");
      }
    }
    sb.append("): ").append(kotlinType(m.ret())).append(" {\n");
    copies.forEach(sb::append);
    stmts(m.body(), 1);
    sb.append("}\n");
  }

  static String kotlinType(Type t) {
    return switch (t) {
      case BOOL -> "Boolean";
      case INT -> "Int";
      case LONG -> "Long";
      case BYTE -> "Byte";
      case SHORT -> "Short";
      case CHAR -> "Char";
      case VOID -> "Unit";
      case BOOL_ARR -> "BooleanArray";
      case BYTE_ARR -> "ByteArray";
      case SHORT_ARR -> "ShortArray";
      case CHAR_ARR -> "CharArray";
      case INT_ARR -> "IntArray";
      case LONG_ARR -> "LongArray";
      case INT_ARR2 -> "Array<IntArray>";
    };
  }

  // ---- statements ---------------------------------------------------------------------------------------------

  private void indent(int level) {
    sb.append("    ".repeat(level));
  }

  private void stmts(List<Stmt> body, int level) {
    for (Stmt s : body) {
      stmt(s, level);
    }
  }

  private void stmt(Stmt s, int level) {
    switch (s) {
      case Decl d -> {
        declared.put(d.name(), d.type());
        line(level, "var " + d.name() + ": " + kotlinType(d.type()) + " = " + typed(d.type(), d.init()));
      }
      case Store st -> store(st.assign(), level);
      case IInc i -> line(level, i.name() + " += " + i.delta());
      case Return r -> line(level, "return " + typed(currentRet, r.value()));
      case ReturnVoid r -> line(level, "return");
      case ArrStore a -> line(level, expr(a.array()) + "[" + bare(a.index()) + "] = " + typed(a.array().type().elem(), a.value()));
      case Compound c -> line(level, c.name() + " = " + narrowForm(c.declared(), expr(new Bin(c.op(), new NarrowVar(c.declared(), c.name()), c.rhs()))));
      case Eval e -> line(level, expr(e.call()));
      case Break b -> jump(b, level);
      case Continue c -> jump(c, level);
      case Block b -> stmts(b.body(), level);
      case If i -> ifStatement(i, level);
      case While w -> {
        String label = labelOf(w.label(), w.body());
        loop(label(label) + "while (" + (w.cond() == null ? "true" : bare(w.cond())) + ") {", w.label(), label, List.of(), w.body(), level);
      }
      case DoWhile d -> {
        String label = labelOf(d.label(), d.body());
        line(level, label(label) + "do {");
        frames.push(new Frame(true, d.label(), label, List.of(), false));
        stmts(d.body(), level + 1);
        frames.pop();
        line(level, "} while (" + bare(d.cond()) + ")");
      }
      case For f -> forLoop(f, level);
      case Switch sw -> switchStatement(sw, level);
    }
  }

  private void line(int level, String text) {
    indent(level);
    sb.append(text).append('\n');
  }

  private static String label(String label) {
    return label == null ? "" : label + "@ ";
  }

  /** {@code a = b = e} as {@code b = e} then {@code a = b}. */
  private void store(Assign a, int level) {
    chain(a).forEach(part -> line(level, part));
  }

  private List<String> chain(Assign a) {
    if (a.value() instanceof Assign inner) {
      List<String> parts = chain(inner);
      parts.add(a.name() + " = " + inner.name());
      return parts;
    }
    return new ArrayList<>(List.of(a.name() + " = " + typed(declared.getOrDefault(a.name(), a.value().type()), a.value())));
  }

  /** The label a loop is written with: its own, or a new one if a switch in it is written as a loop, since a {@code continue} in that would name the wrong loop. */
  private String labelOf(String astLabel, List<Stmt> body) {
    return astLabel != null ? astLabel : Jumps.holdsWrapped(body) ? "W" + made++ : null;
  }

  private void loop(String head, String astLabel, String label, List<Stmt> update, List<Stmt> body, int level) {
    line(level, head);
    frames.push(new Frame(true, astLabel, label, update, false));
    stmts(body, level + 1);
    stmts(update, level + 1);
    frames.pop();
    line(level, "}");
  }

  private void jump(Stmt s, int level) {
    boolean isBreak = s instanceof Break;
    String target = isBreak ? ((Break) s).label() : ((Continue) s).label();
    Frame hit = null;
    boolean crosses = false;
    for (Frame f : frames) {
      if (target == null ? (isBreak || f.loop()) : target.equals(f.astLabel())) {
        hit = f;
        break;
      }
      crosses |= f.wrapped();
    }
    if (hit == null) {
      throw new IllegalStateException("generator bug: no target for " + s);
    }
    if (!hit.loop() && !hit.wrapped()) {
      throw new IllegalStateException("generator bug: a break in a switch group that is not its last statement and the switch is not written as a loop");
    }
    if (!isBreak) {
      stmts(hit.update(), level);
    }
    boolean named = target != null || crosses || !hit.loop();
    if (named && hit.label() == null) {
      throw new IllegalStateException("generator bug: the target of " + s + " has no label");
    }
    line(level, (isBreak ? "break" : "continue") + (named ? "@" + hit.label() : ""));
  }

  // ---- if ------------------------------------------------------------------------------------------------------

  private void ifStatement(If i, int level) {
    // x = if (c) e1 else e2   /   return if (c) e1 else e2
    if (i.then().size() == 1 && i.otherwise().size() == 1 && rng.chance(60)) {
      Stmt a = i.then().get(0);
      Stmt b = i.otherwise().get(0);
      if (a instanceof Store sa && b instanceof Store sb && !(sa.assign().value() instanceof Assign) && !(sb.assign().value() instanceof Assign)
          && sa.assign().name().equals(sb.assign().name())) {
        bump("tricky:if-expression");
        Type to = declared.getOrDefault(sa.assign().name(), sa.assign().value().type());
        line(level, sa.assign().name() + " = if (" + bare(i.cond()) + ") " + typed(to, sa.assign().value()) + " else " + typed(to, sb.assign().value()));
        return;
      }
      if (a instanceof Return ra && b instanceof Return rb) {
        bump("tricky:if-expression");
        line(level, "return if (" + bare(i.cond()) + ") " + typed(currentRet, ra.value()) + " else " + typed(currentRet, rb.value()));
        return;
      }
    }
    List<If> chain = new ArrayList<>();
    List<Stmt> last = null;
    If cur = i;
    while (true) {
      chain.add(cur);
      if (cur.otherwise().isEmpty()) {
        break;
      }
      if (cur.otherwise().size() == 1 && cur.otherwise().get(0) instanceof If next) {
        cur = next;
      } else {
        last = cur.otherwise();
        break;
      }
    }
    if ((chain.size() >= 3 ? rng.chance(40) : (chain.size() == 2 || last != null) && rng.chance(20))) {
      bump("tricky:when-no-subject");
      line(level, "when {");
      for (If c : chain) {
        line(level + 1, bare(c.cond()) + " -> {");
        stmts(c.then(), level + 2);
        line(level + 1, "}");
      }
      if (last != null) {
        line(level + 1, "else -> {");
        stmts(last, level + 2);
        line(level + 1, "}");
      }
      line(level, "}");
      return;
    }
    for (int k = 0; k < chain.size(); k++) {
      If c = chain.get(k);
      line(level, (k == 0 ? "" : "} else ") + "if (" + bare(c.cond()) + ") {");
      stmts(c.then(), level + 1);
    }
    if (last != null) {
      line(level, "} else {");
      stmts(last, level + 1);
    }
    line(level, "}");
  }

  // ---- loops ---------------------------------------------------------------------------------------------------

  private void forLoop(For f, int level) {
    String label = labelOf(f.label(), f.body());
    if (f.init().size() == 1 && f.init().get(0) instanceof Decl d && d.init() instanceof Const start && f.update().size() == 1 && !Assigned.of(f.body()).contains(d.name())) {
      Type ct = d.type();
      String k = d.name();
      // for (k = start; k < bound; k += 1)
      if (f.cond() instanceof Rel r && r.op() == Cmp.LT && r.left() instanceof Var v && v.name().equals(k) && r.right() instanceof Const bound && isStep(f.update().get(0), k, ct, Op.ADD, 1)) {
        if (ct == Type.INT && start.value() == 0 && !Jumps.leaves(f.body(), List.of(), 0, 0) && !ValueAssigns.in(f.body()) && rng.chance(85)) {
          bump("tricky:repeat");
          line(level, "repeat(" + literal(bound) + ") { " + k + " ->");
          frames.push(new Frame(true, null, null, List.of(), false));
          stmts(f.body(), level + 1);
          frames.pop();
          line(level, "}");
        } else {
          bump("tricky:range-until");
          loop(label(label) + "for (" + k + " in " + literal(start) + " until " + literal(bound) + ") {", f.label(), label, List.of(), f.body(), level);
        }
        return;
      }
      // for (k = bound; k > 0; k = k - 1)
      if (f.cond() instanceof Rel r && r.op() == Cmp.GT && r.left() instanceof Var v && v.name().equals(k) && r.right() instanceof Const zero && zero.value() == 0
          && isStep(f.update().get(0), k, ct, Op.SUB, 1)) {
        bump("tricky:range-downto");
        loop(label(label) + "for (" + k + " in " + literal(start) + " downTo " + literal(new Const(ct, 1)) + ") {", f.label(), label, List.of(), f.body(), level);
        return;
      }
    }
    stmts(f.init(), level);
    loop(label(label) + "while (" + (f.cond() == null ? "true" : bare(f.cond())) + ") {", f.label(), label, f.update(), f.body(), level);
  }

  /** Whether {@code s} is the step of a counter: {@code k += n} (int) or {@code k = k op n}. */
  private static boolean isStep(Stmt s, String k, Type ct, Op op, long n) {
    if (op == Op.ADD && ct == Type.INT && s instanceof IInc i) {
      return i.name().equals(k) && i.delta() == n;
    }
    return s instanceof Store st && st.assign().name().equals(k) && st.assign().value() instanceof Bin b && b.op() == op && b.left() instanceof Var v && v.name().equals(k)
        && b.right() instanceof Const c && c.value() == n && c.type() == ct;
  }

  // ---- switch --------------------------------------------------------------------------------------------------

  /** What each group of a switch runs in a `when`, which has no fall through: its own statements, then, if it can go on, the next group's (so a group's statements are written again in the groups before it). */
  static List<List<Stmt>> effective(List<Group> groups) {
    int n = groups.size();
    List<List<Stmt>> effective = new ArrayList<>(java.util.Collections.nCopies(n, null));
    for (int g = n - 1; g >= 0; g--) {
      List<Stmt> body = groups.get(g).body();
      boolean ends = !body.isEmpty() && body.get(body.size() - 1) instanceof Break b && b.label() == null;
      if (ends) {
        effective.set(g, body.subList(0, body.size() - 1));
      } else if (g < n - 1 && Flow.completes(body)) {
        List<Stmt> both = new ArrayList<>(body);
        both.addAll(effective.get(g + 1));
        effective.set(g, both);
      } else {
        effective.set(g, body);
      }
    }
    return effective;
  }

  private void switchStatement(Switch sw, int level) {
    List<Group> groups = sw.groups();
    int n = groups.size();
    List<List<Stmt>> effective = effective(groups);
    bump("tricky:when-int");
    // A break that is not the last statement of its group cannot be written in a `when` (there it leaves the loop): the switch is a `do { when } while (false)`.
    boolean wrapped = Jumps.wrapped(sw);
    String label = wrapped ? "S" + made++ : null;
    if (wrapped) {
      line(level, label + "@ do {");
      level++;
    }
    line(level, "when (" + bare(sw.selector()) + ") {");
    frames.push(new Frame(false, null, label, List.of(), wrapped));
    int defaultAt = -1;
    for (int g = 0; g < n; g++) {
      Group grp = groups.get(g);
      if (grp.isDefault()) {
        defaultAt = g;
        continue;
      }
      List<Long> ls = grp.labels();
      String cond;
      if (ls.size() == 2 && ls.get(1) == ls.get(0) + 1 && rng.chance(50)) {
        bump("tricky:when-ranges");
        cond = "in " + ls.get(0) + ".." + ls.get(1);
      } else {
        cond = String.join(", ", ls.stream().map(String::valueOf).toList());
      }
      line(level + 1, cond + " -> {");
      stmts(effective.get(g), level + 2);
      line(level + 1, "}");
    }
    if (defaultAt >= 0) {
      line(level + 1, "else -> {");
      stmts(effective.get(defaultAt), level + 2);
      line(level + 1, "}");
    }
    frames.pop();
    line(level, "}");
    if (wrapped) {
      line(level - 1, "} while (false)");
    }
  }

  // ---- expressions ---------------------------------------------------------------------------------------------

  /** An expression without the parentheses around it, where a statement's own brackets are there. */
  private String bare(Expr e) {
    String s = expr(e);
    boolean wrapped = e instanceof Bin || e instanceof Rel || e instanceof AndAnd || e instanceof OrOr || e instanceof Cond;
    return wrapped ? s.substring(1, s.length() - 1) : s;
  }

  private String expr(Expr e) {
    return switch (e) {
      case Const c -> literal(c);
      case Var v -> v.name();
      case Bin b -> "(" + expr(b.left()) + " " + operator(b.op()) + " " + operand(b) + ")";
      case Neg n -> "(-" + expr(n.operand()) + ")";
      case Conv c -> "(" + expr(c.operand()) + (c.to() == Type.LONG ? ".toLong()" : ".toInt()") + ")";
      case Assign a -> "run { " + String.join("; ", chain(a)) + "; " + a.name() + " }";
      case Rel r -> relation(r);
      case AndAnd a -> "(" + expr(a.left()) + " && " + expr(a.right()) + ")";
      case OrOr o -> "(" + expr(o.left()) + " || " + expr(o.right()) + ")";
      case Cond c -> {
        bump("tricky:if-expression");
        yield "(if (" + bare(c.cond()) + ") " + expr(c.whenTrue()) + " else " + expr(c.whenFalse()) + ")";
      }
      case Call c -> c.name() + "(" + String.join(", ", c.args().stream().map(this::expr).toList()) + ")";
      case NarrowVar v -> v.declared() == Type.CHAR ? v.name() + ".code" : v.name() + ".toInt()";
      case Narrow n -> "(" + narrowForm(n.to(), expr(n.operand())) + (n.to() == Type.CHAR ? ".code)" : ".toInt())");
      case Index i -> {
        String element = expr(i.array()) + "[" + bare(i.index()) + "]";
        yield switch (i.array().type()) {
          case BYTE_ARR, SHORT_ARR -> element + ".toInt()";
          case CHAR_ARR -> element + ".code";
          default -> element;
        };
      }
      case Len l -> expr(l.array()) + ".size";
      case NewArray n -> kotlinType(n.arrayType()) + "(" + bare(n.count()) + ")";
    };
  }

  /** {@code e} where a value of type {@code target} is wanted: a {@link Narrow}, a narrow variable or an element of a narrow array is written as the narrow value it is, not as the {@code int} it is on the stack. */
  private String typed(Type target, Expr e) {
    if (target.isNarrow()) {
      switch (e) {
        case Narrow n -> {
          return narrowForm(n.to(), expr(n.operand()));
        }
        case NarrowVar v when v.declared() == target -> {
          return v.name();
        }
        case Index i when i.array().type().elem() == target -> {
          return expr(i.array()) + "[" + bare(i.index()) + "]";
        }
        default -> { }
      }
    }
    return expr(e);
  }

  private static String narrowForm(Type to, String inner) {
    String conversion = switch (to) {
      case BYTE -> "toByte";
      case SHORT -> "toShort";
      case CHAR -> "toChar";
      default -> throw new IllegalStateException("not a narrow type: " + to);
    };
    return "(" + inner + ")." + conversion + "()";
  }

  /**
   * A relation. {@code a < (b)} is the one form that is not written as it is: kotlinc 2.4.20 reads the {@code <} as the start of the type
   * arguments of a call when a {@code >} and a {@code (} follow in the right operand ({@code (-c) < (if ((c) > (d)) 1 else 2)} fails with
   * "Type expected"), so it is {@code !(a >= (b))}, which is the same test on {@code int} and {@code long}.
   */
  private String relation(Rel r) {
    String left = expr(r.left());
    String right = expr(r.right());
    if (r.op() == Cmp.LT && right.startsWith("(")) {
      return "(!(" + left + " >= " + right + "))";
    }
    return "(" + left + " " + r.op().symbol + " " + right + ")";
  }

  private String operand(Bin b) {
    if (b.op().isShift() && b.right().type() != Type.INT) {
      return "(" + expr(b.right()) + ".toInt())";
    }
    return expr(b.right());
  }

  private static String operator(Op op) {
    return switch (op) {
      case ADD -> "+";
      case SUB -> "-";
      case MUL -> "*";
      case DIV -> "/";
      case REM -> "%";
      case AND -> "and";
      case OR -> "or";
      case XOR -> "xor";
      case SHL -> "shl";
      case SHR -> "shr";
      case USHR -> "ushr";
    };
  }

  static String literal(Const c) {
    return switch (c.type()) {
      case BOOL -> c.value() == 0 ? "false" : "true";
      case INT -> c.value() == Integer.MIN_VALUE ? "Int.MIN_VALUE" : c.value() < 0 ? "(" + c.value() + ")" : Long.toString(c.value());
      case LONG -> c.value() == Long.MIN_VALUE ? "Long.MIN_VALUE" : c.value() < 0 ? "(" + c.value() + "L)" : c.value() + "L";
      default -> throw new IllegalStateException("no literal of type " + c.type());
    };
  }

  // ---- what a tree assigns, and where it jumps ----------------------------------------------------------------

  /** The variables a tree writes: assignments (statements and values) and {@code +=}. */
  static final class Assigned {
    private Assigned() {}

    static Set<String> of(List<Stmt> body) {
      Set<String> out = new LinkedHashSet<>();
      stmts(body, out);
      return out;
    }

    static void stmts(List<Stmt> body, Set<String> out) {
      for (Stmt s : body) {
        stmt(s, out);
      }
    }

    private static void stmt(Stmt s, Set<String> out) {
      switch (s) {
        case Decl d -> expr(d.init(), out);
        case Store st -> expr(st.assign(), out);
        case IInc i -> out.add(i.name());
        case Return r -> expr(r.value(), out);
        case Eval e -> expr(e.call(), out);
        case ArrStore a -> {
          expr(a.array(), out);
          expr(a.index(), out);
          expr(a.value(), out);
        }
        case Compound c -> {
          out.add(c.name());
          expr(c.rhs(), out);
        }
        case ReturnVoid r -> { }
        case Break b -> { }
        case Continue c -> { }
        case Block b -> stmts(b.body(), out);
        case If i -> {
          expr(i.cond(), out);
          stmts(i.then(), out);
          stmts(i.otherwise(), out);
        }
        case While w -> {
          if (w.cond() != null) {
            expr(w.cond(), out);
          }
          stmts(w.body(), out);
        }
        case DoWhile d -> {
          stmts(d.body(), out);
          expr(d.cond(), out);
        }
        case For f -> {
          stmts(f.init(), out);
          if (f.cond() != null) {
            expr(f.cond(), out);
          }
          stmts(f.update(), out);
          stmts(f.body(), out);
        }
        case Switch sw -> {
          expr(sw.selector(), out);
          for (Group g : sw.groups()) {
            stmts(g.body(), out);
          }
        }
      }
    }

    private static void expr(Expr e, Set<String> out) {
      switch (e) {
        case Const c -> { }
        case Var v -> { }
        case Bin b -> {
          expr(b.left(), out);
          expr(b.right(), out);
        }
        case Neg n -> expr(n.operand(), out);
        case Conv c -> expr(c.operand(), out);
        case Assign a -> {
          out.add(a.name());
          expr(a.value(), out);
        }
        case Rel r -> {
          expr(r.left(), out);
          expr(r.right(), out);
        }
        case AndAnd a -> {
          expr(a.left(), out);
          expr(a.right(), out);
        }
        case OrOr o -> {
          expr(o.left(), out);
          expr(o.right(), out);
        }
        case Cond c -> {
          expr(c.cond(), out);
          expr(c.whenTrue(), out);
          expr(c.whenFalse(), out);
        }
        case Call c -> c.args().forEach(a -> expr(a, out));
        case NarrowVar v -> { }
        case Narrow n -> expr(n.operand(), out);
        case Index i -> {
          expr(i.array(), out);
          expr(i.index(), out);
        }
        case Len l -> expr(l.array(), out);
        case NewArray n -> expr(n.count(), out);
      }
    }
  }

  /**
   * Whether an assignment is used as a value in these statements, so written {@code run { }}. A {@code repeat} body does not hold one: a variable
   * declared in the lambda and assigned in a {@code run} inside it is boxed by {@code kotlinc} 2.4.20 ({@code Ref$LongRef}, {@code Long.valueOf}),
   * which the lifter refuses (found on seed 1, {@code gen.G0017#m2(IJ)J}).
   */
  static final class ValueAssigns {
    private ValueAssigns() {}

    static boolean in(List<Stmt> body) {
      return body.stream().anyMatch(ValueAssigns::in);
    }

    private static boolean in(Stmt s) {
      return switch (s) {
        case Decl d -> in(d.init());
        case Store st -> inChain(st.assign());
        case Return r -> in(r.value());
        case Eval e -> in(e.call());
        case ArrStore a -> in(a.array()) || in(a.index()) || in(a.value());
        case Compound c -> in(c.rhs());
        case ReturnVoid r -> false;
        case Block b -> in(b.body());
        case If i -> in(i.cond()) || in(i.then()) || in(i.otherwise());
        case While w -> (w.cond() != null && in(w.cond())) || in(w.body());
        case DoWhile d -> in(d.body()) || in(d.cond());
        case For f -> in(f.init()) || (f.cond() != null && in(f.cond())) || in(f.update()) || in(f.body());
        case Switch sw -> in(sw.selector()) || sw.groups().stream().anyMatch(g -> in(g.body()));
        case IInc i -> false;
        case Break b -> false;
        case Continue c -> false;
      };
    }

    /** {@code a = b = e} written as statements is not a value; what is inside {@code e} may be. */
    private static boolean inChain(Assign a) {
      return a.value() instanceof Assign inner ? inChain(inner) : in(a.value());
    }

    private static boolean in(Expr e) {
      return switch (e) {
        case Assign a -> true;
        case Const c -> false;
        case Var v -> false;
        case Bin b -> in(b.left()) || in(b.right());
        case Neg n -> in(n.operand());
        case Conv c -> in(c.operand());
        case Rel r -> in(r.left()) || in(r.right());
        case AndAnd a -> in(a.left()) || in(a.right());
        case OrOr o -> in(o.left()) || in(o.right());
        case Cond c -> in(c.cond()) || in(c.whenTrue()) || in(c.whenFalse());
        case Call c -> c.args().stream().anyMatch(ValueAssigns::in);
        case NarrowVar v -> false;
        case Narrow n -> in(n.operand());
        case Index i -> in(i.array()) || in(i.index());
        case Len l -> in(l.array());
        case NewArray n -> in(n.count());
      };
    }
  }

  /** Whether a {@code break} or {@code continue} of a body goes to a loop outside it (a {@code repeat} lambda cannot hold one). */
  static final class Jumps {
    private Jumps() {}

    /** {@code labels}, {@code loops} and {@code switches}: the loops (labeled or not) and switches inside the body, down to the statement looked at. */
    static boolean leaves(List<Stmt> body, List<String> labels, int loops, int switches) {
      for (Stmt s : body) {
        if (leaves(s, labels, loops, switches)) {
          return true;
        }
      }
      return false;
    }

    private static boolean leaves(Stmt s, List<String> labels, int loops, int switches) {
      return switch (s) {
        case Break b -> b.label() == null ? loops + switches == 0 : !labels.contains(b.label());
        case Continue c -> c.label() == null ? loops == 0 : !labels.contains(c.label());
        case Block b -> leaves(b.body(), labels, loops, switches);
        case If i -> leaves(i.then(), labels, loops, switches) || leaves(i.otherwise(), labels, loops, switches);
        case While w -> leaves(w.body(), with(labels, w.label()), loops + 1, switches);
        case DoWhile d -> leaves(d.body(), with(labels, d.label()), loops + 1, switches);
        case For f -> leaves(f.body(), with(labels, f.label()), loops + 1, switches);
        case Switch sw -> sw.groups().stream().anyMatch(g -> leaves(g.body(), labels, loops, switches + 1));
        default -> false;
      };
    }

    /** Whether a break that ends no group of the switch leaves it: the last statement of a group is dropped by the writer, any other break to the switch is not. */
    static boolean wrapped(Switch sw) {
      for (Group g : sw.groups()) {
        List<Stmt> body = g.body();
        boolean ends = !body.isEmpty() && body.get(body.size() - 1) instanceof Break b && b.label() == null;
        if (ownBreak(ends ? body.subList(0, body.size() - 1) : body)) {
          return true;
        }
      }
      return false;
    }

    /** An unlabeled break in these statements that is not in a loop or a switch of them, so it leaves the construct they are the body of. */
    private static boolean ownBreak(List<Stmt> body) {
      for (Stmt s : body) {
        boolean hit = switch (s) {
          case Break b -> b.label() == null;
          case Block b -> ownBreak(b.body());
          case If i -> ownBreak(i.then()) || ownBreak(i.otherwise());
          default -> false;
        };
        if (hit) {
          return true;
        }
      }
      return false;
    }

    /** Whether a switch written as a loop is among these statements, at any depth. */
    static boolean holdsWrapped(List<Stmt> body) {
      for (Stmt s : body) {
        boolean hit = switch (s) {
          case Block b -> holdsWrapped(b.body());
          case If i -> holdsWrapped(i.then()) || holdsWrapped(i.otherwise());
          case While w -> holdsWrapped(w.body());
          case DoWhile d -> holdsWrapped(d.body());
          case For f -> holdsWrapped(f.body());
          case Switch sw -> wrapped(sw) || sw.groups().stream().anyMatch(g -> holdsWrapped(g.body()));
          default -> false;
        };
        if (hit) {
          return true;
        }
      }
      return false;
    }

    private static List<String> with(List<String> labels, String label) {
      if (label == null) {
        return labels;
      }
      List<String> out = new ArrayList<>(labels);
      out.add(label);
      return out;
    }
  }
}
