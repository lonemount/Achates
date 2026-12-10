package achates.gen;

import achates.gen.Ast.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.function.Predicate;

/** Reductions of the generator's own immutable program, never edits of source text. */
public final class Reduction {
  private Reduction() {}

  public enum Phase { STATEMENTS, EXPRESSIONS, CONSTANTS }

  /** The tree and the generator's object/table recipes, kept together through every candidate. */
  public static final class Program {
    private final long seed;
    private final Ast.Program tree;
    private final M4Programs.Objects objects;
    private final M5Programs.Extras extras;
    private final M6Programs.Extras m6;

    Program(long seed, Ast.Program tree, M4Programs.Objects objects, M5Programs.Extras extras) {
      this(seed, tree, objects, extras, null);
    }

    Program(long seed, Ast.Program tree, M4Programs.Objects objects, M5Programs.Extras extras, M6Programs.Extras m6) {
      this.seed = seed;
      this.tree = tree;
      this.objects = objects;
      this.extras = extras;
      this.m6 = m6;
    }

    public String className() { return tree.className(); }

    public String source(String language) {
      if (!List.of("java", "kotlin").contains(language)) throw new IllegalArgumentException("unknown language");
      String text = language.equals("java") ? JavaWriter.write(tree, seed) : KotlinWriter.write(tree, seed).source();
      if (extras != null) text = language.equals("java") ? extras.java(text) : extras.kotlin(text);
      if (objects != null) text = language.equals("java") ? objects.java(text) : objects.kotlin(text);
      if (m6 != null) text = language.equals("java") ? m6.java(text) : m6.kotlin(text);
      return text;
    }

    public int size(String language) { return source(language).getBytes(StandardCharsets.UTF_8).length; }

    /** One edit at a time, in deterministic preorder. Consumers can stop at the first kept candidate. */
    public Program shrink(Phase phase, String language, Predicate<Program> keep) {
      Program[] found = {this};
      int before = size(language);
      // Recipes have no statement/expression tree; their scalar fields participate in the constants pass.
      List<Object> roots = Arrays.asList(tree, objects, extras, m6);
      for (int r = 0; r < roots.size(); r++) {
        Object root = roots.get(r);
        int which = r;
        boolean kept = edits(root, phase, changed -> {
          Program candidate = new Program(seed, which == 0 ? (Ast.Program) changed : tree,
              which == 1 ? (M4Programs.Objects) changed : objects,
              which == 2 ? (M5Programs.Extras) changed : extras,
              which == 3 ? (M6Programs.Extras) changed : m6);
          int size;
          try {
            size = candidate.size(language);
          } catch (IllegalArgumentException | IllegalStateException ignored) {
            // A structural edit may not be writable in Kotlin. It is not a candidate.
            return false;
          }
          if (size < before && keep.test(candidate)) { found[0] = candidate; return true; }
          return false;
        });
        if (kept) break;
      }
      return found[0];
    }

    /** Stable, typed tree artifact for replay; not Java object serialization. */
    public byte[] encode() {
      try {
        var bytes = new ByteArrayOutputStream();
        try (var out = new DataOutputStream(bytes)) {
          out.writeUTF("achates-reduction/1"); out.writeLong(seed);
          write(out, tree); write(out, objects); write(out, extras); write(out, m6);
        }
        return bytes.toByteArray();
      } catch (IOException e) { throw new UncheckedIOException(e); }
    }
  }

  /** Reconstruct a single tree by the same schedule as Generator.generate. */
  public static Program original(Generator.Options options, int index) throws Generator.GenException {
    Generator.check(options);
    if (options.nearMiss()) throw new Generator.GenException("reduce does not take near misses");
    if (index < 0 || index >= options.count()) throw new Generator.GenException("program index outside count");
    boolean m6 = options.features().equals(Generator.FEATURES_M6);
    boolean m5 = m6 || options.features().equals(Generator.FEATURES_M5);
    boolean m4 = m5 || options.features().equals(Generator.FEATURES_M4);
    Ast.Program tree = options.features().equals(Generator.FEATURES_M1) ? ProgramGenerator.program(options.seed(), index)
        : options.features().equals(Generator.FEATURES_M2) ? M2Programs.program(options.seed(), index).program()
        : M3Programs.program(options.seed(), index).program();
    return new Program(options.seed(), tree, m4 ? M4Programs.objects(options.seed(), index, tree.className()) : null,
        m5 ? M5Programs.extras(options.seed(), index, tree.className()) : null,
        m6 ? M6Programs.extras(options.seed(), index, tree.className()) : null);
  }

  /** Only a fixed catalog of generator records and enums may be decoded. No class name is loaded from the artifact. */
  public static Program decode(byte[] bytes) throws IOException {
    if (bytes.length > 16 * 1024 * 1024) throw new IOException("reduction tree too large");
    try (var in = new DataInputStream(new ByteArrayInputStream(bytes))) {
      if (!in.readUTF().equals("achates-reduction/1")) throw new IOException("unknown reduction tree schema");
      long seed = in.readLong();
      Ast.Program tree = (Ast.Program) read(in, 0);
      M4Programs.Objects objects = (M4Programs.Objects) read(in, 0);
      M5Programs.Extras extras = (M5Programs.Extras) read(in, 0);
      M6Programs.Extras m6 = in.available() == 0 ? null : (M6Programs.Extras) read(in, 0);
      Program p = new Program(seed, tree, objects, extras, m6);
      if (in.read() != -1 || !p.className().matches("G[0-9]{4}")) throw new IOException("invalid reduction tree");
      return p;
    } catch (RuntimeException e) {
      throw new IOException("invalid reduction tree", e);
    }
  }

  private static List<Object> alternatives(Object node, Phase phase) {
    List<Object> out = new ArrayList<>();
    if (phase == Phase.STATEMENTS) {
      if (node instanceof List<?> list && !list.isEmpty() && (list.getFirst() instanceof Stmt || list.getFirst() instanceof Method)) {
        for (int width = list.size(); width >= 1; width /= 2) {
          for (int from = 0; from + width <= list.size(); from++) {
            List<Object> reduced = new ArrayList<>(list);
            reduced.subList(from, from + width).clear(); out.add(List.copyOf(reduced));
          }
        }
      }
      if (node instanceof If i) { out.add(new Block(i.then())); out.add(new Block(i.otherwise())); }
      if (node instanceof Block b && b.body().size() == 1) out.add(b.body().getFirst());
    } else if (phase == Phase.EXPRESSIONS && node instanceof Expr expr && !(expr instanceof Const) && !(expr instanceof Var) && !(expr instanceof NarrowVar)) {
      for (Object child : children(node)) if (child instanceof Expr e && e.type() == expr.type()) out.add(e);
      if (!expr.type().isArray() && expr.type() != Type.VOID) out.add(new Const(expr.type(), 0));
    } else if (phase == Phase.CONSTANTS) {
      if (node instanceof Const c) {
        for (long n : smaller(c.value())) if (c.type() != Type.BOOL || n == 0 || n == 1) out.add(new Const(c.type(), n));
      }
      if (node instanceof IInc i) for (long n : smaller(i.delta())) out.add(new IInc(i.name(), (int) n));
      // Primitive fields are used only by the finite recipes here. AST literal and iinc fields use their typed alternatives above.
      if (node instanceof M4Programs.Objects o) {
        for (long n : smaller(o.initial())) out.add(new M4Programs.Objects(o.owner(), o.leaf(), o.value(), (int) n, o.wide()));
        for (long n : smaller(o.wide())) out.add(new M4Programs.Objects(o.owner(), o.leaf(), o.value(), o.initial(), n));
      }
      if (node instanceof M5Programs.Extras e) {
        for (long n : smaller(e.initial())) out.add(new M5Programs.Extras(e.owner(), e.element(), e.wide(), e.shift(), (int) n));
        for (long n : smaller(e.shift())) out.add(new M5Programs.Extras(e.owner(), e.element(), e.wide(), (int) n, e.initial()));
      }
      if (node instanceof M6Programs.Extras e) {
        for (long n : smaller(e.fallback())) out.add(new M6Programs.Extras(e.owner(), (int) n, e.step(), e.bias()));
        for (long n : smaller(e.step())) out.add(new M6Programs.Extras(e.owner(), e.fallback(), (int) n, e.bias()));
        for (long n : smaller(e.bias())) out.add(new M6Programs.Extras(e.owner(), e.fallback(), e.step(), (int) n));
      }
    }
    return out;
  }

  private static List<Long> smaller(long value) {
    if (value == 0) return List.of();
    var out = new LinkedHashSet<Long>();
    out.add(0L);
    if (value != 1 && value != -1) { out.add(value < 0 ? -1L : 1L); out.add(value / 2); }
    return List.copyOf(out);
  }

  private static boolean edits(Object node, Phase phase, Predicate<Object> sink) {
    if (node == null) return false;
    for (Object alternative : alternatives(node, phase)) if (sink.test(alternative)) return true;
    // Constants are atomic; don't change their type or their numeric field by a generic walk.
    if (node instanceof Const || node instanceof IInc) return false;
    List<Object> children = children(node);
    for (int i = 0; i < children.size(); i++) {
      int field = i;
      if (edits(children.get(i), phase, changed -> {
        List<Object> args = new ArrayList<>(children); args.set(field, changed);
        Object rebuilt;
        try { rebuilt = rebuild(node, args); }
        catch (IllegalArgumentException ignored) { return false; } // Store requires Assign, for example.
        return sink.test(rebuilt);
      })) return true;
    }
    return false;
  }

  private static List<Object> fields(Object... values) { return new ArrayList<>(Arrays.asList(values)); }

  /** The fields of a generator record in declaration order, or the elements of a list. Spelled out, never reflective. */
  private static List<Object> children(Object node) {
    return switch (node) {
      case null -> List.of();
      case List<?> list -> new ArrayList<>(list);
      case Const n -> fields(n.type(), n.value());
      case Var n -> fields(n.type(), n.name());
      case Bin n -> fields(n.op(), n.left(), n.right());
      case Neg n -> fields(n.operand());
      case Conv n -> fields(n.to(), n.operand());
      case Assign n -> fields(n.name(), n.value());
      case Rel n -> fields(n.op(), n.left(), n.right());
      case AndAnd n -> fields(n.left(), n.right());
      case OrOr n -> fields(n.left(), n.right());
      case Cond n -> fields(n.cond(), n.whenTrue(), n.whenFalse());
      case Call n -> fields(n.name(), n.args(), n.type());
      case NarrowVar n -> fields(n.declared(), n.name());
      case Narrow n -> fields(n.to(), n.operand());
      case Index n -> fields(n.array(), n.index());
      case Len n -> fields(n.array());
      case NewArray n -> fields(n.arrayType(), n.count());
      case Decl n -> fields(n.type(), n.name(), n.init());
      case Store n -> fields(n.assign());
      case IInc n -> fields(n.name(), n.delta());
      case Return n -> fields(n.value());
      case If n -> fields(n.cond(), n.then(), n.otherwise());
      case While n -> fields(n.label(), n.cond(), n.body());
      case DoWhile n -> fields(n.label(), n.body(), n.cond());
      case For n -> fields(n.label(), n.init(), n.cond(), n.update(), n.body());
      case Break n -> fields(n.label());
      case Continue n -> fields(n.label());
      case Group n -> fields(n.labels(), n.isDefault(), n.body());
      case Switch n -> fields(n.selector(), n.groups());
      case Eval n -> fields(n.call());
      case Block n -> fields(n.body());
      case ArrStore n -> fields(n.array(), n.index(), n.value());
      case Compound n -> fields(n.name(), n.declared(), n.op(), n.rhs());
      case ReturnVoid n -> fields();
      case Param n -> fields(n.type(), n.name());
      case Ast.Method n -> fields(n.name(), n.params(), n.ret(), n.body(), n.marks(), n.entry());
      case Ast.Program n -> fields(n.className(), n.methods());
      case M4Programs.Objects n -> fields(n.owner(), n.leaf(), n.value(), n.initial(), n.wide());
      case M5Programs.Element n -> fields(n.descriptor(), n.java(), n.kotlin(), n.array(), n.factory());
      case M5Programs.Extras n -> fields(n.owner(), n.element(), n.wide(), n.shift(), n.initial());
      case M6Programs.Extras n -> fields(n.owner(), n.fallback(), n.step(), n.bias());
      default -> List.of();
    };
  }

  private static String nodeName(Object node) {
    if (node instanceof M6Programs.Extras) return "M6Extras";
    return node.getClass().getSimpleName();
  }

  private static Object rebuild(Object node, List<Object> args) {
    if (node instanceof List<?>) return List.copyOf(args);
    try { return make(nodeName(node), args); }
    catch (RuntimeException e) { throw new IllegalArgumentException("invalid tree edit", e); }
  }

  /** A record by simple name from its fields. A wrong arity, field type or invariant is a RuntimeException. */
  @SuppressWarnings("unchecked")
  private static Object make(String name, List<Object> a) {
    return switch (name) {
      case "Const" -> new Const((Ast.Type) a.get(0), (Long) a.get(1));
      case "Var" -> new Var((Ast.Type) a.get(0), (String) a.get(1));
      case "Bin" -> new Bin((Op) a.get(0), (Expr) a.get(1), (Expr) a.get(2));
      case "Neg" -> new Neg((Expr) a.get(0));
      case "Conv" -> new Conv((Ast.Type) a.get(0), (Expr) a.get(1));
      case "Assign" -> new Assign((String) a.get(0), (Expr) a.get(1));
      case "Rel" -> new Rel((Cmp) a.get(0), (Expr) a.get(1), (Expr) a.get(2));
      case "AndAnd" -> new AndAnd((Expr) a.get(0), (Expr) a.get(1));
      case "OrOr" -> new OrOr((Expr) a.get(0), (Expr) a.get(1));
      case "Cond" -> new Cond((Expr) a.get(0), (Expr) a.get(1), (Expr) a.get(2));
      case "Call" -> new Call((String) a.get(0), (List<Expr>) a.get(1), (Ast.Type) a.get(2));
      case "NarrowVar" -> new NarrowVar((Ast.Type) a.get(0), (String) a.get(1));
      case "Narrow" -> new Narrow((Ast.Type) a.get(0), (Expr) a.get(1));
      case "Index" -> new Index((Expr) a.get(0), (Expr) a.get(1));
      case "Len" -> new Len((Expr) a.get(0));
      case "NewArray" -> new NewArray((Ast.Type) a.get(0), (Expr) a.get(1));
      case "Decl" -> new Decl((Ast.Type) a.get(0), (String) a.get(1), (Expr) a.get(2));
      case "Store" -> new Store((Assign) a.get(0));
      case "IInc" -> new IInc((String) a.get(0), (Integer) a.get(1));
      case "Return" -> new Return((Expr) a.get(0));
      case "If" -> new If((Expr) a.get(0), (List<Stmt>) a.get(1), (List<Stmt>) a.get(2));
      case "While" -> new While((String) a.get(0), (Expr) a.get(1), (List<Stmt>) a.get(2));
      case "DoWhile" -> new DoWhile((String) a.get(0), (List<Stmt>) a.get(1), (Expr) a.get(2));
      case "For" -> new For((String) a.get(0), (List<Stmt>) a.get(1), (Expr) a.get(2), (List<Stmt>) a.get(3), (List<Stmt>) a.get(4));
      case "Break" -> new Break((String) a.get(0));
      case "Continue" -> new Continue((String) a.get(0));
      case "Group" -> new Group((List<Long>) a.get(0), (Boolean) a.get(1), (List<Stmt>) a.get(2));
      case "Switch" -> new Switch((Expr) a.get(0), (List<Group>) a.get(1));
      case "Eval" -> new Eval((Call) a.get(0));
      case "Block" -> new Block((List<Stmt>) a.get(0));
      case "ArrStore" -> new ArrStore((Expr) a.get(0), (Expr) a.get(1), (Expr) a.get(2));
      case "Compound" -> new Compound((String) a.get(0), (Ast.Type) a.get(1), (Op) a.get(2), (Expr) a.get(3));
      case "ReturnVoid" -> { if (!a.isEmpty()) throw new IllegalArgumentException("arity"); yield new ReturnVoid(); }
      case "Param" -> new Param((Ast.Type) a.get(0), (String) a.get(1));
      case "Method" -> new Ast.Method((String) a.get(0), (List<Param>) a.get(1), (Ast.Type) a.get(2), (List<Stmt>) a.get(3), (List<String>) a.get(4), (Boolean) a.get(5));
      case "Program" -> new Ast.Program((String) a.get(0), (List<Ast.Method>) a.get(1));
      case "Objects" -> new M4Programs.Objects((String) a.get(0), (Boolean) a.get(1), (Boolean) a.get(2), (Integer) a.get(3), (Long) a.get(4));
      case "Element" -> new M5Programs.Element((String) a.get(0), (String) a.get(1), (String) a.get(2), (String) a.get(3), (String) a.get(4));
      case "Extras" -> new M5Programs.Extras((String) a.get(0), (M5Programs.Element) a.get(1), (Boolean) a.get(2), (Integer) a.get(3), (Integer) a.get(4));
      case "M6Extras" -> new M6Programs.Extras((String) a.get(0), (Integer) a.get(1), (Integer) a.get(2), (Integer) a.get(3));
      default -> throw new IllegalArgumentException("unknown generator record");
    };
  }

  private static Enum<?> constant(String type, String name) throws IOException {
    Enum<?>[] values = switch (type) {
      case "Type" -> Ast.Type.values();
      case "Op" -> Op.values();
      case "Cmp" -> Cmp.values();
      default -> throw new IOException("unknown generator enum");
    };
    return Arrays.stream(values).filter(e -> e.name().equals(name)).findFirst().orElseThrow(() -> new IOException("unknown enum value"));
  }

  private static void write(DataOutputStream out, Object node) throws IOException {
    if (node == null) { out.writeByte(0); return; }
    if (node instanceof String s) { out.writeByte(1); out.writeUTF(s); return; }
    if (node instanceof Integer n) { out.writeByte(2); out.writeInt(n); return; }
    if (node instanceof Long n) { out.writeByte(3); out.writeLong(n); return; }
    if (node instanceof Boolean b) { out.writeByte(4); out.writeBoolean(b); return; }
    if (node instanceof Enum<?> e) { out.writeByte(5); out.writeUTF(e.getClass().getSimpleName()); out.writeUTF(e.name()); return; }
    if (node instanceof List<?> list) { out.writeByte(6); out.writeInt(list.size()); for (Object x : list) write(out, x); return; }
    List<Object> children = children(node);
    if (children.isEmpty() && !(node instanceof ReturnVoid)) throw new IOException("unknown generator node");
    out.writeByte(7); out.writeUTF(nodeName(node)); out.writeByte(children.size());
    for (Object child : children) write(out, child);
  }

  private static Object read(DataInputStream in, int depth) throws IOException {
    if (depth > 256) throw new IOException("reduction tree too deep");
    return switch (in.readUnsignedByte()) {
      case 0 -> null;
      case 1 -> in.readUTF();
      case 2 -> in.readInt();
      case 3 -> in.readLong();
      case 4 -> in.readBoolean();
      case 5 -> constant(in.readUTF(), in.readUTF());
      case 6 -> {
        int size = in.readInt(); if (size < 0 || size > 100_000) throw new IOException("invalid tree list size");
        List<Object> list = new ArrayList<>(); for (int i = 0; i < size; i++) list.add(read(in, depth + 1)); yield List.copyOf(list);
      }
      case 7 -> {
        String name = in.readUTF(); int arity = in.readUnsignedByte();
        List<Object> args = new ArrayList<>(); for (int i = 0; i < arity; i++) args.add(read(in, depth + 1));
        yield make(name, args);
      }
      default -> throw new IOException("unknown tree tag");
    };
  }
}
