package achates.gen;

import achates.gen.Ast.Decl;
import achates.gen.Ast.DoWhile;
import achates.gen.Ast.For;
import achates.gen.Ast.Group;
import achates.gen.Ast.If;
import achates.gen.Ast.Method;
import achates.gen.Ast.Param;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Switch;
import achates.gen.Ast.Type;
import achates.gen.Ast.While;
import java.util.ArrayList;
import java.util.List;

/**
 * How large a method may be before {@code kotlinc} stops optimizing it (M3-T8b, decision "M3-T8b").
 *
 * <p>{@code kotlinc}'s {@code OptimizationMethodVisitor.canBeOptimizedUsingSourceInterpreter} runs the passes that need a data-flow
 * analysis only when {@code n * n * (maxLocals + maxStack) < 50 * 2^20} ({@code n}: the instructions of the method). Over it the
 * method keeps what the code generator wrote, and a {@code when}, {@code if} or loop in statement position keeps the {@code Unit} it
 * yields: {@code getstatic kotlin/Unit.INSTANCE} and a {@code pop} at the join, which the lifter refuses ({@code UNSUPPORTED_INSN:getstatic},
 * docs/notes/generator-m3.md "getstatic kotlin/Unit.INSTANCE at 600 programs"). About one program of 600 had such a method
 * (seed 12, program 55, {@code m0}: 1,645 instructions, 20 locals, 9 stack: 1.5 times the limit; the next largest of those 600
 * programs reached 0.22 of it).
 *
 * <p>The generator does not run {@code kotlinc}, so it estimates the weight from the tree, and a method over {@link #MAX_PERCENT} of
 * the limit is made again (see {@link M2Programs}). The estimate is meant to be above what {@code kotlinc} does:
 * <ul>
 *   <li>{@code n}: the instructions {@code javac} writes for the tree as {@code kotlinc} sees it ({@link #kotlinView}: a {@code when} has no
 *       fall through, so the statements of a group are written again in the groups before it; {@link CodeWalk} counts the instructions),
 *       times {@link #KOTLIN_PERCENT}. Measured on 360 programs of {@code m3} (seeds 12, 21, 22 and 23, 3,669 methods) under both compilers:
 *       {@code kotlinc} writes 0.79 to 1.28 times that count for a method of 300 instructions or more (up to 3.4 times {@code javac}'s
 *       count of the tree itself, where a switch falls through);
 *   <li>{@code maxLocals}: {@code kotlinc} copies each parameter into a variable ({@code var a = a0}) and gives a block's variables
 *       their slots again after it, as {@code javac} does: twice the parameters' slots and the most slots live at once, within -8 and +8
 *       of the measured {@code maxLocals} for the methods of 100 instructions or more; {@link #LOCALS_SLACK} covers the +8;
 *   <li>{@code maxStack}: {@link #STACK} (16 at most of the 3,669 methods measured, 6 to 8 for nearly every method of 450 instructions or more).
 * </ul>
 * For the methods that weigh 10% of the limit or more the estimate was 1.9 to 5 times the measured weight, and on none of the 3,669 less.
 */
final class MethodSize {
  private MethodSize() {}

  /** {@code OptimizationMethodVisitor}: the limit of {@code n * n * (maxLocals + maxStack)}, 50 MB of frames. */
  static final long KOTLINC_LIMIT = 50L << 20;
  /** What a method may reach of the limit, in percent: all of it, the estimate being above what {@code kotlinc} does. */
  static final int MAX_PERCENT = 100;
  /** An upper bound, in percent, of how many instructions {@code kotlinc} writes for one that {@code javac} writes for {@link #kotlinView}. */
  static final int KOTLIN_PERCENT = 140;
  /** Slots that {@code kotlinc} uses for temporaries (loop counters of a {@code for}, the value of a {@code when}) and what {@link #slots} may miss. */
  static final int LOCALS_SLACK = 10;
  /** An upper bound of the operand stack of a method. */
  static final int STACK = 16;

  /** What the estimate is made from: the instructions {@code javac} writes, the slots of the parameters and the most slots of variables live at once in the body. */
  record Parts(long javac, int paramSlots, int liveSlots) {}

  static Parts parts(Method m, boolean m2, boolean m3) {
    long[] javac = {0};
    CodeWalk w = new CodeWalk(m2, m3, false, (bin, n) -> {
      if (Character.isUpperCase(bin.charAt(0))) {
        javac[0] += n;
      }
    });
    List<Stmt> body = kotlinView(m.body());
    w.method(body, m.ret() == Type.VOID);
    int params = 0;
    for (Param p : m.params()) {
      params += slots(p.type());
    }
    return new Parts(javac[0], params, slots(m.body()));
  }

  /**
   * The statements as {@code kotlinc} sees them: a {@code when} has no fall through, so {@link KotlinWriter#effective} writes the statements of a
   * group again in the groups that fall into it, and the instructions of the copies are in the method (a chain of {@code n} groups that
   * fall through is {@code n * (n + 1) / 2} bodies). Every group then ends with a {@code break} where it can complete.
   */
  static List<Stmt> kotlinView(List<Stmt> body) {
    List<Stmt> out = new ArrayList<>();
    for (Stmt s : body) {
      out.add(switch (s) {
        case If i -> new If(i.cond(), kotlinView(i.then()), kotlinView(i.otherwise()));
        case While w -> new While(w.label(), w.cond(), kotlinView(w.body()));
        case DoWhile d -> new DoWhile(d.label(), kotlinView(d.body()), d.cond());
        case For f -> new For(f.label(), f.init(), f.cond(), f.update(), kotlinView(f.body()));
        case Ast.Block b -> new Ast.Block(kotlinView(b.body()));
        case Switch sw -> {
          List<List<Stmt>> effective = KotlinWriter.effective(sw.groups());
          List<Group> groups = new ArrayList<>();
          for (int g = 0; g < sw.groups().size(); g++) {
            List<Stmt> run = kotlinView(effective.get(g));
            if (Flow.completes(run)) {
              run.add(new Ast.Break(null));
            }
            groups.add(new Group(sw.groups().get(g).labels(), sw.groups().get(g).isDefault(), run));
          }
          yield new Switch(sw.selector(), groups);
        }
        default -> s;
      });
    }
    return out;
  }

  /** The estimated weight of {@code m} under {@code kotlinc}, in the units of {@link #KOTLINC_LIMIT}. */
  static long weight(Method m, boolean m2, boolean m3) {
    return weight(parts(m, m2, m3));
  }

  static long weight(Parts p) {
    long insns = p.javac() * KOTLIN_PERCENT / 100;
    long locals = LOCALS_SLACK + 2L * p.paramSlots() + p.liveSlots();
    return insns * insns * (locals + STACK);
  }

  /** Whether {@code kotlinc} certainly optimizes {@code m}. */
  static boolean fits(Method m, boolean m2, boolean m3) {
    return fits(parts(m, m2, m3));
  }

  static boolean fits(Parts p) {
    return weight(p) * 100 <= KOTLINC_LIMIT * MAX_PERCENT;
  }

  private static int slots(Type t) {
    return t == Type.LONG ? 2 : 1;
  }

  /** The most slots of the variables declared in {@code body} that are live at once (a variable lives to the end of its block): a block's own, and the most of the blocks inside it. */
  private static int slots(List<Stmt> body) {
    int own = 0;
    int inner = 0;
    for (Stmt s : body) {
      switch (s) {
        case Decl d -> own += slots(d.type());
        case If i -> inner = Math.max(inner, Math.max(slots(i.then()), slots(i.otherwise())));
        case While w -> inner = Math.max(inner, slots(w.body()));
        case DoWhile d -> inner = Math.max(inner, slots(d.body()));
        case For f -> inner = Math.max(inner, slots(f.init()) + slots(f.body()));
        case Switch sw -> {
          for (Group g : sw.groups()) {
            inner = Math.max(inner, slots(g.body()));
          }
        }
        case Ast.Block b -> inner = Math.max(inner, slots(b.body()));
        default -> { }
      }
    }
    return own + inner;
  }
}
