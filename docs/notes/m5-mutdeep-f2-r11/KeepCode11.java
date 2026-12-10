// P30 (architect, 2026-10-12; decision "M5-mutdeep-f2, round 11's form", item 2 (b)): check K (c)'s second half, the code of the keep
// decisions that a class outside the hashed nests makes. In each install's CLI jar, the set M is found by rule, from the bytecode:
//   every method of a class outside the nest-hashed classes (KeyCode's rule: OWN_CLASSES' members and each nestHash(X.class), with their
//   nested classes) whose code builds a key (new achates/verify/CacheKey), reads one (MemoCache.get) or keeps one (MemoCache.put), and every
//   method of the same class that such a method calls, transitively.
// M of A and M of B must have the same methods, and each method the same instructions: opcode and operands with the constants they name
// (strings, numbers, types, fields, methods), not line numbers, frames or local variable names. Exit 0 when they agree; 1, with each
// difference, otherwise. ASM comes from the install:
//   java --class-path '<install>/lib/asm-9.10.1.jar:<install>/lib/asm-tree-9.10.1.jar' docs/notes/m5-mutdeep-f2-r11/KeepCode11.java \
//        <A: main's install lib> <B: the branch's install lib> <B's checkout>
import java.io.InputStream;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;
import java.util.stream.Stream;
import java.util.zip.*;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.*;

public class KeepCode11 {
  public static void main(String[] args) throws Exception {
    Path a = Path.of(args[0]), b = Path.of(args[1]), checkout = Path.of(args[2]);
    Set<String> nests = nests(checkout.resolve("frontend/cli/src/main/java"));
    Map<String, List<String>> ma = keepMethods(cliJar(a), nests), mb = keepMethods(cliJar(b), nests);
    System.out.println("M, by rule, in B: " + mb.keySet());
    int d = 0;
    SortedSet<String> names = new TreeSet<>(ma.keySet());
    names.addAll(mb.keySet());
    for (String n : names) {
      if (!ma.containsKey(n) || !mb.containsKey(n)) {
        System.out.println("DIFF " + n + ": only in " + (ma.containsKey(n) ? "A" : "B"));
        d++;
      } else if (!ma.get(n).equals(mb.get(n))) {
        List<String> x = ma.get(n), y = mb.get(n);
        int i = 0;
        while (i < Math.min(x.size(), y.size()) && x.get(i).equals(y.get(i))) i++;
        System.out.println("DIFF " + n + ": instruction " + i + ": A " + (i < x.size() ? x.get(i) : "(end)") + " | B " + (i < y.size() ? y.get(i) : "(end)"));
        d++;
      } else {
        System.out.println("same " + n + " (" + mb.get(n).size() + " instructions)");
      }
    }
    System.out.println(d == 0 ? "K (c), keep code: the same" : "K (c), keep code: " + d + " differences");
    System.exit(d == 0 ? 0 : 1);
  }

  static Path cliJar(Path lib) throws Exception {
    try (Stream<Path> s = Files.list(lib)) {
      return s.filter(p -> p.getFileName().toString().matches("cli-[^/]*\\.jar")).findFirst().orElseThrow();
    }
  }

  /** The methods of M, "class.name+desc", each with its instructions as text. */
  static Map<String, List<String>> keepMethods(Path jar, Set<String> nests) throws Exception {
    Pattern hashed = Pattern.compile("achates/cli/(" + String.join("|", nests) + ")(\\$.*)?");
    Map<String, ClassNode> classes = new TreeMap<>();
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) {
        if (!e.getName().endsWith(".class")) continue;
        try (InputStream in = z.getInputStream(e)) {
          ClassNode c = new ClassNode();
          new ClassReader(in.readAllBytes()).accept(c, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
          if (!hashed.matcher(c.name).matches()) classes.put(c.name, c);
        }
      }
    }
    Map<String, List<String>> out = new TreeMap<>();
    for (ClassNode c : classes.values()) {
      Map<String, MethodNode> byId = new HashMap<>();
      for (MethodNode m : c.methods) byId.put(m.name + m.desc, m);
      Deque<String> todo = new ArrayDeque<>();
      for (MethodNode m : c.methods) if (touchesStore(m)) todo.add(m.name + m.desc);
      Set<String> seen = new TreeSet<>();
      while (!todo.isEmpty()) {
        String id = todo.pop();
        if (!seen.add(id)) continue;
        for (AbstractInsnNode i : byId.get(id).instructions) {
          if (i instanceof MethodInsnNode mi && mi.owner.equals(c.name) && byId.containsKey(mi.name + mi.desc)) todo.add(mi.name + mi.desc);
        }
      }
      for (String id : seen) out.put(c.name.replace('/', '.') + "." + id, text(byId.get(id)));
    }
    return out;
  }

  static boolean touchesStore(MethodNode m) {
    for (AbstractInsnNode i : m.instructions) {
      if (i instanceof TypeInsnNode t && t.getOpcode() == org.objectweb.asm.Opcodes.NEW && t.desc.equals("achates/verify/CacheKey")) return true;
      if (i instanceof MethodInsnNode mi && mi.owner.equals("achates/verify/MemoCache") && (mi.name.equals("get") || mi.name.equals("put"))) return true;
    }
    return false;
  }

  /** Each instruction as its opcode and operands; labels as their index among the labels, so that only the code is compared. */
  static List<String> text(MethodNode m) {
    Map<LabelNode, Integer> labels = new HashMap<>();
    for (AbstractInsnNode i : m.instructions) if (i instanceof LabelNode l) labels.put(l, labels.size());
    List<String> out = new ArrayList<>();
    for (AbstractInsnNode i : m.instructions) {
      String s = switch (i) {
        case LabelNode l -> "L" + labels.get(l);
        case LineNumberNode n -> null;
        case FrameNode f -> null;
        case InsnNode n -> op(n);
        case IntInsnNode n -> op(n) + " " + n.operand;
        case VarInsnNode n -> op(n) + " " + n.var;
        case TypeInsnNode n -> op(n) + " " + n.desc;
        case FieldInsnNode n -> op(n) + " " + n.owner + "." + n.name + ":" + n.desc;
        case MethodInsnNode n -> op(n) + " " + n.owner + "." + n.name + n.desc;
        case InvokeDynamicInsnNode n -> op(n) + " " + n.name + n.desc + " " + n.bsm + " " + Arrays.deepToString(n.bsmArgs);
        case JumpInsnNode n -> op(n) + " L" + labels.get(n.label);
        case LdcInsnNode n -> op(n) + " " + (n.cst instanceof String str ? "\"" + str + "\"" : n.cst + " (" + n.cst.getClass().getSimpleName() + ")");
        case IincInsnNode n -> op(n) + " " + n.var + " " + n.incr;
        case TableSwitchInsnNode n -> op(n) + " " + n.min + ".." + n.max + " L" + labels.get(n.dflt) + " " + n.labels.stream().map(x -> "L" + labels.get(x)).toList();
        case LookupSwitchInsnNode n -> op(n) + " " + n.keys + " L" + labels.get(n.dflt) + " " + n.labels.stream().map(x -> "L" + labels.get(x)).toList();
        case MultiANewArrayInsnNode n -> op(n) + " " + n.desc + " " + n.dims;
        default -> "? " + i.getClass().getSimpleName();
      };
      if (s != null) out.add(s);
    }
    for (TryCatchBlockNode t : m.tryCatchBlocks) out.add("try L" + labels.get(t.start) + " L" + labels.get(t.end) + " L" + labels.get(t.handler) + " " + t.type);
    return out;
  }

  static String op(AbstractInsnNode i) {
    return org.objectweb.asm.util.Printer.OPCODES.length > 0 ? org.objectweb.asm.util.Printer.OPCODES[i.getOpcode()] : Integer.toString(i.getOpcode());
  }

  /** KeyCode's rule (docs/notes/m5-mutdeep-f2-r9/KeyCode.java): the members of OWN_CLASSES and each nestHash(X.class) of the CLI's sources. */
  static Set<String> nests(Path src) throws Exception {
    Set<String> out = new TreeSet<>();
    Pattern own = Pattern.compile("OWN_CLASSES\\s*=\\s*List\\.of\\(([^)]*)\\)"), cls = Pattern.compile("(\\w+)\\.class"),
        nestHash = Pattern.compile("nestHash\\(\\s*(\\w+)\\.class\\s*\\)");
    try (Stream<Path> s = Files.walk(src)) {
      for (Path f : s.filter(p -> p.toString().endsWith(".java")).toList()) {
        String text = Files.readString(f);
        Matcher m = own.matcher(text);
        while (m.find()) {
          Matcher c = cls.matcher(m.group(1));
          while (c.find()) out.add(c.group(1));
        }
        Matcher n = nestHash.matcher(text);
        while (n.find()) out.add(n.group(1));
      }
    }
    if (out.isEmpty()) throw new IllegalStateException("no nest-hashed class found under " + src);
    return out;
  }
}
