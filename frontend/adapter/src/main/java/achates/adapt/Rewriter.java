package achates.adapt;

import com.sun.source.tree.AssertTree;
import com.sun.source.tree.ClassTree;
import com.sun.source.tree.CompilationUnitTree;
import com.sun.source.tree.DoWhileLoopTree;
import com.sun.source.tree.EnhancedForLoopTree;
import com.sun.source.tree.ExpressionStatementTree;
import com.sun.source.tree.ExpressionTree;
import com.sun.source.tree.ForLoopTree;
import com.sun.source.tree.IdentifierTree;
import com.sun.source.tree.ImportTree;
import com.sun.source.tree.LambdaExpressionTree;
import com.sun.source.tree.MemberSelectTree;
import com.sun.source.tree.MethodInvocationTree;
import com.sun.source.tree.MethodTree;
import com.sun.source.tree.Tree;
import com.sun.source.tree.TryTree;
import com.sun.source.tree.VariableTree;
import com.sun.source.tree.WhileLoopTree;
import com.sun.source.util.JavacTask;
import com.sun.source.util.SourcePositions;
import com.sun.source.util.TreeScanner;
import com.sun.source.util.Trees;
import java.io.IOException;
import java.net.URI;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.function.Supplier;
import java.util.regex.Pattern;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.ToolProvider;

/**
 * Turns an SV-COMP task's {@code main} into an entry method with parameters (PLAN §9.3; {@code docs/fixture-format.md} section 13).
 *
 * <p>The JDK's parser gives positions, and the changes are edits of the source text at those positions, so that every comment, notice and line the program
 * has is kept. The changes:
 * <ul>
 *   <li>{@code public static void main(String[] args)} becomes {@code public static void entry(T0 nondet0, ...)}: one parameter for each call of a
 *       {@code Verifier.nondet<T>()} that runs at most once (in the straight-line body of {@code main}: no loop, no lambda, no local or anonymous class), in
 *       source order, and the call is the parameter. The set of runs of the new method over all its arguments is the set of runs of {@code main} over all
 *       the choices of its calls;
 *   <li>{@code assert c;} (and {@code assert c : m;}) anywhere becomes {@code { if (!(c)) throw new AssertionError(m); }}: the assertion fails, whatever the
 *       flags of the run, as an {@code AssertionError} that leaves the entry unless the program catches it;
 *   <li>{@code Verifier.assume(c);} in the body of {@code main} becomes {@code { if (!(c)) return; }}: a run that does not satisfy the assumption stops;
 *   <li>the class {@code Main} takes the name of the fixture, and the import of {@code Verifier} goes.
 * </ul>
 * Anything else that {@code Verifier} offers, a use of {@code args}, a second file, a package, an import outside {@code java.*}, a name that the new code
 * would take, or a nondeterministic call that can run twice is a skip with a reason code.
 */
final class Rewriter {
  private Rewriter() {}

  /** One parameter of the entry: its name, its type, the line of the call it stands for, and the call. */
  record Param(String name, String type, int line, String call) {}

  /**
   * The result of the rewrite.
   *
   * @param body the program text with the edits applied (no header of the fixture, no package line); null when skipped
   * @param headerEnd the start of the first type declaration of the original, or its length when it cannot be parsed
   * @param skip why the program is not adapted; null when it is
   */
  record Result(String body, int headerEnd, List<Param> params, int asserts, int assumes, int renames, Licensing.Skip skip) {}

  static final String ENTRY = "entry";
  private static final String PKG = "org.sosy_lab.sv_benchmarks";
  private static final Map<String, String> NONDET = Map.of("nondetBoolean", "boolean", "nondetByte", "byte", "nondetChar", "char", "nondetShort", "short",
      "nondetInt", "int", "nondetLong", "long", "nondetFloat", "float", "nondetDouble", "double");

  /** A change to the text: the span [start, end) is written as {@code render}; an edit inside another is applied by the outer one's slices. */
  private record Edit(int start, int end, Supplier<String> render) {}

  private static Result skipped(String code, String detail, int headerEnd) {
    return new Result(null, headerEnd, List.of(), 0, 0, 0, new Licensing.Skip(code, detail, ""));
  }

  /** Rewrites {@code source}; {@code newName} is the name the class that holds {@code main} takes. */
  static Result rewrite(String source, String newName) throws IOException {
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    if (javac == null) {
      throw new IOException("no system Java compiler: the adapter needs a JDK");
    }
    DiagnosticCollector<JavaFileObject> diags = new DiagnosticCollector<>();
    JavaFileObject file = new SimpleJavaFileObject(URI.create("string:///Main.java"), JavaFileObject.Kind.SOURCE) {
      @Override
      public CharSequence getCharContent(boolean ignoreEncodingErrors) {
        return source;
      }
    };
    JavacTask task = (JavacTask) javac.getTask(null, null, diags, List.of("-proc:none", "--release", "21"), null, List.of(file));
    Iterable<? extends CompilationUnitTree> parsed = task.parse();
    for (Diagnostic<? extends JavaFileObject> d : diags.getDiagnostics()) {
      if (d.getKind() == Diagnostic.Kind.ERROR) {
        return skipped("PARSE_ERROR", "line " + d.getLineNumber() + ": " + d.getMessage(java.util.Locale.ROOT), source.length());
      }
    }
    CompilationUnitTree unit = parsed.iterator().next();
    SourcePositions sp = Trees.instance(task).getSourcePositions();
    int headerEnd = source.length();
    for (Tree t : unit.getTypeDecls()) {
      if (t instanceof ClassTree) {
        headerEnd = (int) sp.getStartPosition(unit, t);
        break;
      }
    }
    if (unit.getPackageName() != null) {
      return skipped("HAS_PACKAGE", "the program has a package line; an SV-COMP task is in the default package", headerEnd);
    }
    List<Edit> edits = new ArrayList<>();
    for (ImportTree imp : unit.getImports()) {
      String name = imp.getQualifiedIdentifier().toString();
      if (name.equals(PKG + ".Verifier") && !imp.isStatic()) {
        edits.add(new Edit((int) sp.getStartPosition(unit, imp), (int) sp.getEndPosition(unit, imp), () -> ""));
      } else if (name.startsWith(PKG)) {
        return skipped("UNSUPPORTED_VERIFIER_API", "the import " + name, headerEnd);
      } else if (!(name.startsWith("java.") || name.startsWith("javax."))) {
        return skipped("EXTERNAL_IMPORT", name, headerEnd);
      }
    }
    // The class and the method main.
    ClassTree mainClass = null;
    MethodTree main = null;
    for (Tree t : unit.getTypeDecls()) {
      if (!(t instanceof ClassTree c)) {
        continue;
      }
      for (Tree m : c.getMembers()) {
        if (m instanceof MethodTree mt && isMain(mt)) {
          if (main != null) {
            return skipped("AMBIGUOUS_MAIN", "more than one public static void main(String[])", headerEnd);
          }
          main = mt;
          mainClass = c;
        }
      }
    }
    if (main == null) {
      return skipped("NO_MAIN", "no public static void main(String[]) in a top-level class", headerEnd);
    }
    String mainName = mainClass.getSimpleName().toString();
    String codeOnly = JavaLex.codeOnly(source);
    if (Pattern.compile("\\bnondet\\d+\\b").matcher(codeOnly).find() || Pattern.compile("\\b" + ENTRY + "\\b").matcher(codeOnly).find()) {
      return skipped("NAME_CLASH", "the program uses a name the entry takes (" + ENTRY + ", nondet<N>)", headerEnd);
    }
    if (!newName.equals(mainName) && !JavaLex.identifiers(source, newName).isEmpty()) {
      return skipped("NAME_CLASH", "the program uses the name " + newName + ", which the class takes", headerEnd);
    }
    // The body of main and the rest.
    Scan scan = new Scan(unit, sp, source, main);
    scan.scan(unit, null);
    if (scan.violation != null) {
      return skipped(scan.violation[0], scan.violation[1], headerEnd);
    }
    if (scan.argsUsed) {
      return skipped("ARGS_USED", "main reads its parameter " + main.getParameters().get(0).getName(), headerEnd);
    }
    // Parameters, in source order.
    List<Scan.Nondet> calls = new ArrayList<>(scan.nondets);
    calls.sort(Comparator.comparingInt(Scan.Nondet::start));
    List<Param> params = new ArrayList<>();
    for (int i = 0; i < calls.size(); i++) {
      Scan.Nondet c = calls.get(i);
      String pname = "nondet" + i;
      params.add(new Param(pname, c.type(), c.line(), "Verifier." + c.method() + "()"));
      edits.add(new Edit(c.start(), c.end(), () -> pname));
    }
    edits.addAll(scan.edits);
    // main's declaration: its name, and its parameter.
    VariableTree arg = main.getParameters().get(0);
    int ps = (int) sp.getStartPosition(unit, arg);
    int pe = (int) sp.getEndPosition(unit, arg);
    int ms = (int) sp.getStartPosition(unit, main);
    List<Integer> nameAt = JavaLex.identifiers(source.substring(ms, ps), "main");
    if (nameAt.isEmpty()) {
      return skipped("NO_MAIN", "the name of main is not found in its declaration", headerEnd);
    }
    int nameStart = ms + nameAt.get(nameAt.size() - 1);
    edits.add(new Edit(nameStart, nameStart + 4, () -> ENTRY));
    String list = String.join(", ", params.stream().map(p -> p.type() + " " + p.name()).toList());
    edits.add(new Edit(ps, pe, () -> list));
    // The class's name.
    int renames = 0;
    if (!newName.equals(mainName)) {
      for (int at : JavaLex.identifiers(source, mainName)) {
        edits.add(new Edit(at, at + mainName.length(), () -> newName));
        renames++;
      }
    }
    edits.sort(Comparator.comparingInt(Edit::start).thenComparingInt(e -> -e.end()));
    Slicer slicer = new Slicer(source, edits);
    scan.setSlicer(slicer);
    String body = slicer.slice(0, source.length());
    for (String leftover : List.of("Verifier", "sv_benchmarks")) {
      if (!JavaLex.identifiers(body, leftover).isEmpty()) {
        return skipped("UNSUPPORTED_VERIFIER_API", "the program still names " + leftover + " after the rewrite", headerEnd);
      }
    }
    return new Result(body, headerEnd, List.copyOf(params), scan.asserts, scan.assumes, renames, null);
  }

  private static boolean isMain(MethodTree m) {
    if (!m.getName().contentEquals("main") || m.getParameters().size() != 1 || m.getReturnType() == null) {
      return false;
    }
    String type = m.getParameters().get(0).getType().toString();
    var flags = m.getModifiers().getFlags();
    return m.getReturnType().toString().equals("void")
        && flags.contains(javax.lang.model.element.Modifier.PUBLIC) && flags.contains(javax.lang.model.element.Modifier.STATIC)
        && (type.equals("String[]") || type.equals("java.lang.String[]") || type.equals("String...") || type.equals("java.lang.String..."));
  }

  /** The text with the edits applied; an edit nested in another is applied inside the outer one's slices. */
  private record Slicer(String text, List<Edit> edits) {
    String slice(int a, int b) {
      StringBuilder sb = new StringBuilder();
      int cur = a;
      for (Edit e : edits) {
        if (e.start() < cur || e.start() < a || e.end() > b) {
          continue;
        }
        sb.append(text, cur, e.start()).append(e.render().get());
        cur = e.end();
      }
      return sb.append(text, cur, b).toString();
    }
  }

  /** The scan of the tree: where the nondeterministic calls, the assumptions and the assertions are, and whether the run of each is clear. */
  private static final class Scan extends TreeScanner<Void, Void> {
    record Nondet(int start, int end, String type, int line, String method) {}

    private final CompilationUnitTree unit;
    private final SourcePositions sp;
    private final String text;
    private final MethodTree main;
    final List<Nondet> nondets = new ArrayList<>();
    final List<Edit> edits = new ArrayList<>();
    String[] violation;
    boolean argsUsed;
    int asserts;
    int assumes;
    private boolean inMain;
    private int loops;
    private int finallies;
    private int nested;
    private Slicer slicer;

    Scan(CompilationUnitTree unit, SourcePositions sp, String text, MethodTree main) {
      this.unit = unit;
      this.sp = sp;
      this.text = text;
      this.main = main;
    }

    /** The edits are sorted once the scan is over; a slice is cut after that, by the slicer the rewrite hands over. */
    void setSlicer(Slicer s) {
      this.slicer = s;
    }

    private String slice(int a, int b) {
      return slicer.slice(a, b);
    }

    private void violate(String code, String detail) {
      if (violation == null) {
        violation = new String[] {code, detail};
      }
    }

    private int line(Tree t) {
      return (int) unit.getLineMap().getLineNumber(sp.getStartPosition(unit, t));
    }

    @Override
    public Void visitMethod(MethodTree m, Void v) {
      boolean old = inMain;
      inMain = m == main;
      int l = loops;
      int f = finallies;
      int n = nested;
      if (inMain) {
        loops = 0;
        finallies = 0;
        nested = 0;
      }
      super.visitMethod(m, v);
      inMain = old;
      loops = l;
      finallies = f;
      nested = n;
      return null;
    }

    @Override
    public Void visitClass(ClassTree c, Void v) {
      if (inMain) {
        nested++;
      }
      super.visitClass(c, v);
      if (inMain) {
        nested--;
      }
      return null;
    }

    @Override
    public Void visitLambdaExpression(LambdaExpressionTree l, Void v) {
      if (inMain) {
        nested++;
      }
      super.visitLambdaExpression(l, v);
      if (inMain) {
        nested--;
      }
      return null;
    }

    @Override
    public Void visitForLoop(ForLoopTree t, Void v) {
      loops++;
      super.visitForLoop(t, v);
      loops--;
      return null;
    }

    @Override
    public Void visitEnhancedForLoop(EnhancedForLoopTree t, Void v) {
      loops++;
      super.visitEnhancedForLoop(t, v);
      loops--;
      return null;
    }

    @Override
    public Void visitWhileLoop(WhileLoopTree t, Void v) {
      loops++;
      super.visitWhileLoop(t, v);
      loops--;
      return null;
    }

    @Override
    public Void visitDoWhileLoop(DoWhileLoopTree t, Void v) {
      loops++;
      super.visitDoWhileLoop(t, v);
      loops--;
      return null;
    }

    @Override
    public Void visitTry(TryTree t, Void v) {
      boolean fin = t.getFinallyBlock() != null;
      if (fin) {
        finallies++;
      }
      super.visitTry(t, v);
      if (fin) {
        finallies--;
      }
      return null;
    }

    @Override
    public Void visitIdentifier(IdentifierTree id, Void v) {
      if (inMain && id.getName().contentEquals(main.getParameters().get(0).getName())) {
        argsUsed = true;
      }
      return super.visitIdentifier(id, v);
    }

    @Override
    public Void visitAssert(AssertTree a, Void v) {
      asserts++;
      ExpressionTree cond = a.getCondition();
      ExpressionTree detail = a.getDetail();
      int cs = (int) sp.getStartPosition(unit, cond);
      int ce = (int) sp.getEndPosition(unit, cond);
      int ds = detail == null ? 0 : (int) sp.getStartPosition(unit, detail);
      int de = detail == null ? 0 : (int) sp.getEndPosition(unit, detail);
      edits.add(new Edit((int) sp.getStartPosition(unit, a), (int) sp.getEndPosition(unit, a), () -> "{ if (!(" + slice(cs, ce) + ")) throw new AssertionError("
          + (detail == null ? "" : slice(ds, de)) + "); }"));
      return super.visitAssert(a, v);
    }

    @Override
    public Void visitExpressionStatement(ExpressionStatementTree s, Void v) {
      if (s.getExpression() instanceof MethodInvocationTree call) {
        String name = verifierMethod(call);
        if (name != null && name.equals("assume")) {
          if (call.getArguments().size() != 1) {
            violate("UNSUPPORTED_VERIFIER_API", "assume with " + call.getArguments().size() + " arguments, line " + line(s));
          } else if (!(inMain && nested == 0 && finallies == 0)) {
            violate("ASSUME_CONTEXT", "Verifier.assume at line " + line(s) + " is not in the body of main, or is in a try with a finally");
          } else {
            assumes++;
            ExpressionTree cond = call.getArguments().get(0);
            int cs = (int) sp.getStartPosition(unit, cond);
            int ce = (int) sp.getEndPosition(unit, cond);
            edits.add(new Edit((int) sp.getStartPosition(unit, s), (int) sp.getEndPosition(unit, s), () -> "{ if (!(" + slice(cs, ce) + ")) return; }"));
          }
          scan(call.getArguments(), v);
          return null;
        }
        if (name != null && NONDET.containsKey(name)) {
          // A call whose value is dropped: the statement is empty, and the call is a parameter still.
          visitMethodInvocation(call, v);
          edits.add(new Edit((int) sp.getStartPosition(unit, s), (int) sp.getEndPosition(unit, s), () -> ";"));
          return null;
        }
      }
      return super.visitExpressionStatement(s, v);
    }

    @Override
    public Void visitMethodInvocation(MethodInvocationTree call, Void v) {
      String name = verifierMethod(call);
      if (name == null) {
        return super.visitMethodInvocation(call, v);
      }
      String type = NONDET.get(name);
      if (type == null) {
        violate("UNSUPPORTED_VERIFIER_API", "Verifier." + name + " at line " + line(call));
      } else if (!call.getArguments().isEmpty()) {
        violate("UNSUPPORTED_VERIFIER_API", "Verifier." + name + " with arguments at line " + line(call));
      } else if (!(inMain && loops == 0 && nested == 0)) {
        violate("NONDET_REPEATED", "Verifier." + name + " at line " + line(call) + " is not in the straight-line body of main (a loop, a lambda, a local class or another method)");
      } else {
        nondets.add(new Nondet((int) sp.getStartPosition(unit, call), (int) sp.getEndPosition(unit, call), type, line(call), name));
      }
      return null;
    }

    /** The method of {@code Verifier} that {@code call} calls, or null for any other call. */
    private static String verifierMethod(MethodInvocationTree call) {
      if (call.getMethodSelect() instanceof MemberSelectTree ms) {
        String owner = ms.getExpression().toString();
        if (owner.equals("Verifier") || owner.equals(PKG + ".Verifier")) {
          return ms.getIdentifier().toString();
        }
      }
      return null;
    }
  }
}
