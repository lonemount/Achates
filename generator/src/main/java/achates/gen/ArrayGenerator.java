package achates.gen;

import achates.gen.Ast.ArrStore;
import achates.gen.Ast.Assign;
import achates.gen.Ast.Bin;
import achates.gen.Ast.Compound;
import achates.gen.Ast.Cond;
import achates.gen.Ast.Const;
import achates.gen.Ast.Conv;
import achates.gen.Ast.Decl;
import achates.gen.Ast.Expr;
import achates.gen.Ast.For;
import achates.gen.Ast.IInc;
import achates.gen.Ast.If;
import achates.gen.Ast.Index;
import achates.gen.Ast.Len;
import achates.gen.Ast.Method;
import achates.gen.Ast.Narrow;
import achates.gen.Ast.NarrowVar;
import achates.gen.Ast.NewArray;
import achates.gen.Ast.Op;
import achates.gen.Ast.Param;
import achates.gen.Ast.Rel;
import achates.gen.Ast.Return;
import achates.gen.Ast.ReturnVoid;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Store;
import achates.gen.Ast.Type;
import achates.gen.Ast.Var;
import achates.gen.Ast.While;
import achates.gen.Ast.Cmp;
import achates.verify.Rng;
import java.util.ArrayList;
import java.util.List;

/**
 * The array methods of feature set {@code m3} (docs/generator.md section 9): methods over primitive arrays, one to two
 * dimensions, and over {@code byte}, {@code short} and {@code char}, built from a few recipes. Each recipe is a loop or a
 * straight run over the arrays it is given, with the element type, the operators, the constants and the shape of the loop drawn
 * from the stream.
 *
 * <ul>
 *   <li><b>Every method ends on every input, and fast.</b> A loop counts from 0 to the length of an array of at most 17 elements
 *       (the differential's array inputs), or from the length down; nothing writes the counter; a fresh array has at most 8
 *       elements ({@code n & 7}).
 *   <li><b>The checker accepts every one.</b> Parameters are read and written in place, an array that is returned is fresh
 *       ({@code docs/ownership.md} section 6); a row that is stored is a fresh array, once. Nothing here is a near miss (those are
 *       M4's). A test runs the checker on the programs of several seeds under the three compilers.
 *   <li><b>The twin is the same program.</b> No method uses what Kotlin has no form for ({@link Histogram#M3_NOT_GENERATED}).
 *   <li><b>The bytecode is predictable.</b> A cast has a non-narrow {@code int} operand and a variable below it, so
 *       {@code javac} writes the {@code i2b}, {@code i2s} or {@code i2c} and folds nothing; the right side of {@code +=} and
 *       {@code -=} on a narrow variable is positive ({@code javac} turns {@code += -3} into a subtraction).
 * </ul>
 */
final class ArrayGenerator {
  /** The foci: the bins the recipes make, in the order of {@link Histogram#BINS_M3} after those of {@code m2}. */
  static final List<String> FOCI =
      concat(Histogram.M3_OPCODES, Histogram.M3_DESCRIPTORS, Histogram.M3_CONSTRUCTS);

  /** The number of array methods of a program, {@code a0} to {@code a2}. */
  static final int PER_PROGRAM = 3;

  private static final List<Type> ELEMENT_ARRAYS = List.of(Type.INT_ARR, Type.LONG_ARR, Type.BYTE_ARR, Type.SHORT_ARR, Type.CHAR_ARR, Type.BOOL_ARR);
  /** The element types that widen to {@code int} without a cast. */
  private static final List<Type> COPYABLE = List.of(Type.INT_ARR, Type.BYTE_ARR, Type.SHORT_ARR, Type.CHAR_ARR, Type.BOOL_ARR);
  private static final List<Op> OPS = List.of(Op.ADD, Op.SUB, Op.XOR, Op.AND, Op.OR, Op.MUL);

  private final Rng rng;

  private ArrayGenerator(Rng rng) {
    this.rng = rng;
  }

  private static List<String> concat(List<String> a, List<String> b, List<String> c) {
    List<String> out = new ArrayList<>(a);
    out.addAll(b);
    out.addAll(c);
    return List.copyOf(out);
  }

  /** The focus of array method {@code j} of program {@code index}. */
  static String focus(long seed, int index, int j) {
    return FOCI.get((int) Math.floorMod(seed + (long) PER_PROGRAM * index + j, (long) FOCI.size()));
  }

  /** The array method {@code name} with focus {@code focus}; fails if the focus is not in it. */
  static Method method(Rng rng, String name, String focus) {
    ArrayGenerator g = new ArrayGenerator(rng);
    Method m = g.build(name, focus);
    Histogram check = new Histogram(true, true);
    check.add(m);
    if (check.counts().get(focus) == 0) {
      throw new IllegalStateException("generator bug: the focus " + focus + " is missing from " + name);
    }
    return m;
  }

  // ---- the focus decides the recipe -----------------------------------------------------------------------------

  private Method build(String name, String focus) {
    return switch (focus) {
      case "ALOAD", "ASTORE", "NEWARRAY" -> rng.chance(35) ? copy(name, rng.pick(COPYABLE)) : alloc(name, false, rng.chance(60));
      case "ARETURN", "return:[I" -> rng.chance(35) ? copy(name, rng.pick(COPYABLE)) : alloc(name, false, true);
      case "corner:negative-array-size" -> alloc(name, true, true);
      case "ARRAYLENGTH", "RETURN" -> fill(name, rng.pick(ELEMENT_ARRAYS));
      case "IALOAD" -> sum(name, Type.INT_ARR);
      case "param:[I" -> rng.chance(50) ? sum(name, Type.INT_ARR) : fill(name, Type.INT_ARR);
      case "IASTORE" -> fill(name, Type.INT_ARR);
      case "LALOAD" -> sum(name, Type.LONG_ARR);
      case "LASTORE" -> fill(name, Type.LONG_ARR);
      case "param:[J" -> rng.chance(50) ? sum(name, Type.LONG_ARR) : fill(name, Type.LONG_ARR);
      case "BALOAD", "corner:byte-array-load" -> sum(name, Type.BYTE_ARR);
      case "BASTORE" -> fill(name, rng.chance(50) ? Type.BYTE_ARR : Type.BOOL_ARR);
      case "param:[B" -> rng.chance(50) ? sum(name, Type.BYTE_ARR) : fill(name, Type.BYTE_ARR);
      case "SALOAD" -> sum(name, Type.SHORT_ARR);
      case "SASTORE" -> fill(name, Type.SHORT_ARR);
      case "param:[S" -> rng.chance(50) ? sum(name, Type.SHORT_ARR) : fill(name, Type.SHORT_ARR);
      case "CALOAD" -> sum(name, Type.CHAR_ARR);
      case "CASTORE" -> fill(name, Type.CHAR_ARR);
      case "param:[C" -> rng.chance(50) ? sum(name, Type.CHAR_ARR) : fill(name, Type.CHAR_ARR);
      case "param:[Z", "pitfall:boolean-array" -> rng.chance(50) ? sum(name, Type.BOOL_ARR) : fill(name, Type.BOOL_ARR);
      case "AALOAD", "param:[[I" -> rng.chance(50) ? rows(name) : rowsSum(name);
      case "AASTORE" -> rowStore(name);
      case "I2B", "param:B", "return:B" -> narrow(name, Type.BYTE);
      case "I2S", "param:S", "return:S" -> narrow(name, Type.SHORT);
      case "I2C", "param:C", "return:C" -> narrow(name, Type.CHAR);
      case "tricky:narrow-compound", "pitfall:narrow-cast" -> narrow(name, rng.pick(List.of(Type.BYTE, Type.SHORT, Type.CHAR)));
      case "pitfall:signed-bytes" -> rng.chance(50) ? narrow(name, Type.BYTE) : sum(name, Type.BYTE_ARR);
      case "pitfall:char-width" -> rng.chance(50) ? narrow(name, Type.CHAR) : sum(name, Type.CHAR_ARR);
      case "pitfall:bounds-checks" -> rng.chance(30) ? rowStore(name) : rng.chance(40) ? rows(name) : bounds(name, rng.pick(ELEMENT_ARRAYS));
      default -> throw new IllegalStateException("generator bug: no recipe for the focus " + focus);
    };
  }

  // ---- expressions and statements ---------------------------------------------------------------------------------

  private static Var var(Type t, String name) {
    return new Var(t, name);
  }

  private static Const num(long v) {
    return new Const(Type.INT, v);
  }

  private long smallConstant() {
    int r = rng.nextInt(100);
    return r < 30 ? rng.nextInt(6) : r < 70 ? rng.nextInt(256) - 128 : r < 90 ? rng.nextInt(65536) - 32768 : rng.nextInt();
  }

  private Op op() {
    return rng.pick(OPS);
  }

  /** An {@code int} expression over the given {@code int} operands: two or three of them (or a constant) joined by operators; never a constant expression. */
  private Expr intExpr(Expr first, Expr second) {
    Expr e = new Bin(op(), first, rng.chance(75) ? second : num(smallConstant()));
    if (rng.chance(40)) {
      e = new Bin(op(), e, rng.chance(50) ? second : num(smallConstant()));
    }
    return e;
  }

  private static Expr count(Expr array) {
    return new Len(array);
  }

  /** A loop over {@code 0 until array.length}, written as a {@code for} counting up or down, or as a {@code while}; {@code body} may use {@code k}. */
  private Stmt loop(String counter, Expr length, List<Stmt> body) {
    Var k = var(Type.INT, counter);
    int style = rng.nextInt(3);
    if (style == 0) {
      return new For(null, List.of(new Decl(Type.INT, counter, num(0))), new Rel(Cmp.LT, k, length), List.of(new IInc(counter, 1)), body);
    }
    if (style == 1) {
      Expr last = new Bin(Op.SUB, length, num(1));
      Stmt step = new Store(new Assign(counter, new Bin(Op.SUB, k, num(1))));
      return new For(null, List.of(new Decl(Type.INT, counter, last)), new Rel(Cmp.GE, k, num(0)), List.of(step), body);
    }
    List<Stmt> all = new ArrayList<>(body);
    all.add(new IInc(counter, 1));
    // one statement, so the declaration and the loop are a block
    return new Ast.Block(List.of(new Decl(Type.INT, counter, num(0)), new While(null, new Rel(Cmp.LT, k, length), all)));
  }

  private static Method make(String name, List<Param> params, Type ret, List<Stmt> body, List<String> marks) {
    return new Method(name, List.copyOf(params), ret, List.copyOf(body), List.copyOf(marks), true);
  }

  // ---- recipes ----------------------------------------------------------------------------------------------------

  /** An element of type {@code array.elem()} made from the counter and {@code x} (and maybe the element there): the value stored by {@link #fill}. */
  private Expr elementValue(Type arr, Var a, Var k, Var x) {
    Type e = arr.elem();
    boolean reads = rng.chance(40) && e != Type.BOOL && e != Type.LONG;
    Expr ints = intExpr(reads ? new Index(a, k) : k, x);
    return switch (e) {
      case INT -> ints;
      case LONG -> {
        // a long element is read as a long, and mixed with a long constant: no int constant beside a long
        Expr left = rng.chance(40) ? new Index(a, k) : new Conv(Type.LONG, ints);
        Expr right = rng.chance(50) ? new Conv(Type.LONG, x) : new Const(Type.LONG, rng.nextLong() >> rng.nextInt(60));
        yield new Bin(op(), left, right);
      }
      case BYTE, SHORT, CHAR -> new Narrow(e, ints);
      case BOOL -> new Rel(rng.pick(List.of(Cmp.LT, Cmp.GE, Cmp.NE, Cmp.EQ)), ints, num(rng.nextInt(16)));
      default -> throw new IllegalStateException(e.toString());
    };
  }

  /** {@code void a(E[] a, int x)}: every element replaced. */
  private Method fill(String name, Type arr) {
    Var a = var(arr, "a");
    Var x = var(Type.INT, "x");
    Var k = var(Type.INT, "k");
    List<Stmt> body = new ArrayList<>();
    body.add(loop("k", count(a), List.of(new ArrStore(a, k, elementValue(arr, a, k, x)))));
    body.add(new ReturnVoid());
    if (rng.chance(30)) {
      body.remove(body.size() - 1); // the compiler adds the return
    }
    return make(name, List.of(new Param(arr, "a"), new Param(Type.INT, "x")), Type.VOID, body, List.of());
  }

  /** The accumulator's type for an array of {@code arr}: {@code long} for a {@code long[]}, else {@code int}. */
  private static Type sumType(Type arr) {
    return arr == Type.LONG_ARR ? Type.LONG : Type.INT;
  }

  /** What one element contributes: {@code a[k]}, or {@code 1} or {@code 0} for a {@code boolean[]}. */
  private static Expr element(Type arr, Var a, Var k) {
    Index at = new Index(a, k);
    return arr == Type.BOOL_ARR ? new Cond(at, num(1), num(0)) : at;
  }

  /** An {@code int} or {@code long} read from every element: a sum, a search or a count. */
  private Method sum(String name, Type arr) {
    Var a = var(arr, "a");
    Var x = var(Type.INT, "x");
    Var k = var(Type.INT, "k");
    Type t = sumType(arr);
    List<Param> params = List.of(new Param(arr, "a"), new Param(Type.INT, "x"));
    List<Stmt> body = new ArrayList<>();
    int style = arr == Type.LONG_ARR ? 0 : rng.nextInt(3);
    if (style == 0) {
      Var s = var(t, "s");
      body.add(new Decl(t, "s", new Const(t, rng.nextInt(8))));
      Expr item = element(arr, a, k);
      Expr mixed = rng.chance(50) ? new Bin(op(), item, t == Type.LONG ? new Conv(Type.LONG, x) : x) : item;
      body.add(loop("k", count(a), List.of(new Store(new Assign("s", new Bin(rng.pick(List.of(Op.ADD, Op.XOR, Op.SUB)), s, mixed))))));
      body.add(new Return(s));
      return make(name, params, t, body, List.of());
    }
    if (style == 1) {
      // search: the first index whose element equals x, else -1
      Expr test = arr == Type.BOOL_ARR ? new Index(a, k) : new Rel(rng.pick(List.of(Cmp.EQ, Cmp.GT, Cmp.LE)), new Index(a, k), x);
      body.add(loop("k", count(a), List.of(new If(test, List.of(new Return(k)), List.of()))));
      body.add(new Return(num(-1)));
      return make(name, params, Type.INT, body, List.of());
    }
    Var n = var(Type.INT, "n");
    Expr test = arr == Type.BOOL_ARR ? new Index(a, k) : new Rel(rng.pick(List.of(Cmp.LT, Cmp.NE, Cmp.GE)), new Index(a, k), x);
    body.add(new Decl(Type.INT, "n", num(0)));
    body.add(loop("k", count(a), List.of(new If(test, List.of(new IInc("n", 1)), List.of()))));
    body.add(new Return(n));
    return make(name, params, Type.INT, body, List.of());
  }

  /** {@code T a(T p, int x)} on a narrow {@code T}: a narrowing cast, a compound assignment that narrows, the narrow value returned. */
  private Method narrow(String name, Type t) {
    NarrowVar p = new NarrowVar(t, "p");
    NarrowVar b = new NarrowVar(t, "b");
    Var x = var(Type.INT, "x");
    List<Stmt> body = new ArrayList<>();
    body.add(new Decl(t, "b", new Narrow(t, new Bin(op(), p, x))));
    int compounds = 1 + rng.nextInt(2);
    for (int i = 0; i < compounds; i++) {
      Op op = op();
      // a constant right side of += or -= must be positive: javac writes += -3 as a subtraction of 3, and the walker counts what the source says
      Expr rhs = rng.chance(50) ? x : num(op == Op.ADD || op == Op.SUB ? 1 + rng.nextInt(120) : smallConstant());
      body.add(new Compound("b", t, op, rhs));
    }
    if (rng.chance(40)) {
      body.add(new Compound("p", t, op(), rng.chance(50) ? b : x));
    }
    Expr result = rng.chance(50) ? b : new Narrow(t, new Bin(op(), b, p));
    body.add(new Return(result));
    return make(name, List.of(new Param(t, "p"), new Param(Type.INT, "x")), t, body, List.of());
  }

  /** {@code int[] a(int n, int x)}: a fresh array of {@code n & 7} elements (less a constant, so sometimes negative, when {@code negative}), filled and returned; or, when not {@code returnsArray}, a fresh local array of any element type, filled and summed. */
  private Method alloc(String name, boolean negative, boolean returnsArray) {
    Var n = var(Type.INT, "n");
    Var x = var(Type.INT, "x");
    Var k = var(Type.INT, "k");
    Expr size = new Bin(Op.AND, n, num(7));
    List<String> marks = new ArrayList<>();
    if (negative) {
      size = new Bin(Op.SUB, size, num(1 + rng.nextInt(3)));
      marks.add("corner:negative-array-size");
    }
    Type arr = returnsArray ? Type.INT_ARR : rng.pick(ELEMENT_ARRAYS);
    Var r = var(arr, "r");
    List<Stmt> body = new ArrayList<>();
    body.add(new Decl(arr, "r", new NewArray(arr, size)));
    body.add(loop("k", count(r), List.of(new ArrStore(r, k, elementValue(arr, r, k, x)))));
    List<Param> params = List.of(new Param(Type.INT, "n"), new Param(Type.INT, "x"));
    if (returnsArray) {
      body.add(new Return(r));
      return make(name, params, Type.INT_ARR, body, marks);
    }
    Type t = sumType(arr);
    Var s = var(t, "s");
    Var j = var(Type.INT, "j");
    body.add(new Decl(t, "s", new Const(t, 0)));
    body.add(loop("j", count(r), List.of(new Store(new Assign("s", new Bin(Op.ADD, s, element(arr, r, j)))))));
    body.add(new Return(s));
    return make(name, params, t, body, marks);
  }

  /** {@code int[] a(E[] a)}: a fresh {@code int[]} with the elements of the parameter. */
  private Method copy(String name, Type arr) {
    Var a = var(arr, "a");
    Var r = var(Type.INT_ARR, "r");
    Var k = var(Type.INT, "k");
    List<Stmt> body = new ArrayList<>();
    body.add(new Decl(Type.INT_ARR, "r", new NewArray(Type.INT_ARR, new Len(a))));
    body.add(loop("k", count(r), List.of(new ArrStore(r, k, element(arr, a, k)))));
    body.add(new Return(r));
    return make(name, List.of(new Param(arr, "a")), Type.INT_ARR, body, List.of());
  }

  /** {@code int a(int[][] m, int i, int j)}: a row of the parameter as a local, an element written through it, an element read through both. */
  private Method rows(String name) {
    Var m = var(Type.INT_ARR2, "m");
    Var i = var(Type.INT, "i");
    Var j = var(Type.INT, "j");
    Var row = var(Type.INT_ARR, "row");
    List<Stmt> body = new ArrayList<>();
    body.add(new Decl(Type.INT_ARR, "row", new Index(m, i)));
    body.add(new ArrStore(row, j, new Bin(op(), new Index(row, j), num(smallConstant()))));
    body.add(new Return(new Bin(op(), new Index(new Index(m, i), j), new Len(row))));
    return make(name, List.of(new Param(Type.INT_ARR2, "m"), new Param(Type.INT, "i"), new Param(Type.INT, "j")), Type.INT, body, List.of("pitfall:bounds-checks"));
  }

  /**
   * {@code int a(int[][] m, int x)}: every element of the first {@code x & 3} rows. The bound is not {@code m.length}: {@code kotlinc} writes
   * {@code checkcast [Ljava/lang/Object;} before the {@code arraylength} of an {@code Array<IntArray>}, which the lifter refuses, and the twin must be accepted.
   */
  private Method rowsSum(String name) {
    Var m = var(Type.INT_ARR2, "m");
    Var x = var(Type.INT, "x");
    Var i = var(Type.INT, "i");
    Var j = var(Type.INT, "j");
    Var row = var(Type.INT_ARR, "row");
    Var s = var(Type.INT, "s");
    List<Stmt> inner = new ArrayList<>();
    inner.add(new Decl(Type.INT_ARR, "row", new Index(m, i)));
    inner.add(loop("j", count(row), List.of(new Store(new Assign("s", new Bin(op(), s, new Bin(op(), new Index(row, j), x)))))));
    List<Stmt> body = new ArrayList<>();
    body.add(new Decl(Type.INT, "s", num(rng.nextInt(8))));
    body.add(loop("i", new Bin(Op.AND, x, num(3)), inner));
    body.add(new Return(s));
    return make(name, List.of(new Param(Type.INT_ARR2, "m"), new Param(Type.INT, "x")), Type.INT, body, List.of("pitfall:bounds-checks"));
  }

  /** {@code void a(int[][] m, int i, int n)}: a fresh row of {@code n & 3} elements into slot {@code i} (the move of docs/ownership.md section 6). */
  private Method rowStore(String name) {
    Var m = var(Type.INT_ARR2, "m");
    Var i = var(Type.INT, "i");
    Var n = var(Type.INT, "n");
    List<Stmt> body = new ArrayList<>();
    body.add(new ArrStore(m, i, new NewArray(Type.INT_ARR, new Bin(Op.AND, n, num(3)))));
    return make(name, List.of(new Param(Type.INT_ARR2, "m"), new Param(Type.INT, "i"), new Param(Type.INT, "n")), Type.VOID, body, List.of("pitfall:bounds-checks"));
  }

  /** {@code a[i]} read or written with an index that is any {@code int}: the bounds check. */
  private Method bounds(String name, Type arr) {
    Var a = var(arr, "a");
    Var i = var(Type.INT, "i");
    Var x = var(Type.INT, "x");
    List<String> marks = List.of("pitfall:bounds-checks");
    if (rng.chance(50)) {
      List<Stmt> body = new ArrayList<>();
      body.add(new ArrStore(a, i, elementValue(arr, a, i, x)));
      return make(name, List.of(new Param(arr, "a"), new Param(Type.INT, "i"), new Param(Type.INT, "x")), Type.VOID, body, marks);
    }
    Type t = sumType(arr);
    Expr last = rng.chance(30) ? new Index(a, new Bin(Op.SUB, new Len(a), num(1))) : new Index(a, i);
    Expr value = arr == Type.BOOL_ARR ? new Cond(last, num(1), num(0)) : last;
    return make(name, List.of(new Param(arr, "a"), new Param(Type.INT, "i")), t, List.of(new Return(value)), marks);
  }
}
