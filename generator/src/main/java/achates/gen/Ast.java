package achates.gen;

import java.util.List;

/**
 * The abstract program the generator builds before it writes source. Every expression is well typed on its own (no
 * implicit conversion: a conversion is a {@link Conv} node), and none is a constant expression of the compiler unless it
 * is a single {@link Const}, so {@code javac} emits exactly the instructions {@link Histogram} counts.
 */
final class Ast {
  private Ast() {}

  /**
   * The types of the tree. {@code BOOL}, {@code INT} and {@code LONG} are the types of expressions in M1 and M2. M3 adds the narrow
   * types (a declared type of a parameter, a local or an element: on the stack they are {@code int}, {@link #promoted}), the
   * arrays of primitives the generator makes, and {@code void}.
   */
  enum Type {
    BOOL("boolean", "Z"),
    INT("int", "I"),
    LONG("long", "J"),
    BYTE("byte", "B"),
    SHORT("short", "S"),
    CHAR("char", "C"),
    VOID("void", "V"),
    BOOL_ARR("boolean[]", "[Z"),
    BYTE_ARR("byte[]", "[B"),
    SHORT_ARR("short[]", "[S"),
    CHAR_ARR("char[]", "[C"),
    INT_ARR("int[]", "[I"),
    LONG_ARR("long[]", "[J"),
    INT_ARR2("int[][]", "[[I");

    final String javaName;
    final String descriptor;

    Type(String javaName, String descriptor) {
      this.javaName = javaName;
      this.descriptor = descriptor;
    }

    boolean isArray() {
      return descriptor.startsWith("[");
    }

    /** Whether a value of this type is a {@code byte}, {@code short} or {@code char}: an {@code int} on the stack. */
    boolean isNarrow() {
      return this == BYTE || this == SHORT || this == CHAR;
    }

    /** The type of the elements of an array type (a row of {@code int[][]} is {@code int[]}). */
    Type elem() {
      return switch (this) {
        case BOOL_ARR -> BOOL;
        case BYTE_ARR -> BYTE;
        case SHORT_ARR -> SHORT;
        case CHAR_ARR -> CHAR;
        case INT_ARR -> INT;
        case LONG_ARR -> LONG;
        case INT_ARR2 -> INT_ARR;
        default -> throw new IllegalStateException("not an array type: " + this);
      };
    }

    /** The type of a value of this type on the stack: {@code int} for the narrow types. */
    Type promoted() {
      return isNarrow() ? INT : this;
    }
  }

  enum Op {
    ADD("+"),
    SUB("-"),
    MUL("*"),
    DIV("/"),
    REM("%"),
    AND("&"),
    OR("|"),
    XOR("^"),
    SHL("<<"),
    SHR(">>"),
    USHR(">>>");

    final String symbol;

    Op(String symbol) {
      this.symbol = symbol;
    }

    boolean isShift() {
      return this == SHL || this == SHR || this == USHR;
    }
  }

  /** The six relations of {@code int} and {@code long}; the name is the suffix of {@code IF<cond>} and {@code IF_ICMP<cond>}. */
  enum Cmp {
    EQ("=="),
    NE("!="),
    LT("<"),
    GE(">="),
    GT(">"),
    LE("<=");

    final String symbol;

    Cmp(String symbol) {
      this.symbol = symbol;
    }

    /** The relation that is true exactly when this one is false. */
    Cmp negate() {
      return switch (this) {
        case EQ -> NE;
        case NE -> EQ;
        case LT -> GE;
        case GE -> LT;
        case GT -> LE;
        case LE -> GT;
      };
    }
  }

  sealed interface Expr permits Const, Var, Bin, Neg, Conv, Assign, Rel, AndAnd, OrOr, Cond, Call, NarrowVar, Narrow, Index, Len, NewArray {
    Type type();

    /** Whether the value depends on a variable, so the compiler cannot fold it. */
    boolean hasVar();
  }

  /** A literal. A boolean is 0 or 1. */
  record Const(Type type, long value) implements Expr {
    @Override
    public boolean hasVar() {
      return false;
    }
  }

  record Var(Type type, String name) implements Expr {
    @Override
    public boolean hasVar() {
      return true;
    }
  }

  /** {@code left op right}. The type is the left operand's; a shift's right operand is an int or a long. */
  record Bin(Op op, Expr left, Expr right) implements Expr {
    @Override
    public Type type() {
      return left.type();
    }

    @Override
    public boolean hasVar() {
      return left.hasVar() || right.hasVar();
    }
  }

  record Neg(Expr operand) implements Expr {
    @Override
    public Type type() {
      return operand.type();
    }

    @Override
    public boolean hasVar() {
      return operand.hasVar();
    }
  }

  /** {@code (to) operand} between int and long. */
  record Conv(Type to, Expr operand) implements Expr {
    @Override
    public Type type() {
      return to;
    }

    @Override
    public boolean hasVar() {
      return operand.hasVar();
    }
  }

  /** {@code name = value} used as an expression: the compiler duplicates the value before the store. */
  record Assign(String name, Expr value) implements Expr {
    @Override
    public Type type() {
      return value.type();
    }

    @Override
    public boolean hasVar() {
      return true;
    }
  }

  /** {@code left op right} on two {@code int}s or two {@code long}s: a boolean. */
  record Rel(Cmp op, Expr left, Expr right) implements Expr {
    @Override
    public Type type() {
      return Type.BOOL;
    }

    @Override
    public boolean hasVar() {
      return left.hasVar() || right.hasVar();
    }
  }

  /** {@code left && right}. */
  record AndAnd(Expr left, Expr right) implements Expr {
    @Override
    public Type type() {
      return Type.BOOL;
    }

    @Override
    public boolean hasVar() {
      return left.hasVar() || right.hasVar();
    }
  }

  /** {@code left || right}. */
  record OrOr(Expr left, Expr right) implements Expr {
    @Override
    public Type type() {
      return Type.BOOL;
    }

    @Override
    public boolean hasVar() {
      return left.hasVar() || right.hasVar();
    }
  }

  /** {@code cond ? whenTrue : whenFalse}; both arms have the same type. */
  record Cond(Expr cond, Expr whenTrue, Expr whenFalse) implements Expr {
    @Override
    public Type type() {
      return whenTrue.type();
    }

    @Override
    public boolean hasVar() {
      return cond.hasVar();
    }
  }

  /** A call of a static method of the same class. */
  record Call(String name, List<Expr> args, Type type) implements Expr {
    @Override
    public boolean hasVar() {
      return args.stream().anyMatch(Expr::hasVar);
    }
  }

  /** A read of a local or parameter declared {@code byte}, {@code short} or {@code char}: the {@code int} on the stack, so {@code type()} is {@code int}. */
  record NarrowVar(Type declared, String name) implements Expr {
    @Override
    public Type type() {
      return Type.INT;
    }

    @Override
    public boolean hasVar() {
      return true;
    }
  }

  /**
   * {@code (to) operand} for {@code to} a narrow type, on an {@code int} that is not itself narrow (so {@code javac} writes the
   * {@code i2b}, {@code i2s} or {@code i2c}). Its type is {@code int} where it is used in arithmetic, and the narrow type where it is
   * stored; {@code to} says which.
   */
  record Narrow(Type to, Expr operand) implements Expr {
    @Override
    public Type type() {
      return Type.INT;
    }

    @Override
    public boolean hasVar() {
      return operand.hasVar();
    }
  }

  /** {@code array[index]}: an element, on the stack the promoted element type, or a row of an {@code int[][]}. */
  record Index(Expr array, Expr index) implements Expr {
    @Override
    public Type type() {
      return array.type().elem().promoted();
    }

    @Override
    public boolean hasVar() {
      return true;
    }
  }

  /** {@code array.length}. */
  record Len(Expr array) implements Expr {
    @Override
    public Type type() {
      return Type.INT;
    }

    @Override
    public boolean hasVar() {
      return true;
    }
  }

  /** {@code new T[count]} of a one-dimensional array type: {@code newarray}. */
  record NewArray(Type arrayType, Expr count) implements Expr {
    @Override
    public Type type() {
      return arrayType;
    }

    @Override
    public boolean hasVar() {
      return true;
    }
  }

  sealed interface Stmt permits Decl, Store, IInc, Return, If, While, DoWhile, For, Break, Continue, Switch, Eval, Block, ArrStore, Compound, ReturnVoid {}

  /** {@code type name = init;} */
  record Decl(Type type, String name, Expr init) implements Stmt {}

  /** An assignment as a statement: {@code a = e;} or the chain {@code a = b = e;}. */
  record Store(Assign assign) implements Stmt {}

  /** {@code name += delta;} on an int: the compiler emits {@code iinc}. */
  record IInc(String name, int delta) implements Stmt {}

  record Return(Expr value) implements Stmt {}

  /** {@code if (cond) { then } else { otherwise }}; an empty {@code otherwise} is no else part, a single {@link If} is {@code else if}. */
  record If(Expr cond, List<Stmt> then, List<Stmt> otherwise) implements Stmt {}

  /** {@code label: while (cond) { body }}; a null {@code cond} is {@code while (true)}, a null {@code label} none. */
  record While(String label, Expr cond, List<Stmt> body) implements Stmt {}

  /** {@code label: do { body } while (cond);} */
  record DoWhile(String label, List<Stmt> body, Expr cond) implements Stmt {}

  /** {@code label: for (init; cond; update) { body }}: {@code init} is one {@link Decl}, {@code update} {@link IInc}s or {@link Store}s. */
  record For(String label, List<Stmt> init, Expr cond, List<Stmt> update, List<Stmt> body) implements Stmt {}

  /** {@code break;} or {@code break label;} */
  record Break(String label) implements Stmt {}

  /** {@code continue;} or {@code continue label;} */
  record Continue(String label) implements Stmt {}

  /** One group of a switch: its labels ({@code case}; none for a group of {@code default} alone), whether {@code default:} is among them, and its statements. */
  record Group(List<Long> labels, boolean isDefault, List<Stmt> body) {}

  /** {@code switch (selector) { groups }} on an int. */
  record Switch(Expr selector, List<Group> groups) implements Stmt {}

  /** A call as a statement: the result is dropped. */
  record Eval(Call call) implements Stmt {}

  /** {@code { statements }} */
  record Block(List<Stmt> body) implements Stmt {}

  /** {@code array[index] = value;} with {@code value} of the element type (a {@link Narrow} for a narrow element). */
  record ArrStore(Expr array, Expr index, Expr value) implements Stmt {}

  /** {@code name op= rhs;} on a local or parameter declared {@code byte}, {@code short} or {@code char}: {@code javac} narrows the result with {@code i2b}, {@code i2s} or {@code i2c}. */
  record Compound(String name, Type declared, Op op, Expr rhs) implements Stmt {}

  /** {@code return;} in a {@code void} method. */
  record ReturnVoid() implements Stmt {}

  record Param(Type type, String name) {}

  /**
   * A method. {@code marks} are the tokens of {@code plan/coverage.toml} that no scan of the tree can tell (the builder says
   * it made one); {@code entry} is a {@code public} method of the program, the others are helpers of the class.
   */
  record Method(String name, List<Param> params, Type ret, List<Stmt> body, List<String> marks, boolean entry) {
    Method(String name, List<Param> params, Type ret, List<Stmt> body) {
      this(name, params, ret, body, List.of(), true);
    }

    String descriptor() {
      StringBuilder sb = new StringBuilder("(");
      for (Param p : params) {
        sb.append(p.type().descriptor);
      }
      return sb.append(')').append(ret.descriptor).toString();
    }
  }

  record Program(String className, List<Method> methods) {}
}
