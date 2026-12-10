package achates.gen;

import achates.gen.Ast.Group;
import achates.gen.Ast.Method;
import achates.gen.Ast.Op;
import achates.gen.Ast.Param;
import achates.gen.Ast.Program;
import achates.gen.Ast.Switch;
import achates.gen.Ast.Type;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The feature histogram: for every opcode and descriptor the plan requires in M1 ({@code plan/coverage.toml} {@code [M1]}),
 * and with the feature set {@code m2} for every opcode and construct of {@code [M2]} too, how many times the generated
 * programs use it. The counts of opcodes are those of the instructions {@code javac} emits for the programs; a test
 * compiles them and compares. A construct is counted from the tree of the program (and four, that no scan can tell, from
 * the builder's {@link Method#marks()}).
 *
 * <p>What {@code javac} does with a branch (Gen.java): a test is a jump taken when it is false (an {@code if}, a {@code while}, a
 * {@code for}, a conditional expression) or true (the end of a {@code do}); a test of two ints against the literal 0 is
 * {@code IF<cond>}, any other test of ints {@code IF_ICMP<cond>}, one of longs {@code LCMP} and {@code IF<cond>}, any
 * other boolean {@code IFNE} or {@code IFEQ}; a boolean value that is a test is {@code <jumps> ICONST_1 GOTO ICONST_0}; a
 * {@code goto} to the next instruction is not written, and none after code that cannot be reached.
 */
public final class Histogram {
  /** The bins of {@code m1}, in the order of {@code plan/coverage.toml}. */
  static final List<String> BINS =
      List.of(
          "ICONST_M1", "ICONST_0", "ICONST_1", "ICONST_2", "ICONST_3", "ICONST_4", "ICONST_5",
          "BIPUSH", "SIPUSH", "LDC:I", "LCONST_0", "LCONST_1", "LDC:J",
          "ILOAD", "LLOAD", "ISTORE", "LSTORE", "IINC",
          "IADD", "ISUB", "IMUL", "IDIV", "IREM", "INEG",
          "LADD", "LSUB", "LMUL", "LDIV", "LREM", "LNEG",
          "IAND", "IOR", "IXOR", "LAND", "LOR", "LXOR",
          "ISHL", "ISHR", "IUSHR", "LSHL", "LSHR", "LUSHR",
          "I2L", "L2I",
          "DUP", "DUP2",
          "IRETURN", "LRETURN",
          "param:I", "param:J", "param:Z", "return:I", "return:J", "return:Z");

  /** The opcodes {@code [M2]} adds. */
  static final List<String> M2_OPCODES =
      List.of(
          "LCMP",
          "IFEQ", "IFNE", "IFLT", "IFGE", "IFGT", "IFLE",
          "IF_ICMPEQ", "IF_ICMPNE", "IF_ICMPLT", "IF_ICMPGE", "IF_ICMPGT", "IF_ICMPLE",
          "GOTO", "TABLESWITCH", "LOOKUPSWITCH",
          "INVOKESTATIC", "POP", "POP2");

  /** The constructs of {@code [M2]} that Java can write. */
  static final List<String> M2_CONSTRUCTS =
      List.of(
          "tricky:ternary@int", "tricky:ternary@long",
          "tricky:short-circuit-and", "tricky:short-circuit-or",
          "tricky:labeled-break", "tricky:labeled-continue",
          "tricky:return-in-nested-loops",
          "tricky:do-while", "tricky:while-true-break", "tricky:for-break-continue", "tricky:loop-zero-iterations",
          "tricky:switch-dense", "tricky:switch-sparse", "tricky:switch-fallthrough", "tricky:switch-in-loop",
          "tricky:recursion-direct", "tricky:recursion-bounded", "tricky:recursion-mutual",
          "tricky:nesting-over-bound",
          "pitfall:bool-from-int", "pitfall:loop-counter-overflow@int");

  /** The bins of {@code m2}: those of {@code m1}, then {@link #M2_OPCODES}, then {@link #M2_CONSTRUCTS}. */
  static final List<String> BINS_M2 = concat(BINS, M2_OPCODES, M2_CONSTRUCTS);

  /**
   * The opcodes of {@code plan/coverage.toml} {@code [M3]} that the generator writes. Left to the fixtures, and why: {@link #M3_NOT_GENERATED}.
   * A {@code boolean[]} is read and written with {@code BALOAD} and {@code BASTORE}.
   */
  static final List<String> M3_OPCODES =
      List.of(
          "ALOAD", "ASTORE", "NEWARRAY", "ARRAYLENGTH",
          "IALOAD", "IASTORE", "LALOAD", "LASTORE", "BALOAD", "BASTORE", "SALOAD", "SASTORE", "CALOAD", "CASTORE", "AALOAD", "AASTORE",
          "I2B", "I2S", "I2C",
          "ARETURN", "RETURN");

  /** The descriptors of {@code [M3]} that the generator writes: its array parameters and its narrow parameters and results. */
  static final List<String> M3_DESCRIPTORS =
      List.of(
          "param:[I", "param:[J", "param:[B", "param:[S", "param:[C", "param:[Z", "param:[[I",
          "param:B", "param:S", "param:C",
          "return:[I", "return:B", "return:S", "return:C");

  /** The constructs of {@code [M3]} that the generator writes (the {@code rule:} tokens are the fixtures': a rule is a verdict on a fixture). */
  static final List<String> M3_CONSTRUCTS =
      List.of(
          "tricky:narrow-compound",
          "pitfall:signed-bytes", "pitfall:char-width", "pitfall:narrow-cast", "pitfall:boolean-array", "pitfall:bounds-checks",
          "corner:byte-array-load", "corner:negative-array-size");

  /** The bins of {@code m3}: those of {@code m2}, then the three lists above. */
  static final List<String> BINS_M3 = concat(BINS_M2, M3_OPCODES, M3_DESCRIPTORS, M3_CONSTRUCTS);

  /** The tokens of {@code [M3]} that the generator does not write, and why. */
  static final java.util.Map<String, String> M3_NOT_GENERATED = notGenerated();

  private static java.util.Map<String, String> notGenerated() {
    java.util.Map<String, String> m = new java.util.TreeMap<>();
    String nullTests = "a null test of a parameter is not the same program in Kotlin (a non-null type has none to test), and the twin of a program must have the method ids of the Java class";
    m.put("ACONST_NULL", nullTests);
    m.put("IFNULL", nullTests);
    m.put("IFNONNULL", nullTests);
    m.put("pitfall:null", nullTests);
    m.put("MULTIANEWARRAY", "Kotlin has no syntax for it (Array(n) { IntArray(m) } is ANEWARRAY and a loop, refused with NULL_ELEMENTS)");
    m.put("ANEWARRAY", "refused with NULL_ELEMENTS, and a generated method must be modeled");
    m.put("DUP_X2", "kotlinc keeps a[i]++ and a[i] += v as values through locals and writes neither");
    m.put("DUP2_X2", "kotlinc keeps a[i]++ and a[i] += v as values through locals and writes neither");
    return java.util.Collections.unmodifiableMap(m);
  }

  /** The marks a builder may put on a method (see {@link Method#marks()}). */
  static final Set<String> MARKS =
      Set.of("tricky:loop-zero-iterations", "tricky:recursion-bounded", "pitfall:bool-from-int", "pitfall:loop-counter-overflow@int",
          "pitfall:bounds-checks", "corner:negative-array-size");

  /** The deepest nesting of statements the IR allows without cutting (docs/ir-spec.md, V-NEST-1). */
  static final int NESTING_BOUND = 32;

  @SafeVarargs
  private static List<String> concat(List<String>... lists) {
    List<String> out = new ArrayList<>();
    for (List<String> l : lists) {
      out.addAll(l);
    }
    return List.copyOf(out);
  }

  private final boolean m2;
  private final boolean m3;
  private final Map<String, Integer> counts = new LinkedHashMap<>();
  private int programs;
  private int methods;

  /** The histogram of feature set {@code m1}. */
  public Histogram() {
    this(false);
  }

  /** The histogram of feature set {@code m2} when {@code m2}, else {@code m1}. */
  public Histogram(boolean m2) {
    this(m2, false);
  }

  /** The histogram of feature set {@code m3} when {@code m3} (which has the bins of {@code m2}), else of {@code m2} or {@code m1}. */
  public Histogram(boolean m2, boolean m3) {
    this(m2, m3, false);
  }

  public Histogram(boolean m2, boolean m3, boolean m4) {
    this(m2, m3, m4, false);
  }

  public Histogram(boolean m2, boolean m3, boolean m4, boolean m5) {
    this.m2 = m2 || m3;
    this.m3 = m3;
    for (String b : (m3 ? BINS_M3 : m2 ? BINS_M2 : BINS)) {
      counts.put(b, 0);
    }
    if (m4) M4Programs.BINS.forEach(b -> counts.put(b, 0));
    if (m5) M5Programs.BINS.forEach(b -> counts.put(b, 0));
  }

  void add(M5Programs.Extras extras) {
    methods += extras.methods().size();
    extras.counts().forEach(this::bump);
  }

  void addM6(int emittedMethods) {
    methods += emittedMethods;
  }

  void add(M4Programs.Objects objects) {
    methods += objects.methods().size();
    objects.counts().forEach(this::bump);
  }

  void add(Program p) {
    programs++;
    for (Method m : p.methods()) {
      add(m);
    }
    if (m2) {
      bump("tricky:recursion-mutual", mutualGroups(p));
    }
  }

  void add(Method m) {
    methods++;
    for (Param p : m.params()) {
      bump("param:" + p.type().descriptor);
    }
    if (m.ret() != Type.VOID) {
      bump("return:" + m.ret().descriptor);
    }
    CodeWalk w = new CodeWalk(m2, m3, false, this::bump);
    w.method(m.body(), m.ret() == Type.VOID);
    if (m2) {
      if (Flow.maxLevel(m.body(), 1) > NESTING_BOUND) {
        bump("tricky:nesting-over-bound");
      }
      if (w.calls.contains(m.name())) {
        bump("tricky:recursion-direct");
      }
      for (String mark : m.marks()) {
        if (!MARKS.contains(mark)) {
          throw new IllegalStateException("not a mark: " + mark);
        }
        bump(mark);
      }
    }
  }

  /** The number of groups of two methods or more that call each other, in one program. */
  private int mutualGroups(Program p) {
    Map<String, Set<String>> calls = new LinkedHashMap<>();
    for (Method m : p.methods()) {
      CodeWalk w = new CodeWalk(m2, m3, true, (bin, n) -> { });
      w.method(m.body(), m.ret() == Type.VOID);
      calls.put(m.name(), w.calls);
    }
    Map<String, Set<String>> reach = new LinkedHashMap<>();
    for (String a : calls.keySet()) {
      Set<String> seen = new HashSet<>();
      List<String> todo = new ArrayList<>(calls.get(a));
      while (!todo.isEmpty()) {
        String b = todo.remove(todo.size() - 1);
        if (seen.add(b) && calls.containsKey(b)) {
          todo.addAll(calls.get(b));
        }
      }
      reach.put(a, seen);
    }
    Set<String> counted = new HashSet<>();
    int groups = 0;
    for (String a : calls.keySet()) {
      if (counted.contains(a)) {
        continue;
      }
      Set<String> group = new HashSet<>();
      for (String b : calls.keySet()) {
        if (!b.equals(a) && reach.get(a).contains(b) && reach.get(b).contains(a)) {
          group.add(b);
        }
      }
      if (!group.isEmpty()) {
        counted.add(a);
        counted.addAll(group);
        groups++;
      }
    }
    return groups;
  }

  private void bump(String bin) {
    bump(bin, 1);
  }

  private void bump(String bin, int n) {
    Integer old = counts.get(bin);
    if (old == null) {
      throw new IllegalStateException("not a bin: " + bin);
    }
    counts.put(bin, old + n);
  }

  /** Whether {@code javac} writes a {@code tableswitch} for the switch (else a {@code lookupswitch}): its space and time cost rule. */
  static boolean isTable(Switch sw) {
    long lo = Long.MAX_VALUE;
    long hi = Long.MIN_VALUE;
    long labels = 0;
    for (Group g : sw.groups()) {
      for (long l : g.labels()) {
        lo = Math.min(lo, l);
        hi = Math.max(hi, l);
        labels++;
      }
    }
    if (labels == 0) {
      return false;
    }
    long tableSpace = 4 + (hi - lo + 1);
    long tableTime = 3;
    long lookupSpace = 3 + 2 * labels;
    long lookupTime = labels;
    return tableSpace + 3 * tableTime <= lookupSpace + 3 * lookupTime;
  }

  static String opBin(Op op, Type t) {
    return (t == Type.LONG ? "L" : "I") + op.name();
  }

  public int programs() {
    return programs;
  }

  public int methods() {
    return methods;
  }

  /** The count of each bin, in bin order. */
  public Map<String, Integer> counts() {
    return Map.copyOf(counts);
  }

  /** The bins in order, with their counts. */
  public List<Map.Entry<String, Integer>> entries() {
    return new ArrayList<>(counts.entrySet());
  }

  /** The bins nothing used. */
  public List<String> zeroBins() {
    List<String> out = new ArrayList<>();
    for (Map.Entry<String, Integer> e : counts.entrySet()) {
      if (e.getValue() == 0) {
        out.add(e.getKey());
      }
    }
    return out;
  }

  /** The histogram as JSON: fixed key order, two-space indent, a final newline. */
  public String toJson(long seed, int count) {
    StringBuilder sb = new StringBuilder();
    sb.append("{\n");
    sb.append("  \"schema\": \"achates-gen-histogram/0.1\",\n");
    sb.append("  \"seed\": ").append(seed).append(",\n");
    sb.append("  \"count\": ").append(count).append(",\n");
    sb.append("  \"programs\": ").append(programs).append(",\n");
    sb.append("  \"methods\": ").append(methods).append(",\n");
    sb.append("  \"bins\": {\n");
    int i = 0;
    for (Map.Entry<String, Integer> e : counts.entrySet()) {
      sb.append("    \"").append(e.getKey()).append("\": ").append(e.getValue());
      sb.append(++i < counts.size() ? ",\n" : "\n");
    }
    sb.append("  },\n");
    sb.append("  \"zeroBins\": [");
    List<String> zero = zeroBins();
    for (int k = 0; k < zero.size(); k++) {
      sb.append(k == 0 ? "" : ", ").append('"').append(zero.get(k)).append('"');
    }
    sb.append("]\n}\n");
    return sb.toString();
  }

  /** The zero bins named in a {@link #toJson} text. */
  public static List<String> zeroBinsOf(String json) {
    int at = json.indexOf("\"zeroBins\": [");
    if (at < 0) {
      throw new IllegalArgumentException("not a histogram: no zeroBins");
    }
    int open = json.indexOf('[', at);
    String inner = json.substring(open + 1, json.indexOf(']', open)).trim();
    List<String> out = new ArrayList<>();
    if (!inner.isEmpty()) {
      for (String part : inner.split(",")) {
        out.add(part.trim().replace("\"", ""));
      }
    }
    return out;
  }

  /** The histogram as a Markdown table. */
  public String toMarkdown(long seed, int count) {
    StringBuilder sb = new StringBuilder();
    sb.append("# Feature histogram\n\n");
    sb.append("Seed ").append(seed).append(", ").append(count).append(" programs, ").append(methods).append(" methods.\n\n");
    sb.append("| bin | count |\n|---|---:|\n");
    for (Map.Entry<String, Integer> e : counts.entrySet()) {
      sb.append("| `").append(e.getKey()).append("` | ").append(e.getValue()).append(" |\n");
    }
    List<String> zero = zeroBins();
    sb.append('\n');
    sb.append(zero.isEmpty() ? "No zero bins.\n" : "Zero bins (" + zero.size() + "): " + String.join(", ", zero) + "\n");
    return sb.toString();
  }
}
